local M = {}

---@type {width: number, height: number}
M.modalSize = {
	width  = 0.6,
	height = 0.8,
}

---@return number
function M.defaultSidebarSize()
	---@diagnostic disable-next-line: undefined-global
	local fifth = math.floor(vim.opt.columns:get() / 5)
	return fifth < 20 and 20 or (fifth > 40 and 40 or fifth)
end

---@type {none: string, arrow: {up: string, upright: string, right: string, downright: string, down: string, downleft: string, left: string, upleft: string}, corner: {upright: string, upleft: string, downright: string, downleft: string}, dashed:{vert: string, horiz: string}, top: string, bottom: string, diagnostic:{error: string, warn: string, info: string, hint: string}}
M.chars = {
	none       = ' ',
	arrow      = {
		up        = '󰁝',
		upright   = '󰁜',
		right     = '󰁔',
		downright = '󰁃',
		down      = '󰁅',
		downleft  = '󰁂',
		left      = '󰁍',
		upleft    = '󰁛',
	},
	corner     = {
		upright   = '╰', -- '└'
		upleft    = '╯', -- '┘'
		downright = '╭', -- '┌'
		downleft  = '╮', -- '┐'
	},
	dashed     = {
		vert  = '┆',
		horiz = '┄',
	},
	top        = '‾',
	bottom     = '_',
	diagnostic = {
		error = '',
		warn  = '',
		info  = '',
		hint  = '',
	}
}

---@param table1 table
---@param table2 table
---@return table
function M.merge(table1, table2)
	---@diagnostic disable-next-line: undefined-global
	return vim.tbl_deep_extend('force', table1, table2)
end

---@generic T
---@param a T?
---@param b T
---@return T
function M.default_to(a, b)
	if a == nil then
		return b
	end
	return a
end

---@param data table
---@param ... any
---@return table
function M.push(data, ...)
	---@diagnostic disable-next-line: undefined-global
	local copy = vim.deepcopy(data)
	for _, value in pairs({ ... }) do
		table.insert(copy, value)
	end
	return copy
end

return M
