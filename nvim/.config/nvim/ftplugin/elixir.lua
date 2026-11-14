-- IEx helpers for Elixir buffers, each keymap opens a terminal split at the bottom of the screen:
--
--   <localleader>i  IEx, with the Mix project loaded (`iex -S mix`) when the buffer belongs to one.
--   <localleader>a  Remote shell on the `dbg` node. It must already run on this machine with a short name,
--                   e.g. started with `iex --sname dbg -S mix`.

--- Find the root of the Mix project the current buffer belongs to.
--- Same heuristic as `root_dir` in `lsp/expert.lua`: up to 2 `mix.exs` are looked up and the highest one wins,
--- so a child app of an umbrella (`apps/*`) or a dependency (`deps/*`) resolves to the enclosing project.
---@return string? root Directory holding `mix.exs`, `nil` outside of a Mix project
local function mix_root()
    -- Unnamed buffers (e.g. scratch buffers) search from the cwd instead
    local fname = vim.api.nvim_buf_get_name(0)
    local path = fname ~= '' and fname or nil
    local matches = vim.fs.find({ 'mix.exs' }, { upward = true, limit = 2, path = path })
    local child_or_root_path, maybe_umbrella_path = unpack(matches)
    return vim.fs.dirname(maybe_umbrella_path or child_or_root_path)
end

--- Run IEx in a terminal split at the bottom of the screen, then switch to Terminal mode.
--- Inside a Mix project, the command runs from its root rather than from the cwd.
---@param custom_cmd? string Shell command replacing `iex -S mix` (`iex` outside of a Mix project)
local function open_elixir_term(custom_cmd)
    local root = mix_root()
    local base_cmd = root and 'iex -S mix' or 'iex'
    local final_cmd = custom_cmd or base_cmd

    -- `term = true` turns the current buffer into the terminal, so it needs a new empty one
    vim.cmd('botright 15new')
    vim.fn.jobstart(final_cmd, { term = true, cwd = root })
    vim.cmd('startinsert')
end

vim.keymap.set('n', '<localleader>i', function()
    open_elixir_term()
end, { buffer = true, desc = 'Open IEx' })

-- `--sname undefined` lets Erlang generate a unique node name. A fixed name can only be held by one shell at a
-- time: attaching twice (e.g. from another Neovim) fails with "the name ... seems to be in use by another Erlang node".
vim.keymap.set('n', '<localleader>a', function()
    open_elixir_term('iex --sname undefined --remsh dbg')
end, { buffer = true, desc = "Attach to 'dbg' node" })
