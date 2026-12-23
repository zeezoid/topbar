import QtQuick
import Quickshell
import QtQuick.Layouts


// implying audio and beightness sliders 
ColumnLayout{
    spacing:12
    
    // audio
    RowLayout{
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            // radius: 12
            color: "Red"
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
            color: "Red"
        }
    }


    // brightness
    RowLayout{
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            // radius: 12
            color: "Red"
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
            color: "Red"
        }
    }

}
