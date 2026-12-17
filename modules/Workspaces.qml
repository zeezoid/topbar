import QtQuick

Row {
    spacing: 8

    Repeater {
        model: 5

        delegate: Rectangle {
            width: 8
            height: 8
            radius: 4

            color: index === 0 ? "#ffffff" : "#666666"
        }
    }
}
