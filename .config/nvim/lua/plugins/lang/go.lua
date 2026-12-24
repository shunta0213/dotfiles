return {
	{ "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "go" } } },
	-- gofmt comes with Go itself
	{ "stevearc/conform.nvim", opts = { formatters_by_ft = { go = { "gofmt" } } } },
}
