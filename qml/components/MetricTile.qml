import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

QQC2.Control {
    id: root

    property string label: ""
    property string valueText: ""
    property string description: ""
    property string metaText: ""
    property color tone: Theme.accentBackground
    readonly property bool compactHeader: width < 240 || metaText.length === 0
    readonly property var responsiveCardGridParent: parent && typeof parent.equalizedHeightForItem === "function" ? parent : null
    readonly property real equalizedGridHeight: responsiveCardGridParent ? responsiveCardGridParent.equalizedHeightForItem(root) : -1

    implicitWidth: 220
    implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding
    padding: Theme.cardPadding - 2
    Layout.fillHeight: equalizedGridHeight > 0
    Layout.preferredHeight: equalizedGridHeight > 0 ? equalizedGridHeight : implicitHeight

    background: Rectangle {
        radius: Theme.radiusLg
        color: Theme.cardBg
        border.width: 1
        border.color: Theme.border
    }

    contentItem: GridLayout {
        columns: 1
        columnSpacing: 0
        rowSpacing: Theme.cardInnerGap

        GridLayout {
            Layout.fillWidth: true
            columns: root.compactHeader ? 2 : 3
            columnSpacing: Theme.spacingSm
            rowSpacing: Theme.spacingXs

            Rectangle {
                width: 10
                height: 10
                radius: 5
                color: root.tone
                Layout.alignment: Qt.AlignVCenter
            }

            QQC2.Label {
                Layout.fillWidth: true
                text: root.label
                color: Theme.textSecondary
                font.pixelSize: Theme.fontLabel
                elide: Text.ElideRight
            }

            QQC2.Label {
                visible: root.metaText.length > 0
                Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                text: root.metaText
                color: Theme.textMuted
                font.pixelSize: Theme.fontCaption
            }
        }

        QQC2.Label {
            Layout.fillWidth: true
            text: root.valueText
            color: Theme.textStrong
            font.pixelSize: 30
            font.weight: Theme.fontWeightSemiBold
            wrapMode: Text.WordWrap
        }

        QQC2.Label {
            visible: root.description.length > 0
            Layout.fillWidth: true
            text: root.description
            color: Theme.textSecondary
            font.pixelSize: Theme.fontBody
            wrapMode: Text.WordWrap
        }
    }
}
