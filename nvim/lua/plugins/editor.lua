---@diagnostic disable-next-line: undefined-global
local icons, chars, fchars = vim.g.icons, vim.g.chars, vim.opt.fillchars:get()
local utils                = require('utils')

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
			prefer_startup_root                = true,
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
						corner = chars.corner.upright,
						edge   = fchars.vert,
						item   = fchars.vert,
						bottom = fchars.horiz,
						none   = chars.none,
					},
				},
				special_files          = { 'Makefile', 'README.md', 'readme.md' },
				icons                  = {
					bookmarks_placement   = 'signcolumn',
					diagnostics_placement = 'signcolumn',
					git_placement         = 'before',
					modified_placement    = 'after',
					hidden_placement      = 'after',
					symlink_arrow         = '  ', -- nf-fa-long_arrow_right
					glyphs                = {
						default  = icons.file.default,
						symlink  = icons.file.symlink,
						bookmark = icons.file.bookmark,
						modified = icons.file.modified,
						hidden   = icons.file.hidden,
						folder   = {
							arrow_closed = fchars.foldclose,
							arrow_open   = fchars.foldopen,
							default      = icons.folder.default,
							open         = icons.folder.open,
							empty        = icons.folder.empty,
							empty_open   = icons.folder.empty_open,
							symlink      = icons.folder.symlink,
							symlink_open = icons.folder.symlink_open,
						},
						git      = {
							unmerged  = icons.git.unmerged,
							deleted   = icons.git.deleted,
							renamed   = icons.git.renamed,
							untracked = icons.git.untracked,
							ignored   = icons.git.ignored,
							unstaged  = icons.git.unstaged,
							staged    = icons.git.staged,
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
		},
		lazy         = false,
		keys         = function(_, keys)
			local tree_api = function() return require('nvim-tree.api') end
			return utils.push(keys,
				{ '<leader>n', function() tree_api().tree.focus() end, mode = { 'n' }, desc = 'NvimTree' }
			)
		end,
	},
	{
		'smoka7/hop.nvim',
		opts = {
		},
		keys = function(_, keys)
			local hop = function() return require('hop') end
			return utils.push(keys,
				{ '<leader>hp', function() hop().hint_patterns() end, mode = { 'n' }, desc = 'by pattern' },
				{
					'<leader>hP',
					function() hop().hint_patterns { multi_windows = true } end,
					mode = { 'n' },
					desc = 'by Pattern multi-windows'
				},
				{ '<leader>hw', function() hop().hint_words() end, mode = { 'n' }, desc = 'by word' },
				{
					'<leader>hW',
					function() hop().hint_words { multi_windows = true } end,
					mode = { 'n' },
					desc = 'by Word multi-windows'
				},
				{ '<leader>hl', function() hop().hint_lines() end, mode = { 'n' }, desc = 'by line' },
				{
					'<leader>hL',
					function() hop().hint_lines { multi_windows = true } end,
					mode = { 'n' },
					desc = 'by Line multi-windows'
				},
				{ '<leader>hs', function() hop().hint_lines_skip_whitespace() end, mode = { 'n' }, desc = 'by line start',
				},
				{
					'<leader>hS',
					function() hop().hint_lines_skip_whitespace { multi_windows = true } end,
					mode = { 'n' },
					desc = 'by line Start multi-windows',
				}
			)
		end,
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
				local suffix      = (' %s %d '):format(chars.arrow.downleft, endLnum - lnum)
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
		lazy         = false,
		keys         = function(_, keys)
			local ufo = function() return require('ufo') end
			-- function() require('ufo.preview'):peekFoldedLinesUnderCursor() end,
			return utils.push(keys,
				{ 'zp', ufo().peekFoldedLinesUnderCursor, mode = { 'n' }, desc = 'Fold preview' }
			)
		end,
	},
	{
		'hedyhli/outline.nvim',
		dependencies = {
			{
				'neovim/nvim-lspconfig',
			},
			{
				'epheien/outline-treesitter-provider.nvim',
			},
		},
		opts         = {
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
					bottom     = chars.corner.upright,
					middle     = fchars.vert,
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
		keys         = function(_, keys)
			local outline = function() return require('outline') end
			return utils.push(keys,
				{ '<leader>o', function() outline().toggle() end, mode = { 'n' }, desc = 'Outline' }
			)
		end,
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
					icon  = icons.sign.link,
					color = 'hint',
					alt   = { 'LINK' },
				},
				DOC  = {
					icon  = icons.sign.doc,
					color = 'info',
					alt   = { 'DOCS', 'SEE' },
				},
				FIX  = {
					icon  = icons.sign.bug,
					color = 'error',
					alt   = { 'FIXME', 'BUG', 'FIXIT', 'ISSUE' },
				},
				TODO = {
					icon  = icons.sign.todo,
					color = 'info',
					alt   = {},
				},
				HACK = {
					icon  = icons.sign.hack,
					color = 'warning',
					alt   = {},
				},
				WARN = {
					icon  = icons.sign.warn,
					color = 'warning',
					alt   = { 'WARNING', 'XXX' },
				},
				PERF = {
					icon  = icons.sign.perf,
					color = 'default',
					alt   = { 'OPTIM', 'PERFORMANCE', 'OPTIMIZE' },
				},
				NOTE = {
					icon  = icons.sign.note,
					color = 'hint',
					alt   = { 'INFO' },
				},
				TEST = {
					icon  = icons.sign.test,
					color = 'test',
					alt   = { 'TESTING', 'PASSED', 'FAILED' },
				},
			},
			gui_style = {
				fg = 'bold',
				bg = 'bold',
			},
			highlight = {
				multiline = true,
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
					'--hidden',
					'--glob', '!.git/*',
				},
				pattern = [[(\@(KEYWORDS)\s*:?)|(\s+(KEYWORDS)\s*:)]],
			},
		},
	},
	{
		'folke/trouble.nvim',
		event = { 'UIEnter' },
		opts  = {
			focus        = true,
			max_items    = 20000,
			auto_preview = false,
			modes        = {
				quickfix = {
					preview = {
						type     = 'split',
						relative = 'win',
						position = 'right',
						size     = 0.5,
					},
				},
			},
		},
	},
	{
		'folke/which-key.nvim',
		event = { 'UIEnter' },
		opts  = {
			preset = 'modern',
			spec   = {
				{ '<leader>d',   group = 'DAP...',      mode = { 'n' } },
				{ '<leader>g',   group = 'Gitsigns...', mode = { 'n', 'v' } },
				{ '<leader>gt',  group = 'toggle...',   mode = { 'n' } },
				{ '<leader>h',   group = 'Hop...',      mode = { 'n' } },
				{ '<leader>s',   group = 'Snacks...',   mode = { 'n' } },
				{ '<leader>sg',  group = 'Git...',      mode = { 'n' } },
				{ '<leader>sl',  group = 'LSP...',      mode = { 'n' } },
				{ '<leader>slc', group = 'Calls...',    mode = { 'n' } },
			},
		},
	},
}
