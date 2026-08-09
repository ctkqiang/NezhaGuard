import QtQuick
import QtQuick.Controls.Basic
import "../qml" as N

// 雷达扫描动画 · 移动端适配版
Rectangle {
    id: radar
    width: 200
    height: 200
    radius: 100
    color: "transparent"
    clip: true

    property int deviceCount: 0
    property real scanAngle: 0

    // 背景圆环
    Rectangle {
        anchors.centerIn: parent
        width: parent.width
        height: parent.height
        radius: width / 2
        color: "transparent"
        border.color: Qt.rgba(0.53, 0.85, 0.74, 0.15)
        border.width: 1
    }

    Rectangle {
        anchors.centerIn: parent
        width: parent.width * 0.66
        height: parent.height * 0.66
        radius: width / 2
        color: "transparent"
        border.color: Qt.rgba(0.53, 0.85, 0.74, 0.1)
        border.width: 1
    }

    Rectangle {
        anchors.centerIn: parent
        width: parent.width * 0.33
        height: parent.height * 0.33
        radius: width / 2
        color: "transparent"
        border.color: Qt.rgba(0.53, 0.85, 0.74, 0.08)
        border.width: 1
    }

    // 扫描线
    Canvas {
        anchors.fill: parent
        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            var cx = width / 2
            var cy = height / 2
            var r = width / 2 - 4
            var angle = radar.scanAngle * Math.PI / 180

            var gradient = ctx.createConicalGradient(cx, cy, -angle)
            gradient.addColorStop(0, Qt.rgba(0.53, 0.85, 0.74, 0.35))
            gradient.addColorStop(0.15, Qt.rgba(0.53, 0.85, 0.74, 0.08))
            gradient.addColorStop(1, "transparent")

            ctx.beginPath()
            ctx.moveTo(cx, cy)
            ctx.arc(cx, cy, r, -angle, -angle - Math.PI * 0.4, true)
            ctx.closePath()
            ctx.fillStyle = gradient
            ctx.fill()
        }
    }

    // 中心设备点
    Rectangle {
        anchors.centerIn: parent
        width: 8
        height: 8
        radius: 4
        color: N.Theme.strawberry

        SequentialAnimation on scale {
            loops: Animation.Infinite
            NumberAnimation { from: 1.0; to: 1.5; duration: 1400 }
            NumberAnimation { from: 1.5; to: 1.0; duration: 1400 }
        }
    }

    // 设备计数
    Text {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 12
        text: "设备: " + radar.deviceCount + " · 在线"
        font.pixelSize: N.Theme.fontSmall
        font.family: N.Theme.fontFamily
        color: N.Theme.muted
    }

    // 扫描旋转动画
    RotationAnimation on scanAngle {
        from: 0; to: 360
        duration: 2800
        loops: Animation.Infinite
        running: true
    }
}
