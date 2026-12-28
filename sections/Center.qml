import "../modules"
import "../popups"
import QtQuick
// import QtQuick.Layouts
// import Quickshell


Rectangle {
    id: dateTimeButton
    radius: 18
    implicitWidth: row.implicitWidth + 22
    implicitHeight: row.implicitHeight + 5 // hover effect to stay within the topbar
    property bool isSelected: false

    color: (hoverHandler.hovered || isSelected)
        ? "#4D4B4A"
        : "transparent"

    HoverHandler {
        id: hoverHandler
        onHoveredChanged: {
            console.log("Center Hover:", hovered)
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
            console.log("Date Time Clicked")
            dateTimeButton.isSelected = !dateTimeButton.isSelected
        }
    }


    // content item
    Row {
        id: row
        anchors.centerIn: parent
        spacing: 12
        Clock{}
    }

    // QuickSettings popup
    NotifyCalander {
        id: calender
        anchorItem: dateTimeButton
        visible: dateTimeButton.isSelected 
    }

   }


