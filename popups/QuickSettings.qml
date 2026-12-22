import "../sections"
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
    implicitWidth: 380
    implicitHeight: 400
    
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
        // color: "#000000"
        // color: "#1C1C1C"
        color: "#1e1e1e"
        // color:"Blue"
        // opacity: 0.98
        opacity: 1

        // main Column
        ColumnLayout{
            anchors.fill:parent
            anchors.margins:30
            spacing:14

            TopRow{}
            
            //first raw
            RowLayout{
                spacing:14
                Rectangle{
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    radius: 12
                    color: "Red"
                }
                Rectangle{
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    radius: 12
                    color: "Red"
                }
            }


            //second raw
            RowLayout{
                spacing:14
                Rectangle{
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    radius: 12
                    color: "Red"
                }
                Rectangle{
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    radius: 12
                    color: "Red"
                }
            }


            //third raw
            RowLayout{
                spacing:14
                Rectangle{
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    radius: 12
                    color: "Red"
                }
                Rectangle{
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    radius: 12
                    color: "Red"
                }
            }



        }

    }
}
