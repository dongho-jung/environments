resource "host_package_brew" "shottr" {
  name         = "shottr"
  package_type = "cask"
}

resource "host_mac_login_item" "shottr" {
  path = host_package_brew.shottr.app_path
}

# The panel settings as they are configured now. keyboard.tf turns the built-in
# screenshot shortcuts off so these bindings own the Cmd+Shift combinations.
# Update checks, the license vault, the telemetry queue and first-run flags are
# app state, not configuration, and stay out.
resource "host_mac_settings" "shottr" {
  groups = {
    "cc.ffitch.shottr" = {
      # Carbon key codes: 19 is 2, 20 is 4, 29 is 0. 768 is Cmd+Shift.
      KeyboardShortcuts_fullscreen = false
      KeyboardShortcuts_area       = "{\"carbonModifiers\":768,\"carbonKeyCode\":20}"
      KeyboardShortcuts_scrolling  = "{\"carbonModifiers\":768,\"carbonKeyCode\":19}"
      KeyboardShortcuts_repeatArea = "{\"carbonModifiers\":768,\"carbonKeyCode\":29}"
      KeyboardShortcuts_ocr        = false

      # A grab only opens the editor. Esc there copies it to the clipboard.
      areaCaptureMode = "editor"
      afterGrabCopy   = false
      afterGrabSave   = false
      afterGrabShow   = true
      copyOnEsc       = true
      saveOnEsc       = false

      captureCursor = "auto"
      colorFormat   = "HEX"
      saveFormat    = "PNG"
    }
  }

  depends_on = [host_package_brew.shottr]
}
