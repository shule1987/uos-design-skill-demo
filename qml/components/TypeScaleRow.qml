import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import SkillDemo 1.0

Item {
    id: root

    property string tokenName: ""
    property string usage: ""
    property string sampleText: ""
    property string metaText: ""
    property int sampleSize: Theme.fontBody
    property int sampleWeight: Theme.fontWeightNormal
    property bool monospace: false

    readonly property bool stackedLayout: width < 620

    implicitHeight: Math.max(96, layout.implicitHeight + 16)

    GridLayout {
        id: layout
        anchors.fill: parent
        anchors.margins: 8
        columns: root.stackedLayout ? 1 : 2
        columnSpacing: Theme.contentGap
        rowSpacing: Theme.contentGap

        ColumnLayout {
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            Layout.preferredWidth: root.stackedLayout ? -1 : 190
            Layout.maximumWidth: root.stackedLayout ? Number.POSITIVE_INFINITY : 190
            Layout.alignment: Qt.AlignTop
            spacing: 4

            QQC2.Label {
                Layout.fillWidth: true
                text: root.tokenName
                color: Theme.textStrong
                font.pixelSize: Theme.fontBody
                font.weight: Theme.fontWeightMedium
                elide: Text.ElideRight
            }

            QQC2.Label {
                Layout.fillWidth: true
                text: root.usage
                color: Theme.textSecondary
                font.pixelSize: Theme.fontCaption
                wrapMode: Text.WordWrap
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            Layout.alignment: Qt.AlignTop
            implicitHeight: sampleColumn.implicitHeight + 24
            radius: Theme.radiusMd
            color: Theme.surface
            border.width: 1
            border.color: Theme.border
            clip: true

            ColumnLayout {
                id: sampleColumn
                anchors.fill: parent
                anchors.margins: 12
                spacing: 8

                QQC2.Label {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: root.sampleText
                    color: Theme.textStrong
                    font.pixelSize: root.sampleSize
                    font.weight: root.sampleWeight
                    font.family: root.monospace ? Theme.fontMono : Theme.fontSans
                    wrapMode: Text.WordWrap
                }

                QQC2.Label {
                    visible: root.metaText.length > 0
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    text: root.metaText
                    color: Theme.textMuted
                    font.pixelSize: Theme.fontCaption
                    font.family: root.monospace ? Theme.fontMono : Theme.fontSans
                    wrapMode: Text.WordWrap
                }
            }
        }
    }
}
