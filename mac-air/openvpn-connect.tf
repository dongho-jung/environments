# The vendor installer owns the app and its helper. Import only the login item
# when the bundle exists, so a fresh Mac can converge before it is installed.
locals {
  openvpn_connect = "/Applications/OpenVPN Connect/OpenVPN Connect.app"
}

resource "host_mac_login_item" "openvpn_connect" {
  count = fileexists("${local.openvpn_connect}/Contents/Info.plist") ? 1 : 0
  path  = local.openvpn_connect
}
