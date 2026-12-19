# The built-in and Bluetooth panes store the drag toggles with different types.
resource "host_mac_settings" "trackpad_clicks" {
  groups = {
    "com.apple.AppleMultitouchTrackpad" = {
      ActuateDetents               = 1
      DragLock                     = 0
      Dragging                     = 0
      FirstClickThreshold          = 1
      ForceSuppressed              = false
      SecondClickThreshold         = 1
      TrackpadCornerSecondaryClick = 0
      TrackpadHandResting          = true
      TrackpadHorizScroll          = 1
      TrackpadScroll               = true
      USBMouseStopsTrackpad        = 0
    }

    "com.apple.driver.AppleBluetoothMultitouch.trackpad" = {
      DragLock                     = false
      Dragging                     = false
      TrackpadCornerSecondaryClick = 0
      TrackpadHandResting          = true
      TrackpadHorizScroll          = 1
      TrackpadScroll               = true
      USBMouseStopsTrackpad        = 0
    }
  }

  settings = {
    scroll_behavior = {
      domain       = "NSGlobalDomain"
      key          = "com.apple.trackpad.scrollBehavior"
      current_host = true
      value        = 2
    }
  }
}
