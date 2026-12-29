import QtQuick
import Quickshell
import QtQuick.Layouts
import QtQuick.Effects

Item {
    id: root



    // assigning variables
    property string icon : ""
    property string onClick : ""
    property string pillColor : "#3584E4"
    property bool filled : false



    Layout.fillWidth: true
    implicitHeight: 60

////////////// Background pill//////////////////////
    Rectangle {
        id: pill
        anchors.fill: parent

        color: "#67A2EA"
        radius: 50
    }

///////////////// Pill content  ///////////////////
    Item {
        id: pillContent
        anchors.fill: pill

        visible: false
        layer.enabled: true

        RowLayout {
            anchors.fill: parent
            spacing: 1

        ///////// status part of the pill
            Rectangle{
                Layout.fillWidth:true
                Layout.fillHeight:true
                // Layout.preferredWidth: 16
                implicitWidth:7

                // color: "#3584E4"
                color: pillColor
                // color: "transparent"
                topLeftRadius:50
                bottomLeftRadius:50

                // Text{
                //     anchors.centerIn:parent
                //     text:"lol"
                // }

                // status part of the pill inside layout
                RowLayout {
                    anchors.fill:parent
                    spacing:0
                    // icon
                    Rectangle{
                        Layout.fillHeight:true
                        Layout.fillWidth:true
                        implicitWidth:3
                        // opacity:0.5
                        // color:"green"
                        color:"transparent"

                        // image svg
                        Image {
                            anchors.centerIn:parent
                            source: "../../assets/icons/network/network-wireless-signal-excellent-symbolic.svg"
                            width: 25
                            height: 25
                            visible:true
                        }

                    }
                    ColumnLayout{
                        spacing:0
                        implicitWidth:4
                        // name
                        Rectangle{
                            Layout.fillHeight:true
                            Layout.fillWidth:true
                            implicitWidth:6
                            // color:"yellow"
                            color:"transparent"
                            // opacity:0.5

                            // tag
                            Text{
                                anchors.left:parent.left
                                anchors.bottom:parent.bottom
                                text:"Wi-Fi"
                                color:"white"
                                font.pixelSize:22
                            }
                        }
                        // status
                        Rectangle{
                            Layout.fillHeight:true
                            Layout.fillWidth:true
                            implicitWidth:5
                            // color:"pink"
                            // opacity:0.5
                            color:"transparent"

                            // name of it
                            Text{
                                anchors.left:parent.left
                                anchors.top:parent.top
                                text:"Home 004"
                                color:"white"
                                font.pixelSize:15
                            }
                        }
                    }
                }
            }


//////////////////////////////////////////////////////////////
       ///////////// go next part of the pill
            Rectangle{
                Layout.fillWidth:true
                Layout.fillHeight:true
                // Layout.preferredWidth: 8
                implicitWidth:2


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



//////////////////////////////////////////////////////////////
        }
    }

    // Dedicated mask
    Rectangle {
        id: pillMask
        anchors.fill: pill

        radius: pill.radius
        color: "white"

        visible: false
        layer.enabled: true
    }

    // Masked output
    MultiEffect {
        anchors.fill: pill

        source: pillContent
        maskSource: pillMask
        maskEnabled: true
    }
}
