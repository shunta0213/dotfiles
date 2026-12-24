return {
	{
		"mason-org/mason.nvim",
		cmd = "Mason",
		keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
		build = ":MasonUpdate",
		opts = {},
	},
	-- Install formatters / linters with mason.
	-- Tools are added in plugins/lang/*.lua via `opts.ensure_installed`.
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		event = "VeryLazy",
		dependencies = { "mason-org/mason.nvim" },
		opts_extend = { "ensure_installed" },
		opts = {
			ensure_installed = {},
			run_on_start = true,
		},
	},
}
