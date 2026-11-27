-- Rebuild treesitter parsers whenever nvim-treesitter is updated.
-- Must be defined before vim.pack.add so it also fires on first install.
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local d = ev.data
    if d.spec.name == "nvim-treesitter" and d.kind == "update" then
      vim.schedule(function() vim.cmd("TSUpdate") end)
    end
  end,
})

local gh = function(repo) return "https://github.com/" .. repo end

vim.pack.add({
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  gh("nvim-lualine/lualine.nvim"),
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
  gh("ibhagwan/fzf-lua"),
  gh("lewis6991/gitsigns.nvim"),
  gh("nvim-mini/mini.pairs"),
  gh("nvim-mini/mini.surround"),
  gh("nvim-mini/mini.icons"),
})

-- Theme
require("catppuccin").setup({
  flavour = "mocha",
  integrations = { fzf = true, gitsigns = true, treesitter = true, mini = {enabled= true} },
  transparent_background = true,
  float = {transparent = true},
})
vim.cmd.colorscheme("catppuccin")

--Icons (used by lualine via the nvim-web-devicons shim, and by fzf-lua)
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

-- Statusline
require("lualine").setup({
  options = { theme = "catppuccin-mocha", globalstatus = true },
})

require("gitsigns").setup()
require("fzf-lua").setup({ "default" })
require("mini.pairs").setup()
require("mini.surround").setup() -- sa/sd/sr/sf/sh (shadows built-in `s`; use `cl` instead)

-- Treesitter: plugin is only used to install parsers (needs the tree-sitter CLI).
-- Highlighting/indent are started natively in autocmds.lua.
if vim.fn.executable("tree-sitter") == 1 then
  require("nvim-treesitter").install({
    "c", "cpp", "go", "rust", "python", "javascript", "typescript", "tsx",
    "java", "lua", "vim", "vimdoc", "markdown", "markdown_inline",
    "json", "yaml", "toml", "bash",
  })
end
