pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import QtQuick.Effects
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

D.ApplicationWindow {
    id: root

    property string sceneKey: "grouped-sidebar"

    readonly property int sidebarWidth: 248
    readonly property bool groupedSidebar: sceneKey === "grouped-sidebar"
        || sceneKey === "detail-content"
        || sceneKey === "typography-content"
    readonly property string sceneTitle: {
        if (sceneKey === "flat-sidebar")
            return qsTr("扁平侧栏窗口")
        if (sceneKey === "controls-lab")
            return qsTr("控件实验窗")
        if (sceneKey === "dialog-lab")
            return qsTr("菜单与对话框实验窗")
        if (sceneKey === "detail-content")
            return qsTr("明细内容窗口")
        if (sceneKey === "data-content")
            return qsTr("数据内容窗口")
        if (sceneKey === "typography-content")
            return qsTr("排版实验窗")
        if (sceneKey === "empty-state")
            return qsTr("空态恢复窗")
        return qsTr("分组侧栏窗口")
    }
    readonly property string sceneSummary: {
        if (sceneKey === "flat-sidebar")
            return qsTr("展示没有分组标题的稳定侧栏，以及更接近设置页的内容编排。")
        if (sceneKey === "controls-lab")
            return qsTr("把输入、选择、范围、按钮、菜单和通知汇总到一个真实的 DTK 桌面工作窗里。")
        if (sceneKey === "dialog-lab")
            return qsTr("展示 DTK 菜单、桌面对话框、应用内通知和系统通知如何在真实窗口里协作。")
        if (sceneKey === "detail-content")
            return qsTr("展示列表到右侧详情区的联动，适合任务审阅、资源详情和消息面板。")
        if (sceneKey === "data-content")
            return qsTr("展示指标、趋势、表格和右栏明细在同一桌面工作区内如何协作。")
        if (sceneKey === "typography-content")
            return qsTr("把标题、正文、注释、代码块和信息栅格放进真实内容区中核验层级与留白。")
        if (sceneKey === "empty-state")
            return qsTr("展示空态、恢复动作、反馈提示和恢复后结果如何保持在同一个真实桌面界面中。")
        return qsTr("展示控制中心式的分组侧栏、概览内容和桌面级统一顶栏。")
    }
    readonly property var groupedSections: sceneKey === "detail-content"
        ? detailSidebarSections
        : sceneKey === "typography-content"
            ? typographySidebarSections
            : defaultSidebarSections
    readonly property var flatSidebarItems: sceneKey === "controls-lab"
        ? controlsSidebarItems
        : sceneKey === "dialog-lab"
            ? dialogSidebarItems
            : sceneKey === "empty-state"
                ? emptySidebarItems
                : sceneKey === "data-content"
                    ? dataSidebarItems
                    : settingsSidebarItems
    readonly property var currentDetail: detailItems[sceneState.detailIndex]
    readonly property var currentDataRow: dataRows[sceneState.dataIndex]
    readonly property string currentThemeText: sceneState.themeIndex === 0 ? qsTr("跟随系统") : sceneState.themeIndex === 1 ? qsTr("浅色") : qsTr("深色")
    readonly property string currentDensityText: sceneState.densityIndex === 0 ? qsTr("紧凑") : sceneState.densityIndex === 1 ? qsTr("均衡") : qsTr("舒展")
    readonly property string currentEnvironmentText: sceneState.environmentIndex === 0 ? qsTr("开发") : sceneState.environmentIndex === 1 ? qsTr("预发布") : qsTr("生产")
    readonly property string currentChannelText: sceneState.channelIndex === 0 ? qsTr("系统通知") : sceneState.channelIndex === 1 ? qsTr("企业 IM") : qsTr("邮件摘要")
    readonly property var sharedColumnPlan: ({ name: 260, source: 120, status: 84 })
    readonly property bool headerToolbarCardPageMode:
        sceneKey === "grouped-sidebar"
        || sceneKey === "flat-sidebar"
        || sceneKey === "controls-lab"
        || sceneKey === "data-content"
        || sceneKey === "empty-state"
    readonly property real headerToolbarOverlayOpacity:
        Theme.dark
            ? (headerToolbarCardPageMode
                ? Theme.headerToolbarOverlayDarkCardOpacity
                : Theme.headerToolbarOverlayDarkDenseOpacity)
            : Theme.headerToolbarOverlayLightOpacity

    visible: false
    width: sceneKey === "data-content" ? 1280 : sceneKey === "controls-lab" ? 1320 : sceneKey === "typography-content" ? 1220 : 1180
    height: sceneKey === "data-content" || sceneKey === "controls-lab" ? 840 : sceneKey === "dialog-lab" ? 800 : 760
    minimumWidth: sceneKey === "data-content" || sceneKey === "controls-lab" ? 1140 : 1020
    minimumHeight: 680
    title: sceneTitle
    color: "transparent"
    flags: Qt.Window | Qt.WindowTitleHint | Qt.WindowMinimizeButtonHint | Qt.WindowMaximizeButtonHint | Qt.WindowCloseButtonHint

    D.DWindow.enabled: true
    D.DWindow.themeType: Theme.dark ? D.ApplicationHelper.DarkType : D.ApplicationHelper.LightType

    QtObject {
        id: sceneState

        property string sidebarSearchText: ""
        property string currentSidebarTitle: qsTr("工作台")
        property int tabIndex: 0
        property int detailIndex: 1
        property int dataIndex: 1
        property int themeIndex: 0
        property int densityIndex: 1
        property int environmentIndex: 1
        property int channelIndex: 0
        property int validationScore: 88
        property int refreshMinutes: 15
        property bool desktopNotify: true
        property bool inAppNotify: true
        property bool compactRows: true
        property bool autoSync: true
        property bool crashCollection: true
        property bool emptyRecovered: false
        property string workspaceName: qsTr("UOS Design Lab")
        property string endpoint: "https://api.design.local"
        property string password: ""
        property string notes: qsTr("在真实实验窗里记录更长的操作备注、观察结果和复核批注。")
        property string lastMenuAction: qsTr("尚未触发任何菜单动作")
        property string lastNotificationAction: qsTr("尚未触发通知")
    }

    property int toastSerial: 0
    readonly property int headerOverlap: sceneHeader.height

    function themeIndexForMode(mode) {
        if (mode === "light")
            return 1
        if (mode === "dark")
            return 2
        return 0
    }

    function applyThemeIndex(index) {
        sceneState.themeIndex = index
        Theme.mode = index === 1 ? "light" : index === 2 ? "dark" : "system"
    }

    readonly property var defaultSidebarSections: [
        {
            title: qsTr("基础"),
            items: [
                { title: qsTr("工作台"), subtitle: qsTr("总览与运行态"), iconSource: Qt.resolvedUrl("../assets/overview.svg") },
                { title: qsTr("交互"), subtitle: qsTr("控件与反馈"), iconSource: Qt.resolvedUrl("../assets/devices.svg") }
            ]
        },
        {
            title: qsTr("内容"),
            items: [
                { title: qsTr("排版"), subtitle: qsTr("文本与层级"), iconSource: Qt.resolvedUrl("../assets/appearance.svg") },
                { title: qsTr("组件"), subtitle: qsTr("设置与空态"), iconSource: Qt.resolvedUrl("../assets/task.svg") },
                { title: qsTr("数据"), subtitle: qsTr("图表与表格"), iconSource: Qt.resolvedUrl("../assets/chart.svg") }
            ]
        }
    ]

    readonly property var detailSidebarSections: [
        {
            title: qsTr("任务池"),
            items: [
                { title: qsTr("待复核"), subtitle: qsTr("高优先级"), iconSource: Qt.resolvedUrl("../assets/shield.svg") },
                { title: qsTr("处理中"), subtitle: qsTr("跟踪进度"), iconSource: Qt.resolvedUrl("../assets/sync.svg") }
            ]
        },
        {
            title: qsTr("归档"),
            items: [
                { title: qsTr("窗口结构"), subtitle: qsTr("已通过"), iconSource: Qt.resolvedUrl("../assets/window.svg") },
                { title: qsTr("数据密度"), subtitle: qsTr("复查中"), iconSource: Qt.resolvedUrl("../assets/storage.svg") }
            ]
        }
    ]

    readonly property var settingsSidebarItems: [
        { title: qsTr("常规"), subtitle: qsTr("基础偏好"), iconSource: Qt.resolvedUrl("../assets/overview.svg") },
        { title: qsTr("外观"), subtitle: qsTr("主题与密度"), iconSource: Qt.resolvedUrl("../assets/appearance.svg") },
        { title: qsTr("通知"), subtitle: qsTr("系统与应用内"), iconSource: Qt.resolvedUrl("../assets/window.svg") },
        { title: qsTr("同步"), subtitle: qsTr("刷新策略"), iconSource: Qt.resolvedUrl("../assets/sync.svg") },
        { title: qsTr("高级"), subtitle: qsTr("日志与审计"), iconSource: Qt.resolvedUrl("../assets/shield.svg") }
    ]

    readonly property var dataSidebarItems: [
        { title: qsTr("概览"), subtitle: qsTr("健康状态"), iconSource: Qt.resolvedUrl("../assets/overview.svg") },
        { title: qsTr("数据集"), subtitle: qsTr("表格与趋势"), iconSource: Qt.resolvedUrl("../assets/chart.svg") },
        { title: qsTr("资源"), subtitle: qsTr("配额与用量"), iconSource: Qt.resolvedUrl("../assets/storage.svg") },
        { title: qsTr("队列"), subtitle: qsTr("任务与告警"), iconSource: Qt.resolvedUrl("../assets/task.svg") },
        { title: qsTr("审计"), subtitle: qsTr("人工复核"), iconSource: Qt.resolvedUrl("../assets/audit.svg") }
    ]

    readonly property var controlsSidebarItems: [
        { title: qsTr("输入"), subtitle: qsTr("文本与检索"), iconSource: Qt.resolvedUrl("../assets/devices.svg") },
        { title: qsTr("选择"), subtitle: qsTr("单选与下拉"), iconSource: Qt.resolvedUrl("../assets/appearance.svg") },
        { title: qsTr("反馈"), subtitle: qsTr("通知与进度"), iconSource: Qt.resolvedUrl("../assets/window.svg") },
        { title: qsTr("按钮"), subtitle: qsTr("操作形态"), iconSource: Qt.resolvedUrl("../assets/task.svg") },
        { title: qsTr("状态"), subtitle: qsTr("同步与密度"), iconSource: Qt.resolvedUrl("../assets/sync.svg") }
    ]

    readonly property var dialogSidebarItems: [
        { title: qsTr("对话框"), subtitle: qsTr("确认与关于"), iconSource: Qt.resolvedUrl("../assets/window.svg") },
        { title: qsTr("菜单"), subtitle: qsTr("动作与上下文"), iconSource: Qt.resolvedUrl("../assets/task.svg") },
        { title: qsTr("通知"), subtitle: qsTr("系统与应用内"), iconSource: Qt.resolvedUrl("../assets/devices.svg") },
        { title: qsTr("步骤"), subtitle: qsTr("复核流程"), iconSource: Qt.resolvedUrl("../assets/shield.svg") }
    ]

    readonly property var emptySidebarItems: [
        { title: qsTr("当前结果"), subtitle: qsTr("空态或恢复"), iconSource: Qt.resolvedUrl("../assets/overview.svg") },
        { title: qsTr("推荐动作"), subtitle: qsTr("继续下一步"), iconSource: Qt.resolvedUrl("../assets/task.svg") },
        { title: qsTr("反馈"), subtitle: qsTr("提示与通知"), iconSource: Qt.resolvedUrl("../assets/window.svg") },
        { title: qsTr("审计"), subtitle: qsTr("人工核验"), iconSource: Qt.resolvedUrl("../assets/audit.svg") }
    ]

    readonly property var typographySidebarSections: [
        {
            title: qsTr("层级"),
            items: [
                { title: qsTr("标题"), subtitle: qsTr("主层级"), iconSource: Qt.resolvedUrl("../assets/appearance.svg") },
                { title: qsTr("正文"), subtitle: qsTr("阅读区"), iconSource: Qt.resolvedUrl("../assets/overview.svg") }
            ]
        },
        {
            title: qsTr("语义"),
            items: [
                { title: qsTr("说明"), subtitle: qsTr("辅助信息"), iconSource: Qt.resolvedUrl("../assets/task.svg") },
                { title: qsTr("代码"), subtitle: qsTr("等宽内容"), iconSource: Qt.resolvedUrl("../assets/storage.svg") }
            ]
        }
    ]

    readonly property var detailItems: [
        {
            title: qsTr("窗口顶栏核验"),
            status: qsTr("通过"),
            tone: "positive",
            description: qsTr("确认统一顶栏、菜单入口和右上角按钮带仍然在真实 header 上。"),
            meta: qsTr("今日 09:30")
        },
        {
            title: qsTr("侧栏连续性复查"),
            status: qsTr("处理中"),
            tone: "info",
            description: qsTr("检查分栏表面是否从顶部到底部连续展示，没有多余品牌块和重复标题。"),
            meta: qsTr("今日 11:10")
        },
        {
            title: qsTr("内容密度回归"),
            status: qsTr("待处理"),
            tone: "warning",
            description: qsTr("验证详情区、表格区和设置区是否保持桌面节奏，没有退化成少量超大卡片。"),
            meta: qsTr("今日 13:45")
        }
    ]

    readonly property var dataRows: [
        { name: qsTr("Unified Header Audit"), source: qsTr("主窗口"), status: qsTr("通过"), tone: "positive", progress: 100 },
        { name: qsTr("Sidebar Surface Continuity"), source: qsTr("总览页"), status: qsTr("通过"), tone: "positive", progress: 96 },
        { name: qsTr("Component Density Review"), source: qsTr("组件页"), status: qsTr("复查"), tone: "warning", progress: 74 },
        { name: qsTr("Desktop Runtime Capture"), source: qsTr("真实窗口"), status: qsTr("处理中"), tone: "info", progress: 61 },
        { name: qsTr("Manual Screenshot Pass"), source: qsTr("人工复核"), status: qsTr("待补充"), tone: "danger", progress: 46 }
    ]

    function openWindow() {
        if (visible) {
            raise()
            requestActivate()
            return
        }

        visible = true
        Qt.callLater(function() {
            if (!visible)
                return
            show()
            raise()
            requestActivate()
        })
    }

    function resetSidebarSelection() {
        if (groupedSidebar && groupedSections.length > 0 && groupedSections[0].items.length > 0)
            sceneState.currentSidebarTitle = groupedSections[0].items[0].title
        else if (!groupedSidebar && flatSidebarItems.length > 0)
            sceneState.currentSidebarTitle = flatSidebarItems[0].title
    }

    function showToast(message, tone) {
        const currentTone = tone === undefined ? "info" : tone
        const duration = currentTone === "danger" ? 5000 : 3000

        D.DTK.sendMessage(root,
                          String(message),
                          "",
                          duration,
                          "scene-toast-" + (++root.toastSerial))
    }

    function sendSystemNotification(notificationTitle, notificationBody) {
        const title = notificationTitle === undefined ? sceneTitle : notificationTitle
        const body = notificationBody === undefined ? sceneSummary : notificationBody
        if (!DesktopDemoBridge.showSystemNotification(title, body, "preferences-desktop-notification"))
            showToast(qsTr("系统通知发送失败，请检查 notify-send 是否可用。"))
    }

    function notifyInApp(message) {
        sceneState.lastNotificationAction = message
        if (sceneState.inAppNotify)
            showToast(message)
        else
            showToast(qsTr("应用内通知开关当前关闭。"))
    }

    function notifySystem(message) {
        sceneState.lastNotificationAction = message
        if (sceneState.desktopNotify)
            sendSystemNotification(sceneTitle, message)
        else
            showToast(qsTr("系统通知开关当前关闭。"))
    }

    onSceneKeyChanged: resetSidebarSelection()

    Component.onCompleted: {
        resetSidebarSelection()
        sceneState.themeIndex = root.themeIndexForMode(Theme.mode)
    }

    Connections {
        target: Theme

        function onModeChanged() {
            const nextIndex = root.themeIndexForMode(Theme.mode)
            if (sceneState.themeIndex !== nextIndex)
                sceneState.themeIndex = nextIndex
        }
    }

    D.AboutDialog {
        id: aboutDialog

        visible: false
        transientParent: root
        modality: Qt.WindowModal
        windowTitle: root.sceneTitle
        productName: root.sceneTitle
        productIcon: Qt.resolvedUrl("../assets/logo-mark.png")
        version: Qt.application.version
        description: root.sceneSummary
    }

    D.Menu {
        id: controlsActionMenu

        D.MenuItem {
            text: qsTr("打开关于")
            onTriggered: {
                sceneState.lastMenuAction = text
                aboutDialog.visible = true
            }
        }

        D.MenuItem {
            text: qsTr("打开反馈对话框")
            onTriggered: {
                sceneState.lastMenuAction = text
                feedbackDialog.visible = true
            }
        }

        D.MenuItem {
            text: qsTr("应用内通知")
            onTriggered: {
                sceneState.lastMenuAction = text
                root.notifyInApp(qsTr("动作菜单已触发应用内通知。"))
            }
        }

        D.MenuSeparator { }

        D.Menu {
            title: qsTr("主题")

            D.MenuItem {
                text: qsTr("跟随系统")
                checkable: true
                checked: sceneState.themeIndex === 0
                onTriggered: {
                    sceneState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(0)
                }
            }

            D.MenuItem {
                text: qsTr("浅色")
                checkable: true
                checked: sceneState.themeIndex === 1
                onTriggered: {
                    sceneState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(1)
                }
            }

            D.MenuItem {
                text: qsTr("深色")
                checkable: true
                checked: sceneState.themeIndex === 2
                onTriggered: {
                    sceneState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(2)
                }
            }
        }

        D.MenuSeparator { }

        D.MenuItem {
            text: qsTr("系统通知")
            onTriggered: {
                sceneState.lastMenuAction = text
                root.notifySystem(qsTr("动作菜单已触发真实系统通知。"))
            }
        }
    }

    D.Menu {
        id: controlsStatusMenu

        D.MenuItem {
            text: qsTr("切换到开发环境")
            onTriggered: {
                sceneState.lastMenuAction = text
                sceneState.environmentIndex = 0
            }
        }

        D.MenuItem {
            text: qsTr("切换到预发布环境")
            onTriggered: {
                sceneState.lastMenuAction = text
                sceneState.environmentIndex = 1
            }
        }

        D.MenuItem {
            text: qsTr("切换到生产环境")
            onTriggered: {
                sceneState.lastMenuAction = text
                sceneState.environmentIndex = 2
            }
        }
    }

    D.Menu {
        id: controlsIconMenu

        D.MenuItem {
            text: qsTr("打开分组侧栏窗")
            icon.source: Qt.resolvedUrl("../assets/window.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                sceneState.lastMenuAction = text
                root.sceneKey = "grouped-sidebar"
            }
        }

        D.MenuItem {
            text: qsTr("打开数据内容窗")
            icon.source: Qt.resolvedUrl("../assets/chart.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                sceneState.lastMenuAction = text
                root.sceneKey = "data-content"
            }
        }

        D.MenuItem {
            text: qsTr("打开排版实验窗")
            icon.source: Qt.resolvedUrl("../assets/appearance.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                sceneState.lastMenuAction = text
                root.sceneKey = "typography-content"
            }
        }
    }

    D.Menu {
        id: controlsCompleteMenu

        D.MenuItem {
            text: qsTr("概览动作")
            icon.source: Qt.resolvedUrl("../assets/overview.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                sceneState.lastMenuAction = text
                root.notifyInApp(qsTr("完整菜单已触发概览动作。"))
            }
        }

        D.MenuItem {
            text: qsTr("通知动作")
            icon.source: Qt.resolvedUrl("../assets/task.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                sceneState.lastMenuAction = text
                root.notifyInApp(qsTr("完整菜单已触发应用内通知。"))
            }
        }

        D.Menu {
            title: qsTr("主题")

            D.MenuItem {
                text: qsTr("跟随系统")
                checkable: true
                checked: sceneState.themeIndex === 0
                onTriggered: {
                    sceneState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(0)
                }
            }

            D.MenuItem {
                text: qsTr("浅色")
                checkable: true
                checked: sceneState.themeIndex === 1
                onTriggered: {
                    sceneState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(1)
                }
            }

            D.MenuItem {
                text: qsTr("深色")
                checkable: true
                checked: sceneState.themeIndex === 2
                onTriggered: {
                    sceneState.lastMenuAction = title + " / " + text
                    root.applyThemeIndex(2)
                }
            }
        }

        D.MenuSeparator { }

        D.MenuItem {
            text: qsTr("系统通知")
            icon.source: Qt.resolvedUrl("../assets/audit.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                sceneState.lastMenuAction = text
                root.notifySystem(qsTr("完整菜单已触发真实系统通知。"))
            }
        }
    }

    D.Menu {
        id: controlsContextMenu

        D.MenuItem {
            text: qsTr("应用内通知")
            icon.source: Qt.resolvedUrl("../assets/task.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                sceneState.lastMenuAction = text
                root.notifyInApp(qsTr("右键菜单已触发应用内通知。"))
            }
        }

        D.MenuItem {
            text: qsTr("系统通知")
            icon.source: Qt.resolvedUrl("../assets/audit.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                sceneState.lastMenuAction = text
                root.notifySystem(qsTr("右键菜单已触发真实系统通知。"))
            }
        }

        D.MenuSeparator { }

        D.MenuItem {
            text: qsTr("清空记录")
            onTriggered: {
                sceneState.lastMenuAction = text
                sceneState.notes = ""
            }
        }
    }

    header: D.TitleBar {
        id: sceneHeader

        Item {
            anchors.fill: parent
            z: -1

            Item {
                id: headerSidebarSurface
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: root.sidebarWidth

                Rectangle {
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    width: 1
                    color: Theme.divider
                }
            }

            Rectangle {
                id: headerContentSurface
                anchors.left: headerSidebarSurface.right
                anchors.top: parent.top
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                color: Theme.bg
                // uos-design: allow-live-header-sampling x11/dxcb blur reads as compositor tint here,
                // so sample same-window content for the right header band only.
                readonly property Item glassSourceItem: contentBase
                readonly property point blurSourcePos: {
                    if (!glassSourceItem)
                        return Qt.point(0, 0)
                    return headerContentSurface.mapToItem(glassSourceItem, 0, 0)
                }

                D.StyledBehindWindowBlur {
                    control: headerContentSurface
                    anchors.fill: parent
                    cornerRadius: 0
                    blendColor: valid
                                ? Qt.rgba(
                                      Theme.bg.r,
                                      Theme.bg.g,
                                      Theme.bg.b,
                                      root.headerToolbarOverlayOpacity)
                                : Theme.headerBlurFallback
                }

                ShaderEffectSource {
                    id: headerBackdropSource
                    anchors.fill: parent
                    sourceItem: headerContentSurface.glassSourceItem
                    sourceRect: Qt.rect(
                                    headerContentSurface.blurSourcePos.x,
                                    headerContentSurface.blurSourcePos.y,
                                    width,
                                    height)
                    live: true
                    hideSource: false
                    recursive: false
                    smooth: true
                    visible: false
                }

                MultiEffect {
                    anchors.fill: parent
                    source: headerBackdropSource
                    blurEnabled: true
                    blur: 0.62
                    blurMax: 72
                    saturation: 1.04
                    brightness: Theme.dark ? 0.06 : 0.03
                    autoPaddingEnabled: false
                    opacity: 0.5
                    visible: headerBackdropSource.sourceItem !== null
                }
            }
        }

        BrandLogo {
            anchors.left: parent.left
            anchors.leftMargin: 9
            anchors.verticalCenter: parent.verticalCenter
            source: Qt.resolvedUrl("../assets/logo-mark.svg")
            implicitWidth: 32
            implicitHeight: 32
        }

        menu: D.Menu {
            D.MenuItem {
                text: qsTr("应用内通知")
                onTriggered: root.showToast(qsTr("%1 的应用内通知已触发。").arg(root.sceneTitle))
            }

            D.MenuItem {
                text: qsTr("系统通知")
                onTriggered: root.sendSystemNotification()
            }

            D.MenuSeparator { }

            D.Menu {
                title: qsTr("主题")

                D.MenuItem {
                    text: qsTr("跟随系统")
                    checkable: true
                    checked: sceneState.themeIndex === 0
                    onTriggered: root.applyThemeIndex(0)
                }

                D.MenuItem {
                    text: qsTr("浅色")
                    checkable: true
                    checked: sceneState.themeIndex === 1
                    onTriggered: root.applyThemeIndex(1)
                }

                D.MenuItem {
                    text: qsTr("深色")
                    checkable: true
                    checked: sceneState.themeIndex === 2
                    onTriggered: root.applyThemeIndex(2)
                }
            }

            D.Menu {
                title: qsTr("密度")

                D.MenuItem {
                    text: qsTr("紧凑")
                    checkable: true
                    checked: sceneState.densityIndex === 0
                    onTriggered: sceneState.densityIndex = 0
                }

                D.MenuItem {
                    text: qsTr("均衡")
                    checkable: true
                    checked: sceneState.densityIndex === 1
                    onTriggered: sceneState.densityIndex = 1
                }

                D.MenuItem {
                    text: qsTr("舒展")
                    checkable: true
                    checked: sceneState.densityIndex === 2
                    onTriggered: sceneState.densityIndex = 2
                }
            }

            D.MenuSeparator { }

            D.MenuItem {
                text: qsTr("关于当前窗口")
                onTriggered: aboutDialog.visible = true
            }

            D.MenuItem {
                text: qsTr("关闭窗口")
                onTriggered: root.close()
            }
        }

        D.WindowButtonGroup {
            anchors.top: parent.top
            anchors.right: parent.right
        }
    }

    Item {
        anchors.fill: parent
        anchors.topMargin: -root.headerOverlap

        Item {
            id: sidebarShell
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: root.sidebarWidth

            D.StyledBehindWindowBlur {
                control: sidebarShell
                anchors.fill: parent
                cornerRadius: 0
                blendColor: valid ? Theme.sidebarBlurBlend : Theme.sidebarBlurFallback
            }

            Rectangle {
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                anchors.right: parent.right
                width: 1
                color: Theme.divider
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.leftMargin: 10
                anchors.rightMargin: 10
                anchors.topMargin: root.headerOverlap + 16
                anchors.bottomMargin: 10
                spacing: 10

                D.SearchEdit {
                    Layout.fillWidth: true
                    Layout.preferredWidth: 360
                    text: sceneState.sidebarSearchText
                    placeholderText: activeFocus ? qsTr("搜索当前窗口") : ""
                    onTextChanged: sceneState.sidebarSearchText = text
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    Repeater {
                        model: root.groupedSidebar ? root.groupedSections : [
                            { title: "", items: root.flatSidebarItems }
                        ]

                        ColumnLayout {
                            required property var modelData
                            Layout.fillWidth: true
                            spacing: 6

                            QQC2.Label {
                                visible: modelData.title.length > 0
                                text: modelData.title
                                color: Theme.textMuted
                                font.pixelSize: Theme.fontCaption
                                font.weight: Theme.fontWeightMedium
                                leftPadding: 10
                            }

                            Repeater {
                                model: modelData.items

                                SidebarNavItem {
                                    required property int index
                                    required property var modelData
                                    Layout.fillWidth: true
                                    visible: sceneState.sidebarSearchText.length === 0
                                        || modelData.title.indexOf(sceneState.sidebarSearchText) !== -1
                                        || modelData.subtitle.indexOf(sceneState.sidebarSearchText) !== -1
                                    title: modelData.title
                                    subtitle: modelData.subtitle
                                    iconSource: modelData.iconSource
                                    current: sceneState.currentSidebarTitle === modelData.title
                                    onClicked: sceneState.currentSidebarTitle = modelData.title
                                }
                            }
                        }
                    }
                }

                Item {
                    Layout.fillHeight: true
                }

                Rectangle {
                    visible: false
                    Layout.fillWidth: true
                    implicitHeight: visible ? sidebarPromptColumn.implicitHeight + 20 : 0
                    radius: Theme.radiusLg
                    color: Theme.cardBg
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        id: sidebarPromptColumn
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        QQC2.Label {
                            Layout.fillWidth: true
                            text: root.sceneSummary
                            color: Theme.textPrimary
                            wrapMode: Text.WordWrap
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            D.Button {
                                text: qsTr("应用内通知")
                                onClicked: root.showToast(qsTr("%1 已显示应用内通知。").arg(root.sceneTitle))
                            }

                            D.Button {
                                text: qsTr("系统通知")
                                onClicked: root.sendSystemNotification()
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            id: contentBase
            anchors.left: sidebarShell.right
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            color: Theme.bg

            D.ScrollView {
                id: contentScrollView
                anchors.fill: parent
                clip: true
                contentWidth: availableWidth
                contentHeight: contentRoot.implicitHeight

                QQC2.ScrollBar.vertical: QQC2.ScrollBar {
                    parent: contentScrollView
                    anchors.top: parent.top
                    anchors.topMargin: root.headerOverlap + Theme.headerContentUnderlapInset
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                }

                Item {
                    id: contentRoot
                    width: contentScrollView.availableWidth
                    implicitHeight: contentColumn.implicitHeight
                                    + root.headerOverlap
                                    + 28
                                    + Theme.headerContentUnderlapInset

                    ColumnLayout {
                        id: contentColumn
                        anchors.top: parent.top
                        anchors.topMargin: root.headerOverlap + Theme.headerContentUnderlapInset
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.leftMargin: 28
                        anchors.rightMargin: 28
                        anchors.bottomMargin: 28
                        spacing: Theme.sectionGap

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: root.sceneTitle
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontHeading
                                font.weight: Theme.fontWeightSemiBold
                                wrapMode: Text.WordWrap
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: root.sceneSummary
                                color: Theme.textSecondary
                                wrapMode: Text.WordWrap
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 10

                                StatusBadge {
                                    text: root.groupedSidebar ? qsTr("分组侧栏") : qsTr("扁平侧栏")
                                    tone: root.groupedSidebar ? "info" : "positive"
                                }

                                StatusBadge {
                                    text: root.currentThemeText
                                    tone: "warning"
                                }

                                StatusBadge {
                                    text: root.currentDensityText
                                    tone: "neutral"
                                }
                            }
                        }

                        Loader {
                            Layout.fillWidth: true
                            sourceComponent: {
                                if (root.sceneKey === "controls-lab")
                                    return controlsLabContent
                                if (root.sceneKey === "dialog-lab")
                                    return dialogLabContent
                                if (root.sceneKey === "flat-sidebar")
                                    return flatSidebarContent
                                if (root.sceneKey === "detail-content")
                                    return detailContent
                                if (root.sceneKey === "data-content")
                                    return dataContent
                                if (root.sceneKey === "typography-content")
                                    return typographyContent
                                if (root.sceneKey === "empty-state")
                                    return emptyStateContent
                                return groupedSidebarContent
                            }
                        }
                    }
                }
            }
        }

    }

    D.DialogWindow {
        id: feedbackDialog

        visible: false
        transientParent: root
        modality: Qt.WindowModal
        title: qsTr("桌面反馈回放")
        icon: Qt.resolvedUrl("../assets/logo-mark.png")
        width: 460
        minimumWidth: width
        maximumWidth: width

        ColumnLayout {
            width: parent.width
            spacing: 10

            D.Label {
                Layout.fillWidth: true
                Layout.leftMargin: 40
                Layout.rightMargin: 40
                text: qsTr("回看最近一次桌面反馈操作，确认菜单、通知和弹层路径都已经回到标准 DTK 实现。")
                wrapMode: Text.WordWrap
            }

            D.Label {
                Layout.fillWidth: true
                Layout.leftMargin: 40
                Layout.rightMargin: 40
                text: qsTr("最近菜单动作：%1").arg(sceneState.lastMenuAction)
                wrapMode: Text.WordWrap
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: 12
                Layout.bottomMargin: 12
                spacing: 10

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 180
                    text: qsTr("关闭")
                    onClicked: feedbackDialog.close()
                }

                D.RecommandButton {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 180
                    text: qsTr("完成回放")
                    onClicked: {
                        feedbackDialog.close()
                        root.showToast(qsTr("桌面反馈回放已完成。"))
                    }
                }
            }
        }
    }

    Component {
        id: groupedSidebarContent

        ColumnLayout {
            spacing: Theme.sectionGap

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                D.ButtonBox {
                    Layout.fillWidth: true

                    D.ToolButton {
                        text: qsTr("概览")
                        hoverEnabled: true
                        checkable: true
                        checked: sceneState.tabIndex === 0
                        onClicked: sceneState.tabIndex = 0
                    }

                    D.ToolButton {
                        text: qsTr("状态")
                        hoverEnabled: true
                        checkable: true
                        checked: sceneState.tabIndex === 1
                        onClicked: sceneState.tabIndex = 1
                    }

                    D.ToolButton {
                        text: qsTr("任务")
                        hoverEnabled: true
                        checkable: true
                        checked: sceneState.tabIndex === 2
                        onClicked: sceneState.tabIndex = 2
                    }
                }

                D.RecommandButton {
                    text: qsTr("打开通知")
                    onClicked: root.showToast(qsTr("分组侧栏窗口中的动作已触发。"))
                }
            }

            GridLayout {
                Layout.fillWidth: true
                columns: Theme.gridColumns(width, Theme.metricTileMinWidth, 3, 12, 1)
                columnSpacing: 12
                rowSpacing: 12

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("结构")
                    valueText: qsTr("统一顶栏")
                    description: qsTr("菜单、最小化、最大化、关闭位于真实 header。")
                    tone: Theme.success
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("侧栏")
                    valueText: qsTr("分组")
                    description: qsTr("通过组标题组织导航，而不是塞成一列无层次列表。")
                    tone: Theme.info
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("通知")
                    valueText: sceneState.inAppNotify ? qsTr("应用内") : qsTr("静默")
                    description: qsTr("用真实动作触发应用内和系统通知。")
                    tone: Theme.warning
                }
            }

            GridLayout {
                Layout.fillWidth: true
                columns: width > 920 ? 2 : 1
                columnSpacing: 16
                rowSpacing: 16

                SectionCard {
                    Layout.fillWidth: true
                    title: qsTr("状态面板")
                    subtitle: qsTr("展示桌面态概览、反馈和动作入口。")

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: Math.max(92, groupedSidebarStatusSummary.implicitHeight + 28)
                        radius: Theme.radiusMd
                        color: Theme.withAlpha(Theme.accentBackground, Theme.dark ? 0.18 : 0.10)
                        border.width: 1
                        border.color: Theme.withAlpha(Theme.accentBackground, 0.24)

                        ColumnLayout {
                            id: groupedSidebarStatusSummary
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 6

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("当前窗口使用 DTK 标准 header")
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontTitle
                                font.weight: Theme.fontWeightSemiBold
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("适合直接核验侧栏连续性、标题栏按钮带和主内容区排版。")
                                color: Theme.textSecondary
                                wrapMode: Text.WordWrap
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12

                        D.Button {
                            text: qsTr("应用内通知")
                            onClicked: root.showToast(qsTr("分组侧栏窗口中的应用内通知正常。"))
                        }

                        D.Button {
                            text: qsTr("系统通知")
                            onClicked: root.sendSystemNotification()
                        }
                    }
                }

                SectionCard {
                    Layout.fillWidth: true
                    title: qsTr("任务列表")
                    subtitle: qsTr("列表保持紧凑节奏和统一操作列。")

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 0

                        Repeater {
                            model: [
                                {
                                    iconSource: Qt.resolvedUrl("../assets/window.svg"),
                                    title: qsTr("检查统一顶栏"),
                                    description: qsTr("确认窗口按钮和菜单仍位于真实二合一工具栏。"),
                                    statusText: qsTr("完成"),
                                    statusColor: Theme.success
                                },
                                {
                                    iconSource: Qt.resolvedUrl("../assets/storage.svg"),
                                    title: qsTr("检查侧栏分组"),
                                    description: qsTr("验证组标题、子项和选中态层级清晰。"),
                                    statusText: qsTr("进行中"),
                                    statusColor: Theme.info
                                },
                                {
                                    iconSource: Qt.resolvedUrl("../assets/chart.svg"),
                                    title: qsTr("检查内容节奏"),
                                    description: qsTr("指标卡、任务块和说明区不应膨胀成少量大块。"),
                                    statusText: qsTr("待复核"),
                                    statusColor: Theme.warning
                                }
                            ]

                            TaskRow {
                                required property var modelData
                                Layout.fillWidth: true
                                iconSource: modelData.iconSource
                                title: modelData.title
                                description: modelData.description
                                statusText: modelData.statusText
                                statusColor: modelData.statusColor
                                actionText: qsTr("查看")
                                onActionTriggered: root.showToast(qsTr("已打开：%1").arg(modelData.title))
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: flatSidebarContent

        GridLayout {
            columns: width > 920 ? 2 : 1
            columnSpacing: 16
            rowSpacing: 16

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("稳定设置页")
                subtitle: qsTr("用扁平侧栏搭配设置型内容区。")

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
                                model: [
                                    { label: qsTr("跟随系统") },
                                    { label: qsTr("浅色") },
                                    { label: qsTr("深色") }
                                ]
                                textRole: "label"
                                currentIndex: sceneState.themeIndex
                                onActivated: root.applyThemeIndex(index)
                            }
                        ]
                    }

                    SettingRow {
                        Layout.fillWidth: true
                        leadingWidth: 24
                        iconSource: Qt.resolvedUrl("../assets/storage.svg")
                        title: qsTr("列表密度")
                        description: qsTr("控制设置型页面在紧凑和舒展之间切换。")
                        controlColumnWidth: Theme.controlColumnMedium
                        controlSlot: [
                            D.ComboBox {
                                width: Theme.controlColumnMedium
                                implicitWidth: Theme.controlColumnMedium
                                model: [
                                    { label: qsTr("紧凑") },
                                    { label: qsTr("均衡") },
                                    { label: qsTr("舒展") }
                                ]
                                textRole: "label"
                                currentIndex: sceneState.densityIndex
                                onActivated: sceneState.densityIndex = index
                            }
                        ]
                    }

                    SettingRow {
                        Layout.fillWidth: true
                        leadingWidth: 24
                        iconSource: Qt.resolvedUrl("../assets/window.svg")
                        title: qsTr("桌面通知")
                        description: qsTr("打开后可发送真实系统通知用于联调。")
                        controlColumnWidth: Theme.controlColumnNarrow
                        controlSlot: [
                            D.Switch {
                                checked: sceneState.desktopNotify
                                onClicked: sceneState.desktopNotify = checked
                            }
                        ]
                    }

                    SettingRow {
                        Layout.fillWidth: true
                        leadingWidth: 24
                        iconSource: Qt.resolvedUrl("../assets/task.svg")
                        title: qsTr("应用内通知")
                        description: qsTr("开启后可以显示 DTK FloatingMessage。")
                        dividerVisible: false
                        controlColumnWidth: Theme.controlColumnNarrow
                        controlSlot: [
                            D.Switch {
                                checked: sceneState.inAppNotify
                                onClicked: sceneState.inAppNotify = checked
                            }
                        ]
                    }
                }
            }

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("布局与反馈")
                subtitle: qsTr("扁平侧栏适合配合摘要卡、按钮和反馈块。")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    StatusBadge {
                        text: sceneState.desktopNotify ? qsTr("系统通知") : qsTr("静默")
                        tone: sceneState.desktopNotify ? "info" : "neutral"
                    }

                    StatusBadge {
                        text: sceneState.inAppNotify ? qsTr("应用内提示") : qsTr("无提示")
                        tone: sceneState.inAppNotify ? "positive" : "warning"
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 120
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 14
                        spacing: 8

                        QQC2.Label {
                            text: qsTr("扁平侧栏窗口更适合设置、偏好和工具类内容。")
                            color: Theme.textStrong
                            font.pixelSize: Theme.fontTitle
                            font.weight: Theme.fontWeightSemiBold
                            wrapMode: Text.WordWrap
                        }

                        QQC2.Label {
                            text: qsTr("你可以直接切换上方开关，然后触发系统通知或应用内提示。")
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    D.Button {
                        text: qsTr("应用内通知")
                        enabled: sceneState.inAppNotify
                        onClicked: root.showToast(qsTr("扁平侧栏窗口中的应用内通知正常。"))
                    }

                    D.Button {
                        text: qsTr("系统通知")
                        enabled: sceneState.desktopNotify
                        onClicked: root.sendSystemNotification()
                    }
                }

                D.ProgressBar {
                    Layout.fillWidth: true
                    from: 0
                    to: 100
                    value: sceneState.desktopNotify && sceneState.inAppNotify ? 88 : 62
                    Layout.preferredHeight: 12
                }
            }
        }
    }

    Component {
        id: detailContent

        ColumnLayout {
            spacing: Theme.sectionGap

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                StatusBadge {
                    text: root.currentDetail.status
                    tone: root.currentDetail.tone
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    text: root.currentDetail.meta
                    color: Theme.textSecondary
                    horizontalAlignment: Text.AlignRight
                    elide: Text.ElideRight
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 16

                Rectangle {
                    Layout.preferredWidth: 320
                    Layout.fillHeight: true
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        Repeater {
                            model: root.detailItems

                            Rectangle {
                                required property int index
                                required property var modelData
                                Layout.fillWidth: true
                                implicitHeight: Math.max(82, detailCardContent.implicitHeight + 24)
                                radius: Theme.radiusMd
                                color: sceneState.detailIndex === index
                                    ? Theme.withAlpha(Theme.badgeForeground(modelData.tone), Theme.dark ? 0.18 : 0.10)
                                    : detailCardArea.containsMouse
                                        ? Theme.surfaceHover
                                        : "transparent"
                                border.width: 1
                                border.color: sceneState.detailIndex === index
                                    ? Theme.withAlpha(Theme.badgeForeground(modelData.tone), 0.24)
                                    : detailCardArea.containsMouse
                                        ? Theme.borderStrong
                                        : "transparent"

                                MouseArea {
                                    id: detailCardArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: sceneState.detailIndex = index
                                }

                                ColumnLayout {
                                    id: detailCardContent
                                    anchors.fill: parent
                                    anchors.margins: 12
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
                                            text: modelData.status
                                            tone: modelData.tone
                                        }
                                    }

                                    QQC2.Label {
                                        Layout.fillWidth: true
                                        Layout.minimumWidth: 0
                                        text: modelData.description
                                        color: Theme.textSecondary
                                        wrapMode: Text.WordWrap
                                        maximumLineCount: 2
                                    }
                                }
                            }
                        }
                    }
                }

                SectionCard {
                    Layout.fillWidth: true
                    title: root.currentDetail.title
                    subtitle: qsTr("右侧详情区展示当前选中项的摘要、动作和进度。")

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: root.currentDetail.description
                        color: Theme.textPrimary
                        wrapMode: Text.WordWrap
                    }

                    D.ProgressBar {
                        Layout.fillWidth: true
                        from: 0
                        to: 100
                        value: root.currentDetail.tone === "positive" ? 100 : root.currentDetail.tone === "info" ? 68 : 46
                        Layout.preferredHeight: 12
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 2
                        columnSpacing: 12
                        rowSpacing: 12

                        MetricTile {
                            Layout.fillWidth: true
                            label: qsTr("当前状态")
                            valueText: root.currentDetail.status
                            description: qsTr("对应的详情项会在这里持续同步。")
                            tone: Theme.badgeForeground(root.currentDetail.tone)
                        }

                        MetricTile {
                            Layout.fillWidth: true
                            label: qsTr("更新时间")
                            valueText: root.currentDetail.meta
                            description: qsTr("适合任务审阅、详情浏览和资源管理界面。")
                            tone: Theme.info
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12

                        D.Button {
                            text: qsTr("记录反馈")
                            onClicked: root.showToast(qsTr("已记录：%1").arg(root.currentDetail.title))
                        }

                        D.Button {
                            text: qsTr("系统通知")
                            onClicked: root.sendSystemNotification()
                        }
                    }
                }
            }
        }
    }

    Component {
        id: dataContent

        ColumnLayout {
            spacing: Theme.sectionGap

            GridLayout {
                Layout.fillWidth: true
                columns: 4
                columnSpacing: 12
                rowSpacing: 12

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("健康得分")
                    valueText: "92"
                    description: qsTr("统一顶栏和窗口结构稳定。")
                    tone: Theme.success
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("趋势")
                    valueText: qsTr("上升")
                    description: qsTr("组件覆盖和视觉核验持续完善。")
                    tone: Theme.info
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("待复核")
                    valueText: "4"
                    description: qsTr("剩余人工截图和边界情况复查。")
                    tone: Theme.warning
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("窗口策略")
                    valueText: qsTr("DTK Header")
                    description: qsTr("没有使用系统标题栏或自绘窗控。")
                    tone: Theme.accentBackground
                }
            }

            GridLayout {
                Layout.fillWidth: true
                columns: width > 920 ? 2 : 1
                columnSpacing: 16
                rowSpacing: 16

                SectionCard {
                    Layout.fillWidth: true
                    title: qsTr("趋势图")
                    subtitle: qsTr("真实的数据内容区可以同时承载趋势图和状态标签。")

                    TrendChart {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 280
                        points: [42, 48, 54, 67, 73, 86, 92]
                        xLabels: [qsTr("Mon"), qsTr("Tue"), qsTr("Wed"), qsTr("Thu"), qsTr("Fri"), qsTr("Sat"), qsTr("Sun")]
                        yLabels: ["100", "75", "50", "25", "0"]
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        StatusBadge { text: qsTr("主结构"); tone: "positive" }
                        StatusBadge { text: qsTr("组件"); tone: "info" }
                        StatusBadge { text: qsTr("人工复核"); tone: "warning" }
                    }
                }

                SectionCard {
                    Layout.fillWidth: true
                    title: qsTr("右栏摘要")
                    subtitle: qsTr("数据页通常需要在图表旁边保留摘要和操作带。")

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: 94
                        radius: Theme.radiusMd
                        color: Theme.withAlpha(Theme.info, Theme.dark ? 0.18 : 0.10)
                        border.width: 1
                        border.color: Theme.withAlpha(Theme.info, 0.24)

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 6

                            QQC2.Label {
                                text: root.currentDataRow.name
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontTitle
                                font.weight: Theme.fontWeightSemiBold
                                elide: Text.ElideRight
                            }

                            QQC2.Label {
                                text: qsTr("来源：%1").arg(root.currentDataRow.source)
                                color: Theme.textSecondary
                            }
                        }
                    }

                    D.ProgressBar {
                        Layout.fillWidth: true
                        from: 0
                        to: 100
                        value: root.currentDataRow.progress
                        Layout.preferredHeight: 12
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12

                        D.Button {
                            text: qsTr("应用内通知")
                            onClicked: root.showToast(qsTr("数据内容窗口中的反馈已触发。"))
                        }

                        D.Button {
                            text: qsTr("系统通知")
                            onClicked: root.sendSystemNotification()
                        }
                    }
                }
            }

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("表格区域")
                subtitle: qsTr("表格、状态列和进度列需要共同落在一个明确的列计划里。")

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: tableColumn.implicitHeight + 2
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        id: tableColumn
                        anchors.fill: parent
                        anchors.margins: 1
                        spacing: 0

                        Rectangle {
                            Layout.fillWidth: true
                            implicitHeight: 44
                            color: Theme.surfaceElevated
                            radius: Theme.radiusMd

                            RowLayout {
                                anchors.fill: parent
                                anchors.leftMargin: 12
                                anchors.rightMargin: 12
                                spacing: 12

                                QQC2.Label {
                                    Layout.preferredWidth: root.sharedColumnPlan.name
                                    text: qsTr("任务")
                                    color: Theme.textStrong
                                    font.weight: Theme.fontWeightMedium
                                }

                                QQC2.Label {
                                    Layout.preferredWidth: root.sharedColumnPlan.source
                                    text: qsTr("来源")
                                    color: Theme.textStrong
                                    font.weight: Theme.fontWeightMedium
                                }

                                QQC2.Label {
                                    Layout.preferredWidth: root.sharedColumnPlan.status
                                    text: qsTr("状态")
                                    color: Theme.textStrong
                                    font.weight: Theme.fontWeightMedium
                                }

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    text: qsTr("进度")
                                    color: Theme.textStrong
                                    font.weight: Theme.fontWeightMedium
                                }
                            }
                        }

                        Repeater {
                            model: root.dataRows

                            Rectangle {
                                required property int index
                                required property var modelData
                                Layout.fillWidth: true
                                implicitHeight: sceneState.compactRows ? 56 : 64
                                color: sceneState.dataIndex === index
                                    ? Theme.withAlpha(Theme.badgeForeground(modelData.tone), Theme.dark ? 0.18 : 0.10)
                                    : dataRowArea.containsMouse
                                        ? Theme.surfaceHover
                                        : (index % 2 === 0 ? "transparent" : Theme.surfaceSubtle)

                                MouseArea {
                                    id: dataRowArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: sceneState.dataIndex = index
                                }

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 12
                                    anchors.rightMargin: 12
                                    spacing: 12

                                    QQC2.Label {
                                        Layout.preferredWidth: root.sharedColumnPlan.name
                                        text: modelData.name
                                        color: Theme.textPrimary
                                        elide: Text.ElideRight
                                    }

                                    QQC2.Label {
                                        Layout.preferredWidth: root.sharedColumnPlan.source
                                        text: modelData.source
                                        color: Theme.textSecondary
                                        elide: Text.ElideRight
                                    }

                                    StatusBadge {
                                        Layout.preferredWidth: root.sharedColumnPlan.status
                                        text: modelData.status
                                        tone: modelData.tone
                                    }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        spacing: 10

                                        D.ProgressBar {
                                            Layout.fillWidth: true
                                            from: 0
                                            to: 100
                                            value: modelData.progress
                                            Layout.preferredHeight: 10
                                        }

                                        QQC2.Label {
                                            text: "%1%".arg(modelData.progress)
                                            color: Theme.textSecondary
                                            font.pixelSize: Theme.fontCaption
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: controlsLabContent

        ColumnLayout {
            spacing: Theme.sectionGap

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                D.ButtonBox {
                    Layout.fillWidth: true

                    D.ToolButton {
                        text: qsTr("表单")
                        hoverEnabled: true
                        checkable: true
                        checked: sceneState.tabIndex === 0
                        onClicked: sceneState.tabIndex = 0
                    }

                    D.ToolButton {
                        text: qsTr("菜单")
                        hoverEnabled: true
                        checkable: true
                        checked: sceneState.tabIndex === 1
                        onClicked: sceneState.tabIndex = 1
                    }

                    D.ToolButton {
                        text: qsTr("反馈")
                        hoverEnabled: true
                        checkable: true
                        checked: sceneState.tabIndex === 2
                        onClicked: sceneState.tabIndex = 2
                    }
                }

                D.RecommandButton {
                    text: qsTr("应用内通知")
                    onClicked: root.notifyInApp(qsTr("控件实验窗已触发应用内通知。"))
                }
            }

            GridLayout {
                Layout.fillWidth: true
                columns: width > 920 ? 2 : 1
                columnSpacing: 16
                rowSpacing: 16

                SectionCard {
                    Layout.fillWidth: true
                    title: qsTr("输入、选择与范围")
                    subtitle: qsTr("把文本、检索、下拉、单选、步进、开关和滑条放在同一个真实工作窗中。")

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
                                text: sceneState.workspaceName
                                placeholderText: qsTr("请输入工作区名")
                                onTextChanged: sceneState.workspaceName = text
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
                                text: sceneState.endpoint
                                placeholderText: qsTr("https://")
                                onTextChanged: sceneState.endpoint = text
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
                                text: sceneState.password
                                placeholderText: qsTr("请输入密码")
                                onTextChanged: sceneState.password = text
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 6

                            QQC2.Label {
                                text: qsTr("检索")
                                color: Theme.textPrimary
                            }

                            D.SearchEdit {
                                Layout.fillWidth: true
                                text: sceneState.sidebarSearchText
                                placeholderText: activeFocus ? qsTr("搜索控件或状态") : ""
                                onTextChanged: sceneState.sidebarSearchText = text
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 6

                            QQC2.Label {
                                text: qsTr("目标环境")
                                color: Theme.textPrimary
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 16

                                Repeater {
                                    model: [
                                        qsTr("开发"),
                                        qsTr("预发布"),
                                        qsTr("生产")
                                    ]

                                    D.RadioButton {
                                        required property int index
                                        required property var modelData
                                        text: modelData
                                        checked: sceneState.environmentIndex === index
                                        onClicked: sceneState.environmentIndex = index
                                    }
                                }
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 6

                            QQC2.Label {
                                text: qsTr("通知通道")
                                color: Theme.textPrimary
                            }

                            D.ComboBox {
                                Layout.fillWidth: true
                                model: [
                                    { label: qsTr("系统通知") },
                                    { label: qsTr("企业 IM") },
                                    { label: qsTr("邮件摘要") }
                                ]
                                textRole: "label"
                                currentIndex: sceneState.channelIndex
                                onActivated: sceneState.channelIndex = index
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12

                        StatusBadge {
                            text: root.currentEnvironmentText
                            tone: "info"
                        }

                        StatusBadge {
                            text: root.currentChannelText
                            tone: "positive"
                        }

                        StatusBadge {
                            text: sceneState.autoSync ? qsTr("自动同步") : qsTr("手动同步")
                            tone: sceneState.autoSync ? "positive" : "warning"
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: width > 460 ? 2 : 1
                        columnSpacing: 14
                        rowSpacing: 14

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
                                    text: "%1%".arg(sceneState.validationScore)
                                    color: Theme.textSecondary
                                    elide: Text.ElideRight
                                }
                            }

                            D.Slider {
                                Layout.fillWidth: true
                                from: 40
                                to: 100
                                value: sceneState.validationScore
                                onValueChanged: sceneState.validationScore = Math.round(value)
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            QQC2.Label {
                                text: qsTr("刷新频率")
                                color: Theme.textPrimary
                            }

                            D.SpinBox {
                                width: Theme.controlColumnNarrow
                                from: 5
                                to: 60
                                value: sceneState.refreshMinutes
                                onValueChanged: sceneState.refreshMinutes = value
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 16

                        D.Switch {
                            checked: sceneState.autoSync
                            onClicked: sceneState.autoSync = checked
                        }

                        QQC2.Label {
                            text: qsTr("自动同步")
                            color: Theme.textPrimary
                        }

                        D.CheckBox {
                            checked: sceneState.compactRows
                            onClicked: sceneState.compactRows = checked
                        }

                        QQC2.Label {
                            text: qsTr("紧凑列表")
                            color: Theme.textPrimary
                        }

                        D.CheckBox {
                            checked: sceneState.crashCollection
                            onClicked: sceneState.crashCollection = checked
                        }

                        QQC2.Label {
                            text: qsTr("崩溃收集")
                            color: Theme.textPrimary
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
                                id: sceneNotesEdit
                                anchors.fill: parent
                                anchors.margins: 12
                                text: sceneState.notes
                                wrapMode: TextEdit.Wrap
                                color: Theme.textPrimary
                                font.pixelSize: Theme.fontBody
                                selectByMouse: true
                                onTextChanged: sceneState.notes = text
                            }

                            QQC2.Label {
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.margins: 12
                                visible: sceneNotesEdit.length === 0
                                text: qsTr("输入批注、日志或更长的说明")
                                color: Theme.textMuted
                                wrapMode: Text.WordWrap
                            }
                        }
                    }
                }

                SectionCard {
                    Layout.fillWidth: true
                    title: qsTr("菜单、通知与动作")
                    subtitle: qsTr("在同一窗口里测试 DTK 菜单、右键菜单、应用内通知、系统通知和按钮形态。")

                    MenuButtonFlow {

                        D.Button {
                            id: controlsMenuButton
                            text: qsTr("纯文本菜单")
                            onClicked: controlsActionMenu.popup(controlsMenuButton, Qt.point(0, controlsMenuButton.height))
                        }

                        D.Button {
                            id: controlsStatusButton
                            text: qsTr("状态菜单")
                            onClicked: controlsStatusMenu.popup(controlsStatusButton, Qt.point(0, controlsStatusButton.height))
                        }

                        D.Button {
                            id: controlsIconButton
                            text: qsTr("图标菜单")
                            onClicked: controlsIconMenu.popup(controlsIconButton, Qt.point(0, controlsIconButton.height))
                        }

                        D.Button {
                            id: controlsCompleteButton
                            text: qsTr("完整菜单")
                            onClicked: controlsCompleteMenu.popup(controlsCompleteButton, Qt.point(0, controlsCompleteButton.height))
                        }

                        D.Button {
                            id: controlsContextButton
                            text: qsTr("右键菜单")
                            onClicked: controlsContextMenu.popup(controlsContextButton, Qt.point(0, controlsContextButton.height))
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: Math.max(116, controlsContextPanel.implicitHeight + 28)
                        radius: Theme.radiusMd
                        color: controlsContextArea.containsMouse ? Theme.surfaceHover : Theme.surface
                        border.width: 1
                        border.color: controlsContextArea.containsMouse ? Theme.borderStrong : Theme.border

                        MouseArea {
                            id: controlsContextArea
                            anchors.fill: parent
                            acceptedButtons: Qt.LeftButton | Qt.RightButton
                            hoverEnabled: true
                            onPressed: mouse => {
                                if (mouse.button === Qt.RightButton)
                                    controlsContextMenu.popup(parent, Qt.point(mouse.x, mouse.y))
                            }
                        }

                        ColumnLayout {
                            id: controlsContextPanel
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 8

                            QQC2.Label {
                                Layout.fillWidth: true
                                Layout.minimumWidth: 0
                                text: qsTr("可以点上面的按钮直接打开右键菜单，也可以在这里真的右键。")
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontBody
                                font.weight: Theme.fontWeightMedium
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                Layout.minimumWidth: 0
                                text: qsTr("右键菜单更适合局部对象操作，而主菜单和状态菜单负责全局动作。")
                                color: Theme.textSecondary
                                wrapMode: Text.WordWrap
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8

                                StatusBadge { text: qsTr("主菜单"); tone: "info" }
                                StatusBadge { text: qsTr("图标菜单"); tone: "positive" }
                                StatusBadge { text: qsTr("完整菜单"); tone: "neutral" }
                                StatusBadge { text: qsTr("状态菜单"); tone: "positive" }
                                StatusBadge { text: qsTr("右键菜单"); tone: "warning" }
                            }
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        columns: Theme.gridColumns(width, 160, 5, 12, 2)
                        columnSpacing: 12
                        rowSpacing: 12

                        D.Button {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 220
                            text: qsTr("普通按钮")
                            onClicked: root.notifyInApp(qsTr("普通按钮已触发。"))
                        }

                        D.RoundButton {
                            Layout.fillWidth: true
                            text: qsTr("圆形动作")
                            onClicked: root.notifyInApp(qsTr("圆形按钮已触发。"))
                        }

                        D.RecommandButton {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 220
                            text: qsTr("主按钮")
                            onClicked: root.notifyInApp(qsTr("主按钮已触发。"))
                        }

                        D.WarningButton {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 220
                            text: qsTr("警告按钮")
                            onClicked: feedbackDialog.visible = true
                        }

                        D.Button {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 220
                            text: qsTr("系统通知")
                            onClicked: root.notifySystem(qsTr("控件实验窗已触发真实系统通知。"))
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: Math.max(94, controlsLastActionPanel.implicitHeight + 24)
                        radius: Theme.radiusMd
                        color: Theme.codeBg
                        border.width: 1
                        border.color: Theme.border

                        ColumnLayout {
                            id: controlsLastActionPanel
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 6

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("最近菜单动作：%1").arg(sceneState.lastMenuAction)
                                color: Theme.textStrong
                                wrapMode: Text.WordWrap
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("最近通知动作：%1").arg(sceneState.lastNotificationAction)
                                color: Theme.textSecondary
                                wrapMode: Text.WordWrap
                            }
                        }
                    }
                }
            }

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("状态与进度")
                subtitle: qsTr("让开关、密度、命中率和忙碌态在同一块内容里形成闭环。")

                GridLayout {
                    Layout.fillWidth: true
                    columns: 4
                    columnSpacing: 12
                    rowSpacing: 12

                    MetricTile {
                        Layout.fillWidth: true
                        label: qsTr("环境")
                        valueText: root.currentEnvironmentText
                        description: qsTr("当前实验窗针对的环境。")
                        tone: Theme.info
                    }

                    MetricTile {
                        Layout.fillWidth: true
                        label: qsTr("通道")
                        valueText: root.currentChannelText
                        description: qsTr("当前反馈主通道。")
                        tone: Theme.success
                    }

                    MetricTile {
                        Layout.fillWidth: true
                        label: qsTr("刷新")
                        valueText: qsTr("%1 分钟").arg(sceneState.refreshMinutes)
                        description: qsTr("步进控件已实时映射。")
                        tone: Theme.warning
                    }

                    MetricTile {
                        Layout.fillWidth: true
                        label: qsTr("命中")
                        valueText: qsTr("%1%").arg(sceneState.validationScore)
                        description: qsTr("结构和控件质量实时反馈。")
                        tone: Theme.accentBackground
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    QQC2.BusyIndicator {
                        running: true
                        Layout.alignment: Qt.AlignVCenter
                    }

                    D.ProgressBar {
                        Layout.fillWidth: true
                        from: 0
                        to: 100
                        value: Math.min(100, sceneState.validationScore - (sceneState.compactRows ? 0 : 8) + (sceneState.autoSync ? 6 : -4))
                        Layout.preferredHeight: 12
                    }

                    QQC2.Label {
                        text: qsTr("%1%").arg(Math.min(100, sceneState.validationScore - (sceneState.compactRows ? 0 : 8) + (sceneState.autoSync ? 6 : -4)))
                        color: Theme.textSecondary
                    }
                }
            }
        }
    }

    Component {
        id: dialogLabContent

        GridLayout {
            columns: width > 920 ? 2 : 1
            columnSpacing: 16
            rowSpacing: 16

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("桌面对话框")
                subtitle: qsTr("所有弹出层都保留为真实可操作的 DTK 桌面对话框，而不是正文里的假层。")

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: Math.max(88, dialogHeaderPanel.implicitHeight + 28)
                        radius: Theme.radiusMd
                        color: Theme.withAlpha(Theme.info, Theme.dark ? 0.18 : 0.10)
                        border.width: 1
                        border.color: Theme.withAlpha(Theme.info, 0.24)

                        ColumnLayout {
                            id: dialogHeaderPanel
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 6

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("当前窗口仍然使用标准 unified header。")
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontTitle
                            font.weight: Theme.fontWeightSemiBold
                        }

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("你可以直接打开关于对话框和反馈对话框，检查窗口级弹出层行为。")
                                color: Theme.textSecondary
                                wrapMode: Text.WordWrap
                        }
                    }
                }

                MenuButtonFlow {

                    D.Button {
                        text: qsTr("打开关于")
                        onClicked: aboutDialog.visible = true
                    }

                    D.Button {
                        text: qsTr("打开反馈对话框")
                        onClicked: feedbackDialog.visible = true
                    }

                    D.RecommandButton {
                        text: qsTr("应用内通知")
                        onClicked: root.notifyInApp(qsTr("菜单与对话框实验窗已触发应用内通知。"))
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    StatusBadge {
                        text: sceneState.desktopNotify ? qsTr("系统通知开启") : qsTr("系统通知关闭")
                        tone: sceneState.desktopNotify ? "info" : "warning"
                    }

                    StatusBadge {
                        text: sceneState.inAppNotify ? qsTr("应用内通知开启") : qsTr("应用内通知关闭")
                        tone: sceneState.inAppNotify ? "positive" : "warning"
                    }
                }
            }

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("DTK 菜单")
                subtitle: qsTr("主菜单、状态菜单和右键菜单需要职责清晰，并保持真实桌面交互。")

                MenuButtonFlow {

                    D.Button {
                        id: dialogActionButton
                        text: qsTr("纯文本菜单")
                        onClicked: controlsActionMenu.popup(dialogActionButton, Qt.point(0, dialogActionButton.height))
                    }

                    D.Button {
                        id: dialogStatusButton
                        text: qsTr("状态菜单")
                        onClicked: controlsStatusMenu.popup(dialogStatusButton, Qt.point(0, dialogStatusButton.height))
                    }

                    D.Button {
                        id: dialogIconButton
                        text: qsTr("图标菜单")
                        onClicked: controlsIconMenu.popup(dialogIconButton, Qt.point(0, dialogIconButton.height))
                    }

                    D.Button {
                        id: dialogCompleteButton
                        text: qsTr("完整菜单")
                        onClicked: controlsCompleteMenu.popup(dialogCompleteButton, Qt.point(0, dialogCompleteButton.height))
                    }

                    D.Button {
                        id: dialogContextButton
                        text: qsTr("右键菜单")
                        onClicked: controlsContextMenu.popup(dialogContextButton, Qt.point(0, dialogContextButton.height))
                    }

                    D.Button {
                        text: qsTr("系统通知")
                        onClicked: root.notifySystem(qsTr("菜单与对话框实验窗已触发真实系统通知。"))
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: Math.max(112, dialogContextPanel.implicitHeight + 28)
                    radius: Theme.radiusMd
                    color: dialogContextArea.containsMouse ? Theme.surfaceHover : Theme.surface
                    border.width: 1
                    border.color: dialogContextArea.containsMouse ? Theme.borderStrong : Theme.border

                    MouseArea {
                        id: dialogContextArea
                        anchors.fill: parent
                        acceptedButtons: Qt.LeftButton | Qt.RightButton
                        hoverEnabled: true
                        onPressed: mouse => {
                            if (mouse.button === Qt.RightButton)
                                controlsContextMenu.popup(parent, Qt.point(mouse.x, mouse.y))
                        }
                    }

                    ColumnLayout {
                        id: dialogContextPanel
                        anchors.fill: parent
                        anchors.margins: 14
                        spacing: 8

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("右键查看上下文菜单，或点击上面的按钮查看纯文本、图标和完整菜单。")
                            color: Theme.textStrong
                            wrapMode: Text.WordWrap
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            text: qsTr("最近菜单动作会实时回写到下方记录区。")
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: Math.max(94, dialogLastActionPanel.implicitHeight + 24)
                    radius: Theme.radiusMd
                    color: Theme.codeBg
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        id: dialogLastActionPanel
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 6

                        QQC2.Label {
                            Layout.fillWidth: true
                            text: qsTr("最近菜单动作：%1").arg(sceneState.lastMenuAction)
                            color: Theme.textStrong
                            wrapMode: Text.WordWrap
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            text: qsTr("最近通知动作：%1").arg(sceneState.lastNotificationAction)
                            color: Theme.textSecondary
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("反馈链路")
                subtitle: qsTr("按钮、通知、状态徽章和说明块集中展示，方便做肉眼核验。")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    D.Switch {
                        checked: sceneState.desktopNotify
                        onClicked: sceneState.desktopNotify = checked
                    }

                    QQC2.Label {
                        text: qsTr("系统通知")
                        color: Theme.textPrimary
                    }

                    D.Switch {
                        checked: sceneState.inAppNotify
                        onClicked: sceneState.inAppNotify = checked
                    }

                    QQC2.Label {
                        text: qsTr("应用内通知")
                        color: Theme.textPrimary
                    }
                }

                D.ProgressBar {
                    Layout.fillWidth: true
                    from: 0
                    to: 100
                    value: sceneState.desktopNotify && sceneState.inAppNotify ? 92 : sceneState.desktopNotify || sceneState.inAppNotify ? 74 : 48
                    Layout.preferredHeight: 12
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    D.Button {
                        text: qsTr("应用内通知")
                        onClicked: root.notifyInApp(qsTr("反馈链路中的应用内通知已触发。"))
                    }

                    D.Button {
                        text: qsTr("系统通知")
                        onClicked: root.notifySystem(qsTr("反馈链路中的系统通知已触发。"))
                    }
                }
            }

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("复核步骤")
                subtitle: qsTr("从菜单到对话框，再到通知和右键菜单，按顺序检查。")

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 0

                    Repeater {
                        model: [
                            {
                                iconSource: Qt.resolvedUrl("../assets/window.svg"),
                                title: qsTr("打开 About 和反馈对话框"),
                                description: qsTr("确认桌面对话框仍然作为真正的窗口弹出。"),
                                statusText: qsTr("必做"),
                                statusColor: Theme.warning
                            },
                            {
                                iconSource: Qt.resolvedUrl("../assets/task.svg"),
                                title: qsTr("打开动作菜单和状态菜单"),
                                description: qsTr("确认主菜单和状态菜单职责清晰，没有混到正文里。"),
                                statusText: qsTr("进行中"),
                                statusColor: Theme.info
                            },
                            {
                                iconSource: Qt.resolvedUrl("../assets/devices.svg"),
                                title: qsTr("右键区域查看上下文菜单"),
                                description: qsTr("确认局部操作通过上下文菜单触发。"),
                                statusText: qsTr("通过"),
                                statusColor: Theme.success
                            }
                        ]

                        TaskRow {
                            required property var modelData
                            Layout.fillWidth: true
                            iconSource: modelData.iconSource
                            title: modelData.title
                            description: modelData.description
                            statusText: modelData.statusText
                            statusColor: modelData.statusColor
                            actionText: qsTr("执行")
                            onActionTriggered: root.showToast(qsTr("已执行：%1").arg(modelData.title))
                        }
                    }
                }
            }
        }
    }

    Component {
        id: typographyContent

        ColumnLayout {
            spacing: Theme.sectionGap

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                StatusBadge {
                    text: qsTr("统一顶栏")
                    tone: "positive"
                }

                StatusBadge {
                    text: root.currentDensityText
                    tone: "warning"
                }

                StatusBadge {
                    text: root.currentThemeText
                    tone: "info"
                }
            }

            SectionCard {
                Layout.fillWidth: true
                title: qsTr("排版层级")
                subtitle: qsTr("标题、正文、说明和代码块要在真实内容区里拉开等级，而不是全部做成同一层。")

                TypeScaleRow {
                    Layout.fillWidth: true
                    tokenName: qsTr("Heading")
                    usage: qsTr("用于页面主标题和最重要的分组标题。")
                    sampleText: qsTr("真实桌面内容需要明确的主层级。")
                    metaText: qsTr("建议用于大区块开头和关键状态总结。")
                    sampleSize: Theme.fontHeading
                    sampleWeight: Theme.fontWeightSemiBold
                }

                TypeScaleRow {
                    Layout.fillWidth: true
                    tokenName: qsTr("Title")
                    usage: qsTr("用于模块卡片标题和重点说明。")
                    sampleText: qsTr("标题层不应该和正文混在一起。")
                    metaText: qsTr("保持比正文更强，但不要和主标题抢层级。")
                    sampleSize: Theme.fontTitle
                    sampleWeight: Theme.fontWeightSemiBold
                }

                TypeScaleRow {
                    Layout.fillWidth: true
                    tokenName: qsTr("Body")
                    usage: qsTr("承载主要阅读内容和解释性文案。")
                    sampleText: qsTr("正文需要稳定的行宽、留白和对比度，保证桌面阅读节奏。")
                    metaText: qsTr("不要把正文写成说明灰字，也不要一味追求超大字号。")
                    sampleSize: Theme.fontBody
                    sampleWeight: Theme.fontWeightNormal
                }

                TypeScaleRow {
                    Layout.fillWidth: true
                    tokenName: qsTr("Mono")
                    usage: qsTr("用于命令、路径和等宽片段。")
                    sampleText: "$ ~/.codex/skills/uos-design/scripts/audit_uos_qml.sh ."
                    metaText: qsTr("等宽内容应与正文区分开，并放进更克制的表面。")
                    sampleSize: Theme.fontCaption
                    sampleWeight: Theme.fontWeightMedium
                    monospace: true
                }
            }

            GridLayout {
                Layout.fillWidth: true
                columns: width > 920 ? 2 : 1
                columnSpacing: 16
                rowSpacing: 16

                SectionCard {
                    Layout.fillWidth: true
                    title: qsTr("长文说明")
                    subtitle: qsTr("用于验证正文阅读区、辅助说明和次级状态文案。")

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("真实桌面界面里的排版不是把字号 token 摆成样品墙，而是要把信息层级、段落节奏、说明文本和操作反馈放到同一阅读流里验证。这个实验窗会把标题、正文、辅助说明、代码片段和状态徽章放在一起，让你直接看出哪一层抢戏、哪一层不够清楚。")
                        color: Theme.textPrimary
                        wrapMode: Text.WordWrap
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: Math.max(76, typographyGuidanceLabel.implicitHeight + 24)
                        radius: Theme.radiusMd
                        color: Theme.codeBg
                        border.width: 1
                        border.color: Theme.border

                        QQC2.Label {
                            id: typographyGuidanceLabel
                            anchors.fill: parent
                            anchors.margins: 12
                            text: qsTr("建议：主标题只服务于大区块，局部卡片用 Title，正文与说明通过颜色和字号拉开。")
                            color: Theme.textStrong
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                SectionCard {
                    Layout.fillWidth: true
                    title: qsTr("信息块节奏")
                    subtitle: qsTr("排版要和状态、度量和动作共同工作，而不是孤立存在。")

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 2
                        columnSpacing: 12
                        rowSpacing: 12

                        MetricTile {
                            Layout.fillWidth: true
                            label: qsTr("主层级")
                            valueText: qsTr("清晰")
                            description: qsTr("标题、正文和说明层次明确。")
                            tone: Theme.success
                        }

                        MetricTile {
                            Layout.fillWidth: true
                            label: qsTr("留白")
                            valueText: qsTr("均衡")
                            description: qsTr("没有挤成一团，也没有空得发散。")
                            tone: Theme.info
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12

                        D.Button {
                            text: qsTr("触发提示")
                            onClicked: root.showToast(qsTr("排版实验窗中的反馈已触发。"))
                        }

                        D.Button {
                            text: qsTr("系统通知")
                            onClicked: root.notifySystem(qsTr("排版实验窗已触发真实系统通知。"))
                        }
                    }
                }
            }
        }
    }

    Component {
        id: emptyStateContent

        ColumnLayout {
            spacing: Theme.sectionGap

            Loader {
                Layout.fillWidth: true
                sourceComponent: sceneState.emptyRecovered ? recoveredStateCard : emptyStateCard
            }

            GridLayout {
                id: emptyStateFollowupBand
                Layout.fillWidth: true
                columns: width > 920 ? 2 : 1
                columnSpacing: 16
                rowSpacing: 16
                readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, recoveryActionCard.implicitHeight, followupPathCard.implicitHeight)
                readonly property bool equalizeCardHeights: matchedCardHeight > 0

                SectionCard {
                    id: recoveryActionCard
                    Layout.fillWidth: true
                    Layout.preferredHeight: emptyStateFollowupBand.equalizeCardHeights ? emptyStateFollowupBand.matchedCardHeight : implicitHeight
                    title: qsTr("恢复动作")
                    subtitle: qsTr("空态必须给出明确下一步，而不是只有一段解释文案。")

                    GridLayout {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        columns: Theme.gridColumns(width, 140, 3, 12, 1)
                        columnSpacing: 12
                        rowSpacing: 12

                        D.RecommandButton {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 180
                            text: sceneState.emptyRecovered ? qsTr("重新回到空态") : qsTr("创建示例数据")
                            onClicked: {
                                sceneState.emptyRecovered = !sceneState.emptyRecovered
                                if (sceneState.emptyRecovered)
                                    root.showToast(qsTr("空态已恢复为有内容状态。"))
                                else
                                    root.showToast(qsTr("已切回空态继续核验。"))
                            }
                        }

                        D.Button {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 180
                            text: qsTr("应用内通知")
                            onClicked: root.notifyInApp(qsTr("空态恢复窗已触发应用内通知。"))
                        }

                        D.Button {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 180
                            text: qsTr("系统通知")
                            onClicked: root.notifySystem(qsTr("空态恢复窗已触发真实系统通知。"))
                        }
                    }
                }

                SectionCard {
                    id: followupPathCard
                    Layout.fillWidth: true
                    Layout.preferredHeight: emptyStateFollowupBand.equalizeCardHeights ? emptyStateFollowupBand.matchedCardHeight : implicitHeight
                    title: qsTr("后续路径")
                    subtitle: qsTr("恢复后要给出下一步动作，而不是让用户回到盲区。")

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 0

                        Repeater {
                            model: [
                                {
                                    iconSource: Qt.resolvedUrl("../assets/task.svg"),
                                    title: qsTr("继续补录示例数据"),
                                    description: qsTr("用恢复后的数据继续检查内容区密度和状态节奏。"),
                                    statusText: qsTr("推荐"),
                                    statusColor: Theme.success
                                },
                                {
                                    iconSource: Qt.resolvedUrl("../assets/window.svg"),
                                    title: qsTr("再次检查统一顶栏"),
                                    description: qsTr("确认空态与恢复态都没有破坏标题栏和分栏表面。"),
                                    statusText: qsTr("必看"),
                                    statusColor: Theme.warning
                                }
                            ]

                            TaskRow {
                                required property var modelData
                                Layout.fillWidth: true
                                iconSource: modelData.iconSource
                                title: modelData.title
                                description: modelData.description
                                statusText: modelData.statusText
                                statusColor: modelData.statusColor
                                actionText: qsTr("执行")
                                onActionTriggered: root.showToast(qsTr("已执行：%1").arg(modelData.title))
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: emptyStateCard

        SectionCard {
            title: qsTr("空状态")
            subtitle: qsTr("空态仍然保留完整结构、明确说明和恢复入口。")

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 280
                radius: Theme.radiusLg
                color: Theme.surface
                border.width: 1
                border.color: Theme.border

                ColumnLayout {
                    anchors.centerIn: parent
                    width: Math.min(parent.width - 48, 420)
                    spacing: 12

                    Rectangle {
                        Layout.alignment: Qt.AlignHCenter
                        width: 56
                        height: 56
                        radius: 28
                        color: Theme.withAlpha(Theme.success, Theme.dark ? 0.22 : 0.12)

                        ThemedIcon {
                            anchors.centerIn: parent
                            source: Qt.resolvedUrl("../assets/task.svg")
                            color: Theme.success
                            implicitWidth: 28
                            implicitHeight: 28
                        }
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("当前还没有任何示例内容")
                        color: Theme.textStrong
                        horizontalAlignment: Text.AlignHCenter
                        font.pixelSize: Theme.fontTitle
                        font.weight: Theme.fontWeightSemiBold
                        wrapMode: Text.WordWrap
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("这个空态用来验证：即使没有数据，窗口结构、统一顶栏、恢复动作和通知入口仍然保持完整。")
                        color: Theme.textSecondary
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.WordWrap
                    }
                }
            }
        }
    }

    Component {
        id: recoveredStateCard

        SectionCard {
            title: qsTr("恢复结果")
            subtitle: qsTr("恢复后立即给出真实摘要、状态和下一步操作。")

            GridLayout {
                Layout.fillWidth: true
                columns: 3
                columnSpacing: 12
                rowSpacing: 12

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("恢复状态")
                    valueText: qsTr("已完成")
                    description: qsTr("空态已经切换为有内容状态。")
                    tone: Theme.success
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("通知")
                    valueText: qsTr("可用")
                    description: qsTr("系统通知和应用内通知入口都还在。")
                    tone: Theme.info
                }

                MetricTile {
                    Layout.fillWidth: true
                    label: qsTr("下一步")
                    valueText: qsTr("继续复核")
                    description: qsTr("可以继续回放更多真实窗口场景。")
                    tone: Theme.warning
                }
            }
        }
    }
}
