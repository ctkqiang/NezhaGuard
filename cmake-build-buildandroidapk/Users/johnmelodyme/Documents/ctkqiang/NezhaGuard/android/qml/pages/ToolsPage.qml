import QtQuick
import QtQuick.Controls.Basic
import com.nezhaguard.siem

// 系统工具页面 · 移动端适配工具集
Page {
    id: toolsPage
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

                Text { text: "🔧"; font.pixelSize: 24 }
                Text {
                    text: "系统工具"
                    font.pixelSize: Theme.fontH2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                    color: Theme.text
                }
            }

            // 工具网格
            Grid {
                width: parent.width
                columns: 3
                spacing: Theme.spacingSM

                Repeater {
                    model: [
                        { name: "网络连接", icon: "🌐", tool: "netstat" },
                        { name: "进程列表", icon: "📋", tool: "ps" },
                        { name: "日志搜索", icon: "🔍", tool: "grep" },
                        { name: "命令执行", icon: "⚡", tool: "exec" },
                        { name: "登录失败", icon: "🔑", tool: "faillog" },
                        { name: "登录记录", icon: "📝", tool: "lastlog" },
                        { name: "历史命令", icon: "📜", tool: "history" },
                        { name: "已安装App", icon: "📱", tool: "installed_apps" },
                        { name: "系统日志", icon: "📒", tool: "journalctl" }
                    ]

                    Rectangle {
                        width: (parent.parent.width - Theme.spacingSM * 2) / 3
                        height: 84
                        radius: Theme.radiusMD
                        color: toolMouse.pressed ? Theme.selected : Theme.card
                        border.color: toolMouse.containsMouse ? Theme.borderHover : Theme.border
                        border.width: 1

                        Column {
                            anchors.centerIn: parent
                            spacing: Theme.spacingSM

                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.icon
                                font.pixelSize: 24
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.name
                                font.pixelSize: 11
                                font.family: Theme.fontFamily
                                color: Theme.text
                            }
                        }

                        MouseArea {
                            id: toolMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                if (bridge) bridge.runTool(modelData.tool)
                            }
                        }
                    }
                }
            }

            // 工具结果区域
            Text {
                text: "执行结果"
                font.pixelSize: Theme.fontH3
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text
            }

            Rectangle {
                width: parent.width; height: 24; radius: Theme.radiusPill
                color: Theme.card
                border.color: Theme.border; border.width: 1

                Text {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.rightMargin: Theme.spacingMD
                    text: "清空结果"
                    font.pixelSize: 11
                    font.family: Theme.fontFamily
                    color: Theme.strawberry
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        if (bridge) bridge.clearToolResults()
                    }
                }
            }

            Repeater {
                model: {
                    if (!bridge) return []
                    var results = bridge.toolResults
                    return results.slice(-20).reverse()
                }

                Rectangle {
                    width: parent.width
                    height: 56
                    radius: Theme.radiusSM
                    color: Theme.card
                    border.color: Theme.border; border.width: 1

                    Row {
                        anchors.fill: parent
                        anchors.margins: Theme.spacingMD
                        spacing: Theme.spacingMD

                        Rectangle {
                            anchors.verticalCenter: parent.verticalCenter
                            width: 8; height: 8; radius: 4
                            color: modelData.success ? Theme.matcha : Theme.coral
                        }

                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.parent.width - 140
                            spacing: 2

                            Text {
                                text: modelData.tool || ""
                                font.pixelSize: Theme.fontBody
                                font.family: Theme.fontFamily
                                font.weight: Font.Bold
                                color: Theme.text
                            }
                            Text {
                                text: modelData.output || ""
                                font.pixelSize: Theme.fontSmall
                                font.family: Theme.fontFamily
                                color: Theme.muted
                                elide: Text.ElideRight
                                maximumLineCount: 1
                                width: parent.width
                            }
                        }

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.time || ""
                            font.pixelSize: 10
                            font.family: Theme.fontMono
                            color: Theme.muted
                            width: 48
                            horizontalAlignment: Text.AlignRight
                        }
                    }
                }
            }

            Rectangle {
                width: parent.width; height: 100; radius: Theme.radiusLG
                color: "transparent"
                border.color: Theme.border; border.width: 1
                visible: !bridge || bridge.toolResults.length === 0

                Column {
                    anchors.centerIn: parent
                    spacing: Theme.spacingSM
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "🔧"
                        font.pixelSize: 28
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "选择工具开始诊断"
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
