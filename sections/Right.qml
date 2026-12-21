
import "../modules"
import QtQuick

Rectangle {
    id: container

    // color: "red"
    radius: 18

    implicitWidth: row.implicitWidth + 20
    implicitHeight: row.implicitHeight + 2

    HoverHandler {
        id: hoverHandler
        onHoveredChanged: {
            console.log("Hover:", hovered)
            }
        }
        // states: [
        //     State {
        //         name: "hovered"
        //         when: hoverHandler.hovered
        //
        //         PropertyChanges {
        //             target: container
        //             color: "blue"
        //         }
        //     }
        // ]
        // transitions: [
        //     Transition {
        //         ColorAnimation {
        //             property: "color"
        //             duration: 100
        //             easing.type: Easing.InOutQuad
        //         }
        //     }
        // ]

        color: hoverHandler.hovered ? "gray" : "transparent"

        Behavior on color {
            ColorAnimation {
                duration: 100
                easing.type: Easing.InOutQuad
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

