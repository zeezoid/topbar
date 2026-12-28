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
                // Layout.leftMargin:10

                implicitHeight:3
                topRightRadius:50
                id:previewRectangle

                // color:"red"
                color:"transparent"

                ColumnLayout{
                    spacing:0
                    anchors.bottomMargin:10
                    // anchors.centerIn:parent
                    // anchors.verticalCenter:previewRectangle.verticalCenter
                    // anchors.horizontalCenter:parent
                    // anchors.bottom:parent

                    Layout.fillWidth:true
                    Layout.fillHeight:true


                    implicitHeight:3

                    Text {
                        text:CalanderService.currentDayName
                        font.pixelSize:22
                        // color:"#AFAEAD"
                        color:"#98989A"
                    }
                    Text {
                        text:CalanderService.currentFullDay
                        font.pixelSize:30
                        // color:"#E3E3E3"
                        color:"#98989A"
                    }
                }
            }




    ////////  Month name Column
            RowLayout {
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.leftMargin:1
                Layout.rightMargin:1
                Layout.bottomMargin:1
                
                implicitHeight:1
                spacing:0

                // previous month button
                Image{
                    Layout.leftMargin:10
                    source: "../../assets/icons/navigation/go-previous-symbolic.svg"
                }
                
                Item{Layout.fillWidth:true} // fil space

                Text {
                    text:CalanderService.currentMonth
                    font.pixelSize:20
                    color:"white"
                }

                Item{Layout.fillWidth:true} // fil space
                
                // next month button
                Image{
                    Layout.rightMargin:10
                    source: "../../assets/icons/navigation/go-next-symbolic.svg"
                }

            }

    ////////// Day Names 
            DayOfWeekRow {
                Layout.fillWidth: true
                Layout.fillHeight:true
                Layout.bottomMargin:0.5
                Layout.rightMargin:0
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


                delegate: Item {
                    implicitWidth: 50
                    implicitHeight: 40

                    required property var model

                        Rectangle {
                            anchors.centerIn: parent
                            width: 36
                            height: 36
                            radius: 18

                            color: model.today ? "#3584E4" : "transparent"

                        }

                        Text {
                            anchors.centerIn: parent

                            text: String(model.day).padStart(2, '0')

                            color: model.month === CalanderService.currentMonthNum
                                   ? "white" : "#82807F"

                            font.pixelSize: 20
                            font.weight: Font.Medium
                        }
                    }
                }
            }
        }
    }


