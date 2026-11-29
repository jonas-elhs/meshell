import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import qs.io
import qs.components

PanelWindow {
    id: root

    WlrLayershell.layer: ShellState.locked ? WlrLayer.Overlay : WlrLayer.Top
    WlrLayershell.namespace: "meshell-bar"

    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    mask: Region {
        regions: [...moduleRegions.instances]
    }
    anchors {
        left: true
        bottom: true
        right: true
        top: true
    }

    Variants {
        id: moduleRegions

        model: content.children

        Region {
            required property Item modelData

            item: modelData
        }
    }

    HyprlandFocusGrab {
        active: ShellState.showPowerMenu
        windows: [root]
        onCleared: ShellState.showPowerMenu = false
    }

    Item {
        id: content

        anchors {
            top: parent.top
            left: parent.left
            bottom: parent.bottom
            topMargin: Config.spacing
            leftMargin: Config.spacing
            bottomMargin: Config.spacing
        }

        Time {
            id: time

            anchors.top: parent.top
        }

        BarMultiModule {
            id: center

            anchors.verticalCenter: parent.verticalCenter

            MultiModuleComponent {
                Workspaces {
                    styled: false
                }
            }
            MultiModuleComponent {
                condition: ShellState.showPowerMenu

                PowerMenu {
                    styled: false
                }
            }
            MultiModuleComponent {
                condition: ShellState.locked
                animateContentScale: false

                LockBackground {
                    styled: false
                    screen: root.screen
                    centerBarModule: center
                }
            }
        }

        SystemStats {
            id: system

            anchors {
                bottom: power.top
                bottomMargin: Config.spacing
            }
        }
        PowerButton {
            id: power

            anchors.bottom: parent.bottom
        }
    }
}
