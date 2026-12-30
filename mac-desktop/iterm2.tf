resource "host_package_brew" "iterm2" {
  name         = "iterm2"
  package_type = "cask"
}

# The Mac mini preferences under others/ are the source of truth. Use a copy so
# iTerm cannot rewrite the repository file when saving its preferences.
resource "host_file" "iterm2_preferences" {
  path    = "~/.config/iterm2/com.googlecode.iterm2.plist"
  content = file("${path.module}/../others/mac-mini-m2-pro/com.googlecode.iterm2.plist")

  depends_on = [host_package_brew.font_inconsolata_nerd_font]
}

# iTerm reads custom preferences at startup; restart it after applying changes.
resource "host_mac_settings" "iterm2" {
  groups = {
    "com.googlecode.iterm2" = {
      LoadPrefsFromCustomFolder = true
      PrefsCustomFolder         = dirname(host_file.iterm2_preferences.path_resolved)
      # Save GUI changes to the copy automatically (2), so they show up as a
      # content diff here.
      NoSyncNeverRemindPrefsChangesLostForFile           = true
      NoSyncNeverRemindPrefsChangesLostForFile_selection = 2
    }
  }

  depends_on = [host_package_brew.iterm2]
}
