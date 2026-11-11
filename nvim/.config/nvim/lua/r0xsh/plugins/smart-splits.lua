-- Move between Neovim splits and WezTerm panes with the same keys
if not vim.env.WEZTERM_UNIX_SOCKET then
    return
end

local gh = require('r0xsh.modules.pack').gh

-- Pinned to v2: v3 needs a separate wezterm backend plugin, without it nothing sets
-- the IS_NVIM user var that wezterm checks before forwarding <C-w> keys to nvim
vim.pack.add { { src = gh('mrjones2014/smart-splits.nvim'), version = 'v2.1.1-final' } }

local splits = require('smart-splits')
vim.keymap.set('n', '<C-w>h', splits.move_cursor_left)
vim.keymap.set('n', '<C-w>j', splits.move_cursor_down)
vim.keymap.set('n', '<C-w>k', splits.move_cursor_up)
vim.keymap.set('n', '<C-w>l', splits.move_cursor_right)
vim.keymap.set('n', '<C-w><Left>', splits.move_cursor_left)
vim.keymap.set('n', '<C-w><Down>', splits.move_cursor_down)
vim.keymap.set('n', '<C-w><Up>', splits.move_cursor_up)
vim.keymap.set('n', '<C-w><Right>', splits.move_cursor_right)
