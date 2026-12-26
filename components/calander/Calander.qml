import "../../services"
// import "../../components/quicksettings"
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
// import Quickshell

Item{
    anchors.fill:parent
    Layout.rightMargin:5
    Layout.leftMargin:5

    Rectangle {
        anchors.fill:parent
        anchors.margins:20
        color:"transparent"



        ColumnLayout{ 
            spacing:0
            anchors.fill:parent

    ////////// Currrent Day Preview
            Rectangle{
                Layout.fillHeight:true
                Layout.fillWidth:true
                Layout.leftMargin:10

                implicitHeight:3
                topRightRadius:50
                id:previewRectangle

                // color:"red"
                color:"transparent"

                ColumnLayout{
                    spacing:0
                    // anchors.centerIn:parent
                    anchors.verticalCenter:previewRectangle.verticalCenter

                    Layout.fillWidth:true
                    Layout.fillHeight:true


                    implicitHeight:3

                    Text {
                        text:CalanderService.currentDayName
                        font.pixelSize:22
                        color:"#AFAEAD"
                    }
                    Text {
                        text:CalanderService.currentFullDay
                        font.pixelSize:30
                        color:"#E3E3E3"
                    }
                }
            }




    ////////  Month name Column
            RowLayout {
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.leftMargin:1
                Layout.rightMargin:1
                
                implicitHeight:1
                spacing:0
                
                Item{Layout.fillWidth:true}

                Text {
                    text:CalanderService.currentMonth
                    font.pixelSize:20
                    color:"white"
                }

                Item{Layout.fillWidth:true}

            }

    ////////// Day Names 
            DayOfWeekRow {
                Layout.fillWidth: true
                Layout.fillHeight:true
                Layout.bottomMargin:0.5
                implicitHeight:1    // ratio

                delegate: Text {
                    required property string shortName

                    text: shortName.charAt(0).toUpperCase() // single letter
                    color: "#AFAEAE"
                    font.pixelSize: 20

                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }

    ////////// Month Grid
            MonthGrid {
                Layout.fillHeight:true
                Layout.fillWidth:true

                implicitHeight:9 // ratio
                id: calendar

                property date selectedDate: new Date()

                locale: Qt.locale()

                onClicked: (date) => {
                    selectedDate = date
                }

                delegate:Text{
                    required property var model
                    // text configuration
                    Text {
                        anchors.centerIn: parent
                        text: model.day
                            // color: model.month === new Date().getMonth() ? "#DCDCDC"
                            color: model.month === CalanderService.currentMonthNum ? "#DCDCDC"
                                 : "#82807F"
                            font.pixelSize:20
                            font.weight: Font.Medium
                        }
                    }
                }
            }





    }






    }
