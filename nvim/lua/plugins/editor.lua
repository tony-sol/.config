---@diagnostic disable-next-line: undefined-global
local fchars = vim.opt.fillchars:get()
local utils  = require('utils')

return {
	{
		'numToStr/Comment.nvim',
		event = { 'UIEnter' },
		opts  = {
			ignore = '^(%s*)$',
		},
	},
	{
		'kylechui/nvim-surround',
		event = { 'UIEnter' },
		opts  = {
		},
	},
	{
		'windwp/nvim-autopairs',
		event = { 'InsertEnter' },
		opts  = {
			disable_in_macro = true,
			check_ts         = true,
		},
	},
	{
		'windwp/nvim-ts-autotag',
		event        = { 'BufReadPre', 'BufNewFile' },
		dependencies = {
			{
				'nvim-treesitter/nvim-treesitter',
			},
		},
		opts         = {
			opts = {
				enable_close          = true,
				enable_rename         = true,
				enable_close_on_slash = true,
			},
		},
	},
	{
		'nvim-tree/nvim-tree.lua',
		dependencies = {
			{
				'nvim-tree/nvim-web-devicons',
			},
		},
		opts         = {
			on_attach                          = 'default',
			hijack_cursor                      = false,
			auto_reload_on_write               = true,
			disable_netrw                      = false,
			hijack_netrw                       = true,
			hijack_unnamed_buffer_when_opening = false,
			root_dirs                          = {},
			prefer_startup_root                = false,
			sync_root_with_cwd                 = true,
			reload_on_bufenter                 = false,
			respect_buf_cwd                    = false,
			select_prompts                     = false,
			view                               = {
				centralize_selection        = true,
				preserve_window_proportions = true,
				number                      = true,
				relativenumber              = true,
				width                       = utils.defaultSidebarSize(),
			},
			renderer                           = {
				add_trailing           = true,
				highlight_git          = true,
				highlight_opened_files = 'all',
				highlight_modified     = 'all',
				indent_markers         = {
					enable = true,
					icons  = {
						corner = utils.chars.corner.upright,
						edge   = fchars.vert,
						item   = fchars.vert,
						bottom = fchars.horiz,
						none   = utils.chars.none,
					},
				},
				special_files          = { 'Makefile', 'README.md', 'readme.md' },
				icons                  = {
					git_placement      = 'before',
					modified_placement = 'before',
					glyphs             = {
						modified = '●',
						git      = {
							unmerged  = '',
							deleted   = '',
							renamed   = '󰁕',
							untracked = '',
							ignored   = '',
							unstaged  = '󰄱',
							staged    = '',
						},
					},
				},
			},
			hijack_directories                 = {
				enable    = true,
				auto_open = true,
			},
			update_focused_file                = {
				enable      = true,
				update_root = true,
				ignore_list = {},
			},
			diagnostics                        = {
				enable            = true,
				show_on_dirs      = true,
				show_on_open_dirs = true,
			},
			filters                            = {
				git_ignored = false,
				dotfiles    = false,
				git_clean   = false,
				no_buffer   = false,
				custom      = {},
				exclude     = {},
			},
			modified                           = {
				enable            = true,
				show_on_dirs      = true,
				show_on_open_dirs = true,
			},
			trash                              = {
				cmd = 'trash',
			},
			tab                                = {
				sync = {
					open   = true,
					close  = true,
					ignore = {},
				},
			},
			bookmarks                          = {
				persist = true,
			},
			experimental                       = {},
		}
	},
	{
		'lewis6991/gitsigns.nvim',
		event        = { 'UIEnter' },
		dependencies = {
			{
				'nvim-lua/plenary.nvim',
			},
		},
		opts         = {
			signs                        = {
				add          = { text = fchars.vert },
				change       = { text = fchars.vert },
				changedelete = { text = fchars.eob },
				delete       = { text = utils.chars.bottom },
				topdelete    = { text = utils.chars.top },
				untracked    = { text = utils.chars.dashed.vert },
			},
			signcolumn                   = true,
			numhl                        = true,
			linehl                       = false,
			word_diff                    = false,
			watch_gitdir                 = {
				interval     = 1000,
				follow_files = true,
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
	},
	{
		'smoka7/hop.nvim',
		lazy = true,
		opts = {
		},
	},
	{
		'kevinhwang91/nvim-ufo',
		dependencies = {
			{
				'kevinhwang91/promise-async',
			},
		},
		opts         = {
			preview                   = {
				win_config = {
					border   = {
						-- [ "╔", "═" ,"╗", "║", "╝", "═", "╚", "║" ]
						'', fchars.horiz, '', '', '', fchars.horiz, '', ''
					},
					winblend = 0,
				},
				mappings   = {
					scrollU = '<C-u>',
					scrollD = '<C-d>',
					jumpTop = '[',
					jumpBot = ']',
				}
			},
			---@param bufnr integer
			---@param filetype string file type
			---@param buftype string buffer type
			---@return string[]|function|nil
			---@diagnostic disable-next-line: unused-local
			provider_selector         = function(bufnr, filetype, buftype)
				---@param bufnr integer
				---@diagnostic disable-next-line: redefined-local
				return function(bufnr)
					local ufo     = require('ufo')
					local promise = require('promise')
					return require('ufo').getFolds(bufnr, 'lsp')
						---@diagnostic disable-next-line: unused-local
						:catch(function(err) return ufo.getFolds(bufnr, 'treesitter') end)
						---@diagnostic disable-next-line: unused-local
						:catch(function(err) return ufo.getFolds(bufnr, 'indent') end)
						:catch(function(err) return promise.reject(err) end)
				end
			end,
			enable_get_fold_virt_text = false,
			---@param virtText table
			---@param lnum integer
			---@param endLnum integer
			---@param width integer
			---@param truncate fun(str: string, width: number): string
			fold_virt_text_handler    = function(virtText, lnum, endLnum, width, truncate)
				---@diagnostic disable-next-line: undefined-global
				local fn          = vim.fn
				local newVirtText = {}
				local suffix      = (' %s %d '):format(utils.chars.arrow.downleft, endLnum - lnum)
				local sufWidth    = fn.strdisplaywidth(suffix)
				local targetWidth = width - sufWidth
				local curWidth    = 0
				for _, chunk in ipairs(virtText) do
					local chunkText  = chunk[1]
					local chunkWidth = fn.strdisplaywidth(chunkText)
					if targetWidth > curWidth + chunkWidth then
						table.insert(newVirtText, chunk)
					else
						chunkText = truncate(chunkText, targetWidth - curWidth)
						local hlGroup = chunk[2]
						table.insert(newVirtText, { chunkText, hlGroup })
						chunkWidth = fn.strdisplaywidth(chunkText)
						-- str width returned from truncate() may less than 2nd argument, need padding
						if curWidth + chunkWidth < targetWidth then
							suffix = suffix .. (' '):rep(targetWidth - curWidth - chunkWidth)
						end
						break
					end
					curWidth = curWidth + chunkWidth
				end
				table.insert(newVirtText, { suffix })
				return newVirtText
			end,
		},
	},
	{
		'hedyhli/outline.nvim',
		lazy = true,
		dependencies = {
			{
				'neovim/nvim-lspconfig',
			},
			{
				'epheien/outline-treesitter-provider.nvim',
			},
		},
		opts = {
			symbols        = {
				filter = {
				},
			},
			symbol_folding = {
				autofold_depth    = 1,
				auto_unfold       = {
					only = 2,
				},
				auto_unfold_hover = true,
				markers           = {
					fchars.foldclose,
					fchars.foldopen,
				},
			},
			guides         = {
				enabled = true,
				markers = {
					bottom     = utils.chars.corner.upright,
					middle     = fchars.vertright,
					vertical   = fchars.vert,
					horizontal = fchars.horiz,
				},
			},
			preview_window = {
				auto_preview = false,
			},
			outline_window = {
				width                 = utils.defaultSidebarSize(),
				relative_width        = true,
				position              = 'right',
				wrap                  = false,
				auto_close            = false,
				show_numbers          = true,
				show_relative_numbers = true,
				show_cursorline       = true,
			},
			outline_items  = {
				show_symbol_details    = true,
				show_symbol_lineno     = true,
				highlight_hovered_item = true,
			},
			provider       = {
				priority = {
					'lsp',
					'treesitter',
					'markdown',
					'norg',
				},
			},
		},
	},
	{
		'folke/todo-comments.nvim',
		event        = { 'UIEnter' },
		dependencies = {
			{
				'nvim-lua/plenary.nvim',
			},
		},
		opts         = {
			keywords  = (function(keywords)
				for key, val in pairs(keywords) do
					local alt_lower = { key:sub(1, 1):upper() .. key:sub(2):lower(), key:lower() }
					for _, alt in pairs(val.alt) do
						table.insert(alt_lower, alt:sub(1, 1):upper() .. alt:sub(2):lower())
						table.insert(alt_lower, alt:lower())
					end
					for _, alt in pairs(alt_lower) do
						table.insert(val.alt, alt)
					end
				end
				return keywords
			end
			) {
				URL  = {
					icon = '', color = 'hint', alt = { 'LINK' }
				},
				DOC  = {
					icon = '', color = 'info', alt = { 'DOCS', 'SEE' }
				},
				FIX  = {
					icon = '', color = 'error', alt = { 'FIXME', 'BUG', 'FIXIT', 'ISSUE' }
				},
				TODO = {
					icon = '', color = 'info', alt = {}
				},
				HACK = {
					icon = '', color = 'warning', alt = {}
				},
				WARN = {
					icon = '', color = 'warning', alt = { 'WARNING', 'XXX' }
				},
				PERF = {
					icon = '', color = 'default', alt = { 'OPTIM', 'PERFORMANCE', 'OPTIMIZE' }
				},
				NOTE = {
					icon = '', color = 'hint', alt = { 'INFO' }
				},
				TEST = {
					icon = '', color = 'test', alt = { 'TESTING', 'PASSED', 'FAILED' },
				},
			}
			,
			gui_style = {
				fg = 'bold',
				bg = 'bold',
			},
			highlight = {
				multiline = false,
				before    = '',
				after     = 'fg',
				keyword   = 'bg',
				pattern   = {
					[[(\@(KEYWORDS)[\s*:]?)]],
					[[((KEYWORDS)\s*:)]],
				},
			},
			search    = {
				command = 'rg',
				args    = {
					'--color=never',
					'--no-heading',
					'--with-filename',
					'--line-number',
					'--column',
					'--ignore-case',
				},
				pattern = [[(\@(KEYWORDS)\s*:?)|((KEYWORDS)\s*:)]],
			},
		},
	},
	{
		'folke/trouble.nvim',
		event = { 'UIEnter' },
		opts  = {
		},
	},
	{
		'folke/which-key.nvim',
		event = { 'UIEnter' },
		opts  = {
			preset = 'modern',
		},
	},
	{
		'nvim-telescope/telescope.nvim',
		event        = { 'UIEnter' },
		dependencies = {
			{
				'nvim-lua/plenary.nvim',
			},
			{
				'nvim-telescope/telescope-file-browser.nvim',
			},
			{
				'nvim-telescope/telescope-live-grep-args.nvim',
			},
			{
				'nvim-telescope/telescope-dap.nvim',
			},
			{
				'nvim-telescope/telescope-ui-select.nvim',
			},
			{
				'nvim-telescope/telescope-symbols.nvim',
			},
			{
				'debugloop/telescope-undo.nvim',
			},
			{
				'marskey/telescope-sg',
			},
		},
		config       = function()
			local telescope        = require('telescope')
			local telescope_config = require('telescope.config')
			telescope.setup {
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
					vimgrep_arguments = utils.push(telescope_config.values.vimgrep_arguments,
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
			}
			telescope.load_extension('file_browser')
			telescope.load_extension('live_grep_args')
			telescope.load_extension('dap')
			telescope.load_extension('notify')
			telescope.load_extension('todo-comments')
			telescope.load_extension('ui-select')
			telescope.load_extension('undo')
			telescope.load_extension('ast_grep')
		end
	},
}
