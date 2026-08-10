cmake_minimum_required(VERSION 3.21)

# ── 项目名与主项目不同，避免 target 冲突 ──────────────────────────────────────
project(NezhaGuardAndroid VERSION 0.0.1 LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

# ── 路径解析 (支持独立构建或从根目录 add_subdirectory 调用) ─────────────────
set(NEZHA_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/..")
set(ANDROID_DIR "${CMAKE_CURRENT_SOURCE_DIR}")

message(STATUS "哪吒网络安全 · Android · ABI: ${ANDROID_ABI}")
message(STATUS "  NEZHA_ROOT = ${NEZHA_ROOT}")
message(STATUS "  ANDROID_DIR = ${ANDROID_DIR}")

# ── Qt6 for Android ──────────────────────────────────────────────────────────
find_package(Qt6 REQUIRED COMPONENTS
    Core Quick QuickControls2 Qml Xml Network Concurrent Sql
)

qt_standard_project_setup()

# ── Android 核心源码 ──────────────────────────────────────────────────────────
set(NEZHA_ANDROID_SOURCES
    ${ANDROID_DIR}/main.cc
    ${ANDROID_DIR}/src/android_bridge.cc
    ${ANDROID_DIR}/src/android_bridge.h
    ${ANDROID_DIR}/src/sqlite3.c
    ${ANDROID_DIR}/src/sqlite3.h
)

# ── 复用主项目 core 模块 (排除 capture.cc/pcap 依赖) ────────────────────────
set(NEZHA_CORE_SHARED
    ${NEZHA_ROOT}/src/core/alert.cc
    ${NEZHA_ROOT}/src/core/alert.h
    ${NEZHA_ROOT}/src/core/application_monitor.cc
    ${NEZHA_ROOT}/src/core/application_monitor.h
    ${NEZHA_ROOT}/src/core/arena.cc
    ${NEZHA_ROOT}/src/core/arena.h
    ${NEZHA_ROOT}/src/core/decoder.cc
    ${NEZHA_ROOT}/src/core/decoder.h
    ${NEZHA_ROOT}/src/core/detector.cc
    ${NEZHA_ROOT}/src/core/detector.h
    ${NEZHA_ROOT}/src/core/event.cc
    ${NEZHA_ROOT}/src/core/event.h
    ${NEZHA_ROOT}/src/core/geo_ip.cc
    ${NEZHA_ROOT}/src/core/geo_ip.h
    ${NEZHA_ROOT}/src/core/honeypot.cc
    ${NEZHA_ROOT}/src/core/honeypot.h
    ${NEZHA_ROOT}/src/core/ipaddr.cc
    ${NEZHA_ROOT}/src/core/ipaddr.h
    ${NEZHA_ROOT}/src/core/ipcn.cc
    ${NEZHA_ROOT}/src/core/ipcn.h
    ${NEZHA_ROOT}/src/core/log_watcher.cc
    ${NEZHA_ROOT}/src/core/log_watcher.h
    # net_util.cc 含 macOS sysctl/getifaddrs, Android 用 Qt QNetworkInterface 替代
    ${NEZHA_ROOT}/src/core/rule_loader.cc
    ${NEZHA_ROOT}/src/core/rule_loader.h
    ${NEZHA_ROOT}/src/core/sbom_scanner.cc
    ${NEZHA_ROOT}/src/core/sbom_scanner.h
    ${NEZHA_ROOT}/src/core/shellcode_detector.cc
    ${NEZHA_ROOT}/src/core/shellcode_detector.h
    ${NEZHA_ROOT}/src/core/tor_checker.cc
    ${NEZHA_ROOT}/src/core/tor_checker.h
    ${NEZHA_ROOT}/src/core/types.h
    ${NEZHA_ROOT}/src/core/webshell_scanner.cc
    ${NEZHA_ROOT}/src/core/webshell_scanner.h
    ${NEZHA_ROOT}/src/contants.h
    ${NEZHA_ROOT}/src/utilities/logger.cc
    ${NEZHA_ROOT}/src/utilities/logger.h
    ${NEZHA_ROOT}/src/service/notifier.cc
    ${NEZHA_ROOT}/src/service/notifier.h
    ${NEZHA_ROOT}/src/service/database_helper.cc
    ${NEZHA_ROOT}/src/service/database_helper.h
    ${NEZHA_ROOT}/src/tools/exec.h
    ${NEZHA_ROOT}/src/tools/netstat.h
    ${NEZHA_ROOT}/src/tools/ps.h
    ${NEZHA_ROOT}/src/tools/grep.h
    ${NEZHA_ROOT}/src/tools/types.h
    ${NEZHA_ROOT}/src/tools/tools.h
)

# ── QML 模块 ─────────────────────────────────────────────────────────────────
qt_add_qml_module(appNezhaGuard
    URI "com.nezhaguard.siem"
    VERSION 1.0
    QML_FILES
        ${ANDROID_DIR}/qml/Main.qml
        ${ANDROID_DIR}/qml/Theme.qml
        ${ANDROID_DIR}/qml/pages/DashboardPage.qml
        ${ANDROID_DIR}/qml/pages/LogMonitorPage.qml
        ${ANDROID_DIR}/qml/pages/AlertPage.qml
        ${ANDROID_DIR}/qml/pages/HoneypotPage.qml
        ${ANDROID_DIR}/qml/pages/NetworkPage.qml
        ${ANDROID_DIR}/qml/pages/AppSecurityPage.qml
        ${ANDROID_DIR}/qml/pages/ToolsPage.qml
        ${ANDROID_DIR}/qml/pages/SettingsPage.qml
        ${ANDROID_DIR}/qml/components/StatCard.qml
        ${ANDROID_DIR}/qml/components/AlertItem.qml
        ${ANDROID_DIR}/qml/components/SeverityBadge.qml
        ${ANDROID_DIR}/qml/components/RadarAnimation.qml
        ${ANDROID_DIR}/qml/components/SpinnerWidget.qml
        ${ANDROID_DIR}/qml/components/BottomNavBar.qml
)

# ── 可执行文件 ───────────────────────────────────────────────────────────────
qt_add_executable(NezhaGuardAndroid MANUAL_FINALIZATION
    ${NEZHA_ANDROID_SOURCES}
    ${NEZHA_CORE_SHARED}
)

target_link_libraries(NezhaGuardAndroid PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::Qml
    Qt6::Xml
    Qt6::Network
    Qt6::Concurrent
    Qt6::Sql
    appNezhaGuard
)

target_include_directories(NezhaGuardAndroid PRIVATE
    ${NEZHA_ROOT}/src
    ${NEZHA_ROOT}/src/core
    ${NEZHA_ROOT}/src/utilities
    ${NEZHA_ROOT}/src/service
    ${NEZHA_ROOT}/src/tools
    ${ANDROID_DIR}/src
)

target_compile_definitions(NezhaGuardAndroid PRIVATE
    NEZHAGUARD_ANDROID=1
    NEZHAGUARD_CLI_ONLY=0
)

# ── Android 部署属性 ─────────────────────────────────────────────────────────
set_target_properties(NezhaGuardAndroid PROPERTIES
    QT_ANDROID_PACKAGE_NAME "com.nezhaguard.siem"
    QT_ANDROID_VERSION_CODE 1
    QT_ANDROID_VERSION_NAME "0.0.1"
    QT_ANDROID_MIN_SDK_VERSION 28
    QT_ANDROID_TARGET_SDK_VERSION 34
    QT_ANDROID_APP_NAME "哪吒网络安全"
    QT_ANDROID_ACTIVITY_NAME "org.qtproject.qt.android.bindings.QtActivity"
    QT_ANDROID_PACKAGE_SOURCE_DIR "${ANDROID_DIR}/android"
)

qt_finalize_executable(NezhaGuardAndroid)
