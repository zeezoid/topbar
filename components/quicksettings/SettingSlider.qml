// import "../components/quicksettings"
import "../../services"
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
// import Quickshell


// implying audio and beightness sliders 
ColumnLayout{
    spacing:12
    
//////// audio
    RowLayout{
        // audio icon
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 20
            // radius: 12
            color: "transparent"
            // color: "red"
            Image {
                id: audio
                anchors.fill: parent
                source: "../"+AudioService.icon 
                visible: true
                fillMode: Image.PreserveAspectFit
                smooth: true
            }
        }
        // audio slider
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            Layout.preferredWidth: 10
            // radius: 12
            color: "transparent"
            // color: "red"
            Slider{
                id:audioSlider
                anchors.fill:parent
                from:0
                to:100
                stepSize:1
                value: AudioService.volume // feed the volume value
                onValueChanged:{
                    console.log("volume : ", value)
                    AudioService.setVolume(value) // change the volume
                }
                handle: Rectangle {
                    width: 20
                    height: 20
                    radius: 10
                    x: audioSlider.leftPadding + audioSlider.visualPosition * (audioSlider.availableWidth - width)
                    y: audioSlider.topPadding + (audioSlider.availableHeight - height) / 2
                } 
            }
        }
    }


/////// brightness
    RowLayout{
        // brightness icon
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
        // brightness slider
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            Layout.preferredWidth: 10
            // radius: 12
            color: "transparent"
            Slider{
                id:brightnessSlider
                anchors.fill:parent
                from:1
                to:100
                stepSize:1
                value: BrightnessService.brightness // feed the brightness value
                onValueChanged:{
                    console.log("brightness : ", value)
                    BrightnessService.setBrightness(value) // change the brightness
                }

                handle: Rectangle {
                    width: 20
                    height: 20
                    radius: 10
                    x: brightnessSlider.leftPadding + brightnessSlider.visualPosition * (brightnessSlider.availableWidth - width)
                    y: brightnessSlider.topPadding + (brightnessSlider.availableHeight - height) / 2
                } 
            }
        }
    }

}
