import "../components"
import "../services"
import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Layouts



RowLayout {
    spacing: 10
    Layout.fillWidth: true // fill width

   
    // IconButton{
    //     // icon: "󰂁"
    //     icon: "../assets/icons/battery/battery-level-70-charging-symbolic.svg" 
    //     iconColor: "#dedddf"
    //     autoWidth: true
    //     label: "70%"
    //     onClicked: console.log("battery")
    // }


    IconButton {
        icon: "../assets/icons/battery/battery-level-70-charging-symbolic.svg"
        iconColor: "#dedddf"
        autoWidth:false
        customWidth: 75
        label: BatteryService.capacity + "%" 
        onClicked: console.log("Battery button clicked")
    }


    // Text {
    //         text: BatteryService.num
    //         color:"red"
    //         font.pixelSize: 20
    //     }

    Item {Layout.fillWidth: true} // fill the middle

    IconButton {
        // icon: "󱣵"
        icon: "../assets/icons/toprow/screenshooter-symbolic.svg"
        iconColor: "white"
        onClicked: console.log("Screenshot")
    }

    IconButton {
        // icon: ""
        icon: "../assets/icons/toprow/emblem-system-symbolic.svg"
        onClicked: console.log("Settings")
    }

    IconButton {
        // icon: ""
        icon: "../assets/icons/toprow/system-shutdown-symbolic.svg"
        onClicked: console.log("Power")
    }
}
