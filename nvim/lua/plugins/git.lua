---@diagnostic disable-next-line: undefined-global
local chars, fchars = vim.g.chars, vim.opt.fillchars:get()
local utils         = require('utils')

return {
	{
		'lewis6991/gitsigns.nvim',
		dependencies = {
			{
				'nvim-lua/plenary.nvim',
			},
		},
		opts         = {
			signs                        = {
				add          = { text = fchars.vert },
				change       = { text = fchars.vert },
				delete       = { text = chars.bottom },
				topdelete    = { text = chars.top },
				changedelete = { text = fchars.eob },
				untracked    = { text = chars.dashed.vert },
			},
			signs_staged                 = {
				add          = { text = fchars.vert },
				change       = { text = fchars.vert },
				delete       = { text = chars.bottom },
				topdelete    = { text = chars.top },
				changedelete = { text = fchars.eob },
				untracked    = { text = chars.dashed.vert },
			},
			signs_staged_enable          = true,
			signcolumn                   = true,
			numhl                        = true,
			linehl                       = false,
			word_diff                    = false,
			watch_gitdir                 = {
				interval     = 1000,
				follow_files = true,
			},
			diff_opts                    = {
				internal         = true,
				algorithm        = 'histogram',
				indent_heuristic = true,
				linematch        = 60,
			},
			attach_to_untracked          = true,
			current_line_blame           = true,
			current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',
			current_line_blame_opts      = {
				virt_text         = true,
				virt_text_pos     = 'right_align', -- 'eol' | 'overlay' | 'right_align'
				delay             = 1000,
				ignore_whitespace = false,
			},
			sign_priority                = 6,
			update_debounce              = 100,
			status_formatter             = nil, -- Use default
			max_file_length              = 40000,
		},
		event        = { 'UIEnter' },
		keys         = function(_, keys)
			-- which.add {
			-- 	{ '<leader>g',  group = 'Gitsigns...', mode = { 'n', 'v' } },
			-- 	{ '<leader>gt', group = 'toggle...' },
			-- }
			local g = function() return require('gitsigns') end
			return utils.push(keys,
				{ ']c', function() g().nav_hunk('next') end, mode = { 'n' }, desc = 'next hunk' },
				{ '[c', function() g().nav_hunk('prev') end, mode = { 'n' }, desc = 'previous hunk' },
				{ 'ih', g().select_hunk, mode = { 'o', 'x' }, desc = 'select hunk' },
				{ '<leader>gq', g().setloclist, mode = { 'n', 'v' }, desc = 'setloclist' },
				{ '<leader>gQ', function() g().setqflist('all') end, mode = { 'n', 'v' }, desc = 'setqflist for all' },
				{ '<leader>gr', g().reset_hunk, mode = { 'n', 'v' }, desc = 'reset hunk' },
				{ '<leader>gR', g().reset_buffer, mode = { 'n' }, desc = 'reset buffer' },
				{ '<leader>gs', g().stage_hunk, mode = { 'n', 'v' }, desc = 'stage hunk' },
				{ '<leader>gS', g().stage_buffer, mode = { 'n' }, desc = 'stage buffer' },
				{ '<leader>gu', g().undo_stage_hunk, mode = { 'n' }, desc = 'undo stage hunk' },
				{ '<leader>gp', g().preview_hunk, mode = { 'n' }, desc = 'preview hunk' },
				{ '<leader>gP', g().preview_hunk_inline, mode = { 'n' }, desc = 'preview hunk inline' },
				{ '<leader>gb', g().blame_line, mode = { 'n' }, desc = 'blame line' },
				{ '<leader>gB', function() g().blame_line { full = true } end, mode = { 'n' }, desc = 'blame line full' },
				{ '<leader>gd', g().diffthis, mode = { 'n' }, desc = 'diff this' },
				{ '<leader>gD', function() g().diffthis('~') end, mode = { 'n' }, desc = 'diff this ~' },
				{ '<leader>gtb', g().toggle_current_line_blame, mode = { 'n' }, desc = 'current line blame' },
				{ '<leader>gtd', g().toggle_deleted, mode = { 'n' }, desc = 'deleted' },
				{ '<leader>gtw', g().toggle_word_diff, mode = { 'n' }, desc = 'word diff' },
				{ '<leader>gtl', g().toggle_linehl, mode = { 'n' }, desc = 'line highlight' },
				{ '<leader>gtn', g().toggle_numhl, mode = { 'n' }, desc = 'line number highlight' },
				{ '<leader>gts', g().toggle_signs, mode = { 'n' }, desc = 'signs' }
			)
		end,
	},
	{
		'dlyongemallo/diffview-plus.nvim',
		opts  = {
			enhanced_diff_hl = true,
			view             = {
				default      = {
					layout = 'diff2_horizontal',
					winbar_info = true,
				},
				merge_tool   = {
					layout = 'diff4_mixed',
				},
				file_history = {
					layout      = 'diff2_horizontal',
					winbar_info = true,
				},
			},
		},
		event = { 'UIEnter' },
	},
}
