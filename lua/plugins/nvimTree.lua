-- TREE KEYMAPS
---@param bufnr integer
---@return nil
local function on_tree_attach(bufnr)
    ---@type table
    local api = require("nvim-tree.api")

    -- keep nvim-tree's own default keys before adding yours
    api.config.mappings.default_on_attach(bufnr)

    ---@type table
    local keymap_opts = { buffer = bufnr, silent = true, nowait = true }

    vim.keymap.set("n", "H", "<C-w>h", keymap_opts)

    vim.keymap.set("n", "J", "<C-w>j", keymap_opts)

    vim.keymap.set("n", "K", "<C-w>k", keymap_opts)

    vim.keymap.set("n", "L", "<C-w>l", keymap_opts)
end


-- OPTIONS
---@type table
local opts = {}

opts.on_attach = on_tree_attach


-- SPEC
---@type table
local spec = { "nvim-tree/nvim-tree.lua", opts = opts }

return spec
