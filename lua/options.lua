require("nvchad.options")


-- ALIAS
---@type table
local opt = vim.opt


-- LINE NUMBERS
opt.number = true

opt.relativenumber = false


-- INDENTATION
opt.expandtab = true

opt.tabstop = 4

opt.shiftwidth = 4

opt.softtabstop = 4

opt.smartindent = true


-- EDITING FEEL
opt.wrap = false

opt.scrolloff = 8

opt.sidescrolloff = 8

opt.cursorline = true

-- stops text from jumping when signs appear
opt.signcolumn = "yes"

opt.termguicolors = true


-- SEARCH
opt.ignorecase = true

-- a capital letter in the query turns case sensitivity back on
opt.smartcase = true

opt.incsearch = true

opt.hlsearch = false


-- SPLITS
opt.splitright = true

opt.splitbelow = true


-- MISC
-- undo history survives closing the file
opt.undofile = true

opt.mouse = "a"

opt.clipboard = "unnamedplus"


-- AUTOSAVE
---@return nil
local function autosave()
    ---@type boolean
    local is_modified = vim.bo.modified

    ---@type boolean
    local is_normal_buffer = vim.bo.buftype == ""

    ---@type boolean
    local has_name = vim.fn.expand("%") ~= ""

    if is_modified and is_normal_buffer and has_name then
        vim.cmd("silent! write")
    end
end

---@type string[]
local autosave_events = { "InsertLeave", "FocusLost" }

---@type table
local autosave_opts = {}

autosave_opts.callback = autosave

vim.api.nvim_create_autocmd(autosave_events, autosave_opts)
