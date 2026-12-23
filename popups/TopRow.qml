import "../components"
import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Layouts



/////////////////////////////////////////////
// Item {
//     width: 100
//     height: 40
//
//     FileView {
//         id: batteryFile
//         path: "/sys/class/power_supply/BAT0/capacity"
//     }
//
//     // Text {
//     //     anchors.centerIn: parent
//     //     text: batteryFile.text().trim() + "%"
//     //     color: "white"
//     // }
// }
/////////////////////////////////////////////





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



    FileView {
        id: batteryFile
        path: "/sys/class/power_supply/BAT0/capacity"
    }

    IconButton {
        icon: "../assets/icons/battery/battery-level-70-charging-symbolic.svg"
        iconColor: "#dedddf"
        autoWidth:false
        customWidth: 75
        // label: " " + batteryFile.text().trim() + "% "
        label:  batteryFile.text().trim() + "%"
        onClicked: console.log("battery:", batteryFile.text())
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: batteryFile.reload()
    }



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
