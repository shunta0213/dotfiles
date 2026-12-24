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
	{
		"mhartington/formatter.nvim",
		opts = {
			filetype = {
				lua = {
					function()
						return require("formatter.filetypes.lua").stylua()
					end,
				},
			},
		},
	},
	-- Neovim Lua API completion (successor of neodev.nvim)
	{ "folke/lazydev.nvim", ft = "lua", opts = {} },
}
