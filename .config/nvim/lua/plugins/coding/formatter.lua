-- Formatters per filetype are added in plugins/lang/*.lua via `opts.filetype`.
-- Each entry is a function, e.g.
--   filetype = { lua = { function() return require("formatter.filetypes.lua").stylua() end } }
return {
	"mhartington/formatter.nvim",
	event = { "BufReadPost", "BufNewFile" },
	cmd = { "Format", "FormatWrite" },
	keys = {
		{ "<leader>fo", "<cmd>FormatWrite<cr>", desc = "Format" },
	},
	opts = {
		logging = true,
		log_level = vim.log.levels.INFO,
		filetype = {
			-- default for any filetype
			["*"] = {
				function()
					return require("formatter.filetypes.any").remove_trailing_whitespace()
				end,
			},
		},
	},
	config = function(_, opts)
		require("formatter").setup(opts)

		-- Format on save
		vim.api.nvim_create_autocmd("BufWritePost", {
			group = vim.api.nvim_create_augroup("FormatAutoGroup", { clear = true }),
			command = "FormatWrite",
		})
	end,
}
