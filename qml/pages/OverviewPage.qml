import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

ShowcasePage {
    id: root

    signal openSettings()
    signal openAbout()
    signal openReset()
    signal openPreview()
    signal openSceneWindow(string sceneKey)
    signal showSystemNotification(string title, string body)
    signal showToast(string message)

    title: qsTr("总览")
    subtitle: qsTr("先看结果，再看细节。这一页的关键缩略图都可以直接点开真实窗口，不再只是静态示意。")

    function channelHex(value) {
        const normalized = Math.max(0, Math.min(255, Math.round(Number(value) * 255)))
        const hex = normalized.toString(16).toUpperCase()
        return hex.length < 2 ? "0" + hex : hex
    }

    function colorHex(color) {
        return "#" + channelHex(color.r) + channelHex(color.g) + channelHex(color.b)
    }

    function systemAccentEntryByKey(key) {
        for (let i = 0; i < root.systemAccentRows.length; ++i) {
            if (root.systemAccentRows[i].key === key)
                return root.systemAccentRows[i]
        }
        return null
    }

    function applySystemAccent(accentEntry) {
        if (!accentEntry)
            return

        if (accentEntry.key === root.currentSystemAccentKey)
            Theme.useSystemAccent()
        else
            Theme.setAccentOverride(accentEntry.key, accentEntry.swatch)

        root.showToast(qsTr("活动色已切换为 %1。").arg(accentEntry.label))
    }

    function themeModeLabel(mode) {
        if (mode === "light")
            return qsTr("浅色")
        if (mode === "dark")
            return qsTr("深色")
        return qsTr("跟随系统")
    }

    function applyThemeMode(mode) {
        if (Theme.mode === mode)
            return

        Theme.mode = mode
        root.showToast(qsTr("主题已切换为 %1。").arg(root.themeModeLabel(mode)))
    }

    readonly property var metrics: [
        { label: qsTr("主要场景"), valueText: "6", description: qsTr("主壳、设置、数据、排版、组件、审计。"), metaText: qsTr("完整"), tone: Theme.accentBackground },
        { label: qsTr("标准窗口"), valueText: "2", description: qsTr("主窗口和标题栏预览窗都走 DTK 统一顶栏。"), metaText: qsTr("DTK"), tone: Theme.success },
        { label: qsTr("可见弹窗"), valueText: "3", description: qsTr("设置、关于、重置都保留 live 入口。"), metaText: qsTr("live"), tone: Theme.warning },
        { label: qsTr("桌面态"), valueText: qsTr("X11"), description: qsTr("当前环境可以直接拉起窗口做实机核验。"), metaText: qsTr("运行中"), tone: Theme.info }
    ]

    readonly property var systemAccentRows: DesktopDemoBridge ? DesktopDemoBridge.systemAccentPalette : []
    readonly property string currentSystemAccentKey: DesktopDemoBridge ? DesktopDemoBridge.currentSystemAccentKey : ""
    readonly property var selectedAccentEntry: {
        const selectedKey = Theme.accentUsesSystem ? root.currentSystemAccentKey : Theme.accentPresetKey
        return root.systemAccentEntryByKey(selectedKey)
    }
    readonly property string selectedAccentLabel: selectedAccentEntry ? selectedAccentEntry.label : qsTr("活动色")

    readonly property var semanticColorRows: [
        {
            tokenName: qsTr("信息"),
            valueText: root.colorHex(Theme.info),
            note: qsTr("用于引导、说明和低风险的状态提示。"),
            swatch: Theme.info
        },
        {
            tokenName: qsTr("成功"),
            valueText: root.colorHex(Theme.success),
            note: qsTr("用于完成、可用、已联通等正向结果。"),
            swatch: Theme.success
        },
        {
            tokenName: qsTr("警示"),
            valueText: root.colorHex(Theme.warning),
            note: qsTr("用于待处理、需要关注或节奏提醒。"),
            swatch: Theme.warning
        },
        {
            tokenName: qsTr("风险"),
            valueText: root.colorHex(Theme.danger),
            note: qsTr("用于破坏性动作、错误与高风险状态。"),
            swatch: Theme.danger
        }
    ]

    ResponsiveCardGrid {
        Layout.fillWidth: true
        minColumnWidth: Theme.metricTileMinWidth
        maxColumns: 4
        horizontalGap: Theme.contentGap
        verticalGap: Theme.contentGap

        Repeater {
            model: root.metrics

            MetricTile {
                required property int index
                required property var modelData
                Layout.fillWidth: true
                label: modelData.label
                valueText: modelData.valueText
                description: modelData.description
                metaText: modelData.metaText
                tone: modelData.tone
            }
        }
    }

    GridLayout {
        id: overviewIdentityBand
        Layout.fillWidth: true
        columns: width > 900 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, productIdentityCard.implicitHeight, semanticSupportCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: productIdentityCard
            Layout.fillWidth: true
            Layout.preferredHeight: overviewIdentityBand.equalizeCardHeights ? overviewIdentityBand.matchedCardHeight : implicitHeight
            title: qsTr("产品标识")
            subtitle: qsTr("把品牌识别集中成更紧凑的一张卡，避免和高信息量色板卡片并排时显得过薄。")

            RowLayout {
                Layout.fillWidth: true
                spacing: Theme.spacingLg

                Rectangle {
                    Layout.preferredWidth: 112
                    Layout.preferredHeight: 96
                    radius: 24
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.borderStrong

                    BrandLogo {
                        anchors.centerIn: parent
                        source: Qt.resolvedUrl("../assets/logo-mark.svg")
                        implicitWidth: 72
                        implicitHeight: 72
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: Theme.spacingXs

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("UOS Design Skill Demo")
                        color: Theme.textStrong
                        font.pixelSize: Theme.fontTitle
                        font.weight: Theme.fontWeightSemiBold
                        wrapMode: Text.WordWrap
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("标记结构直接映射“统一顶栏 + 多栏内容区 + 活动色焦点”的产品骨架，避免继续使用抽象占位几何。")
                        color: Theme.textSecondary
                        wrapMode: Text.WordWrap
                    }

                    Flow {
                        Layout.fillWidth: true
                        spacing: 8

                        Repeater {
                            model: [
                                qsTr("完整标记"),
                                qsTr("主界面锁定"),
                                qsTr("内容分栏语义")
                            ]

                            Rectangle {
                                required property string modelData
                                width: chipLabel.implicitWidth + 18
                                height: chipLabel.implicitHeight + 10
                                radius: height / 2
                                color: Theme.surface
                                border.width: 1
                                border.color: Theme.border

                                QQC2.Label {
                                    id: chipLabel
                                    anchors.centerIn: parent
                                    text: modelData
                                    color: Theme.textSecondary
                                    font.pixelSize: Theme.fontCaption
                                }
                            }
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: identityGrid.implicitHeight + 18
                radius: Theme.radiusMd
                color: Theme.surface
                border.width: 1
                border.color: Theme.border

                GridLayout {
                    id: identityGrid
                    anchors.fill: parent
                    anchors.margins: 9
                    columns: width > 300 ? 2 : 1
                    columnSpacing: 12
                    rowSpacing: 10

                    Repeater {
                        model: [
                            {
                                label: qsTr("主色来源"),
                                value: qsTr("DTK / 系统 highlight")
                            },
                            {
                                label: qsTr("品牌基调"),
                                value: qsTr("中性桌面底色 + 活动色驱动")
                            },
                            {
                                label: qsTr("小尺寸适配"),
                                value: qsTr("14px 到 20px 仍保留层次")
                            },
                            {
                                label: qsTr("使用位置"),
                                value: qsTr("顶栏、预览窗、设置入口")
                            }
                        ]

                        ColumnLayout {
                            required property var modelData
                            Layout.fillWidth: true
                            spacing: 2

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: modelData.label
                                color: Theme.textMuted
                                font.pixelSize: Theme.fontCaption
                                elide: Text.ElideRight
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: modelData.value
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontBody
                                font.weight: Theme.fontWeightMedium
                                wrapMode: Text.WordWrap
                            }
                        }
                    }
                }
            }
        }

        SectionCard {
            id: semanticSupportCard
            Layout.fillWidth: true
            Layout.preferredHeight: overviewIdentityBand.equalizeCardHeights ? overviewIdentityBand.matchedCardHeight : implicitHeight
            title: qsTr("语义辅助色")
            subtitle: qsTr("把结果语义集中成一张独立卡片，保持和产品标识区在同一视觉行内更稳定。")

            ResponsiveCardGrid {
                Layout.fillWidth: true
                minColumnWidth: 220
                maxColumns: 2
                horizontalGap: 12
                verticalGap: 12

                Repeater {
                    model: root.semanticColorRows

                    ColorTokenChip {
                        required property var modelData
                        Layout.fillWidth: true
                        tokenName: modelData.tokenName
                        valueText: modelData.valueText
                        note: modelData.note
                        swatch: modelData.swatch
                    }
                }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("活动色")
        subtitle: qsTr("完整读取系统活动色，并在同一区域直接切换浅色或深色主题。")

        QQC2.Label {
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            text: Theme.accentUsesSystem
                ? qsTr("当前：跟随系统 · %1 · %2 · 主题：%3")
                    .arg(root.selectedAccentLabel)
                    .arg(root.colorHex(Theme.accentBackground))
                    .arg(root.themeModeLabel(Theme.mode))
                : qsTr("当前：%1 · %2 · 主题：%3")
                    .arg(root.selectedAccentLabel)
                    .arg(root.colorHex(Theme.accentBackground))
                    .arg(root.themeModeLabel(Theme.mode))
            color: Theme.textSecondary
            elide: Text.ElideRight
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Flickable {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                Layout.alignment: Qt.AlignVCenter
                implicitHeight: 32
                contentWidth: accentSwatchRow.width
                contentHeight: accentSwatchRow.height
                clip: true
                boundsBehavior: Flickable.StopAtBounds
                interactive: contentWidth > width

                Row {
                    id: accentSwatchRow
                    spacing: 10

                    Repeater {
                        model: root.systemAccentRows

                        AccentSwatchButton {
                            required property var modelData
                            swatch: modelData.swatch
                            checked: Theme.accentUsesSystem
                                ? root.currentSystemAccentKey === modelData.key
                                : Theme.accentPresetKey === modelData.key
                            tooltipText: root.currentSystemAccentKey === modelData.key
                                ? qsTr("%1 · %2 · 当前系统").arg(modelData.label).arg(root.colorHex(modelData.swatch))
                                : qsTr("%1 · %2").arg(modelData.label).arg(root.colorHex(modelData.swatch))
                            onClicked: root.applySystemAccent(modelData)
                        }
                    }
                }
            }

            D.ButtonBox {
                Layout.alignment: Qt.AlignRight | Qt.AlignVCenter

                SymbolicToolButton {
                    hoverEnabled: true
                    checkable: true
                    checked: Theme.mode === "light"
                    text: qsTr("切换为浅色主题")
                    symbolSource: Qt.resolvedUrl("../assets/theme-light.svg")
                    QQC2.ToolTip.visible: hovered
                    QQC2.ToolTip.text: qsTr("浅色主题")
                    onClicked: root.applyThemeMode("light")
                }

                SymbolicToolButton {
                    hoverEnabled: true
                    checkable: true
                    checked: Theme.mode === "dark"
                    text: qsTr("切换为深色主题")
                    symbolSource: Qt.resolvedUrl("../assets/theme-dark.svg")
                    QQC2.ToolTip.visible: hovered
                    QQC2.ToolTip.text: qsTr("深色主题")
                    onClicked: root.applyThemeMode("dark")
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 80
            radius: Theme.radiusMd
            color: Theme.surface
            border.width: 1
            border.color: Theme.border

            RowLayout {
                anchors.fill: parent
                anchors.margins: 12
                spacing: 12

                Rectangle {
                    Layout.preferredWidth: 46
                    Layout.preferredHeight: 46
                    radius: 14
                    color: Theme.accentSurfaceStrong
                    border.width: 1
                    border.color: Theme.accentOutline

                    ThemedIcon {
                        anchors.centerIn: parent
                        source: Qt.resolvedUrl("../assets/logo-mark.svg")
                        color: Theme.accentBackground
                        implicitWidth: 22
                        implicitHeight: 22
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("当前活动色已同步到 logo、主操作和高亮状态。")
                        color: Theme.textStrong
                        font.weight: Theme.fontWeightMedium
                        elide: Text.ElideRight
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: root.colorHex(Theme.accentBackground)
                        color: Theme.textSecondary
                        elide: Text.ElideRight
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 110
                    Layout.preferredHeight: 36
                    radius: 12
                    color: Theme.accentBackground

                    QQC2.Label {
                        anchors.centerIn: parent
                        text: qsTr("主操作")
                        color: Theme.onAccent
                        font.weight: Theme.fontWeightMedium
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 110
                    Layout.preferredHeight: 36
                    radius: 12
                    color: Theme.accentSurface
                    border.width: 1
                    border.color: Theme.accentOutline

                    QQC2.Label {
                        anchors.centerIn: parent
                        text: qsTr("选中态")
                        color: Theme.accentForeground
                        font.weight: Theme.fontWeightMedium
                    }
                }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("菜单与通知首屏实验台")
        subtitle: qsTr("打开应用后第一屏就能直接验证应用内通知、右键菜单、完整菜单、图标菜单和纯文本菜单。")

        MenuNotificationShowcase {
            Layout.fillWidth: true
            onOpenSceneWindow: sceneKey => root.openSceneWindow(sceneKey)
            onShowSystemNotification: (title, body) => root.showSystemNotification(title, body)
            onShowToast: message => root.showToast(message)
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("关键界面效果")
        subtitle: qsTr("点击缩略图或按钮，直接打开对应的真实窗口界面。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: Theme.sceneCardMinWidth
            maxColumns: 2
            horizontalGap: Theme.sectionGap
            verticalGap: Theme.sectionGap

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("分组侧栏窗口")
                subtitle: qsTr("控制中心式分组导航，适合工作台和多类功能入口。")
                scene: "grouped-sidebar"
                badgeText: qsTr("真实窗口")
                badgeTone: "positive"
                actionText: qsTr("打开窗口")
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("grouped-sidebar")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("扁平侧栏窗口")
                subtitle: qsTr("不带分组标题的稳定侧栏，更贴近偏好和工具类界面。")
                scene: "flat-sidebar"
                badgeText: qsTr("真实窗口")
                badgeTone: "info"
                actionText: qsTr("打开窗口")
                accentTone: Theme.info
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("flat-sidebar")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("明细内容窗口")
                subtitle: qsTr("左侧列表到右侧详情区的真实联动，适合任务审阅类界面。")
                scene: "detail-content"
                badgeText: qsTr("真实窗口")
                badgeTone: "warning"
                actionText: qsTr("打开窗口")
                accentTone: Theme.warning
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("detail-content")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("数据内容窗口")
                subtitle: qsTr("趋势、表格和右栏摘要落在同一个完整桌面工作区内。")
                scene: "data-content"
                badgeText: qsTr("真实窗口")
                badgeTone: "positive"
                actionText: qsTr("打开窗口")
                accentTone: Theme.success
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("data-content")
            }
        }
    }

    GridLayout {
        id: overviewActionBand
        Layout.fillWidth: true
        columns: width > 900 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, quickLinksCard.implicitHeight, completionCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: quickLinksCard
            Layout.fillWidth: true
            Layout.preferredHeight: overviewActionBand.equalizeCardHeights ? overviewActionBand.matchedCardHeight : implicitHeight
            title: qsTr("快捷联动")
            subtitle: qsTr("保持几个直接入口，方便马上做桌面态核验。")

            GridLayout {
                Layout.fillWidth: true
                columns: width > 420 ? 2 : 1
                columnSpacing: 12
                rowSpacing: 12

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    text: qsTr("打开设置")
                    onClicked: root.openSettings()
                }

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    text: qsTr("打开关于")
                    onClicked: root.openAbout()
                }

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    text: qsTr("打开预览窗口")
                    onClicked: root.openPreview()
                }

                D.WarningButton {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    text: qsTr("重置示例")
                    onClicked: root.openReset()
                }
            }

            D.RecommandButton {
                text: qsTr("显示提示消息")
                onClicked: root.showToast(qsTr("总览页的联动入口正常。"))
            }
        }

        SectionCard {
            id: completionCard
            Layout.fillWidth: true
            Layout.preferredHeight: overviewActionBand.equalizeCardHeights ? overviewActionBand.matchedCardHeight : implicitHeight
            title: qsTr("当前完成度")
            subtitle: qsTr("把结构、控件、数据和视觉核验合成一个单一信号。")

            StatusRing {
                Layout.alignment: Qt.AlignHCenter
                value: 0.93
                valueText: "93"
                statusText: qsTr("已成形")
                subtitle: qsTr("现在更像真实桌面产品样板，而不是规则说明页。")
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                StatusBadge { text: qsTr("Scenes"); tone: "positive" }
                StatusBadge { text: qsTr("Dialogs"); tone: "info" }
                StatusBadge { text: qsTr("Data"); tone: "warning" }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("补充实验窗")
        subtitle: qsTr("这些补充场景也都可以直接点开真实窗口，不再保留静态示意。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: Theme.sceneCardMinWidth
            maxColumns: 4
            horizontalGap: Theme.sectionGap
            verticalGap: Theme.sectionGap

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("菜单与对话框")
                subtitle: qsTr("点击后可看到真实 DTK 菜单、桌面对话框和通知入口。")
                scene: "dialog"
                badgeText: qsTr("真实窗口")
                badgeTone: "warning"
                actionText: qsTr("打开窗口")
                accentTone: Theme.info
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("dialog-lab")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("排版实验窗")
                subtitle: qsTr("真实展示标题、正文、辅助文案、代码块和信息层级。")
                scene: "typography"
                badgeText: qsTr("真实窗口")
                badgeTone: "info"
                actionText: qsTr("打开窗口")
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("typography-content")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("空态恢复窗")
                subtitle: qsTr("空态会带真实恢复路径、提示消息和后续结果反馈。")
                scene: "empty"
                badgeText: qsTr("真实窗口")
                badgeTone: "positive"
                actionText: qsTr("打开窗口")
                accentTone: Theme.success
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("empty-state")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("控件实验窗")
                subtitle: qsTr("补齐输入、范围、菜单、通知和按钮形态的密集桌面场景。")
                scene: "settings"
                badgeText: qsTr("真实窗口")
                badgeTone: "info"
                actionText: qsTr("打开窗口")
                accentTone: Theme.warning
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("controls-lab")
            }
        }
    }
}
