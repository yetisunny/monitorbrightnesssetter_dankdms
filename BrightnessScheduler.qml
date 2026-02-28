import QtQuick
import Quickshell
import qs.Common
import qs.Services
import qs.Modules.Plugins

PluginComponent {
    id: root

    // Settings (loaded from pluginData)
    property bool   enabled:         pluginData.enabled         ?? false
    property string dayTime:         pluginData.dayTime         ?? "07:00"
    property string nightTime:       pluginData.nightTime       ?? "22:00"
    property int    dayBrightness:   pluginData.dayBrightness   ?? 100
    property int    nightBrightness: pluginData.nightBrightness ?? 30

    function parseTime(str) {
        const parts = (str ?? "").split(":")
        if (parts.length !== 2) return -1
        const h = parseInt(parts[0]), m = parseInt(parts[1])
        if (isNaN(h) || isNaN(m) || h < 0 || h > 23 || m < 0 || m > 59) return -1
        return h * 60 + m
    }

    // Returns the brightness that should be active RIGHT NOW based on which
    // scheduled time most recently passed. Handles midnight wrap-around.
    function currentTargetBrightness() {
        const dayMins   = parseTime(root.dayTime)
        const nightMins = parseTime(root.nightTime)
        if (dayMins < 0 || nightMins < 0) return -1

        const now = new Date()
        const nowMins = now.getHours() * 60 + now.getMinutes()

        if (dayMins < nightMins) {
            return (nowMins >= dayMins && nowMins < nightMins)
                ? root.dayBrightness : root.nightBrightness
        } else {
            return (nowMins >= dayMins || nowMins < nightMins)
                ? root.dayBrightness : root.nightBrightness
        }
    }

    // Apply the correct brightness for the current time (catch-up after sleep)
    function applyCurrentBrightness() {
        if (!root.enabled) return
        root.applyBrightness(root.currentTargetBrightness())
    }

    property int lastAppliedBrightness: -1

    // Checked once per minute — compute what brightness should be active
    // right now rather than matching exact clock times, which avoids
    // off-by-one errors caused by when onDateChanged fires.
    SystemClock {
        id: clock
        precision: SystemClock.Minutes

        onDateChanged: {
            if (!root.enabled) return
            const target = root.currentTargetBrightness()
            if (target !== root.lastAppliedBrightness) {
                root.applyBrightness(target)
                root.lastAppliedBrightness = target
            }
        }
    }

    // Catch-up after wake from suspend/sleep
    Connections {
        target: SessionService
        function onSessionResumed() {
            console.info("BrightnessScheduler: system resumed, applying catch-up brightness")
            root.lastAppliedBrightness = -1
            root.applyCurrentBrightness()
        }
    }

    // Fetch all devices then set each one
    function applyBrightness(percent) {
        if (!DMSService.isConnected) return

        DMSService.sendRequest("brightness.getState", null, response => {
            if (response.error || !response.result?.devices) return
            response.result.devices.forEach(device => {
                DMSService.sendRequest("brightness.setBrightness", {
                    "device":  device.id,
                    "percent": percent
                }, null)
            })
        })
    }

    // Apply correct brightness on startup too (handles DMS restart after sleep)
    Component.onCompleted: {
        Qt.callLater(() => {
            console.info("BrightnessScheduler: daemon started, applying startup brightness")
            root.applyCurrentBrightness()
        })
    }
}
