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
reused components
```
components/
├── IconButton.qml
├── QuickSettingButton.qml
├── README.md
└── SettingSlider.qml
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
for the QuickSetting popup  
```
popups/
├── QuickSettings.qml
└── TopRow.qml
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
├── ClockService.qml
├── NetworkService.qml
├── qmldir
├── README.md
└── WorkspaceService.qml
```
