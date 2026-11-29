import QtQuick

BarModule {
    id: root

    default property list<MultiModuleComponent> modules: []
    readonly property MultiModuleComponent activeModule: modules.find(module => module.condition) ?? modules[0] ?? null

    implicitWidth: content.implicitWidth

    padding: current.item.padding
    leftMargin: current.item.leftMargin
    borderRadius: current.item.borderRadius
    showWhenLocked: current.item.showWhenLocked
    adjustContentSpacing: current.item.adjustContentSpacing
    onScrolled: event => current.item.onScrolled(event)

    property ModuleLoader current: loader1
    property ModuleLoader next: loader2

    Item {
        id: content

        implicitWidth: root.current.implicitWidth
        implicitHeight: root.current.implicitHeight

        ModuleLoader {
            id: loader1
        }
        ModuleLoader {
            id: loader2
        }

        CustomNumberBehavior on implicitWidth {}
        CustomNumberBehavior on implicitHeight {}
    }

    Component.onCompleted: updateModule()
    onActiveModuleChanged: updateModule()
    function updateModule() {
        current.z = 1;
        current.scale = 0;
        current.opacity = 0;

        next.animateContentScale = root.activeModule.animateContentScale;
        next.sourceComponent = null;
        next.sourceComponent = root.activeModule.component;
        next.z = 2;
        next.scale = 1;
        next.opacity = 1;

        [current, next] = [next, current];
    }

    CustomNumberBehavior on x {}

    component ModuleLoader: Loader {
        id: loader

        property bool animateContentScale: true

        anchors.verticalCenter: parent.verticalCenter

        CustomNumberBehavior on scale {
            enabled: loader.animateContentScale
        }
        CustomNumberBehavior on opacity {}
    }
}
