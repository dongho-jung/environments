# Input method framework, autostarted via `fcitx5 -d` on hyprland.start. The
# hangul/mozc engines provide Korean/Japanese input; gtk/qt wire them into toolkits
# and configtool is the settings GUI.
resource "host_package_pacman" "fcitx5" {
  name = "fcitx5"
}

resource "host_package_pacman" "fcitx5_hangul" {
  name = "fcitx5-hangul"
}

resource "host_package_pacman" "fcitx5_mozc" {
  name = "fcitx5-mozc"
}

resource "host_package_pacman" "fcitx5_gtk" {
  name = "fcitx5-gtk"
}

resource "host_package_pacman" "fcitx5_qt" {
  name = "fcitx5-qt"
}

resource "host_package_pacman" "fcitx5_configtool" {
  name = "fcitx5-configtool"
}

# Fcitx rewrites its own configuration, including hangul.conf whenever Hangul
# is activated. Its INI writer comments out default-valued options and ends
# every file with a blank line. Keep profile and hangul.conf in that form and
# append the trailing blank line below so input-method switches cause no drift.
resource "host_file" "fcitx5_config" {
  path    = "~/.config/fcitx5/config"
  content = format("%s\n", file("${path.module}/fcitx5/config"))

  depends_on = [
    host_package_pacman.fcitx5,
  ]
}

resource "host_file" "fcitx5_profile" {
  path    = "~/.config/fcitx5/profile"
  content = format("%s\n", file("${path.module}/fcitx5/profile"))

  depends_on = [
    host_package_pacman.fcitx5,
    host_package_pacman.fcitx5_hangul,
    host_package_pacman.fcitx5_mozc,
  ]
}

# F9 remains explicit: Hangul_Hanja is reserved for Korean/Japanese selection.
resource "host_file" "fcitx5_hangul_config" {
  path    = "~/.config/fcitx5/conf/hangul.conf"
  content = format("%s\n", file("${path.module}/fcitx5/conf/hangul.conf"))

  depends_on = [
    host_package_pacman.fcitx5_hangul,
  ]
}

resource "host_file" "fcitx5_quickphrase_config" {
  path    = "~/.config/fcitx5/conf/quickphrase.conf"
  content = format("%s\n", file("${path.module}/fcitx5/conf/quickphrase.conf"))

  depends_on = [
    host_package_pacman.fcitx5,
  ]
}
