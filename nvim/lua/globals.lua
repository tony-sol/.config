-- @doc only vim.g here

---@diagnostic disable-next-line: undefined-global
local g           = vim.g

-- Setup <leader> key
g.mapleader       = '\\'
g.maplocalleader  = '\\'

-- netrw settings
g.netrw_liststyle = 3
g.netrw_banner    = 0
g.netrw_winsize   = 20

-- custom chars
g.chars           = {
	none   = ' ',
	arrow  = {
		up        = '󰁝', -- nf-md-arrow_up
		upright   = '󰁜', -- nf-md-arrow_top_right
		right     = '󰁔', -- nf-md-arrow_right
		downright = '󰁃', -- nf-md-arrow_bottom_right
		down      = '󰁅', -- nf-md-arrow_down
		downleft  = '󰁂', -- nf-md-arrow_bottom_left
		left      = '󰁍', -- nf-md-arrow_left
		upleft    = '󰁛', -- nf-md-arrow_top_left
	},
	corner = {
		upright   = '╰', -- '└'
		upleft    = '╯', -- '┘'
		downright = '╭', -- '┌'
		downleft  = '╮', -- '┐'
	},
	dashed = {
		vert  = '┆',
		horiz = '┄',
	},
	heavy  = {
		vert  = '┃',
		horiz = '━',
	},
	top    = '‾',
	bottom = '_',
}

g.icons           = {
	diagnostic = {
		error = '', -- nf-fa-times_circle_o
		warn  = '', -- nf-oct-alert
		info  = '', -- nf-oct-info
		hint  = '', -- nf-fa-lightbulb
		trace = '', -- nf-oct-pencil
		debug = '', -- nf-oct-bug
	},
	git        = {
		unmerged  = '', -- nf-oct-git_merge
		deleted   = '', -- nf-oct-diff_removed
		renamed   = '', -- nf-oct-diff_renamed
		untracked = '', -- nf-oct-circle
		ignored   = '', -- nf-oct-diff_ignored
		unstaged  = '', -- nf-oct-diff_modified
		staged    = '', -- nf-oct-checkbox
	},
	folder     = {
		default      = '󰉋', -- nf-md-folder
		open         = '󰝰', -- nf-md-folder_open
		empty        = '󰉖', -- nf-md-folder_outline
		empty_open   = '󰷏', -- nf-md-folder_open_outline
		symlink      = '󰌷', -- nf-md-link
		symlink_open = '󰌹', -- nf-md-link_variant
	},
	file       = {
		default  = '󰈔', -- nf-md-file
		symlink  = '󱅷', -- nf-md-file_link
		bookmark = '󰃀', -- nf-md-bookmark
		modified = '󱇧', -- nf-md-file_edit
		hidden   = '󰘓', -- nf-md-file_hidden
	},
	sign       = {
		link = '',
		doc  = '',
		bug  = '',
		todo = '',
		hack = '',
		warn = '',
		perf = '',
		info = '',
		test = '',
	},
}
