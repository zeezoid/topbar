##### IconButton.qml

This provides an `IconButton {}` type for creating customizable buttons for the `Toprow.qml`

Available properties:

```
icon: ""
iconColor: "color"
buttonColor: "buttonColor"
label: "label"
autoWidth: false/true
horizontalPadding: 10
contentSpacing: 5
```

new feature:
`icon` now accept svg paths for icons and styles the same way as nerdfonts

dependency: `Qt5Compat.GraphicalEffects` should be installed and avialable
