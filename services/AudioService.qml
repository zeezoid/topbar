pragma Singleton
import QtQuick
import Quickshell
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell.Io


Item {
    id: root



    property int volume: 0
    // responsive icon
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

    Timer {
        interval: 50
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: getVolume.running = true
    }










    //////
    function setVolume(value) {
        volumeTimer.value = value
        volumeTimer.restart()
    }

    Timer {
        id: volumeTimer
        interval: 100
        repeat: false

        property int value: 0

        onTriggered: {
            setVolumeProc.command = [
                "wpctl",
                "set-volume",
                "@DEFAULT_AUDIO_SINK@",
                (value / 100).toString()
            ]

            setVolumeProc.running = true
        }
    }

    Process {
        id: setVolumeProc
    }
    //////




























///////////////////////////////////////////////////////////////////////////////////////////
    // function setVolume(value) {
    //     setVolumeProc.command = [
    //         "wpctl",
    //         "set-volume",
    //         "@DEFAULT_AUDIO_SINK@",
    //         (value / 100).toString()
    //     ]
    //
    //     setVolumeProc.running = true
    // } 
    // Process {
    //     id:setVolumeProc
    // }
///////////////////////////////////////////////////////////////////////////////////////////
}


//
// Item {
//     id: root
//
//     function setVolume(value) {
//         volumeTimer.value = value
//         volumeTimer.restart()
//     }
//
//     Timer {
//         id: volumeTimer
//         interval: 100
//         repeat: false
//
//         property int value: 0
//
//         onTriggered: {
//             setVolumeProc.command = [
//                 "wpctl",
//                 "set-volume",
//                 "@DEFAULT_AUDIO_SINK@",
//                 (value / 100).toString()
//             ]
//
//             setVolumeProc.running = true
//         }
//     }
//
//     Process {
//         id: setVolumeProc
//     }
// }
