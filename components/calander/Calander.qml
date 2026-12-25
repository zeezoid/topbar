import "../../sections"
import "../../services"
import "../../components/quicksettings"
import QtQuick
import Quickshell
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
            implicitHeight:2
            color:"red"

        }


        ////////// days in month
        MonthGrid {
            Layout.fillHeight:true
            Layout.fillWidth:true
            implicitHeight:5
            id: calendar
            // anchors.fill:parent

            locale: Qt.locale()
            onClicked: (date) => {
                console.log("Selected:", date)
            }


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
                         }
                     }
                 }


            }



}
