### This directory contains the services that update and take inputs from the UI

#### AudioService

Use `pipewire` to get the default volume
`wpctl get-volume @DEFAULT_AUDIO_SINK@`


#### BatteryService

Read the below files and get the details
`/sys/class/power_supply/BAT0/capacity`
`/sys/class/power_supply/BAT0/status`


#### BrighttnessService

for brightness this `brightnessctl`.


Install `brightnessctl` for:

**Arch Linux**
```
sudo pacman -S brightnessctl
```

**Debian / Ubuntu**
```
sudo apt install brightnessctl
```

**Fedora**
```
sudo dnf install brightnessctl
```




#### Dependencies

`wpctl`  
`brightnessctl`

