pragma Singleton
import QtQuick
import Quickshell.Io
// import Quickshell
// import QtQuick.Layouts
// import QtQuick.Controls


Item {
    id: root
    property int brightness: 0
    // responsive icon
    // property string icon : brightness >= 80 ? "../assets/icons/audio/audio-brightness-high-symbolic.svg"
    //                      : brightness >= 50 ? "../assets/icons/audio/audio-brightness-medium-symbolic.svg"
    //                      : brightness > 0 ? "../assets/icons/audio/audio-brightness-low-symbolic.svg"
    //                      : "../assets/icons/audio/audio-brightness-muted-symbolic.svg"



    // get brightness
    Process {
        id: getBrightness
        command: [
            "sh", "-c",
            "brightnessctl -m | awk -F, '{v=int($4); print (v < 1 ? 1 : v)}'"
            // "brightnessctl -m | awk -F, '{print $4}'"
        ]
        stdout: StdioCollector {
            onStreamFinished: {
                root.brightness = parseInt(text.trim()) || 0
            }
        }
    }

    Component.onCompleted: getBrightness.running = true

    Timer {
        interval: 50
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: getBrightness.running = true
    }



    // set brightness
    function setBrightness(value) {
        brightnessTimer.value = value
        brightnessTimer.restart()
    }

    Timer {
        id: brightnessTimer
        interval: 10
        repeat: false

        property int value: 0

        onTriggered: {
            setBrightnessProc.command = [
                "brightnessctl",
                "-n2",
                "set",
                value + "%"
            ]

            setBrightnessProc.running = true
        }
    }

    Process {
        id: setBrightnessProc
    }
    ////






        // onTriggered: {
        //     setVolumeProc.command = [
        //         "brightnessctl",
        //         "set",
        //         (value / 100).toString()
        //     ]



    //
    // // set brightness
    // function setBrightne(value) {
    //     brightnessTimer.value = value
    //     brightnessTimer.restart()
    // }
    //
    // Timer {
    //     id: brightnessTimer
    //     interval: 60
    //     repeat: false
    //
    //     property int value: 1
    //
    //     onTriggered: {
    //         setVolumeProc.command = [
    //             "brightnessctl",
    //             "set",
    //             "-n2",
    //             value
    //         ]
    //
    //         setVolumeProc.running = true
    //     }
    // }
    //
    // Process {
    //     id: setVolumeProc
    // }
























}
