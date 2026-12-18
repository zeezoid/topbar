import QtQuick
import QtQuick.Controls

Rectangle {
    id: root

    property string icon: ""
    property color iconColor: "white"
    property color buttonColor: "#555D69"
    property string label: ""
    property bool autoWidth: false
    property int horizontalPadding: 10
    property int contentSpacing: 5

    signal clicked()

    // width: 38
    // height: 38
    width: autoWidth
       ? contentRow.implicitWidth + horizontalPadding * 2
       : 38

    height: 38
    radius: width / 2

    color: mouseArea.containsMouse
           ? Qt.lighter(buttonColor, 1.3)
           : buttonColor

    border.width: 1
    border.color: "#40FFFFFF"

    Behavior on color {
        ColorAnimation { duration: 160 }
    }

    scale: mouseArea.pressed ? 0.90 : 1.0

    Behavior on scale {
        NumberAnimation {
            duration: 120
            easing.type: Easing.OutCubic
        }
    }

    // Text {
    //     anchors.centerIn: parent
    //     text: root.icon
    //     color: root.iconColor
    //     font.pixelSize: 19
    //     font.family: "Font Awesome 6 Free"
    // }

    Row {
    id: contentRow
    anchors.centerIn: parent
    spacing: root.contentSpacing

    Text {
        text: root.icon
        color: root.iconColor
        font.pixelSize: 19
        font.family: "Font Awesome 6 Free"
        anchors.verticalCenter: parent.verticalCenter
    }

    Text {
        visible: root.label !== ""
        text: root.label
        color: root.iconColor
        font.pixelSize: 13
        anchors.verticalCenter: parent.verticalCenter
    }
}

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
