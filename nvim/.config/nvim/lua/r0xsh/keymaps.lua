local map = vim.keymap.set

map('n', '<c-z>', '<nop>', { desc = 'Disable suspend' })

map('n', '<C-w>z', function()
    vim.cmd('wincmd _ | wincmd |')
end, { desc = 'Maximize current window' })

-- NOTE: No Terminal mode `<C-w>…` binds: they would hold the shell's own `<C-w>` (delete word)
-- for 'timeoutlen'. Leave Terminal mode with `<C-\><C-n>`, then use the regular window keys.

-- NOTE: `x` and not `v`, which also covers Select mode (snippet placeholders).
-- `:!` filters whole lines, even for a charwise selection.

-- Encode: Strips all newlines (joins the lines) then encodes without wrapping
map('x', '<leader>be', ":!tr -d '\\n' | base64 -w 0<CR>", { desc = 'Base64 Encode (Trimmed)' })

-- Decode: Standard decode
map('x', '<leader>bd', ':!base64 -d<CR>', { desc = 'Base64 Decode' })

-- Neovim 0.13 gave `<C-LeftMouse>` to multicursor. Bring back the previous behaviour:
-- jump to the definition under the click (`g<LeftMouse>` is the surviving builtin for it,
-- going through 'tagfunc', i.e. the LSP when one is attached). `<C-RightMouse>` jumps back.
-- Multicursor stays available on `Q`.
map('n', '<C-LeftMouse>', 'g<LeftMouse>', { desc = 'Go to definition at mouse click' })

map('n', '<leader>n', function()
    Snacks.words.jump(vim.v.count1)
end, { desc = 'Next LSP reference' })

map('n', '<leader>p', function()
    Snacks.words.jump(-vim.v.count1)
end, { desc = 'Previous LSP reference' })

-- JSON via jq (see `:JsonFormat` / `:JsonCompact` in commands.lua)
map('n', '<leader>jf', '<cmd>JsonFormat<CR>', { desc = 'JSON: format buffer' })
map('n', '<leader>jc', '<cmd>JsonCompact<CR>', { desc = 'JSON: compact buffer' })
map('x', '<leader>jf', ':JsonFormat<CR>', { desc = 'JSON: format selection' })
map('x', '<leader>jc', ':JsonCompact<CR>', { desc = 'JSON: compact selection' })
