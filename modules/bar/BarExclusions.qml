import Quickshell
import Quickshell.Wayland
import qs.io

PanelWindow {
    required property Bar bar

    WlrLayershell.namespace: "meshell-bar-exclusions"

    mask: Region {}
    color: "transparent"
    margins.left: Config.spacing
    implicitWidth: Config.barWidth
    anchors {
        top: true
        left: true
        bottom: true
    }
}
