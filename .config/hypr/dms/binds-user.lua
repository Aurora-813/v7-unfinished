-- Personal Dux Modular Shell keybinds.
-- DMS defaults displaced by these bindings are reassigned below.

-- Super by itself opens the DMS app launcher.
hl.bind("Super_L", hl.dsp.exec_cmd([[dms ipc call launcher toggle]]), {
    release = true,
    description = "Open app launcher"
})

-- Applications
hl.bind("SUPER + W", hl.dsp.exec_cmd("firefox"), {
    description = "Open Firefox"
})
hl.bind("SUPER + E", hl.dsp.exec_cmd("dfiles"), {
    description = "Open Dux Files"
})

-- Preserve DMS functions displaced by the custom shortcuts.
hl.unbind("SUPER + W")
hl.bind("SUPER + G", hl.dsp.group.toggle(), {
    description = "Toggle window group"
})

hl.unbind("SUPER + D")
hl.bind("SUPER + SHIFT + D",
    hl.dsp.exec_cmd([[dms ipc call dash toggle ""]]), {
        description = "Open app launcher (alternate)"
    })
