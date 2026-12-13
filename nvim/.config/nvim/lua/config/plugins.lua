local gh = function(repo) return "https://github.com/" .. repo end

vim.pack.add({
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  gh("ibhagwan/fzf-lua"),
  gh("stevearc/oil.nvim"),
  gh("folke/flash.nvim"),
  gh("nvim-mini/mini.nvim"),
  gh("stevearc/conform.nvim"),
  gh("lewis6991/gitsigns.nvim"),
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
  gh("nvim-lua/plenary.nvim"),
  gh("MunifTanjim/nui.nvim"),
  { src = gh("nvim-neo-tree/neo-tree.nvim"), version = vim.version.range("3") },
})

require("catppuccin").setup({ flavour = "mocha" })
vim.cmd.colorscheme("catppuccin-mocha")

require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

require("mini.pairs").setup()
require("mini.surround").setup()

require("oil").setup({
  default_file_explorer = true,
  view_options = { show_hidden = true },
})

require("neo-tree").setup({
  close_if_last_window = true,
  default_source = "filesystem",
  filesystem = {
    follow_current_file = { enabled = true },
    use_libuv_file_watcher = true,
    hijack_netrw_behavior = "disabled",
    filtered_items = { visible = true },
  },
  window = {
    position = "left",
    width = 32,
  },
})

require("fzf-lua").setup({})

require("blink.cmp").setup({
  keymap = { preset = "default" },
  sources = { default = { "lsp", "path", "snippets", "buffer" } },
  fuzzy = { implementation = "prefer_rust_with_warning" },
})

require("conform").setup({
  formatters_by_ft = {},
  format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
})

require("gitsigns").setup({
  on_attach = function(bufnr)
    local gs = require("gitsigns")
    local function map(mode, lhs, rhs)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr })
    end
    map("n", "]c", function() gs.nav_hunk("next") end)
    map("n", "[c", function() gs.nav_hunk("prev") end)
    map("n", "<leader>hs", gs.stage_hunk)
    map("n", "<leader>hr", gs.reset_hunk)
    map("n", "<leader>hp", gs.preview_hunk)
    map("n", "<leader>hb", function() gs.blame_line({ full = true }) end)
  end,
})

local map = vim.keymap.set
local fzf = require("fzf-lua")

map("n", "<C-d>b", fzf.buffers)
map("n", "<C-d>f", fzf.files)
map("n", "<C-d>r", fzf.files)
map("n", "<C-d>a", function() fzf.combine({ pickers = "buffers;files" }) end)
map("n", "<C-d>gr", fzf.live_grep)
map("n", "<C-d>,", fzf.grep_cword)
map("n", "<C-d>gs", function() fzf.live_grep({ resume = true }) end)
map("n", "<C-d>c", fzf.command_history)
map("n", "<leader>d", fzf.diagnostics_document)
map("n", "<leader>o", fzf.lsp_document_symbols)
map("n", "<leader>S", fzf.lsp_live_workspace_symbols)
