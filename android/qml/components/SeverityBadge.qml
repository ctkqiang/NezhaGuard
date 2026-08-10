import QtQuick
import com.nezhaguard.siem

// 严重级别徽章 · 药丸形状
Rectangle {
    id: badge
    width: label.contentWidth + 24
    height: 22
    radius: Theme.radiusPill
    color: bgColor

    property string severity: "信息"
    property color bgColor: {
        switch (severity) {
            case "严重": return Theme.critColor
            case "错误": return Theme.errorColor
            case "警告": return Theme.warnColor
            default:     return Theme.infoColor
        }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: badge.severity
        font.pixelSize: 11
        font.family: Theme.fontFamily
        font.weight: Font.Bold
        color: "#FFFFFF"
    }
}
