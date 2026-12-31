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

# GitHub publishes this RSA key at https://api.github.com/meta. OpenSSH uses
# the ssh-rsa key format for RSA/SHA-2 signatures as well.
resource "host_file" "github_known_hosts" {
  path = "~/.ssh/known_hosts.github"

  content = <<-EOT
    github.com ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQCj7ndNxQowgcQnjshcLrqPEiiphnt+VTTvDP6mHBL9j1aNUkY4Ue1gvwnGLVlOhGeYrnZaMgRK6+PKCUXaDbC7qtbW8gIkhL7aGCsOr/C56SJMy/BCZfxd1nWzAOxSDPgVsmerOBYfNqltV9/hWCqBywINIR+5dIg6JTJ72pcEpEjcYgXkE2YEFXV1JHnsKgbLWNlhScqb2UmyRkQyytRLtL+38TGxkxCflmO+5Z8CSSNY7GidjMIZ7Q4zMjA2n1nGrlTDkzwDCsw+wqFPGQA179cnfGWOWRVruj16z6XyvxvjJwbz0wQZ75XK5tKSb7FNyeIEs4TT4jk+S4dhPeAUC5y+bDYirYgM4GC7uEnztnZyaVWQ7B381AK4Qdrwt51ZqExKbQpTUNn+EjqoTwvqNj4kqx5QUCI0ThS/YkOxJCXmPUWZbhjpCg56i+2aB6CmK2JGhn57K5mj0MNdBXA4/WnwH6XoPWJzK5Nyu2zB3nAZp+S5hpQs+p1vN1/wsjk=
  EOT

  depends_on = [
    host_ssh_key.github,
  ]
}

# StrictHostKeyChecking against the pinned file is what keeps the first clone of
# the run from stopping on an authenticity prompt nobody is there to answer.
resource "host_ssh_config_host" "github" {
  host            = "github.com"
  hostname        = "github.com"
  user            = "git"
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
    UserKnownHostsFile    = "${host_file.github_known_hosts.path_resolved} ${pathexpand("~/.ssh/known_hosts")}"
  }

  depends_on = [
    host_file.github_known_hosts,
  ]
}
