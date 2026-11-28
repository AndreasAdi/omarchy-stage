import QtQuick
import Quickshell.Wayland

// A live window preview that restarts its capture when it fails. Hyprland
// sometimes refuses a capture, e.g. while the window maps or resizes, and
// Quickshell then ends the recording for good, so the preview would stay blank.
ScreencopyView {
  id: preview

  // The toplevel's wayland handle, or null for no capture.
  property var source: null

  property bool restarting: false

  captureSource: restarting ? null : source

  Timer {
    interval: 1000
    repeat: true
    running: preview.source !== null && !preview.hasContent
    onTriggered: {
      preview.restarting = true
      Qt.callLater(function () { preview.restarting = false })
    }
  }
}
