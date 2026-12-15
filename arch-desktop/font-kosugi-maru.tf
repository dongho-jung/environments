# Reviewed 2026-12-15: the AUR recipe installs the upstream 4.002 TTF and
# Apache-2.0 license from a pinned commit, with SHA-256 checks for both files.
resource "host_package_aur" "font_kosugi_maru" {
  name = "ttf-kosugi-maru"
}

# Fcitx's classic UI supplies the current input method's language to Pango,
# so this also selects Kosugi Maru for Japanese candidates without changing
# the Korean candidate font or the shared UI font size.
resource "host_file" "fontconfig_japanese" {
  path    = "~/.config/fontconfig/conf.d/64-japanese-kosugi-maru.conf"
  content = file("${path.module}/fontconfig/64-japanese-kosugi-maru.conf")

  depends_on = [
    host_package_aur.font_kosugi_maru,
  ]
}
