-- vscode-neovim 用。プラグインと LSP は読まない。
-- 言語機能は VS Code（ty / tsserver / gopls / rust-analyzer）側。
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set
local vscode = require("vscode")

local function action(name)
  return function()
    vscode.action(name)
  end
end

for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
  map({ "n", "v" }, key, "<Nop>")
end

map("n", "j", "gj")
map("n", "k", "gk")
map("n", "gj", "j")
map("n", "gk", "k")
map("n", "+", "<C-a>")
map("i", "jj", "<Esc>", { silent = true })

map("n", "<C-h>", action("workbench.action.navigateLeft"))
map("n", "<C-l>", action("workbench.action.navigateRight"))
map("n", "<leader>q", action("workbench.action.closeActiveEditor"))

map("n", "gd", action("editor.action.revealDefinition"))
map("n", "gy", action("editor.action.goToTypeDefinition"))
map("n", "gi", action("editor.action.goToImplementation"))
map("n", "gr", action("editor.action.goToReferences"))
map("n", "K", action("editor.action.showHover"))
map("n", "<F2>", action("editor.action.rename"))
map("n", "<leader>F", action("editor.action.formatDocument"))
map("x", "<leader>F", action("editor.action.formatSelection"))
map({ "n", "x" }, "<leader>a", action("editor.action.quickFix"))
map("n", "]d", action("editor.action.marker.next"))
map("n", "[d", action("editor.action.marker.prev"))
map("n", "<leader>d", action("workbench.actions.view.problems"))
map("n", "<leader>o", action("workbench.action.gotoSymbol"))

map("n", "<C-d>f", action("workbench.action.quickOpen"))
map("n", "<C-d>r", action("workbench.action.quickOpen"))
map("n", "<C-d>a", action("workbench.action.quickOpen"))
map("n", "<C-d>b", action("workbench.action.showAllEditors"))
map("n", "<C-d>gr", action("workbench.action.findInFiles"))
