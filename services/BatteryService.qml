pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Item{
    id: root
    // property string capacity: batteryFile.text().trim() 
    property int capacity: Math.min(Number(batteryFile.text().trim()), 100) 
    property string icon: capacity > 75 ? ""
                        : capacity > 60 ? ""
                        : capacity > 40 ? ""
                        : ""


    FileView {
        id: batteryFile
        path: "/sys/class/power_supply/BAT0/capacity"
    }
  
    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: batteryFile.reload()
    }
}
