# The unrelated `grok` formula is a regular-expression tool. This cask is xAI's
# coding agent, and it installs the `grok` command.
resource "host_package_brew" "grok_build" {
  name         = "grok-build"
  package_type = "cask"
}
