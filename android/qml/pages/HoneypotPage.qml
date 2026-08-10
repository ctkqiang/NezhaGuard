import QtQuick
import QtQuick.Controls.Basic
import com.nezhaguard.siem

// 蜜罐监控页面 · 攻击者会话记录
Page {
    id: honeypotPage
    property var bridge: null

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

                Text { text: "🪤"; font.pixelSize: 24 }
                Text {
                    text: "蜜罐监控"
                    font.pixelSize: Theme.fontH2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                    color: Theme.text
                }
                Item { width: parent.width - 200; height: 1 }
                Text {
                    text: bridge ? bridge.honeypotEntries.length + " 次命中" : "0 次"
                    font.pixelSize: Theme.fontSmall
                    font.family: Theme.fontFamily
                    color: Theme.muted
                }
            }

            // 蜜罐端口概览
            Grid {
                width: parent.width
                columns: 3
                spacing: Theme.spacingSM

                Repeater {
                    model: [
                        { port: 22,   service: "SSH" },
                        { port: 23,   service: "Telnet" },
                        { port: 3306, service: "MySQL" },
                        { port: 6379, service: "Redis" },
                        { port: 8080, service: "HTTP" },
                        { port: 8443, service: "HTTPS" },
                        { port: 5432, service: "PG" },
                        { port: 27017, service: "Mongo" },
                        { port: 9000, service: "QuestDB" }
                    ]

                    Rectangle {
                        width: (parent.parent.width - Theme.spacingSM * 2) / 3
                        height: 60
                        radius: Theme.radiusMD
                        color: Theme.card
                        border.color: Theme.border; border.width: 1

                        Column {
                            anchors.centerIn: parent
                            spacing: 2
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.port
                                font.pixelSize: Theme.fontH3
                                font.family: Theme.fontMono
                                font.weight: Font.Bold
                                color: Theme.strawberry
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.service
                                font.pixelSize: 10
                                font.family: Theme.fontFamily
                                color: Theme.muted
                            }
                        }
                    }
                }
            }

            // 攻击者会话列表
            Text {
                text: "攻击者会话"
                font.pixelSize: Theme.fontH3
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text
            }

            Repeater {
                model: {
                    if (!bridge) return []
                    var entries = bridge.honeypotEntries
                    return entries.slice(-30).reverse()
                }

                Rectangle {
                    width: parent.width
                    height: 72
                    radius: Theme.radiusMD
                    color: Theme.card
                    border.color: Theme.border; border.width: 1

                    Row {
                        anchors.fill: parent
                        anchors.margins: Theme.spacingMD
                        spacing: Theme.spacingMD

                        // 攻击者 IP 徽章
                        Rectangle {
                            anchors.verticalCenter: parent.verticalCenter
                            width: 100; height: 36; radius: Theme.radiusMD
                            color: Qt.rgba(0.94, 0.31, 0.41, 0.12)

                            Column {
                                anchors.centerIn: parent
                                spacing: 1
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: modelData.attackerIp || "--"
                                    font.pixelSize: 12
                                    font.family: Theme.fontMono
                                    font.weight: Font.Bold
                                    color: Theme.coral
                                }
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: modelData.geoInfo || "未知"
                                    font.pixelSize: 9
                                    font.family: Theme.fontFamily
                                    color: Theme.muted
                                }
                            }
                        }

                        Rectangle {
                            anchors.verticalCenter: parent.verticalCenter
                            width: 40; height: 22; radius: Theme.radiusPill
                            color: Qt.rgba(0.75, 0.53, 0.94, 0.12)

                            Text {
                                anchors.centerIn: parent
                                text: ":" + (modelData.port || 0)
                                font.pixelSize: 11
                                font.family: Theme.fontMono
                                font.weight: Font.Bold
                                color: Theme.lilac
                            }
                        }

                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.parent.width - 230
                            spacing: 2

                            Text {
                                text: modelData.payload || "(空载荷)"
                                font.pixelSize: 11
                                font.family: Theme.fontMono
                                color: Theme.text
                                elide: Text.ElideRight
                                maximumLineCount: 2
                                width: parent.width
                            }
                        }

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.timestamp || ""
                            font.pixelSize: 10
                            font.family: Theme.fontMono
                            color: Theme.muted
                            width: 48
                        }
                    }
                }
            }

            // 空态
            Rectangle {
                width: parent.width; height: 120; radius: Theme.radiusLG
                color: "transparent"
                border.color: Theme.border; border.width: 1
                visible: !bridge || bridge.honeypotEntries.length === 0

                Column {
                    anchors.centerIn: parent
                    spacing: Theme.spacingSM
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "🪤"
                        font.pixelSize: 32
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "暂无蜜罐命中记录"
                        font.pixelSize: Theme.fontBody
                        font.family: Theme.fontFamily
                        color: Theme.muted
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "蜜罐正在 9 个端口上监听"
                        font.pixelSize: Theme.fontSmall
                        font.family: Theme.fontFamily
                        color: Theme.muted
                    }
                }
            }

            Item { width: 1; height: 80 }
        }
    }
}
