
---------------------
---- KEYBINDINGS ----
---------------------
local apps = require("programs") --Default programs

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local shiftMod = "SHIFT" 

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + return", hl.dsp.exec_cmd(apps.terminal))
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
--hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(apps.fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

 
--hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle"}))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })) 


local had_left_neighbor = false
local scrolling_workspaces = { [1] = true }  -- add your scrolling workspace numbers here

hl.bind(mainMod .. " + F", function()
    local w = hl.get_active_window()
    if w == nil then return end

    local ws = hl.get_active_workspace()
    local is_scrolling = ws and scrolling_workspaces[ws.id] == true

    if not is_scrolling then
        hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
        return
    end

    local win_w = w.size and w.size.x
    local mon = w.monitor
    local mon_w = mon and mon.width
    if not win_w or not mon_w then return end
    local ratio = win_w / mon_w

    if ratio < 0.85 then
        local before_title = w.title
        hl.dispatch(hl.dsp.layout("focus l"))
        local after = hl.get_active_window()
        had_left_neighbor = (after ~= nil and after.title ~= before_title)
        if had_left_neighbor then
            hl.dispatch(hl.dsp.layout("focus r"))
        end
        hl.dispatch(hl.dsp.layout("colresize 1.0"))
    else
        hl.dispatch(hl.dsp.layout("colresize 0.5"))
        if had_left_neighbor then
            hl.dispatch(hl.dsp.layout("focus l"))
            hl.dispatch(hl.dsp.layout("focus r"))
        end
        had_left_neighbor = false
    end
end)


hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("pavucontrol"))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(apps.browser))           --Default browser 
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(apps.browser2))  --Second Browser
hl.bind(mainMod .. " + CTRL + B", hl.dsp.exec_cmd(apps.browser3))   --Third Browser for privacy mullvad , librewolf etc

----Noctalia Shell----
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(apps.ipc .. " launcher toggle"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(apps.ipc .. " launcher clipboard")) --launch clipboard
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(apps.ipc .. " sessionMenu toggle")) --lockScreen menu
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd(apps.ipc .. " lockScreen lock")) --locks the screen

--Applications
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(apps.game))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(apps.game2))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd(apps.game3))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(apps.dc))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("missioncenter"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(apps.code))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd(apps.music))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(apps.whatsapp))
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd("unity"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(apps.torrent))


--ScreenShot
hl.bind(shiftMod .. " + Print", hl.dsp.exec_cmd("hyprshot -m output"))
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m region --raw | satty --filename -"))


--Alt Tab With Snappy Switcher
hl.bind("ALT + Tab", hl.dsp.exec_cmd("snappy-switcher next --mod alt"))
hl.bind("SUPER + TAB", hl.dsp.exec_cmd("snappy-switcher next --workspace --mod super"))

--Super Tab for switching between floating and tiling windows
hl.bind(mainMod .. " +SHIFT + Tab", function()
        hl.dispatch(hl.dsp.window.cycle_next())
        hl.dispatch(hl.dsp.window.bring_to_top())
end)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left"}))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right"}))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up"}))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down"}))

hl.bind(mainMod .. " + CTRL + left",  hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.layout("swapcol r"))
-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + M",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + H",         hl.dsp.workspace.toggle_special("hoyo"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ workspace = "special:hoyo" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })