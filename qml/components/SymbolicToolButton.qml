// uos-design: allow-dtk-template-override local DTK toolbutton icon.source does not alpha-tint bundled symbolic SVG assets on this stack; keep the DTK toolbutton shell and replace only the icon render path.
import QtQuick
import QtQuick.Controls as QQC2
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

D.ToolButton {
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

    Accessible.name: text
    display: QQC2.AbstractButton.IconOnly
    icon.source: ""
    icon.color: "transparent"

    contentItem: Item {
        implicitWidth: control.symbolSize
        implicitHeight: control.symbolSize

        ThemedIcon {
            anchors.centerIn: parent
            source: control.symbolSource
            color: control.symbolColor
            implicitWidth: control.symbolSize
            implicitHeight: control.symbolSize
        }
    }
}
