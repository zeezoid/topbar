import "../services"
import QtQuick

Row {
    spacing: 8

    Repeater {
        model: WorkspaceService.workspaceCount

        delegate: Rectangle {
            width: 12
            height: 12
            radius: 10

            color: ( index + 1) === WorkspaceService.activeWorkspace
                   ? "#ffffff"
                   : "#666666"
        }
    }
}










///////////////////////////////////////////////////////////////////////////////
// Row {
//     spacing: 8
//
//     Repeater {
//         model: 5
//
//         delegate: Rectangle {
//             width: 12
//             height: 12
//             radius: 10
//
//             color: index === 0 ? "#ffffff" : "#666666"
//         }
//     }
// }
///////////////////////////////////////////////////////////////////////////////

