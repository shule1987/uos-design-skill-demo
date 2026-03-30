import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

ShowcasePage {
    id: root

    signal openSettings()
    signal openAbout()
    signal openPreview()
    signal openReset()
    signal openSceneWindow(string sceneKey)
    signal showSystemNotification(string title, string body)
    signal showToast(string message)

    title: qsTr("控件")
    subtitle: qsTr("把输入、选择、范围、状态和操作控件直接接到一个 live 工作台上，控件变化会立刻映射到右侧效果。")

    QtObject {
        id: controlState

        property string workspaceName: "UOS Design Lab"
        property string endpoint: "https://api.design.local"
        property string password: ""
        property string searchText: ""
        property string plainTextField: "header-glass"
        property string ipv4Address: "192.168.10.24"
        property int themeIndex: 0
        property int densityIndex: 1
        property int refreshMinutes: 15
        property int parallelJobs: 4
        property int validationScore: 84
        property int previewScale: 100
        property int environmentIndex: 1
        property int channelIndex: 0
        property int tabIndex: 0
        property int displayModeIndex: 1
        property int componentTabIndex: 0
        property int stackSurfaceIndex: 0
        property int swipeSurfaceIndex: 0
        property int dialValue: 46
        property int singleLineCurrentIndex: 1
        property int doubleLineCurrentIndex: 0
        property int treeCurrentIndex: 2
        property bool autoSync: true
        property bool compactRows: true
        property bool pushNotification: false
        property bool crashCollection: true
        property string notes: qsTr("在这里输入更长的说明、反馈记录或批注，用来验证多行输入和长文本排版。")
        property string lastMenuAction: qsTr("尚未触发任何菜单动作")
        property string lastNotificationAction: qsTr("尚未触发通知")
        property string lastSurfaceAction: qsTr("尚未触发任何桌面表面")
        property string lastOverlayAction: qsTr("尚未触发任何弹层")
    }

    readonly property var themeOptions: [
        { label: qsTr("跟随系统") },
        { label: qsTr("浅色模式") },
        { label: qsTr("深色模式") }
    ]

    readonly property var densityOptions: [
        { label: qsTr("紧凑") },
        { label: qsTr("均衡") },
        { label: qsTr("舒展") }
    ]

    readonly property var environmentOptions: [
        { label: qsTr("开发") },
        { label: qsTr("预发布") },
        { label: qsTr("生产") }
    ]

    readonly property var channelOptions: [
        { label: qsTr("系统通知") },
        { label: qsTr("企业 IM") },
        { label: qsTr("邮件摘要") }
    ]

    readonly property var displayModeOptions: [
        { label: qsTr("列表") },
        { label: qsTr("分栏") },
        { label: qsTr("看板") }
    ]

    readonly property var inputStateOptions: [
        { label: qsTr("默认") },
        { label: qsTr("紧凑") },
        { label: qsTr("强调") }
    ]

    readonly property var iconActionOptions: [
        { label: qsTr("总览"), icon: Qt.resolvedUrl("../assets/overview.svg") },
        { label: qsTr("设备"), icon: Qt.resolvedUrl("../assets/devices.svg") },
        { label: qsTr("审计"), icon: Qt.resolvedUrl("../assets/audit.svg") },
        { label: qsTr("窗口"), icon: Qt.resolvedUrl("../assets/window.svg") }
    ]

    readonly property var settingsControlFamilies: [
        { label: "Settings.ComboBox", tone: "info" },
        { label: "Settings.LineEdit", tone: "positive" },
        { label: "Settings.CheckBox", tone: "warning" }
    ]

    readonly property var sceneLauncherOptions: [
        { label: qsTr("控件实验窗"), key: "controls-lab" },
        { label: qsTr("菜单与对话框"), key: "dialog-lab" },
        { label: qsTr("排版实验窗"), key: "typography-content" },
        { label: qsTr("空态恢复窗"), key: "empty-state" }
    ]

    readonly property var singleLineListItems: [
        { title: qsTr("统一顶栏实现"), meta: qsTr("主规则") },
        { title: qsTr("滚动条贴边约束"), meta: qsTr("已开启") },
        { title: qsTr("卡片栅格审计"), meta: qsTr("4 条") },
        { title: qsTr("视觉回归快照"), meta: qsTr("今日") }
    ]

    readonly property var doubleLineListItems: [
        {
            title: qsTr("内容区 underlap 校验"),
            subtitle: qsTr("检查滚动内容是否在 frosted header 下连续通过，而不是被额外工具栏截断。"),
            badge: qsTr("进行中"),
            tone: "info"
        },
        {
            title: qsTr("工具栏拖拽恢复"),
            subtitle: qsTr("模糊层加入后，验证窗口拖拽命中区和交互区是否仍然分离正确。"),
            badge: qsTr("已修复"),
            tone: "positive"
        },
        {
            title: qsTr("运行时几何审计"),
            subtitle: qsTr("覆盖文本重叠、横向裁切、内容越界和卡片内边距不足等阻断项。"),
            badge: qsTr("阻断"),
            tone: "warning"
        }
    ]

    readonly property var treeListItems: [
        { title: qsTr("窗口规范"), depth: 0, meta: qsTr("3 条") },
        { title: qsTr("Header frosted overlay"), depth: 1, meta: qsTr("RGB 跟主背景一致") },
        { title: qsTr("ScrollView 贴边滚动"), depth: 1, meta: qsTr("无外缝") },
        { title: qsTr("卡片等高规则"), depth: 0, meta: qsTr("40% 阈值") },
        { title: qsTr("近高卡片补齐"), depth: 1, meta: qsTr("多列生效") },
        { title: qsTr("缩略图弱对比"), depth: 1, meta: qsTr("辅助信息") }
    ]

    readonly property int catalogListRowHeight: controlState.compactRows ? 44 : 52
    readonly property int catalogDetailRowHeight: controlState.compactRows ? 68 : 80

    readonly property string currentThemeLabel: root.themeOptions[controlState.themeIndex].label
    readonly property string currentDensityLabel: root.densityOptions[controlState.densityIndex].label
    readonly property string currentEnvironmentLabel: root.environmentOptions[controlState.environmentIndex].label
    readonly property string currentChannelLabel: root.channelOptions[controlState.channelIndex].label
    readonly property string currentDisplayModeLabel: root.displayModeOptions[controlState.displayModeIndex].label
    readonly property int previewRowHeight: (controlState.compactRows ? 34 : 42) + controlState.densityIndex * 8
    readonly property int throughputScore: Math.min(100, 26 + controlState.parallelJobs * 8 + (controlState.autoSync ? 18 : 0) + (controlState.pushNotification ? 8 : 0) + (controlState.crashCollection ? 6 : 0))

    ListModel {
        id: auditChecklistModel

        ListElement {
            ruleTitle: qsTr("文字不能重叠")
            summary: qsTr("阻断任何标题、按钮和徽章之间的视觉重叠。")
            checkedValue: true
        }

        ListElement {
            ruleTitle: qsTr("横向内容不能裁切")
            summary: qsTr("所有动态文本都要显式 wrap 或 elide，不能碰运气。")
            checkedValue: true
        }

        ListElement {
            ruleTitle: qsTr("内容不能越出宿主区域")
            summary: qsTr("卡片、列表、预览和视口边界都必须守住。")
            checkedValue: true
        }

        ListElement {
            ruleTitle: qsTr("卡片内边距不少于 6px")
            summary: qsTr("底层卡片和内部元素之间至少保留基础 breathing room。")
            checkedValue: true
        }
    }

    function themeIndexForMode(mode) {
        if (mode === "light")
            return 1
        if (mode === "dark")
            return 2
        return 0
    }

    function applyThemeIndex(index) {
        controlState.themeIndex = index
        Theme.mode = index === 1 ? "light" : index === 2 ? "dark" : "system"
    }

    function toggleAuditChecklistItem(index, checked) {
        auditChecklistModel.setProperty(index, "checkedValue", checked)
    }

    function overlaySurfaceParent() {
        return root.Window.window && root.Window.window.contentItem
            ? root.Window.window.contentItem
            : root
    }

    function mapToOverlay(item, x, y) {
        const host = root.overlaySurfaceParent()
        if (!item || !host || typeof item.mapToItem !== "function")
            return Qt.point(0, 0)
        return item.mapToItem(host, x, y)
    }

    function openOverlayPopup(triggerItem) {
        const point = root.mapToOverlay(triggerItem, 0, triggerItem.height + 10)
        overlayInfoPopup.x = Math.round(point.x)
        overlayInfoPopup.y = Math.round(point.y)
        overlayInfoPopup.open()
        controlState.lastOverlayAction = qsTr("已打开页内 Popup")
    }

    function showOverlayToolTip(triggerItem, message) {
        overlaySurfaceToolTip.text = message
        const point = root.mapToOverlay(triggerItem,
                                        Math.max(0, Math.round((triggerItem.width - overlaySurfaceToolTip.implicitWidth) / 2)),
                                        -42)
        overlaySurfaceToolTip.x = Math.round(point.x)
        overlaySurfaceToolTip.y = Math.max(0, Math.round(point.y))
        overlaySurfaceToolTip.visible = true
        controlState.lastOverlayAction = qsTr("已显示 ToolTip")
    }

    function hideOverlayToolTip() {
        overlaySurfaceToolTip.visible = false
    }

    Connections {
        target: Theme

        function onModeChanged() {
            const nextIndex = root.themeIndexForMode(Theme.mode)
            if (controlState.themeIndex !== nextIndex)
                controlState.themeIndex = nextIndex
        }
    }

    Component.onCompleted: controlState.themeIndex = root.themeIndexForMode(Theme.mode)

    Component {
        id: stackOverviewSurface

        Rectangle {
            radius: Theme.radiusMd
            color: Theme.surface
            border.width: 1
            border.color: Theme.border

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 14
                spacing: 6

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("概览堆栈页")
                    color: Theme.textStrong
                    font.pixelSize: Theme.fontBody
                    font.weight: Theme.fontWeightMedium
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("适合承载摘要、入口和第一屏关键指标。")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }

                StatusBadge {
                    text: qsTr("总览")
                    tone: "info"
                }
            }
        }
    }

    Component {
        id: stackInspectSurface

        Rectangle {
            radius: Theme.radiusMd
            color: Theme.withAlpha(Theme.warning, Theme.dark ? 0.18 : 0.10)
            border.width: 1
            border.color: Theme.withAlpha(Theme.warning, 0.24)

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 14
                spacing: 6

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("检查堆栈页")
                    color: Theme.textStrong
                    font.pixelSize: Theme.fontBody
                    font.weight: Theme.fontWeightMedium
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("适合装载校验列表、问题详情和二级状态切换。")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }

                StatusBadge {
                    text: qsTr("审计")
                    tone: "warning"
                }
            }
        }
    }

    Component {
        id: stackDeliverSurface

        Rectangle {
            radius: Theme.radiusMd
            color: Theme.withAlpha(Theme.success, Theme.dark ? 0.18 : 0.10)
            border.width: 1
            border.color: Theme.withAlpha(Theme.success, 0.24)

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 14
                spacing: 6

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("交付堆栈页")
                    color: Theme.textStrong
                    font.pixelSize: Theme.fontBody
                    font.weight: Theme.fontWeightMedium
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("适合承载结果回执、发布动作和后续路径。")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }

                StatusBadge {
                    text: qsTr("发布")
                    tone: "positive"
                }
            }
        }
    }

    D.Menu {
        id: actionMenu

        D.MenuItem {
            text: qsTr("打开设置")
            onTriggered: {
                controlState.lastMenuAction = text
                root.openSettings()
            }
        }

        D.MenuItem {
            text: qsTr("打开关于")
            onTriggered: {
                controlState.lastMenuAction = text
                root.openAbout()
            }
        }

        D.MenuItem {
            text: qsTr("打开预览窗口")
            onTriggered: {
                controlState.lastMenuAction = text
                root.openPreview()
            }
        }

        D.MenuSeparator { }

        D.Menu {
            title: qsTr("主题")

            D.MenuItem {
                text: qsTr("跟随系统")
                checkable: true
                checked: controlState.themeIndex === 0
                onTriggered: {
                    controlState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(0)
                }
            }

            D.MenuItem {
                text: qsTr("浅色模式")
                checkable: true
                checked: controlState.themeIndex === 1
                onTriggered: {
                    controlState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(1)
                }
            }

            D.MenuItem {
                text: qsTr("深色模式")
                checkable: true
                checked: controlState.themeIndex === 2
                onTriggered: {
                    controlState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(2)
                }
            }
        }

        D.MenuSeparator { }

        D.MenuItem {
            text: qsTr("重置示例")
            onTriggered: {
                controlState.lastMenuAction = text
                root.openReset()
            }
        }
    }

    D.Menu {
        id: statusMenu

        D.MenuItem {
            text: qsTr("切换到开发环境")
            onTriggered: {
                controlState.lastMenuAction = text
                controlState.environmentIndex = 0
            }
        }

        D.MenuItem {
            text: qsTr("切换到预发布环境")
            onTriggered: {
                controlState.lastMenuAction = text
                controlState.environmentIndex = 1
            }
        }

        D.MenuItem {
            text: qsTr("切换到生产环境")
            onTriggered: {
                controlState.lastMenuAction = text
                controlState.environmentIndex = 2
            }
        }
    }

    D.Menu {
        id: iconMenu

        D.MenuItem {
            text: qsTr("打开窗口结构")
            icon.source: Qt.resolvedUrl("../assets/window.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                root.openSceneWindow("grouped-sidebar")
            }
        }

        D.MenuItem {
            text: qsTr("打开控件实验窗")
            icon.source: Qt.resolvedUrl("../assets/devices.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                root.openSceneWindow("controls-lab")
            }
        }

        D.MenuItem {
            text: qsTr("打开数据内容窗")
            icon.source: Qt.resolvedUrl("../assets/chart.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                root.openSceneWindow("data-content")
            }
        }
    }

    D.Menu {
        id: completeMenu

        D.MenuItem {
            text: qsTr("总览")
            icon.source: Qt.resolvedUrl("../assets/overview.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                root.showToast(qsTr("已从完整菜单触发总览动作。"))
            }
        }

        D.MenuItem {
            text: qsTr("控件")
            icon.source: Qt.resolvedUrl("../assets/devices.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                root.showToast(qsTr("已从完整菜单触发控件动作。"))
            }
        }

        D.Menu {
            title: qsTr("主题")

            D.MenuItem {
                text: qsTr("跟随系统")
                checkable: true
                checked: controlState.themeIndex === 0
                onTriggered: {
                    controlState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(0)
                }
            }

            D.MenuItem {
                text: qsTr("浅色模式")
                checkable: true
                checked: controlState.themeIndex === 1
                onTriggered: {
                    controlState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(1)
                }
            }

            D.MenuItem {
                text: qsTr("深色模式")
                checkable: true
                checked: controlState.themeIndex === 2
                onTriggered: {
                    controlState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(2)
                }
            }
        }

        D.MenuSeparator { }

        D.MenuItem {
            text: qsTr("应用内通知")
            icon.source: Qt.resolvedUrl("../assets/task.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                controlState.lastNotificationAction = qsTr("已从完整菜单触发应用内通知")
                root.showToast(qsTr("完整菜单的应用内通知已触发。"))
            }
        }

        D.MenuItem {
            text: qsTr("系统通知")
            icon.source: Qt.resolvedUrl("../assets/audit.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                controlState.lastNotificationAction = qsTr("已从完整菜单触发系统通知")
                root.showSystemNotification(qsTr("UOS Design Skill Demo"), qsTr("完整菜单已触发真实系统通知。"))
            }
        }
    }

    D.Menu {
        id: contextMenu

        D.MenuItem {
            text: qsTr("应用内通知")
            icon.source: Qt.resolvedUrl("../assets/task.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                controlState.lastNotificationAction = qsTr("已从右键菜单触发应用内通知")
                root.showToast(qsTr("右键菜单的应用内通知已触发。"))
            }
        }

        D.MenuItem {
            text: qsTr("系统通知")
            icon.source: Qt.resolvedUrl("../assets/audit.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                controlState.lastMenuAction = text
                controlState.lastNotificationAction = qsTr("已从右键菜单触发系统通知")
                root.showSystemNotification(qsTr("UOS Design Skill Demo"), qsTr("右键菜单已触发真实系统通知。"))
            }
        }

        D.MenuSeparator { }

        D.MenuItem {
            text: qsTr("清空记录")
            onTriggered: {
                controlState.lastMenuAction = text
                controlState.notes = ""
            }
        }
    }

    D.Popup {
        id: overlayInfoPopup

        parent: root.overlaySurfaceParent()
        modal: false
        focus: true
        width: 248
        padding: 12
        closePolicy: QQC2.Popup.CloseOnEscape
                     | QQC2.Popup.CloseOnPressOutside
                     | QQC2.Popup.CloseOnReleaseOutside

        background: Item {
            D.FloatingPanel {
                anchors.fill: parent
                opacity: 0.0
            }

            Rectangle {
                anchors.fill: parent
                radius: Theme.radiusMd
                color: Theme.popupBg
                border.width: 1
                border.color: Theme.border
            }
        }

        contentItem: ColumnLayout {
            spacing: 8

            QQC2.Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: qsTr("页内 Popup")
                color: Theme.textStrong
                font.pixelSize: Theme.fontBody
                font.weight: Theme.fontWeightMedium
                wrapMode: Text.WordWrap
            }

            QQC2.Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: qsTr("这类弹层适合承载局部说明、快捷动作和轻量确认。")
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                StatusBadge {
                    text: qsTr("FloatingPanel")
                    tone: "info"
                }

                StatusBadge {
                    text: qsTr("局部弹层")
                    tone: "positive"
                }
            }

            D.Button {
                Layout.fillWidth: true
                Layout.maximumWidth: 180
                text: qsTr("关闭 Popup")
                onClicked: overlayInfoPopup.close()
            }
        }
    }

    D.Popup {
        id: overlayConfirmPopup

        parent: root.overlaySurfaceParent()
        width: 360
        modal: true
        focus: true
        padding: 18
        closePolicy: QQC2.Popup.CloseOnEscape

        background: Item {
            D.FloatingPanel {
                anchors.fill: parent
                opacity: 0.0
            }

            Rectangle {
                anchors.fill: parent
                radius: Theme.radiusLg
                color: Theme.popupBg
                border.width: 1
                border.color: Theme.border
            }
        }

        contentItem: ColumnLayout {
            spacing: 10

            QQC2.Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: qsTr("阻断式 Popup")
                color: Theme.textStrong
                font.pixelSize: Theme.fontTitle
                font.weight: Theme.fontWeightMedium
                wrapMode: Text.WordWrap
            }

            QQC2.Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: qsTr("需要在局部确认但又不值得单独拉起桌面对话框时，可以使用 modal Popup。")
                color: Theme.textPrimary
                wrapMode: Text.WordWrap
            }

            QQC2.Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: qsTr("这里保留确认和取消两条最小路径。")
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 150
                    text: qsTr("取消")
                    onClicked: {
                        controlState.lastOverlayAction = qsTr("已取消阻断式 Popup")
                        overlayConfirmPopup.close()
                    }
                }

                D.RecommandButton {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 150
                    text: qsTr("确认")
                    onClicked: {
                        controlState.lastOverlayAction = qsTr("已确认阻断式 Popup")
                        overlayConfirmPopup.close()
                    }
                }
            }
        }
    }

    D.Drawer {
        id: overlaySideDrawer

        parent: root.overlaySurfaceParent()
        edge: Qt.RightEdge
        modal: false
        interactive: true
        width: 308
        height: parent ? parent.height : root.height

        onOpened: controlState.lastOverlayAction = qsTr("已打开侧边 Drawer")
        onClosed: {
            if (controlState.lastOverlayAction === qsTr("已打开侧边 Drawer"))
                controlState.lastOverlayAction = qsTr("已关闭侧边 Drawer")
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            QQC2.Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: qsTr("侧边 Drawer")
                color: Theme.textStrong
                font.pixelSize: Theme.fontTitle
                font.weight: Theme.fontWeightMedium
                wrapMode: Text.WordWrap
            }

            QQC2.Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: qsTr("适合承载临时筛选、局部导航和不值得单独开窗的次级操作。")
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 96
                radius: Theme.radiusMd
                color: Theme.surface
                border.width: 1
                border.color: Theme.border

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 6

                    QQC2.Label {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        text: qsTr("当前环境：%1").arg(root.currentEnvironmentLabel)
                        color: Theme.textStrong
                        elide: Text.ElideRight
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        text: qsTr("显示模式：%1").arg(root.currentDisplayModeLabel)
                        color: Theme.textSecondary
                        wrapMode: Text.WordWrap
                    }
                }
            }

            D.Button {
                Layout.fillWidth: true
                Layout.maximumWidth: 180
                text: qsTr("关闭 Drawer")
                onClicked: overlaySideDrawer.close()
            }
        }
    }

    D.ToolTip {
        id: overlaySurfaceToolTip

        parent: root.overlaySurfaceParent()
        visible: false
        delay: 0
        timeout: -1
        text: ""
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("真实实验窗")
        subtitle: qsTr("这里的缩略图都会打开对应的真实窗口，用来核验控件、菜单、通知、排版和空态恢复。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: Theme.sceneCardMinWidth
            maxColumns: 4
            horizontalGap: Theme.sectionGap
            verticalGap: Theme.sectionGap

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("控件实验窗")
                subtitle: qsTr("输入、选择、状态、按钮、菜单和通知集中在一个真实工作窗里。")
                scene: "settings"
                badgeText: qsTr("真实窗口")
                badgeTone: "info"
                actionText: qsTr("打开窗口")
                accentTone: Theme.info
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("controls-lab")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("菜单与对话框")
                subtitle: qsTr("真实 DTK 菜单、应用内通知、系统通知和桌面对话框。")
                scene: "dialog"
                badgeText: qsTr("真实窗口")
                badgeTone: "warning"
                actionText: qsTr("打开窗口")
                accentTone: Theme.warning
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("dialog-lab")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("排版实验窗")
                subtitle: qsTr("标题、正文、说明、代码和信息块在真实内容区里的层级关系。")
                scene: "typography"
                badgeText: qsTr("真实窗口")
                badgeTone: "positive"
                actionText: qsTr("打开窗口")
                accentTone: Theme.accentBackground
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("typography-content")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("空态恢复窗")
                subtitle: qsTr("空态不是一张图，而是带恢复动作、反馈和后续路径的真实界面。")
                scene: "empty"
                badgeText: qsTr("真实窗口")
                badgeTone: "positive"
                actionText: qsTr("打开窗口")
                accentTone: Theme.success
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("empty-state")
            }
        }
    }

    GridLayout {
        id: controlsInputBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, inputControlCard.implicitHeight, instantPreviewCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: inputControlCard
            Layout.fillWidth: true
            Layout.preferredHeight: controlsInputBand.equalizeCardHeights ? controlsInputBand.matchedCardHeight : implicitHeight
            title: qsTr("输入与范围控件")
            subtitle: qsTr("文本、检索、下拉、滑条和单选组合在同一个表单里。")

            GridLayout {
                Layout.fillWidth: true
                columns: width > 460 ? 2 : 1
                columnSpacing: 14
                rowSpacing: 14

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("工作区名称")
                        color: Theme.textPrimary
                    }

                    D.LineEdit {
                        Layout.fillWidth: true
                        text: controlState.workspaceName
                        placeholderText: qsTr("请输入工作区名")
                        onTextChanged: controlState.workspaceName = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("服务地址")
                        color: Theme.textPrimary
                    }

                    D.LineEdit {
                        Layout.fillWidth: true
                        text: controlState.endpoint
                        placeholderText: qsTr("https://")
                        onTextChanged: controlState.endpoint = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("管理员密码")
                        color: Theme.textPrimary
                    }

                    D.PasswordEdit {
                        Layout.fillWidth: true
                        text: controlState.password
                        placeholderText: qsTr("请输入密码")
                        onTextChanged: controlState.password = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("侧栏搜索")
                        color: Theme.textPrimary
                    }

                    D.SearchEdit {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 360
                        text: controlState.searchText
                        placeholderText: activeFocus ? qsTr("搜索页面、控件或规则") : ""
                        onTextChanged: controlState.searchText = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true

                        QQC2.Label {
                            text: qsTr("规则命中度")
                            color: Theme.textPrimary
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            horizontalAlignment: Text.AlignRight
                            text: "%1%".arg(controlState.validationScore)
                            color: Theme.textSecondary
                            elide: Text.ElideRight
                        }
                    }

                    D.Slider {
                        Layout.fillWidth: true
                        from: 40
                        to: 100
                        value: controlState.validationScore
                        onValueChanged: controlState.validationScore = Math.round(value)
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true

                        QQC2.Label {
                            text: qsTr("预览缩放")
                            color: Theme.textPrimary
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            horizontalAlignment: Text.AlignRight
                            text: "%1%".arg(controlState.previewScale)
                            color: Theme.textSecondary
                            elide: Text.ElideRight
                        }
                    }

                    D.Slider {
                        Layout.fillWidth: true
                        from: 85
                        to: 125
                        value: controlState.previewScale
                        onValueChanged: controlState.previewScale = Math.round(value)
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 10

                QQC2.Label {
                    text: qsTr("目标环境")
                    color: Theme.textPrimary
                }

                // uos-design: allow-wrapped-mutually-exclusive-group Qt 6.8 + local DTK 6.7 nested D.ButtonBox in this gallery card fails at runtime with "Cannot assign object to list property buttons"; keep a single-row ToolButton fallback until the local grouped control path is stable.
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 18

                    Repeater {
                        model: root.environmentOptions

                        D.RadioButton {
                            required property int index
                            required property var modelData
                            text: modelData.label
                            checked: controlState.environmentIndex === index
                            onClicked: controlState.environmentIndex = index
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                StatusBadge {
                    text: root.currentThemeLabel
                    tone: "info"
                }

                StatusBadge {
                    text: root.currentDensityLabel
                    tone: "warning"
                }

                StatusBadge {
                    text: root.currentChannelLabel
                    tone: "positive"
                }
            }
        }

        SectionCard {
            id: instantPreviewCard
            Layout.fillWidth: true
            Layout.preferredHeight: controlsInputBand.equalizeCardHeights ? controlsInputBand.matchedCardHeight : implicitHeight
            title: qsTr("即时效果预览")
            subtitle: qsTr("字段、密度、开关和滑条会立刻影响这个桌面工作台片段。")

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 334
                radius: Theme.radiusLg
                color: Theme.surface
                border.width: 1
                border.color: Theme.border
                clip: true

                Item {
                    anchors.fill: parent
                    anchors.margins: 16
                    scale: controlState.previewScale / 100
                    transformOrigin: Item.TopLeft

                    Rectangle {
                        anchors.fill: parent
                        radius: Theme.radiusLg
                        color: Theme.cardBg
                        border.width: 1
                        border.color: Theme.border
                    }

                    Rectangle {
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.right: parent.right
                        height: 46
                        radius: Theme.radiusLg
                        color: Theme.surfaceElevated
                    }

                    RowLayout {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.leftMargin: 14
                        anchors.rightMargin: 14
                        anchors.topMargin: 10
                        spacing: 12

                        BrandLogo {
                            source: Qt.resolvedUrl("../assets/logo-mark.svg")
                            implicitWidth: 20
                            implicitHeight: 20
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 1

                            QQC2.Label {
                                text: controlState.workspaceName.length > 0 ? controlState.workspaceName : qsTr("未命名工作区")
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontBody
                                font.weight: Theme.fontWeightMedium
                                elide: Text.ElideRight
                            }

                            QQC2.Label {
                                text: root.currentEnvironmentLabel + " · " + root.currentThemeLabel
                                color: Theme.textSecondary
                                font.pixelSize: Theme.fontCaption
                            }
                        }

                        StatusBadge {
                            text: controlState.autoSync ? qsTr("自动同步") : qsTr("手动同步")
                            tone: controlState.autoSync ? "positive" : "warning"
                        }
                    }

                    Rectangle {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.topMargin: 62
                        height: 76
                        radius: Theme.radiusMd
                        color: Theme.withAlpha(Theme.accentBackground, Theme.dark ? 0.18 : 0.10)
                        border.width: 1
                        border.color: Theme.withAlpha(Theme.accentBackground, 0.24)
                    }

                    ColumnLayout {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.topMargin: 78
                        anchors.leftMargin: 16
                        anchors.rightMargin: 16
                        spacing: 6

                        QQC2.Label {
                            text: qsTr("目标端点")
                            color: Theme.textSecondary
                            font.pixelSize: Theme.fontCaption
                        }

                        QQC2.Label {
                            text: controlState.endpoint.length > 0 ? controlState.endpoint : qsTr("等待输入地址")
                            color: Theme.textStrong
                            font.pixelSize: Theme.fontBody
                            font.weight: Theme.fontWeightMedium
                            elide: Text.ElideMiddle
                        }

                        QQC2.Label {
                            text: controlState.searchText.length > 0 ? qsTr("当前搜索：%1").arg(controlState.searchText) : qsTr("未设置任何筛选词，展示完整工作台视图。")
                            color: Theme.textSecondary
                            font.pixelSize: Theme.fontCaption
                            elide: Text.ElideRight
                        }
                    }

                    ColumnLayout {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.topMargin: 154
                        anchors.leftMargin: 14
                        anchors.rightMargin: 14
                        spacing: 8

                        Repeater {
                            model: 4

                            Rectangle {
                                required property int index
                                width: parent ? parent.width : 0
                                height: root.previewRowHeight
                                radius: Theme.radiusMd
                                color: index === 0 ? Theme.withAlpha(Theme.accentBackground, Theme.dark ? 0.20 : 0.12) : Theme.surfaceSubtle
                                border.width: 1
                                border.color: index === 0 ? Theme.withAlpha(Theme.accentBackground, 0.24) : Theme.border

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 12
                                    anchors.rightMargin: 12
                                    spacing: 10

                                    Rectangle {
                                        width: 12
                                        height: 12
                                        radius: 6
                                        color: index === 0 ? Theme.accentBackground : Theme.withAlpha(Theme.textMuted, 0.36)
                                    }

                                    ColumnLayout {
                                        Layout.fillWidth: true
                                        spacing: 4

                                        QQC2.Label {
                                            Layout.fillWidth: true
                                            text: index === 0 ? qsTr("统一顶栏核验") : index === 1 ? qsTr("侧栏连续性检查") : index === 2 ? qsTr("表格密度同步") : qsTr("反馈路径回放")
                                            color: Theme.textStrong
                                            font.pixelSize: Theme.fontCaption
                                            font.weight: Theme.fontWeightMedium
                                            elide: Text.ElideRight
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            height: 6
                                            radius: 3
                                            color: Theme.withAlpha(Theme.textMuted, 0.16)

                                            Rectangle {
                                                width: parent.width * Math.min(0.98, (controlState.validationScore - index * 9) / 100)
                                                height: parent.height
                                                radius: 3
                                                color: index === 0 ? Theme.accentBackground : index === 1 ? Theme.info : index === 2 ? Theme.warning : Theme.success
                                            }
                                        }
                                    }

                                    QQC2.Label {
                                        text: "%1%".arg(Math.max(46, controlState.validationScore - index * 9))
                                        color: Theme.textSecondary
                                        font.pixelSize: Theme.fontCaption
                                    }
                                }
                            }
                        }
                    }
                }
            }

            GridLayout {
                Layout.fillWidth: true
                columns: 3
                columnSpacing: 10
                rowSpacing: 10

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 74
                    radius: Theme.radiusMd
                    color: Theme.surface

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 4

                        QQC2.Label {
                            text: qsTr("列表密度")
                            color: Theme.textSecondary
                            font.pixelSize: Theme.fontCaption
                        }

                        QQC2.Label {
                            text: root.currentDensityLabel
                            color: Theme.textStrong
                            font.pixelSize: Theme.fontBody
                            font.weight: Theme.fontWeightMedium
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 74
                    radius: Theme.radiusMd
                    color: Theme.surface

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 4

                        QQC2.Label {
                            text: qsTr("并发任务")
                            color: Theme.textSecondary
                            font.pixelSize: Theme.fontCaption
                        }

                        QQC2.Label {
                            text: "%1".arg(controlState.parallelJobs)
                            color: Theme.textStrong
                            font.pixelSize: Theme.fontBody
                            font.weight: Theme.fontWeightMedium
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 74
                    radius: Theme.radiusMd
                    color: Theme.surface

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 4

                        QQC2.Label {
                            text: qsTr("通知通道")
                            color: Theme.textSecondary
                            font.pixelSize: Theme.fontCaption
                        }

                        QQC2.Label {
                            text: root.currentChannelLabel
                            color: Theme.textStrong
                            font.pixelSize: Theme.fontBody
                            font.weight: Theme.fontWeightMedium
                            elide: Text.ElideRight
                        }
                    }
                }
            }
        }
    }

    GridLayout {
        id: controlsMenuBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, tabInputCard.implicitHeight, menuLabCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: tabInputCard
            Layout.fillWidth: true
            Layout.preferredHeight: controlsMenuBand.equalizeCardHeights ? controlsMenuBand.matchedCardHeight : implicitHeight
            title: qsTr("标签、多行输入与按钮形态")
            subtitle: qsTr("继续补足标签页、多行文本和不同按钮形态的真实交互。")

            D.ButtonBox {
                Layout.fillWidth: true

                D.ToolButton {
                    text: qsTr("说明")
                    hoverEnabled: true
                    checkable: true
                    checked: controlState.tabIndex === 0
                    onClicked: controlState.tabIndex = 0
                }

                D.ToolButton {
                    text: qsTr("记录")
                    hoverEnabled: true
                    checkable: true
                    checked: controlState.tabIndex === 1
                    onClicked: controlState.tabIndex = 1
                }

                D.ToolButton {
                    text: qsTr("反馈")
                    hoverEnabled: true
                    checkable: true
                    checked: controlState.tabIndex === 2
                    onClicked: controlState.tabIndex = 2
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 116
                radius: Theme.radiusMd
                color: Theme.surface
                border.width: 1
                border.color: Theme.border

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 14
                    spacing: 8

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: controlState.tabIndex === 0
                            ? qsTr("这一组标签页用于验证内容切换、层级和状态同步。")
                            : controlState.tabIndex === 1
                                ? qsTr("当前可以在下方文本域中输入更长的记录内容。")
                                : qsTr("这里更适合承载动作反馈、通知摘要和次级状态说明。")
                        color: Theme.textStrong
                        wrapMode: Text.WordWrap
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: controlState.tabIndex === 0
                            ? qsTr("标签页不应该只是装饰，它需要驱动真实内容变化。")
                            : controlState.tabIndex === 1
                                ? qsTr("多行文本输入可以承载批注、日志和说明性内容。")
                                : qsTr("按钮、进度和通知可以在同一区域形成完整闭环。")
                        color: Theme.textSecondary
                        wrapMode: Text.WordWrap
                    }
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 120

                Rectangle {
                    anchors.fill: parent
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border
                    clip: true

                    TextEdit {
                        id: controlNotesEdit
                        anchors.fill: parent
                        anchors.margins: 12
                        text: controlState.notes
                        wrapMode: TextEdit.Wrap
                        color: Theme.textPrimary
                        font.pixelSize: Theme.fontBody
                        selectByMouse: true
                        onTextChanged: controlState.notes = text
                    }

                    QQC2.Label {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: 12
                        visible: controlNotesEdit.length === 0
                        text: qsTr("输入批注、日志或更长的说明")
                        color: Theme.textMuted
                        wrapMode: Text.WordWrap
                    }
                }
            }

            GridLayout {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                columns: Theme.gridColumns(width, 156, 4, 12, 2)
                columnSpacing: 12
                rowSpacing: 12

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    text: qsTr("普通按钮")
                    onClicked: root.showToast(qsTr("普通按钮已触发。"))
                }

                D.RoundButton {
                    Layout.fillWidth: true
                    text: qsTr("圆形动作")
                    onClicked: root.showToast(qsTr("圆形按钮已触发。"))
                }

                D.RecommandButton {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    text: qsTr("主按钮")
                    onClicked: root.showToast(qsTr("主按钮已触发。"))
                }

                D.WarningButton {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    text: qsTr("警告按钮")
                    onClicked: root.openReset()
                }
            }
        }

        SectionCard {
            id: menuLabCard
            Layout.fillWidth: true
            Layout.preferredHeight: controlsMenuBand.equalizeCardHeights ? controlsMenuBand.matchedCardHeight : implicitHeight
            title: qsTr("菜单与通知实验室")
            subtitle: qsTr("这里集中展示 DTK 菜单、右键菜单、应用内通知和真实系统通知。")

            MenuButtonFlow {

                D.Button {
                    id: actionMenuButton
                    text: qsTr("纯文本菜单")
                    onClicked: actionMenu.popup(actionMenuButton, Qt.point(0, actionMenuButton.height))
                }

                D.Button {
                    id: statusMenuButton
                    text: qsTr("状态菜单")
                    onClicked: statusMenu.popup(statusMenuButton, Qt.point(0, statusMenuButton.height))
                }

                D.Button {
                    id: iconMenuButton
                    text: qsTr("图标菜单")
                    onClicked: iconMenu.popup(iconMenuButton, Qt.point(0, iconMenuButton.height))
                }

                D.Button {
                    id: completeMenuButton
                    text: qsTr("完整菜单")
                    onClicked: completeMenu.popup(completeMenuButton, Qt.point(0, completeMenuButton.height))
                }

                D.Button {
                    id: contextMenuButton
                    text: qsTr("右键菜单")
                    onClicked: contextMenu.popup(contextMenuButton, Qt.point(0, contextMenuButton.height))
                }

                D.Button {
                    text: qsTr("应用内通知")
                    onClicked: {
                        controlState.lastNotificationAction = qsTr("已触发应用内通知")
                        root.showToast(qsTr("控件页的应用内通知已触发。"))
                    }
                }

                D.Button {
                    text: qsTr("系统通知")
                    onClicked: {
                        controlState.lastNotificationAction = qsTr("已触发系统通知")
                        root.showSystemNotification(qsTr("UOS Design Skill Demo"), qsTr("控件页已触发真实系统通知。"))
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 118
                radius: Theme.radiusMd
                color: controlsContextArea.containsMouse ? Theme.surfaceHover : Theme.surface
                border.width: 1
                border.color: controlsContextArea.containsMouse ? Theme.borderStrong : Theme.border

                MouseArea {
                    id: controlsContextArea
                    anchors.fill: parent
                    acceptedButtons: Qt.RightButton | Qt.LeftButton
                    hoverEnabled: true
                    onPressed: mouse => {
                        if (mouse.button === Qt.RightButton)
                            contextMenu.popup(parent, Qt.point(mouse.x, mouse.y))
                    }
                }

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 14
                    spacing: 8

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("可以点上面的按钮直接打开右键菜单，也可以在这里真的右键。")
                        color: Theme.textStrong
                        font.pixelSize: Theme.fontBody
                        font.weight: Theme.fontWeightMedium
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("上下文菜单更适合局部对象操作，不要和主菜单混用。")
                        color: Theme.textSecondary
                        wrapMode: Text.WordWrap
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        StatusBadge {
                            text: qsTr("主菜单")
                            tone: "info"
                        }

                        StatusBadge {
                            text: qsTr("图标菜单")
                            tone: "positive"
                        }

                        StatusBadge {
                            text: qsTr("完整菜单")
                            tone: "neutral"
                        }

                        StatusBadge {
                            text: qsTr("右键菜单")
                            tone: "warning"
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 92
                radius: Theme.radiusMd
                color: Theme.codeBg
                border.width: 1
                border.color: Theme.border

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 6

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("最近菜单动作：%1").arg(controlState.lastMenuAction)
                        color: Theme.textStrong
                        wrapMode: Text.WordWrap
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("最近通知动作：%1").arg(controlState.lastNotificationAction)
                        color: Theme.textSecondary
                        wrapMode: Text.WordWrap
                    }
                }
            }
        }
    }

    GridLayout {
        id: controlsSettingsBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, settingControlsCard.implicitHeight, actionFeedbackCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: settingControlsCard
            Layout.fillWidth: true
            Layout.preferredHeight: controlsSettingsBand.equalizeCardHeights ? controlsSettingsBand.matchedCardHeight : implicitHeight
            title: qsTr("设置型控件")
            subtitle: qsTr("下拉、步进、勾选和开关放进稳定的设置行结构里。")

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 0

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/appearance.svg")
                    title: qsTr("主题模式")
                    description: qsTr("跟随系统、浅色和深色模式。")
                    controlColumnWidth: Theme.controlColumnMedium
                    controlSlot: [
                        D.ComboBox {
                            width: Theme.controlColumnMedium
                            implicitWidth: Theme.controlColumnMedium
                            model: root.themeOptions
                            textRole: "label"
                            currentIndex: controlState.themeIndex
                            onActivated: root.applyThemeIndex(index)
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/storage.svg")
                    title: qsTr("列表密度")
                    description: qsTr("控制内容区在紧凑、均衡和舒展之间切换。")
                    controlColumnWidth: Theme.controlColumnMedium
                    controlSlot: [
                        D.ComboBox {
                            width: Theme.controlColumnMedium
                            implicitWidth: Theme.controlColumnMedium
                            model: root.densityOptions
                            textRole: "label"
                            currentIndex: controlState.densityIndex
                            onActivated: controlState.densityIndex = index
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/sync.svg")
                    title: qsTr("刷新频率")
                    description: qsTr("数据抓取和审计快照的分钟级频率。")
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.SpinBox {
                            width: Theme.controlColumnNarrow
                            from: 5
                            to: 60
                            value: controlState.refreshMinutes
                            onValueChanged: controlState.refreshMinutes = value
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/task.svg")
                    title: qsTr("并发任务数")
                    description: qsTr("控制后台校验和资源抓取的并行度。")
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.SpinBox {
                            width: Theme.controlColumnNarrow
                            from: 1
                            to: 12
                            value: controlState.parallelJobs
                            onValueChanged: controlState.parallelJobs = value
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/sync.svg")
                    title: qsTr("自动同步")
                    description: qsTr("开启后会后台自动刷新当前工作台。")
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.Switch {
                            checked: controlState.autoSync
                            onClicked: controlState.autoSync = checked
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/devices.svg")
                    title: qsTr("紧凑列表")
                    description: qsTr("控制列表行高，避免内容区膨胀成一屏几个大块。")
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.CheckBox {
                            checked: controlState.compactRows
                            onClicked: controlState.compactRows = checked
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/window.svg")
                    title: qsTr("推送通知")
                    description: qsTr("用于验证反馈通道和主窗口外的轻提示。")
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.CheckBox {
                            checked: controlState.pushNotification
                            onClicked: controlState.pushNotification = checked
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/shield.svg")
                    title: qsTr("崩溃收集")
                    description: qsTr("示意复杂说明文案下的布尔项排版。")
                    dividerVisible: false
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.CheckBox {
                            checked: controlState.crashCollection
                            onClicked: controlState.crashCollection = checked
                        }
                    ]
                }
            }
        }

        SectionCard {
            id: actionFeedbackCard
            Layout.fillWidth: true
            Layout.preferredHeight: controlsSettingsBand.equalizeCardHeights ? controlsSettingsBand.matchedCardHeight : implicitHeight
            title: qsTr("动作与反馈")
            subtitle: qsTr("按钮、忙碌态、状态徽章和进度反馈一起出现，形成完整操作闭环。")

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                D.Button {
                    text: qsTr("打开设置")
                    onClicked: root.openSettings()
                }

                D.RecommandButton {
                    text: qsTr("打开预览")
                    onClicked: root.openPreview()
                }

                D.WarningButton {
                    text: qsTr("危险操作")
                    onClicked: root.openReset()
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                D.Button {
                    text: qsTr("关于")
                    onClicked: root.openAbout()
                }

                D.Button {
                    text: qsTr("发送提示")
                    onClicked: root.showToast(qsTr("控件页的操作反馈链路正常。"))
                }

                QQC2.BusyIndicator {
                    running: true
                    Layout.alignment: Qt.AlignVCenter
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                StatusBadge {
                    text: controlState.autoSync ? qsTr("自动同步开启") : qsTr("自动同步关闭")
                    tone: controlState.autoSync ? "positive" : "warning"
                }

                StatusBadge {
                    text: controlState.pushNotification ? qsTr("通知已接入") : qsTr("通知未接入")
                    tone: controlState.pushNotification ? "info" : "neutral"
                }

                StatusBadge {
                    text: controlState.compactRows ? qsTr("紧凑布局") : qsTr("舒展布局")
                    tone: controlState.compactRows ? "positive" : "warning"
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 8

                RowLayout {
                    Layout.fillWidth: true

                    QQC2.Label {
                        text: qsTr("当前吞吐估计")
                        color: Theme.textPrimary
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        horizontalAlignment: Text.AlignRight
                        text: "%1%".arg(root.throughputScore)
                        color: Theme.textSecondary
                        elide: Text.ElideRight
                    }
                }

                D.ProgressBar {
                    Layout.fillWidth: true
                    from: 0
                    to: 100
                    value: root.throughputScore
                    Layout.preferredHeight: 12
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    text: qsTr("根据刷新频率、并发数和反馈开关综合估算当前工作台负载。")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }
            }

            ResponsiveCardGrid {
                Layout.fillWidth: true
                minColumnWidth: Theme.metricTileMinWidth
                maxColumns: 2
                horizontalGap: 12
                verticalGap: 12

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("环境")
                    valueText: root.currentEnvironmentLabel
                    description: qsTr("单选组选中的当前目标环境。")
                    tone: Theme.info
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("通道")
                    valueText: root.currentChannelLabel
                    description: qsTr("当前反馈会沿这个主通道发出。")
                    tone: Theme.success
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("刷新")
                    valueText: qsTr("%1 分钟").arg(controlState.refreshMinutes)
                    description: qsTr("步进控件影响后台调度频率。")
                    tone: Theme.warning
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("并发")
                    valueText: qsTr("%1 线程").arg(controlState.parallelJobs)
                    description: qsTr("步进值会同步反映到吞吐估计。")
                    tone: Theme.accentBackground
                }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("组件目录扩展")
        subtitle: qsTr("把输入、按钮、分组、分页、进度和图标操作拆成更完整的组件族，直接覆盖常见 DTK 控件。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: 286
            maxColumns: 3
            horizontalGap: Theme.sectionGap
            verticalGap: Theme.sectionGap

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("单行输入框")
                subtitle: qsTr("TextField、LineEdit 和 SearchEdit 保留各自职责。")

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("轻量关键字")
                        color: Theme.textSecondary
                    }

                    D.TextField {
                        Layout.fillWidth: true
                        text: controlState.plainTextField
                        placeholderText: qsTr("输入关键字或标签")
                        onTextChanged: controlState.plainTextField = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("工作区名")
                        color: Theme.textSecondary
                    }

                    D.LineEdit {
                        Layout.fillWidth: true
                        text: controlState.workspaceName
                        placeholderText: qsTr("请输入工作区名")
                        onTextChanged: controlState.workspaceName = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("全局搜索")
                        color: Theme.textSecondary
                    }

                    D.SearchEdit {
                        Layout.fillWidth: true
                        text: controlState.searchText
                        placeholderText: activeFocus ? qsTr("搜索规则、页面或组件") : ""
                        onTextChanged: controlState.searchText = text
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("安全与网络输入")
                subtitle: qsTr("密码、IPv4 和状态型下拉放在同一个录入区里。")

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("管理员密码")
                        color: Theme.textSecondary
                    }

                    D.PasswordEdit {
                        Layout.fillWidth: true
                        text: controlState.password
                        placeholderText: qsTr("输入一次性令牌")
                        onTextChanged: controlState.password = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("IPv4 地址")
                        color: Theme.textSecondary
                    }

                    D.IpV4LineEdit {
                        Layout.fillWidth: true
                        text: controlState.ipv4Address
                        onTextChanged: controlState.ipv4Address = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("主通道")
                        color: Theme.textSecondary
                    }

                    D.ComboBox {
                        Layout.fillWidth: true
                        model: root.channelOptions
                        textRole: "label"
                        currentIndex: controlState.channelIndex
                        onActivated: controlState.channelIndex = index
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("多行输入与说明")
                subtitle: qsTr("长文本、批注和说明字段不再退回到原始 TextEdit。")

                Item {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 128
                    implicitHeight: 128

                    Rectangle {
                        anchors.fill: parent
                        radius: Theme.radiusMd
                        color: Theme.surface
                        border.width: 1
                        border.color: Theme.border
                        clip: true

                        TextEdit {
                            id: controlCardNotesEdit
                            anchors.fill: parent
                            anchors.margins: 12
                            text: controlState.notes
                            wrapMode: TextEdit.Wrap
                            color: Theme.textPrimary
                            font.pixelSize: Theme.fontBody
                            selectByMouse: true
                            selectByKeyboard: true
                            verticalAlignment: TextEdit.AlignTop
                            onTextChanged: controlState.notes = text
                        }

                        QQC2.Label {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.margins: 12
                            visible: controlCardNotesEdit.length === 0
                            text: qsTr("输入更长的说明、审计结论或操作记录")
                            color: Theme.textMuted
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("适合承载规则摘要、回归结论、上下文备注和后续待办。")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    StatusBadge {
                        text: qsTr("自动换行")
                        tone: "info"
                    }

                    StatusBadge {
                        text: qsTr("可承载长文本")
                        tone: "positive"
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("选择与分组")
                subtitle: qsTr("下拉、互斥按钮组和当前状态需要彼此同步。")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    D.ToolButton {
                        Layout.fillWidth: true
                        text: root.displayModeOptions[0].label
                        hoverEnabled: true
                        checkable: true
                        checked: controlState.displayModeIndex === 0
                        onClicked: controlState.displayModeIndex = 0
                    }

                    D.ToolButton {
                        Layout.fillWidth: true
                        text: root.displayModeOptions[1].label
                        hoverEnabled: true
                        checkable: true
                        checked: controlState.displayModeIndex === 1
                        onClicked: controlState.displayModeIndex = 1
                    }

                    D.ToolButton {
                        Layout.fillWidth: true
                        text: root.displayModeOptions[2].label
                        hoverEnabled: true
                        checkable: true
                        checked: controlState.displayModeIndex === 2
                        onClicked: controlState.displayModeIndex = 2
                    }
                }

                GridLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    columns: 2
                    columnSpacing: 12
                    rowSpacing: 12

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 6

                        QQC2.Label {
                            text: qsTr("输入状态")
                            color: Theme.textSecondary
                        }

                        D.ComboBox {
                            Layout.fillWidth: true
                            model: root.inputStateOptions
                            textRole: "label"
                            currentIndex: controlState.densityIndex
                            onActivated: controlState.densityIndex = index
                        }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 6

                        QQC2.Label {
                            text: qsTr("目标环境")
                            color: Theme.textSecondary
                        }

                        D.ComboBox {
                            Layout.fillWidth: true
                            model: root.environmentOptions
                            textRole: "label"
                            currentIndex: controlState.environmentIndex
                            onActivated: controlState.environmentIndex = index
                        }
                    }
                }

                StatusBadge {
                    text: root.currentDisplayModeLabel
                    tone: "info"
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("Push Button 家族")
                subtitle: qsTr("普通、主按钮、警告、圆形和延迟确认按钮都在同一套面板里。")

                GridLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    columns: 2
                    columnSpacing: 12
                    rowSpacing: 12

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("PushButton")
                        onClicked: root.showToast(qsTr("PushButton 已触发。"))
                    }

                    D.RecommandButton {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("主按钮")
                        onClicked: root.showToast(qsTr("主按钮已触发。"))
                    }

                    D.WarningButton {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("危险操作")
                        onClicked: root.openReset()
                    }

                    Item {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        Layout.preferredHeight: 36
                        implicitHeight: 36

                        // uos-design: allow-dtk-template-override local D.DelayButton on Qt 6.8 + DTK 6.7 reads an undefined height during startup; keep a stable press-and-hold fallback until the local DTK control path is fixed.
                        Rectangle {
                            id: holdApplyButton
                            anchors.fill: parent
                            radius: Theme.radiusMd
                            color: holdApplyArea.pressed
                                ? Theme.accentSurfaceStrong
                                : (holdApplyArea.containsMouse ? Theme.surfaceHover : Theme.surface)
                            border.width: 1
                            border.color: holdApplyArea.pressed ? Theme.accentOutline : Theme.border
                            clip: true

                            Rectangle {
                                anchors.left: parent.left
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                width: holdApplyArea.pressed ? parent.width : 0
                                color: Theme.accentSurface

                                Behavior on width {
                                    NumberAnimation {
                                        duration: holdApplyArea.pressAndHoldInterval
                                        easing.type: Easing.Linear
                                    }
                                }
                            }

                            QQC2.Label {
                                anchors.centerIn: parent
                                text: holdApplyArea.pressed ? qsTr("继续按住以应用") : qsTr("按住应用")
                                color: holdApplyArea.pressed ? Theme.accentForeground : Theme.textPrimary
                                font.pixelSize: Theme.fontBody
                            }

                            MouseArea {
                                id: holdApplyArea
                                anchors.fill: parent
                                hoverEnabled: true
                                pressAndHoldInterval: 700
                                onPressAndHold: root.showToast(qsTr("延迟按钮已完成确认。"))
                            }
                        }
                    }

                    D.RoundButton {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("圆形动作")
                        onClicked: root.showToast(qsTr("圆形按钮已触发。"))
                    }

                    SymbolicButton {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("带图标")
                        symbolSource: Qt.resolvedUrl("../assets/task.svg")
                        onClicked: root.showToast(qsTr("带图标按钮已触发。"))
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("图标按钮与工具组")
                subtitle: qsTr("图标优先的工具条动作要和成组切换、文本按钮共存。")

                GridLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    columns: 4
                    columnSpacing: 10
                    rowSpacing: 10

                    Repeater {
                        model: root.iconActionOptions

                        SymbolicToolButton {
                            required property int index
                            required property var modelData
                            Layout.fillWidth: true
                            hoverEnabled: true
                            text: modelData.label
                            symbolSource: modelData.icon
                            onClicked: root.showToast(qsTr("%1 已触发。").arg(modelData.label))
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    SymbolicButton {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("图标菜单")
                        symbolSource: Qt.resolvedUrl("../assets/devices.svg")
                        onClicked: iconMenu.popup(this, Qt.point(0, height))
                    }

                    SymbolicButton {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("完整菜单")
                        symbolSource: Qt.resolvedUrl("../assets/overview.svg")
                        onClicked: completeMenu.popup(this, Qt.point(0, height))
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("标签、分页与进度")
                subtitle: qsTr("Tab、PageIndicator、Busy 和 Progress 组合在同一块导航反馈区。")

                D.TabBar {
                    Layout.fillWidth: true
                    currentIndex: controlState.componentTabIndex
                    onCurrentIndexChanged: controlState.componentTabIndex = currentIndex

                    QQC2.TabButton {
                        text: qsTr("输入")
                    }

                    QQC2.TabButton {
                        text: qsTr("列表")
                    }

                    QQC2.TabButton {
                        text: qsTr("反馈")
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    D.PageIndicator {
                        count: 3
                        currentIndex: controlState.componentTabIndex
                    }

                    QQC2.BusyIndicator {
                        running: true
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        text: qsTr("当前页签：%1").arg(controlState.componentTabIndex === 0 ? qsTr("输入") : controlState.componentTabIndex === 1 ? qsTr("列表") : qsTr("反馈"))
                        color: Theme.textSecondary
                        elide: Text.ElideRight
                    }
                }

                D.ProgressBar {
                    Layout.fillWidth: true
                    from: 0
                    to: 100
                    value: Math.max(0, Math.min(100, root.throughputScore - controlState.componentTabIndex * 6))
                    Layout.preferredHeight: 12
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("范围、步进与微调")
                subtitle: qsTr("Slider、SpinBox 和 Dial 负责更连续的数值调节。")

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true

                        QQC2.Label {
                            text: qsTr("校验评分")
                            color: Theme.textPrimary
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            horizontalAlignment: Text.AlignRight
                            text: "%1%".arg(controlState.validationScore)
                            color: Theme.textSecondary
                            elide: Text.ElideRight
                        }
                    }

                    D.Slider {
                        Layout.fillWidth: true
                        from: 40
                        to: 100
                        value: controlState.validationScore
                        onValueChanged: controlState.validationScore = Math.round(value)
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    D.SpinBox {
                        Layout.fillWidth: true
                        from: 1
                        to: 12
                        value: controlState.parallelJobs
                        onValueChanged: controlState.parallelJobs = value
                    }

                    D.Dial {
                        from: 0
                        to: 100
                        value: controlState.dialValue
                        onValueChanged: controlState.dialValue = Math.round(value)
                    }
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("旋钮值 %1，当前用于示意更细的本地反馈灵敏度。").arg(controlState.dialValue)
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("Settings 模块入口")
                subtitle: qsTr("系统设置风格的 ComboBox、LineEdit 和 CheckBox 继续放在真实 SettingsDialog 里展示。")

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    text: qsTr("打开 SettingsDialog")
                    onClicked: {
                        controlState.lastSurfaceAction = qsTr("已打开技能偏好 SettingsDialog")
                        root.openSettings()
                    }
                }

                Flow {
                    Layout.fillWidth: true
                    width: parent ? parent.width : 0
                    spacing: 8

                    Repeater {
                        model: root.settingsControlFamilies

                        StatusBadge {
                            required property var modelData
                            text: modelData.label
                            tone: modelData.tone
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 110
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 6

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("当前工作区：%1").arg(controlState.workspaceName)
                            color: Theme.textStrong
                            elide: Text.ElideRight
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("主题：") + root.currentThemeLabel + qsTr("，密度：") + root.currentDensityLabel
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("自动同步 ")
                                + (controlState.autoSync ? qsTr("开启") : qsTr("关闭"))
                                + qsTr("，紧凑列表 ")
                                + (controlState.compactRows ? qsTr("开启") : qsTr("关闭"))
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("桌面对话与通知")
                subtitle: qsTr("AboutDialog、DialogWindow、FloatingMessage 和系统通知沿真实桌面路径工作。")

                GridLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    columns: 2
                    columnSpacing: 12
                    rowSpacing: 12

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("AboutDialog")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开 AboutDialog")
                            root.openAbout()
                        }
                    }

                    D.WarningButton {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("DialogWindow")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开重置 DialogWindow")
                            root.openReset()
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("应用内通知")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已触发 FloatingMessage")
                            root.showToast(qsTr("组件目录里的通知链路已触发。"))
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("系统通知")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已触发系统通知")
                            root.showSystemNotification(qsTr("UOS Design Skill Demo"), qsTr("组件目录里的系统通知已触发。"))
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 84
                    radius: Theme.radiusMd
                    color: Theme.codeBg
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 6

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("最近表面动作：%1").arg(controlState.lastSurfaceAction)
                            color: Theme.textStrong
                            wrapMode: Text.WordWrap
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("通知链路仍然会同步刷新上面的菜单实验记录。")
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("真实实验窗入口")
                subtitle: qsTr("标题栏预览、控件实验、对话框实验和排版实验都通过真实窗口打开。")

                GridLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    columns: 2
                    columnSpacing: 12
                    rowSpacing: 12

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("标题栏预览")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开标题栏预览窗")
                            root.openPreview()
                        }
                    }

                    Repeater {
                        model: root.sceneLauncherOptions

                        D.Button {
                            required property var modelData
                            Layout.fillWidth: true
                            Layout.maximumWidth: 220
                            text: modelData.label
                            onClicked: {
                                controlState.lastSurfaceAction = qsTr("已打开 %1").arg(modelData.label)
                                root.openSceneWindow(modelData.key)
                            }
                        }
                    }
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("这些入口会拉起真实辅助窗口，用来验证统一顶栏、滚动 underlap、卡片栅格和对话框行为。")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }

                StatusBadge {
                    text: controlState.lastSurfaceAction
                    tone: "info"
                }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("窗口与弹层表面")
        subtitle: qsTr("把窗口级和弹层级控件分开验证，避免把开窗、菜单、抽屉和页内对话都混成一种交互。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: 320
            maxColumns: 2
            horizontalGap: Theme.sectionGap
            verticalGap: Theme.sectionGap

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("窗口级表面")
                subtitle: qsTr("独立窗口、对话框窗口和系统级设置窗走真实桌面路径。")

                GridLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    columns: 2
                    columnSpacing: 12
                    rowSpacing: 12

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("设置窗")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开技能偏好 SettingsDialog")
                            root.openSettings()
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("关于窗")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开 AboutDialog")
                            root.openAbout()
                        }
                    }

                    D.WarningButton {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("重置窗")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开重置 DialogWindow")
                            root.openReset()
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("标题栏预览")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开标题栏预览窗")
                            root.openPreview()
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("对话实验窗")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开菜单与对话框实验窗")
                            root.openSceneWindow("dialog-lab")
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("控件实验窗")
                        onClicked: {
                            controlState.lastSurfaceAction = qsTr("已打开控件实验窗")
                            root.openSceneWindow("controls-lab")
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 88
                    radius: Theme.radiusMd
                    color: Theme.codeBg
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 6

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("最近窗口动作：%1").arg(controlState.lastSurfaceAction)
                            color: Theme.textStrong
                            wrapMode: Text.WordWrap
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("这里区分独立窗口、对话框窗口和设置窗，不把它们伪装成页内弹层。")
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("弹层级控件")
                subtitle: qsTr("Menu、Popup、Drawer、Dialog 和 ToolTip 都是局部交互层，不应该挤进窗口级通道。")

                GridLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    columns: 2
                    columnSpacing: 12
                    rowSpacing: 12

                    D.Button {
                        id: overlayMenuButton
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("菜单弹层")
                        onClicked: {
                            controlState.lastOverlayAction = qsTr("已打开菜单弹层")
                            actionMenu.popup(overlayMenuButton, Qt.point(0, overlayMenuButton.height))
                        }
                    }

                    D.Button {
                        id: overlayPopupButton
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("页内 Popup")
                        onClicked: root.openOverlayPopup(overlayPopupButton)
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("阻断 Popup")
                        onClicked: {
                            controlState.lastOverlayAction = qsTr("已打开阻断式 Popup")
                            overlayConfirmPopup.open()
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("侧边 Drawer")
                        onClicked: overlaySideDrawer.open()
                    }
                }

                Rectangle {
                    id: toolTipSurface
                    Layout.fillWidth: true
                    implicitHeight: 84
                    radius: Theme.radiusMd
                    color: toolTipHoverArea.containsMouse ? Theme.surfaceHover : Theme.surface
                    border.width: 1
                    border.color: toolTipHoverArea.containsMouse ? Theme.borderStrong : Theme.border

                    QQC2.Label {
                        anchors.centerIn: parent
                        width: parent.width - 24
                        text: qsTr("把鼠标移到这里，验证 ToolTip 是否作为局部提示出现。")
                        color: Theme.textSecondary
                        wrapMode: Text.WordWrap
                        horizontalAlignment: Text.AlignHCenter
                    }

                    MouseArea {
                        id: toolTipHoverArea
                        anchors.fill: parent
                        hoverEnabled: true
                        acceptedButtons: Qt.NoButton
                        onContainsMouseChanged: {
                            if (containsMouse)
                                root.showOverlayToolTip(toolTipSurface, qsTr("ToolTip 适合极短提示，不要承担主要信息。"))
                            else
                                root.hideOverlayToolTip()
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    StatusBadge {
                        text: qsTr("Menu")
                        tone: "info"
                    }

                    StatusBadge {
                        text: qsTr("Popup")
                        tone: "positive"
                    }

                    StatusBadge {
                        text: qsTr("Drawer")
                        tone: "warning"
                    }

                    StatusBadge {
                        text: qsTr("ToolTip")
                        tone: "neutral"
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 88
                    radius: Theme.radiusMd
                    color: Theme.codeBg
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 6

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("最近弹层动作：%1").arg(controlState.lastOverlayAction)
                            color: Theme.textStrong
                            wrapMode: Text.WordWrap
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("Popup 的背景里用了 FloatingPanel，保持弹层表面和窗口级磨砂表面语义一致。")
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("列表与层级目录")
        subtitle: qsTr("补齐单行列表、双行列表、树状列表和选择代理，确保列表形态不是只剩设置行。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: 260
            maxColumns: 4
            horizontalGap: Theme.sectionGap
            verticalGap: Theme.sectionGap

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("单行列表")
                subtitle: qsTr("适合承载轻量状态、标签和快速切换。")

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: Math.ceil(singleLineListView.contentHeight) + 10
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border
                    clip: true

                    D.ListView {
                        id: singleLineListView
                        anchors.fill: parent
                        anchors.margins: 5
                        clip: true
                        interactive: false
                        spacing: 4
                        model: root.singleLineListItems

                        delegate: D.ItemDelegate {
                            required property int index
                            required property var modelData
                            width: ListView.view.width
                            implicitHeight: root.catalogListRowHeight
                            hoverEnabled: true
                            onClicked: controlState.singleLineCurrentIndex = index

                            background: Rectangle {
                                radius: Theme.radiusMd
                                color: controlState.singleLineCurrentIndex === index
                                    ? Theme.withAlpha(Theme.accentBackground, Theme.dark ? 0.22 : 0.12)
                                    : parent.hovered ? Theme.surfaceHover : "transparent"
                                border.width: 1
                                border.color: controlState.singleLineCurrentIndex === index
                                    ? Theme.withAlpha(Theme.accentBackground, 0.28)
                                    : "transparent"
                            }

                            contentItem: RowLayout {
                                spacing: 10

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: modelData.title
                                    color: Theme.textStrong
                                    elide: Text.ElideRight
                                }

                                StatusBadge {
                                    text: modelData.meta
                                    tone: controlState.singleLineCurrentIndex === index ? "info" : "neutral"
                                }
                            }
                        }
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("双行列表")
                subtitle: qsTr("标题、说明和状态适合落在更完整的信息行里。")

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: Math.ceil(doubleLineListView.contentHeight) + 10
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border
                    clip: true

                    D.ListView {
                        id: doubleLineListView
                        anchors.fill: parent
                        anchors.margins: 5
                        clip: true
                        interactive: false
                        spacing: 4
                        model: root.doubleLineListItems

                        delegate: D.ItemDelegate {
                            required property int index
                            required property var modelData
                            width: ListView.view.width
                            leftPadding: 10
                            rightPadding: 10
                            topPadding: 10
                            bottomPadding: 10
                            implicitHeight: Math.max(root.catalogDetailRowHeight,
                                                     doubleLineContent.implicitHeight + topPadding + bottomPadding)
                            hoverEnabled: true
                            onClicked: controlState.doubleLineCurrentIndex = index

                            background: Rectangle {
                                radius: Theme.radiusMd
                                color: controlState.doubleLineCurrentIndex === index
                                    ? Theme.withAlpha(Theme.accentBackground, Theme.dark ? 0.22 : 0.12)
                                    : parent.hovered ? Theme.surfaceHover : "transparent"
                                border.width: 1
                                border.color: controlState.doubleLineCurrentIndex === index
                                    ? Theme.withAlpha(Theme.accentBackground, 0.28)
                                    : "transparent"
                            }

                            contentItem: ColumnLayout {
                                id: doubleLineContent
                                spacing: 4

                                RowLayout {
                                    Layout.fillWidth: true
                                    spacing: 8

                                    QQC2.Label {
                                        Layout.fillWidth: true
                                        Layout.minimumWidth: 0
                                        text: modelData.title
                                        color: Theme.textStrong
                                        font.pixelSize: Theme.fontBody
                                        font.weight: Theme.fontWeightMedium
                                        elide: Text.ElideRight
                                    }

                                    StatusBadge {
                                        text: modelData.badge
                                        tone: modelData.tone
                                    }
                                }

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: modelData.subtitle
                                    color: Theme.textSecondary
                                    font.pixelSize: Theme.fontCaption
                                    wrapMode: Text.WordWrap
                                }
                            }
                        }
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("树状列表")
                subtitle: qsTr("层级和缩进要明确，不能把树结构伪装成普通列表。")

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: treeListColumn.implicitHeight + 10
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        id: treeListColumn
                        anchors.fill: parent
                        anchors.margins: 5
                        spacing: 4

                        Repeater {
                            model: root.treeListItems

                            Rectangle {
                                required property int index
                                required property var modelData
                                Layout.fillWidth: true
                                implicitHeight: root.catalogListRowHeight
                                radius: Theme.radiusMd
                                color: controlState.treeCurrentIndex === index
                                    ? Theme.withAlpha(Theme.accentBackground, Theme.dark ? 0.22 : 0.12)
                                    : treeRowArea.containsMouse ? Theme.surfaceHover : "transparent"
                                border.width: 1
                                border.color: controlState.treeCurrentIndex === index
                                    ? Theme.withAlpha(Theme.accentBackground, 0.28)
                                    : "transparent"

                                MouseArea {
                                    id: treeRowArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    onClicked: controlState.treeCurrentIndex = index
                                }

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 12
                                    anchors.rightMargin: 12
                                    spacing: 8

                                    Item {
                                        Layout.preferredWidth: modelData.depth * 18
                                    }

                                    Rectangle {
                                        width: 12
                                        height: 12
                                        radius: 6
                                        color: modelData.depth === 0 ? Theme.info : Theme.withAlpha(Theme.textMuted, 0.36)
                                    }

                                    QQC2.Label {
                                        Layout.fillWidth: true
                                        Layout.minimumWidth: 0
                                        text: modelData.title
                                        color: Theme.textStrong
                                        elide: Text.ElideRight
                                    }

                                    QQC2.Label {
                                        text: modelData.meta
                                        color: Theme.textSecondary
                                        font.pixelSize: Theme.fontCaption
                                    }
                                }
                            }
                        }
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("选择代理列表")
                subtitle: qsTr("适合放审计规则、批量勾选项和局部动作。")

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    Repeater {
                        model: auditChecklistModel

                        D.CheckDelegate {
                            required property int index
                            required property string ruleTitle
                            required property string summary
                            required property bool checkedValue
                            Layout.fillWidth: true
                            implicitHeight: root.catalogDetailRowHeight
                            hoverEnabled: true
                            checked: checkedValue
                            onClicked: root.toggleAuditChecklistItem(index, checked)

                            background: Rectangle {
                                radius: Theme.radiusMd
                                color: parent.hovered ? Theme.surfaceHover : Theme.surface
                                border.width: 1
                                border.color: Theme.border
                            }

                            contentItem: ColumnLayout {
                                spacing: 4

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: ruleTitle
                                    color: Theme.textStrong
                                    font.pixelSize: Theme.fontBody
                                    font.weight: Theme.fontWeightMedium
                                    wrapMode: Text.WordWrap
                                }

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: summary
                                    color: Theme.textSecondary
                                    font.pixelSize: Theme.fontCaption
                                    wrapMode: Text.WordWrap
                                }
                            }
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("全选")
                        onClicked: {
                            for (let i = 0; i < auditChecklistModel.count; ++i)
                                auditChecklistModel.setProperty(i, "checkedValue", true)
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        text: qsTr("全部关闭")
                        onClicked: {
                            for (let i = 0; i < auditChecklistModel.count; ++i)
                                auditChecklistModel.setProperty(i, "checkedValue", false)
                        }
                    }
                }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("进阶容器与导航")
        subtitle: qsTr("继续补齐 Pane、Frame、GroupBox、ScrollView、SwipeView、StackView 和步进式调节控件。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: 286
            maxColumns: 3
            horizontalGap: Theme.sectionGap
            verticalGap: Theme.sectionGap

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("Pane / Frame / GroupBox")
                subtitle: qsTr("同一个页面里常见的三类容器表面，需要承担分区、说明和局部设置。")

                D.Pane {
                    Layout.fillWidth: true
                    implicitHeight: 84
                    padding: 0

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 4

                        QQC2.Label {
                            text: qsTr("Pane")
                            color: Theme.textStrong
                            font.weight: Theme.fontWeightMedium
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("适合承载轻量面板或局部操作块。")
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                D.Frame {
                    Layout.fillWidth: true
                    implicitHeight: 84
                    padding: 0

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 4

                        QQC2.Label {
                            text: qsTr("Frame")
                            color: Theme.textStrong
                            font.weight: Theme.fontWeightMedium
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("更适合包住模块边界，让视觉层级更明确。")
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                D.GroupBox {
                    Layout.fillWidth: true
                    implicitHeight: 134
                    title: qsTr("规则分组")

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 12
                        anchors.topMargin: 40
                        anchors.bottomMargin: 12
                        spacing: 8

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            D.CheckBox {
                                checked: controlState.crashCollection
                                onClicked: controlState.crashCollection = checked
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                Layout.minimumWidth: 0
                                text: qsTr("崩溃收集")
                                color: Theme.textPrimary
                                elide: Text.ElideRight
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            D.Switch {
                                checked: controlState.autoSync
                                onClicked: controlState.autoSync = checked
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                Layout.minimumWidth: 0
                                text: qsTr("自动同步")
                                color: Theme.textPrimary
                                elide: Text.ElideRight
                            }
                        }
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("StackView")
                subtitle: qsTr("堆栈切换适合在一张卡片里演示局部页面替换，而不是全窗跳转。")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 120
                        text: qsTr("概览")
                        onClicked: {
                            controlState.stackSurfaceIndex = 0
                            galleryStackView.replace(stackOverviewSurface)
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 120
                        text: qsTr("检查")
                        onClicked: {
                            controlState.stackSurfaceIndex = 1
                            galleryStackView.replace(stackInspectSurface)
                        }
                    }

                    D.Button {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 120
                        text: qsTr("交付")
                        onClicked: {
                            controlState.stackSurfaceIndex = 2
                            galleryStackView.replace(stackDeliverSurface)
                        }
                    }
                }

                Item {
                    Layout.fillWidth: true
                    implicitHeight: 156

                    D.StackView {
                        id: galleryStackView
                        anchors.fill: parent
                        initialItem: stackOverviewSurface
                    }
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("当前堆栈页：%1").arg(controlState.stackSurfaceIndex === 0 ? qsTr("概览") : controlState.stackSurfaceIndex === 1 ? qsTr("检查") : qsTr("交付"))
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("SwipeView")
                subtitle: qsTr("适合承载并列页面，和 PageIndicator 组合后更像真实的局部浏览器。")

                Item {
                    Layout.fillWidth: true
                    implicitHeight: 160
                    clip: true

                    D.SwipeView {
                        anchors.fill: parent
                        clip: true
                        currentIndex: controlState.swipeSurfaceIndex
                        onCurrentIndexChanged: controlState.swipeSurfaceIndex = currentIndex
                        interactive: false

                        Rectangle {
                            radius: Theme.radiusMd
                            color: Theme.withAlpha(Theme.info, Theme.dark ? 0.18 : 0.10)
                            border.width: 1
                            border.color: Theme.withAlpha(Theme.info, 0.24)

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 14
                                spacing: 6

                                QQC2.Label {
                                    text: qsTr("浏览页 A")
                                    color: Theme.textStrong
                                    font.weight: Theme.fontWeightMedium
                                }

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: qsTr("适合放总览和摘要，强调高频决策入口。")
                                    color: Theme.textSecondary
                                    wrapMode: Text.WordWrap
                                }
                            }
                        }

                        Rectangle {
                            radius: Theme.radiusMd
                            color: Theme.withAlpha(Theme.warning, Theme.dark ? 0.18 : 0.10)
                            border.width: 1
                            border.color: Theme.withAlpha(Theme.warning, 0.24)

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 14
                                spacing: 6

                                QQC2.Label {
                                    text: qsTr("浏览页 B")
                                    color: Theme.textStrong
                                    font.weight: Theme.fontWeightMedium
                                }

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: qsTr("适合放问题清单、过程状态和解释性内容。")
                                    color: Theme.textSecondary
                                    wrapMode: Text.WordWrap
                                }
                            }
                        }

                        Rectangle {
                            radius: Theme.radiusMd
                            color: Theme.withAlpha(Theme.success, Theme.dark ? 0.18 : 0.10)
                            border.width: 1
                            border.color: Theme.withAlpha(Theme.success, 0.24)

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 14
                                spacing: 6

                                QQC2.Label {
                                    text: qsTr("浏览页 C")
                                    color: Theme.textStrong
                                    font.weight: Theme.fontWeightMedium
                                }

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: qsTr("适合放结果摘要、确认动作和结束态内容。")
                                    color: Theme.textSecondary
                                    wrapMode: Text.WordWrap
                                }
                            }
                        }
                    }
                }

                D.PageIndicator {
                    count: 3
                    currentIndex: controlState.swipeSurfaceIndex
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    D.ToolButton {
                        Layout.fillWidth: true
                        text: qsTr("A")
                        hoverEnabled: true
                        checkable: true
                        checked: controlState.swipeSurfaceIndex === 0
                        onClicked: controlState.swipeSurfaceIndex = 0
                    }

                    D.ToolButton {
                        Layout.fillWidth: true
                        text: qsTr("B")
                        hoverEnabled: true
                        checkable: true
                        checked: controlState.swipeSurfaceIndex === 1
                        onClicked: controlState.swipeSurfaceIndex = 1
                    }

                    D.ToolButton {
                        Layout.fillWidth: true
                        text: qsTr("C")
                        hoverEnabled: true
                        checkable: true
                        checked: controlState.swipeSurfaceIndex === 2
                        onClicked: controlState.swipeSurfaceIndex = 2
                    }
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("局部 ScrollView")
                subtitle: qsTr("滚动容器不仅是页面级，也常出现在卡片内的次级信息列表里。")

                Item {
                    Layout.fillWidth: true
                    implicitHeight: 184

                    D.ScrollView {
                        id: nestedGalleryScrollView
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        contentHeight: nestedGalleryScrollContent.implicitHeight

                        ColumnLayout {
                            id: nestedGalleryScrollContent
                            width: nestedGalleryScrollView.availableWidth
                            spacing: 6

                            Repeater {
                                model: 6

                                Rectangle {
                                    required property int index
                                    width: parent ? parent.width : 0
                                    implicitHeight: 44
                                    radius: Theme.radiusMd
                                    color: index === 0
                                        ? Theme.withAlpha(Theme.accentBackground, Theme.dark ? 0.22 : 0.12)
                                        : Theme.surface
                                    border.width: 1
                                    border.color: index === 0
                                        ? Theme.withAlpha(Theme.accentBackground, 0.26)
                                        : Theme.border

                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.leftMargin: 12
                                        anchors.rightMargin: 12
                                        spacing: 10

                                        Rectangle {
                                            width: 8
                                            height: 8
                                            radius: 4
                                            color: index % 3 === 0 ? Theme.info : index % 3 === 1 ? Theme.warning : Theme.success
                                        }

                                        QQC2.Label {
                                            Layout.fillWidth: true
                                            Layout.minimumWidth: 0
                                            text: index === 0
                                                ? qsTr("统一顶栏滚动回读")
                                                : qsTr("局部滚动行 %1").arg(index + 1)
                                            color: Theme.textStrong
                                            elide: Text.ElideRight
                                        }

                                        QQC2.Label {
                                            text: index === 0 ? qsTr("高优先") : qsTr("队列中")
                                            color: Theme.textSecondary
                                            font.pixelSize: Theme.fontCaption
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: qsTr("适合让列表、日志或短表单在卡片内部独立滚动。")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }
            }

            ComponentGalleryCard {
                Layout.fillWidth: true
                title: qsTr("步进与布尔控件")
                subtitle: qsTr("把稳定导出的步进、开关和单选控件放在同一个密度区里。")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    QQC2.Label {
                        text: qsTr("刷新分钟")
                        color: Theme.textPrimary
                    }

                    D.SpinBox {
                        Layout.fillWidth: true
                        from: 5
                        to: 60
                        value: controlState.refreshMinutes
                        onValueChanged: controlState.refreshMinutes = value
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    D.Switch {
                        checked: controlState.autoSync
                        onClicked: controlState.autoSync = checked
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        text: qsTr("自动同步")
                        color: Theme.textPrimary
                        elide: Text.ElideRight
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    D.CheckBox {
                        checked: controlState.pushNotification
                        onClicked: controlState.pushNotification = checked
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        text: qsTr("推送通知")
                        color: Theme.textPrimary
                        elide: Text.ElideRight
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 18

                    D.RadioButton {
                        text: qsTr("开发")
                        checked: controlState.environmentIndex === 0
                        onClicked: controlState.environmentIndex = 0
                    }

                    D.RadioButton {
                        text: qsTr("生产")
                        checked: controlState.environmentIndex === 2
                        onClicked: controlState.environmentIndex = 2
                    }
                }
            }
        }
    }
}
