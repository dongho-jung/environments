# Keep the Desktop launchers and CLI packages, but use the Air's shared
# instructions for both agents in the current checkout.
resource "host_link" "codex_agents" {
  source = "agent-instructions.md"
}

resource "host_link" "claude_instructions" {
  source = "agent-instructions.md"
}
