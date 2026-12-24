-- Plugin-specific keymaps live in each plugin spec (`keys = {...}`).
-- LSP keymaps live in plugins/lsp/lspconfig.lua (LspAttach).

-- Lazy
vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- Terminal
vim.keymap.set("n", "tt", "<cmd>belowright new<CR><cmd>terminal<CR>", { desc = "Open terminal" })
vim.keymap.set("t", "<esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
