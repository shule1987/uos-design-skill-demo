import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

Item {
    id: root

    property var points: [38, 42, 55, 61, 58, 74, 82]
    property var xLabels: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
    property var yLabels: ["100", "75", "50", "25", "0"]
    property color lineTone: Theme.accentBackground
    property color lineStrongTone: Theme.accentForeground

    implicitWidth: 520
    implicitHeight: 250

    property real revealProgress: 0.0

    function restartAnimation() {
        revealProgress = 0.0
        revealAnimation.restart()
    }

    function toneWithAlpha(tone, alpha) {
        return Qt.rgba(tone.r, tone.g, tone.b, alpha)
    }

    NumberAnimation {
        id: revealAnimation
        target: root
        property: "revealProgress"
        from: 0.0
        to: 1.0
        duration: 520
        easing.type: Easing.OutCubic
    }

    RowLayout {
        anchors.fill: parent
        spacing: 12

        ColumnLayout {
            Layout.preferredWidth: 38
            Layout.fillHeight: true
            spacing: 0

            Repeater {
                model: root.yLabels

                QQC2.Label {
                    Layout.fillHeight: true
                    Layout.alignment: Qt.AlignRight | Qt.AlignTop
                    text: modelData
                    color: Theme.textSecondary
                    font.pixelSize: 11
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 8

            Item {
                id: chartBox
                Layout.fillWidth: true
                Layout.fillHeight: true

                Canvas {
                    id: chartCanvas
                    anchors.fill: parent
                    antialiasing: true

                    onPaint: {
                        const ctx = getContext("2d")
                        ctx.reset()

                        const left = 6
                        const top = 8
                        const right = width - 6
                        const bottom = height - 14
                        const chartWidth = Math.max(1, right - left)
                        const chartHeight = Math.max(1, bottom - top)
                        const count = Math.max(2, root.points.length)
                        const clipWidth = chartWidth * root.revealProgress

                        ctx.strokeStyle = Theme.borderStrong
                        ctx.lineWidth = 1
                        ctx.beginPath()
                        ctx.moveTo(left, top)
                        ctx.lineTo(left, bottom)
                        ctx.lineTo(right, bottom)
                        ctx.stroke()

                        for (let i = 0; i < root.yLabels.length; ++i) {
                            const ratio = root.yLabels.length === 1 ? 0 : i / (root.yLabels.length - 1)
                            const y = top + chartHeight * ratio
                            ctx.strokeStyle = Theme.divider
                            ctx.beginPath()
                            ctx.moveTo(left, y)
                            ctx.lineTo(right, y)
                            ctx.stroke()

                            ctx.strokeStyle = Theme.borderStrong
                            ctx.beginPath()
                            ctx.moveTo(left - 4, y)
                            ctx.lineTo(left, y)
                            ctx.stroke()
                        }

                        ctx.save()
                        ctx.beginPath()
                        ctx.rect(left, top, clipWidth + 8, chartHeight + 8)
                        ctx.clip()

                        if (root.points.length > 1) {
                            const xStep = chartWidth / (count - 1)
                            const pointPath = []

                            for (let i = 0; i < root.points.length; ++i) {
                                const x = left + xStep * i
                                const value = Theme.clamp(root.points[i], 0, 100)
                                const y = bottom - (value / 100) * chartHeight
                                pointPath.push({ x: x, y: y })
                            }

                            ctx.beginPath()
                            ctx.moveTo(pointPath[0].x, bottom)
                            ctx.lineTo(pointPath[0].x, pointPath[0].y)
                            for (let i = 1; i < pointPath.length; ++i)
                                ctx.lineTo(pointPath[i].x, pointPath[i].y)
                            ctx.lineTo(pointPath[pointPath.length - 1].x, bottom)
                            ctx.closePath()

                            const fillGradient = ctx.createLinearGradient(left, top, left, bottom)
                            fillGradient.addColorStop(0, root.toneWithAlpha(root.lineTone, 0.26))
                            fillGradient.addColorStop(1, root.toneWithAlpha(root.lineTone, 0.04))
                            ctx.fillStyle = fillGradient
                            ctx.fill()

                            ctx.beginPath()
                            ctx.lineWidth = 6
                            ctx.shadowColor = root.toneWithAlpha(root.lineTone, Theme.dark ? 0.18 : 0.14)
                            ctx.shadowBlur = 12
                            ctx.shadowOffsetX = 0
                            ctx.shadowOffsetY = 4
                            ctx.strokeStyle = root.toneWithAlpha(root.lineTone, Theme.dark ? 0.18 : 0.14)
                            ctx.moveTo(pointPath[0].x, pointPath[0].y)
                            for (let i = 1; i < pointPath.length; ++i)
                                ctx.lineTo(pointPath[i].x, pointPath[i].y)
                            ctx.stroke()

                            ctx.beginPath()
                            ctx.lineWidth = 3
                            const lineGradient = ctx.createLinearGradient(left, top, left, bottom)
                            lineGradient.addColorStop(0, root.lineStrongTone)
                            lineGradient.addColorStop(1, root.lineTone)
                            ctx.shadowColor = "transparent"
                            ctx.shadowBlur = 0
                            ctx.shadowOffsetX = 0
                            ctx.shadowOffsetY = 0
                            ctx.strokeStyle = lineGradient
                            ctx.moveTo(pointPath[0].x, pointPath[0].y)
                            for (let i = 1; i < pointPath.length; ++i)
                                ctx.lineTo(pointPath[i].x, pointPath[i].y)
                            ctx.stroke()

                            ctx.fillStyle = Theme.bg
                            ctx.strokeStyle = root.lineTone
                            ctx.lineWidth = 2
                            for (let i = 0; i < pointPath.length; ++i) {
                                ctx.beginPath()
                                ctx.rect(pointPath[i].x - 4, pointPath[i].y - 4, 8, 8)
                                ctx.fill()
                                ctx.stroke()
                            }
                        }

                        ctx.restore()
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 0

                Repeater {
                    model: root.xLabels

                    QQC2.Label {
                        Layout.fillWidth: true
                        horizontalAlignment: index === 0 ? Text.AlignLeft
                            : index === root.xLabels.length - 1 ? Text.AlignRight
                            : Text.AlignHCenter
                        text: modelData
                        color: Theme.textSecondary
                        font.pixelSize: 11
                        elide: Text.ElideRight
                    }
                }
            }
        }
    }

    onPointsChanged: restartAnimation()
    onRevealProgressChanged: chartCanvas.requestPaint()
    onWidthChanged: chartCanvas.requestPaint()
    onHeightChanged: chartCanvas.requestPaint()

    Component.onCompleted: restartAnimation()
}
