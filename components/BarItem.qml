import QtQuick
import qs.io

Item {
    id: root

    property string text: ""
    property string icon: ""
    property string iconColor: Config.accentColor
    property int spacing: Config.spacing / 4
    property int iconSize: 15
    property int iconWeight: 500
    property int acceptedButtons: Qt.LeftButton
    property bool focusable: false

    signal clicked(int button)

    focus: true
    implicitWidth: parent.width - 4 * spacing
    implicitHeight: content.implicitHeight
    anchors.horizontalCenter: parent.horizontalCenter

    Squircle {
        id: background

        color: hover.hovered || root.activeFocus ? Color.transparent(Config.foregroundColor, 0.4) : Color.transparent(Config.foregroundColor, 0)
        radius: Config.borderRadius - root.spacing
        anchors {
            fill: parent
            margins: -root.spacing
        }

        CustomColorBehavior on color {}
    }

    Column {
        id: content

        anchors.horizontalCenter: parent.horizontalCenter

        MaterialIcon {
            icon: root.icon
            color: root.iconColor
            weight: root.iconWeight
            font.pointSize: root.iconSize
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: root.text
            color: Config.foregroundColor
            font.family: Config.font
            font.weight: Font.Medium
            font.pointSize: 13
            horizontalAlignment: Text.AlignHCenter
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    TapHandler {
        margin: root.spacing
        onTapped: (_, button) => root.clicked(button)
        acceptedButtons: root.acceptedButtons
    }

    HoverHandler {
        id: hover

        margin: root.spacing
        onHoveredChanged: {
            if (root.focusable && hovered)
                root.forceActiveFocus();
        }
    }
}
