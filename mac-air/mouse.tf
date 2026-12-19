locals {
  mouse_preferences = {
    MouseButtonDivision             = 55
    MouseButtonMode                 = "OneButton"
    MouseHorizontalScroll           = true
    MouseMomentumScroll             = true
    MouseOneFingerDoubleTapGesture  = 0
    MouseTwoFingerDoubleTapGesture  = 3
    MouseTwoFingerHorizSwipeGesture = 2
    MouseVerticalScroll             = true
  }
}

resource "host_mac_settings" "mouse" {
  groups = {
    "com.apple.AppleMultitouchMouse"                  = local.mouse_preferences
    "com.apple.driver.AppleBluetoothMultitouch.mouse" = local.mouse_preferences
  }
}
