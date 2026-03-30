import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

Item {
    id: root

    property string title: ""
    property string subtitle: ""
    property int maxContentWidth: 0
    property int headerOverlap: 0
    default property alias contentData: contentColumn.data

    D.ScrollView {
        id: scrollView
        anchors.fill: parent
        clip: true
        contentWidth: availableWidth
        contentHeight: contentRoot.implicitHeight

        QQC2.ScrollBar.vertical: QQC2.ScrollBar {
            parent: scrollView
            anchors.top: parent.top
            anchors.topMargin: root.headerOverlap + Theme.headerContentUnderlapInset
            anchors.right: parent.right
            anchors.bottom: parent.bottom
        }

        Item {
            id: contentRoot
            width: scrollView.availableWidth
            implicitHeight: pageColumn.implicitHeight
                            + root.headerOverlap
                            + Theme.pagePadding
                            + Theme.headerContentUnderlapInset

            ColumnLayout {
                id: pageColumn
                anchors.top: parent.top
                anchors.topMargin: root.headerOverlap + Theme.headerContentUnderlapInset
                anchors.horizontalCenter: parent.horizontalCenter
                width: Math.max(
                    0,
                    root.maxContentWidth > 0
                        ? Math.min(parent.width - Theme.pagePadding * 2, root.maxContentWidth)
                        : parent.width - Theme.pagePadding * 2
                )
                spacing: Theme.sectionGap

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: root.title
                        color: Theme.textStrong
                        font.pixelSize: Theme.fontHeading
                        font.weight: Theme.fontWeightSemiBold
                        wrapMode: Text.WordWrap
                    }

                    QQC2.Label {
                        visible: root.subtitle.length > 0
                        Layout.fillWidth: true
                        text: root.subtitle
                        color: Theme.textSecondary
                        font.pixelSize: Theme.fontBody
                        wrapMode: Text.WordWrap
                    }
                }

                ColumnLayout {
                    id: contentColumn
                    Layout.fillWidth: true
                    spacing: Theme.sectionGap
                }
            }
        }
    }
}
