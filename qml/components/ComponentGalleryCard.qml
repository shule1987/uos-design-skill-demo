import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

QQC2.Control {
    id: root

    property string title: ""
    property string subtitle: ""
    default property alias contentData: body.data

    readonly property var responsiveCardGridParent: parent && typeof parent.equalizedHeightForItem === "function" ? parent : null
    readonly property real equalizedGridHeight: responsiveCardGridParent ? responsiveCardGridParent.equalizedHeightForItem(root) : -1

    implicitWidth: 260
    implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding
    padding: 16

    Layout.fillWidth: true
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
            Layout.minimumWidth: 0
            columns: 1
            columnSpacing: 0
            rowSpacing: Theme.spacingXs

            QQC2.Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: root.title
                color: Theme.textStrong
                font.pixelSize: Theme.fontBody
                font.weight: Theme.fontWeightSemiBold
                wrapMode: Text.WordWrap
            }

            QQC2.Label {
                visible: root.subtitle.length > 0
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: root.subtitle
                color: Theme.textSecondary
                font.pixelSize: Theme.fontCaption
                wrapMode: Text.WordWrap
            }
        }

        GridLayout {
            id: body
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            columns: 1
            columnSpacing: 0
            rowSpacing: 12
        }
    }
}
