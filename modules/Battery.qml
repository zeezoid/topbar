import "../services"
import QtQuick

Row {
    spacing: 12

    Image {
        // source: "../assets/icons/network/network-wireless-signal-excellent-symbolic.svg"
        source: BatteryService.icon
        width: 20
        height: 20
        }
}
