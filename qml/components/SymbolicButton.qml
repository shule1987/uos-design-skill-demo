// uos-design: allow-dtk-template-override local DTK button icon.source does not alpha-tint bundled symbolic SVG assets on this stack; keep the DTK button shell and replace only the icon/text render path.
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

D.Button {
    id: control

    property url symbolSource
    property int symbolSize: 16
    property color symbolColor: !enabled
        ? Theme.textDisabled
        : checked
            ? Theme.accentForeground
            : hovered || pressed
                ? Theme.iconStrong
                : Theme.iconNormal
    property color labelColor: !enabled
        ? Theme.textDisabled
        : checked
            ? Theme.accentForeground
            : Theme.textStrong

    Accessible.name: text
    icon.source: ""
    icon.color: "transparent"

    contentItem: Item {
        implicitWidth: contentRow.implicitWidth
        implicitHeight: contentRow.implicitHeight

        RowLayout {
            id: contentRow
            anchors.centerIn: parent
            spacing: control.spacing

            ThemedIcon {
                Layout.alignment: Qt.AlignVCenter
                source: control.symbolSource
                color: control.symbolColor
                implicitWidth: control.symbolSize
                implicitHeight: control.symbolSize
                visible: control.symbolSource !== ""
            }

            QQC2.Label {
                Layout.alignment: Qt.AlignVCenter
                visible: control.text.length > 0
                text: control.text
                color: control.labelColor
                font: control.font
                elide: Text.ElideRight
            }
        }
    }
}
