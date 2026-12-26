pragma Singleton
import QtQuick
// import Quickshell.Io

Item {
    id:root

    property string currentYear: new Date().toLocaleString(Qt.locale(), "yyyy")               // year
    property string currentMonth: new Date().toLocaleString(Qt.locale(), "MMMM")              // month
    property string currentDay: new Date().getDate()                                          // date
    property string currentDayName: new Date().toLocaleString(Qt.locale(), "dddd")            // day name
    property string currentFullDay: new Date().toLocaleDateString(Qt.locale(), "MMMM d yyyy") // for day preview

    property int currentMonthNum : new Date().getMonth()   // current month value (0-11)

}
