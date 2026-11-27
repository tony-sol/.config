-- @doc only vim.diagnostic here

---@diagnostic disable-next-line: undefined-global
local diagnostic, icons = vim.diagnostic, vim.g.icons

diagnostic.config {
	virtual_text  = { source = 'if_many', virt_text_pos = 'eol' },
	virtual_lines = false,
	signs         = {
		text = {
			[diagnostic.severity.ERROR] = icons.diagnostic.error,
			[diagnostic.severity.WARN]  = icons.diagnostic.warn,
			[diagnostic.severity.INFO]  = icons.diagnostic.info,
			[diagnostic.severity.HINT]  = icons.diagnostic.hint,
		},
		linehl = {
			[diagnostic.severity.ERROR] = 'DiagnosticSignsLineHlError',
			[diagnostic.severity.WARN]  = 'DiagnosticSignsLineHlWarn',
			[diagnostic.severity.INFO]  = 'DiagnosticSignsLineHlInfo',
			[diagnostic.severity.HINT]  = 'DiagnosticSignsLineHlHint',
		},
	},

	float         = {
		source = 'if_many',
		scope  = 'line',
	},
	severity_sort = true,
	jump          = {
		wrap    = true,
		on_jump = function(_, bufnr)
			diagnostic.open_float {
				bufnr = bufnr,
				scope = 'cursor',
				focus = false
			}
		end,
	},
}


---@diagnostic disable-next-line: undefined-global
local namespace           = vim.api.nvim_create_namespace('signs_namespace')
local orig_signs_handler  = diagnostic.handlers.signs
local utils               = require('utils')

diagnostic.handlers.signs = {
	show = function(_, bufnr, _, opts)
		local diagnostics           = diagnostic.get(bufnr)
		local max_severity_per_line = {}
		for _, d in pairs(diagnostics) do
			local m = max_severity_per_line[d.lnum]
			if not m or d.severity < m.severity then
				max_severity_per_line[d.lnum] = d
			end
		end
		orig_signs_handler.show(namespace, bufnr, utils.to_list(max_severity_per_line), opts)
	end,
	hide = function(_, bufnr)
		orig_signs_handler.hide(namespace, bufnr)
	end,
}
