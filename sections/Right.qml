import "../modules"
import "../popups"
import QtQuick

Rectangle {
    id: rightSettingsButton
    radius: 18
    implicitWidth: row.implicitWidth + 22
    implicitHeight: row.implicitHeight + 8
    property bool isSelected: false

////// style ////////////
    color: (hoverHandler.hovered && !isSelected)? "#3B3938"
         : (isSelected && hoverHandler.hovered) ? "#4D4B4A"
         : (isSelected && !hoverHandler.hovered) ? "#4D4B4A"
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
            console.log("Right Section Clicked")
            rightSettingsButton.isSelected = !rightSettingsButton.isSelected
        }
    }


/////// content row ///////////
    Row {
        id: row
        anchors.centerIn: parent
        spacing: 12
        Network {}
        Audio {}
        Battery{}
    }

    // QuickSettings popup
    QuickSettings {
        id: quickSettings
        anchorItem: rightSettingsButton
        visible: rightSettingsButton.isSelected
    }
}


