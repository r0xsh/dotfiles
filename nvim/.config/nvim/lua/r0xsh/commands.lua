vim.api.nvim_create_user_command('LspmuxStatus', function()
    vim.cmd('tabnew | term lspmux status')
end, { desc = 'Open lspmux status in a new terminal tab' })

vim.api.nvim_create_user_command('RenameFile', function()
    Snacks.rename.rename_file()
end, { desc = 'Rename current file with LSP support' })

-- JSON format / compact via jq. Works on the whole buffer, or on a range/visual selection.
-- Unlike a plain `:%!jq .`, invalid JSON leaves the buffer untouched and shows jq's error.
local function jq(args, opts)
    local first, last = opts.line1, opts.line2
    if opts.range == 0 then
        first, last = 1, vim.api.nvim_buf_line_count(0)
    end
    local lines = vim.api.nvim_buf_get_lines(0, first - 1, last, false)

    local res = vim.system(vim.list_extend({ 'jq' }, args), { stdin = table.concat(lines, '\n') }):wait()
    if res.code ~= 0 then
        vim.notify(vim.trim(res.stderr or ''), vim.log.levels.ERROR, { title = 'jq' })
        return
    end
    vim.api.nvim_buf_set_lines(0, first - 1, last, false, vim.split(vim.trim(res.stdout), '\n'))
end

vim.api.nvim_create_user_command('JsonFormat', function(opts)
    -- Follow the buffer's indent settings (jq supports 0-7 spaces, or tabs)
    local indent = vim.bo.expandtab and { '--indent', tostring(math.min(vim.fn.shiftwidth(), 7)) } or { '--tab' }
    jq(vim.list_extend(indent, { '.' }), opts)
end, { range = true, desc = 'Pretty-format JSON with jq' })

vim.api.nvim_create_user_command('JsonCompact', function(opts)
    jq({ '-c', '.' }, opts)
end, { range = true, desc = 'Compact JSON to one line with jq' })
