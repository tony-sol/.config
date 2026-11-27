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

---@param t1 table
---@param t2 table
---@return table
function M.merge(t1, t2)
	---@diagnostic disable-next-line: undefined-global
	return vim.tbl_deep_extend('force', t1, t2)
end

---@param t table
---@return table
function M.to_list(t)
	---@diagnostic disable-next-line: undefined-global
	return vim.tbl_values(t)
end

---@param t table
---@param value any
---@return boolean
function M.in_list(t, value)
	---@diagnostic disable-next-line: undefined-global
	return vim.list_contains(t, value)
end

---@param data table
---@param ... any
---@return table
function M.push(data, ...)
	---@diagnostic disable-next-line: undefined-global
	local copy = M.clone(data)
	for _, value in pairs({ ... }) do
		table.insert(copy, value)
	end
	return copy
end

---@param t table
---@return table
function M.clone(t)
	---@diagnostic disable-next-line: undefined-global
	return vim.deepcopy(t)
end

---@param mod string
---@param func string
---@param ... any
---@return function
---@diagnostic disable-next-line: unused-function
function M.lazy_call(mod, func, ...)
	---@diagnostic disable-next-line: deprecated
	local unpack = table.unpack or unpack
	local args   = { n = select('#', ...), ... }
	return function()
		local resolved = {}
		for i = 1, args.n do
			local arg = args[i]
			if type(arg) == 'function' then
				resolved[i] = arg()
			else
				resolved[i] = arg
			end
		end
		local target = require(mod)
		for part in func:gmatch('[^.]+') do
			target = target[part]
		end
		target(unpack(resolved, 1, args.n))
	end
end

return M
