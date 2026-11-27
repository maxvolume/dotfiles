local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>e", "<cmd>Explore<CR>", { desc = "File explorer (netrw)" })

-- fzf-lua
local fzf = function(cmd) return function() require("fzf-lua")[cmd]() end end
map("n", "<leader>ff", fzf("files"), { desc = "Find files" })
map("n", "<leader>fg", fzf("live_grep"), { desc = "Live grep" })
map("n", "<leader>fb", fzf("buffers"), { desc = "Buffers" })
map("n", "<leader>fh", fzf("helptags"), { desc = "Help tags" })
map("n", "<leader>fd", fzf("diagnostics_document"), { desc = "Diagnostics" })
map("n", "<leader>fs", fzf("lsp_document_symbols"), { desc = "LSP symbols" })

-- gitsigns
local gs = function(cmd, ...)
  local a = { ... }
  return function() require("gitsigns")[cmd](unpack(a)) end
end
map("n", "]h", gs("nav_hunk", "next"), { desc = "Next hunk" })
map("n", "[h", gs("nav_hunk", "prev"), { desc = "Prev hunk" })
map("n", "<leader>hp", gs("preview_hunk"), { desc = "Preview hunk" })
map("n", "<leader>hs", gs("stage_hunk"), { desc = "Stage hunk" })
map("n", "<leader>hr", gs("reset_hunk"), { desc = "Reset hunk" })
map("n", "<leader>hb", gs("blame_line"), { desc = "Blame line" })
