-- DMS user keybind overrides (edit via Control Center or dms; do not remove this header)

hl.unbind("SUPER + S")
hl.bind("SUPER + S", hl.dsp.exec_cmd("dms ipc call hypr toggleOverview"), { description = "Hyprland: Toggle Overview" })
hl.unbind("SUPER + A")
hl.bind("SUPER + A", hl.dsp.exec_cmd("dms ipc call spotlight toggle"), { description = "Default Launcher: Toggle" })
