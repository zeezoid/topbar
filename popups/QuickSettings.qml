import "../sections"
import "../components"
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
    
    color: "transparent"
    // color: "red" // for testing
    
    anchor.margins {
        right:10
        top: 45
    }
 
    // visible rectangle
    Rectangle {
        anchors.fill: parent
        radius: 45
        color: "#1C1C1C"
        // color: "#000000"
        // color: "#1e1e1e"
        // color:"Green"
        // color:"Blue"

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
}
