pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import qs.io
import qs.modules
import qs.modules.bar

ShellRoot {
    id: root

    IpcHandler {
        id: ipc

        target: "shell"

        function powerMenu() {
            ShellState.showPowerMenu = !ShellState.showPowerMenu;
            ShellState.showLauncher = false;
        }
        function wallpaper(path: string) {
            ShellState.wallpaperPath = path;
        }
        function lock() {
            ShellState.locked = true;
        }
        function launcher() {
            ShellState.showLauncher = !ShellState.showLauncher;
            ShellState.showPowerMenu = false;
        }
    }
    GlobalShortcut {
        appid: "meshell"
        name: "powerMenu"
        description: "Toggle power menu"
        onPressed: ipc.powerMenu()
    }
    GlobalShortcut {
        appid: "meshell"
        name: "launcher"
        description: "App Launcher"
        onPressed: ipc.launcher()
    }
    GlobalShortcut {
        appid: "meshell"
        name: "lock"
        description: "Lock screen"
        onPressed: ipc.lock()
    }

    Bar {}
    Lockscreen {}
    Background {}
    BarExclusions {}
}
