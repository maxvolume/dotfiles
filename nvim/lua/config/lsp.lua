vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { current_line = true },
  float = { border = "rounded", source = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "E",
      [vim.diagnostic.severity.WARN] = "W",
      [vim.diagnostic.severity.INFO] = "I",
      [vim.diagnostic.severity.HINT] = "H",
    },
  },
})

-- Built-in defaults already provide: K (hover), grn (rename), gra (code action),
-- grr (references), gri (implementation), gO (symbols), [d / ]d, <C-s> (signature).
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("config_lsp", { clear = true }),
  callback = function(args)
    local buf = args.buf
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
    end

    -- Let basedpyright handle hover for Python; ruff does lint/format.
    if client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end

    if client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, buf, { autotrigger = true })
      map("i", "<C-Space>", vim.lsp.completion.get, "Trigger completion")
    end

    if client:supports_method("textDocument/formatting") then
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = vim.api.nvim_create_augroup("config_lsp_format_" .. buf, { clear = true }),
        buffer = buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = buf, timeout_ms = 2000 })
        end,
      })
    end

    map("n", "gd", vim.lsp.buf.definition, "Go to definition")
    map("n", "<leader>f", function() vim.lsp.buf.format({ async = true }) end, "Format buffer")
    map("n", "<leader>th", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
    end, "Toggle inlay hints")
  end,
})

-- Server configs live in ~/.config/nvim/lsp/<name>.lua.
-- Servers that aren't installed simply won't start.
vim.lsp.enable({
  "clangd",
  "gopls",
  "rust_analyzer",
  "basedpyright",
  "ruff",
  "ts_ls",
  "jdtls",
})
