import QtQuick
import Quickshell
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell.Io



Process {
        id: audioProc
    }

Timer {
    id: volumeTimer
    interval: 30
    repeat: false

    onTriggered: {
        audioProc.exec({
            command: [
                "wpctl",
                "set-volume",
                "@DEFAULT_AUDIO_SINK@",
                audio.value.toFixed(0) + "%"
            ]
        })
    }
}

