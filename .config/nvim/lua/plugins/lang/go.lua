return {
	{ "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "go" } } },
	{
		"mhartington/formatter.nvim",
		opts = {
			filetype = {
				go = {
					function()
						return require("formatter.filetypes.go").gofmt()
					end,
				},
			},
		},
	},
}
