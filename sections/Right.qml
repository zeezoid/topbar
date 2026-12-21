import "../modules"
import QtQuick

// Row {
//     spacing: 12
//     Network{}
//     Audio{}
// }

Rectangle {
    id: container
    color: mouseArea.containsMouse ? "blue" : "red"
    radius: 18

    implicitWidth: row.implicitWidth + 20
    implicitHeight: row.implicitHeight + 2



    Row {
        id: row
        anchors.centerIn: parent
        spacing: 12

        Network {}
        Audio {}
    }

    HoverHandler {
        id: mouseArea
    }

    Behavior on color {
        ColorAnimation {
            duration: 150
        }
    }
}
