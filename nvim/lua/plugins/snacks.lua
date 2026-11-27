---@diagnostic disable-next-line: undefined-global
local g, fchars    = vim.g, vim.opt.fillchars:get()
local icons, chars = g.icons, g.chars
local utils        = require('utils')

return {
	'folke/snacks.nvim',
	lazy = false,
	opts = {
		picker   = {
			enabled   = true,
			ui_select = true,
			layout    = {
				cycle  = true,
				preset = 'default',
				layout = {
					width  = utils.modalSize.width,
					height = utils.modalSize.height,
				},
			},
			sources   = {
				todo_comments = {
					hidden = true,
				},
				files         = {
					hidden  = true,
					ignored = true,
					follow  = true,
				},
				explorer      = {
					hidden        = true,
					ignored       = true,
					follow_file   = true,
					replace_netrw = false,
				},
				undo          = {
					win = {
						preview = {
							wo = {
								wrap = false,
							},
						},
					},
				},
				grep          = {
					hidden  = true,
					ignored = true,
				},
				ast_grep      = {
					title         = 'AST-grep',
					live          = true,
					supports_live = true,
					finder        = function(opts, ctx)
						if not ctx.filter.search or ctx.filter.search == '' then
							return {}
						end

						return require('snacks.picker.source.proc').proc(
							utils.merge(opts, {
								cmd       = 'ast-grep',
								args      = { 'run', '--json=stream', '--pattern', ctx.filter.search },
								transform = function(item)
									---@diagnostic disable-next-line: undefined-global
									local ok, data = vim.json.decode(item.text)
									if not ok or type(data) ~= 'table' or not data.file then
										return false
									end

									local start     = data.range and data.range.start or {}
									local line_text = (data.lines or data.text or ''):gsub('\n.*', '')

									item.file       = data.file
									item.pos        = { (start.line or 0) + 1, start.column or 0 }
									item.text       = string.format('%s:%d:%d: %s', data.file, item.pos[1],
										item.pos[2] + 1,
										line_text)
									item.line       = line_text
								end,
							}),
							ctx
						)
					end,
					format        = 'file',
					preview       = 'file',
				},
			},
		},
		notifier = {
			enabled     = true,
			timeout     = 3000,
			width       = { min = 50, max = 0.4 },
			style       = 'fancy',
			---@diagnostic disable-next-line: undefined-global
			level       = vim.log.levels.TRACE,
			icons       = {
				error = icons.diagnostic.error,
				warn  = icons.diagnostic.warn,
				info  = icons.diagnostic.info,
				debug = icons.diagnostic.debug,
				trace = icons.diagnostic.trace,
			},
			date_format = '%T',
		},
		indent   = {
			enabled = true,
			animate = {
				enabled = false,
			},
			indent  = {
				enabled      = true,
				char         = fchars.vert,
				only_scope   = false,
				only_current = false,
			},
			scope   = {
				enabled      = true,
				char         = fchars.vert,
				underline    = true,
				only_current = false,
			},
			chunk   = {
				enabled      = true,
				only_current = true,
				char         = {
					corner_top    = chars.corner.downright,
					corner_bottom = chars.corner.upright,
					horizontal    = fchars.horiz,
					vertical      = fchars.vert,
					arrow         = chars.arrow.right,
				},
			},
		},
	},
	keys = function(_, keys)
		local s = function() return require('snacks') end
		return utils.push(keys,
			{ '<leader>s<space>', function() s().picker.smart() end, mode = { 'n' }, desc = 'smart find files' },
			{ '<leader>S', function() s().picker() end, mode = { 'n' }, desc = 'Snacks Picker' },
			{ '<leader>sb', function() s().picker.buffers() end, mode = { 'n' }, desc = 'buffers' },
			{ '<leader>sd', function() s().picker.diagnostics() end, mode = { 'n' }, desc = 'diagnostics' },
			{ '<leader>sm', function() s().picker.marks() end, mode = { 'n' }, desc = 'marks' },
			{ '<leader>sr', function() s().picker.registers() end, mode = { 'n' }, desc = 'registers' },
			{ '<leader>sR', function() s().picker.resume() end, mode = { 'n' }, desc = 'Resume' },
			{ '<leader>sf', function() s().picker.lines() end, mode = { 'n' }, desc = 'current buffer Fuzzy find' },
			{ '<leader>sF', function() s().picker.files() end, mode = { 'n' }, desc = 'find Files' },
			{ '<leader>so', function() s().picker.recent() end, mode = { 'n' }, desc = 'Old (recent) files' },
			{ '<leader>st', function() s().picker.treesitter() end, mode = { 'n' }, desc = 'treesitter' },
			{ '<leader>sj', function() s().picker.jumps() end, mode = { 'n' }, desc = 'jumplist' },
			{ '<leader>sh', function() s().picker.command_history() end, mode = { 'n' }, desc = 'history' },
			{ '<leader>sc', function() s().picker.commands() end, mode = { 'n' }, desc = 'commands' },
			{ '<leader>sgc', function() s().picker.git_log() end, mode = { 'n' }, desc = 'commits' },
			{ '<leader>sgC', function() s().picker.git_log_file() end, mode = { 'n' }, desc = 'buffer commits' },
			{ '<leader>sgb', function() s().picker.git_branches() end, mode = { 'n' }, desc = 'branches' },
			{ '<leader>sgs', function() s().picker.git_status() end, mode = { 'n' }, desc = 'status' },
			{ '<leader>sgS', function() s().picker.git_stash() end, mode = { 'n' }, desc = 'stash' },
			{ '<leader>slr', function() s().picker.lsp_references() end, mode = { 'n' }, desc = 'references' },
			{ '<leader>sld', function() s().picker.lsp_definitions() end, mode = { 'n' }, desc = 'definitions' },
			{ '<leader>sli', function() s().picker.lsp_implementations() end, mode = { 'n' }, desc = 'implementations' },
			{ '<leader>sls', function() s().picker.lsp_symbols() end, mode = { 'n' }, desc = 'document symbols' },
			{ '<leader>slci', function() s().picker.lsp_incoming_calls() end, mode = { 'n' }, desc = 'incoming' },
			{ '<leader>slco', function() s().picker.lsp_outgoing_calls() end, mode = { 'n' }, desc = 'outgoing' },
			{ '<leader>sA', function() s().picker.pick('ast_grep') end, mode = { 'n' }, desc = 'AST-Grep' },
			{ '<leader>sG', function() s().picker.grep() end, mode = { 'n' }, desc = 'live Grep args' },
			{ '<leader>sN', function() s().picker.notifications() end, mode = { 'n' }, desc = 'Notify' },
			{ '<leader>sU', function() s().picker.undo() end, mode = { 'n' }, desc = 'Undo' },
			{ '<leader>sT', function() s().picker.todo_comments() end, mode = { 'n' }, desc = 'Todo-comments' }
		)
	end,
}
