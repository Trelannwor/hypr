---------------------------------
----     WORKSPACE RULES     ----
---------------------------------


hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true ,layout = "scrolling" })-- Set first workspace scrolling.

hl.workspace_rule({ workspace = "2", monitor = "DP-3", persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "6", monitor = "DP-3", persistent = true })


---------------------------------
----       WINDOW RULES      ----
---------------------------------

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })




local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(true)

hl.window_rule({
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- 3. Hyprland-run 
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

-- 4. Satty & imv floating
hl.window_rule({ match = { title = "satty" }, float = true })
hl.window_rule({ match = { class = "imv" },   float = true })

-- 5. Steam float fix
hl.window_rule({ 
    match = { class = "steam", title = "negative:Steam" }, 
    float = true 
})
hl.window_rule({ match = { class = "steam" }, workspace = "3" })

-- 6. Default workspace for some apps
hl.window_rule({ match = { class = "discord" },  workspace = "2 silent" })--Fix for discord changing workspace at startup
hl.window_rule({ match = { class = "vesktop" },  workspace = "2 silent" })
hl.window_rule({ match = { class = "Spotify" },  workspace = "2" })
hl.window_rule({ match = { class = "unityhub" }, workspace = "4" })
hl.window_rule({ match = { class = "net.lutris.Lutris" }, workspace = "3" })
hl.window_rule({ match = { title = "Heroic Games Launcher"}, workspace = "3" })
hl.window_rule({ match = { class = "org.mozilla.Thunderbird"}, workspace  = "special:magic silent" })

-- 8. Floating Terminal wip.
hl.window_rule({
    name   = "floating term",
    match  = { class = "^(floating.term)$" },
    float  = true,
    size   = "1000 700",
    center = true,
})



hl.window_rule({
    match = {
        class = "steam_app.*";
        fullscreen = true
    },
    confine_pointer = true,
    
    
})

hl.window_rule({ match = { title = "NTE"}, workspace = "special:hoyo" })
