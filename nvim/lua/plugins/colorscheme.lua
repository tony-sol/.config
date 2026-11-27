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
				functions = {
				},
				variables = {
				},
				sidebars  = 'transparent',
				floats    = 'transparent',
			},
			on_highlights   = function(highlights, _)
				---@diagnostic disable-next-line: undefined-global
				local diagnostic_conf = vim.diagnostic.config()
				local signs_linehl    = diagnostic_conf.signs and diagnostic_conf.signs.linehl or {}
				local utils           = require('utils')

				for _, name in pairs(signs_linehl) do
					local source = highlights[name:gsub('^DiagnosticSignsLineHl', 'DiagnosticVirtualText')]
					if source then
						local highlight   = utils.clone(source)
						highlight.fg      = nil
						highlight.ctermfg = nil
						highlights[name]  = highlight
					end
				end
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
