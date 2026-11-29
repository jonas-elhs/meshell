import Quickshell
import Quickshell.Widgets
import QtQuick
import qs.io
import qs.components

BarModule {
    id: root

    required property ShellScreen screen
    required property BarMultiModule centerBarModule

    leftMargin: -Config.spacing
    showWhenLocked: true

    implicitWidth: screen.width
    implicitHeight: screen.height

    Item {
        x: -root.centerBarModule.x
        width: root.width
        height: root.height

        ClippingRectangle {
            id: mask

            width: root.centerBarModule.width
            height: root.centerBarModule.height
            anchors.verticalCenter: parent.verticalCenter

            Image {
                y: -mask.y
                x: -mask.x
                width: root.width
                height: root.height
                source: ShellState.wallpaperPath
                fillMode: Image.PreserveAspectCrop
            }
        }
    }
}
