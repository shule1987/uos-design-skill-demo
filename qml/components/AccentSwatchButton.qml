import QtQuick
import QtQuick.Controls as QQC2
import SkillDemo 1.0

QQC2.AbstractButton {
    id: root

    property color swatch: "transparent"
    property string tooltipText: ""

    implicitWidth: 32
    implicitHeight: 32
    checkable: true
    hoverEnabled: true

    background: Item {
        Rectangle {
            anchors.fill: parent
            radius: 10
            color: root.swatch
            border.width: root.checked ? 2 : 1
            border.color: root.checked
                ? Theme.withAlpha(Theme.textStrong, 0.92)
                : root.hovered
                    ? Theme.borderStrong
                    : Theme.border
        }

        Rectangle {
            visible: root.checked
            anchors.fill: parent
            anchors.margins: 4
            radius: 7
            color: "transparent"
            border.width: 1
            border.color: Theme.withAlpha(Theme.bg, Theme.dark ? 0.92 : 0.74)
        }

        Rectangle {
            visible: root.visualFocus && !root.checked
            anchors.fill: parent
            anchors.margins: -2
            radius: 12
            color: "transparent"
            border.width: 1
            border.color: Theme.withAlpha(Theme.textStrong, 0.38)
        }
    }

    QQC2.ToolTip.visible: root.hovered && root.tooltipText.length > 0
    QQC2.ToolTip.text: root.tooltipText
}
