import QtQuick
import QtQuick.Controls.Basic
import "../qml" as N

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
            spacing: N.Theme.spacingLG
            topPadding: N.Theme.spacingLG

            Row {
                width: parent.width
                spacing: N.Theme.spacingMD

                Text { text: "🔧"; font.pixelSize: 24 }
                Text {
                    text: "系统工具"
                    font.pixelSize: N.Theme.fontH2
                    font.family: N.Theme.fontFamily
                    font.weight: Font.Bold
                    color: N.Theme.text
                }
            }

            // 工具网格
            Grid {
                width: parent.width
                columns: 3
                spacing: N.Theme.spacingSM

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
                        width: (parent.parent.width - N.Theme.spacingSM * 2) / 3
                        height: 84
                        radius: N.Theme.radiusMD
                        color: toolMouse.pressed ? N.Theme.selected : N.Theme.card
                        border.color: toolMouse.containsMouse ? N.Theme.borderHover : N.Theme.border
                        border.width: 1

                        Column {
                            anchors.centerIn: parent
                            spacing: N.Theme.spacingSM

                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.icon
                                font.pixelSize: 24
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.name
                                font.pixelSize: 11
                                font.family: N.Theme.fontFamily
                                color: N.Theme.text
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
                font.pixelSize: N.Theme.fontH3
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text
            }

            Rectangle {
                width: parent.width; height: 24; radius: N.Theme.radiusPill
                color: N.Theme.card
                border.color: N.Theme.border; border.width: 1

                Text {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.rightMargin: N.Theme.spacingMD
                    text: "清空结果"
                    font.pixelSize: 11
                    font.family: N.Theme.fontFamily
                    color: N.Theme.strawberry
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
                    radius: N.Theme.radiusSM
                    color: N.Theme.card
                    border.color: N.Theme.border; border.width: 1

                    Row {
                        anchors.fill: parent
                        anchors.margins: N.Theme.spacingMD
                        spacing: N.Theme.spacingMD

                        Rectangle {
                            anchors.verticalCenter: parent.verticalCenter
                            width: 8; height: 8; radius: 4
                            color: modelData.success ? N.Theme.matcha : N.Theme.coral
                        }

                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.parent.width - 140
                            spacing: 2

                            Text {
                                text: modelData.tool || ""
                                font.pixelSize: N.Theme.fontBody
                                font.family: N.Theme.fontFamily
                                font.weight: Font.Bold
                                color: N.Theme.text
                            }
                            Text {
                                text: modelData.output || ""
                                font.pixelSize: N.Theme.fontSmall
                                font.family: N.Theme.fontFamily
                                color: N.Theme.muted
                                elide: Text.ElideRight
                                maximumLineCount: 1
                                width: parent.width
                            }
                        }

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.time || ""
                            font.pixelSize: 10
                            font.family: N.Theme.fontMono
                            color: N.Theme.muted
                            width: 48
                            horizontalAlignment: Text.AlignRight
                        }
                    }
                }
            }

            Rectangle {
                width: parent.width; height: 100; radius: N.Theme.radiusLG
                color: "transparent"
                border.color: N.Theme.border; border.width: 1
                visible: !bridge || bridge.toolResults.length === 0

                Column {
                    anchors.centerIn: parent
                    spacing: N.Theme.spacingSM
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "🔧"
                        font.pixelSize: 28
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "选择工具开始诊断"
                        font.pixelSize: N.Theme.fontBody
                        font.family: N.Theme.fontFamily
                        color: N.Theme.muted
                    }
                }
            }

            Item { width: 1; height: 80 }
        }
    }
}
