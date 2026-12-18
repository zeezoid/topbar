import QtQuick
import Quickshell
import QtQuick.Layouts


// the row on the top of the pop up above the button
// RowLayout {
//     spacing: 10
//     Layout.fillWidth: true // fill width
//
//     // left
//     // battery
//     Rectangle{
//         Layout.preferredHeight:30 ; radius:50; width:75; color: 'gray'; opacity: 0.9
//
//         RowLayout{
//         Item {width: 4} // padding
//         Text{ text: "󰂁 ";color:'white'; font.pixelSize: 22} // icon
//         Text{ text: "80%";color:'white'; font.pixelSize: 16} // percentage
//
//     }}
//
//     Item {Layout.fillWidth: true} // fill the middle
    
    // right
    // RowLayout{
    //     spacing: 10
    //
    //     // screenshot
    //     Rectangle{
    //     Layout.preferredHeight:30 ; radius:50; width:30; color: 'gray'; opacity: 0.9
    //     Text{ text: "󱣵 ";color:'white'; font.pixelSize: 22; leftPadding:6;} // icon
    //     } // padding
    //
    //     // settings
    //     Rectangle{
    //     Layout.preferredHeight:30 ; radius:50; width:30; color: 'gray'; opacity: 0.9
    //     Text{ text: " ";color:'white'; font.pixelSize: 22; leftPadding:6;} // icon
    //     } // padding
    //
    //
    //     Rectangle{
    //     Layout.preferredHeight:30 ; radius:50; width:30; color: 'gray'; opacity: 0.9
    //     Text{ text: " ";color:'white'; font.pixelSize: 22; leftPadding:6;} // icon
    //     } // padding
    //
    // }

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
        icon: "󱣵"
        onClicked: console.log("Screenshot")
    }

    IconButton {
        icon: ""
        onClicked: console.log("Settings")
    }

    IconButton {
        icon: ""
        iconColor: "#FF7777"
        onClicked: console.log("Power")
    }
}


    // }




    // Rectangle{Layout.fillWidth:true ; Layout.preferredHeight:20 ; color: 'transparent'; }
    // Rectangle{Layout.fillWidth:true ; Layout.preferredHeight:20 ; color: 'transparent'; }


