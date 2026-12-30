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

            //first raw
            RowLayout{
                spacing:8
                QuickSettingButton{
                    icon: "../../assets/icons/network/network-wireless-signal-excellent-symbolic.svg"
                }
                QuickSettingButton{}
            }
            //second raw
            RowLayout{
                spacing:8
                QuickSettingButton{}
                QuickSettingButton{
                    isActive:false
                }
            }
            //third raw
            RowLayout{
                spacing:8
                QuickSettingButton{}
                QuickSettingButton{
                    isActive:false
                    nextButton:false
                }
            }
        }

    }






}
