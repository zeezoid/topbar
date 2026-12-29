// import "../../components/quicksettings"
import "../../services"
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
// import QtQuick.Controls
// import Quickshell


Item{
    anchors.fill:parent













/////////////////////////////////////////////////////////////////////////
// debugging text ///////////////////////////////////////////////////////

    ColumnLayout{
        anchors.centerIn:parent
        Text{
            text: BatteryService.state === "Discharging" ? "b:Dis"
                : BatteryService.state === "Charging" ? "b:Char"
                : "battery : "+BatteryService.state
            color:"red"
            font.pixelSize:22
        }
        Text{
            text:"audio : "+AudioService.volume
            color:"red"
            font.pixelSize:22
        }
        Text{
            text:"brightness : "+BrightnessService.brightness
            color:"red"
            font.pixelSize:22
        }
        Text {
            text:"AW : " + WorkspaceService.activeWorkspace
            color:"red"
            font.pixelSize:22
        }
        Text {
            text:"WC : " + WorkspaceService.workspaceCount
            color:"red"
            font.pixelSize:22
        }

/////////////////////////////////////////////////////////////////////////


}
}
