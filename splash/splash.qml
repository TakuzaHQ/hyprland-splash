import QtQuick
import org.kde.layershell as LayerShell

Window {
    visible: true
    color: "transparent"
    LayerShell.Window.layer: LayerShell.Window.LayerOverlay
    LayerShell.Window.anchors: LayerShell.Window.AnchorTop | LayerShell.Window.AnchorBottom
        | LayerShell.Window.AnchorLeft | LayerShell.Window.AnchorRight
    LayerShell.Window.exclusionZone: -1

    Rectangle {
        id: bg
        anchors.fill: parent
        color: "#313131"

        AnimatedImage {
            anchors.fill: parent
            source: "splash.webp"
            fillMode: Image.PreserveAspectCrop
            smooth: false
        }

        SequentialAnimation on opacity {
            PauseAnimation { duration: 4000 } // how long the splash stays
            NumberAnimation { to: 0; duration: 600 }
            onFinished: Qt.quit()
        }
    }
}
