import "modules"
import Quickshell
import QtQuick
import QtQuick.Layouts

ShellRoot {
    PanelWindow {
        anchors {
            top: true
            left: true
            right: true
        }

        implicitHeight: 70
        color: "transparent"

        Rectangle {

            radius: 18
            color: "#111111"
            
            anchors {
                fill: parent
                leftMargin: 12
                rightMargin: 12
                topMargin: 8
                bottomMargin: 8
            }
            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 16
                anchors.rightMargin: 16
                // Workspaces {}
                // Clock {}
                // Network{}

                Workspaces {}

                Item {
                    width: 1
                    Layout.fillWidth: true
                }

                Clock {}

                Item {
                    width: 1
                    Layout.fillWidth: true
                }

                Network {}

                // Our three sections will go here
            }

        }
    }
}
