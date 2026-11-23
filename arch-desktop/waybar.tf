# Status bar for the Hyprland session. Config lives in ./waybar and is symlinked to
# ~/.config/waybar (same pattern as hypr/kitty): a small bottom bar with workspaces,
# window title, clock, and CPU/memory/network/volume. Started on session start by the
# hyprland.start hook in hypr/hyprland.lua.
# Waybar 0.16 includes the Hyprland Lua IPC support that required waybar-git.
# Use Arch's package so library ABI rebuilds arrive with normal system upgrades.
resource "host_package_pacman" "waybar" {
  name = "waybar"
}

resource "host_link" "waybar_config" {
  source       = "waybar"
  destination  = "~/.config/waybar"
  stage_source = true

  depends_on = [
    host_link.hypr_config,
    host_systemd_service.bluetooth,
    host_package_pacman.waybar,
    host_package_pacman.blueman,
  ]
}
