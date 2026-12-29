// import "../../components/quicksettings"
pragma Singleton
// import "../../services"
import QtQuick
// import QtQuick.Layouts
import Quickshell.Hyprland
// import QtQuick.Controls
// import Quickshell


Item {
    id:root
    property int activeWorkspace : Hyprland.focusedWorkspace?.id ?? -1
    property int workspaceCount : Hyprland.workspaces.values.length 
}


