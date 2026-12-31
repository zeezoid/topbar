import "../modules"
import QtQuick

Rectangle {
    id: leftWorkspace
    radius: 18
    implicitWidth: row.implicitWidth + 22
    implicitHeight: row.implicitHeight + 12
    

////////// style ///////////////////
    HoverHandler {
        id: hoverHandler
        onHoveredChanged:{
            console.log("wp hover", hovered)
        }
    }
    Behavior on color {
            ColorAnimation {
                duration: 100
                easing.type: Easing.InOutQuad
            }
        }
    color: (hoverHandler.hovered) ? "#4D4B4A"
         : "transparent"
         // : "red"

    // workspaces
    Row {
        id:row
        anchors.centerIn:parent
        Workspaces{}
    }

}
