import Quickshell
import Quickshell.Widgets
import QtQuick
import qs.io
import qs.components

BarModule {
    id: root

    required property ShellScreen screen

    leftMargin: -Config.spacing
    implicitWidth: screen.width
    implicitHeight: screen.height
    showWhenLocked: true

    Component.onCompleted: {
        mask.width = root.width;
        mask.height = root.height;
        image.opacity = 1;
        wrapper.x = -root.leftMargin;
    }

    Item {
        id: wrapper

        width: root.width
        height: root.height

        ClippingRectangle {
            id: mask

            color: "transparent"
            width: ShellState.barWidth
            anchors.verticalCenter: parent.verticalCenter

            Image {
                id: image

                y: -mask.y
                x: -mask.x
                width: root.width
                height: root.height
                source: ShellState.wallpaperPath
                opacity: 0
                fillMode: Image.PreserveAspectCrop

                CustomNumberBehavior on opacity {}
            }

            CustomNumberBehavior on width {}
            CustomNumberBehavior on height {}
        }

        CustomNumberBehavior on x {}
    }
}
