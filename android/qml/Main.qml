import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import com.nezhaguard.siem

// 哪吒网络安全 · Android 主界面
ApplicationWindow {
    id: mainWindow
    visible: true
    width: 412
    height: 915

    // ── 草莓奶霜深色背景 ──
    color: Theme.bg

    // ── 顶部状态栏 ──
    Rectangle {
        id: statusBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: Theme.statusBarHeight + 48
        color: Theme.sheet
        z: 10

        // 品牌横幅
        Row {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: Theme.spacingMD
            spacing: Theme.spacingSM

            Rectangle {
                width: 32; height: 32; radius: Theme.radiusSM
                color: Theme.strawberry
                Text {
                    anchors.centerIn: parent
                    text: "NZ"
                    font.pixelSize: 14; font.weight: Font.Bold
                    font.family: Theme.fontFamily; color: "#FFFFFF"
                }
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: {
                    switch (stackView.currentIndex) {
                        case 0: return "仪表盘"
                        case 1: return "监控中心"
                        case 2: return "蜜罐监控"
                        case 3: return "应用安全"
                        case 4: return "系统设置"
                        default: return "哪吒网络安全"
                    }
                }
                font.pixelSize: Theme.fontH3
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                color: Theme.text
            }

            Item { width: parent.width - 180; height: 1 }

            // 状态指示
            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: 8; height: 8; radius: 4
                color: Theme.matcha
                SequentialAnimation on scale {
                    loops: Animation.Infinite
                    NumberAnimation { from: 1.0; to: 1.4; duration: 1200 }
                    NumberAnimation { from: 1.4; to: 1.0; duration: 1200 }
                }
            }
        }
    }

    // ── 主内容区 (SwipeView 支持横向滑动切换) ──
    SwipeView {
        id: stackView
        anchors.top: statusBar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: bottomNav.top
        currentIndex: 0
        interactive: true
        clip: true

        // ── Tab 0: 仪表盘 ──
        DashboardPage {
            id: dashboardPage
            bridge: mainWindow.bridge
        }

        // ── Tab 1: 监控 (日志+告警+网络) ──
        SwipeView {
            id: monitorTabs
            interactive: true
            clip: true

            LogMonitorPage {
                bridge: mainWindow.bridge
            }
            AlertPage {
                bridge: mainWindow.bridge
            }
            NetworkPage {
                bridge: mainWindow.bridge
            }

            // 监控子页指示器
            PageIndicator {
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                count: monitorTabs.count
                currentIndex: monitorTabs.currentIndex
            }
        }

        // ── Tab 2: 蜜罐监控 ──
        HoneypotPage {
            id: honeypotPage
            bridge: mainWindow.bridge
        }

        // ── Tab 3: 应用安全 ──
        AppSecurityPage {
            id: securityPage
            bridge: mainWindow.bridge
        }

        // ── Tab 4: 系统设置 ──
        SettingsPage {
            id: settingsPage
            bridge: mainWindow.bridge
        }
    }

    // ── 页面指示器(仅仪表盘/蜜罐/安全/设置页) ──
    PageIndicator {
        id: pageIndicator
        anchors.bottom: bottomNav.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: Theme.spacingSM
        count: 5
        currentIndex: stackView.currentIndex
        interactive: true
        visible: stackView.currentIndex !== 1
    }

    // ── 底部导航栏 ──
    BottomNavBar {
        id: bottomNav
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        currentIndex: 0
        height: Theme.navHeight

        onTabSelected: function(index) {
            stackView.currentIndex = index
        }
    }

    // ── Toast 通知 ──
    Rectangle {
        id: toast
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: bottomNav.top
        anchors.bottomMargin: Theme.spacingMD
        width: toastText.contentWidth + 48
        height: 40
        radius: Theme.radiusPill
        color: Theme.cardHover
        border.color: Theme.strawberry
        border.width: 1
        opacity: 0
        z: 100

        Text {
            id: toastText
            anchors.centerIn: parent
            text: ""
            font.pixelSize: Theme.fontBody
            font.family: Theme.fontFamily
            color: Theme.text
        }

        SequentialAnimation {
            id: toastAnim
            PropertyAnimation { target: toast; property: "opacity"; to: 1.0; duration: 200 }
            PauseAnimation { duration: 2000 }
            PropertyAnimation { target: toast; property: "opacity"; to: 0.0; duration: 400 }
        }
    }

    function showToast(msg) {
        toastText.text = msg
        toastAnim.restart()
    }

    // ── C++ Bridge ──
    property var bridge: null

    Connections {
        target: bridge
        function onToastMessage(message) {
            mainWindow.showToast(message)
        }
    }
}
