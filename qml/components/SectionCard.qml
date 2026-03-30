import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

QQC2.Control {
    id: root

    property string title: ""
    property string subtitle: ""
    default property alias contentData: body.data

    implicitWidth: 320
    implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding
    padding: Theme.cardPadding

    background: Rectangle {
        radius: Theme.radiusLg
        color: Theme.cardBg
        border.width: 1
        border.color: Theme.border
    }

    contentItem: GridLayout {
        columns: 1
        columnSpacing: 0
        rowSpacing: Theme.cardSectionGap

        GridLayout {
            columns: 1
            columnSpacing: 0
            rowSpacing: Theme.spacingXs
            Layout.fillWidth: true
            Layout.minimumWidth: 0

            QQC2.Label {
                text: root.title
                color: Theme.textStrong
                font.pixelSize: Theme.fontTitle
                font.weight: Theme.fontWeightSemiBold
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                Layout.minimumWidth: 0
            }

            QQC2.Label {
                visible: root.subtitle.length > 0
                text: root.subtitle
                color: Theme.textSecondary
                font.pixelSize: Theme.fontLabel
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                Layout.minimumWidth: 0
            }
        }

        GridLayout {
            id: body
            columns: 1
            columnSpacing: 0
            rowSpacing: Theme.cardInnerGap
            Layout.fillWidth: true
            Layout.minimumWidth: 0
        }
    }
}
