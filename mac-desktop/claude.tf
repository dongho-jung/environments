# The native installer provides the `claude` CLI at ~/.local/bin/claude and keeps
# it updated, so no Homebrew package is declared for it.
resource "host_file_block" "claude_path" {
  block   = host_file.zshrc.blocks.path
  content = "export PATH=\"$HOME/.local/bin:$PATH\""
}

resource "host_file_block" "claude_aliases" {
  block   = host_file.zshrc.blocks.alias
  content = "alias c='IS_DEMO=1 claude --ide --chrome --allow-dangerously-skip-permissions --effort max --permission-mode bypassPermissions'"
}

# Claude Code writes through this link, so a setting changed in a session shows
# up as a Git diff in claude/settings.json.
resource "host_link" "claude_settings" {
  source      = "claude/settings.json"
  destination = "~/.claude/settings.json"
}

resource "host_link" "claude_instructions" {
  source      = "../arch-desktop/claude/CLAUDE.md"
  destination = "~/.claude/CLAUDE.md"
}
