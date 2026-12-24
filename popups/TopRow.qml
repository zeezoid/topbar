import "../components"
import "../services"
import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Layouts



RowLayout {
    spacing: 10
    Layout.fillWidth: true // fill width

    IconButton {
        icon: BatteryService.icon 
        iconColor: "#dedddf"
        autoWidth:false
        customWidth: 75
        label: BatteryService.capacity + "%" 
        onClicked: console.log("Battery button clicked")
    }

    /////////////////////////////////////////////////////////////////////////
    // debugging text
    Text{
        text: BatteryService.state === "Discharging" ? "b:Dis"
            : BatteryService.state === "Charging" ? "b:Char"
            : "b:"+BatteryService.state
        color:"red"
        font.pixelSize:22
    }
    Text{
        text:"a:"+AudioService.volume
        color:"red"
        font.pixelSize:22

    }
    /////////////////////////////////////////////////////////////////////////

    Item {Layout.fillWidth: true} // fill the middle

    IconButton {
        icon: "../assets/icons/toprow/screenshooter-symbolic.svg"
        iconColor: "white"
        onClicked: console.log("Screenshot")
    }

    IconButton {
        icon: "../assets/icons/toprow/emblem-system-symbolic.svg"
        onClicked: console.log("Settings")
    }

    IconButton {
        icon: "../assets/icons/toprow/system-shutdown-symbolic.svg"
        onClicked: console.log("Power")
    }
}
