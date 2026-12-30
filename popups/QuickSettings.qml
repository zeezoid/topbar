// import "../sections"
import "../services"
import "../components/quicksettings"
import QtQuick
import Quickshell
import QtQuick.Layouts


PopupWindow {
    id: popup
    property Item anchorItem

    anchor.item: anchorItem
    anchor.edges: Edges.Bottom | Edges.Right
    anchor.gravity: Edges.Bottom | Edges.Right
    // invisible rectangle
    // implicitWidth: 480
    implicitWidth: 480
    implicitHeight: 430

    grabFocus: true // doesnt remove click/hover effect tho



////////////////////////////////////////////////////////////////////////////////////////////// 
    onVisibleChanged: {
        if (!visible) {
            // Reset any hover states associated with the popup
            rightSettingsButton.isSelected = !rightSettingsButton.isSelected    // set the isSelected to false (in Right)
        }
    }
////////////////////////////////////////////////////////////////////////////////////////////// 



    anchor.margins {
        // right:10
        top: 47
    }


    color: "transparent"
    // color: "red" // for testing


 
    // visible rectangle
    Rectangle {
        anchors.fill: parent
        radius: 45
        // color: Qt.rgba(0.1, 0.1, 0.1, 0.8) // tint glass
        // color: "#1C1C1C" // black general 
        // color: "#33151515" // glass
        color:"#36363A" // gnome

        // main Column
        ColumnLayout{
            anchors.fill:parent
            anchors.margins:30
            // spacing:14
            spacing:10

            TopRow{} // toprow
            SettingSlider{} // audio-brightness sliders

            // //first raw
            // RowLayout{
            //     spacing:8
            //     QuickSettingButton{
            //         icon: "../../assets/icons/network/network-wireless-signal-excellent-symbolic.svg"
            //         name:"Wi-Fi"
            //         details:"home router 01"
            //     }
            //     QuickSettingButton{}
            // }
            // //second raw
            // RowLayout{
            //     spacing:8
            //     QuickSettingButton{}
            //     QuickSettingButton{
            //         isActive:false
            //     }
            // }
            // //third raw
            // RowLayout{
            //     spacing:8
            //     QuickSettingButton{}
            //     QuickSettingButton{
            //         isActive:false
            //         nextButton:false
            //     }
            // }









// FIRST ROW — Active buttons
RowLayout {
    spacing: 8

    QuickSettingButton {
        icon: "../../assets/icons/test/preview.svg"
        name: "Wi-Fi"
        details: "Home router 01"
        isActive: true
        nextButton: true
    }

    QuickSettingButton {
        icon: "../../assets/icons/test/preview.svg"
        name: "Bluetooth"
        details: "Airpods"
        isActive: true
        nextButton: true
    }
}

// SECOND ROW — Active and inactive
RowLayout {
    spacing: 8

    QuickSettingButton {
        icon: "../../assets/icons/test/preview.svg"
        name: "Airplane Mode"
        details: "Disabled"
        isActive: false
        nextButton: false
    }

    QuickSettingButton {
        icon: "../../assets/icons/test/preview.svg"
        name: "Night Light"
        details: "Enabled"
        isActive: true
        nextButton: false
    }
}

// THIRD ROW — No next button
RowLayout {
    spacing: 8

    QuickSettingButton {
        icon: "../../assets/icons/test/preview.svg"
        name: "Dark Mode"
        details: "System appearance"
        isActive: true
        nextButton: false
    }

    QuickSettingButton {
        icon: "../../assets/icons/test/preview.svg"
        name: "Do Not Disturb"
        details: "Notifications muted"
        isActive: false
        nextButton: false
    }
}
























        }

    }






}
