require("nvchad.mappings")


-- ALIAS
---@type function
local map = vim.keymap.set


-- INSERT MODE
map("i", "jj", "<Esc>", { desc = "Exit insert mode" })


-- ARROW KEYS
---@type string[]
local arrow_keys = { "<Up>", "<Down>", "<Left>", "<Right>" }

for _, key in ipairs(arrow_keys) do
    map({ "n", "i", "v" }, key, "<Nop>")
end


-- WINDOW NAV
map("n", "H", "<C-w>h", { silent = true, desc = "Move to left window" })

map("n", "J", "<C-w>j", { silent = true, desc = "Move to lower window" })

map("n", "K", "<C-w>k", { silent = true, desc = "Move to upper window" })

map("n", "L", "<C-w>l", { silent = true, desc = "Move to right window" })


-- FILE TREE
-- replaces NvChad's default <leader>e which only focuses the tree
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })


-- LSP HOVER
map("n", "<leader>k", vim.lsp.buf.hover, { desc = "LSP hover" })
