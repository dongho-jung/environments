resource "host_ssh_key" "github" {
  path              = "~/.ssh/id_ed25519"
  comment           = "dongho971220@gmail.com"
  delete_on_destroy = false
}

# Printed after every apply so a fresh host never has to be told out of band
# which key to register; the private shell-history and vault clones, and the
# ~/.zshrc that points HISTFILE into them, stay blocked until it is added to
# the GitHub account. bootstrap.sh waits on the same key before it applies.
output "github_ssh_key" {
  description = "Public key to register at https://github.com/settings/keys"
  value       = host_ssh_key.github.public_key
}

# bootstrap.sh adds GitHub's published host keys to ~/.ssh/known_hosts before the
# first clone, so nothing stops on an authenticity prompt.
resource "host_ssh_config_host" "github" {
  host           = "github.com"
  identity_file  = host_ssh_key.github.path
  adopt_existing = true

  extra_options = {
    AddKeysToAgent = "yes"
    UseKeychain    = "yes"
  }
}
