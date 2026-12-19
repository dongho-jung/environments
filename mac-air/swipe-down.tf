resource "host_mac_login_item" "bettertouchtool" {
  path = host_package_brew.bettertouchtool.app_path

  depends_on = [host_mac_settings.bettertouchtool]
}

resource "terraform_data" "swipe_down" {
  triggers_replace = filesha256("${path.module}/swipe-down.js")

  provisioner "local-exec" {
    command = "/usr/bin/osascript -l JavaScript swipe-down.js install"
  }

  provisioner "local-exec" {
    when    = destroy
    command = "/usr/bin/osascript -l JavaScript swipe-down.js remove"
  }

  depends_on = [host_mac_login_item.bettertouchtool]
}
