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
    implicitWidth: 480
    implicitHeight: 430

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
            spacing:14

            TopRow{}
            SettingSlider{}

            //first raw
            RowLayout{
                spacing:14
                QuickSettingButton{}
                QuickSettingButton{}
            }
            //second raw
            RowLayout{
                spacing:14
                QuickSettingButton{}
                QuickSettingButton{}
            }
            //third raw
            RowLayout{
                spacing:14
                QuickSettingButton{}
                QuickSettingButton{}
            }
        }

    }







/////////////////////////////////////////////////////////////////////////
// debugging text ///////////////////////////////////////////////////////
    Rectangle{
        anchors.fill:parent
        color:"transparent"
        ColumnLayout{
            anchors {
                left:parent.left
                bottom:parent.bottom
            }
            Text{
                text: BatteryService.state === "Discharging" ? "b:Dis"
                    : BatteryService.state === "Charging" ? "b:Char"
                    : "battery:"+BatteryService.state
                color:"red"
                font.pixelSize:22
            }
            Text{
                text:"audio:"+AudioService.volume
                color:"red"
                font.pixelSize:22
            }
            Text{
                text:"brightness:"+BrightnessService.brightness
                color:"red"
                font.pixelSize:22
            }
        }
    }

/////////////////////////////////////////////////////////////////////////





}
