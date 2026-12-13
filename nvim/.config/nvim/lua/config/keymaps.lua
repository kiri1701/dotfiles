local map = vim.keymap.set

for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
  map({ "n", "v" }, key, "<Nop>")
end

map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("n", "<C-h>", "<C-w>h")

map("n", "<leader>q", ":q!<CR>")
map("n", "<leader>t", ":term<CR>")
map("n", "<leader>s", "<C-w>s")
map("n", "<leader>v", "<C-w>v")
map("n", "<leader>r", "<C-w>r")
map("n", "<leader>R", "<C-w>R")

map("n", "j", "gj")
map("n", "k", "gk")
map("n", "gj", "j")
map("n", "gk", "k")

map("n", "+", "<C-a>")
map("n", "-", "<C-x>")
map("i", "jj", "<Esc>", { silent = true })

map("n", "gd", vim.lsp.buf.definition)
map("n", "gy", vim.lsp.buf.type_definition)
map("n", "gi", vim.lsp.buf.implementation)
map("n", "gr", vim.lsp.buf.references)
map("n", "<F2>", vim.lsp.buf.rename)
map({ "n", "x" }, "<leader>F", function() require("conform").format({ lsp_format = "fallback" }) end)
map({ "n", "x" }, "<leader>a", vim.lsp.buf.code_action)
map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end)
map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end)
map("n", "K", function()
  if vim.bo.filetype == "vim" or vim.bo.filetype == "help" then
    vim.cmd("help " .. vim.fn.expand("<cword>"))
  else
    vim.lsp.buf.hover()
  end
end)

map("n", "-", "<cmd>Oil<CR>")
map("n", "<C-w>f", "<cmd>Oil<CR>")
map("n", "<leader>e", "<cmd>Neotree toggle filesystem left<CR>")

map({ "n", "x", "o" }, "m", function() require("flash").jump() end)
map({ "n", "x", "o" }, "M", function() require("flash").treesitter() end)
