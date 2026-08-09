import QtQuick
import QtQuick.Controls.Basic
import "../qml" as N

// 应用安全页面 · SBOM / Webshell / Shellcode 扫描
Page {
    id: securityPage
    property var bridge: null
    property string scanPath: "/sdcard/Documents"
    property int currentMode: 3  // 0=SBOM, 1=Webshell, 2=Shellcode, 3=全部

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

                Text { text: "🛡️"; font.pixelSize: 24 }
                Text {
                    text: "应用安全"
                    font.pixelSize: N.Theme.fontH2
                    font.family: N.Theme.fontFamily
                    font.weight: Font.Bold
                    color: N.Theme.text
                }
            }

            // 扫描模式选择
            Text {
                text: "扫描模式"
                font.pixelSize: N.Theme.fontH3
                font.family: N.Theme.fontFamily
                font.weight: Font.Bold
                color: N.Theme.text
            }

            Grid {
                width: parent.width
                columns: 2
                spacing: N.Theme.spacingSM

                Repeater {
                    model: [
                        { name: "SBOM / CVE", desc: "软件物料清单扫描", icon: "📦", mode: 0 },
                        { name: "Webshell", desc: "Webshell 恶意代码检测", icon: "🐚", mode: 1 },
                        { name: "Shellcode", desc: "Shellcode 字节模式检测", icon: "💉", mode: 2 },
                        { name: "全面扫描", desc: "同时运行所有检测引擎", icon: "🔍", mode: 3 }
                    ]

                    Rectangle {
                        width: (parent.parent.width - N.Theme.spacingSM) / 2
                        height: 88
                        radius: N.Theme.radiusLG
                        color: securityPage.currentMode === modelData.mode
                               ? Qt.rgba(0.949, 0.596, 0.690, 0.1) : N.Theme.card
                        border.color: securityPage.currentMode === modelData.mode
                                      ? N.Theme.strawberry : N.Theme.border
                        border.width: securityPage.currentMode === modelData.mode ? 2 : 1

                        Column {
                            anchors.centerIn: parent
                            spacing: 4

                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.icon
                                font.pixelSize: 24
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.name
                                font.pixelSize: N.Theme.fontBody
                                font.family: N.Theme.fontFamily
                                font.weight: Font.Bold
                                color: securityPage.currentMode === modelData.mode
                                       ? N.Theme.strawberry : N.Theme.text
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.desc
                                font.pixelSize: 10
                                font.family: N.Theme.fontFamily
                                color: N.Theme.muted
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: securityPage.currentMode = modelData.mode
                        }
                    }
                }
            }

            // 扫描路径
            Rectangle {
                width: parent.width; height: 48; radius: N.Theme.radiusMD
                color: N.Theme.card
                border.color: N.Theme.border; border.width: 1

                Row {
                    anchors.fill: parent
                    anchors.margins: N.Theme.spacingMD
                    spacing: N.Theme.spacingMD

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: "路径:"
                        font.pixelSize: N.Theme.fontSmall
                        font.family: N.Theme.fontFamily
                        color: N.Theme.muted
                    }

                    TextInput {
                        id: pathInput
                        anchors.verticalCenter: parent.verticalCenter
                        text: securityPage.scanPath
                        font.pixelSize: N.Theme.fontBody
                        font.family: N.Theme.fontMono
                        color: N.Theme.text
                        width: parent.parent.width - 160
                        onTextChanged: securityPage.scanPath = text
                    }
                }
            }

            // 开始扫描按钮
            Rectangle {
                width: parent.width; height: 52; radius: N.Theme.radiusLG
                color: bridge && bridge.isScanning
                       ? N.Theme.muted : N.Theme.strawberry
                opacity: bridge && bridge.isScanning ? 0.6 : 1.0

                Row {
                    anchors.centerIn: parent
                    spacing: N.Theme.spacingSM

                    SpinnerWidget {
                        anchors.verticalCenter: parent.verticalCenter
                        running: bridge ? bridge.isScanning : false
                        width: 24; height: 24
                        visible: bridge ? bridge.isScanning : false
                    }

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: bridge && bridge.isScanning ? "扫描中…" : "开始扫描"
                        font.pixelSize: N.Theme.fontH3
                        font.family: N.Theme.fontFamily
                        font.weight: Font.Bold
                        color: "#FFFFFF"
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    enabled: !(bridge && bridge.isScanning)
                    onClicked: {
                        if (!bridge) return
                        switch (securityPage.currentMode) {
                            case 0: bridge.runSbomScan(securityPage.scanPath); break
                            case 1: bridge.runWebshellScan(securityPage.scanPath); break
                            case 2: bridge.runShellcodeScan(securityPage.scanPath); break
                            case 3: bridge.runFullScan(securityPage.scanPath); break
                        }
                    }
                }
            }

            // 扫描结果占位区
            Rectangle {
                width: parent.width; height: 160; radius: N.Theme.radiusLG
                color: N.Theme.card
                border.color: N.Theme.border; border.width: 1

                Column {
                    anchors.centerIn: parent
                    spacing: N.Theme.spacingSM

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "📊"
                        font.pixelSize: 32
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "选择扫描模式并点击「开始扫描」"
                        font.pixelSize: N.Theme.fontBody
                        font.family: N.Theme.fontFamily
                        color: N.Theme.muted
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "支持 SBOM、Webshell、Shellcode 检测"
                        font.pixelSize: N.Theme.fontSmall
                        font.family: N.Theme.fontFamily
                        color: N.Theme.muted
                    }
                }
            }

            Item { width: 1; height: 80 }
        }
    }
}
