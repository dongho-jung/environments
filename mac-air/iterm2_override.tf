resource "host_file" "iterm2_preferences" {
  content = replace(
    local.iterm2_matched_fonts,
    "/<key>Use Non-ASCII Font</key>\\s*<false/>/",
    "<key>Use Non-ASCII Font</key><true/>\n\t\t\t<key>Special Font Config</key><string>${local.iterm2_japanese}</string>",
  )
}
