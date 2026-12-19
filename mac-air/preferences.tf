resource "host_mac_settings" "finder" {
  groups = {
    "com.apple.finder" = {
      FXArrangeGroupViewBy            = "Name"
      NewWindowTarget                 = "PfAF"
      ShowExternalHardDrivesOnDesktop = true
      ShowHardDrivesOnDesktop         = false
      ShowRemovableMediaOnDesktop     = true
      ShowSidebar                     = true
    }
  }
}

resource "host_mac_settings" "capture_destinations" {
  groups = {
    "com.apple.screencapture" = {
      "target-screenrecording" = "file"
      "target-screenshot"      = "file"
    }
  }
}

resource "host_mac_settings" "keycastr" {
  groups = {
    "io.github.keycastr" = {
      "mouse.displayOption" = 0
      selectedVisualizer    = "Default"
    }
  }

  depends_on = [host_package_brew.keycastr]
}

resource "host_mac_settings" "hammerspoon" {
  groups = {
    "org.hammerspoon.Hammerspoon" = {
      HSUploadCrashData = false
    }
  }

  depends_on = [host_package_brew.hammerspoon]
}

resource "host_mac_settings" "bettertouchtool" {
  groups = {
    "com.hegenberg.BetterTouchTool" = {
      BTTDisableListStyleView = true
      BTTRemoteEnabled        = false
      # BetterTouchTool removes its login item at startup unless this is set.
      launchOnStartup             = true
      tpThreeFingerDoubleTapDelay = 0.5
      twoFingerDoubleTapDelay     = 0.5
      useAppleRemotePlugin        = false
    }
  }

  depends_on = [host_package_brew.bettertouchtool]
}

resource "host_mac_settings" "text_and_appearance" {
  groups = {
    NSGlobalDomain = {
      KB_DoubleQuoteOption = "“abc”"
      KB_SingleQuoteOption = "‘abc’"
      NSUserQuotesArray    = ["“", "”", "‘", "’"]
      NSGlassTintAmount    = 0.5
    }
  }
}
