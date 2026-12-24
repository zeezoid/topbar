pragma Singleton
import QtQuick
import Quickshell
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell.Io


Item {
    id: root



    property int volume: 0

    property string icon : volume >= 80 ? "../assets/icons/audio/audio-volume-high-symbolic.svg"
                         : volume >= 50 ? "../assets/icons/audio/audio-volume-medium-symbolic.svg"
                         : volume > 0 ? "../assets/icons/audio/audio-volume-low-symbolic.svg"
                         : "../assets/icons/audio/audio-volume-muted-symbolic.svg"



    // get volume
    Process {
        id: getVolume
        command: [
            "sh", "-c",
            "wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf \"%d\", $2 * 100}'"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                root.volume = parseInt(text.trim()) || 0
            }
        }
    }



    Component.onCompleted: getVolume.running = true



///////////////////////////////////////////////////////////////////////////////////////////
   function setVolume(value) {
        setVolumeProc.command = [
            "wpctl",
            "set-volume",
            "@DEFAULT_AUDIO_SINK@",
            (value / 100).toString()
        ]

        setVolumeProc.running = true
    } 
    Process {
        id:setVolumeProc
    }
///////////////////////////////////////////////////////////////////////////////////////////


    Timer {
        interval: 500
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: getVolume.running = true
    }


}


















// Process {
//         id: audioProc
//     }
//
// Timer {
//     id: volumeTimer
//     interval: 30
//     repeat: false
//
//     onTriggered: {
//         audioProc.exec({
//             command: [
//                 "wpctl",
//                 "set-volume",
//                 "@DEFAULT_AUDIO_SINK@",
//                 audio.value.toFixed(0) + "%"
//             ]
//         })
//     }
// }



// wpctl set-volume @DEFAULT_AUDIO_SINK@ +2%

