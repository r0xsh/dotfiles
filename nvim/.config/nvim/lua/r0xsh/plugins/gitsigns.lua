local gh = require('r0xsh.modules.pack').gh

vim.pack.add { gh('lewis6991/gitsigns.nvim') }

require('gitsigns').setup {
    current_line_blame = true,
}
