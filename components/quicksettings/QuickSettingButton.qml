import QtQuick
import Quickshell
import QtQuick.Layouts

Rectangle{
    Layout.fillWidth: true
    Layout.preferredHeight: 70

    color: "#67A2EA"
    radius: 50
    // color: "red"

        // inside layout
        RowLayout{
            anchors.fill:parent
            spacing:3
            // status part of the pill
            Rectangle{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth: 16

                color: "#3584E4"
                // color: "transparent"
                topLeftRadius:50
                bottomLeftRadius:50

                Text{
                    anchors.centerIn:parent
                    text:"lol"
                }

                // status part of the pill inside layout
                RowLayout {
                    anchors.fill:parent
                    spacing:0
                    // icon
                    Rectangle{
                        Layout.fillHeight:true
                        Layout.fillWidth:true
                        color:"green"
                    }
                    ColumnLayout{
                        spacing:0
                        // name
                        Rectangle{
                            Layout.fillHeight:true
                            Layout.fillWidth:true
                            color:"yellow"
                        }
                        // status
                        Rectangle{
                            Layout.fillHeight:true
                            Layout.fillWidth:true
                            color:"pink"
                        }
                    }
                }
            }

            Rectangle{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth: 8

                color: "#5396E8"
                // color: "transparent"
                topRightRadius:50
                bottomRightRadius:50

                Image{
                    anchors.centerIn:parent
                    source:"../../assets/icons/navigation/go-next-symbolic.svg"
                    scale: 1.5
                }
            }
        }
}

