import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

ShowcasePage {
    id: root

    signal showToast(string message)

    title: qsTr("排版")
    subtitle: qsTr("这一页不解释抽象规则，而是直接展示标题层级、正文节奏、代码区和内容密度在桌面界面里的实际效果。")

    readonly property var typeRows: [
        {
            tokenName: qsTr("Heading"),
            usage: qsTr("页面或核心区块入口"),
            sampleText: qsTr("桌面界面需要清晰的第一视觉层"),
            metaText: qsTr("大标题"),
            sampleSize: Theme.fontHeading,
            sampleWeight: Theme.fontWeightSemiBold,
            monospace: false
        },
        {
            tokenName: qsTr("Title"),
            usage: qsTr("卡片和分组标题"),
            sampleText: qsTr("组件与数据都要有稳定的次级层级"),
            metaText: qsTr("区块标题"),
            sampleSize: Theme.fontTitle,
            sampleWeight: Theme.fontWeightSemiBold,
            monospace: false
        },
        {
            tokenName: qsTr("Body"),
            usage: qsTr("正文和列表主文本"),
            sampleText: qsTr("正文应该负责解释内容，而不是和主标题争抢注意力。"),
            metaText: qsTr("正文"),
            sampleSize: Theme.fontBody,
            sampleWeight: Theme.fontWeightNormal,
            monospace: false
        },
        {
            tokenName: qsTr("Mono"),
            usage: qsTr("命令、日志和快捷键"),
            sampleText: "$ cmake --build build -j4",
            metaText: qsTr("等宽文本"),
            sampleSize: Theme.fontLabel,
            sampleWeight: Theme.fontWeightMedium,
            monospace: true
        }
    ]

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("页面层级效果")
        subtitle: qsTr("同一个排版系统在不同内容页里的表现应该自然一致。")

        GridLayout {
            Layout.fillWidth: true
            columns: width > 940 ? 3 : 1
            columnSpacing: Theme.sectionGap
            rowSpacing: Theme.sectionGap

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 10

                WindowScenePreview {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 220
                    scene: "typography"
                    subdued: true
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    text: qsTr("标题、正文和代码区互相区分，但不会割裂。")
                    color: Theme.textSecondary
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 10

                WindowScenePreview {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 220
                    scene: "shell"
                    accentTone: Theme.info
                    subdued: true
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    text: qsTr("主壳体页面里，标题应该服从整体布局节奏。")
                    color: Theme.textSecondary
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 10

                WindowScenePreview {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 220
                    scene: "settings"
                    accentTone: Theme.warning
                    subdued: true
                }

                QQC2.Label {
                    Layout.fillWidth: true
                    text: qsTr("设置页里，标签和说明文字应该让位于控件与操作。")
                    color: Theme.textSecondary
                }
            }
        }
    }

    GridLayout {
        id: typographyComparisonBand
        Layout.fillWidth: true
        columns: width > 900 ? 2 : 1
        columnSpacing: Theme.sectionGap
        rowSpacing: Theme.sectionGap
        readonly property real matchedCardHeight: Theme.equalizedCardPairHeight(columns, specimenCard.implicitHeight, densityCard.implicitHeight)
        readonly property bool equalizeCardHeights: matchedCardHeight > 0

        SectionCard {
            id: specimenCard
            Layout.fillWidth: true
            Layout.preferredHeight: typographyComparisonBand.equalizeCardHeights ? typographyComparisonBand.matchedCardHeight : implicitHeight
            title: qsTr("版式样张")
            subtitle: qsTr("把同一套字阶放到真实区块里，看它们是否协调。")

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: sampleColumn.implicitHeight + 24
                radius: Theme.radiusLg
                color: Theme.surface
                border.width: 1
                border.color: Theme.border

                ColumnLayout {
                    id: sampleColumn
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 10

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("桌面态展示页")
                        color: Theme.textStrong
                        font.pixelSize: Theme.fontHeading
                        font.weight: Theme.fontWeightSemiBold
                        wrapMode: Text.WordWrap
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: qsTr("这一段正文展示页面说明。它不应该像大标题那样抢眼，也不应该弱到像脚注。")
                        color: Theme.textPrimary
                        font.pixelSize: Theme.fontBody
                        wrapMode: Text.WordWrap
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: innerCard.implicitHeight + 20
                        radius: Theme.radiusMd
                        color: Theme.cardBg
                        border.width: 1
                        border.color: Theme.border

                        ColumnLayout {
                            id: innerCard
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 6

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("区块标题")
                                color: Theme.textStrong
                                font.pixelSize: Theme.fontTitle
                                font.weight: Theme.fontWeightSemiBold
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                text: qsTr("区块说明保持较轻的文字重量，只负责补充上下文。")
                                color: Theme.textSecondary
                                font.pixelSize: Theme.fontCaption
                                wrapMode: Text.WordWrap
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8

                                StatusBadge { text: qsTr("Body"); tone: "positive" }
                                StatusBadge { text: qsTr("Caption"); tone: "info" }
                                StatusBadge { text: qsTr("Mono"); tone: "warning" }
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: codeColumn.implicitHeight + 18
                        radius: Theme.radiusMd
                        color: Theme.codeBg
                        border.width: 1
                        border.color: Theme.border

                        ColumnLayout {
                            id: codeColumn
                            anchors.fill: parent
                            anchors.margins: 9
                            spacing: 4

                            QQC2.Label {
                                text: "$ ~/.codex/skills/uos-design/scripts/audit_uos_qml.sh ."
                                color: Theme.textStrong
                                font.family: Theme.fontMono
                                font.pixelSize: Theme.fontLabel
                            }

                            QQC2.Label {
                                text: "$ cmake --build build -j4"
                                color: Theme.textSecondary
                                font.family: Theme.fontMono
                                font.pixelSize: Theme.fontCaption
                            }
                        }
                    }
                }
            }
        }

        SectionCard {
            id: densityCard
            Layout.fillWidth: true
            Layout.preferredHeight: typographyComparisonBand.equalizeCardHeights ? typographyComparisonBand.matchedCardHeight : implicitHeight
            title: qsTr("密度对比")
            subtitle: qsTr("同样的信息，紧凑和舒展的差异应该靠留白控制，而不是靠堆大字体。")

            GridLayout {
                Layout.fillWidth: true
                columns: width > 420 ? 2 : 1
                columnSpacing: 12
                rowSpacing: 12

                Repeater {
                    model: [
                        { title: qsTr("紧凑"), gap: 6, tone: Theme.info },
                        { title: qsTr("舒展"), gap: 12, tone: Theme.warning }
                    ]

                    Rectangle {
                        required property int index
                        required property var modelData
                        readonly property color densityTone: modelData && modelData.tone ? modelData.tone : Theme.info
                        Layout.fillWidth: true
                        implicitHeight: densityColumn.implicitHeight + 20
                        radius: Theme.radiusMd
                        color: Theme.surface
                        border.width: 1
                        border.color: Theme.border

                        ColumnLayout {
                            id: densityColumn
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: modelData && modelData.gap ? modelData.gap : 8

                            QQC2.Label {
                                text: modelData && modelData.title ? modelData.title : ""
                                color: Theme.textStrong
                                font.weight: Theme.fontWeightMedium
                            }

                            Repeater {
                                model: 4

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: index === 0 ? 22 : 18
                                    radius: 10
                                    color: index === 0 ? Theme.withAlpha(densityTone, 0.18) : Theme.surfaceActive

                                    Row {
                                        anchors.fill: parent
                                        anchors.leftMargin: 8
                                        anchors.rightMargin: 8
                                        spacing: 8

                                        Rectangle {
                                            width: 8
                                            height: 8
                                            radius: 4
                                            anchors.verticalCenter: parent.verticalCenter
                                            color: densityTone
                                        }

                                        Rectangle {
                                            width: 58
                                            height: 6
                                            radius: 3
                                            anchors.verticalCenter: parent.verticalCenter
                                            color: Theme.textStrong
                                        }

                                        Rectangle {
                                            width: 28
                                            height: 6
                                            radius: 3
                                            anchors.verticalCenter: parent.verticalCenter
                                            color: Theme.textSecondary
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            D.Button {
                text: qsTr("触发排版反馈")
                onClicked: root.showToast(qsTr("排版页的效果场景已更新。"))
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        title: qsTr("字阶速览")
        subtitle: qsTr("如果需要回到 token 层，也应该通过样例行去看，而不是只看抽象命名。")

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 0

            Repeater {
                model: root.typeRows

                TypeScaleRow {
                    required property int index
                    required property var modelData
                    Layout.fillWidth: true
                    tokenName: modelData.tokenName
                    usage: modelData.usage
                    sampleText: modelData.sampleText
                    metaText: modelData.metaText
                    sampleSize: modelData.sampleSize
                    sampleWeight: modelData.sampleWeight
                    monospace: modelData.monospace
                }
            }
        }
    }
}
