pragma Singleton
import QtQuick
import Quickshell.Io
// import Quickshell

Item{
    id: root
    property string state: batteryStateFile.text().trim()
    // icon state
    // property string icon_state: capacity === 100 && state === "Full" ? "-charged"
    property string icon_state: capacity === 100 && state === "Full" ? "-charged"
                              : capacity >= 90 && state === "Charging" ? "-charged"
                              : state === "Charging" ? "-charging"
                              : state === "Not charging" ? "-plugged-in"
                              : ""
    property int capacity: Math.min(Number(batteryCapacityFile.text().trim()), 100) // max 100, so it doesn't show 101 
    // property int capacity: 90
    // change icon according to battery capacity
    property string icon: capacity >= 100 ? "../assets/icons/battery/battery-level-100" + icon_state + "-symbolic.svg"
                        : capacity >= 90 ? "../assets/icons/battery/battery-level-100" + icon_state + "-symbolic.svg" 
                        : capacity >= 80 ? "../assets/icons/battery/battery-level-90" + icon_state + "-symbolic.svg" 
                        : capacity >= 70 ? "../assets/icons/battery/battery-level-80" + icon_state + "-symbolic.svg" 
                        : capacity >= 60 ? "../assets/icons/battery/battery-level-70" + icon_state + "-symbolic.svg" 
                        : capacity >= 50 ? "../assets/icons/battery/battery-level-60" + icon_state + "-symbolic.svg" 
                        : capacity >= 40 ? "../assets/icons/battery/battery-level-50" + icon_state + "-symbolic.svg" 
                        : capacity >= 30 ? "../assets/icons/battery/battery-level-40" + icon_state + "-symbolic.svg" 
                        : capacity >= 20 ? "../assets/icons/battery/battery-level-30" + icon_state + "-symbolic.svg" 
                        : capacity >= 10 ? "../assets/icons/battery/battery-level-20" + icon_state + "-symbolic.svg" 
                        : capacity > 0 ? "../assets/icons/battery/battery-level-10" + icon_state + "-symbolic.svg" 
                        : "../assets/icons/battery/battery-level-0" + icon_state + "-symbolic.svg"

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
        interval: 2000
        running: true
        repeat: true
        onTriggered:{
            batteryCapacityFile.reload()
            batteryStateFile.reload()
        }
    }
}
