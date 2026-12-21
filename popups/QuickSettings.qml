import "../sections"
import QtQuick
import Quickshell
import QtQuick.Layouts





PopupWindow {
    id: rightSettingsPopup

    property Item anchorItem

    visible: false

    property Item anchorItem: rightSettingsButton

    anchor.adjustment: PopupAdjustment.None
    anchor.item: anchorItem

    anchor.edges: Edges.Bottom | Edges.Right
    anchor.gravity: Edges.Bottom | Edges.Left

    anchor.margins.top: 10

    implicitWidth: 380
    implicitHeight: 400

    color: "transparent"

    Rectangle {
        anchors.fill: parent
        radius: 18
        color: "red"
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
