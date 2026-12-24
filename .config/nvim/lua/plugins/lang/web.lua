-- JavaScript / TypeScript / JSON
return {
	{
		"nvim-treesitter/nvim-treesitter",
		opts = { ensure_installed = { "javascript", "typescript", "tsx", "json", "prisma" } },
	},
	{ "neovim/nvim-lspconfig", opts = { servers = { jsonls = {} } } },
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
			},
		},
	},
	{ "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = { "prettier" } } },
}
