---@diagnostic disable: undefined-global
vim.loader.enable()

require('globals')
require('options')
require('experiments')
require('filetypes')
require('diagnostics')

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'

if not vim.uv.fs_stat(lazypath) then
	vim.fn.system {
		'git',
		'clone',
		'--filter=blob:none',
		'--single-branch',
		'https://github.com/folke/lazy.nvim.git',
		lazypath
	}
end

vim.opt.runtimepath:prepend(lazypath)
---@diagnostic enable: undefined-global

local utils = require('utils')
require('lazy').setup('plugins', {
	defaults = {
		lazy = false,
	},
	ui       = {
		---@todo remove
		---@see https://github.com/folke/lazy.nvim/issues/1951
		---@diagnostic disable-next-line: undefined-global
		border = vim.o.winborder,
		size   = utils.modalSize,
	},
	diff     = {
		cmd = 'diffview.nvim',
	},
})

require('autocmds').init()
require('keymaps').init()
