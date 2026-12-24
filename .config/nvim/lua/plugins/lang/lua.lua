return {
	{ "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "lua", "luadoc" } } },
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				lua_ls = {
					settings = {
						Lua = {
							workspace = { checkThirdParty = false },
							completion = { callSnippet = "Replace" },
						},
					},
				},
			},
		},
	},
	{ "stevearc/conform.nvim", opts = { formatters_by_ft = { lua = { "stylua" } } } },
	{ "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = { "stylua" } } },
	-- Neovim Lua API completion (successor of neodev.nvim)
	{ "folke/lazydev.nvim", ft = "lua", opts = {} },
}
