#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QIcon>
#include <QFont>
#include <QQuickStyle>
#include <QFontDatabase>

#include "src/android_bridge.h"

using namespace Nezha::Android;

int main(int argc, char* argv[]) {
    QGuiApplication app(argc, argv);

    app.setApplicationName("哪吒网络安全");
    app.setApplicationVersion("v0.0.1");
    app.setOrganizationName("NezhaGuard");
    app.setOrganizationDomain("com.nezhaguard.siem");

    // ── Qt Quick 控件样式 ──
    QQuickStyle::setStyle("Basic");

    // ── 注册 C++ 桥接到 QML ──
    qmlRegisterType<AndroidBridge>("com.nezhaguard.siem", 1, 0, "AndroidBridge");

    AndroidBridge bridge;

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("Bridge", &bridge);

    const QUrl url("qrc:/com/nezhaguard/siem/qml/Main.qml");
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); });

    engine.load(url);

    // ── 自动启动监控 ──
    bridge.startMonitoring();

    return app.exec();
}
