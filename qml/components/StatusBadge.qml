import QtQuick
import QtQuick.Controls as QQC2
import SkillDemo 1.0

Rectangle {
    id: root

    property string text: ""
    property string tone: "neutral"

    radius: 14
    color: Theme.badgeBackground(tone)
    implicitHeight: 28
    implicitWidth: label.implicitWidth + 20

    QQC2.Label {
        id: label
        anchors.centerIn: parent
        text: root.text
        color: Theme.badgeForeground(root.tone)
        font.pixelSize: Theme.fontCaption
        font.weight: Theme.fontWeightMedium
    }
}
