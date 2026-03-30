import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

ShowcasePage {
    id: root

    signal openSettings()
    signal openAbout()
    signal openSceneWindow(string sceneKey)
    signal showSystemNotification(string title, string body)
    signal showToast(string message)

    title: qsTr("组件")
    subtitle: qsTr("把主从详情、通知栈、状态分支、设置组和任务流拼成更完整的桌面场景。")

    QtObject {
        id: componentState

        property bool autoSave: true
        property bool followTheme: true
        property bool desktopNotify: false
        property int retentionDays: 14
        property int selectedWorkspaceIndex: 1
        property int activeStepIndex: 2
        property int feedbackProgress: 72
    }

    function openWorkspaceWindow() {
        root.openSceneWindow(root.selectedWorkspace.sceneKey)
    }

    readonly property var workspaceRows: [
        {
            iconSource: Qt.resolvedUrl("../assets/window.svg"),
            title: qsTr("主窗口骨架"),
            description: qsTr("统一顶栏、分栏表面和右上角控制组。"),
            scene: "shell",
            sceneKey: "grouped-sidebar",
            badgeText: qsTr("稳定"),
            badgeTone: "positive",
            accentTone: Theme.accentBackground
        },
        {
            iconSource: Qt.resolvedUrl("../assets/appearance.svg"),
            title: qsTr("设置场景"),
            description: qsTr("设置对话框、说明文案和密集控件组。"),
            scene: "settings",
            sceneKey: "controls-lab",
            badgeText: qsTr("联调中"),
            badgeTone: "info",
            accentTone: Theme.info
        },
        {
            iconSource: Qt.resolvedUrl("../assets/chart.svg"),
            title: qsTr("数据工作区"),
            description: qsTr("指标、趋势、表格和右侧明细联动。"),
            scene: "data",
            sceneKey: "data-content",
            badgeText: qsTr("扩展"),
            badgeTone: "warning",
            accentTone: Theme.warning
        },
        {
            iconSource: Qt.resolvedUrl("../assets/shield.svg"),
            title: qsTr("空态兜底"),
            description: qsTr("没有内容时依旧保留完整结构和动作入口。"),
            scene: "empty",
            sceneKey: "empty-state",
            badgeText: qsTr("可见"),
            badgeTone: "positive",
            accentTone: Theme.success
        }
    ]

    readonly property var bannerRows: [
        {
            iconSource: Qt.resolvedUrl("../assets/sync.svg"),
            title: qsTr("桌面态回放正在进行"),
            description: qsTr("主窗口、弹窗和设置层会在同一条反馈链里串起来。"),
            toneColor: Theme.info
        },
        {
            iconSource: Qt.resolvedUrl("../assets/window.svg"),
            title: qsTr("顶栏规则已锁定"),
            description: qsTr("主窗口一律使用 DTK header 和右上角标准按钮组。"),
            toneColor: Theme.success
        },
        {
            iconSource: Qt.resolvedUrl("../assets/shield.svg"),
            title: qsTr("仍需人工核验的点已收束"),
            description: qsTr("把问题集中到任务流和审计页，而不是散落在文案里。"),
            toneColor: Theme.warning
        }
    ]

    readonly property var stateCards: [
        {
            scene: "grouped-sidebar",
            sceneKey: "grouped-sidebar",
            title: qsTr("分组侧栏"),
            subtitle: qsTr("适合控制中心式导航和多组内容入口。"),
            badgeText: qsTr("真实窗口"),
            badgeTone: "info",
            actionText: qsTr("打开窗口"),
            accentTone: Theme.info
        },
        {
            scene: "detail-content",
            sceneKey: "detail-content",
            title: qsTr("明细双栏"),
            subtitle: qsTr("适合列表到详情的工作流型内容区。"),
            badgeText: qsTr("真实窗口"),
            badgeTone: "warning",
            actionText: qsTr("打开窗口"),
            accentTone: Theme.warning
        },
        {
            scene: "flat-sidebar",
            sceneKey: "flat-sidebar",
            title: qsTr("扁平侧栏"),
            subtitle: qsTr("适合偏好页、工具页和较轻量的操作面。"),
            badgeText: qsTr("真实窗口"),
            badgeTone: "positive",
            actionText: qsTr("打开窗口"),
            accentTone: Theme.success
        },
        {
            scene: "settings",
            sceneKey: "controls-lab",
            title: qsTr("控件实验窗"),
            subtitle: qsTr("补齐输入、状态、按钮、通知和菜单的完整桌面实验区。"),
            badgeText: qsTr("真实窗口"),
            badgeTone: "info",
            actionText: qsTr("打开窗口"),
            accentTone: Theme.info
        },
        {
            scene: "dialog",
            sceneKey: "dialog-lab",
            title: qsTr("菜单与对话框"),
            subtitle: qsTr("真实展示 DTK 菜单、对话框和反馈路径。"),
            badgeText: qsTr("真实窗口"),
            badgeTone: "warning",
            actionText: qsTr("打开窗口"),
            accentTone: Theme.warning
        },
        {
            scene: "typography",
            sceneKey: "typography-content",
            title: qsTr("排版实验窗"),
            subtitle: qsTr("把字号层级、留白和信息密度放进真实内容区里看。"),
            badgeText: qsTr("真实窗口"),
            badgeTone: "positive",
            actionText: qsTr("打开窗口"),
            accentTone: Theme.accentBackground
        },
        {
            scene: "empty",
            sceneKey: "empty-state",
            title: qsTr("空态恢复"),
            subtitle: qsTr("空态、恢复动作和后续结果反馈都保留真实交互。"),
            badgeText: qsTr("真实窗口"),
            badgeTone: "positive",
            actionText: qsTr("打开窗口"),
            accentTone: Theme.success
        }
    ]

    readonly property var flowSteps: [
        { title: qsTr("结构"), description: qsTr("统一顶栏"), tone: "positive" },
        { title: qsTr("控件"), description: qsTr("设置与反馈"), tone: "positive" },
        { title: qsTr("数据"), description: qsTr("表格与明细"), tone: "info" },
        { title: qsTr("复核"), description: qsTr("人工截屏"), tone: "warning" }
    ]

    readonly property var taskRows: [
        {
            iconSource: Qt.resolvedUrl("../assets/sync.svg"),
            title: qsTr("重新审计 unified header 接线"),
            description: qsTr("确认 menu 入口和右上角控制组仍在真正的 header 上。"),
            statusText: qsTr("待验证"),
            statusColor: Theme.warning
        },
        {
            iconSource: Qt.resolvedUrl("../assets/storage.svg"),
            title: qsTr("补齐状态分支和复合布局"),
            description: qsTr("让 demo 覆盖设置、反馈、空态、任务和数据页面。"),
            statusText: qsTr("处理中"),
            statusColor: Theme.info
        },
        {
            iconSource: Qt.resolvedUrl("../assets/task.svg"),
            title: qsTr("复查列表操作列和详情区联动"),
            description: qsTr("确保选中态、行尾按钮和摘要信息保持一致。"),
            statusText: qsTr("稳定"),
            statusColor: Theme.success
        }
    ]

    readonly property var selectedWorkspace: root.workspaceRows[componentState.selectedWorkspaceIndex]

    GridLayout {
        id: componentsMasterDetailBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, workspaceMasterCard.implicitHeight, feedbackStackCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: workspaceMasterCard
            Layout.fillWidth: true
            Layout.preferredHeight: componentsMasterDetailBand.equalizeCardHeights ? componentsMasterDetailBand.matchedCardHeight : implicitHeight
            title: qsTr("主从详情区")
            subtitle: qsTr("左侧列出场景，右侧立即给出结构预览和摘要。")

            GridLayout {
                id: workspaceMasterLayout
                Layout.fillWidth: true
                columns: width >= 680 ? 2 : 1
                columnSpacing: 16
                rowSpacing: 16

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredWidth: workspaceMasterLayout.columns > 1 ? 272 : -1
                    Layout.minimumWidth: workspaceMasterLayout.columns > 1 ? 272 : 0
                    Layout.maximumWidth: workspaceMasterLayout.columns > 1 ? 272 : Number.POSITIVE_INFINITY
                    Layout.alignment: Qt.AlignTop
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        Repeater {
                            model: root.workspaceRows

                            Rectangle {
                                required property int index
                                required property var modelData
                                Layout.fillWidth: true
                                implicitHeight: Math.max(84, workspaceRowContent.implicitHeight + 28)
                                radius: Theme.radiusMd
                                color: componentState.selectedWorkspaceIndex === index
                                    ? Theme.withAlpha(modelData.accentTone, Theme.dark ? 0.22 : 0.12)
                                    : workspaceRowArea.containsMouse
                                        ? Theme.surfaceHover
                                        : "transparent"
                                border.width: 1
                                border.color: componentState.selectedWorkspaceIndex === index
                                    ? Theme.withAlpha(modelData.accentTone, 0.24)
                                    : workspaceRowArea.containsMouse
                                        ? Theme.borderStrong
                                        : "transparent"
                                clip: true

                                MouseArea {
                                    id: workspaceRowArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: componentState.selectedWorkspaceIndex = index
                                }

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.margins: 12
                                    spacing: 10

                                    ThemedIcon {
                                        source: modelData.iconSource
                                        color: componentState.selectedWorkspaceIndex === index ? modelData.accentTone : Theme.iconNormal
                                        implicitWidth: 24
                                        implicitHeight: 24
                                    }

                                    ColumnLayout {
                                        id: workspaceRowContent
                                        Layout.fillWidth: true
                                        Layout.minimumWidth: 0
                                        spacing: 2

                                        QQC2.Label {
                                            Layout.fillWidth: true
                                            Layout.minimumWidth: 0
                                            text: modelData.title
                                            color: Theme.textStrong
                                            font.pixelSize: Theme.fontBody
                                            font.weight: Theme.fontWeightMedium
                                            elide: Text.ElideRight
                                        }

                                        QQC2.Label {
                                            Layout.fillWidth: true
                                            Layout.minimumWidth: 0
                                            text: modelData.description
                                            color: Theme.textSecondary
                                            font.pixelSize: Theme.fontCaption
                                            wrapMode: Text.WordWrap
                                            maximumLineCount: 2
                                            elide: Text.ElideRight
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    Layout.alignment: Qt.AlignTop
                    spacing: 14

                    GridLayout {
                        id: workspaceSummaryHeader
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        z: 2
                        readonly property bool stackedHeader: width < 360
                        readonly property real titleBlockHeight: workspaceSummaryTitle.implicitHeight
                        readonly property real badgeBlockHeight: workspaceSummaryBadge.visible ? workspaceSummaryBadge.implicitHeight : 0
                        Layout.preferredHeight: stackedHeader
                            ? titleBlockHeight + (workspaceSummaryBadge.visible ? rowSpacing + badgeBlockHeight : 0)
                            : Math.max(titleBlockHeight, badgeBlockHeight)
                        Layout.minimumHeight: Layout.preferredHeight
                        columns: width >= 360 ? 2 : 1
                        columnSpacing: 10
                        rowSpacing: 6

                        QQC2.Label {
                            id: workspaceSummaryTitle
                            Layout.fillWidth: true
                            Layout.minimumWidth: 0
                            Layout.alignment: Qt.AlignTop
                            text: root.selectedWorkspace.title
                            color: Theme.textStrong
                            font.pixelSize: Theme.fontTitle
                            font.weight: Theme.fontWeightSemiBold
                            wrapMode: Text.WordWrap
                            maximumLineCount: 2
                            elide: Text.ElideRight
                        }

                        StatusBadge {
                            id: workspaceSummaryBadge
                            visible: root.selectedWorkspace.badgeText.length > 0
                            Layout.alignment: workspaceSummaryHeader.columns > 1
                                ? Qt.AlignTop | Qt.AlignRight
                                : Qt.AlignTop | Qt.AlignLeft
                            text: root.selectedWorkspace.badgeText
                            tone: root.selectedWorkspace.badgeTone
                        }
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        z: 2
                        text: root.selectedWorkspace.description
                        color: Theme.textSecondary
                        wrapMode: Text.WordWrap
                    }

                    Item {
                        Layout.fillWidth: true
                        Layout.topMargin: 6
                        Layout.preferredHeight: workspaceMasterLayout.columns > 1 ? 232 : 208

                        WindowScenePreview {
                            anchors.fill: parent
                            scene: root.selectedWorkspace.scene
                            accentTone: root.selectedWorkspace.accentTone
                            subdued: true
                        }

                        Rectangle {
                            anchors.fill: parent
                            radius: Theme.radiusLg
                            color: workspacePreviewArea.containsMouse ? Theme.structuralThumbnailFill(root.selectedWorkspace.accentTone, Theme.dark ? 0.16 : 0.12) : "transparent"
                            border.width: workspacePreviewArea.containsMouse ? 1 : 0
                            border.color: Theme.structuralThumbnailFill(root.selectedWorkspace.accentTone, 0.28)
                        }

                        MouseArea {
                            id: workspacePreviewArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.openWorkspaceWindow()
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: width > 480 ? 3 : width > 300 ? 2 : 1
                        columnSpacing: 10
                        rowSpacing: 10

                        Rectangle {
                            Layout.fillWidth: true
                            implicitHeight: Math.max(72, toolbarSummaryColumn.implicitHeight + 24)
                            radius: Theme.radiusMd
                            color: Theme.surface

                            ColumnLayout {
                                id: toolbarSummaryColumn
                                anchors.fill: parent
                                anchors.margins: 12
                                spacing: 4

                                QQC2.Label {
                                    text: qsTr("工具栏")
                                    color: Theme.textSecondary
                                    font.pixelSize: Theme.fontCaption
                                }

                                QQC2.Label {
                                    text: qsTr("二合一")
                                    color: Theme.textStrong
                                    font.pixelSize: Theme.fontBody
                                    font.weight: Theme.fontWeightMedium
                                }
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            implicitHeight: Math.max(72, windowButtonsSummaryColumn.implicitHeight + 24)
                            radius: Theme.radiusMd
                            color: Theme.surface

                            ColumnLayout {
                                id: windowButtonsSummaryColumn
                                anchors.fill: parent
                                anchors.margins: 12
                                spacing: 4

                                QQC2.Label {
                                    text: qsTr("右上角")
                                    color: Theme.textSecondary
                                    font.pixelSize: Theme.fontCaption
                                }

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    text: qsTr("菜单 + 窗口按钮")
                                    color: Theme.textStrong
                                    font.pixelSize: Theme.fontBody
                                    font.weight: Theme.fontWeightMedium
                                    wrapMode: Text.WordWrap
                                }
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            implicitHeight: Math.max(72, contentSurfaceSummaryColumn.implicitHeight + 24)
                            radius: Theme.radiusMd
                            color: Theme.surface

                            ColumnLayout {
                                id: contentSurfaceSummaryColumn
                                anchors.fill: parent
                                anchors.margins: 12
                                spacing: 4

                                QQC2.Label {
                                    text: qsTr("内容表面")
                                    color: Theme.textSecondary
                                    font.pixelSize: Theme.fontCaption
                                }

                                QQC2.Label {
                                    text: qsTr("连续到底")
                                    color: Theme.textStrong
                                    font.pixelSize: Theme.fontBody
                                    font.weight: Theme.fontWeightMedium
                                }
                            }
                        }
                    }

                    GridLayout {
                        id: workspaceActionGrid
                        Layout.fillWidth: true
                        columns: width > 420 ? 3 : width > 280 ? 2 : 1
                        columnSpacing: 12
                        rowSpacing: 12

                        D.RecommandButton {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 220
                            text: qsTr("打开真实窗口")
                            onClicked: root.openWorkspaceWindow()
                        }

                        D.Button {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 220
                            text: qsTr("打开设置")
                            onClicked: root.openSettings()
                        }

                        D.Button {
                            Layout.fillWidth: true
                            Layout.maximumWidth: 220
                            text: qsTr("触发提示")
                            onClicked: root.showToast(qsTr("已切换到 %1 预览。").arg(root.selectedWorkspace.title))
                        }
                    }
                }
            }
        }

        SectionCard {
            id: feedbackStackCard
            Layout.fillWidth: true
            Layout.preferredHeight: componentsMasterDetailBand.equalizeCardHeights ? componentsMasterDetailBand.matchedCardHeight : implicitHeight
            title: qsTr("通知与反馈栈")
            subtitle: qsTr("说明块、忙碌态、进度和动作按钮集中在一个反馈区。")

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 10

                Repeater {
                    model: root.bannerRows

                    Rectangle {
                        required property var modelData
                        Layout.fillWidth: true
                        implicitHeight: Math.max(68, bannerRowContent.implicitHeight + 24)
                        radius: Theme.radiusMd
                        color: Theme.withAlpha(modelData.toneColor, Theme.dark ? 0.18 : 0.10)
                        border.width: 1
                        border.color: Theme.withAlpha(modelData.toneColor, 0.24)

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 10

                            ThemedIcon {
                                source: modelData.iconSource
                                color: modelData.toneColor
                                implicitWidth: 24
                                implicitHeight: 24
                            }

                            ColumnLayout {
                                id: bannerRowContent
                                Layout.fillWidth: true
                                Layout.minimumWidth: 0
                                spacing: 2

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: modelData.title
                                    color: Theme.textStrong
                                    font.pixelSize: Theme.fontBody
                                    font.weight: Theme.fontWeightMedium
                                    elide: Text.ElideRight
                                }

                                QQC2.Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: modelData.description
                                    color: Theme.textSecondary
                                    font.pixelSize: Theme.fontCaption
                                    wrapMode: Text.WordWrap
                                }
                            }
                        }
                    }
                }
            }

            GridLayout {
                id: componentsFeedbackStatus
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                columns: width > 320 ? 3 : 2
                columnSpacing: 12
                rowSpacing: 8

                QQC2.BusyIndicator {
                    running: true
                    Layout.alignment: Qt.AlignVCenter
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    Layout.columnSpan: componentsFeedbackStatus.columns > 2 ? 1 : 2
                    text: qsTr("后台正在补录截图、核验窗口按钮和刷新组件覆盖度。")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                }

                StatusBadge {
                    text: qsTr("Live")
                    tone: "info"
                    Layout.alignment: componentsFeedbackStatus.columns > 2
                        ? Qt.AlignRight | Qt.AlignVCenter
                        : Qt.AlignLeft | Qt.AlignVCenter
                }
            }

            D.ProgressBar {
                Layout.fillWidth: true
                from: 0
                to: 100
                value: componentState.feedbackProgress
                Layout.preferredHeight: 12
            }

            GridLayout {
                id: componentsFeedbackActions
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                columns: Theme.gridColumns(width, 140, 3, 12, 1)
                columnSpacing: 12
                rowSpacing: 12

                D.RecommandButton {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 180
                    text: qsTr("发送通知")
                    onClicked: root.showToast(qsTr("组件页的反馈链路正常。"))
                }

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 180
                    text: qsTr("打开设置")
                    onClicked: root.openSettings()
                }

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 180
                    text: qsTr("打开关于")
                    onClicked: root.openAbout()
                }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("菜单与通知组件实验台")
        subtitle: qsTr("从组件页也能直接验证应用内通知、右键菜单、完整菜单、图标菜单和纯文本菜单。")

        MenuNotificationShowcase {
            Layout.fillWidth: true
            onOpenSceneWindow: sceneKey => root.openSceneWindow(sceneKey)
            onShowSystemNotification: (title, body) => root.showSystemNotification(title, body)
            onShowToast: message => root.showToast(message)
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("状态画廊")
        subtitle: qsTr("用可见的窗口片段展示设置层、弹窗层和空态，而不是只写规则说明。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: Theme.sceneCardMinWidth
            maxColumns: 3
            horizontalGap: 14
            verticalGap: 14

            Repeater {
                model: root.stateCards

                StateSceneCard {
                    required property int index
                    required property var modelData
                    Layout.fillWidth: true
                    title: modelData.title
                    subtitle: modelData.subtitle
                    scene: modelData.scene
                    badgeText: modelData.badgeText
                    badgeTone: modelData.badgeTone
                    actionText: modelData.actionText
                    accentTone: modelData.accentTone
                    previewInteractive: true
                    onActionTriggered: root.openSceneWindow(modelData.sceneKey)
                }
            }
        }
    }

    GridLayout {
        id: componentsSettingsBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, settingsGroupCard.implicitHeight, stepFlowCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: settingsGroupCard
            Layout.fillWidth: true
            Layout.preferredHeight: componentsSettingsBand.equalizeCardHeights ? componentsSettingsBand.matchedCardHeight : implicitHeight
            title: qsTr("设置组")
            subtitle: qsTr("开关、勾选和数值型设置保持稳定的左右列结构。")

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 0

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/storage.svg")
                    title: qsTr("自动保存")
                    description: qsTr("编辑完成后自动写回本地示例配置。")
                    badgeText: qsTr("推荐")
                    badgeTone: "positive"
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.Switch {
                            checked: componentState.autoSave
                            onClicked: componentState.autoSave = checked
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/appearance.svg")
                    title: qsTr("跟随系统主题")
                    description: qsTr("让预览在浅色和深色主题里都能验证层次。")
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.Switch {
                            checked: componentState.followTheme
                            onClicked: componentState.followTheme = checked
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/window.svg")
                    title: qsTr("桌面通知")
                    description: qsTr("演示带说明文案的次级布尔选项。")
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.CheckBox {
                            checked: componentState.desktopNotify
                            onClicked: componentState.desktopNotify = checked
                        }
                    ]
                }

                SettingRow {
                    Layout.fillWidth: true
                    leadingWidth: 24
                    iconSource: Qt.resolvedUrl("../assets/task.svg")
                    title: qsTr("保留天数")
                    description: qsTr("数值型输入放到固定控制列里。")
                    dividerVisible: false
                    controlColumnWidth: Theme.controlColumnNarrow
                    controlSlot: [
                        D.SpinBox {
                            width: Theme.controlColumnNarrow
                            from: 1
                            to: 90
                            value: componentState.retentionDays
                            onValueChanged: componentState.retentionDays = value
                        }
                    ]
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                StatusBadge {
                    text: componentState.autoSave ? qsTr("自动保存") : qsTr("手动保存")
                    tone: componentState.autoSave ? "positive" : "warning"
                }

                StatusBadge {
                    text: componentState.followTheme ? qsTr("跟随系统") : qsTr("自定义主题")
                    tone: componentState.followTheme ? "info" : "neutral"
                }
            }
        }

        SectionCard {
            id: stepFlowCard
            Layout.fillWidth: true
            Layout.preferredHeight: componentsSettingsBand.equalizeCardHeights ? componentsSettingsBand.matchedCardHeight : implicitHeight
            title: qsTr("步骤流与任务")
            subtitle: qsTr("把完成路径压缩成一条可扫描的流程，再接上任务列表。")

            GridLayout {
                Layout.fillWidth: true
                columns: 4
                columnSpacing: 10
                rowSpacing: 10

                Repeater {
                    model: root.flowSteps

                    Rectangle {
                        required property int index
                        required property var modelData
                        Layout.fillWidth: true
                        implicitHeight: 96
                        radius: Theme.radiusMd
                        color: componentState.activeStepIndex >= index ? Theme.withAlpha(Theme.badgeForeground(modelData.tone), Theme.dark ? 0.20 : 0.10) : Theme.surface
                        border.width: 1
                        border.color: componentState.activeStepIndex >= index ? Theme.withAlpha(Theme.badgeForeground(modelData.tone), 0.24) : Theme.border

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 6

                            Rectangle {
                                width: 24
                                height: 24
                                radius: 12
                                color: Theme.badgeForeground(modelData.tone)

                                QQC2.Label {
                                    anchors.centerIn: parent
                                    text: "%1".arg(index + 1)
                                    color: Theme.onAccent
                                    font.pixelSize: Theme.fontCaption
                                    font.weight: Theme.fontWeightMedium
                                }
                            }

                            QQC2.Label {
                                text: modelData.title
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontBody
                                font.weight: Theme.fontWeightMedium
                            }

                            QQC2.Label {
                                text: modelData.description
                                color: Theme.textSecondary
                                font.pixelSize: Theme.fontCaption
                                wrapMode: Text.WordWrap
                            }
                        }
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 0

                Repeater {
                    model: root.taskRows

                    TaskRow {
                        required property int index
                        required property var modelData
                        Layout.fillWidth: true
                        iconSource: modelData.iconSource
                        title: modelData.title
                        description: modelData.description
                        statusText: modelData.statusText
                        statusColor: modelData.statusColor
                        actionText: index === 0 ? qsTr("审计") : qsTr("处理")
                        onActionTriggered: root.showToast(qsTr("已触发：%1").arg(modelData.title))
                    }
                }
            }
        }
    }
}
