// import "../../services"
// import "../../components/quicksettings"
import QtQuick
// import Quickshell
import QtQuick.Layouts
import QtQuick.Controls

Item{
    anchors.fill:parent
    Layout.rightMargin:5
    Layout.leftMargin:5

    ColumnLayout{ 
        spacing:0
        anchors.fill:parent


        Rectangle{
            Layout.fillHeight:true
            Layout.fillWidth:true
            implicitHeight:3
            topRightRadius:50
            color:"red"
            opacity:1

            Text {
                // text:new Date().toLocaleString(Qt.locale(), "MMMM")
                // text:new Date().toLocaleString(Qt.locale(), "dddd")
                // text:new Date().toLocaleString(Qt.locale(), "yyyy")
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
                // text:new Date().getFullYear()
                text:new Date().toLocaleString(Qt.locale(), "MMMM")
                font.pixelSize:20
                color:"white"
            }

            Item{Layout.fillWidth:true}

        }

////////// Day Of The Week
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

            // set month and year values
            month: new Date().getMonth()
            year: new Date().getFullYear()

            delegate:Text{
                required property var model

                // text configuration
                Text {
                    anchors.centerIn: parent
                    text: model.day
                        color: model.month === new Date().getMonth() ? "#DCDCDC"
                             : "#82807F"
                        font.pixelSize:20
                        font.weight: Font.Medium
                    }
                }
            }
        }
    }
