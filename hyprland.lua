local SCRIPT = os.getenv("HOME") .. "/.local/bin/hypr-study-lock"

hl.exec_cmd(SCRIPT .. " off")

hl.bind("SUPER + code:49 + Escape", hl.dsp.exec_cmd(SCRIPT .. " on"), {
    desc = "Enable study lock (Super + ~ + Esc)",
})

hl.define_submap("input_lock", function()
    hl.bind("code:20", hl.dsp.exec_cmd("playerctl play-pause"), {
        locked = true,
        ignore_mods = true,
        desc = "Play/Pause media (-)",
    })
    hl.bind("code:82", hl.dsp.exec_cmd("playerctl play-pause"), {
        locked = true,
        ignore_mods = true,
        desc = "Play/Pause media (Numpad -)",
    })
    hl.bind("SUPER + code:49 + Escape", hl.dsp.exec_cmd(SCRIPT .. " off"), {
        locked = true,
        desc = "Disable study lock (Super + ~ + Esc)",
    })
    hl.bind("SUPER + Escape", function()
        if hl.is_key_down("grave") or hl.is_key_down("Cyrillic_io") then
            hl.exec_cmd(SCRIPT .. " off")
        end
    end, { locked = true })
    hl.bind("SUPER + code:49", function()
        if hl.is_key_down("Escape") then
            hl.exec_cmd(SCRIPT .. " off")
        end
    end, { locked = true })
    hl.bind("catchall", hl.dsp.no_op(), { ignore_mods = true })
end)
