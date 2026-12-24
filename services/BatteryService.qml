pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Item{
    id: root
    property string state: batteryStateFile.text().trim()
    property int capacity: Math.min(Number(batteryCapacityFile.text().trim()), 100) // max 100, so it doesn't show 101 
    // property int capacity: 11
    // change icon according to battery capacity
    property string icon: capacity >= 100 ? "../assets/icons/battery/battery-level-100-symbolic.svg"
                        : capacity >= 90 ? "../assets/icons/battery/battery-level-100-symbolic.svg" 
                        : capacity >= 80 ? "../assets/icons/battery/battery-level-90-symbolic.svg" 
                        : capacity >= 70 ? "../assets/icons/battery/battery-level-80-symbolic.svg" 
                        : capacity >= 60 ? "../assets/icons/battery/battery-level-70-symbolic.svg" 
                        : capacity >= 50 ? "../assets/icons/battery/battery-level-60-symbolic.svg" 
                        : capacity >= 40 ? "../assets/icons/battery/battery-level-50-symbolic.svg" 
                        : capacity >= 30 ? "../assets/icons/battery/battery-level-40-symbolic.svg" 
                        : capacity >= 20 ? "../assets/icons/battery/battery-level-30-symbolic.svg" 
                        : capacity >= 10 ? "../assets/icons/battery/battery-level-20-symbolic.svg" 
                        : capacity > 0 ? "../assets/icons/battery/battery-level-10-symbolic.svg" 
                        : "../assets/icons/battery/battery-level-0-symbolic.svg"

    //read battery capacity file
    FileView {
        id: batteryCapacityFile
        path: "/sys/class/power_supply/BAT0/capacity"
    }
    //read battery state file
    FileView{
        id:batteryStateFile
        path: "/sys/class/power_supply/BAT0/status"
    }
  
    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered:{
            batteryCapacityFile.reload()
            batteryStateFile.reload()
        }
    }
}
