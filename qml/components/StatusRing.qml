import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

Item {
    id: root

    property real value: 0.84
    property string valueText: Math.round(Theme.clamp(value, 0, 1) * 100).toString()
    property string unit: "%"
    property string statusText: "稳定"
    property string subtitle: ""

    implicitWidth: 220
    implicitHeight: 220

    readonly property real safeValue: Theme.clamp(value, 0, 1)

    Item {
        id: ringArea
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: subtitleLabel.top
        anchors.bottomMargin: 10

        Canvas {
            id: ringCanvas
            anchors.fill: parent
            antialiasing: true

            onPaint: {
                const ctx = getContext("2d")
                ctx.reset()

                const lineWidth = 14
                const safeStrokeInset = lineWidth / 2
                const shadowInset = 10
                const clipMargin = safeStrokeInset + shadowInset + 2
                const radius = Math.min(width, height) / 2 - clipMargin
                const cx = width / 2
                const cy = height / 2
                const start = -Math.PI * 0.75
                const span = Math.PI * 1.5

                ctx.lineCap = "round"

                ctx.beginPath()
                ctx.lineWidth = lineWidth
                ctx.strokeStyle = Theme.withAlpha(Theme.textMuted, 0.18)
                ctx.arc(cx, cy, radius, start, start + span, false)
                ctx.stroke()

                ctx.beginPath()
                ctx.lineWidth = lineWidth + 4
                ctx.shadowColor = Theme.accentShadow
                ctx.shadowBlur = shadowInset
                ctx.shadowOffsetX = 0
                ctx.shadowOffsetY = 2
                ctx.strokeStyle = Theme.accentShadow
                ctx.arc(cx, cy, radius, start, start + span * root.safeValue, false)
                ctx.stroke()

                const gradient = ctx.createLinearGradient(cx, cy - radius, cx, cy + radius)
                gradient.addColorStop(0, Theme.accentForeground)
                gradient.addColorStop(1, Theme.accentBackground)

                ctx.beginPath()
                ctx.lineWidth = lineWidth
                ctx.shadowColor = "transparent"
                ctx.shadowBlur = 0
                ctx.shadowOffsetX = 0
                ctx.shadowOffsetY = 0
                ctx.strokeStyle = gradient
                ctx.arc(cx, cy, radius, start, start + span * root.safeValue, false)
                ctx.stroke()
            }
        }

        ColumnLayout {
            anchors.centerIn: parent
            spacing: 2

            RowLayout {
                spacing: 2
                Layout.alignment: Qt.AlignHCenter

                QQC2.Label {
                    text: root.valueText
                    color: Theme.textStrong
                    font.pixelSize: 36
                    font.weight: Font.DemiBold
                }

                QQC2.Label {
                    text: root.unit
                    color: Theme.textPrimary
                    font.pixelSize: 18
                    font.weight: Font.Medium
                    Layout.alignment: Qt.AlignBottom
                }
            }

            QQC2.Label {
                text: root.statusText
                color: Theme.textPrimary
                font.pixelSize: 14
                font.weight: Font.Medium
                horizontalAlignment: Text.AlignHCenter
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }

    QQC2.Label {
        id: subtitleLabel
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        horizontalAlignment: Text.AlignHCenter
        wrapMode: Text.WordWrap
        color: Theme.textSecondary
        font.pixelSize: 13
        text: root.subtitle
        visible: text.length > 0
    }

    onValueChanged: ringCanvas.requestPaint()
    onWidthChanged: ringCanvas.requestPaint()
    onHeightChanged: ringCanvas.requestPaint()

    Component.onCompleted: ringCanvas.requestPaint()
}
