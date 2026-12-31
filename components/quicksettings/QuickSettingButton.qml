import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
// import Quickshell

Item {
    id: root
    Layout.fillWidth: true
    // implicitWidth: 230
    implicitHeight: 58

    // assigning variables
    property string icon : "../../assets/icons/test/preview.svg"  // main icon of the button
    property string name : "NAME"  // name of the button
    property string details : "setting details"  // details
    // property string pillColor : "#3584E4"  // color of the pill when isActive 
    property bool isActive : true  // button state on-off (effects color)
    property bool nextButton : true  // visibility of the nextButton
    property bool noDetails : false  // visibility of the details
    property string pillColor : "Red"  // color of the pill when isActive 



////////////// Background pill ////////////////////
    Rectangle {
        id: pill
        anchors.fill: parent
        radius: 50

        color: isActive ? "#67A2EA" // underneath color for the seperating strip
             : "#68686B"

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

/////////// Left side of the pill //////////////////
            Rectangle{
                Layout.fillWidth:true
                Layout.fillHeight:true
                implicitWidth: nextButton ? 7
                             : null
                // Layout.preferredWidth: 16

                topLeftRadius:50
                bottomLeftRadius:50
                color: isActive ? pillColor // bluish color if active else gray
                     : "#48484B"
                // color: "transparent"

                // TODO fix the hover
                // HoverHandler {
                //     id: hoverHandler
                //     onHoveredChanged: {
                //         console.log("Button Hover:", hovered)
                //         }
                //     }
                // color : hoverHandler.hovered ? "red"
                //       : "blue"


            // Icon, Name, Details layout
                RowLayout {
                    anchors.fill:parent
                    spacing:0

                    // icon
                    Rectangle{
                        Layout.fillHeight:true
                        Layout.fillWidth:true
                        implicitWidth: nextButton ? 3
                                     : 2
                        color:"transparent"
                        // color:"green"

                        // image svg
                        Image {
                            anchors.centerIn:parent
                            source: icon
                            width: 24
                            height: 24
                            visible:true
                        }
                    }
                // layout for the name and the details
                    ColumnLayout{
                        spacing:0
                        implicitWidth: nextButton ? 4
                                     : 7

                        // name 
                        Rectangle{
                            Layout.fillHeight:true
                            Layout.fillWidth:true
                            implicitWidth:6
                            color:"transparent"
                            // color:"yellow"

                            Text{
                                anchors.left:parent.left
                                anchors.bottom: !noDetails ? parent.bottom
                                              : undefined

                                anchors.verticalCenter: noDetails ? parent.verticalCenter
                                                      : undefined
                                text: name

                                color:"white"
                                font.pixelSize:20
                                font.bold:true
                            }
                        }

                        // details
                        Rectangle{
                            Layout.fillHeight:true
                            Layout.fillWidth:true
                            implicitWidth:5
                            color:"transparent"
                            visible: !noDetails
                            // color:"pink"

                            Text{
                                anchors.left:parent.left
                                anchors.top:parent.top
                                text: details
                                color:"white"
                                font.pixelSize:14

                                elide: Text.ElideRight
                                wrapMode: Text.NoWrap
                                width: parent.width
                            }
                        }
                    }
                }
            }


/////////// Right side of the pill //////////////////

        // go next button
            Rectangle{
                Layout.fillWidth:true
                Layout.fillHeight:true

                implicitWidth:2
                topRightRadius:50
                bottomRightRadius:50

                visible : nextButton


                // color: "#5396E8"
                // color: "transparent"
                color: isActive ? "#5396E8"
                     : "#5A5A5E"

                Image{
                    anchors.centerIn:parent
                    source:"../../assets/icons/navigation/go-next-symbolic.svg"
                    scale: 1.5
                }
            }
        }
    }


//////////////////////////////////////////////////////////////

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







        // test with these for hover effects
        // HoverHandler {
        //     id: hoverHandler
        //     onHoveredChanged: {
        //         console.log("Button Hover:", hovered)
        //         }
        //     }
        // color : hoverHandler.hovered ? "red"
        //       : "blue"
