---@diagnostic disable-next-line: undefined-global
local icons, fchars = vim.g.icons, vim.opt.fillchars:get()
local utils         = require('utils')

return {
	{
		'rcarriga/nvim-notify',
		opts   = {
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
		config = function(_, opts)
			local notify = require('notify')
			notify.setup(opts)
			---@diagnostic disable-next-line: undefined-global
			vim.notify = notify
		end,
	},
	{
		'nvim-lualine/lualine.nvim',
		dependencies = {
			{
				'nvim-tree/nvim-web-devicons',
			},
		},
		config       = function()
			local lualine           = require('lualine')
			local ftypes            = {
				NvimTree        = 'NvimTree',
				Outline         = 'Outline',
				TelescopePrompt = 'Telescope',
				trouble         = 'Trouble',
			}
			local sections          = {
				lualine_a = {
					{
						'mode',
					},
					{
						'macro',
						---@diagnostic disable-next-line: undefined-global
						cond = function() return vim.fn.reg_recording() ~= '' end,
						---@diagnostic disable-next-line: undefined-global
						fmt = function() return 'recording @' .. vim.fn.reg_recording() end,
					},
				},
				lualine_b = {
					{
						'branch',
					},
					{
						'diff',
					},
					{
						'diagnostics',
					},
				},
				lualine_c = {
					{
						'filename',
						path           = 3,
						newfile_status = true,
					},
				},
				lualine_x = {
					{
						'searchcount',
					},
					{
						'encoding',
						show_bomb = true,
					},
					{
						'fileformat',
					},
					{
						'filetype',
					},
					{
						'buftype',
						---@diagnostic disable-next-line: undefined-global
						fmt = function() return vim.bo.buftype end,
					},
				},
				lualine_y = {
					{
						'progress',
					},
				},
				lualine_z = {
					{
						'location',
					},
					{
						'selectioncount',
					},
				}
			}
			local inactive_sections = utils.merge(sections, {
				lualine_b = {},
				lualine_x = {},
			})
			local tabline           = {
				lualine_a = {
					{
						'windows',
						use_mode_colors   = true,
						mode              = 2,
						filetype_names    = ftypes,
						disabled_buftypes = {
						},
					},
				},
				lualine_b = {
				},
				lualine_c = {
				},
				lualine_x = {
				},
				lualine_y = {
				},
				lualine_z = {
					{
						'tabs',
						use_mode_colors = true,
						mode            = 2,
						path            = 1,
					},
				}
			}
			local winbar            = {
				lualine_a = {
					{
						'buffers',
						use_mode_colors = true,
						mode            = 4,
						filetype_names  = ftypes,
					},
				},
				lualine_b = {
				},
				lualine_c = {
				},
				lualine_x = {
				},
				lualine_y = {
				},
				lualine_z = {
					{
						---@diagnostic disable-next-line: undefined-global
						vim.ui.progress_status
					},
				}
			}
			local inactive_winbar   = utils.merge(winbar, {
			})
			lualine.setup {
				options           = {
					disabled_filetypes = {
						statusline = {
						},
						winbar     = {
							'NvimTree',
							'Outline',
							'qf',
							'trouble',
							-- @todo fetch ftypes plugins
							'k8s_deployments',
							'k8s_pods',
							'k8s_configmaps',
							'k8s_secrets',
							'k8s_services',
							'k8s_ingresses',
							'dap-repl',
							'dapui_scopes',
							'dapui_breakpoints',
							'dapui_stacks',
							'dapui_watches',
							'dapui_console',
						},
					},
				},
				sections          = sections,
				inactive_sections = inactive_sections,
				tabline           = tabline,
				winbar            = winbar,
				inactive_winbar   = inactive_winbar,
				extensions        = {
					'lazy',
					'man',
					'mason',
					'nvim-dap-ui',
					'nvim-tree',
					'quickfix',
					'symbols-outline',
					'trouble',
				},
			}
		end
	},
	{
		'lukas-reineke/indent-blankline.nvim',
		event  = { 'UIEnter' },
		config = function()
			local ibl   = require('ibl')
			local hooks = require('ibl.hooks')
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
	{
		'brenoprata10/nvim-highlight-colors',
		event = { 'UIEnter' },
		opts  = {
		},
	},
}
