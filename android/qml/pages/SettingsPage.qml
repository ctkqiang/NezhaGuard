import QtQuick
import QtQuick.Controls.Basic
import "../qml" as N

// 设置页面 · 引擎控制 + 主题 + 通知配置
Page {
    id: settingsPage
    property var bridge: null
    property string selectedTheme: "auto"

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: contentColumn.height + 80
        boundsBehavior: Flickable.StopAtBounds
        clip: true
        ScrollIndicator.vertical: ScrollIndicator {}

        Column {
            id: contentColumn
            width: parent.width - 32
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: N.Theme.spacingLG
            topPadding: N.Theme.spacingLG

            Row {
                width: parent.width
                spacing: N.Theme.spacingMD

                Text { text: "⚙️"; font.pixelSize: 24 }
                Text {
                    text: "系统设置"
                    font.pixelSize: N.Theme.fontH2
                    font.family: N.Theme.fontFamily
                    font.weight: Font.Bold
                    color: N.Theme.text
                }
            }

            // 引擎控制
            Text {
                text: "引擎控制"
                font.pixelSize: N.Theme.fontH3
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text
            }

            Grid {
                width: parent.width
                columns: 2
                spacing: N.Theme.spacingSM

                Rectangle {
                    width: (parent.width - N.Theme.spacingSM) / 2
                    height: 52
                    radius: N.Theme.radiusMD
                    color: N.Theme.matcha

                    Row {
                        anchors.centerIn: parent
                        spacing: N.Theme.spacingSM
                        Text { text: "▶️"; font.pixelSize: 16 }
                        Text {
                            text: "启动引擎"
                            font.pixelSize: N.Theme.fontBody
                            font.family: N.Theme.fontFamily
                            font.weight: Font.Bold
                            color: "#FFFFFF"
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: { if (bridge) bridge.startMonitoring() }
                    }
                }

                Rectangle {
                    width: (parent.width - N.Theme.spacingSM) / 2
                    height: 52
                    radius: N.Theme.radiusMD
                    color: N.Theme.coral

                    Row {
                        anchors.centerIn: parent
                        spacing: N.Theme.spacingSM
                        Text { text: "⏹️"; font.pixelSize: 16 }
                        Text {
                            text: "停止引擎"
                            font.pixelSize: N.Theme.fontBody
                            font.family: N.Theme.fontFamily
                            font.weight: Font.Bold
                            color: "#FFFFFF"
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: { if (bridge) bridge.stopMonitoring() }
                    }
                }
            }

            // 主题选择
            Text {
                text: "主题偏好"
                font.pixelSize: N.Theme.fontH3
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text
            }

            Row {
                width: parent.width
                spacing: N.Theme.spacingSM

                Repeater {
                    model: [
                        { label: "跟随系统", key: "auto" },
                        { label: "深色模式", key: "dark" },
                        { label: "浅色模式", key: "light" }
                    ]

                    Rectangle {
                        width: (parent.parent.width - N.Theme.spacingSM * 2) / 3
                        height: 44
                        radius: N.Theme.radiusPill
                        color: settingsPage.selectedTheme === modelData.key
                               ? N.Theme.selected : N.Theme.card
                        border.color: settingsPage.selectedTheme === modelData.key
                                      ? N.Theme.strawberry : N.Theme.border
                        border.width: settingsPage.selectedTheme === modelData.key ? 2 : 1

                        Text {
                            anchors.centerIn: parent
                            text: modelData.label
                            font.pixelSize: N.Theme.fontBody
                            font.family: N.Theme.fontFamily
                            font.weight: settingsPage.selectedTheme === modelData.key
                                         ? Font.Bold : Font.Normal
                            color: settingsPage.selectedTheme === modelData.key
                                   ? N.Theme.strawberry : N.Theme.text
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                settingsPage.selectedTheme = modelData.key
                                if (bridge) bridge.setSetting("app/theme", modelData.key)
                            }
                        }
                    }
                }
            }

            // 通知设置
            Text {
                text: "通知渠道"
                font.pixelSize: N.Theme.fontH3
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text
            }

            Repeater {
                model: [
                    { name: "系统通知", icon: "🔔", desc: "Android 原生通知推送" },
                    { name: "飞书", icon: "🐦", desc: "飞书机器人消息推送" },
                    { name: "钉钉", icon: "📌", desc: "钉钉群机器人消息" },
                    { name: "企业微信", icon: "💼", desc: "企业微信应用消息" },
                    { name: "Telegram", icon: "✈️", desc: "Telegram Bot 通知" },
                    { name: "Slack", icon: "💬", desc: "Slack Webhook 通知" },
                    { name: "Discord", icon: "🎮", desc: "Discord Webhook 通知" },
                    { name: "邮件", icon: "📧", desc: "SMTP 邮件告警通知" }
                ]

                Rectangle {
                    width: parent.width
                    height: 56
                    radius: N.Theme.radiusMD
                    color: N.Theme.card
                    border.color: N.Theme.border; border.width: 1

                    Row {
                        anchors.fill: parent
                        anchors.margins: N.Theme.spacingMD
                        spacing: N.Theme.spacingMD

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.icon
                            font.pixelSize: 20
                        }

                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.parent.width - 100
                            spacing: 2

                            Text {
                                text: modelData.name
                                font.pixelSize: N.Theme.fontBody
                                font.family: N.Theme.fontFamily
                                font.weight: Font.Medium
                                color: N.Theme.text
                            }
                            Text {
                                text: modelData.desc
                                font.pixelSize: 10
                                font.family: N.Theme.fontFamily
                                color: N.Theme.muted
                            }
                        }

                        Switch {
                            anchors.verticalCenter: parent.verticalCenter
                            checked: true
                        }
                    }
                }
            }

            // 关于信息
            Text {
                text: "关于"
                font.pixelSize: N.Theme.fontH3
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text
            }

            Rectangle {
                width: parent.width; height: 140; radius: N.Theme.radiusLG
                color: N.Theme.card
                border.color: N.Theme.border; border.width: 1

                Column {
                    anchors.centerIn: parent
                    spacing: N.Theme.spacingSM

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "哪吒网络安全 SIEM"
                        font.pixelSize: N.Theme.fontH3
                        font.family: N.Theme.fontFamily
                        font.weight: Font.Bold
                        color: N.Theme.strawberry
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: bridge ? bridge.appVersion : "v0.0.1"
                        font.pixelSize: N.Theme.fontBody
                        font.family: N.Theme.fontMono
                        color: N.Theme.muted
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "Qt for Android · C++26"
                        font.pixelSize: N.Theme.fontSmall
                        font.family: N.Theme.fontFamily
                        color: N.Theme.muted
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "© 2026 钟智强 · 哪吒网络安全"
                        font.pixelSize: 10
                        font.family: N.Theme.fontFamily
                        color: N.Theme.muted
                    }
                }
            }

            Item { width: 1; height: 80 }
        }
    }
}
