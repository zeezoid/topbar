import "../../services"
import QtQuick
import QtQuick.Layouts
// import Quickshell
// import Quickshell.Io



RowLayout {
    spacing: 10
    Layout.fillWidth: true // fill width

    IconButton {
        icon: "../"+BatteryService.icon 
        iconColor: "#dedddf"
        autoWidth:false
        customWidth: 75
        label: BatteryService.capacity + "%" 
        onClicked: console.log("Battery button clicked")
    }


    Item {Layout.fillWidth: true} // fill the middle

    IconButton {
        icon: "../../assets/icons/toprow/screenshooter-symbolic.svg"
        iconColor: "white"
        onClicked: console.log("Screenshot")
    }

    IconButton {
        icon: "../../assets/icons/toprow/emblem-system-symbolic.svg"
        onClicked: console.log("Settings")
    }

    IconButton {
        icon: "../../assets/icons/toprow/system-shutdown-symbolic.svg"
        onClicked: console.log("Power")
    }
}
