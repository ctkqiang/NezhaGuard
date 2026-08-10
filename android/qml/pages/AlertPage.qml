import QtQuick
import QtQuick.Controls.Basic
import com.nezhaguard.siem

// 安全告警页面 · 完整告警列表 + 筛选
Page {
    id: alertPage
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

                Text { text: "🚨"; font.pixelSize: 24 }
                Text {
                    text: "安全告警"
                    font.pixelSize: Theme.fontH2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                    color: Theme.text
                }
                Item { width: parent.width - 200; height: 1 }
                Text {
                    text: bridge ? bridge.totalAlerts + " 条" : "0 条"
                    font.pixelSize: Theme.fontSmall
                    font.family: Theme.fontFamily
                    color: Theme.muted
                }
            }

            // 严重度筛选
            Row {
                width: parent.width
                spacing: Theme.spacingSM

                Repeater {
                    model: ["全部", "严重", "错误", "警告", "信息"]

                    Rectangle {
                        width: (parent.parent.width - Theme.spacingSM * 4) / 5
                        height: 36
                        radius: Theme.radiusPill
                        color: Theme.card
                        border.color: modelData === "全部" ? Theme.strawberry : Theme.border

                        Text {
                            anchors.centerIn: parent
                            text: modelData
                            font.pixelSize: Theme.fontSmall
                            font.family: Theme.fontFamily
                            font.weight: modelData === "全部" ? Font.Bold : Font.Normal
                            color: modelData === "全部" ? Theme.strawberry : Theme.text
                        }
                    }
                }
            }

            // 告警列表
            Repeater {
                model: {
                    if (!bridge) return []
                    var alerts = bridge.alertEntries
                    return alerts.slice(-40).reverse()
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
                width: parent.width; height: 120; radius: Theme.radiusLG
                color: "transparent"
                border.color: Theme.border; border.width: 1
                visible: !bridge || bridge.totalAlerts === 0

                Column {
                    anchors.centerIn: parent
                    spacing: Theme.spacingSM
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "🛡️"
                        font.pixelSize: 32
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "暂无安全告警"
                        font.pixelSize: Theme.fontBody
                        font.family: Theme.fontFamily
                        color: Theme.muted
                    }
                }
            }

            Item { width: 1; height: 80 }
        }
    }
}
