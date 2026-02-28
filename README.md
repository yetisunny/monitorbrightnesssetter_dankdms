# Ai use
I want to get ahead of this outright, I mostly vibe coded this for fun to see if it would work, as it's been a feature I have wanted to see for a while. It seems to work just fine, but since I have very little personal experience in working with quickshell or dms plugins in general I can't guarantee it's not poorly built. Looking at it though it seems reasonable, do with this information what you will :) 

# Brightness Scheduler

A [DankMaterialShell](https://github.com/AvengeMedia/DankMaterialShell) daemon plugin that automatically sets all connected monitor brightness at two configurable times each day.

## Features

- Set a **morning time** and a **night time** — brightness changes automatically
- **Catch-up on startup**: applies the correct brightness immediately when DMS starts, even if you missed a scheduled time
- **Catch-up after sleep**: re-applies the correct brightness when your system wakes from suspend
- Midnight wrap-around support (e.g. night at 23:00, morning at 06:00)

## Settings

| Setting | Description | Default |
|---|---|---|
| Enable | Turn the scheduler on/off | Off |
| Morning → Time | Time to apply day brightness (`HH:MM`, 24-hour) | `07:00` |
| Morning → Day Brightness | Brightness % applied in the morning | `100%` |
| Night → Time | Time to apply night brightness (`HH:MM`, 24-hour) | `22:00` |
| Night → Night Brightness | Brightness % applied at night | `30%` |

## Installation

### Via DMS Settings (recommended)

1. Clone or download this repo into `~/.config/DankMaterialShell/plugins/BrightnessScheduler`
2. Open **DMS Settings → Plugins → Scan for Plugins**
3. Enable **Brightness Scheduler**
4. Configure your times and brightness levels under the plugin settings

### Manual symlink (for development)

```sh
git clone https://github.com/<you>/BrightnessScheduler \
    ~/.config/DankMaterialShell/plugins/BrightnessScheduler
dms ipc call plugins reload brightnessScheduler
```

## Requirements

- DankMaterialShell ≥ 1.0.0
- Monitors with DDC/CI support (for hardware brightness control)

## License

MIT
