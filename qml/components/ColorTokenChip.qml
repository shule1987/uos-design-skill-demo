import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

QQC2.Control {
    id: root

    signal chipActivated()

    property string tokenName: ""
    property string valueText: ""
    property string note: ""
    property color swatch: "transparent"
    property bool interactive: false
    property bool selected: false
    readonly property bool pointerHovered: hoverHandler.hovered

    implicitWidth: 220
    implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding
    padding: 14
    activeFocusOnTab: interactive

    Keys.onReturnPressed: event => {
        if (!root.interactive)
            return
        event.accepted = true
        root.chipActivated()
    }

    Keys.onEnterPressed: event => {
        if (!root.interactive)
            return
        event.accepted = true
        root.chipActivated()
    }

    Keys.onSpacePressed: event => {
        if (!root.interactive)
            return
        event.accepted = true
        root.chipActivated()
    }

    HoverHandler {
        id: hoverHandler
        enabled: root.interactive
    }

    TapHandler {
        id: tapHandler
        enabled: root.interactive
        onTapped: eventPoint => {
            root.forceActiveFocus()
            root.chipActivated()
        }
    }

    background: Rectangle {
        radius: Theme.radiusMd
        color: root.selected
            ? Theme.withAlpha(root.swatch, Theme.dark ? 0.18 : 0.12)
            : tapHandler.pressed
                ? Theme.surfaceActive
                : root.pointerHovered
                    ? Theme.surfaceHover
                    : Theme.surface
        border.width: 1
        border.color: root.selected
            ? Theme.withAlpha(root.swatch, 0.34)
            : root.activeFocus
                ? Theme.withAlpha(root.swatch.a > 0 ? root.swatch : Theme.accentBackground, 0.42)
                : root.pointerHovered
                    ? Theme.borderStrong
                    : Theme.border
    }

    contentItem: RowLayout {
        spacing: 12

        Rectangle {
            width: 36
            height: 36
            radius: 12
            color: root.swatch
            border.width: 1
            border.color: root.selected ? Theme.withAlpha(root.swatch, 0.44) : Theme.borderStrong

            Rectangle {
                visible: root.selected
                width: 10
                height: 10
                radius: 5
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.margins: 2
                color: Theme.onAccent
                border.width: 2
                border.color: root.swatch
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4

            QQC2.Label {
                Layout.fillWidth: true
                text: root.tokenName
                color: Theme.textStrong
                font.pixelSize: Theme.fontBody
                font.weight: Theme.fontWeightMedium
                elide: Text.ElideRight
            }

            QQC2.Label {
                visible: root.valueText.length > 0
                Layout.fillWidth: true
                text: root.valueText
                color: Theme.textSecondary
                font.pixelSize: Theme.fontCaption
                elide: Text.ElideRight
            }

            QQC2.Label {
                visible: root.note.length > 0
                Layout.fillWidth: true
                text: root.note
                color: root.selected ? Theme.textSecondary : Theme.textMuted
                font.pixelSize: Theme.fontCaption
                wrapMode: Text.WordWrap
            }
        }
    }
}
