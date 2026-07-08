-- See https://wiki.hyprland.org/Configuring/Keywords/
local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Basic keybinds
hl.bind(mainMod .. "+ Q", hl.dsp.window.close())
hl.bind(mainMod .. "+ SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. "+ CTRL + Q", hl.dsp.exit())
hl.bind(mainMod .. "+ SHIFT + F", hl.dsp.window.float({ action = "toggle" }))

-- Spawn programs
hl.bind(mainMod .. "+ T", hl.dsp.exec_cmd(TERMINAL))
hl.bind(mainMod .. "+ F", hl.dsp.exec_cmd(FILEMANAGER))
-- hl.bind(mainMod .. "+ E", hl.dsp.exec_cmd(MAILCLIENT))
hl.bind(mainMod .. "+ R", hl.dsp.exec_cmd(MENU))
hl.bind(mainMod .. "+ B", hl.dsp.exec_cmd(BROWSER))
hl.bind(mainMod .. "+ C", hl.dsp.exec_cmd("codium"))
hl.bind(mainMod .. "+ S", hl.dsp.exec_cmd("steam"))
hl.bind(mainMod .. "+ D", hl.dsp.exec_cmd("discord"))
hl.bind(mainMod .. "+ X", hl.dsp.exec_cmd("xournalpp"))
hl.bind(mainMod .. "+ O", hl.dsp.exec_cmd("obsidian"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m output -m active"))
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m output -m active"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprshot -z -m region"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("hyprshot -z -m window"))

-- Move focus
hl.bind(mainMod .. "+ h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. "+ l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. "+ k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. "+ j", hl.dsp.focus({ direction = "down" }))

-- Move focus between monitors
hl.bind(mainMod .. "+ w", hl.dsp.focus({ monitor = 0 }))
hl.bind(mainMod .. "+ e", hl.dsp.focus({ monitor = 1 }))

-- Move active window
hl.bind(mainMod .. "+ SHIFT + h", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. "+ SHIFT + l", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. "+ SHIFT + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. "+ SHIFT + j", hl.dsp.window.move({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. "+" .. key, hl.dsp.focus({ workspace = i, on_current_monitor = true }))
	hl.bind(mainMod .. "+ SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n24 set 5%+"),                 { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n24 set 5%-"),                 { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Random wallpaper
hl.bind(mainMod .. "+ SHIFT + w", hl.dsp.exec_cmd("random-wallpaper"))
