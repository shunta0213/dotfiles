-- Language-specific parsers are added in plugins/lang/*.lua via `opts.ensure_installed`.
return {
	"nvim-treesitter/nvim-treesitter",
	version = false,
	build = ":TSUpdate",
	main = "nvim-treesitter.configs",
	event = { "BufReadPost", "BufNewFile" },
	cmd = { "TSUpdateSync", "TSInstall", "TSInstallSync", "TSUpdate" },
	dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
	opts_extend = { "ensure_installed" },
	opts = {
		highlight = { enable = true },
		indent = { enable = true },
		ensure_installed = {
			"bash",
			"vim",
			"vimdoc",
			"regex",
			"yaml",
			"markdown",
			"markdown_inline",
		},
	},
}
