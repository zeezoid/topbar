pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Item{
    id: root
    property string num: "69" 
    property string other: "420" 
    // property string capacity: batteryFile.text().trim() 
    property string capacity: Math.min(Number(batteryFile.text().trim()), 100) 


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
