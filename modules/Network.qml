import Quickshell
import QtQuick
import QtQuick.Layouts

Row{
    spacing: 12
    //wifi
    Image {
        source: "../assets/icons/network/network-wireless-signal-excellent-symbolic.svg"
        width: 20
        height: 20
        visible:true
    }
    //vpn
    Image {
        source: "../assets/icons/network/network-vpn-symbolic.svg"
        width: 20
        height: 20
        visible:true
    }
    //bluetooth
    Image {
        source: "../assets/icons/network/bluetooth-active-symbolic.svg"
        width: 20
        height: 20
        visible:true
    }
    //ethernet
    Image {
        source: "../assets/icons/network/network-wired-symbolic.svg"
        width: 20
        height: 20
        visible:false
    }
}
