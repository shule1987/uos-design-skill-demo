import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0
// uos-design: allow-freeform-trailing-control-row

ShowcasePage {
    id: root

    signal openPreview()
    signal openSettings()
    signal showToast(string message)

    title: qsTr("数据")
    subtitle: qsTr("把筛选、指标、趋势、表格、右侧明细、空态和分页汇总放到一个完整的数据工作区里。")

    QtObject {
        id: dataState

        property string searchText: "header"
        property int scopeIndex: 0
        property int sortIndex: 1
        property bool warningOnly: false
        property int pageIndex: 2
        property int totalPages: 5
        property int selectedRowIndex: 2
    }

    readonly property var scopeOptions: [
        { label: qsTr("全部范围") },
        { label: qsTr("主窗口") },
        { label: qsTr("设置与弹窗") },
        { label: qsTr("数据与审计") }
    ]

    readonly property var sortOptions: [
        { label: qsTr("按更新时间") },
        { label: qsTr("按风险等级") },
        { label: qsTr("按完成度") }
    ]

    readonly property var metricItems: [
        {
            label: qsTr("健康得分"),
            valueText: "92",
            description: qsTr("统一顶栏、分栏表面和弹窗路径都可见。"),
            metaText: qsTr("今日"),
            tone: Theme.success
        },
        {
            label: qsTr("组件覆盖"),
            valueText: qsTr("24+"),
            description: qsTr("输入、选择、反馈、数据和状态分支。"),
            metaText: qsTr("live"),
            tone: Theme.info
        },
        {
            label: qsTr("待复查项"),
            valueText: "4",
            description: qsTr("集中到任务区和人工截屏核验继续收束。"),
            metaText: qsTr("队列"),
            tone: Theme.warning
        },
        {
            label: qsTr("窗口策略"),
            valueText: qsTr("DTK Header"),
            description: qsTr("没有系统标题栏和自绘右上角按钮。"),
            metaText: qsTr("锁定"),
            tone: Theme.accentBackground
        }
    ]

    readonly property var deploymentRows: [
        { name: qsTr("Unified Header Audit"), source: qsTr("主窗口"), status: qsTr("通过"), tone: "positive", progress: 100 },
        { name: qsTr("Sidebar Surface Continuity"), source: qsTr("总览页"), status: qsTr("通过"), tone: "positive", progress: 96 },
        { name: qsTr("Component Density Review"), source: qsTr("组件页"), status: qsTr("复查"), tone: "warning", progress: 74 },
        { name: qsTr("Desktop Runtime Capture"), source: qsTr("预览窗"), status: qsTr("处理中"), tone: "info", progress: 58 },
        { name: qsTr("Progressive Disclosure Pass"), source: qsTr("审计页"), status: qsTr("待补充"), tone: "danger", progress: 42 }
    ]

    readonly property var quotaRows: [
        { label: qsTr("Header 规范命中率"), value: 96, tone: Theme.success },
        { label: qsTr("列表密度一致性"), value: 84, tone: Theme.info },
        { label: qsTr("组件覆盖完整度"), value: 78, tone: Theme.warning },
        { label: qsTr("人工复核剩余量"), value: 36, tone: Theme.danger }
    ]

    readonly property var queueRows: [
        {
            iconSource: Qt.resolvedUrl("../assets/task.svg"),
            title: qsTr("补跑真实桌面态截屏核验"),
            description: qsTr("确认最大化、普通态和弹窗路径都仍然符合新约束。"),
            statusText: qsTr("待做"),
            statusColor: Theme.warning
        },
        {
            iconSource: Qt.resolvedUrl("../assets/shield.svg"),
            title: qsTr("复查标题栏菜单路径"),
            description: qsTr("验证所有主要入口都从 D.TitleBar.menu 或正文按钮触发。"),
            statusText: qsTr("排队"),
            statusColor: Theme.info
        },
        {
            iconSource: Qt.resolvedUrl("../assets/chart.svg"),
            title: qsTr("补充更复杂的数据区块"),
            description: qsTr("继续增加空表态、筛选组合和分页密集场景。"),
            statusText: qsTr("规划"),
            statusColor: Theme.success
        }
    ]

    readonly property var activeRow: root.deploymentRows[dataState.selectedRowIndex]

    GridLayout {
        id: dataFilterBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, filterActionCard.implicitHeight, healthTrendCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: filterActionCard
            Layout.fillWidth: true
            Layout.preferredHeight: dataFilterBand.equalizeCardHeights ? dataFilterBand.matchedCardHeight : implicitHeight
            title: qsTr("筛选与操作带")
            subtitle: qsTr("Search、筛选、排序和主操作集中在表格上方。")

            GridLayout {
                Layout.fillWidth: true
                columns: width > 460 ? 2 : 1
                columnSpacing: 14
                rowSpacing: 14

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("搜索")
                        color: Theme.textPrimary
                    }

                    D.SearchEdit {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 360
                        text: dataState.searchText
                        placeholderText: activeFocus ? qsTr("搜索任务、页面或状态") : ""
                        onTextChanged: dataState.searchText = text
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("范围")
                        color: Theme.textPrimary
                    }

                    D.ComboBox {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 180
                        model: root.scopeOptions
                        textRole: "label"
                        currentIndex: dataState.scopeIndex
                        onActivated: dataState.scopeIndex = index
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    QQC2.Label {
                        text: qsTr("排序")
                        color: Theme.textPrimary
                    }

                    D.ComboBox {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 180
                        model: root.sortOptions
                        textRole: "label"
                        currentIndex: dataState.sortIndex
                        onActivated: dataState.sortIndex = index
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    QQC2.Label {
                        text: qsTr("只看风险项")
                        color: Theme.textPrimary
                    }

                    D.Switch {
                        checked: dataState.warningOnly
                        onClicked: {
                            dataState.warningOnly = checked
                            if (checked && root.activeRow.tone === "positive")
                                dataState.selectedRowIndex = 2
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                StatusBadge {
                    text: root.scopeOptions[dataState.scopeIndex].label
                    tone: "info"
                }

                StatusBadge {
                    text: dataState.warningOnly ? qsTr("仅风险项") : qsTr("全部结果")
                    tone: dataState.warningOnly ? "warning" : "positive"
                }

                StatusBadge {
                    text: qsTr("第 %1 页").arg(dataState.pageIndex)
                    tone: "neutral"
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                D.RecommandButton {
                    text: qsTr("刷新视图")
                    onClicked: root.showToast(qsTr("数据页筛选和视图已刷新。"))
                }

                D.Button {
                    text: qsTr("打开预览")
                    onClicked: root.openPreview()
                }

                D.Button {
                    text: qsTr("打开设置")
                    onClicked: root.openSettings()
                }
            }
        }

        SectionCard {
            id: healthTrendCard
            Layout.fillWidth: true
            Layout.preferredHeight: dataFilterBand.equalizeCardHeights ? dataFilterBand.matchedCardHeight : implicitHeight
            title: qsTr("健康趋势")
            subtitle: qsTr("主指标和趋势图同时出现，便于快速判断状态。")

            RowLayout {
                Layout.fillWidth: true
                spacing: 16

                StatusRing {
                    Layout.alignment: Qt.AlignTop
                    value: 0.92
                    valueText: "92"
                    statusText: qsTr("稳定")
                    subtitle: qsTr("窗口结构、组件覆盖和桌面态核验都已形成闭环。")
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    TrendChart {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 232
                        points: [40, 49, 58, 61, 73, 81, 92]
                        xLabels: [qsTr("D1"), qsTr("D2"), qsTr("D3"), qsTr("D4"), qsTr("D5"), qsTr("D6"), qsTr("D7")]
                        yLabels: ["100", "75", "50", "25", "0"]
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        StatusBadge {
                            text: qsTr("结构")
                            tone: "positive"
                        }

                        StatusBadge {
                            text: qsTr("控件")
                            tone: "info"
                        }

                        StatusBadge {
                            text: qsTr("数据")
                            tone: "warning"
                        }
                    }
                }
            }
        }
    }

    ResponsiveCardGrid {
        Layout.fillWidth: true
        minColumnWidth: Theme.metricTileMinWidth
        maxColumns: 4
        horizontalGap: Theme.contentGap
        verticalGap: Theme.contentGap

        Repeater {
            model: root.metricItems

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

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("数据表工作区")
        subtitle: qsTr("筛选带下面是紧凑表格、选中态、状态列、进度列和分页汇总。")

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            QQC2.Label {
                text: dataState.warningOnly ? qsTr("3 项风险结果") : qsTr("5 项结果")
                color: Theme.textStrong
                font.pixelSize: Theme.fontBody
                font.weight: Theme.fontWeightMedium
            }

            QQC2.Label {
                text: dataState.searchText.length > 0 ? qsTr("关键词：%1").arg(dataState.searchText) : qsTr("无关键词")
                color: Theme.textSecondary
                elide: Text.ElideRight
            }
        }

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
                            Layout.preferredWidth: 240
                            text: qsTr("任务")
                            color: Theme.textStrong
                            font.weight: Theme.fontWeightMedium
                        }

                        QQC2.Label {
                            Layout.preferredWidth: 120
                            text: qsTr("来源")
                            color: Theme.textStrong
                            font.weight: Theme.fontWeightMedium
                        }

                        QQC2.Label {
                            Layout.preferredWidth: 84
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
                    model: root.deploymentRows

                    Rectangle {
                        required property int index
                        required property var modelData
                        Layout.fillWidth: true
                        implicitHeight: visible ? 58 : 0
                        visible: !dataState.warningOnly || modelData.tone !== "positive"
                        color: dataState.selectedRowIndex === index
                            ? Theme.withAlpha(Theme.badgeForeground(modelData.tone), Theme.dark ? 0.18 : 0.10)
                            : deploymentRowArea.containsMouse
                                ? Theme.surfaceHover
                                : (index % 2 === 0 ? "transparent" : Theme.surfaceSubtle)

                        MouseArea {
                            id: deploymentRowArea
                            anchors.fill: parent
                            enabled: parent.visible
                            hoverEnabled: enabled
                            cursorShape: Qt.PointingHandCursor
                            onClicked: dataState.selectedRowIndex = index
                        }

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            anchors.rightMargin: 12
                            spacing: 12

                            QQC2.Label {
                                Layout.preferredWidth: 240
                                text: modelData.name
                                color: Theme.textPrimary
                                elide: Text.ElideRight
                            }

                            QQC2.Label {
                                Layout.preferredWidth: 120
                                text: modelData.source
                                color: Theme.textSecondary
                                elide: Text.ElideRight
                            }

                            StatusBadge {
                                Layout.preferredWidth: 84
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

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            QQC2.Label {
                Layout.fillWidth: true
                text: qsTr("第 %1 / %2 页，当前选中 %3").arg(dataState.pageIndex).arg(dataState.totalPages).arg(root.activeRow.name)
                color: Theme.textSecondary
                elide: Text.ElideRight
            }

            D.Button {
                text: qsTr("上一页")
                enabled: dataState.pageIndex > 1
                onClicked: dataState.pageIndex--
            }

            D.Button {
                text: qsTr("下一页")
                enabled: dataState.pageIndex < dataState.totalPages
                onClicked: dataState.pageIndex++
            }
        }
    }

    GridLayout {
        id: dataDetailBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, selectedDetailCard.implicitHeight, stateBranchCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: selectedDetailCard
            Layout.fillWidth: true
            Layout.preferredHeight: dataDetailBand.equalizeCardHeights ? dataDetailBand.matchedCardHeight : implicitHeight
            title: qsTr("选中项明细")
            subtitle: qsTr("表格选中项在右侧立即展开为摘要、进度和动作。")

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 92
                radius: Theme.radiusMd
                color: Theme.withAlpha(Theme.badgeForeground(root.activeRow.tone), Theme.dark ? 0.18 : 0.10)
                border.width: 1
                border.color: Theme.withAlpha(Theme.badgeForeground(root.activeRow.tone), 0.24)

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 14
                    spacing: 6

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        QQC2.Label {
                            Layout.fillWidth: true
                            text: root.activeRow.name
                            color: Theme.textStrong
                            font.pixelSize: Theme.fontTitle
                            font.weight: Theme.fontWeightSemiBold
                            elide: Text.ElideRight
                        }

                        StatusBadge {
                            text: root.activeRow.status
                            tone: root.activeRow.tone
                        }
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("来源：%1").arg(root.activeRow.source)
                        color: Theme.textSecondary
                        elide: Text.ElideRight
                    }
                }
            }

            Repeater {
                model: [
                    { label: qsTr("结构核验"), value: root.activeRow.progress },
                    { label: qsTr("组件覆盖"), value: Math.max(40, root.activeRow.progress - 8) },
                    { label: qsTr("桌面回放"), value: Math.max(28, root.activeRow.progress - 16) }
                ]

                ColumnLayout {
                    required property var modelData
                    Layout.fillWidth: true
                    spacing: 6

                    RowLayout {
                        Layout.fillWidth: true

                        QQC2.Label {
                            Layout.fillWidth: true
                            text: modelData.label
                            color: Theme.textPrimary
                            elide: Text.ElideRight
                        }

                        QQC2.Label {
                            text: "%1%".arg(modelData.value)
                            color: Theme.textSecondary
                            font.pixelSize: Theme.fontCaption
                            elide: Text.ElideRight
                        }
                    }

                    D.ProgressBar {
                        Layout.fillWidth: true
                        from: 0
                        to: 100
                        value: modelData.value
                        Layout.preferredHeight: 10
                    }
                }
            }

            GridLayout {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                columns: Theme.gridColumns(width, 140, 3, 12, 1)
                columnSpacing: 12
                rowSpacing: 12

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 180
                    text: qsTr("打开预览")
                    onClicked: root.openPreview()
                }

                D.Button {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 180
                    text: qsTr("打开设置")
                    onClicked: root.openSettings()
                }

                D.RecommandButton {
                    Layout.fillWidth: true
                    Layout.maximumWidth: 180
                    text: qsTr("加入复核")
                    onClicked: root.showToast(qsTr("%1 已加入复核队列。").arg(root.activeRow.name))
                }
            }
        }

        SectionCard {
            id: stateBranchCard
            Layout.fillWidth: true
            Layout.preferredHeight: dataDetailBand.equalizeCardHeights ? dataDetailBand.matchedCardHeight : implicitHeight
            title: qsTr("状态分支")
            subtitle: qsTr("数据密集态之外，还要展示空态和载入态。")

            ResponsiveCardGrid {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                minColumnWidth: Theme.sceneCardMinWidth
                maxColumns: 2
                horizontalGap: 12
                verticalGap: 12

                StateSceneCard {
                    Layout.fillWidth: true
                    title: qsTr("数据密集态")
                    subtitle: qsTr("表格、侧栏和状态条同时存在。")
                    scene: "data"
                    badgeText: qsTr("Data")
                    badgeTone: "info"
                    actionText: qsTr("打开预览")
                    accentTone: Theme.info
                    onActionTriggered: root.openPreview()
                }

                StateSceneCard {
                    Layout.fillWidth: true
                    title: qsTr("空结果态")
                    subtitle: qsTr("过滤后无结果时依旧保留视觉重心。")
                    scene: "empty"
                    badgeText: qsTr("Empty")
                    badgeTone: "warning"
                    actionText: qsTr("清空筛选")
                    accentTone: Theme.warning
                    onActionTriggered: {
                        dataState.warningOnly = false
                        dataState.searchText = ""
                        root.showToast(qsTr("已清空数据页筛选。"))
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.columnSpan: parent ? parent.columns : 1
                    implicitHeight: 156
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 16

                        QQC2.BusyIndicator {
                            running: true
                            Layout.alignment: Qt.AlignTop
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 10

                            QQC2.Label {
                                text: qsTr("载入态")
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontBody
                                font.weight: Theme.fontWeightMedium
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("后台正在刷新桌面态截图、表格数据和人工复核清单。")
                                color: Theme.textSecondary
                                wrapMode: Text.WordWrap
                            }

                            D.ProgressBar {
                                Layout.fillWidth: true
                                from: 0
                                to: 100
                                value: 68
                                Layout.preferredHeight: 10
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 10

                                StatusBadge {
                                    text: qsTr("截图同步")
                                    tone: "info"
                                }

                                StatusBadge {
                                    text: qsTr("表格刷新")
                                    tone: "positive"
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    GridLayout {
        id: dataQueueBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, quotaCard.implicitHeight, queueCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: quotaCard
            Layout.fillWidth: true
            Layout.preferredHeight: dataQueueBand.equalizeCardHeights ? dataQueueBand.matchedCardHeight : implicitHeight
            title: qsTr("资源配额")
            subtitle: qsTr("资源条和说明文案一起出现，更适合桌面工具类页面。")

            Repeater {
                model: root.quotaRows

                ColumnLayout {
                    required property var modelData
                    Layout.fillWidth: true
                    spacing: 6

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        QQC2.Label {
                            Layout.fillWidth: true
                            text: modelData.label
                            color: Theme.textPrimary
                            elide: Text.ElideRight
                        }

                        QQC2.Label {
                            text: "%1%".arg(modelData.value)
                            color: Theme.textSecondary
                            font.pixelSize: Theme.fontCaption
                        }
                    }

                    D.ProgressBar {
                        Layout.fillWidth: true
                        from: 0
                        to: 100
                        value: modelData.value
                        Layout.preferredHeight: 10
                    }
                }
            }
        }

        SectionCard {
            id: queueCard
            Layout.fillWidth: true
            Layout.preferredHeight: dataQueueBand.equalizeCardHeights ? dataQueueBand.matchedCardHeight : implicitHeight
            title: qsTr("待核验队列")
            subtitle: qsTr("仍需人工确认的项应该留在可操作任务区里。")

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 0

                Repeater {
                    model: root.queueRows

                    TaskRow {
                        required property int index
                        required property var modelData
                        Layout.fillWidth: true
                        iconSource: modelData.iconSource
                        title: modelData.title
                        description: modelData.description
                        statusText: modelData.statusText
                        statusColor: modelData.statusColor
                        actionText: index === 0 ? qsTr("预览") : qsTr("处理")
                        onActionTriggered: {
                            if (index === 0)
                                root.openPreview()
                            else if (index === 1)
                                root.openSettings()
                            else
                                root.showToast(qsTr("数据页任务已加入后续队列。"))
                        }
                    }
                }
            }
        }
    }
}
