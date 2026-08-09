import QtQuick
import QtQuick.Controls.Basic
import "../qml" as N

// 统计卡片 · 草莓奶霜风格 · 左侧彩色边框
Rectangle {
    id: card
    width: parent.width
    height: 80
    radius: N.Theme.radiusLG
    color: N.Theme.card

    // 左侧彩色边框
    Rectangle {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.margins: 1
        width: 4
        color: borderColor
        radius: 2
    }

    // 边框
    Rectangle {
        anchors.fill: parent
        radius: N.Theme.radiusLG
        color: "transparent"
        border.color: N.Theme.border
        border.width: 1
    }

    // 阴影
    layer.enabled: true
    layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: "#10000000"
        shadowBlur: 0.3
        shadowHorizontalOffset: 0
        shadowVerticalOffset: 2
    }

    property string title: ""
    property int value: 0
    property color borderColor: N.Theme.strawberry
    property string icon: ""

    MouseArea {
        anchors.fill: parent
        onClicked: {
            card.color = N.Theme.cardHover
            hoverTimer.restart()
        }
    }

    Timer {
        id: hoverTimer
        interval: 300
        onTriggered: card.color = N.Theme.card
    }

    Row {
        anchors.fill: parent
        anchors.leftMargin: N.Theme.spacingLG
        anchors.rightMargin: N.Theme.spacingLG
        spacing: N.Theme.spacingMD

        Column {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width * 0.65

            Text {
                text: card.title
                font.pixelSize: N.Theme.fontSmall
                font.family: N.Theme.fontFamily
                color: N.Theme.muted
                elide: Text.ElideRight
            }

            Text {
                text: card.value.toLocaleString()
                font.pixelSize: N.Theme.fontH1
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text

                NumberAnimation on opacity {
                    from: 0; to: 1; duration: N.Theme.animNormal
                    running: true
                }
            }
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: card.icon
            font.pixelSize: 28
            opacity: 0.6
        }
    }
}
