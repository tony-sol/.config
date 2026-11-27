-- @note here are some plugins that i don't use anymore,
-- but i'd hate to loose their configs in git history

---@diagnostic disable-next-line: undefined-global
local icons = vim.g.icons
local utils = require('utils')

return {
	{
		-- @link https://github.com/folke/snacks.nvim/blob/main/docs/picker.md
		-- @see Snacks.picker
		'nvim-telescope/telescope.nvim',
		enabled      = false,
		dependencies = {
			{
				'nvim-lua/plenary.nvim',
			},
			{
				'nvim-telescope/telescope-file-browser.nvim',
				enabled = false,
			},
			{
				'nvim-telescope/telescope-live-grep-args.nvim',
				enabled = false,
			},
			{
				'nvim-telescope/telescope-dap.nvim',
				enabled = false,
			},
			{
				'nvim-telescope/telescope-ui-select.nvim',
				enabled = false,
			},
			{
				'nvim-telescope/telescope-symbols.nvim',
				enabled = false,
			},
			{
				'debugloop/telescope-undo.nvim',
				enabled = false,
			},
			{
				'marskey/telescope-sg',
				enabled = false,
			},
		},
		opts         = function(_, opts)
			local config = require('telescope.config')
			return utils.merge(opts, {
				defaults   = {
					scroll_strategy   = 'cycle',
					sorting_strategy  = 'ascending',
					layout_strategy   = 'horizontal',
					layout_config     = {
						horizontal = utils.merge(utils.modalSize, {
							prompt_position = 'top',
							preview_width   = utils.modalSize.width,
						}),
						vertical   = utils.merge(utils.modalSize, {
							prompt_position = 'top',
							preview_height  = utils.modalSize.width,
							mirror          = true,
						}),
					},
					vimgrep_arguments = utils.push(config.values.vimgrep_arguments,
						'--trim',
						'--hidden',
						'--no-ignore'
					),
				},
				pickers    = {
					find_files  = {
						find_command     = { 'fd' },
						follow           = true,
						hidden           = true,
						no_ignore        = true,
						no_ignore_parent = true,
					},
					colorscheme = {
						enable_preview = true,
					},
				},
				extensions = {
					['file_browser']   = {
						prompt_path       = true,
						grouped           = true,
						hidden            = {
							file_browser   = true,
							folder_browser = true,
						},
						respect_gitignore = false,
					},
					['live_grep_args'] = {},
					['dap']            = {},
					['notify']         = {},
					['todo-comments']  = {},
					['ui-select']      = {},
					['undo']           = {},
					['ast_grep']       = {
						command         = { 'sg', '--json=stream' },
						grep_open_files = false,
						lang            = nil,
					},
				},
			})
		end,
		config       = function(_, opts)
			local telescope = require('telescope')
			telescope.setup(opts)
			telescope.load_extension('file_browser')
			telescope.load_extension('live_grep_args')
			telescope.load_extension('dap')
			telescope.load_extension('notify')
			telescope.load_extension('todo-comments')
			telescope.load_extension('ui-select')
			telescope.load_extension('undo')
			telescope.load_extension('ast_grep')
		end,
		event        = { 'UIEnter' },
		keys         = function(_, keys)
			local t = {
				command    = function() return require('telescope.command') end,
				builtin    = function() return require('telescope.builtin') end,
				extensions = function() return require('telescope').extensions end
			}
			return utils.push(keys,
				{ '<leader>T', t.command().load_command, mode = { 'n' }, desc = 'Telescope' },
				{ '<leader>tb', t.builtin().buffers, mode = { 'n' }, desc = 'buffers' },
				{ '<leader>td', t.builtin().diagnostics, mode = { 'n' }, desc = 'diagnostics' },
				{ '<leader>tm', t.builtin().marks, mode = { 'n' }, desc = 'marks' },
				{ '<leader>tr', t.builtin().registers, mode = { 'n' }, desc = 'registers' },
				{ '<leader>tR', t.builtin().resume, mode = { 'n' }, desc = 'Resume' },
				{ '<leader>tf', t.builtin().current_buffer_fuzzy_find, mode = { 'n' }, desc = 'current buffer Fuzzy find' },
				{ '<leader>tF', t.builtin().find_files, mode = { 'n' }, desc = 'find Files' },
				{ '<leader>to', t.builtin().oldfiles, mode = { 'n' }, desc = 'Old (recent) files' },
				{ '<leader>tt', t.builtin().treesitter, mode = { 'n' }, desc = 'treesitter' },
				{ '<leader>tj', t.builtin().jumplist, mode = { 'n' }, desc = 'jumplist' },
				{ '<leader>th', t.builtin().command_history, mode = { 'n' }, desc = 'history' },
				{ '<leader>tc', t.builtin().commands, mode = { 'n' }, desc = 'commands' },
				{ '<leader>tgc', t.builtin().git_commits, mode = { 'n' }, desc = 'commits' },
				{ '<leader>tgC', t.builtin().git_bcommits, mode = { 'n' }, desc = 'buffer commits' },
				{ '<leader>tgb', t.builtin().git_branches, mode = { 'n' }, desc = 'branches' },
				{ '<leader>tgs', t.builtin().git_status, mode = { 'n' }, desc = 'status' },
				{ '<leader>tgS', t.builtin().git_stash, mode = { 'n' }, desc = 'stash' },
				{ '<leader>tlr', t.builtin().lsp_references, mode = { 'n' }, desc = 'references' },
				{ '<leader>tld', t.builtin().lsp_definitions, mode = { 'n' }, desc = 'definitions' },
				{ '<leader>tli', t.builtin().lsp_implementations, mode = { 'n' }, desc = 'implementations' },
				{ '<leader>tls', t.builtin().lsp_document_symbols, mode = { 'n' }, desc = 'document symbols' },
				{ '<leader>tlci', t.builtin().lsp_incoming_calls, mode = { 'n' }, desc = 'incoming' },
				{ '<leader>tlco', t.builtin().lsp_outgoing_calls, mode = { 'n' }, desc = 'outgoing' },
				{ '<leader>tG', t.extensions()['live_grep_args'].live_grep_args, mode = { 'n' }, desc = 'live Grep args' },
				{ '<leader>tN', t.extensions()['notify'].notify, mode = { 'n' }, desc = 'Notify' },
				{ '<leader>tU', t.extensions()['undo'].undo, mode = { 'n' }, desc = 'Undo' },
				{ '<leader>tT', t.extensions()['todo-comments'].todo, mode = { 'n' }, desc = 'Todo-comments' },
				{ '<leader>tA', t.extensions()['ast_grep'].ast_grep, mode = { 'n' }, desc = 'AST-grep' }
			)
		end,
	},
	{
		-- @link https://github.com/folke/snacks.nvim/blob/main/docs/notifier.md
		-- @see Snacks.notifier
		'rcarriga/nvim-notify',
		enabled = false,
		opts    = {
			-- @note make background transparent
			background_colour = '#000000',
			fps               = 60,
			icons             = {
				DEBUG = icons.diagnostic.debug,
				ERROR = icons.diagnostic.error,
				INFO  = icons.diagnostic.info,
				TRACE = icons.diagnostic.trace,
				WARN  = icons.diagnostic.warn,
			},
			---@diagnostic disable-next-line: undefined-global
			level             = vim.log.levels.INFO,
			minimum_width     = 50,
			render            = 'default',
			stages            = 'fade_in_slide_out',
			timeout           = 3000,
		},
		config  = function(_, opts)
			local notify = require('notify')
			notify.setup(opts)
			---@diagnostic disable-next-line: undefined-global
			vim.notify = notify
		end,
	},
	{
		-- @link https://github.com/folke/snacks.nvim/blob/main/docs/indent.md
		-- @see Snacks.indent
		'lukas-reineke/indent-blankline.nvim',
		enabled = false,
		event   = { 'UIEnter' },
		config  = function()
			---@diagnostic disable-next-line: undefined-global
			local fchars = vim.opt.fillchars:get()
			local ibl    = require('ibl')
			local hooks  = require('ibl.hooks')
			hooks.register(hooks.type.SCOPE_HIGHLIGHT, hooks.builtin.scope_highlight_from_extmark)
			hooks.register(hooks.type.WHITESPACE, hooks.builtin.hide_first_tab_indent_level)
			hooks.register(hooks.type.WHITESPACE, hooks.builtin.hide_first_space_indent_level)
			ibl.setup {
				indent = {
					char     = fchars.vert,
					tab_char = fchars.vert,
				},
				scope  = {
					show_start       = true,
					show_end         = true,
					show_exact_scope = true,
					include          = {
						node_type = {
							["*"] = { "*" },
						},
					},
				},
			}
		end
	},
}
