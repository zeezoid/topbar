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

    implicitWidth: 320
    implicitHeight: 400

    anchor.margins {
        right:10
        top: 45
    }
    color: "Red"


    Rectangle {
        anchors.fill: parent
        radius: 18
        color: "pink"
        // color: "#222222"
        // opacity: 0.98

        // animation
        scale: popup.visible ? 1.0 : 0.95
        opacity: popup.visible ? 1.0 : 0.0

        Behavior on scale {
            NumberAnimation {
                duration: 160
                easing.type: Easing.OutCubic
            }
        }

        Behavior on opacity {
            NumberAnimation {
                duration: 160
            }
        }


    }
}





















// PopupWindow {
//     id: quicksettingsPopup
//     // property Item anchorItem
//     property Item anchorItem: rightSettingsButton
//     visible: false
//
//     anchor.item: anchorItem
//     anchor.adjustment: PopupAdjustment.None
//
//
//     anchor.edges: Edges.Top | Edges.Right
//     anchor.gravity: Edges.Bottom | Edges.Right
//
//
//
//     // anchor.adjustment: PopupAdjustment.None
//     // anchor.item: anchorItem
//     // anchor.edges: Edges.Bottom | Edges.Right
//     // anchor.gravity: Edges.Bottom | Edges.Left
//     // anchor.margins {top: 40}
//
//     // popup rectangle
//     implicitWidth: 380
//     implicitHeight: 400
//
//     color: "transparent"
//     // color: "red" // for testing
//
//     Rectangle {
//         anchors.fill: parent
//         radius: 45
//         color: "#222222"
//         opacity: 0.98
//
//
//         // main display column
//         ColumnLayout {
//         anchors.fill: parent
//         anchors.margins: 30
//         spacing: 14
//
//         // top level raw
//         TopRow{}
//         RowLayout {
//             spacing: 10
//
//             Rectangle {
//                 Layout.fillWidth: true
//                 Layout.preferredHeight: 80
//                 radius: 12
//                 color: "#444444"
//
//                 ColumnLayout {
//                     anchors.fill: parent
//                     anchors.margins: 12
//                     spacing: 6
//                     Text {
//                         text: "󰖩 "
//                         color: "white"
//                         font.pixelSize: 22
//                     }
//                     Text {
//                         text: "Wi-Fi"
//                         color: "white"
//                         font.pixelSize: 14
//                         font.bold: true
//                     }
//                     Text {
//                         text: "Connected"
//                         color: "#aaaaaa"
//                         font.pixelSize: 11
//                     }
//                 }
//             }
//
//             Rectangle {
//                 Layout.fillWidth: true
//                 Layout.preferredHeight: 80
//                 radius: 12
//                 color: "#444444"
//             }
//         }
//         // second raw
//         RowLayout {
//             spacing: 10
//
//             Rectangle {
//                 Layout.fillWidth: true
//                 Layout.preferredHeight: 80
//                 radius: 12
//                 color: "#444444"
//             }
//
//             Rectangle {
//                 Layout.fillWidth: true
//                 Layout.preferredHeight: 80
//                 radius: 12
//                 color: "#444444"
//             }
//         }
//         // third raw
//         RowLayout {
//             spacing: 10
//
//             Rectangle {
//                 Layout.fillWidth: true
//                 Layout.preferredHeight: 80
//                 radius: 12
//                 color: "#444444"
//             }
//
//             Rectangle {
//                 Layout.fillWidth: true
//                 Layout.preferredHeight: 80
//                 radius: 12
//                 color: "#444444"
//             }
//         }
//
//
//     Text {
//         text: "Quick Settings"
//         color: "#ffffff"
//         font.pixelSize: 18
//         font.bold: true
//     }
// }
// }
// }
