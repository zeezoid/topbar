// import "../../components/quicksettings"
// import "../../services"
pragma Singleton
import QtQuick
// import Quickshell.Hyprland
// import QtQuick.Layouts
// import QtQuick.Controls
// import Quickshell


Item {
    id:root
    property int activeWorkspace : Hyprland.focusedWorkspace?.id ?? -1
    property int workspaceCount : Hyprland.workspaces.values.length 

}


