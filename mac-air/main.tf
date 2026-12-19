terraform {
  required_providers {
    host = {
      source = "dongho-jung/host"
    }
  }
}

provider "host" {
  target_user = "dongho"
  home_dir    = "/Users/dongho"

  # Converged runs need no privileges. Cask installs prompt on demand.
  sudo_preauth = false
}
