pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import QtQuick.Effects
import org.deepin.dtk 1.0 as D
import org.deepin.dtk.settings 1.0 as Settings
import SkillDemo 1.0

D.ApplicationWindow {
    id: window

    visible: true
    width: 1280
    height: 840
    minimumWidth: 1040
    minimumHeight: 720
    title: qsTr("UOS Design Skill Demo")
    color: "transparent"
    flags: Qt.Window | Qt.WindowTitleHint | Qt.WindowMinimizeButtonHint | Qt.WindowMaximizeButtonHint | Qt.WindowCloseButtonHint

    D.DWindow.enabled: true
    D.DWindow.themeType: Theme.dark ? D.ApplicationHelper.DarkType : D.ApplicationHelper.LightType

    readonly property int sidebarWidth: 248
    property int currentNavIndex: 0
    property var titleBarPreviewWindow: null
    property var sceneWindows: ({})
    property int toastSerial: 0
    property bool startupShowcaseNoticePending: true
    readonly property real headerToolbarOverlayOpacity:
        Theme.dark ? Theme.headerToolbarOverlayDarkCardOpacity : Theme.headerToolbarOverlayLightOpacity

    readonly property var navigationItems: [
        {
            key: "overview",
            title: qsTr("总览"),
            subtitle: qsTr("结构与入口"),
            iconSource: Qt.resolvedUrl("assets/overview.svg")
        },
        {
            key: "controls",
            title: qsTr("控件"),
            subtitle: qsTr("输入与操作"),
            iconSource: Qt.resolvedUrl("assets/devices.svg")
        },
        {
            key: "typography",
            title: qsTr("排版"),
            subtitle: qsTr("层级与留白"),
            iconSource: Qt.resolvedUrl("assets/appearance.svg")
        },
        {
            key: "components",
            title: qsTr("组件"),
            subtitle: qsTr("设置与反馈"),
            iconSource: Qt.resolvedUrl("assets/task.svg")
        },
        {
            key: "data",
            title: qsTr("数据"),
            subtitle: qsTr("图表与表格"),
            iconSource: Qt.resolvedUrl("assets/chart.svg")
        },
        {
            key: "audit",
            title: qsTr("审计"),
            subtitle: qsTr("规则与核验"),
            iconSource: Qt.resolvedUrl("assets/audit.svg")
        }
    ]

    readonly property var themeModeOptions: [
        { label: qsTr("跟随系统"), value: "system" },
        { label: qsTr("浅色"), value: "light" },
        { label: qsTr("深色"), value: "dark" }
    ]

    readonly property var chartRangeOptions: [
        { label: qsTr("7 天"), value: "7d" },
        { label: qsTr("14 天"), value: "14d" },
        { label: qsTr("30 天"), value: "30d" }
    ]

    function openTitleBarPreview() {
        if (!titleBarPreviewWindow)
            titleBarPreviewWindow = titleBarPreviewComponent.createObject(window)
        if (titleBarPreviewWindow)
            titleBarPreviewWindow.openWindow()
    }

    function openSceneWindow(sceneKey) {
        let instance = sceneWindows[sceneKey]
        if (!instance) {
            instance = desktopSceneWindowComponent.createObject(window, {
                sceneKey: sceneKey
            })
            if (!instance)
                return
            sceneWindows[sceneKey] = instance
        }

        instance.sceneKey = sceneKey
        instance.openWindow()
    }

    function sceneWindowObject(sceneKey) {
        return sceneWindows[sceneKey] || null
    }

    function navigateFromQuery(query) {
        const needle = String(query).trim().toLowerCase()
        if (!needle)
            return

        for (let i = 0; i < navigationItems.length; ++i) {
            const item = navigationItems[i]
            const title = String(item.title).toLowerCase()
            const subtitle = String(item.subtitle).toLowerCase()
            if (title.indexOf(needle) !== -1 || subtitle.indexOf(needle) !== -1) {
                currentNavIndex = i
                return
            }
        }
    }

    function showToast(message, tone) {
        const currentTone = tone === undefined ? "info" : tone
        const duration = currentTone === "danger" ? 5000 : 3000

        D.DTK.sendMessage(window,
                          String(message),
                          "",
                          duration,
                          "main-toast-" + (++window.toastSerial))
    }

    function showSystemNotification(title, body) {
        if (!DesktopDemoBridge.showSystemNotification(title, body, "preferences-desktop-notification"))
            showToast(qsTr("系统通知发送失败，请检查 notify-send 是否可用。"))
    }

    header: D.TitleBar {
        id: mainHeader

        Item {
            anchors.fill: parent
            z: -1

            Item {
                id: headerSidebarSurface
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: window.sidebarWidth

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
                                      window.headerToolbarOverlayOpacity)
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
            source: Qt.resolvedUrl("assets/logo-mark.svg")
            implicitWidth: 32
            implicitHeight: 32
        }

        menu: D.Menu {
            D.MenuItem {
                text: qsTr("标准设置")
                onTriggered: settingsDialog.visible = true
            }

            D.MenuItem {
                text: qsTr("关于")
                onTriggered: aboutDialog.visible = true
            }

            D.MenuItem {
                text: qsTr("TitleBar 预览")
                onTriggered: window.openTitleBarPreview()
            }

            D.MenuSeparator {}

            D.MenuItem {
                text: qsTr("跟随系统主题")
                onTriggered: {
                    Theme.mode = "system"
                    settingsConfig.themeMode = "system"
                }
            }

            D.MenuItem {
                text: qsTr("浅色主题")
                onTriggered: {
                    Theme.mode = "light"
                    settingsConfig.themeMode = "light"
                }
            }

            D.MenuItem {
                text: qsTr("深色主题")
                onTriggered: {
                    Theme.mode = "dark"
                    settingsConfig.themeMode = "dark"
                }
            }

            D.MenuSeparator {}

            D.MenuItem {
                text: qsTr("重置示例")
                onTriggered: resetDialog.visible = true
            }

            D.MenuSeparator {}

            D.MenuItem {
                text: qsTr("退出")
                onTriggered: Qt.quit()
            }
        }

        D.WindowButtonGroup {
            anchors.top: parent.top
            anchors.right: parent.right
        }
    }

    QtObject {
        id: settingsConfig

        property string themeMode: Theme.mode
        property bool autoSync: true
        property bool compactLists: true
        property string chartWindow: "7d"
        property string workspaceName: "Skill Demo Workspace"

        onThemeModeChanged: Theme.mode = themeMode
    }

    Timer {
        id: startupShowcaseTimer
        interval: 700
        repeat: false
        onTriggered: {
            if (!window.startupShowcaseNoticePending)
                return
            window.startupShowcaseNoticePending = false
            window.showToast(qsTr("应用内通知和菜单实验已移到总览首屏，可直接点击验证。"))
        }
    }

    D.AboutDialog {
        id: aboutDialog

        visible: false
        transientParent: window
        modality: Qt.WindowModal
        windowTitle: qsTr("About UOS Design Skill Demo")
        productName: qsTr("UOS Design Skill Demo")
        productIcon: Qt.resolvedUrl("assets/logo-mark.png")
        version: Qt.application.version
        description: qsTr("A richer Qt6 and DTK desktop demo used to validate the uos-design skill across window structure, controls, typography, components, data display, and audit workflows.")
    }

    Settings.SettingsDialog {
        id: settingsDialog

        visible: false
        transientParent: window
        modality: Qt.WindowModal
        title: qsTr("技能偏好")
        icon: Qt.resolvedUrl("assets/logo-mark.png")
        width: 1040
        height: 720
        config: settingsConfig
        groups: [
            Settings.SettingsGroup {
                key: "appearance"
                name: qsTr("外观")

                Settings.SettingsOption {
                    key: "themeMode"
                    name: qsTr("主题模式")
                    delegate: Settings.ComboBox {
                        model: window.themeModeOptions
                        valueRole: "value"
                        impl.textRole: "label"
                    }
                }

                Settings.SettingsOption {
                    key: "workspaceName"
                    name: qsTr("工作区名")
                    delegate: Settings.LineEdit { }
                }
            },
            Settings.SettingsGroup {
                key: "workspace"
                name: qsTr("工作区")

                Settings.SettingsOption {
                    key: "compactLists"
                    name: qsTr("紧凑列表")
                    delegate: Settings.CheckBox { }
                }

                Settings.SettingsOption {
                    key: "autoSync"
                    name: qsTr("自动同步")
                    delegate: Settings.CheckBox { }
                }

                Settings.SettingsOption {
                    key: "chartWindow"
                    name: qsTr("趋势窗口")
                    delegate: Settings.ComboBox {
                        model: window.chartRangeOptions
                        valueRole: "value"
                        impl.textRole: "label"
                    }
                }
            }
        ]
    }

    D.DialogWindow {
        id: resetDialog

        visible: false
        transientParent: window
        modality: Qt.WindowModal
        title: qsTr("重置示例数据")
        icon: Qt.resolvedUrl("assets/logo-mark.png")
        width: 440
        minimumWidth: width
        maximumWidth: width

        ColumnLayout {
            width: parent.width
            spacing: 10

            D.Label {
                Layout.fillWidth: true
                Layout.leftMargin: 40
                Layout.rightMargin: 40
                text: qsTr("这会恢复主题、设置状态和示例表单，同时关闭已打开的预览窗口。")
                wrapMode: Text.WordWrap
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: 12
                Layout.bottomMargin: 12
                spacing: 10

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 160
                    text: qsTr("取消")
                    onClicked: resetDialog.close()
                }

                D.WarningButton {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 160
                    text: qsTr("恢复默认")
                    onClicked: {
                        Theme.mode = "system"
                        settingsConfig.themeMode = "system"
                        settingsConfig.autoSync = true
                        settingsConfig.compactLists = true
                        settingsConfig.chartWindow = "7d"
                        settingsConfig.workspaceName = "Skill Demo Workspace"
                        if (window.titleBarPreviewWindow)
                            window.titleBarPreviewWindow.close()
                        for (const key in window.sceneWindows) {
                            if (window.sceneWindows[key])
                                window.sceneWindows[key].close()
                        }
                        resetDialog.close()
                        window.showToast(qsTr("示例状态已恢复默认。"))
                    }
                }
            }
        }
    }

    Component {
        id: titleBarPreviewComponent

        TitleBarPreviewWindow {}
    }

    Component {
        id: desktopSceneWindowComponent

        DesktopSceneWindow {}
    }

    Connections {
        target: DesktopDemoBridge

        function onSystemNotificationFailed(reason) {
            window.showToast(reason)
        }
    }

    Component.onCompleted: startupShowcaseTimer.start()

        Item {
            anchors.fill: parent
            anchors.topMargin: -mainHeader.height

        Item {
            id: sidebarShell
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: window.sidebarWidth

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
                anchors.topMargin: mainHeader.height + 16
                anchors.bottomMargin: 10
                spacing: 10

                D.SearchEdit {
                    Layout.fillWidth: true
                    placeholderText: activeFocus ? qsTr("搜索页面") : ""
                    onTextChanged: window.navigateFromQuery(text)
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    Repeater {
                        model: window.navigationItems

                        SidebarNavItem {
                            required property int index
                            required property var modelData
                            Layout.fillWidth: true
                            title: modelData.title
                            subtitle: modelData.subtitle
                            iconSource: modelData.iconSource
                            current: index === window.currentNavIndex
                            onClicked: window.currentNavIndex = index
                        }
                    }
                }

                Item {
                    Layout.fillHeight: true
                }

                Rectangle {
                    visible: false
                    Layout.fillWidth: true
                    implicitHeight: visible ? promptColumn.implicitHeight + 20 : 0
                    radius: Theme.radiusLg
                    color: Theme.cardBg
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        id: promptColumn
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        QQC2.Label {
                            Layout.fillWidth: true
                            text: qsTr("当前 demo 已拆成六页结构。优先从总览和审计页进入，再针对具体控件和数据页做桌面态复核。")
                            color: Theme.textPrimary
                            wrapMode: Text.WordWrap
                        }

                        D.Button {
                            text: qsTr("打开 TitleBar 预览")
                            onClicked: window.openTitleBarPreview()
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

            StackLayout {
                anchors.fill: parent
                currentIndex: window.currentNavIndex

                OverviewPage {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    headerOverlap: mainHeader.height
                    onOpenSettings: settingsDialog.visible = true
                    onOpenAbout: aboutDialog.visible = true
                    onOpenReset: resetDialog.visible = true
                    onOpenPreview: window.openTitleBarPreview()
                    onOpenSceneWindow: sceneKey => window.openSceneWindow(sceneKey)
                    onShowSystemNotification: (title, body) => window.showSystemNotification(title, body)
                    onShowToast: message => window.showToast(message)
                }

                ControlsPage {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    headerOverlap: mainHeader.height
                    onOpenSettings: settingsDialog.visible = true
                    onOpenAbout: aboutDialog.visible = true
                    onOpenPreview: window.openTitleBarPreview()
                    onOpenReset: resetDialog.visible = true
                    onOpenSceneWindow: sceneKey => window.openSceneWindow(sceneKey)
                    onShowSystemNotification: (title, body) => window.showSystemNotification(title, body)
                    onShowToast: message => window.showToast(message)
                }

                TypographyPage {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    headerOverlap: mainHeader.height
                    onShowToast: message => window.showToast(message)
                }

                ComponentsPage {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    headerOverlap: mainHeader.height
                    onOpenSettings: settingsDialog.visible = true
                    onOpenAbout: aboutDialog.visible = true
                    onOpenSceneWindow: sceneKey => window.openSceneWindow(sceneKey)
                    onShowSystemNotification: (title, body) => window.showSystemNotification(title, body)
                    onShowToast: message => window.showToast(message)
                }

                DataPage {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    headerOverlap: mainHeader.height
                    onOpenPreview: window.openTitleBarPreview()
                    onOpenSettings: settingsDialog.visible = true
                    onShowToast: message => window.showToast(message)
                }

                AuditPage {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    headerOverlap: mainHeader.height
                    onOpenPreview: window.openTitleBarPreview()
                    onOpenSettings: settingsDialog.visible = true
                    onOpenReset: resetDialog.visible = true
                    onOpenSceneWindow: sceneKey => window.openSceneWindow(sceneKey)
                    onShowToast: message => window.showToast(message)
                }
            }
        }

    }
}
