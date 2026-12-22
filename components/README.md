### IconButton.qml

This provides a type, `IconButton {}` for creating customizable buttons for the `Toprow.qml`

**Available properties:**

```
icon: "font/icon.svg"
iconColor: "color"
buttonColor: "buttonColor"
label: "label"
autoWidth: false/true
horizontalPadding: 10
contentSpacing: 5
```

**note:**

`icon` accepts both svg paths for icons and nerdfonts.

**dependency:**

 `Qt5Compat.GraphicalEffects` should be installed and avialable.  

#### Install it using your distribution's package manager:  

Arch Linux
```
sudo pacman -S qt6-5compat qt6-declarative
```

Debian / Ubuntu
```
sudo apt install qt6-5compat-dev
```

Fedora
```
sudo dnf install qt6-qt5compat
```


