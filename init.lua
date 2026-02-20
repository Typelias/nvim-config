-- Important globals
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.clipboard = "unnamedplus"

require("config.keymap")
require("config.options")


-- Plugin setup
require("plugins") -- Vim pack
vim.cmd("colorscheme tokyonight")
require("config.plugin.bufferline") -- Config for bufferline
require("config.plugin.snacks") -- Config for snacks 
require("config.plugin.lsp") -- Config for lsp 
require("config.plugin.blink") -- Config for blink 
require("config.plugin.treesitter") -- Config for treesitter 
require("config.plugin.format") -- Config for formatting 
require("config.plugin.xcodebuild") -- Config for xcodebuild 
require("config.plugin.textobjects") -- Config for textobjects 
