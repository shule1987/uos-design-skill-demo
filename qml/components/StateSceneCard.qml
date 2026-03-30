import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

QQC2.Control {
    id: root

    property string title: ""
    property string subtitle: ""
    property string scene: "shell"
    property string badgeText: ""
    property string badgeTone: "neutral"
    property string actionText: ""
    property color accentTone: Theme.accentBackground
    property bool previewInteractive: false
    property bool previewHovered: previewArea.containsMouse
    readonly property var responsiveCardGridParent: parent && typeof parent.equalizedHeightForItem === "function" ? parent : null
    readonly property real equalizedGridHeight: responsiveCardGridParent ? responsiveCardGridParent.equalizedHeightForItem(root) : -1

    signal actionTriggered()

    implicitWidth: 280
    implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding
    padding: Theme.cardPadding - 4
    hoverEnabled: true
    Layout.minimumWidth: 0
    Layout.fillHeight: equalizedGridHeight > 0
    Layout.preferredHeight: equalizedGridHeight > 0 ? equalizedGridHeight : implicitHeight

    background: Rectangle {
        radius: Theme.radiusMd
        color: root.hovered || root.previewHovered ? Theme.cardBgHover : Theme.cardBg
        border.width: 1
        border.color: root.hovered || root.previewHovered ? Theme.borderStrong : Theme.border
    }

    contentItem: GridLayout {
        columns: 1
        columnSpacing: 0
        rowSpacing: Theme.cardInnerGap

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: 170

            WindowScenePreview {
                anchors.fill: parent
                scene: root.scene
                accentTone: root.accentTone
                subdued: true
            }

            MouseArea {
                id: previewArea
                anchors.fill: parent
                enabled: root.previewInteractive
                hoverEnabled: enabled
                cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                onClicked: root.actionTriggered()
            }
        }

        GridLayout {
            id: headerGrid
            Layout.fillWidth: true
            columns: root.width > 320 && root.badgeText.length > 0 ? 2 : 1
            columnSpacing: Theme.spacingSm
            rowSpacing: Theme.spacingXs

            QQC2.Label {
                Layout.fillWidth: true
                text: root.title
                color: Theme.textStrong
                font.pixelSize: Theme.fontBody
                font.weight: Theme.fontWeightMedium
                wrapMode: Text.WordWrap
            }

            StatusBadge {
                visible: root.badgeText.length > 0
                Layout.alignment: headerGrid.columns > 1 ? Qt.AlignRight : Qt.AlignLeft
                text: root.badgeText
                tone: root.badgeTone
            }

            QQC2.Label {
                visible: root.subtitle.length > 0
                Layout.fillWidth: true
                Layout.columnSpan: headerGrid.columns
                text: root.subtitle
                color: Theme.textSecondary
                font.pixelSize: Theme.fontCaption
                wrapMode: Text.WordWrap
            }
        }

        D.Button {
            visible: root.actionText.length > 0
            Layout.alignment: root.width > 320 ? Qt.AlignRight : Qt.AlignLeft
            Layout.fillWidth: root.width <= 320
            text: root.actionText
            onClicked: root.actionTriggered()
        }
    }
}
