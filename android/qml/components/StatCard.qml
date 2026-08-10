import QtQuick
import QtQuick.Controls.Basic
import com.nezhaguard.siem

// 统计卡片 · 草莓奶霜风格 · 左侧彩色边框
Rectangle {
    id: card
    width: parent.width
    height: 80
    radius: Theme.radiusLG
    color: Theme.card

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
        radius: Theme.radiusLG
        color: "transparent"
        border.color: Theme.border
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
    property color borderColor: Theme.strawberry
    property string icon: ""

    MouseArea {
        anchors.fill: parent
        onClicked: {
            card.color = Theme.cardHover
            hoverTimer.restart()
        }
    }

    Timer {
        id: hoverTimer
        interval: 300
        onTriggered: card.color = Theme.card
    }

    Row {
        anchors.fill: parent
        anchors.leftMargin: Theme.spacingLG
        anchors.rightMargin: Theme.spacingLG
        spacing: Theme.spacingMD

        Column {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width * 0.65

            Text {
                text: card.title
                font.pixelSize: Theme.fontSmall
                font.family: Theme.fontFamily
                color: Theme.muted
                elide: Text.ElideRight
            }

            Text {
                text: card.value.toLocaleString()
                font.pixelSize: Theme.fontH1
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text

                NumberAnimation on opacity {
                    from: 0; to: 1; duration: Theme.animNormal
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
