return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	cmd = "Neotree",
	keys = {
		{
			"<leader>fe",
			function()
				require("neo-tree.command").execute({
					toggle = true,
					dir = vim.fs.root(0, ".git") or vim.uv.cwd(),
				})
			end,
			desc = "Explorer NeoTree (root dir)",
		},
	},
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	opts = {
		window = {
			width = 30,
		},
	},
}
