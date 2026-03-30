import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

Item {
    id: root

    required property url iconSource
    required property string title
    property string description: ""
    property string statusText: ""
    property color statusColor: Theme.accentForeground
    property string actionText: "查看"

    signal actionTriggered()

    implicitHeight: 72

    RowLayout {
        anchors.fill: parent
        spacing: 14

        ThemedIcon {
            source: root.iconSource
            color: Theme.iconNormal
            implicitWidth: 24
            implicitHeight: 24
            Layout.alignment: Qt.AlignTop
            Layout.topMargin: 4
        }

        ColumnLayout {
            spacing: 4
            Layout.fillWidth: true

            QQC2.Label {
                text: root.title
                color: Theme.textStrong
                font.pixelSize: 14
                font.weight: Font.Medium
                elide: Text.ElideRight
                Layout.fillWidth: true
            }

            QQC2.Label {
                text: root.description
                visible: text.length > 0
                color: Theme.textSecondary
                font.pixelSize: 12
                wrapMode: Text.WordWrap
                maximumLineCount: 2
                Layout.fillWidth: true
            }
        }

        Rectangle {
            Layout.preferredWidth: 86
            Layout.alignment: Qt.AlignVCenter
            implicitHeight: 28
            radius: 14
            color: Theme.withAlpha(root.statusColor, 0.12)

            QQC2.Label {
                anchors.centerIn: parent
                text: root.statusText
                color: root.statusColor
                font.pixelSize: 12
                font.weight: Font.Medium
            }
        }

        D.Button {
            text: root.actionText
            Layout.preferredWidth: 76
            Layout.alignment: Qt.AlignVCenter
            Accessible.name: root.title + " " + root.actionText
            onClicked: root.actionTriggered()
        }
    }

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: Theme.divider
    }
}
