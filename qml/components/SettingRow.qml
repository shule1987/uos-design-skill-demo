import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

Item {
    id: root

    property string title: ""
    property string description: ""
    property string badgeText: ""
    property string badgeTone: "neutral"
    property int leadingWidth: 24
    property url iconSource: Qt.resolvedUrl("../assets/task.svg")
    property int controlColumnWidth: Theme.controlColumnWide
    property bool dividerVisible: true
    property alias controlSlot: controlHost.data

    implicitHeight: Math.max(72, contentRow.implicitHeight + 18)

    RowLayout {
        id: contentRow
        anchors.fill: parent
        anchors.leftMargin: 4
        anchors.rightMargin: 4
        anchors.topMargin: 9
        anchors.bottomMargin: 9
        spacing: Theme.contentGap

        ThemedIcon {
            visible: root.leadingWidth > 0
            source: root.iconSource
            color: Theme.iconNormal
            implicitWidth: root.leadingWidth
            implicitHeight: root.leadingWidth
            Layout.alignment: Qt.AlignTop
            Layout.topMargin: 2
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                QQC2.Label {
                    Layout.fillWidth: true
                    text: root.title
                    color: Theme.textStrong
                    font.pixelSize: Theme.fontBody
                    font.weight: Theme.fontWeightMedium
                    elide: Text.ElideRight
                }

                StatusBadge {
                    visible: root.badgeText.length > 0
                    text: root.badgeText
                    tone: root.badgeTone
                }
            }

            QQC2.Label {
                visible: root.description.length > 0
                Layout.fillWidth: true
                text: root.description
                color: Theme.textSecondary
                font.pixelSize: Theme.fontCaption
                wrapMode: Text.WordWrap
            }
        }

        Item {
            Layout.preferredWidth: root.controlColumnWidth
            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
            implicitHeight: controlRow.implicitHeight

            RowLayout {
                id: controlRow
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                spacing: 10

                Item {
                    id: controlHost
                    implicitWidth: childrenRect.width
                    implicitHeight: childrenRect.height
                }
            }
        }
    }

    Rectangle {
        visible: root.dividerVisible
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: Theme.divider
    }
}
