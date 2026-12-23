import QtQuick
import Quickshell
import QtQuick.Layouts
import QtQuick.Controls


// implying audio and beightness sliders 
ColumnLayout{
    spacing:12
    
    // audio
    RowLayout{
        Rectangle{
            Layout.fillWidth: true
            // not sure yet about the layout sizes
            // Layout.preferredHeight: 30
            Layout.preferredHeight: 20
            // radius: 12
            color: "transparent"
            Image {
                id: audio
                anchors.fill: parent
                source: "/home/zeezoid/.config/quickshell/topbar/assets/icons/audio/audio-volume-high-symbolic.svg"
                visible: true
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

        }
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            Layout.preferredWidth: 10
            radius: 12
            color: "transparent"
            Slider{
                id:audioSlider
                anchors.fill:parent
                from:0
                to:100
                stepSize:1
            }
        }
    }


    // brightness
    RowLayout{
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 20
            // radius: 12
            color: "transparent"
            Image {
                id: brightness 
                anchors.fill: parent
                source: "/home/zeezoid/.config/quickshell/topbar/assets/icons/brightness/display-brightness-symbolic.svg"
                visible: true
                fillMode: Image.PreserveAspectFit
                smooth: true
            }
        }
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            Layout.preferredWidth: 10
            radius: 12
            color: "transparent"
            Slider{
                id:brightnesSlider
                anchors.fill:parent
                from:0
                to:100
                stepSize:1
            }
        }
    }

}
