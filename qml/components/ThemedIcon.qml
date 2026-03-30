import QtQuick
import Qt5Compat.GraphicalEffects
import SkillDemo 1.0

Item {
    id: root

    property url source
    property color color: Theme.iconNormal

    implicitWidth: 24
    implicitHeight: 24

    Image {
        id: sourceImage
        anchors.fill: parent
        source: root.source
        fillMode: Image.PreserveAspectFit
        sourceSize.width: Math.round(width * Screen.devicePixelRatio)
        sourceSize.height: Math.round(height * Screen.devicePixelRatio)
        smooth: true
        antialiasing: true
        visible: false
    }

    ColorOverlay {
        anchors.fill: parent
        source: sourceImage
        color: root.color
    }
}
