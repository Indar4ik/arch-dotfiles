return {
    CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}",
    hypr = "${XDG_CONFIG_HOME:-$HOME/.config}/hypr/",
    launcher = "rofi -show drun -theme ${XDG_CONFIG_HOME:-$HOME/.config}/rofi/launchers/",
    scripts = "${XDG_CONFIG_HOME:-$HOME/.config}/hypr/scripts/",
    terminal = "kitty",
    terminal1 = "alacritty",
    fileManager = "luciole",
    ipc = "noctalia msg "
}
