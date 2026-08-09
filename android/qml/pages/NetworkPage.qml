import QtQuick
import QtQuick.Controls.Basic
import "../qml" as N

// 网络信息页面 · 协议统计 + 流量端点
Page {
    id: networkPage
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
            spacing: N.Theme.spacingLG
            topPadding: N.Theme.spacingLG

            Row {
                width: parent.width
                spacing: N.Theme.spacingMD

                Text { text: "🌐"; font.pixelSize: 24 }
                Text {
                    text: "网络信息"
                    font.pixelSize: N.Theme.fontH2
                    font.family: N.Theme.fontFamily
                    font.weight: Font.Bold
                    color: N.Theme.text
                }
            }

            // 协议统计卡片
            Text {
                text: "协议统计"
                font.pixelSize: N.Theme.fontH3
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text
            }

            Column {
                width: parent.width
                spacing: N.Theme.spacingSM

                Repeater {
                    model: {
                        if (!bridge) return [
                            { protocol: "TCP", count: 0 },
                            { protocol: "UDP", count: 0 },
                            { protocol: "ICMP", count: 0 },
                            { protocol: "HTTP", count: 0 },
                            { protocol: "其他", count: 0 }
                        ]
                        return bridge.networkStats
                    }

                    Rectangle {
                        width: parent.width
                        height: 52
                        radius: N.Theme.radiusMD
                        color: N.Theme.card
                        border.color: N.Theme.border; border.width: 1

                        Row {
                            anchors.fill: parent
                            anchors.margins: N.Theme.spacingMD
                            spacing: N.Theme.spacingMD

                            Rectangle {
                                anchors.verticalCenter: parent.verticalCenter
                                width: 8; height: 8; radius: 4
                                color: {
                                    switch (modelData.protocol) {
                                        case "TCP": return N.Theme.strawberry
                                        case "UDP": return N.Theme.lilac
                                        case "ICMP": return N.Theme.peachy
                                        case "HTTP": return N.Theme.sky
                                        default: return N.Theme.mint
                                    }
                                }
                            }

                            Text {
                                anchors.verticalCenter: parent.verticalCenter
                                text: modelData.protocol
                                font.pixelSize: N.Theme.fontBody
                                font.family: N.Theme.fontMono
                                font.weight: Font.Bold
                                color: N.Theme.text
                                width: 60
                            }

                            Rectangle {
                                anchors.verticalCenter: parent.verticalCenter
                                width: parent.parent.width - 150
                                height: 6
                                radius: 3
                                color: N.Theme.border

                                Rectangle {
                                    height: 6
                                    radius: 3
                                    color: {
                                        switch (modelData.protocol) {
                                            case "TCP": return N.Theme.strawberry
                                            case "UDP": return N.Theme.lilac
                                            case "ICMP": return N.Theme.peachy
                                            case "HTTP": return N.Theme.sky
                                            default: return N.Theme.mint
                                        }
                                    }
                                    width: {
                                        var max = 1000
                                        var ratio = Math.min((modelData.count || 0) / max, 1.0)
                                        return parent.width * ratio
                                    }

                                    Behavior on width { NumberAnimation { duration: 300 } }
                                }
                            }

                            Text {
                                anchors.verticalCenter: parent.verticalCenter
                                text: (modelData.count || 0).toLocaleString()
                                font.pixelSize: N.Theme.fontBody
                                font.family: N.Theme.fontMono
                                font.weight: Font.Bold
                                color: N.Theme.text
                                width: 60
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }
                }
            }

            // 设备信息
            Text {
                text: "设备网络"
                font.pixelSize: N.Theme.fontH3
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text
            }

            Rectangle {
                width: parent.width
                height: 80
                radius: N.Theme.radiusLG
                color: N.Theme.card
                border.color: N.Theme.border; border.width: 1

                Row {
                    anchors.centerIn: parent
                    spacing: N.Theme.spacingXXL

                    Column {
                        spacing: 4
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "主机名"
                            font.pixelSize: 10
                            font.family: N.Theme.fontFamily
                            color: N.Theme.muted
                        }
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: bridge ? bridge.deviceName : "--"
                            font.pixelSize: N.Theme.fontBody
                            font.family: N.Theme.fontFamily
                            font.weight: Font.Medium
                            color: N.Theme.text
                        }
                    }

                    Rectangle { width: 1; height: 36; color: N.Theme.border }

                    Column {
                        spacing: 4
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "局域网 IP"
                            font.pixelSize: 10
                            font.family: N.Theme.fontFamily
                            color: N.Theme.muted
                        }
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: bridge ? bridge.deviceIp : "--"
                            font.pixelSize: N.Theme.fontBody
                            font.family: N.Theme.fontMono
                            font.weight: Font.Medium
                            color: N.Theme.sky
                        }
                    }
                }
            }

            // 刷新按钮
            Rectangle {
                width: parent.width; height: 48; radius: N.Theme.radiusMD
                color: N.Theme.card
                border.color: N.Theme.strawberry; border.width: 1

                Text {
                    anchors.centerIn: parent
                    text: "刷新网络信息"
                    font.pixelSize: N.Theme.fontBody
                    font.family: N.Theme.fontFamily
                    color: N.Theme.strawberry
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        if (bridge) bridge.refreshNetworkInfo()
                    }
                }
            }

            Item { width: 1; height: 80 }
        }
    }
}
