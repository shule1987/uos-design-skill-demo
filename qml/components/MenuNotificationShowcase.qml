import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.deepin.dtk 1.0 as D
import SkillDemo 1.0

ColumnLayout {
    id: root

    signal openSceneWindow(string sceneKey)
    signal showSystemNotification(string title, string body)
    signal showToast(string message)

    property string lastMenuAction: qsTr("尚未触发任何菜单动作")
    property string lastNotificationAction: qsTr("尚未触发通知")

    D.Menu {
        id: plainMenu

        D.MenuItem {
            text: qsTr("打开控件实验窗")
            onTriggered: {
                root.lastMenuAction = text
                root.openSceneWindow("controls-lab")
            }
        }

        D.MenuItem {
            text: qsTr("打开菜单与对话框实验窗")
            onTriggered: {
                root.lastMenuAction = text
                root.openSceneWindow("dialog-lab")
            }
        }

        D.MenuItem {
            text: qsTr("打开分组侧栏窗口")
            onTriggered: {
                root.lastMenuAction = text
                root.openSceneWindow("grouped-sidebar")
            }
        }
    }

    D.Menu {
        id: iconMenu

        D.MenuItem {
            text: qsTr("分组侧栏窗口")
            icon.source: Qt.resolvedUrl("../assets/window.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                root.lastMenuAction = text
                root.openSceneWindow("grouped-sidebar")
            }
        }

        D.MenuItem {
            text: qsTr("控件实验窗")
            icon.source: Qt.resolvedUrl("../assets/devices.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                root.lastMenuAction = text
                root.openSceneWindow("controls-lab")
            }
        }

        D.MenuItem {
            text: qsTr("数据内容窗口")
            icon.source: Qt.resolvedUrl("../assets/chart.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                root.lastMenuAction = text
                root.openSceneWindow("data-content")
            }
        }
    }

    D.Menu {
        id: completeMenu

        D.MenuItem {
            text: qsTr("总览提示")
            icon.source: Qt.resolvedUrl("../assets/overview.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                root.lastMenuAction = text
                root.lastNotificationAction = qsTr("已从完整菜单触发应用内通知")
                root.showToast(qsTr("完整菜单的应用内通知已触发。"))
            }
        }

        D.MenuItem {
            text: qsTr("打开控件实验窗")
            icon.source: Qt.resolvedUrl("../assets/devices.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                root.lastMenuAction = text
                root.openSceneWindow("controls-lab")
            }
        }

        D.Menu {
            title: qsTr("打开真实窗口")

            D.MenuItem {
                text: qsTr("菜单与对话框实验窗")
                onTriggered: {
                    root.lastMenuAction = title + " / " + text
                    root.openSceneWindow("dialog-lab")
                }
            }

            D.MenuItem {
                text: qsTr("分组侧栏窗口")
                onTriggered: {
                    root.lastMenuAction = title + " / " + text
                    root.openSceneWindow("grouped-sidebar")
                }
            }

            D.MenuItem {
                text: qsTr("数据内容窗口")
                onTriggered: {
                    root.lastMenuAction = title + " / " + text
                    root.openSceneWindow("data-content")
                }
            }
        }

        D.MenuSeparator { }

        D.MenuItem {
            text: qsTr("系统通知")
            icon.source: Qt.resolvedUrl("../assets/audit.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                root.lastMenuAction = text
                root.lastNotificationAction = qsTr("已从完整菜单触发系统通知")
                root.showSystemNotification(qsTr("UOS Design Skill Demo"), qsTr("完整菜单已触发真实系统通知。"))
            }
        }
    }

    D.Menu {
        id: contextMenu

        D.MenuItem {
            text: qsTr("应用内通知")
            icon.source: Qt.resolvedUrl("../assets/task.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                root.lastMenuAction = text
                root.lastNotificationAction = qsTr("已从右键菜单触发应用内通知")
                root.showToast(qsTr("右键菜单的应用内通知已触发。"))
            }
        }

        D.MenuItem {
            text: qsTr("系统通知")
            icon.source: Qt.resolvedUrl("../assets/audit.svg")
            icon.width: 16
            icon.height: 16
            icon.color: highlighted ? Theme.iconStrong : Theme.iconNormal
            onTriggered: {
                root.lastMenuAction = text
                root.lastNotificationAction = qsTr("已从右键菜单触发系统通知")
                root.showSystemNotification(qsTr("UOS Design Skill Demo"), qsTr("右键菜单已触发真实系统通知。"))
            }
        }

        D.MenuSeparator { }

        D.MenuItem {
            text: qsTr("打开菜单与对话框实验窗")
            onTriggered: {
                root.lastMenuAction = text
                root.openSceneWindow("dialog-lab")
            }
        }

        D.MenuItem {
            text: qsTr("清空记录")
            onTriggered: {
                root.lastMenuAction = text
                root.lastNotificationAction = qsTr("尚未触发通知")
            }
        }
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: introColumn.implicitHeight + 24
        radius: Theme.radiusLg
        color: Theme.withAlpha(Theme.info, Theme.dark ? 0.16 : 0.08)
        border.width: 1
        border.color: Theme.withAlpha(Theme.info, 0.22)

        ColumnLayout {
            id: introColumn
            anchors.fill: parent
            anchors.margins: 12
            spacing: 10

            QQC2.Label {
                Layout.fillWidth: true
                text: qsTr("首屏直接验证四类菜单和应用内通知，不再要求先切页再往下找。")
                color: Theme.textStrong
                font.pixelSize: Theme.fontBody
                font.weight: Theme.fontWeightMedium
                wrapMode: Text.WordWrap
            }

            Flow {
                Layout.fillWidth: true
                width: parent.width
                spacing: 10

                StatusBadge {
                    text: qsTr("纯文本菜单")
                    tone: "info"
                }

                StatusBadge {
                    text: qsTr("图标菜单")
                    tone: "positive"
                }

                StatusBadge {
                    text: qsTr("完整菜单")
                    tone: "warning"
                }

                StatusBadge {
                    text: qsTr("右键菜单")
                    tone: "neutral"
                }
            }
        }
    }

    Flow {
        Layout.fillWidth: true
        width: parent ? parent.width : 0
        spacing: 12

        D.Button {
            id: plainMenuButton
            text: qsTr("纯文本菜单")
            onClicked: plainMenu.popup(plainMenuButton, Qt.point(0, plainMenuButton.height))
        }

        D.Button {
            id: iconMenuButton
            text: qsTr("图标菜单")
            onClicked: iconMenu.popup(iconMenuButton, Qt.point(0, iconMenuButton.height))
        }

        D.Button {
            id: completeMenuButton
            text: qsTr("完整菜单")
            onClicked: completeMenu.popup(completeMenuButton, Qt.point(0, completeMenuButton.height))
        }

        D.Button {
            id: contextMenuButton
            text: qsTr("右键菜单")
            onClicked: contextMenu.popup(contextMenuButton, Qt.point(0, contextMenuButton.height))
        }

        D.RecommandButton {
            text: qsTr("应用内通知")
            onClicked: {
                root.lastNotificationAction = qsTr("已直接触发应用内通知")
                root.showToast(qsTr("总览首屏的应用内通知已触发。"))
            }
        }

        D.Button {
            text: qsTr("系统通知")
            onClicked: {
                root.lastNotificationAction = qsTr("已直接触发系统通知")
                root.showSystemNotification(qsTr("UOS Design Skill Demo"), qsTr("总览首屏已触发真实系统通知。"))
            }
        }

        D.Button {
            text: qsTr("打开实验窗")
            onClicked: root.openSceneWindow("dialog-lab")
        }
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: contextAreaColumn.implicitHeight + 28
        radius: Theme.radiusMd
        color: contextArea.containsMouse ? Theme.surfaceHover : Theme.surface
        border.width: 1
        border.color: contextArea.containsMouse ? Theme.borderStrong : Theme.border

        MouseArea {
            id: contextArea
            anchors.fill: parent
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            hoverEnabled: true
            onPressed: mouse => {
                if (mouse.button === Qt.RightButton)
                    contextMenu.popup(parent, Qt.point(mouse.x, mouse.y))
            }
        }

        ColumnLayout {
            id: contextAreaColumn
            anchors.fill: parent
            anchors.margins: 14
            spacing: 8

            QQC2.Label {
                Layout.fillWidth: true
                text: qsTr("这里可以真的右键，验证上下文菜单不是摆设。")
                color: Theme.textStrong
                font.pixelSize: Theme.fontBody
                font.weight: Theme.fontWeightMedium
            }

            QQC2.Label {
                Layout.fillWidth: true
                text: qsTr("如果只想快速验证，也可以直接点上面的“右键菜单”按钮。")
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
            }
        }
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: actionLogColumn.implicitHeight + 24
        radius: Theme.radiusMd
        color: Theme.codeBg
        border.width: 1
        border.color: Theme.border

        ColumnLayout {
            id: actionLogColumn
            anchors.fill: parent
            anchors.margins: 12
            spacing: 6

            QQC2.Label {
                Layout.fillWidth: true
                text: qsTr("最近菜单动作：%1").arg(root.lastMenuAction)
                color: Theme.textStrong
                wrapMode: Text.WordWrap
            }

            QQC2.Label {
                Layout.fillWidth: true
                text: qsTr("最近通知动作：%1").arg(root.lastNotificationAction)
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
            }
        }
    }
}
