------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "DP-1",
    mode     = "3440x1440@165",
    position = "1152x700",
    scale    = "1.25",
	bitdepth = 10,
	cm = "srgb",
})
hl.monitor({
    output    = "DP-2",
    mode      = "2560x1440@144",
    position  = "0x0",
    scale     = "1.25",
    transform = 1,
	cm = "srgb",
})
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@60",
    position = "3905x900",
    scale    = "1",
})

-- Primary monitor for XWayland
local xwaylandPrimary = "DP-1"


---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "panel-toggle launcher"
local browser 	  = "brave-origin"
local sysMonitor  = "missioncenter"


-------------------
---- AUTOSTART ----
-------------------

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this
 hl.on("hyprland.start", function () 
   hl.exec_cmd("hyprctl setcursor Breeze_Light 24")
   hl.exec_cmd("xrandr --output " .. xwaylandPrimary .. " --primary")
   hl.exec_cmd("hyprpm reload")
   hl.exec_cmd("bash -c 'wl-paste --watch cliphist store &'")
   hl.exec_cmd("noctalia")
   hl.exec_cmd("gsr-ui launch-daemon")
 end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_QPA_PLATFORMTHEME_QT6", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("HYPRCURSOR_THEME", "Breeze_Light")
hl.env("XCURSOR_THEME", "Breeze_Light")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_SIZE", "24")


------------------
---- XWAYLAND ----
------------------

hl.config({
	xwayland = {
		force_zero_scaling = true,
		use_nearest_neighbor = false,
	}
})


-----------------------------
---- WORKSPACES & LAYERS ----
-----------------------------

-- Pinning workspaces & setting layouts
hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-2", persistent = true, layout = "dwindle" })
hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1", persistent = true, layout = "dwindle" })

-- Smart Gaps
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, rounding = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" }, rounding = 0 })

-- Noctalia Layer Rules
hl.layer_rule({
	name = "noctalia-blur",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})

hl.layer_rule({
	name = "noctalia-no-anim",
	match = {
	  namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
})


-----------------
---- PLUGINS ----
-----------------

hl.config({
	-- Overview plugin
    plugin = {
        scrolloverview = {
            gesture_distance = 300, -- how far is the "max" for the gesture
            scale = 0.5, -- preferred overview scale
            workspace_gap = 100,
            layout = "vertical", -- vertical, horizontal, or auto (per-monitor orientation)
            wallpaper = 2, -- 0: global only, 1: per-workspace only, 2: both
            blur = true, -- blur only the main overview wallpaper

            shadow = {
                enabled = true,
                range = 30,
            },
        },
    },
})


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        allow_tearing = false,

        layout = "scrolling",

        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
    },
    decoration = {
    	rounding = 12,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 10,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 10,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },
    animations = {
        enabled = true,
    },
})

-- Default curves
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default animations
hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "slidefadevert" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "slidefadevert" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "slidefadevert" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- Layout options
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
        split_width_multiplier = 1.5,
    },
    master = {
    	new_status = "slave",
    },
	scrolling = {
        fullscreen_on_one_column = true,
        column_width = 0.5,
        focus_fit_method = 1,
        explicit_column_widths = "0.5, 0.8, 1.0",
    },
})

-- Miscellaneous options
hl.config({
    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
        focus_on_activate = true,
        on_focus_under_fullscreen = 0,
        vrr = 3,
    },
    render = {
    	direct_scanout = 2,
    	cm_auto_hdr = 0,
    },
    cursor = {
    	no_hardware_cursors = 2,
    	no_break_fs_vrr = 0,
    	inactive_timeout = 10,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "", --colemak_dh_ortho
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },

        accel_profile = "flat",
    },
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local ipc = "noctalia msg "

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + CTRL + C", hl.dsp.window.kill())
hl.bind(mainMod .. " + CTRL + Q", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd(sysMonitor))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(ipc .. menu))
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd(ipc .. "screenshot-fullscreen"))
hl.bind(mainMod .. " + CTRL + I", hl.dsp.exec_cmd(ipc .. "screenshot-region"))
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.exec_cmd(ipc .. "screenshot-window"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("pavucontrol-qt"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(ipc .. "session lock"))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard"))
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("noctalia msg panel-toggle tadomika_ari/w-engine:w-engine-panel"))

-- Zoom Binds
local zoom_factor = 1.0
local zoom_step = 0.5
local function set_zoom()
    hl.config({
        cursor = {
            zoom_factor = zoom_factor,
        },
    })
end

hl.bind(mainMod .. " + SHIFT + Y", function()
    zoom_factor = math.max(1.0, zoom_factor - zoom_step)
    set_zoom()
end)
hl.bind(mainMod .. " + Y", function()
    zoom_factor = math.min(5.0, zoom_factor + zoom_step)
    set_zoom()
end)
hl.bind(mainMod .. " + CTRL + Y", function()
    zoom_factor = 1.0
    set_zoom()
end)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Move windows around with mainMod + arrow keys
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

-- Move scrolling windows around
hl.bind(mainMod .. " + CTRL + left", hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + K", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + H", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("colresize -conf"))

-- Move monocle windows around
hl.bind(mainMod .. " + M", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.layout("cycleprev"))

-- Toggle ScrollOverview
hl.bind(mainMod .. " + SPACE", function()
    hl.plugin.scrolloverview.overview("toggle all")
end)

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 6 do
    local key = i % 6 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. key,      hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(ipc .. "volume-mute"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(ipc .. "mic-mute"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd(ipc .. "brightness-up"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd(ipc .. "brightness-down"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd(ipc .. "media next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(ipc .. "media stop"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd(ipc .. "media toggle"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd(ipc .. "media previous"),   { locked = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Make floating windows transparent
hl.window_rule({
	name = "flaoting-windows-opacity",
	match = {
		float = true, 
	},
	opacity = 0.90,
})
 
-- Float specific windows
hl.window_rule({
	name = "flaoting-windows",
	match = {
		title = "Steam - Self Updater", 
	},
	float = true,
})

-- Fix broken blur & border around the xwayland gtk file chooser
hl.window_rule({
	name = "xgtk-chooser-fix",
	match = {
		class = "Xdg-desktop-portal-gtk",	
	},
	border_size = 0,
	no_blur = true,
	opaque = true,
	no_shadow = true,
})

-- MPV fixes
hl.window_rule({
	name = "mpv-tweaks",
	match = {
		class = "mpv",	
	},
	no_vrr = true,
})

-- Zenity window
hl.window_rule({
    name = "zenity-override-dialog",
    match = { class = "zenity" },
    float = true,
    center = true,
    pin = true,
    size = "640 480"
})

-- Unreal Engine fixes
hl.window_rule({
	name = "unreal-engine-tweaks",
	match = {
		class = "UnrealEditor",
		title = "\\w*",	
	},
	no_initial_focus = true,
	suppress_event = "activate",
})

-- Davinci Resolve fixes
hl.window_rule({
	name = "davinci-resolve-tweaks",
	match = {
		class = "resolve",
		title = "resolve",	
	},
	no_blur = true,
	border_size = 0,
	no_shadow = true,
})

-- Gaming stuff
hl.window_rule({
	name = "steam-tweaks",
	match = {
		class = "steam",
	},
	min_size = "1 1",
})
hl.window_rule({
    match = {
        title = "^(notificationtoasts_.*_desktop)$",
        class = "^(steam)$"
    },
    pin = true,
    focus_on_activate = false,
})
-- Tagging game windows
hl.window_rule({
	name = "proton-game-tag",
	match = {
		xdg_tag = "proton-game",
	},
	tag = "+game",
})
hl.window_rule({
	name = "steam-apps-tag",
	match = {
		initial_class = "steam_app_.*",
	},
	tag = "+game",
})
hl.window_rule({
	name = "gamescope-tag",
	match = {
		class = "gamescope",
	},
	tag = "+game",
})
hl.window_rule({
	name = "minecraft-tag",
	match = {
		class = "Minecraft.*",
	},
	tag = "+game",
})
-- Rules to apply

-- Shared rules for game-tagged windows
local gameRules = {
    border_size = 0,
    rounding = 0,
    decorate = false,
    force_rgbx = true,
    sync_fullscreen = true,
    no_anim = true,
    no_blur = true,
    no_dim = true,
    no_max_size = true,
    no_shadow = true,
    no_glow = true,
    no_wobble = true,
    persistent_size = true,
    focus_on_activate = true,
    opaque = true,
    fullscreen_state = "2 2",
}

-- Tearing = everything above + extras
local tearingExtras = {
    immediate = true,
}

local function applyGameRules(tag, extras)
    local rule = {
        name = tag .. "-games",
        match = { tag = tag, fullscreen = true },
    }

    for key, value in pairs(gameRules) do
        rule[key] = value
    end

    for key, value in pairs(extras or {}) do
        rule[key] = value
    end

    hl.window_rule(rule)

    hl.window_rule({
        name = tag .. "-game-popups",
        match = { tag = tag },
        content = "game",
        workspace = 3,
        center = true,
        idle_inhibit = "always",
    })
end

applyGameRules("game")
applyGameRules("tearing", tearingExtras)


------------------------------
---- GAME OVERRIDES MENU -----
------------------------------

local overridesFile = os.getenv("HOME") .. "/.config/hypr/game-overrides.tsv"

local function escapeRegex(s)
    return (s:gsub("[%^%$%(%)%.%[%]%*%+%?%-{}|\\]", "\\%0"))
end

local function loadOverrides()
    local f = io.open(overridesFile, "r")
    if not f then return end

    for line in f:lines() do
        local class, flags = line:match("^(.-)\t(.*)$")

        if class and class ~= "" then
            local match = { class = "^" .. escapeRegex(class) .. "$" }

            for flag in flags:gmatch("[^,]+") do
                if flag == "game" or flag == "tearing" then
                    hl.window_rule({
                        name  = class .. "-override-" .. flag,
                        match = match,
                        tag   = "+" .. flag,
                    })
                elseif flag == "no_vrr" then
                    hl.window_rule({
                        name   = class .. "-override-no_vrr",
                        match  = match,
                        no_vrr = true,
                    })
                end
            end
        end
    end

    f:close()
end

loadOverrides()

hl.bind(mainMod .. " + SHIFT + G", function()
    local win = hl.get_active_window()
    local class = win and win.class

    if not class or class == "" then
        hl.exec_cmd([[notify-send "Overrides" "No focused window class found"]])
        return
    end

    local quoted = "'" .. class:gsub("'", "'\\''") .. "'"
    hl.exec_cmd("~/.local/bin/game-override-menu " .. quoted)
end)


----------------------------
---- GAME TEARING HOOK -----
----------------------------

local tearingTag = "tearing"
local trackedTearingGames = {}
local tearingEnabled = false
local stateFile = "/tmp/hypr-tearing-state"

local function hasTearingTag(win)
    if not win then
        return false
    end

    if win.tags then
        for _, tag in ipairs(win.tags) do
            if tag == tearingTag or tag == tearingTag .. "*" then
                return true
            end
        end
    end

    return false
end

local function stateFileExists()
    local file = io.open(stateFile, "r")

    if file then
        file:close()
        return true
    end

    return false
end

local function enableTearing()
    if tearingEnabled then
        return
    end

    local wasAlreadyEnabled = stateFileExists()

    hl.config({
        general = {
            allow_tearing = true,
        },
        misc = {
            vrr = 0,
        },
        render = {
            direct_scanout = 0,
        },
    })

    os.execute("touch " .. stateFile)

    if not wasAlreadyEnabled then
        hl.exec_cmd([[notify-send "Gaming Mode" "Tearing Enabled // VRR Disabled"]])
    end

    tearingEnabled = true
end

local function disableTearing()
    if not tearingEnabled then
        return
    end

    hl.config({
        general = {
            allow_tearing = false,
        },
        misc = {
            vrr = 3,
        },
        render = {
            direct_scanout = 2,
        },
    })

    os.remove(stateFile)

    hl.exec_cmd([[notify-send "Gaming Mode" "Tearing Disabled // VRR Enabled"]])

    tearingEnabled = false
end

hl.on("window.open", function(win)
    if hasTearingTag(win) then
        trackedTearingGames[win.address] = true
        enableTearing()
    end
end)

hl.on("window.close", function(win)
    if not trackedTearingGames[win.address] then
        return
    end

    trackedTearingGames[win.address] = nil

    if next(trackedTearingGames) == nil then
        disableTearing()
    end
end)

-- Rebuild the tracked list after Hyprland starts or reloads.
for _, win in ipairs(hl.get_windows()) do
    if hasTearingTag(win) then
        trackedTearingGames[win.address] = true
    end
end

if next(trackedTearingGames) then
    enableTearing()
else
    disableTearing()
end


-------------------------------
---- GAME PERFORMANCE HOOK ----
-------------------------------

local gameTags = { "game", "tearing" }
local gamePerfEnabled = false
local trackedGames = {}

local function hasGameTag(win)
    if not win or not win.tags then
        return false
    end

    for _, tag in ipairs(win.tags) do
        for _, wanted in ipairs(gameTags) do
            if tag == wanted or tag == wanted .. "*" then
                return true
            end
        end
    end

    return false
end

local function setGamePerf(enabled)
    if enabled == gamePerfEnabled then
        return
    end

    gamePerfEnabled = enabled

    if enabled then
        hl.exec_cmd("powerprofilesctl set performance")
        hl.exec_cmd(ipc .. "notification-dnd-set on")
    else
        hl.exec_cmd("powerprofilesctl set balanced")
        hl.exec_cmd(ipc .. "notification-dnd-set off")
    end
end

hl.on("window.open", function(win)
    if hasGameTag(win) then
        trackedGames[win.address] = true
        setGamePerf(true)
    end
end)

hl.on("window.close", function(win)
    if trackedGames[win.address] then
        trackedGames[win.address] = nil
    end

    if next(trackedGames) == nil then
        setGamePerf(false)
    end
end)

for _, win in ipairs(hl.get_windows()) do
    if hasGameTag(win) then
        trackedGames[win.address] = true
    end
end

setGamePerf(next(trackedGames) ~= nil)


---------------------------------
---- FLOATING FULLSCREEN FIX ----
---------------------------------

local function unfloatFullscreenGame(w)
    if w == nil or not w.floating or w.fullscreen == 0 then return end
    if not hasGameTag(w) then return end
    hl.dispatch(hl.dsp.window.float({ window = w, action = "disable" }))
end

hl.on("window.fullscreen", unfloatFullscreenGame)



-- For Noctalia Color templates
require("noctalia").apply_theme()
