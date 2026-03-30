import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

QQC2.Control {
    id: root

    property string scene: "shell"
    property color accentTone: Theme.accentBackground
    property bool subdued: true

    readonly property color previewAccentTone: previewTone(root.accentTone)
    readonly property color previewSuccessTone: previewTone(Theme.success)
    readonly property color previewWarningTone: previewTone(Theme.warning)
    readonly property color previewDangerTone: previewTone(Theme.danger)
    readonly property color previewInfoTone: previewTone(Theme.info)
    readonly property color previewInkStrong: root.subdued ? Theme.structuralThumbnailTone(Theme.textStrong) : Theme.textStrong
    readonly property color previewInkSecondary: root.subdued ? Theme.structuralThumbnailTone(Theme.textSecondary) : Theme.textSecondary
    readonly property real previewContentOpacity: root.subdued ? 0.92 : 1.0
    readonly property real previewVeilOpacity: root.subdued ? Theme.structuralThumbnailVeilOpacity : 0.0

    readonly property bool groupedSidebarScene: scene === "grouped-sidebar" || scene === "detail-content"
    readonly property bool flatSidebarScene: scene === "flat-sidebar" || scene === "data-content"
    readonly property bool sidebarVisible: scene === "shell" || scene === "settings" || scene === "data" || groupedSidebarScene || flatSidebarScene
    readonly property int headerHeight: 38
    readonly property int sidebarWidth: sidebarVisible ? 104 : 0
    readonly property real sceneDesignWidth: sidebarVisible ? 292 : 396
    readonly property real sceneDesignHeight: scene === "detail-content" ? 214 : scene === "dialog" ? 196 : sidebarVisible ? 206 : 188

    function previewTone(color) {
        return root.subdued ? Theme.structuralThumbnailTone(color) : color
    }

    function previewFill(color, alpha) {
        return root.subdued ? Theme.structuralThumbnailFill(color, alpha) : Theme.withAlpha(color, alpha)
    }

    function previewSolid(color) {
        return root.subdued ? Theme.structuralThumbnailFill(color, Theme.dark ? 0.34 : 0.22) : color
    }

    function previewInkFill(alpha, emphasize) {
        const tone = emphasize === false ? Theme.textSecondary : Theme.textStrong
        return root.subdued ? Theme.structuralThumbnailFill(tone, alpha) : Theme.withAlpha(tone, alpha)
    }

    implicitWidth: 360
    implicitHeight: 240
    padding: 0

    background: Rectangle {
        radius: Theme.radiusLg
        color: Theme.cardBg
        border.width: 1
        border.color: Theme.border
    }

    contentItem: Item {
        opacity: root.previewContentOpacity
        clip: true

        Rectangle {
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: root.sidebarWidth
            color: Theme.sidebarBlurBlend
            visible: root.sidebarVisible
        }

        Rectangle {
            anchors.left: parent.left
            anchors.leftMargin: root.sidebarVisible ? root.sidebarWidth : 0
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            color: Theme.bg
        }

        Rectangle {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.leftMargin: root.sidebarVisible ? root.sidebarWidth : 0
            anchors.right: parent.right
            height: root.headerHeight
            color: Theme.withAlpha(
                Theme.bg,
                Theme.dark ? Theme.headerToolbarOverlayDarkCardOpacity : Theme.headerToolbarOverlayLightOpacity)
        }

        Rectangle {
            visible: root.sidebarVisible
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            x: root.sidebarWidth - 1
            width: 1
            color: Theme.divider
        }

        BrandLogo {
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.verticalCenter: headerBand.verticalCenter
            source: Qt.resolvedUrl("../assets/logo-mark.svg")
            implicitWidth: 16
            implicitHeight: 16
        }

        Item {
            id: headerBand
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            height: root.headerHeight

            Rectangle {
                anchors.right: windowButtons.left
                anchors.rightMargin: 8
                anchors.verticalCenter: parent.verticalCenter
                width: 18
                height: 18
                radius: 9
                color: Theme.surfaceActive

                Row {
                    anchors.centerIn: parent
                    spacing: 2

                    Repeater {
                        model: 3

                        Rectangle {
                            width: 2
                            height: 2
                            radius: 1
                            color: root.previewInkStrong
                        }
                    }
                }
            }

            Row {
                id: windowButtons
                anchors.right: parent.right
                anchors.rightMargin: 10
                anchors.verticalCenter: parent.verticalCenter
                spacing: 6

                Repeater {
                    model: [Theme.surfaceHover, Theme.surfaceHover, root.previewDangerTone]

                    Rectangle {
                        required property var modelData
                        width: 16
                        height: 16
                        radius: 8
                        color: modelData
                        border.width: 1
                        border.color: Theme.border
                    }
                }
            }
        }

        Loader {
            visible: root.sidebarVisible
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.topMargin: root.headerHeight + 10
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            width: root.sidebarWidth - 20
            sourceComponent: root.groupedSidebarScene ? groupedSidebarPreview : flatSidebarPreview
        }

        Item {
            id: contentArea
            anchors.top: parent.top
            anchors.topMargin: 12
            anchors.left: parent.left
            anchors.leftMargin: root.sidebarVisible ? root.sidebarWidth + 14 : 14
            anchors.right: parent.right
            anchors.rightMargin: 14
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 14

            Item {
                id: sceneViewport
                anchors.fill: parent
                clip: true
                readonly property real sceneScale: Math.min(1.0,
                    Math.min(width / root.sceneDesignWidth, height / root.sceneDesignHeight))

                Item {
                    id: sceneCanvas
                    width: root.sceneDesignWidth
                    height: root.sceneDesignHeight
                    scale: sceneViewport.sceneScale
                    transformOrigin: Item.TopLeft
                    x: Math.max(0, (sceneViewport.width - (width * scale)) / 2)
                    y: Math.max(0, (sceneViewport.height - (height * scale)) / 2)

                    Loader {
                        anchors.fill: parent
                        sourceComponent: {
                            if (root.scene === "grouped-sidebar")
                                return shellScene
                            if (root.scene === "flat-sidebar")
                                return settingsScene
                            if (root.scene === "detail-content")
                                return detailPreviewScene
                            if (root.scene === "data-content")
                                return dataScene
                            if (root.scene === "settings")
                                return settingsScene
                            if (root.scene === "data")
                                return dataScene
                            if (root.scene === "dialog")
                                return dialogScene
                            if (root.scene === "typography")
                                return typographyScene
                            if (root.scene === "empty")
                                return emptyScene
                            return shellScene
                        }
                    }
                }
            }
        }

        Component {
            id: lineBlock

            Rectangle {
                property real toneOpacity: 1.0
                radius: 4
                color: root.previewInkFill(toneOpacity, true)
            }
        }

        Component {
            id: flatSidebarPreview

            Column {
                spacing: 8

                Rectangle {
                    width: parent.width
                    height: 18
                    radius: 9
                    color: Theme.surface
                }

                Repeater {
                    model: 5

                    Rectangle {
                        width: parent ? parent.width : 0
                        height: index === 0 ? 28 : 22
                        radius: 11
                        color: index === 0 ? root.previewSolid(root.accentTone) : Theme.surface
                        opacity: index === 0 ? 1 : 0.9
                    }
                }
            }
        }

        Component {
            id: groupedSidebarPreview

            Column {
                spacing: 7

                Rectangle {
                    width: parent.width
                    height: 18
                    radius: 9
                    color: Theme.surface
                }

                Rectangle {
                    width: parent.width * 0.42
                    height: 5
                    radius: 3
                    color: Theme.textMuted
                }

                Repeater {
                    model: 2

                    Rectangle {
                        width: parent ? parent.width : 0
                        height: index === 0 ? 28 : 22
                        radius: 11
                        color: index === 0 ? root.previewSolid(root.accentTone) : Theme.surface
                    }
                }

                Rectangle {
                    width: parent.width * 0.42
                    height: 5
                    radius: 3
                    color: Theme.textMuted
                }

                Repeater {
                    model: 3

                    Rectangle {
                        width: parent ? parent.width : 0
                        height: 22
                        radius: 11
                        color: Theme.surface
                    }
                }
            }
        }

        Component {
            id: shellScene

            Column {
                spacing: 10

                Rectangle {
                    width: parent.width * 0.46
                    height: 10
                    radius: 5
                    color: root.previewInkStrong
                }

                Rectangle {
                    width: parent.width * 0.7
                    height: 8
                    radius: 4
                    color: root.previewInkSecondary
                }

                Row {
                    width: parent.width
                    spacing: 8

                    Repeater {
                        model: 2

                        Rectangle {
                            width: (parent.width - 8) / 2
                            height: 44
                            radius: Theme.radiusMd
                            color: Theme.surface
                            border.width: 1
                            border.color: Theme.border

                            Column {
                                anchors.fill: parent
                                anchors.margins: 8
                                spacing: 6

                                Rectangle {
                                    width: parent.width * 0.42
                                    height: 6
                                    radius: 3
                                    color: root.previewInkSecondary
                                }

                                Rectangle {
                                    width: parent.width * 0.72
                                    height: 10
                                    radius: 5
                                    color: index === 0 ? root.previewAccentTone : root.previewSuccessTone
                                }
                            }
                        }
                    }
                }

                Column {
                    width: parent.width
                    spacing: 8

                    Repeater {
                        model: 4

                        Rectangle {
                            width: parent.width
                            height: 22
                            radius: 11
                            color: index === 2 ? Theme.surfaceActive : Theme.surface

                            Row {
                                anchors.fill: parent
                                anchors.margins: 7
                                spacing: 8

                                Rectangle {
                                    width: 8
                                    height: 8
                                    radius: 4
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: index === 1 ? root.previewWarningTone : root.previewAccentTone
                                }

                                Rectangle {
                                    width: parent.width * 0.46
                                    height: 6
                                    radius: 3
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: root.previewInkStrong
                                }

                                Rectangle {
                                    width: 34
                                    height: 10
                                    radius: 5
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: root.previewFill(root.accentTone, 0.26)
                                }
                            }
                        }
                    }
                }
            }
        }

        Component {
            id: settingsScene

            Column {
                spacing: 8

                Rectangle {
                    width: parent.width * 0.38
                    height: 10
                    radius: 5
                    color: root.previewInkStrong
                }

                Repeater {
                    model: 5

                    Rectangle {
                        width: parent.width
                        height: 26
                        radius: 13
                        color: Theme.surface
                        border.width: 1
                        border.color: Theme.border

                        Row {
                            anchors.fill: parent
                            anchors.leftMargin: 8
                            anchors.rightMargin: 8
                            spacing: 8

                                Rectangle {
                                    width: 8
                                    height: 8
                                    radius: 4
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: index % 2 === 0 ? root.previewAccentTone : Theme.iconNormal
                                }

                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 3

                                Rectangle {
                                    width: 82
                                    height: 6
                                    radius: 3
                                    color: root.previewInkStrong
                                }

                                Rectangle {
                                    width: 60
                                    height: 4
                                    radius: 2
                                    color: root.previewInkSecondary
                                }
                            }

                            Item {
                                width: 1
                                height: 1
                            }

                                Rectangle {
                                    anchors.verticalCenter: parent.verticalCenter
                                    x: parent.width - width
                                    width: index < 2 ? 52 : 30
                                    height: 14
                                    radius: 7
                                    color: index < 2 ? Theme.surfaceActive : root.previewFill(root.accentTone, 0.24)
                                    border.width: 1
                                    border.color: Theme.border

                                Rectangle {
                                    visible: index >= 2
                                    anchors.verticalCenter: parent.verticalCenter
                                    x: index === 2 || index === 4 ? parent.width - width - 2 : 2
                                    width: 10
                                    height: 10
                                    radius: 5
                                    color: index === 3 ? Theme.textMuted : root.previewAccentTone
                                }
                            }
                        }
                    }
                }
            }
        }

        Component {
            id: detailPreviewScene

            Row {
                width: parent.width
                spacing: 8

                Rectangle {
                    width: parent.width * 0.36
                    height: parent.height
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    Column {
                        anchors.fill: parent
                        anchors.margins: 8
                        spacing: 8

                        Repeater {
                            model: 4

                            Rectangle {
                                width: parent.width
                                height: index === 1 ? 38 : 30
                                radius: 12
                                color: index === 1 ? root.previewFill(root.accentTone, 0.20) : Theme.surfaceSubtle
                                border.width: 1
                                border.color: index === 1 ? root.previewFill(root.accentTone, 0.24) : "transparent"
                            }
                        }
                    }
                }

                Rectangle {
                    width: parent.width * 0.64 - 8
                    height: parent.height
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    Column {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        Rectangle {
                            width: parent.width * 0.56
                            height: 10
                            radius: 5
                            color: root.previewInkStrong
                        }

                        Rectangle {
                            width: parent.width * 0.82
                            height: 8
                            radius: 4
                            color: root.previewInkSecondary
                        }

                        Rectangle {
                            width: parent.width
                            height: 54
                            radius: Theme.radiusMd
                            color: root.previewFill(root.accentTone, 0.14)
                            border.width: 1
                            border.color: root.previewFill(root.accentTone, 0.24)
                        }

                        Row {
                            width: parent.width
                            spacing: 8

                            Repeater {
                                model: 2

                                Rectangle {
                                    width: (parent.width - 8) / 2
                                    height: 42
                                    radius: Theme.radiusMd
                                    color: Theme.surfaceSubtle
                                }
                            }
                        }

                        Rectangle {
                            width: parent.width * 0.42
                            height: 24
                            radius: 12
                            color: root.previewFill(root.accentTone, 0.22)
                        }
                    }
                }
            }
        }

        Component {
            id: dataScene

            Column {
                spacing: 8

                Row {
                    width: parent.width
                    spacing: 8

                    Repeater {
                        model: 3

                        Rectangle {
                            width: (parent.width - 16) / 3
                            height: 28
                            radius: Theme.radiusMd
                            color: Theme.surface

                            Rectangle {
                                anchors.left: parent.left
                                anchors.leftMargin: 6
                                anchors.bottom: parent.bottom
                                anchors.bottomMargin: 6
                                width: 20 + index * 6
                                height: 8
                                radius: 4
                                color: index === 1 ? root.previewSuccessTone : index === 2 ? root.previewWarningTone : root.previewAccentTone
                            }
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 64
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    Row {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: 8
                        anchors.leftMargin: 10
                        anchors.rightMargin: 10
                        spacing: 6

                        Repeater {
                            model: 7

                            Rectangle {
                                width: 14
                                height: [18, 26, 22, 34, 28, 42, 48][index]
                                radius: 7
                                color: index > 4 ? root.previewAccentTone : root.previewFill(root.accentTone, 0.45)
                            }
                        }
                    }
                }

                Column {
                    width: parent.width
                    spacing: 6

                    Repeater {
                        model: 3

                        Rectangle {
                            width: parent.width
                            height: 18
                            radius: 9
                            color: Theme.surface

                            Row {
                                anchors.fill: parent
                                anchors.margins: 6
                                spacing: 8

                                Rectangle {
                                    width: 52
                                    height: 6
                                    radius: 3
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: root.previewInkStrong
                                }

                                Rectangle {
                                    width: 28
                                    height: 6
                                    radius: 3
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: root.previewInkSecondary
                                }

                                Rectangle {
                                    width: parent.width - 120
                                    height: 6
                                    radius: 3
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: root.previewFill(root.accentTone, 0.26)
                                }
                            }
                        }
                    }
                }
            }
        }

        Component {
            id: typographyScene

            Column {
                spacing: 10

                Rectangle {
                    width: parent.width * 0.6
                    height: 14
                    radius: 7
                    color: root.previewInkStrong
                }

                Rectangle {
                    width: parent.width * 0.8
                    height: 8
                    radius: 4
                    color: root.previewInkSecondary
                }

                Rectangle {
                    width: parent.width
                    height: 72
                    radius: Theme.radiusMd
                    color: Theme.surface
                    border.width: 1
                    border.color: Theme.border

                    Column {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 6

                        Rectangle {
                            width: parent.width * 0.52
                            height: 9
                            radius: 4
                            color: root.previewInkStrong
                        }

                        Repeater {
                            model: 3

                            Rectangle {
                                width: index === 2 ? parent.width * 0.46 : parent.width
                                height: 6
                                radius: 3
                                color: Theme.textPrimary
                                opacity: index === 2 ? 0.45 : 0.7
                            }
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 34
                    radius: Theme.radiusMd
                    color: Theme.codeBg
                    border.width: 1
                    border.color: Theme.border

                    Column {
                        anchors.fill: parent
                        anchors.margins: 8
                        spacing: 4

                        Rectangle {
                            width: parent.width * 0.66
                            height: 5
                            radius: 2
                            color: root.previewInkStrong
                        }

                        Rectangle {
                            width: parent.width * 0.42
                            height: 5
                            radius: 2
                            color: root.previewInkSecondary
                        }
                    }
                }
            }
        }

        Component {
            id: emptyScene

            Column {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
                spacing: 10

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 36
                    height: 36
                    radius: 18
                    color: root.previewFill(root.accentTone, 0.18)

                    Rectangle {
                        anchors.centerIn: parent
                        width: 14
                        height: 14
                        radius: 7
                        color: root.previewAccentTone
                    }
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 110
                    height: 10
                    radius: 5
                    color: root.previewInkStrong
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 150
                    height: 6
                    radius: 3
                    color: root.previewInkSecondary
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 72
                    height: 22
                    radius: 11
                    color: root.previewSolid(root.accentTone)
                }
            }
        }

        Component {
            id: dialogScene

            Item {
                anchors.fill: parent

                Loader {
                    anchors.fill: parent
                    sourceComponent: shellScene
                }

                Rectangle {
                    anchors.fill: parent
                    color: Theme.withAlpha(Theme.bg, 0.45)
                }

                Rectangle {
                    width: Math.min(parent.width - 18, 170)
                    height: 100
                    anchors.centerIn: parent
                    radius: Theme.radiusLg
                    color: Theme.popupBg
                    border.width: 1
                    border.color: Theme.border

                    Column {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        Rectangle {
                            width: parent.width * 0.52
                            height: 9
                            radius: 4
                            color: root.previewInkStrong
                        }

                        Rectangle {
                            width: parent.width
                            height: 6
                            radius: 3
                            color: root.previewInkSecondary
                        }

                        Rectangle {
                            width: parent.width * 0.76
                            height: 6
                            radius: 3
                            color: root.previewInkSecondary
                        }

                        Item {
                            width: 1
                            height: 4
                        }

                        Row {
                            anchors.right: parent.right
                            spacing: 8

                            Rectangle {
                                width: 44
                                height: 18
                                radius: 9
                                color: Theme.surface
                            }

                            Rectangle {
                                width: 56
                                height: 18
                                radius: 9
                                color: root.previewSolid(root.accentTone)
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            visible: root.subdued
            anchors.fill: parent
            color: Theme.withAlpha(Theme.bg, root.previewVeilOpacity)
        }
    }
}
