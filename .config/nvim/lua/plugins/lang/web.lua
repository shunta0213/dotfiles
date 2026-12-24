-- JavaScript / TypeScript / JSON
return {
	{
		"nvim-treesitter/nvim-treesitter",
		opts = { ensure_installed = { "javascript", "typescript", "tsx", "json", "prisma" } },
	},
	{ "neovim/nvim-lspconfig", opts = { servers = { jsonls = {} } } },
	{
		"mhartington/formatter.nvim",
		opts = {
			filetype = {
				javascript = {
					function()
						return require("formatter.filetypes.javascript").prettier()
					end,
				},
				typescript = {
					function()
						return require("formatter.filetypes.typescript").prettier()
					end,
				},
			},
		},
	},
}
