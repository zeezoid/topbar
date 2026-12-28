// import "../sections"
// import "../services"
import "../components/calander"
import QtQuick
import Quickshell
import QtQuick.Layouts
// import QtQuick.Controls


PopupWindow {
    id: popup
    property Item anchorItem

    anchor.item: anchorItem
    anchor.edges: Edges.Bottom 
    anchor.gravity: Edges.Bottom

    // invisible rectangle
    implicitWidth: 800
    implicitHeight: 500

    anchor.margins {
        top: 50
    }

    color: "transparent"
    // color: "red" // for testing
 

///////// visible popup rectangle
    Rectangle {
        anchors.fill:parent
        radius:50

        // color: "#33151515" // glass
        // color:"#36363A" // gnome
        color:"#49494C" 



///////// main two vertical side panels
        RowLayout {
            anchors.fill:parent
            spacing:2
            Rectangle{
                Layout.fillHeight:true
                Layout.fillWidth:true
                topLeftRadius:50
                bottomLeftRadius:50
                implicitWidth:5
                color:"#36363A" // gnome

                Notification{}
            }
            Rectangle{
                Layout.fillHeight:true
                Layout.fillWidth:true

                topRightRadius:50
                bottomRightRadius:50
                implicitWidth:4
                color:"#36363A" // gnome

                Calander{}
            }
        }
    }
}

