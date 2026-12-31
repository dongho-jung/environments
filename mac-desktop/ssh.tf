resource "host_ssh_key" "github" {
  path              = "~/.ssh/id_github_p384"
  type              = "ecdsa"
  bits              = 384
  comment           = "dongho971220@gmail.com"
  delete_on_destroy = false

  # The provider checks the key family when adopting a key, but takes the
  # bit count from configuration. Check the actual public key as well.
  lifecycle {
    postcondition {
      condition     = startswith(self.public_key, "ecdsa-sha2-nistp384 ")
      error_message = "The GitHub SSH key must use ECDSA P-384."
    }
  }
}

# Printed after every apply so a fresh host never has to be told out of band
# which key to register; the private shell-history and vault clones, and the
# ~/.zshrc that points HISTFILE into them, stay blocked until it is added to
# the GitHub account. bootstrap.sh waits on the same key before it applies.
output "github_ssh_key" {
  description = "Public key to register at https://github.com/settings/keys"
  value       = host_ssh_key.github.public_key
}

# bootstrap.sh pins GitHub's RSA host key in ~/.ssh/known_hosts before cloning.
resource "host_ssh_config_host" "github" {
  host            = "github.com"
  identity_file   = host_ssh_key.github.path
  identities_only = true
  adopt_existing  = true

  extra_options = {
    AddKeysToAgent        = "yes"
    UseKeychain           = "yes"
    HostKeyAlgorithms     = "rsa-sha2-512,rsa-sha2-256"
    KexAlgorithms         = "mlkem768x25519-sha256"
    StrictHostKeyChecking = "yes"
    UpdateHostKeys        = "no"
  }
}
