import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins

PluginSettings {
    id: root
    pluginId: "brightnessScheduler"

    // ── Enable toggle ────────────────────────────────────────────────────────
    ToggleSetting {
        settingKey:   "enabled"
        label:        "Enable"
        description:  "Automatically change brightness at the times below."
        defaultValue: false
    }

    // ── Day schedule ─────────────────────────────────────────────────────────
    StyledText {
        width:      parent.width
        text:       "Morning"
        font.pixelSize: Theme.fontSizeMedium
        font.weight:    Font.Medium
        color:      Theme.primary
        topPadding: Theme.spacingM
    }

    StringSetting {
        settingKey:   "dayTime"
        label:        "Time (HH:MM)"
        description:  "Time to apply day brightness, 24-hour format."
        placeholder:  "07:00"
        defaultValue: "07:00"
    }

    SliderSetting {
        settingKey:   "dayBrightness"
        label:        "Day Brightness"
        description:  "Brightness applied in the morning (%)"
        minimum:      0
        maximum:      100
        defaultValue: 100
        unit:         "%"
    }

    // ── Night schedule ────────────────────────────────────────────────────────
    StyledText {
        width:      parent.width
        text:       "Night"
        font.pixelSize: Theme.fontSizeMedium
        font.weight:    Font.Medium
        color:      Theme.primary
        topPadding: Theme.spacingM
    }

    StringSetting {
        settingKey:   "nightTime"
        label:        "Time (HH:MM)"
        description:  "Time to apply night brightness, 24-hour format."
        placeholder:  "22:00"
        defaultValue: "22:00"
    }

    SliderSetting {
        settingKey:   "nightBrightness"
        label:        "Night Brightness"
        description:  "Brightness applied at night (%)"
        minimum:      0
        maximum:      100
        defaultValue: 30
        unit:         "%"
    }
}

