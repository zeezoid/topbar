import QtQuick

Text {
    text: Qt.formatDateTime(new Date(), "ddd, dd MMM  hh:mm AP")
    color: "#ffffff"
    font.pixelSize: 19

    Timer {
        interval: 1000
        running: true
        repeat: true

        onTriggered: {
            parent.text = Qt.formatDateTime(new Date(), "ddd, dd MMM  hh:mm AP")
        }
    }
}

// hh:mm AP => 05:51 PM
// hh:mm ap => 05:51 pm
// HH:mm => 17:51 (24-hour format)
