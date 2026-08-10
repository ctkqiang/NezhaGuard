import QtQuick
import QtQuick.Controls.Basic
import com.nezhaguard.siem

// 仪表盘页面 · 概览 + 统计卡片 + 雷达 + 最近告警
Page {
    id: dashboardPage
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

            // 标题栏
            Row {
                width: parent.width
                spacing: Theme.spacingMD

                Rectangle {
                    width: 40; height: 40; radius: Theme.radiusMD
                    color: Theme.strawberry
                    Text {
                        anchors.centerIn: parent
                        text: "NZ"
                        font.pixelSize: 16; font.weight: Font.Bold
                        font.family: Theme.fontFamily; color: "#FFFFFF"
                    }
                }

                Column {
                    Text {
                        text: "哪吒网络安全"
                        font.pixelSize: Theme.fontH2
                        font.family: Theme.fontFamily
                        font.weight: Font.Bold
                        color: Theme.text
                    }
                    Text {
                        text: bridge ? bridge.appVersion : "v0.0.1"
                        font.pixelSize: Theme.fontSmall
                        font.family: Theme.fontFamily
                        color: Theme.muted
                    }
                }

                Item { width: parent.width - 150; height: 1 }

                // 状态指示点
                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    width: 10; height: 10; radius: 5
                    color: Theme.matcha
                    SequentialAnimation on scale {
                        loops: Animation.Infinite
                        NumberAnimation { from: 1.0; to: 1.4; duration: 1200 }
                        NumberAnimation { from: 1.4; to: 1.0; duration: 1200 }
                    }
                }

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: "运行中"
                    font.pixelSize: Theme.fontSmall
                    font.family: Theme.fontFamily
                    color: Theme.matcha
                }
            }

            // 雷达扫描区域
            Rectangle {
                width: parent.width; height: 220; radius: Theme.radiusLG
                color: Theme.card
                border.color: Theme.border; border.width: 1

                RadarAnimation {
                    anchors.centerIn: parent
                    deviceCount: bridge ? bridge.runningServices : 0
                }
            }

            // 统计卡片网格 (2x2)
            Grid {
                width: parent.width
                columns: 2
                spacing: Theme.spacingMD

                StatCard {
                    width: (parent.width - Theme.spacingMD) / 2
                    title: "日志记录"
                    value: bridge ? bridge.totalLogs : 0
                    borderColor: Theme.strawberry
                    icon: "📋"
                }
                StatCard {
                    width: (parent.width - Theme.spacingMD) / 2
                    title: "安全告警"
                    value: bridge ? bridge.totalAlerts : 0
                    borderColor: Theme.coral
                    icon: "🚨"
                }
                StatCard {
                    width: (parent.width - Theme.spacingMD) / 2
                    title: "威胁事件"
                    value: bridge ? bridge.totalThreats : 0
                    borderColor: Theme.peachy
                    icon: "⚠️"
                }
                StatCard {
                    width: (parent.width - Theme.spacingMD) / 2
                    title: "运行服务"
                    value: bridge ? bridge.runningServices : 0
                    borderColor: Theme.mint
                    icon: "⚡"
                }
            }

            // 快速统计行
            Row {
                width: parent.width
                spacing: Theme.spacingSM

                Repeater {
                    model: [
                        { label: "Tor 拦截", key: "torBlocked" },
                        { label: "检测引擎", key: "engineCount" },
                        { label: "攻击类型", key: "attackTypesCount" }
                    ]

                    Rectangle {
                        width: (parent.parent.width - Theme.spacingSM * 2) / 3
                        height: 56
                        radius: Theme.radiusMD
                        color: Theme.card
                        border.color: Theme.border; border.width: 1

                        Column {
                            anchors.centerIn: parent
                            spacing: 2
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: bridge ? bridge[modelData.key] || 0 : 0
                                font.pixelSize: Theme.fontH3
                                font.family: Theme.fontFamily
                                font.weight: Font.Bold
                                color: Theme.lilac
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.label
                                font.pixelSize: 10
                                font.family: Theme.fontFamily
                                color: Theme.muted
                            }
                        }
                    }
                }
            }

            // 设备信息卡片
            Rectangle {
                width: parent.width; height: 56; radius: Theme.radiusMD
                color: Theme.card
                border.color: Theme.border; border.width: 1

                Row {
                    anchors.centerIn: parent
                    spacing: Theme.spacingXL

                    Column {
                        spacing: 2
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "设备名称"
                            font.pixelSize: 10; font.family: Theme.fontFamily
                            color: Theme.muted
                        }
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: bridge ? bridge.deviceName : "Unknown"
                            font.pixelSize: Theme.fontBody; font.family: Theme.fontFamily
                            font.weight: Font.Medium; color: Theme.text
                        }
                    }

                    Rectangle { width: 1; height: 32; color: Theme.border }

                    Column {
                        spacing: 2
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "IP 地址"
                            font.pixelSize: 10; font.family: Theme.fontFamily
                            color: Theme.muted
                        }
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: bridge ? bridge.deviceIp : "0.0.0.0"
                            font.pixelSize: Theme.fontBody; font.family: Theme.fontMono
                            font.weight: Font.Medium; color: Theme.sky
                        }
                    }
                }
            }

            // 最近告警标题
            Text {
                text: "最近安全告警"
                font.pixelSize: Theme.fontH3
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text
            }

            // 最近告警列表
            Column {
                width: parent.width
                spacing: Theme.spacingSM

                Repeater {
                    model: {
                        if (!bridge) return []
                        var alerts = bridge.alertEntries
                        return alerts.slice(-5).reverse()
                    }

                    AlertItem {
                        width: parent.width
                        timestamp: modelData.timestamp || ""
                        message: modelData.message || ""
                        severity: modelData.severity || "信息"
                        source: modelData.source || ""
                        attackType: modelData.attackType || ""
                    }
                }

                // 空态
                Rectangle {
                    width: parent.width; height: 64; radius: Theme.radiusMD
                    color: "transparent"
                    border.color: Theme.border; border.width: 1
                    visible: !bridge || bridge.totalAlerts === 0

                    Text {
                        anchors.centerIn: parent
                        text: "暂无安全告警，系统运行正常 ✨"
                        font.pixelSize: Theme.fontBody
                        font.family: Theme.fontFamily
                        color: Theme.muted
                    }
                }
            }

            // 底部留白
            Item { width: 1; height: 80 }
        }
    }

    // ── 连接刷新 ──
    Connections {
        target: bridge
        function onStatsChanged() { /* Flickable 自动重绘 */ }
        function onAlertEntriesChanged() { /* 模型自动通知 QML */ }
    }
}
