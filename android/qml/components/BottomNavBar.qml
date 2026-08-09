import QtQuick
import QtQuick.Controls.Basic
import "../qml" as N

// 底部导航栏 · 5 项 · 草莓粉选中态
Rectangle {
    id: navBar
    height: N.Theme.navHeight
    color: N.Theme.sheet

    property int currentIndex: 0
    signal tabSelected(int index)

    Rectangle {
        anchors.top: parent.top
        width: parent.width
        height: 1
        color: N.Theme.border
    }

    Row {
        anchors.fill: parent
        anchors.leftMargin: N.Theme.spacingXS
        anchors.rightMargin: N.Theme.spacingXS

        Repeater {
            model: [
                { name: "仪表盘", icon: "📊", idx: 0 },
                { name: "监控",   icon: "📋", idx: 1 },
                { name: "蜜罐",   icon: "🪤", idx: 2 },
                { name: "安全",   icon: "🛡️", idx: 3 },
                { name: "设置",   icon: "⚙️", idx: 4 }
            ]

            Item {
                width: navBar.width / 5
                height: parent.height

                Column {
                    anchors.centerIn: parent
                    spacing: 2

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: modelData.icon
                        font.pixelSize: modelData.idx === navBar.currentIndex ? 22 : 20
                        opacity: modelData.idx === navBar.currentIndex ? 1.0 : 0.45
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: modelData.name
                        font.pixelSize: 10
                        font.family: N.Theme.fontFamily
                        color: modelData.idx === navBar.currentIndex ? N.Theme.strawberry : N.Theme.muted
                        font.weight: modelData.idx === navBar.currentIndex ? Font.Bold : Font.Normal
                    }

                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: modelData.idx === navBar.currentIndex ? 20 : 0
                        height: 3
                        radius: 2
                        color: N.Theme.strawberry
                        Behavior on width { NumberAnimation { duration: 200 } }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        navBar.currentIndex = modelData.idx
                        navBar.tabSelected(modelData.idx)
                    }
                }
            }
        }
    }
}
