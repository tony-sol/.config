-- @doc only vim.api.nvim_create_autocmd here

---@diagnostic disable-next-line: undefined-global
local api, fn = vim.api, vim.fn

local utils = require('utils')

api.nvim_create_autocmd('UIEnter', {
	desc     = 'Lazy load',
	once     = true,
	callback = function()
		require('keymaps').load()
	end,
})

api.nvim_create_autocmd('CmdlineChanged', {
	desc     = 'Show completion on first char in command line',
	group    = api.nvim_create_augroup('CmdlineAutoComplete', { clear = true }),
	pattern  = { ':', '/', '?' },
	callback = function()
		if #fn.getcmdline() >= 2 then
			fn.wildtrigger()
		end
	end,
})

api.nvim_create_autocmd('BufNewFile', {
	desc     = 'Go to line:column on open files on `nvim file:line:column`',
	group    = api.nvim_create_augroup('FileLine', { clear = true }),
	nested   = true,
	callback = function(ev)
		---@type string
		local file = ev.match -- api.nvim_buf_get_name(0)

		if file == '' then return end

		local file_name, line, col = (function(name)
			---@type string?, string
			local file_name, suffix = name:match('^([^:]+):([0-9:]+)$')
			if not file_name then
				---@type string?, string
				file_name, suffix = name:match('^([^%(]+)%(([0-9:]+)%)$')
			end

			if not file_name then return name end

			---@type string, string?
			local line, col = suffix:match('^(%d+):?(%d*)$')
			return file_name, tonumber(line), tonumber(col)
		end)(file)

		if not line then return end

		---@diagnostic disable-next-line: undefined-global
		local cmd = vim.cmd
		if fn.filereadable(file_name) == 0 then return end

		local bufn = api.nvim_get_current_buf()

		cmd.edit { fn.fnameescape(file_name), mods = { keepalt = true } }

		-- Deleting the buffer in BufNewFile might cause problems with other
		-- BufNewFile autocmds so defer the deletion of the buffer.
		---@diagnostic disable-next-line: undefined-global
		vim.schedule(function() api.nvim_buf_delete(bufn, {}) end)

		line = math.min(math.max(1, line), api.nvim_buf_line_count(0))
		api.nvim_win_set_cursor(0, { line, col and col - 1 or 0 })

		if fn.foldlevel(line) > 0 then cmd.normal { 'zv', bang = true } end
		cmd.normal { 'zz', bang = true }

		cmd.filetype('detect')
	end
})

api.nvim_create_autocmd({ 'BufWinEnter', 'FileType' }, {
	desc     = 'Disable autocompletion in specified buftypes',
	callback = function(ev)
		---@diagnostic disable-next-line: undefined-global
		local bo = vim.bo[ev.buf]
		if utils.in_list({ 'prompt' }, bo.buftype) then
			bo.autocomplete = false
			bo.completefunc = ''
			bo.omnifunc     = ''
		end
	end,
})

api.nvim_create_autocmd('BufWritePre', {
	desc     = 'Trim trailing whitespaces before write into buffer',
	group    = api.nvim_create_augroup('TrimWhitespaces', { clear = true }),
	pattern  = { '*' },
	callback = function()
		local view = fn.winsaveview()
		---@diagnostic disable-next-line: undefined-global
		vim.cmd([[%s/\s\+$//e]])
		fn.winrestview(view)
	end,
})

api.nvim_create_autocmd('LspAttach', {
	desc     = 'Enable lsp features',
	group    = api.nvim_create_augroup('UserLspAttach', { clear = true }),
	callback = function(ev)
		---@diagnostic disable-next-line: undefined-global
		local lsp = vim.lsp
		lsp.completion.enable(true, ev.data.client_id, ev.buf, {
			autotrigger = true,
		})
		lsp.inlay_hint.enable(true, { bufnr = ev.buf })
		lsp.document_color.enable(true, { bufnr = ev.buf }, { style = 'virtual' })
		require('keymaps').on_lsp_attach(ev)
	end,
})

api.nvim_create_autocmd('LspProgress', {
	desc     = 'Show LSP progress',
	group    = api.nvim_create_augroup('LspProgressStatus', { clear = true }),
	callback = function(ev)
		local value = ev.data.params.value
		if not value then return end

		---@diagnostic disable-next-line: undefined-global
		local client  = vim.lsp.get_client_by_id(ev.data.client_id)
		api.nvim_echo(
			{ { (value.title or '') .. (value.message and (': ' .. value.message) or '') } },
			false,
			{
				id      = 'lsp.' .. tostring(ev.data.params.token),
				kind    = 'progress',
				source  = 'vim.lsp',
				title   = (client and client.name or 'LSP'),
				status  = value.kind == 'end' and 'success' or 'running',
				percent = value.percentage,
			}
		)
	end,
})
