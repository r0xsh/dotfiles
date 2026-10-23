local default_config = {
    enable_treesitter = true,
    lsp = { enabled = true, use_lspmux = true },
    shell = 'zsh',
    -- blink.cmp fuzzy matcher: 'prefer_rust' downloads a prebuilt binary, 'lua' needs nothing
    blink_fuzzy = 'prefer_rust',
    root_markers = {
        '.git',
        'README.md',
        'Makefile',
        'LICENSE',
        'compose.yml',
        'docker-compose.yml',
        'package.json',
        'composer.json',
    },
}

local profile_configs = {
    ['home_windows'] = {
        enable_treesitter = false,
        lsp = { enabled = false },
        shell = 'cmd.exe',
        blink_fuzzy = 'lua',
    },
    ['thinkpad'] = {
        lsp = { use_lspmux = false },
    },
}

local M = {}

M.profile = vim.env.NVIM_PROFILE
M.config = {}

-- Fill `M.config` in place: modules holding a reference to it see the values even if
-- they were required before `setup()` ran.
function M.setup()
    local profile_config = profile_configs[M.profile] or {}
    for key, value in pairs(vim.tbl_deep_extend('force', default_config, profile_config)) do
        M.config[key] = value
    end
end

return M
