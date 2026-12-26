## TopBar

A gnome topbar implimentation for hyprland in quickshell

Project structure  
```
.
├── assets
│   └── icons
│       ├── audio
│       ├── battery
│       ├── brightness
│       ├── navigation
│       ├── network
│       └── toprow
├── components
│   ├── calander
│   └── quicksettings
├── modules
├── notes
├── popups
├── sections
└── services
```

#### assets/ 
contains the svg icons for the UI  
```
assets/
└── icons
    ├── audio
    ├── battery
    ├── brightness
    ├── navigation
    ├── network
    └── toprow
```

#### components/  
Components inside the twp popups
```
components/
├── calander
│   ├── Calander.qml
│   └── Notification.qml
├── quicksettings
│   ├── IconButton.qml
│   ├── QuickSettingButton.qml
│   ├── README.md
│   ├── SettingSlider.qml
│   └── TopRow.qml
└── README.md
```

#### modules/  
main individual topbar components  
```
modules/
├── Audio.qml
├── Battery.qml
├── Clock.qml
├── Network.qml
└── Workspaces.qml
```
### popups/  
for the popups 
```
popups/
└── QuickSettings.qml
```
### sections/  
collected `modules` for groups `left` `center` `right` 3 parts
```
sections/
├── Center.qml
├── Left.qml
└── Right.qml
```
### services/  
background services for the ui components, sliders and buttons  
```
services/
├── AudioService.qml
├── BatteryService.qml
├── BrightnessService.qml
├── CalanderService.qml
├── ClockService.qml
├── NetworkService.qml
├── qmldir
├── README.md
└── WorkspaceService.qml
```
