require("hyprland.autostart")
require("hyprland.animation")
require("hyprland.bind")
require("hyprland.env")
require("hyprland.general")
require("hyprland.rule")

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
    reserved_area = {
        top = 0,
        bottom = 0,
        left = 0,
        right = 4
    }
})
