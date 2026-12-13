vim.diagnostic.config({ virtual_text = true, severity_sort = true })
vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
vim.lsp.enable({ "lua_ls", "pyright" })
