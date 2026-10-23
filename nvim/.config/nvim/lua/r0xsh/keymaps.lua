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

map('n', '<leader>n', function()
    Snacks.words.jump(vim.v.count1)
end, { desc = 'Next LSP reference' })

map('n', '<leader>p', function()
    Snacks.words.jump(-vim.v.count1)
end, { desc = 'Previous LSP reference' })
