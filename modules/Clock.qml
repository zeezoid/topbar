import QtQuick

Text {
    text: Qt.formatDateTime(new Date(), "ddd, dd MMM  hh:mm")
    color: "#ffffff"
    font.pixelSize: 14

    Timer {
        interval: 1000
        running: true
        repeat: true

        onTriggered: {
            parent.text = Qt.formatDateTime(new Date(), "ddd, dd MMM  hh:mm")
        }
    }
}
