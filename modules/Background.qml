import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.io
import qs.components

PanelWindow {
    id: root

    property Wallpaper next: wallpaper2
    property Wallpaper current: wallpaper1

    WlrLayershell.layer: WlrLayer.Background
    WlrLayershell.namespace: "meshell-background"

    mask: Region {}
    color: "transparent"
    screen: root.screen
    exclusionMode: ExclusionMode.Ignore
    anchors {
        left: true
        bottom: true
        top: true
        right: true
    }

    Wallpaper {
        id: wallpaper1
    }
    Wallpaper {
        id: wallpaper2
    }

    Component.onCompleted: updateWallpaper()
    Connections {
        target: ShellState

        function onWallpaperPathChanged() {
            root.updateWallpaper();
        }
    }
    function updateWallpaper() {
        current.z = 1;
        current.opacity = 0;

        next.source = ShellState.wallpaperPath;
        next.z = 2;
        next.opacity = 1;

        [current, next] = [next, current];
    }

    component Wallpaper: Image {
        id: wallpaper

        fillMode: Image.PreserveAspectCrop
        anchors.fill: parent

        CustomNumberBehavior on opacity {}
    }
}
