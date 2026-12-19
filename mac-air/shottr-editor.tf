# Shared hotkeys and capture actions live in shottr.tf. Keep window history,
# account data, update checks and upload credentials out of state.
resource "host_mac_settings" "shottr_editor" {
  groups = {
    "cc.ffitch.shottr" = {
      primaryOCRLang  = "en-US"
      ocrRemoveBreaks = false

      areaCustomGrabber      = false
      scrollingCustomGrabber = false
      scrollingManualEnabled = false
      scrollingMax           = 20000
      scrollingSpeed         = 2

      altZoomDirection     = false
      alwaysOnTop          = false
      enableMagicMouseZoom = false
      expandableCanvas     = true
      preferLargeWindow    = true
      realPixels           = false
      snappingMode         = 2
      thumbnailClosing     = "manual"
      notificationType     = "custom"

      customBackdropColor = "#6080A0"
      customGradFrom      = "#221448"
      customGradTo        = "#919BD2"
      defaultColor        = "#FF0C01"
      windowShadow        = "transparent"
      windowSolidColor    = "#404448"

      downscaleOnSave = false
      uploadMode      = "none"
    }
  }

  depends_on = [host_package_brew.shottr]
}
