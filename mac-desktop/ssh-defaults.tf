# macOS prepends P-256 in /etc/ssh/crypto.conf. Prefer hybrid key exchange
# while retaining OpenSSH's fallback for servers without ML-KEM support.
resource "host_ssh_config_host" "defaults" {
  host = "*"

  extra_options = {
    KexAlgorithms = "^mlkem768x25519-sha256"
  }

  # OpenSSH takes the first matching value. Keep GitHub's stricter rule first.
  depends_on = [host_ssh_config_host.github]
}
