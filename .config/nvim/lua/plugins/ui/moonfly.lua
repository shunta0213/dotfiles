-- Alternative colorscheme. Set `enabled = true` (and disable tokyonight) to use it.
return {
	"bluz71/vim-moonfly-colors",
	name = "moonfly",
	lazy = false,
	enabled = false,
	priority = 1000,
	config = function()
		vim.cmd.colorscheme("moonfly")
	end,
}
