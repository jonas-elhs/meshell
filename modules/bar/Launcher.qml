pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Widgets
import qs.io
import qs.components

BarModule {
    id: root

    implicitWidth: 450

    Component.onCompleted: search.forceActiveFocus()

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
            if (list.model.length > 0)
                root.launch(list.model[list.currentIndex]);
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
        height: 500
        clip: true
        model: DesktopEntries.applications.values.filter(app => app.name.toLowerCase().includes(search.text.toLowerCase())).sort((a, b) => a.name.localeCompare(b.name))
        focus: true
        keyNavigationWraps: true

        delegate: Rectangle {
            id: delegate

            required property DesktopEntry modelData
            required property int index

            height: 40
            width: ListView.view.width
            color: ListView.isCurrentItem ? "red" : "transparent"

            Row {
                spacing: Config.spacing / 2
                anchors.verticalCenter: parent.verticalCenter

                IconImage {
                    implicitSize: 28
                    source: Quickshell.iconPath(delegate.modelData.icon, "application-x-executable")
                }
                Text {
                    text: delegate.modelData.name
                    color: "white"
                    anchors.verticalCenter: parent.verticalCenter
                }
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
