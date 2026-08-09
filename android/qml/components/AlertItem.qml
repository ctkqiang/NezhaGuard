import QtQuick
import "../qml" as N

// 告警列表项
Rectangle {
    id: itemRoot
    width: parent.width
    height: 64
    radius: N.Theme.radiusMD
    color: mouseArea.containsMouse ? N.Theme.cardHover : N.Theme.card

    property string timestamp: ""
    property string message: ""
    property string severity: "信息"
    property string source: ""
    property string attackType: ""

    Rectangle {
        anchors.fill: parent
        radius: N.Theme.radiusMD
        color: "transparent"
        border.color: N.Theme.border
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
                case "严重": return N.Theme.critColor
                case "错误": return N.Theme.errorColor
                case "警告": return N.Theme.warnColor
                default:     return N.Theme.infoColor
            }
        }
    }

    Row {
        anchors.fill: parent
        anchors.margins: N.Theme.spacingMD
        spacing: N.Theme.spacingMD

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
                font.pixelSize: N.Theme.fontBody
                font.family: N.Theme.fontFamily
                font.weight: Font.Medium
                color: N.Theme.text
                elide: Text.ElideRight
                maximumLineCount: 1
                width: parent.width
            }

            Row {
                spacing: N.Theme.spacingSM

                Text {
                    text: itemRoot.attackType
                    font.pixelSize: N.Theme.fontSmall
                    font.family: N.Theme.fontFamily
                    color: N.Theme.strawberry
                    visible: itemRoot.attackType !== ""
                }

                Text {
                    text: "来自 " + itemRoot.source
                    font.pixelSize: N.Theme.fontSmall
                    font.family: N.Theme.fontFamily
                    color: N.Theme.muted
                }
            }
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: itemRoot.timestamp
            font.pixelSize: 10
            font.family: N.Theme.fontMono
            color: N.Theme.muted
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
