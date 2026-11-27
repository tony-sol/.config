return {
	{
		'folke/tokyonight.nvim',
		priority = 9000,
		opts     = {
			style           = 'night',
			light_style     = 'day',
			transparent     = true,
			terminal_colors = true,
			styles          = {
				comments  = {
					italic = true,
				},
				keywords  = {
					italic = true,
				},
				functions = {},
				variables = {},
				-- Background styles. Can be "dark", "transparent" or "normal"
				sidebars  = 'transparent',
				floats    = 'transparent',
			},
			on_highlights   = function(highlights, colors)
				highlights.Pmenu      = { bg = colors.none }
				highlights.PmenuSbar  = { bg = colors.none }
				highlights.PmenuThumb = { bg = colors.fg_gutter }
				highlights.PmenuSel   = { bg = colors.bg_highlight }
			end,
			day_brightness  = 0.3,
			dim_inactive    = false,
			lualine_bold    = true,
			cache           = true,
		},
		config   = function(_, opts)
			require('tokyonight').setup(opts)
			---@diagnostic disable-next-line: undefined-global
			vim.cmd.colorscheme('tokyonight')
		end,
	},
	{
		'f-person/auto-dark-mode.nvim',
		event = { 'UIEnter' },
		opts  = {
			update_interval = 500,
		},
	},
}
