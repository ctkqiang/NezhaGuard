import QtQuick
import com.nezhaguard.siem

// 告警列表项
Rectangle {
    id: itemRoot
    width: parent.width
    height: 64
    radius: Theme.radiusMD
    color: mouseArea.containsMouse ? Theme.cardHover : Theme.card

    property string timestamp: ""
    property string message: ""
    property string severity: "信息"
    property string source: ""
    property string attackType: ""

    Rectangle {
        anchors.fill: parent
        radius: Theme.radiusMD
        color: "transparent"
        border.color: Theme.border
        border.width: 1
    }

    // 左侧严重度色条
    Rectangle {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.margins: 1
        width: 3
        radius: 2
        color: {
            switch (itemRoot.severity) {
                case "严重": return Theme.critColor
                case "错误": return Theme.errorColor
                case "警告": return Theme.warnColor
                default:     return Theme.infoColor
            }
        }
    }

    Row {
        anchors.fill: parent
        anchors.margins: Theme.spacingMD
        spacing: Theme.spacingMD

        SeverityBadge {
            anchors.verticalCenter: parent.verticalCenter
            severity: itemRoot.severity
            width: 48
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.parent.width - 120
            spacing: 2

            Text {
                text: itemRoot.message
                font.pixelSize: Theme.fontBody
                font.family: Theme.fontFamily
                font.weight: Font.Medium
                color: Theme.text
                elide: Text.ElideRight
                maximumLineCount: 1
                width: parent.width
            }

            Row {
                spacing: Theme.spacingSM

                Text {
                    text: itemRoot.attackType
                    font.pixelSize: Theme.fontSmall
                    font.family: Theme.fontFamily
                    color: Theme.strawberry
                    visible: itemRoot.attackType !== ""
                }

                Text {
                    text: "来自 " + itemRoot.source
                    font.pixelSize: Theme.fontSmall
                    font.family: Theme.fontFamily
                    color: Theme.muted
                }
            }
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: itemRoot.timestamp
            font.pixelSize: 10
            font.family: Theme.fontMono
            color: Theme.muted
            width: 48
            horizontalAlignment: Text.AlignRight
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
    }
}
