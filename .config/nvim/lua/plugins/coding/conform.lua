-- Formatters per filetype are added in plugins/lang/*.lua via `opts.formatters_by_ft`.
-- Formatter binaries are installed by mason-tool-installer (see plugins/lsp/mason.lua).
return {
	"stevearc/conform.nvim",
	event = "BufWritePre",
	cmd = "ConformInfo",
	keys = {
		{
			"<leader>fo",
			function()
				require("conform").format({ async = true })
			end,
			mode = { "n", "v" },
			desc = "Format",
		},
	},
	opts = {
		formatters_by_ft = {
			-- every filetype
			["*"] = { "trim_whitespace" },
		},
		format_on_save = { timeout_ms = 1000 },
	},
}
