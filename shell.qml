import "modules"
import "sections"
import "popups"
import Quickshell
import QtQuick
import QtQuick.Layouts

ShellRoot {
    property bool controlsOpen: false
    PanelWindow {
        anchors {
            top: true
            left: true
            right: true
        }

        // implicitHeight: 70
        implicitHeight: 55 // height of the bar
        color: "transparent"

        QuickSettings {
            anchorItem: controls
            visible: controlsOpen // controls open the popup
        }
        
        // visible bar
        Rectangle { 
            radius: 18
            color: "#111111"
            opacity: 0.9
            
            anchors {
                fill: parent
                leftMargin: 12
                rightMargin: 12
                topMargin: 8
                bottomMargin: 8
            }
            // bar content
            RowLayout {
                anchors.fill: parent

                Item {width: 4}
                // Workspaces {}
                Left{}
                Item {width: 1 ; Layout.fillWidth: true } //space
                Clock {}
                Item {width: 1 ; Layout.fillWidth: true } //space
                Item {
                    anchors.leftMargin: 16
                    anchors.rightMargin: 16
                    implicitWidth: controls.implicitWidth
                    implicitHeight: controls.implicitHeight
                    Layout.alignment: Qt.AlignVCenter
                    
                    RowLayout {
                        anchors.fill: parent
                        id: controls
                        spacing: 12
                        anchors.leftMargin: 16
                        anchors.rightMargin: 16

                        Network {}
                        Audio {}
                        Battery {}
                        Item {width: 20} //space
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: controlsOpen = !controlsOpen
                    }
                }

                }
            }

        }
    }


