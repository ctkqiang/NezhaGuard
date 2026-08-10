#include <jni.h>
#include <android/log.h>
#include <string>
#include <atomic>
#include <mutex>
#include <thread>
#include <vector>
#include <functional>

#define TAG "NezhaGuardJNI"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, TAG, __VA_ARGS__)

#include "core/alert.h"
#include "core/detector.h"
#include "core/honeypot.h"
#include "core/event.h"
#include "core/arena.h"
#include "core/tor_checker.h"
#include "core/types.h"

using namespace Nezha::Core;
using Nezha::Severity;
using Nezha::PROTO_TCP;

static std::unique_ptr<AlertManager> g_alert_mgr;
static std::unique_ptr<HoneypotListener> g_honeypot;
static std::unique_ptr<TorChecker> g_tor_checker;
static std::unique_ptr<Arena> g_arena;
static std::atomic<bool> g_running{false};
static std::mutex g_mutex;

static int g_total_logs = 0;
static int g_total_alerts = 0;
static int g_total_threats = 0;
static int g_tor_blocked = 0;

static JavaVM* g_jvm = nullptr;
static jobject g_callback = nullptr;
static jmethodID g_onLog = nullptr;
static jmethodID g_onAlert = nullptr;
static jmethodID g_onHoneypot = nullptr;
static jmethodID g_onStatsChanged = nullptr;

static void callKotlin(jmethodID method, const std::string& arg1,
                        const std::string& arg2 = "",
                        const std::string& arg3 = "") {
    if (!g_jvm || !g_callback || !method) return;
    JNIEnv* env;
    bool attached = false;
    if (g_jvm->GetEnv((void**)&env, JNI_VERSION_1_6) != JNI_OK) {
        g_jvm->AttachCurrentThread(&env, nullptr);
        attached = true;
    }
    jstring j1 = env->NewStringUTF(arg1.c_str());
    jstring j2 = arg2.empty() ? nullptr : env->NewStringUTF(arg2.c_str());
    jstring j3 = arg3.empty() ? nullptr : env->NewStringUTF(arg3.c_str());
    env->CallVoidMethod(g_callback, method, j1, j2, j3);
    if (j1) env->DeleteLocalRef(j1);
    if (j2) env->DeleteLocalRef(j2);
    if (j3) env->DeleteLocalRef(j3);
    if (attached) g_jvm->DetachCurrentThread();
}
extern "C" {

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void*) {
    g_jvm = vm;
    LOGI("NezhaGuard JNI 已加载");
    return JNI_VERSION_1_6;
}

JNIEXPORT void JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeInit(
    JNIEnv* env, jobject thiz) {
    std::lock_guard<std::mutex> lock(g_mutex);
    g_callback = env->NewGlobalRef(thiz);
    jclass cls = env->GetObjectClass(thiz);
    g_onLog = env->GetMethodID(cls, "onLog", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V");
    g_onAlert = env->GetMethodID(cls, "onAlert", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V");
    g_onHoneypot = env->GetMethodID(cls, "onHoneypot", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V");
    g_onStatsChanged = env->GetMethodID(cls, "onStatsChanged", "()V");
    env->DeleteLocalRef(cls);
    LOGI("NezhaGuard 引擎初始化完成");
}

JNIEXPORT void JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeStartMonitoring(
    JNIEnv*, jobject) {
    std::lock_guard<std::mutex> lock(g_mutex);
    if (g_running.exchange(true)) return;

    g_arena = std::make_unique<Arena>();
    g_alert_mgr = std::make_unique<AlertManager>();
    g_alert_mgr->set_callback([](const Alert& a) {
        g_total_alerts++;
        if (a.level >= Severity::Error) g_total_threats++;
        std::string sev = a.level >= Severity::Critical ? "严重" :
                          a.level >= Severity::Error    ? "错误" :
                          a.level >= Severity::Warn     ? "警告" : "信息";
        callKotlin(g_onAlert, sev,
                   std::string(a.detail),
                   std::string(a.src_ip));
        if (g_onStatsChanged) callKotlin(g_onStatsChanged, "");
    });

    g_honeypot = std::make_unique<HoneypotListener>();
    g_honeypot->add_port(22, PROTO_TCP, "SSH");
    g_honeypot->add_port(23, PROTO_TCP, "Telnet");
    g_honeypot->add_port(3306, PROTO_TCP, "MySQL");
    g_honeypot->add_port(6379, PROTO_TCP, "Redis");
    g_honeypot->add_port(8080, PROTO_TCP, "HTTP");
    g_honeypot->add_port(8443, PROTO_TCP, "HTTPS");
    g_honeypot->add_port(5432, PROTO_TCP, "PostgreSQL");
    g_honeypot->add_port(27017, PROTO_TCP, "MongoDB");
    g_honeypot->add_port(9000, PROTO_TCP, "QuestDB");
    g_honeypot->start(*g_arena, [](const event& ev) {
        callKotlin(g_onHoneypot,
                   ev.src.to_string(),
                   std::to_string(ev.sport),
                   std::string(ev.msg));
    });

    g_tor_checker = std::make_unique<TorChecker>();
    g_tor_checker->initialize();
    g_tor_blocked = g_tor_checker->total_nodes();

    g_total_logs++;
    LOGI("NezhaGuard 监控引擎已启动");
}

JNIEXPORT void JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeStopMonitoring(
    JNIEnv*, jobject) {
    std::lock_guard<std::mutex> lock(g_mutex);
    if (!g_running.exchange(false)) return;
    if (g_honeypot) g_honeypot->stop();
    g_total_logs++;
    LOGI("NezhaGuard 监控引擎已停止");
}

JNIEXPORT jint JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeGetTotalLogs(JNIEnv*, jobject) {
    return g_total_logs;
}

JNIEXPORT jint JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeGetTotalAlerts(JNIEnv*, jobject) {
    return g_total_alerts;
}

JNIEXPORT jint JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeGetTotalThreats(JNIEnv*, jobject) {
    return g_total_threats;
}

JNIEXPORT jint JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeGetTorBlocked(JNIEnv*, jobject) {
    return g_tor_blocked;
}

JNIEXPORT jboolean JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeIsRunning(JNIEnv*, jobject) {
    return g_running.load();
}

JNIEXPORT jstring JNICALL
Java_xin_ctkqiang_nezha_cyber_siem_bridge_NezhaBridge_nativeGetVersion(JNIEnv* env, jobject) {
    return env->NewStringUTF("v0.0.1");
}

}
