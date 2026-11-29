pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Wayland
import Quickshell.Services.Pam
import qs.io
import qs.components

Item {
    id: root

    property bool authenticating: false
    property string input: ""

    onInputChanged: {
        while (inputDotModel.count < input.length)
            inputDotModel.append({});

        while (inputDotModel.count > input.length)
            inputDotModel.remove(inputDotModel.count - 1);
    }
    ListModel {
        id: inputDotModel
    }

    PamContext {
        id: pam

        onCompleted: result => {
            root.input = "";
            root.authenticating = false;

            if (result == PamResult.Success) {
                ShellState.locked = false;
                return;
            }
        }

        onPamMessage: {
            if (this.responseRequired) {
                this.respond(root.input);
            }
        }
    }

    WlSessionLock {
        id: lock

        locked: ShellState.locked

        WlSessionLockSurface {
            color: "transparent"

            Item {
                focus: true
                anchors.fill: parent

                Keys.onPressed: event => {
                    const key = event.key;

                    if (root.authenticating)
                        return;

                    if (key === Qt.Key_Enter || key === Qt.Key_Return) {
                        root.authenticating = true;
                        pam.start();
                    } else if (key === Qt.Key_Escape)
                        root.input = "";
                    else if (key === Qt.Key_Backspace) {
                        if (event.modifiers & Qt.ControlModifier)
                            root.input = "";
                        else if (inputDotModel.count > 0)
                            root.input = root.input.slice(0, -1);
                    } else if (!(event.modifiers & (Qt.ControlModifier | Qt.MetaModifier | Qt.AltModifier)) && /^[\x20-\x7E]$/.test(event.text))
                        root.input += event.text;

                    event.accepted = true;
                }

                HoverHandler {
                    cursorShape: Qt.BlankCursor
                }

                Text {
                    text: Qt.formatDateTime(CurrentTime.date, "hh:mm")
                    color: Config.foregroundColor
                    font.family: Config.font
                    font.weight: Font.Bold
                    font.pointSize: 300
                    anchors.centerIn: parent
                }

                Rectangle {
                    color: Config.backgroundColor
                    width: Math.max(dots.width, 10) + 2 * 20
                    height: 8 + 2 * 15
                    radius: width / 2
                    anchors {
                        bottom: parent.bottom
                        bottomMargin: 200
                        horizontalCenter: parent.horizontalCenter
                    }

                    MaterialIcon {
                        icon: "lock"
                        color: Config.foregroundColor
                        weight: 600
                        opacity: root.input == "" ? 1 : 0
                        font.pointSize: 12
                        anchors.centerIn: parent

                        CustomNumberBehavior on opacity {}
                    }

                    ListView {
                        id: dots

                        model: inputDotModel
                        width: contentWidth
                        height: 8
                        spacing: 5
                        interactive: false
                        orientation: ListView.Horizontal
                        anchors.centerIn: parent

                        delegate: Rectangle {
                            color: Config.foregroundColor
                            scale: 0
                            width: 8
                            height: width
                            radius: width / 2
                            opacity: 0

                            Component.onCompleted: {
                                scale = 1;
                                opacity = 1;
                            }

                            CustomNumberBehavior on scale {}
                            CustomNumberBehavior on opacity {}
                        }

                        CustomNumberBehavior on width {}
                    }
                }
            }
        }
    }
}
