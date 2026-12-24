return {
	"r-pletnev/pdfreader.nvim",
	lazy = false,
	dependencies = {
		{
			"folke/snacks.nvim",
			opts = {
				image = {
					enabled = false,
					-- PDFReader owns file loading and page navigation.
					formats = {},
					doc = { enabled = false },
				},
			},
		},
		"nvim-telescope/telescope.nvim",
	},
	config = function()
		local terminal = require("snacks.image.terminal")
		-- iTerm2 3.7+ supports Kitty graphics, including Unicode placeholders.
		-- Register it before multiplexers so their restrictions still apply.
		table.insert(terminal.envs(), 1, {
			name = "iterm2",
			terminal = "iterm2",
			env = { TERM_PROGRAM = "iTerm.app" },
			supported = true,
			placeholders = true,
		})
		-- tmux alone does not guarantee that the terminal can display images.
		require("pdfreader.validation").is_supported_terminal = function()
			local env = terminal.env()
			return env.supported == true and env.placeholders == true
		end
		require("pdfreader").setup()
	end,
}
