import "../components"
import QtQuick
import Quickshell
import QtQuick.Layouts


RowLayout {
    spacing: 10
    Layout.fillWidth: true // fill width

    IconButton{
        icon: "󰂁"
        autoWidth: true
        label: "85%"
        onClicked: console.log("battery")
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
