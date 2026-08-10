import QtQuick
import QtQuick.Controls.Basic
import com.nezhaguard.siem

// 日志监控页面 · 实时日志流
Page {
    id: logPage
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

            // 标题
            Row {
                width: parent.width
                spacing: Theme.spacingMD

                Text {
                    text: "📋"
                    font.pixelSize: 24
                }
                Text {
                    text: "日志监控"
                    font.pixelSize: Theme.fontH2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                    color: Theme.text
                }
                Item { width: parent.width - 200; height: 1 }
                Text {
                    text: bridge ? bridge.totalLogs + " 条" : "0 条"
                    font.pixelSize: Theme.fontSmall
                    font.family: Theme.fontFamily
                    color: Theme.muted
                }
            }

            // 筛选栏
            Row {
                width: parent.width
                spacing: Theme.spacingSM

                Repeater {
                    model: ["全部", "信息", "警告", "错误", "已启动"]

                    Rectangle {
                        width: (parent.parent.width - Theme.spacingSM * 4) / 5
                        height: 36
                        radius: Theme.radiusPill
                        color: filterBtn.hovered ? Theme.cardHover : Theme.card
                        border.color: Theme.border

                        Text {
                            anchors.centerIn: parent
                            text: modelData
                            font.pixelSize: Theme.fontSmall
                            font.family: Theme.fontFamily
                            color: Theme.text
                        }

                        MouseArea {
                            id: filterBtn
                            anchors.fill: parent
                            hoverEnabled: true
                        }
                    }
                }
            }

            // 日志列表
            Repeater {
                model: {
                    if (!bridge) return []
                    var logs = bridge.logEntries
                    return logs.slice(-30).reverse()
                }

                Rectangle {
                    width: parent.width
                    height: 56
                    radius: Theme.radiusSM
                    color: Theme.card
                    border.color: Theme.border
                    border.width: 1

                    Row {
                        anchors.fill: parent
                        anchors.margins: Theme.spacingMD
                        spacing: Theme.spacingMD

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.timestamp || ""
                            font.pixelSize: 10
                            font.family: Theme.fontMono
                            color: Theme.muted
                            width: 56
                        }

                        Rectangle {
                            anchors.verticalCenter: parent.verticalCenter
                            width: 6; height: 6; radius: 3
                            color: {
                                switch (modelData.level) {
                                    case "错误": return Theme.coral
                                    case "警告": return Theme.warnColor
                                    case "已启动": return Theme.mint
                                    default: return Theme.sky
                                }
                            }
                        }

                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.parent.width - 160
                            spacing: 2

                            Text {
                                text: modelData.message || ""
                                font.pixelSize: Theme.fontBody
                                font.family: Theme.fontFamily
                                color: {
                                    switch (modelData.level) {
                                        case "错误": return Theme.coral
                                        case "已启动": return Theme.mint
                                        default: return Theme.text
                                    }
                                }
                                elide: Text.ElideRight
                                maximumLineCount: 1
                                width: parent.width
                            }

                            Text {
                                text: modelData.source || ""
                                font.pixelSize: 10
                                font.family: Theme.fontFamily
                                color: Theme.muted
                            }
                        }

                        Rectangle {
                            anchors.verticalCenter: parent.verticalCenter
                            width: 48; height: 20; radius: Theme.radiusPill
                            color: {
                                switch (modelData.level) {
                                    case "错误": return Qt.rgba(0.94, 0.31, 0.41, 0.15)
                                    case "警告": return Qt.rgba(0.95, 0.60, 0.69, 0.15)
                                    case "已启动": return Qt.rgba(0.53, 0.85, 0.74, 0.15)
                                    default: return Qt.rgba(0.60, 0.82, 0.96, 0.15)
                                }
                            }

                            Text {
                                anchors.centerIn: parent
                                text: modelData.level || "信息"
                                font.pixelSize: 10
                                font.family: Theme.fontFamily
                                font.weight: Font.Medium
                                color: {
                                    switch (modelData.level) {
                                        case "错误": return Theme.coral
                                        case "警告": return Theme.warnColor
                                        case "已启动": return Theme.mint
                                        default: return Theme.sky
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Item { width: 1; height: 80 }
        }
    }
}
