import QtQuick
import "../qml" as N

// 严重级别徽章 · 药丸形状
Rectangle {
    id: badge
    width: label.contentWidth + 24
    height: 22
    radius: N.Theme.radiusPill
    color: bgColor

    property string severity: "信息"
    property color bgColor: {
        switch (severity) {
            case "严重": return N.Theme.critColor
            case "错误": return N.Theme.errorColor
            case "警告": return N.Theme.warnColor
            default:     return N.Theme.infoColor
        }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: badge.severity
        font.pixelSize: 11
        font.family: N.Theme.fontFamily
        font.weight: Font.Bold
        color: "#FFFFFF"
    }
}
