resource "host_package_brew" "itsycal" {
  name         = "itsycal"
  package_type = "cask"
}

resource "host_mac_login_item" "itsycal" {
  path = host_package_brew.itsycal.app_path
}

# Menu bar clock. The calendar icon is hidden, so the menu bar shows only the
# text, as in `12-31 03:52:34`. Itsycal reads these at launch and writes them
# back on quit, so change them here and restart it, not in its panel.
resource "host_mac_settings" "itsycal" {
  groups = {
    "com.mowglii.ItsycalApp" = {
      ClockFormat   = "MM-dd HH:mm:ss"
      HideIcon      = true
      ShowEventDays = 7
    }
  }

  depends_on = [host_package_brew.itsycal]
}
