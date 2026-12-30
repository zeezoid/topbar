import QtQuick
import Qt5Compat.GraphicalEffects
// import QtQuick.Controls

Rectangle {
    id: root

    property string icon: ""
    property color iconColor: "white"
    property color buttonColor: "#4D4B4A"
    property string label: ""
    property bool autoWidth: false
    property int horizontalPadding: 10
    property int contentSpacing: 5

    // Detect SVG paths automatically
    readonly property bool isSvg: icon.toLowerCase().endsWith(".svg")

    signal clicked()

    property int customWidth: 0

    width: customWidth > 0
           ? customWidth
           : autoWidth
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

    Row {
        id: contentRow

        anchors.centerIn: parent
        spacing: root.contentSpacing

        Item {
            width: 19
            height: 19

            // SVG icon
            Image {
                id: svgSource

                anchors.fill: parent
                source: root.isSvg ? root.icon : ""
                visible: root.isSvg
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            // ColorOverlay {
            //     anchors.fill: svgSource
            //     source: svgSource
            //     color: root.iconColor
            //     visible: root.isSvg
            // }

            // Nerd Font icon
            Text {
                anchors.centerIn: parent

                visible: !root.isSvg

                text: root.icon
                color: root.iconColor
                font.pixelSize: 19
                font.family: "Font Awesome 6 Free"
            }
        }

        Text {
            visible: root.label !== ""

            text: root.label
            color: root.iconColor
            font.pixelSize: 15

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
