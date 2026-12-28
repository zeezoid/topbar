// import "modules"
// import "popups"
import "sections"
import Quickshell
import QtQuick
// import QtQuick.Layouts

ShellRoot {
    property bool controlsOpen: false

    PanelWindow {
    // Window {
        // implicitHeight: 50
        // color: "red"
        implicitHeight: 40
        color: "transparent"
        anchors {top: true; left: true; right: true}

        
        // visible bar
        Rectangle { 

            radius: 18
            // opacity: 0.9
            // color: "#111111"
            color: "#1C1C1C" // black general 
            
            anchors {
                fill: parent
                leftMargin: 12
                rightMargin: 12
                topMargin: 5
                // bottomMargin: 5
                bottomMargin: 0 // just kept the gap that hyprland gives
            }

            Item {
                anchors.fill: parent

                anchors {
                    fill: parent
                    leftMargin: 16
                    rightMargin: 16
                    topMargin: 12
                    bottomMargin: 12
                }

                // sections
                Left {
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                }
                Center {
                    anchors.centerIn: parent
                }
                Right {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                }
            }



            }

        }
    }


