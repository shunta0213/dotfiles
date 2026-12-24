-- snacks.nvim: small UI utilities (also used by pdfreader.nvim for images).
return {
	"folke/snacks.nvim",
	lazy = false,
	priority = 1000,
	opts = {
		input = { enabled = true }, -- nicer vim.ui.input (rename, ...)
		picker = { enabled = true, ui_select = true }, -- nicer vim.ui.select (code actions, flutter-tools, ...)
	},
}
