
  -- DEFAULTS
  require("nvchad.configs.lspconfig").defaults()


  -- PYRIGHT
  ---@type table
  local analysis = { typeCheckingMode = "basic", autoSearchPaths = true, useLibraryCodeForTypes = true, diagnosticMode = "openFilesOnly" }

  ---@type table
  local python_settings = { python = { analysis = analysis } }

  vim.lsp.config("pyright", { settings = python_settings })


  -- CLANGD
  ---@type string[]
  local clangd_cmd = { "clangd", "--background-index", "--clang-tidy" }

  vim.lsp.config("clangd", { cmd = clangd_cmd })


  -- SERVERS
  ---@type string[]
  local servers = { "html", "cssls", "pyright", "clangd" }

  vim.lsp.enable(servers)


  -- DIAGNOSTICS
  ---@type table
  local diagnostic_settings = { underline = true, virtual_text = false, signs = true, update_in_insert = false, severity_sort = true }

  vim.diagnostic.config(diagnostic_settings)


  -- KEYMAPS
  ---@type table
  local float_opts = { desc = "Show line diagnostic" }

  -- show the error message for the current line, like hovering in vs code
  vim.keymap.set("n", "gl", vim.diagnostic.open_float, float_opts)
