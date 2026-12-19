resource "host_package_brew" "font_kosugi_maru" {
  name         = "font-kosugi-maru"
  package_type = "cask"
}

# Fontconfig clients can request Japanese independently of the UI language.
resource "host_file" "fontconfig_japanese" {
  path    = "~/.config/fontconfig/conf.d/64-japanese-kosugi-maru.conf"
  content = file("${path.module}/../arch-desktop/fontconfig/64-japanese-kosugi-maru.conf")

  depends_on = [host_package_brew.font_kosugi_maru]
}

# iTerm2 uses Core Text. Apply Japanese exceptions to both Desktop profiles
# and keep their existing Nerd Font and point size for all other characters.
locals {
  iterm2_japanese = jsonencode({
    version = 2
    entries = [for bounds in [
      ["3000", "30FF"], # punctuation, hiragana and katakana
      ["31F0", "31FF"], # katakana extensions
      ["3400", "4DBF"], # CJK extension A
      ["4E00", "9FFF"], # shared Han characters
      ["F900", "FAFF"], # compatibility ideographs
      ["FF01", "FF9F"], # full-width punctuation and half-width katakana
      ] : {
      fontName = "KosugiMaru-Regular"
      start    = parseint(bounds[0], 16)
      count    = parseint(bounds[1], 16) - parseint(bounds[0], 16) + 1
    }]
  })

  # Mirror each Normal Font into Non Ascii Font before enabling exceptions.
  iterm2_matched_fonts = replace(
    local.iterm2_preferences,
    "/(?s)(<key>Non Ascii Font</key>\\s*)<string>Monaco 12</string>(.*?<key>Normal Font</key>\\s*)(<string>InconsolataNFM-Regular [0-9]+</string>)/",
    "$1$3$2$3",
  )
}
