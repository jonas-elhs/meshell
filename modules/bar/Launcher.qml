pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import Quickshell
import qs.io
import qs.components

BarModule {
    id: root

    implicitWidth: 300

    Component.onCompleted: search.forceActiveFocus()

    property var apps: DesktopEntries.applications.values.filter(app => app.name.toLowerCase().includes(search.text.toLowerCase())).sort((a, b) => a.name.localeCompare(b.name))

    function launch(app) {
        app.execute();
        ShellState.showLauncher = false;
    }

    TextField {
        id: search

        color: Config.foregroundColor
        padding: Config.spacing / 2
        font.family: Config.font
        font.weight: Font.Medium
        font.pointSize: 13
        onTextChanged: list.currentIndex = 0
        anchors {
            left: parent.left
            right: parent.right
            margins: Config.spacing / 2
        }
        background: Squircle {
            color: Config.backgroundColor
            radius: Config.borderRadius - search.anchors.margins
        }
        onAccepted: {
            if (root.apps.length > 0)
                root.launch(root.apps[list.currentIndex]);
        }

        Keys.onEscapePressed: ShellState.showLauncher = false
        Keys.onPressed: event => {
            if ((event.modifiers & Qt.ControlModifier) && event.key == Qt.Key_J) {
                list.incrementCurrentIndex();
                event.accepted = true;
            } else if ((event.modifiers & Qt.ControlModifier) && event.key == Qt.Key_K) {
                list.decrementCurrentIndex();
                event.accepted = true;
            }
        }
    }

    ListView {
        id: list

        anchors {
            left: parent.left
            right: parent.right
            margins: Config.spacing
        }
        height: 400
        clip: true
        model: root.apps
        focus: true
        keyNavigationWraps: true

        delegate: Rectangle {
            id: delegate

            required property var modelData
            required property int index

            height: 40
            width: ListView.view.width
            color: ListView.isCurrentItem ? "red" : "transparent"

            Text {
                text: delegate.modelData.name
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }

            HoverHandler {
                onHoveredChanged: {
                    if (hovered)
                        list.currentIndex = delegate.index;
                }
            }
            TapHandler {
                onTapped: {
                    root.launch(delegate.modelData);
                }
            }
        }
    }
}
