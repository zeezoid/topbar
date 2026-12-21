
import "../modules"
import QtQuick

Rectangle {
    id: container
    // color: "red"
    radius: 18
    color: hoverHandler.hovered ? "gray" : "transparent"

    Behavior on color {
        ColorAnimation {
            duration: 100
            easing.type: Easing.InOutQuad
        }
    }

    implicitWidth: row.implicitWidth + 20
    implicitHeight: row.implicitHeight + 2

    HoverHandler {
        id: hoverHandler
        onHoveredChanged: {
            console.log("Hover:", hovered)
            }
        }

        


    // content row
    Row {
        id: row
        anchors.centerIn: parent
        spacing: 12

        Network {}
        Audio {}
    }

   }

