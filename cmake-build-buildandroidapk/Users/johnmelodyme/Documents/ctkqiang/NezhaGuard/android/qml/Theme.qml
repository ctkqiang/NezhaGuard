pragma Singleton

import QtQuick

QtObject {
    // ── 草莓奶霜 · 深色主题 · 男娘美学 ──
    readonly property color bg:           "#0C0A10"
    readonly property color sheet:        "#14101C"
    readonly property color card:         "#1C1628"
    readonly property color cardHover:    "#241E34"
    readonly property color border:       "#322840"
    readonly property color borderHover:  "#524060"
    readonly property color selected:     "#2A2038"
    readonly property color text:         "#F0EAF4"
    readonly property color muted:        "#9488A0"

    // ── 草莓色系 (主色调) ──
    readonly property color strawberry:   "#F298B0"
    readonly property color peachy:       "#F8B0A0"
    readonly property color rosy:         "#E888A0"
    readonly property color coral:        "#F06880"
    readonly property color cherry:       "#F05068"

    // ── 薰衣草系 (辅助色) ──
    readonly property color lilac:        "#C8A8F0"
    readonly property color iris:         "#B090E4"

    // ── 薄荷系 (安全色) ──
    readonly property color mint:         "#88D8BC"
    readonly property color matcha:       "#68C890"
    readonly property color sky:          "#98D0F4"

    // ── 语义色 ──
    readonly property color tangerine:    "#F09060"
    readonly property color cream:        "#FFFAFC"
    readonly property color mauve:        "#B498A8"

    // ── 严重级别色 ──
    readonly property color critColor:    "#F05068"  // 严重 - cherry
    readonly property color errorColor:   "#F09060"  // 错误 - tangerine
    readonly property color warnColor:    "#F298B0"  // 警告 - strawberry
    readonly property color infoColor:    "#88D8BC"  // 信息 - mint

    // ── 字体 ──
    readonly property string fontFamily:  "sans-serif"
    readonly property string fontMono:    "monospace"
    readonly property int fontH1:         24
    readonly property int fontH2:         20
    readonly property int fontH3:         16
    readonly property int fontBody:       14
    readonly property int fontSmall:      12
    readonly property int fontMonoSize:   11

    // ── 间距 ──
    readonly property int spacingXS:      4
    readonly property int spacingSM:      8
    readonly property int spacingMD:      12
    readonly property int spacingLG:      16
    readonly property int spacingXL:      24
    readonly property int spacingXXL:     32

    // ── 圆角 ──
    readonly property int radiusSM:       8
    readonly property int radiusMD:       14
    readonly property int radiusLG:       20
    readonly property int radiusXL:       28
    readonly property int radiusPill:     50

    // ── 底部导航栏 ──
    readonly property int navHeight:       64
    readonly property int statusBarHeight: 24

    // ── 动画时长 ──
    readonly property int animFast:        130
    readonly property int animNormal:      200
    readonly property int animSlow:        300
}
