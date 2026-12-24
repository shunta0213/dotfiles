-- Load order matters: mapleader must be set before lazy.nvim loads plugin keymaps.
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
