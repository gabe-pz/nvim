-- TERMINAL ESCAPE
---@param term table
---@return nil
local function on_term_open(term)
    ---@type table
    local keymap_opts = { buffer = term.bufnr }

    vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], keymap_opts)
end


-- OPTIONS
---@type table
local opts = {}

opts.float_opts = { border = "curved" }

opts.start_in_insert = true

opts.on_open = on_term_open


-- KEYS
---@type table
local bottom_term = { "<leader>tt", "<cmd>1ToggleTerm direction=horizontal size=10<CR>", mode = { "n" }, desc = "Bottom terminal" }

---@type table
local float_term = { [[<C-\>]], "<cmd>2ToggleTerm direction=float<CR>", mode = { "n", "t" }, desc = "Float terminal" }

---@type table[]
local keys = { bottom_term, float_term }


-- SPEC
---@type table
local spec = { "akinsho/toggleterm.nvim", version = "*", opts = opts, keys = keys }

return spec
