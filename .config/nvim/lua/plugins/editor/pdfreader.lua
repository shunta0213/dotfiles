return {
	"r-pletnev/pdfreader.nvim",
	lazy = false,
	dependencies = {
		{ "folke/snacks.nvim", opts = {} },
		"nvim-telescope/telescope.nvim",
	},
	config = function()
		-- tmux alone does not guarantee that the terminal can display images.
		require("pdfreader.validation").is_supported_terminal = function()
			local env = require("snacks.image.terminal").env()
			return env.supported == true and env.placeholders == true
		end
		require("pdfreader").setup()
	end,
}
