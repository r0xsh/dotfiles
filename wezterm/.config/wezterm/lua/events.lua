local wezterm = require('wezterm')

local S = {}

wezterm.on('update-right-status', function(window, pane)
    ---@diagnostic disable-next-line: unused-local
    local success, stdout, stderr =
        wezterm.run_child_process { 'sh', '-c', '~/.config/wezterm/status.sh' }
    if not success then
        -- TODO: log stderr
        return
    end

    window:set_right_status(wezterm.format {
        { Foreground = { Color = '#5C6066' } },
        { Text = stdout },
        'ResetAttributes',
        { Text = ' ' },
    })
end)

-- wezterm.on('window-resized', function(window)
--     local overrides = window:get_config_overrides() or {}
--     local is_fullscreen = window:get_dimensions().is_full_screen
--
--     if is_fullscreen then
--         overrides.window_decorations = 'NONE'
--     else
--         overrides.window_decorations = 'INTEGRATED_BUTTONS|TITLE'
--     end
--
--     window:set_config_overrides(overrides)
-- end)

-- wezterm.on('window-config-reloaded', function(window, pane)
--   window:toast_notification('wezterm', 'configuration reloaded!', nil, 4000)
-- end)

-- The title set on the tab, else the title of its active pane
local function tab_title(tab)
    if tab.tab_title and tab.tab_title ~= '' then
        return tab.tab_title
    end
    return tab.active_pane.title
end

-- Tabs opened in an ssh domain (right click on "+": `SSH:host`, `SSHMUX:host`)
local function is_ssh(pane)
    return (pane.domain_name or ''):match('^SSH') ~= nil
end

-- " [zoom icon] [ssh icon] title"
wezterm.on('format-tab-title', function(tab)
    local pane = tab.active_pane
    local items = { { Text = ' ' } }

    if pane.is_zoomed then
        table.insert(items, { Text = wezterm.nerdfonts.md_fullscreen .. ' ' })
    end

    if is_ssh(pane) then
        -- In the theme's yellow. What follows goes back to the tab's own colors.
        table.insert(items, { Foreground = { AnsiColor = 'Olive' } })
        table.insert(items, { Text = wezterm.nerdfonts.md_remote_desktop .. ' ' })
        table.insert(items, { Foreground = 'Default' })
    end

    table.insert(items, { Text = tab_title(tab) })
    return items
end)
