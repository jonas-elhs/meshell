import QtQuick

BarModule {
    id: root

    default property list<MultiModuleComponent> modules: []
    readonly property MultiModuleComponent activeModule: modules.find(module => module.condition) ?? modules[0] ?? null
    property ModuleLoader nextLoader: loader2
    property ModuleLoader currentLoader: loader1

    implicitWidth: content.implicitWidth
    spacing: currentLoader.item.spacing
    onScrolled: event => currentLoader.item.onScrolled(event)
    leftMargin: currentLoader.item.leftMargin
    borderRadius: currentLoader.item.borderRadius
    adjustSpacing: currentLoader.item.adjustSpacing
    showWhenLocked: currentLoader.item.showWhenLocked

    Component.onCompleted: updateModule()
    onActiveModuleChanged: updateModule()
    function updateModule() {
        currentLoader.z = 1;
        currentLoader.scale = 0;
        currentLoader.opacity = 0;

        nextLoader.animateContent = root.activeModule.animateContent;
        nextLoader.sourceComponent = null;
        nextLoader.sourceComponent = root.activeModule.component;
        nextLoader.z = 2;
        nextLoader.scale = 1;
        nextLoader.opacity = 1;

        [currentLoader, nextLoader] = [nextLoader, currentLoader];
    }

    Item {
        id: content

        implicitWidth: root.currentLoader.implicitWidth
        implicitHeight: root.currentLoader.implicitHeight

        ModuleLoader {
            id: loader1
        }
        ModuleLoader {
            id: loader2
        }

        CustomNumberBehavior on implicitWidth {}
        CustomNumberBehavior on implicitHeight {}
    }

    CustomNumberBehavior on x {}

    component ModuleLoader: Loader {
        id: loader

        property bool animateContent: true

        anchors.verticalCenter: parent.verticalCenter

        CustomNumberBehavior on scale {
            enabled: loader.animateContent
        }
        CustomNumberBehavior on opacity {
            enabled: loader.animateContent
        }
    }
}
