import QtQuick
import qs.io
import qs.components

FocusScope {
    id: root

    default property alias contentData: content.data
    property int spacing: Config.spacing / 2
    property int leftMargin: 0
    property int borderRadius: Config.borderRadius
    property bool styled: true
    property bool adjustSpacing: true
    property bool showWhenLocked: false

    signal scrolled(event: WheelEvent)

    x: root.leftMargin
    opacity: ShellState.locked && !showWhenLocked ? 0 : 1
    implicitWidth: ShellState.barWidth
    implicitHeight: content.implicitHeight

    Squircle {
        id: background

        color: root.styled ? Color.transparent(Config.backgroundColor, 0.01) : "transparent"
        radius: root.borderRadius
        borderWidth: root.styled ? Config.borderWidth : 0
        borderColor: hover.hovered || root.activeFocus ? Config.accentColor : Config.inactiveColor
        anchors.fill: parent

        CustomColorBehavior on borderColor {}
    }

    Column {
        id: content

        width: parent.width
        spacing: root.spacing + (root.adjustSpacing ? root.spacing / 2 - Config.borderWidth : 0)
        topPadding: root.styled ? root.spacing : 0
        bottomPadding: root.styled ? root.spacing : 0
    }

    HoverHandler {
        id: hover
    }

    WheelHandler {
        onWheel: event => root.scrolled(event)
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
    }

    CustomNumberBehavior on opacity {}
}
