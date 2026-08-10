#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include <QTimer>

#include "src/android_bridge.h"

using namespace Nezha::Android;

int main(int argc, char* argv[]) {
    QGuiApplication app(argc, argv);

    app.setApplicationName("哪吒网络安全");
    app.setApplicationVersion("v0.0.1");
    app.setOrganizationName("NezhaGuard");
    app.setOrganizationDomain("com.nezhaguard.siem");

    QQuickStyle::setStyle("Basic");

    AndroidBridge bridge;

    QQmlApplicationEngine engine;

    // 注册 Bridge 为上下文属性 (QML 中通过 bridge 访问)
    engine.rootContext()->setContextProperty("bridge",
        QVariant::fromValue(static_cast<QObject*>(&bridge)));

    const QUrl url("qrc:/com/nezhaguard/siem/qml/Main.qml");
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); });

    engine.load(url);

    // 延迟启动监控，等 QML 完全加载后再启动
    QTimer::singleShot(500, &bridge, &AndroidBridge::startMonitoring);

    return app.exec();
}
