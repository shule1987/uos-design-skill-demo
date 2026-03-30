import QtQuick

Item {
    id: root

    property url source

    implicitWidth: 28
    implicitHeight: 28

    Image {
        anchors.fill: parent
        source: root.source
        fillMode: Image.PreserveAspectFit
        sourceSize.width: Math.round(width * Screen.devicePixelRatio)
        sourceSize.height: Math.round(height * Screen.devicePixelRatio)
        smooth: true
        antialiasing: true
        mipmap: true
    }
}
