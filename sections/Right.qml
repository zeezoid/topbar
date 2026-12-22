import "../modules"
import "../popups"
import QtQuick

Rectangle {
    id: rightSettingsButton
    radius: 18
    implicitWidth: row.implicitWidth + 20
    implicitHeight: row.implicitHeight + 2
    property bool isSelected: false

    // color: hoverHandler.hovered ? "gray" : "transparent"
    color: (hoverHandler.hovered || isSelected)
        // ? "gray"
        ? "#4D4B4A"
        : "transparent"

    HoverHandler {
        id: hoverHandler
        onHoveredChanged: {
            console.log("Right Hover:", hovered)
            }
        }
    Behavior on color {
            ColorAnimation {
                duration: 100
                easing.type: Easing.InOutQuad
            }
        }
    TapHandler {
        onTapped: {
            console.log("Right Clicked")
            rightSettingsButton.isSelected = !rightSettingsButton.isSelected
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

    // QuickSettings popup
    QuickSettings {
        id: quickSettings
        anchorItem: rightSettingsButton
        visible: rightSettingsButton.isSelected
    }

   }


