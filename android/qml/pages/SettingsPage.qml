import QtQuick
import QtQuick.Controls.Basic
import com.nezhaguard.siem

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
            spacing: Theme.spacingLG
            topPadding: Theme.spacingLG

            Row {
                width: parent.width
                spacing: Theme.spacingMD

                Text { text: "⚙️"; font.pixelSize: 24 }
                Text {
                    text: "系统设置"
                    font.pixelSize: Theme.fontH2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                    color: Theme.text
                }
            }

            // 引擎控制
            Text {
                text: "引擎控制"
                font.pixelSize: Theme.fontH3
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text
            }

            Grid {
                width: parent.width
                columns: 2
                spacing: Theme.spacingSM

                Rectangle {
                    width: (parent.width - Theme.spacingSM) / 2
                    height: 52
                    radius: Theme.radiusMD
                    color: Theme.matcha

                    Row {
                        anchors.centerIn: parent
                        spacing: Theme.spacingSM
                        Text { text: "▶️"; font.pixelSize: 16 }
                        Text {
                            text: "启动引擎"
                            font.pixelSize: Theme.fontBody
                            font.family: Theme.fontFamily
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
                    width: (parent.width - Theme.spacingSM) / 2
                    height: 52
                    radius: Theme.radiusMD
                    color: Theme.coral

                    Row {
                        anchors.centerIn: parent
                        spacing: Theme.spacingSM
                        Text { text: "⏹️"; font.pixelSize: 16 }
                        Text {
                            text: "停止引擎"
                            font.pixelSize: Theme.fontBody
                            font.family: Theme.fontFamily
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
                font.pixelSize: Theme.fontH3
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text
            }

            Row {
                width: parent.width
                spacing: Theme.spacingSM

                Repeater {
                    model: [
                        { label: "跟随系统", key: "auto" },
                        { label: "深色模式", key: "dark" },
                        { label: "浅色模式", key: "light" }
                    ]

                    Rectangle {
                        width: (parent.parent.width - Theme.spacingSM * 2) / 3
                        height: 44
                        radius: Theme.radiusPill
                        color: settingsPage.selectedTheme === modelData.key
                               ? Theme.selected : Theme.card
                        border.color: settingsPage.selectedTheme === modelData.key
                                      ? Theme.strawberry : Theme.border
                        border.width: settingsPage.selectedTheme === modelData.key ? 2 : 1

                        Text {
                            anchors.centerIn: parent
                            text: modelData.label
                            font.pixelSize: Theme.fontBody
                            font.family: Theme.fontFamily
                            font.weight: settingsPage.selectedTheme === modelData.key
                                         ? Font.Bold : Font.Normal
                            color: settingsPage.selectedTheme === modelData.key
                                   ? Theme.strawberry : Theme.text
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
                font.pixelSize: Theme.fontH3
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text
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
                    radius: Theme.radiusMD
                    color: Theme.card
                    border.color: Theme.border; border.width: 1

                    Row {
                        anchors.fill: parent
                        anchors.margins: Theme.spacingMD
                        spacing: Theme.spacingMD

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
                                font.pixelSize: Theme.fontBody
                                font.family: Theme.fontFamily
                                font.weight: Font.Medium
                                color: Theme.text
                            }
                            Text {
                                text: modelData.desc
                                font.pixelSize: 10
                                font.family: Theme.fontFamily
                                color: Theme.muted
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
                font.pixelSize: Theme.fontH3
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text
            }

            Rectangle {
                width: parent.width; height: 140; radius: Theme.radiusLG
                color: Theme.card
                border.color: Theme.border; border.width: 1

                Column {
                    anchors.centerIn: parent
                    spacing: Theme.spacingSM

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "哪吒网络安全 SIEM"
                        font.pixelSize: Theme.fontH3
                        font.family: Theme.fontFamily
                        font.weight: Font.Bold
                        color: Theme.strawberry
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: bridge ? bridge.appVersion : "v0.0.1"
                        font.pixelSize: Theme.fontBody
                        font.family: Theme.fontMono
                        color: Theme.muted
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "Qt for Android · C++26"
                        font.pixelSize: Theme.fontSmall
                        font.family: Theme.fontFamily
                        color: Theme.muted
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "© 2026 钟智强 · 哪吒网络安全"
                        font.pixelSize: 10
                        font.family: Theme.fontFamily
                        color: Theme.muted
                    }
                }
            }

            Item { width: 1; height: 80 }
        }
    }
}
