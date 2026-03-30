import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

D.ItemDelegate {
    id: root

    required property string title
    property string subtitle: ""
    required property url iconSource
    property bool current: false

    implicitHeight: subtitle.length > 0 ? 56 : 44
    Accessible.name: title

    background: Rectangle {
        radius: 14
        color: root.current ? Theme.sidebarSelectedFill : root.hovered ? Theme.surfaceHover : "transparent"
    }

    contentItem: RowLayout {
        spacing: 12

        ThemedIcon {
            source: root.iconSource
            color: root.current ? Theme.sidebarSelectedForeground : root.hovered ? Theme.iconStrong : Theme.iconNormal
            implicitWidth: 24
            implicitHeight: 24
        }

        ColumnLayout {
            spacing: 2
            Layout.fillWidth: true

            QQC2.Label {
                text: root.title
                color: root.current ? Theme.sidebarSelectedForeground : Theme.textPrimary
                font.pixelSize: 14
                font.weight: Font.Medium
                elide: Text.ElideRight
                Layout.fillWidth: true
            }

            QQC2.Label {
                visible: root.subtitle.length > 0
                text: root.subtitle
                color: root.current ? Theme.sidebarSelectedForeground : Theme.textSecondary
                font.pixelSize: 12
                elide: Text.ElideRight
                Layout.fillWidth: true
            }
        }
    }
}
