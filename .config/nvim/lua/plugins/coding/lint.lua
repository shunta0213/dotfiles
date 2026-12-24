-- Linters per filetype are added in plugins/lang/*.lua via `opts.linters_by_ft`.
return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		linters_by_ft = {},
	},
	config = function(_, opts)
		local lint = require("lint")
		lint.linters_by_ft = opts.linters_by_ft

		vim.api.nvim_create_autocmd("BufWritePost", {
			group = vim.api.nvim_create_augroup("user_lint", { clear = true }),
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
