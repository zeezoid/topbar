import "../sections"
import "../services"
import "../components"
import QtQuick
import Quickshell
import QtQuick.Layouts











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
        top: 45
    }


    color: "transparent"
    // color: "red" // for testing


 
    // visible rectangle
    Rectangle {
        anchors.fill:parent
        radius:50
        // color: Qt.rgba(0.1, 0.1, 0.1, 0.8) // tint glass
        // color: "#1C1C1C" // black general 
        color: "#33151515" // glass
    }
}
