local augroup = vim.api.nvim_create_augroup("user_config", { clear = true })

-- Terminal
vim.api.nvim_create_autocmd("TermOpen", {
	group = augroup,
	callback = function()
		vim.cmd("startinsert")
		vim.cmd("setlocal nonumber norelativenumber")
	end,
})
