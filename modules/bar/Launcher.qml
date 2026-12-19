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

    Squircle {
        color: Config.backgroundColor
        radius: Config.borderRadius - search.anchors.margins
        implicitHeight: search.height
        anchors {
            left: parent.left
            right: parent.right
            margins: Config.spacing / 2
        }

        MaterialIcon {
            id: searchIcon

            icon: "search"
            color: Config.foregroundColor
            weight: 600
            font.pointSize: 15
            anchors {
                left: parent.left
                leftMargin: Config.spacing / 2
                verticalCenter: parent.verticalCenter
            }
        }

        TextField {
            id: search

            color: Config.foregroundColor
            padding: Config.spacing / 2
            background: Item {}
            font.family: Config.font
            font.weight: Font.Medium
            font.pointSize: 15
            onTextChanged: list.currentIndex = 0
            anchors {
                left: searchIcon.right
                right: parent.right
                verticalCenter: parent.verticalCenter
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
    }

    ListView {
        id: list

        clip: true
        model: DesktopEntries.applications.values.filter(app => app.name.toLowerCase().includes(search.text.toLowerCase())).sort((a, b) => a.name.localeCompare(b.name))
        focus: true
        height: 500
        keyNavigationWraps: true
        anchors {
            left: parent.left
            right: parent.right
            margins: Config.spacing / 2
        }

        delegate: Squircle {
            id: delegate

            required property DesktopEntry modelData
            required property int index

            borderWidth: 2
            borderColor: ListView.isCurrentItem ? Color.transparent(Config.accentColor, 1.0) : Color.transparent(Config.accentColor, 0.0)
            width: ListView.view.width
            radius: Config.borderRadius - list.anchors.margins
            height: 50

            Row {
                spacing: Config.spacing / 2
                anchors {
                    left: parent.left
                    leftMargin: Config.spacing / 2
                    verticalCenter: parent.verticalCenter
                }

                IconImage {
                    implicitSize: 28
                    source: Quickshell.iconPath(delegate.modelData.icon, "application-x-executable")
                }

                Text {
                    text: delegate.modelData.name
                    color: Config.foregroundColor
                    font.family: Config.font
                    font.pointSize: 15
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

            CustomColorBehavior on borderColor {}
        }
    }
}
