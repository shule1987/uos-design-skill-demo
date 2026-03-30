import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

ShowcasePage {
    id: root

    signal openPreview()
    signal openSettings()
    signal openReset()
    signal openSceneWindow(string sceneKey)
    signal showToast(string message)

    title: qsTr("审计")
    subtitle: qsTr("这里不再复述规则条文，而是把需要人工复核的界面结果直接摆出来。")

    readonly property var matrixItems: [
        {
            label: qsTr("窗口结构"),
            valueText: qsTr("主窗 + 预览"),
            description: qsTr("统一顶栏、右上角按钮和分栏连续性都能在实机里确认。"),
            metaText: qsTr("核心"),
            tone: Theme.success
        },
        {
            label: qsTr("设置路径"),
            valueText: qsTr("菜单 + 正文"),
            description: qsTr("设置、关于、重置和提示消息都保留显式入口。"),
            metaText: qsTr("live"),
            tone: Theme.info
        },
        {
            label: qsTr("视觉场景"),
            valueText: qsTr("4 大预览"),
            description: qsTr("主壳、设置、弹窗、数据四类效果都能直接看。"),
            metaText: qsTr("直观"),
            tone: Theme.warning
        },
        {
            label: qsTr("复核方式"),
            valueText: qsTr("脚本 + 肉眼"),
            description: qsTr("静态审计和真实桌面态检查并行。"),
            metaText: qsTr("闭环"),
            tone: Theme.accentBackground
        }
    ]

    readonly property var manualRows: [
        {
            iconSource: Qt.resolvedUrl("../assets/window.svg"),
            title: qsTr("打开预览窗检查统一顶栏"),
            description: qsTr("确认菜单按钮和右上角窗控仍在真正 header 上。"),
            statusText: qsTr("优先"),
            statusColor: Theme.warning
        },
        {
            iconSource: Qt.resolvedUrl("../assets/shield.svg"),
            title: qsTr("打开设置和关于检查桌面对话框"),
            description: qsTr("确认设置、关于和重置都保持 DTK 桌面表面。"),
            statusText: qsTr("必看"),
            statusColor: Theme.info
        },
        {
            iconSource: Qt.resolvedUrl("../assets/chart.svg"),
            title: qsTr("观察数据页的图表和表格节奏"),
            description: qsTr("确保数据展示没有退化成装饰性卡片。"),
            statusText: qsTr("持续"),
            statusColor: Theme.success
        }
    ]

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("核验场景墙")
        subtitle: qsTr("这里的缩略图都可以直接点开对应的真实窗口，方便做肉眼复核。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: Theme.sceneCardMinWidth
            maxColumns: 2
            horizontalGap: Theme.sectionGap
            verticalGap: Theme.sectionGap

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("分组侧栏窗口")
                subtitle: qsTr("优先核验统一顶栏、侧栏组标题和表面连续性。")
                scene: "grouped-sidebar"
                badgeText: qsTr("优先")
                badgeTone: "warning"
                actionText: qsTr("打开窗口")
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("grouped-sidebar")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("扁平侧栏窗口")
                subtitle: qsTr("核验偏好页场景中的列表、设置行和通知动作。")
                scene: "flat-sidebar"
                badgeText: qsTr("设置")
                badgeTone: "info"
                actionText: qsTr("打开窗口")
                accentTone: Theme.info
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("flat-sidebar")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("明细内容窗口")
                subtitle: qsTr("核验左列到右侧详情区的联动和节奏。")
                scene: "detail-content"
                badgeText: qsTr("详情")
                badgeTone: "warning"
                actionText: qsTr("打开窗口")
                accentTone: Theme.warning
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("detail-content")
            }

            StateSceneCard {
                Layout.fillWidth: true
                title: qsTr("数据内容窗口")
                subtitle: qsTr("核验趋势、表格和右栏摘要是否保持桌面工作区结构。")
                scene: "data-content"
                badgeText: qsTr("数据")
                badgeTone: "positive"
                actionText: qsTr("打开窗口")
                accentTone: Theme.success
                previewInteractive: true
                onActionTriggered: root.openSceneWindow("data-content")
            }
        }
    }

    GridLayout {
        id: auditActionBand
        Layout.fillWidth: true
        columns: width > 920 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, auditEntryCard.implicitHeight, auditManualCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: auditEntryCard
            Layout.fillWidth: true
            Layout.preferredHeight: auditActionBand.equalizeCardHeights ? auditActionBand.matchedCardHeight : implicitHeight
            title: qsTr("直接核验入口")
            subtitle: qsTr("把常用动作放在这一页，避免切换上下文。")

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                D.Button {
                    text: qsTr("打开预览")
                    onClicked: root.openPreview()
                }

                D.Button {
                    text: qsTr("打开设置")
                    onClicked: root.openSettings()
                }

                D.WarningButton {
                    text: qsTr("重置状态")
                    onClicked: root.openReset()
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: commandLabel.implicitHeight + 22
                radius: Theme.radiusMd
                color: Theme.codeBg
                border.width: 1
                border.color: Theme.border

                QQC2.Label {
                    id: commandLabel
                    anchors.fill: parent
                    anchors.margins: 11
                    text: "$ ~/.codex/skills/uos-design/scripts/audit_uos_qml.sh .\n$ cmake --build build -j4"
                    color: Theme.textStrong
                    font.family: Theme.fontMono
                    wrapMode: Text.WordWrap
                }
            }

            D.RecommandButton {
                text: qsTr("触发审计提示")
                onClicked: root.showToast(qsTr("审计页的入口和场景都已连通。"))
            }
        }

        SectionCard {
            id: auditManualCard
            Layout.fillWidth: true
            Layout.preferredHeight: auditActionBand.equalizeCardHeights ? auditActionBand.matchedCardHeight : implicitHeight
            title: qsTr("人工复核顺序")
            subtitle: qsTr("脚本过了以后，优先看这些肉眼能直接判断的结果。")

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 0

                Repeater {
                    model: root.manualRows

                    TaskRow {
                        required property int index
                        required property var modelData
                        Layout.fillWidth: true
                        iconSource: modelData.iconSource
                        title: modelData.title
                        description: modelData.description
                        statusText: modelData.statusText
                        statusColor: modelData.statusColor
                        actionText: index === 0 ? qsTr("预览") : qsTr("查看")
                        onActionTriggered: {
                            if (index === 0)
                                root.openPreview()
                            else if (index === 1)
                                root.openSettings()
                            else
                                root.showToast(qsTr("数据节奏需要继续肉眼确认。"))
                        }
                    }
                }
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("覆盖矩阵")
        subtitle: qsTr("当前 demo 真正做到的覆盖面。")

        ResponsiveCardGrid {
            Layout.fillWidth: true
            minColumnWidth: Theme.metricTileMinWidth
            maxColumns: 4
            horizontalGap: Theme.contentGap
            verticalGap: Theme.contentGap

            Repeater {
                model: root.matrixItems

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
    }
}
