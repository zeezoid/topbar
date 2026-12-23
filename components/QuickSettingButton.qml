import QtQuick
import Quickshell
import QtQuick.Layouts

Rectangle{
    Layout.fillWidth: true
    Layout.preferredHeight: 70
    radius: 50
    color: "#67A2EA"
    // color: "red"

        RowLayout{
            anchors.fill:parent
            spacing:2
            Rectangle{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth: 16

                color: "#3584E4"
                // color: "transparent"
                topLeftRadius:50
                bottomLeftRadius:50
            }

            Rectangle{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth: 8

                color: "#5396E8"
                // color: "transparent"
                topRightRadius:50
                bottomRightRadius:50
            }
        }
}

