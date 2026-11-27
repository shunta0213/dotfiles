return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		{ "folke/neodev.nvim", opts = {} },
		{ "mason-org/mason.nvim", opts = {} },
		{ "mason-org/mason-lspconfig.nvim" },
		{ "hrsh7th/cmp-nvim-lsp" },
	},

	keys = { { "gd", vim.lsp.buf.definition, desc = "Go to definition" },
		{ "gD", vim.lsp.buf.declaration, desc = "Go to declaration" },
		{ "gr", vim.lsp.buf.references, desc = "References" },
		{ "gi", vim.lsp.buf.implementation, desc = "Implementation" },
		{ "K", vim.lsp.buf.hover, desc = "Hover" },
		{ "<leader>rn", vim.lsp.buf.rename, desc = "Rename" },
		{ "<leader>ca", vim.lsp.buf.code_action, desc = "Code Action" },
	},

	opts = {
		diagnostics = {
			underline = true,
			update_in_insert = false,
			virtual_text = {
				spacing = 4,
				source = "if_many",
				prefix = "●",
			},
			severity_sort = true,
		},

		servers = {
			jsonls = {},
			lua_ls = {
				settings = {
					Lua = {
						workspace = {
							checkThirdParty = false,
						},
						completion = {
							callSnippet = "Replace",
						},
					},
				},
			},
		},
	},

	config = function(_, opts)
		vim.diagnostic.config(vim.deepcopy(opts.diagnostics))

		local has_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
		local capabilities = vim.tbl_deep_extend(
			"force",
			vim.lsp.protocol.make_client_capabilities(),
			has_cmp and cmp_nvim_lsp.default_capabilities() or {}
		)

		require("mason").setup()

		local ensure_installed = vim.tbl_keys(opts.servers)

		require("mason-lspconfig").setup({
			ensure_installed = ensure_installed,
			automatic_enable = true,
		})

		for server, server_opts in pairs(opts.servers) do
			server_opts = server_opts == true and {} or server_opts
			server_opts.capabilities = vim.tbl_deep_extend("force", {}, capabilities, server_opts.capabilities or {})

			vim.lsp.config(server, server_opts)
		end
	end,
}
