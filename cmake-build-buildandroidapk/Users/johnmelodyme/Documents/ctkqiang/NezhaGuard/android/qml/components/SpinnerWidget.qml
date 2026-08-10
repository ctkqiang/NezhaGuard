import QtQuick
import QtQuick.Controls.Basic
import com.nezhaguard.siem

// 草莓色 12 段加载指示器 · 移动端适配
Rectangle {
    id: spinner
    width: 48
    height: 48
    color: "transparent"

    property bool running: true
    property real arcLength: 30

    Canvas {
        id: canvas
        anchors.fill: parent
        rotation: spinAnim.running ? spinAnim.angle : 0

        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            var cx = width / 2
            var cy = height / 2
            var r = width / 2 - 4

            for (var i = 0; i < 12; i++) {
                var alpha = 0.08 + (i / 12) * 0.84
                ctx.strokeStyle = Qt.rgba(0.949, 0.596, 0.690, alpha)
                ctx.lineWidth = 3
                ctx.lineCap = "round"
                ctx.beginPath()
                var startA = (i * 30 - 90) * Math.PI / 180
                var endA = (i * 30 + spinner.arcLength - 90) * Math.PI / 180
                ctx.arc(cx, cy, r, startA, endA)
                ctx.stroke()
            }
        }
    }

    RotationAnimation {
        id: spinAnim
        target: canvas
        property: "rotation"
        from: 0; to: 360
        duration: 900
        loops: Animation.Infinite
        running: spinner.running
    }
}
