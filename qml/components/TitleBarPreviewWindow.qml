pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

D.ApplicationWindow {
    id: root

    objectName: "titleBarPreviewWindow"
    visible: false
    width: 980
    height: 640
    minimumWidth: 760
    minimumHeight: 520
    title: qsTr("DTK TitleBar Preview")
    color: Theme.bg
    flags: Qt.Window | Qt.WindowTitleHint | Qt.WindowMinimizeButtonHint | Qt.WindowMaximizeButtonHint | Qt.WindowCloseButtonHint

    D.DWindow.enabled: true
    D.DWindow.themeType: Theme.dark ? D.ApplicationHelper.DarkType : D.ApplicationHelper.LightType

    function openWindow() {
        if (visible) {
            raise()
            requestActivate()
            return
        }

        visible = true
        Qt.callLater(function() {
            if (!visible)
                return
            show()
            raise()
            requestActivate()
        })
    }

    header: D.TitleBar {
        id: previewHeader

        readonly property int logoSlotWidth: 48
        readonly property int leftSafeArea: logoSlotWidth + 16
        readonly property int rightSafeArea: Math.max(windowButtons.implicitWidth, windowButtons.width) + 48

        BrandLogo {
            anchors.left: parent.left
            anchors.leftMargin: 9
            anchors.verticalCenter: parent.verticalCenter
            source: Qt.resolvedUrl("../assets/logo-mark.svg")
            implicitWidth: 32
            implicitHeight: 32
        }

        menu: D.Menu {
            D.MenuItem {
                text: qsTr("跟随系统")
                onTriggered: Theme.mode = "system"
            }

            D.MenuItem {
                text: qsTr("浅色模式")
                onTriggered: Theme.mode = "light"
            }

            D.MenuItem {
                text: qsTr("深色模式")
                onTriggered: Theme.mode = "dark"
            }

            D.MenuSeparator {}

            D.MenuItem {
                text: qsTr("关闭预览")
                onTriggered: root.close()
            }
        }

        content: Component {
            Item {
                anchors.fill: parent

                QQC2.Label {
                    anchors.left: parent.left
                    anchors.leftMargin: previewHeader.leftSafeArea
                    anchors.right: parent.right
                    anchors.rightMargin: previewHeader.rightSafeArea
                    anchors.verticalCenter: parent.verticalCenter
                    text: qsTr("DTK TitleBar Preview")
                    color: Theme.textStrong
                    font.pixelSize: 15
                    font.weight: Font.DemiBold
                    elide: Text.ElideRight
                }
            }
        }

        D.WindowButtonGroup {
            id: windowButtons
            anchors.top: parent.top
            anchors.right: parent.right
        }
    }

    D.AboutDialog {
        id: previewAboutDialog
        visible: false
        transientParent: root
        modality: Qt.WindowModal
        windowTitle: qsTr("About TitleBar Preview")
        productName: qsTr("DTK TitleBar Preview")
        productIcon: "preferences-desktop-theme"
        version: Qt.application.version
        description: qsTr("This window exists to validate the skill's D.TitleBar.menu route without adding a second in-content top toolbar.")
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.bg
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 28
        spacing: 20

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 6

            QQC2.Label {
                text: qsTr("Unified Header Preview")
                color: Theme.textStrong
                font.pixelSize: 24
                font.weight: Font.DemiBold
            }

            QQC2.Label {
                text: qsTr("This preview uses D.TitleBar.menu directly and avoids adding a second top toolbar inside the content area.")
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 20

            SectionCard {
                Layout.fillWidth: true
                Layout.fillHeight: true
                title: qsTr("What This Covers")
                subtitle: qsTr("The same DTK unified-header path used by the main window.")

                QQC2.Label {
                    Layout.fillWidth: true
                    text: qsTr("The preview focuses on one top band, DTK-managed menu routing, and the standard minimize/maximize/close strip through D.WindowButtonGroup.")
                    color: Theme.textPrimary
                    wrapMode: Text.WordWrap
                }

                D.ProgressBar {
                    from: 0
                    to: 100
                    value: 76
                    Layout.fillWidth: true
                    Layout.preferredHeight: 12
                }

                QQC2.Label {
                    text: qsTr("Validation status: ready for runtime inspection in normal and maximized states.")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
            }

            SectionCard {
                Layout.fillWidth: true
                Layout.fillHeight: true
                title: qsTr("Quick Actions")
                subtitle: qsTr("Standard desktop surfaces stay available from the preview.")

                D.Button {
                    text: qsTr("Open About Surface")
                    Accessible.name: text
                    onClicked: previewAboutDialog.visible = true
                }

                D.Button {
                    text: qsTr("Back To System Theme")
                    Accessible.name: text
                    onClicked: Theme.mode = "system"
                }

                QQC2.Label {
                    text: qsTr("This window is intentionally lean: no extra in-content toolbar, no custom window buttons, and no manual popup coordinates.")
                    color: Theme.textSecondary
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
            }
        }
    }
}
