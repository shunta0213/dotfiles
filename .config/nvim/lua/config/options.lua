vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local options = {
	tabstop = 2,
	shiftwidth = 2,
	number = true,
	relativenumber = true,
	fileencoding = "utf-8",
	clipboard = "unnamedplus", -- Linux needs xclip / wl-clipboard
	showmode = false,
	wrap = false,
	autoindent = true,
	smartindent = true,
	expandtab = true,
}

for option, value in pairs(options) do
	vim.opt[option] = value
end
