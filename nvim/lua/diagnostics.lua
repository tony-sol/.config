-- @doc only vim.diagnostic here

local chars = require('utils').chars

---@diagnostic disable-next-line: undefined-global
local diagnostic, o = vim.diagnostic, vim.o
diagnostic.config {
	virtual_text  = { source = 'if_many', virt_text_pos = 'eol' },
	virtual_lines = false,
	signs         = {
		text = {
			[diagnostic.severity.ERROR] = chars.diagnostic.error,
			[diagnostic.severity.WARN]  = chars.diagnostic.warn,
			[diagnostic.severity.INFO]  = chars.diagnostic.info,
			[diagnostic.severity.HINT]  = chars.diagnostic.hint,
		},
	},

	float         = {
		source = 'if_many',
		scope  = 'cursor',
		border = o.winborder,
	},
	severity_sort = true,
	jump          = {
		wrap  = true,
		float = true,
	},
}
