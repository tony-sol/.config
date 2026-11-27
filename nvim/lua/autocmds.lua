local M = {}

function M.init()
	---@diagnostic disable-next-line: undefined-global
	local api = vim.api

	api.nvim_create_autocmd('BufNewFile', {
		desc     = 'Go to line:column on open files on `nvim file:line:column`',
		group    = api.nvim_create_augroup('fileline', { clear = true }),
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
			local fn, cmd = vim.fn, vim.cmd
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

	api.nvim_create_autocmd({ 'BufWritePre' }, {
		desc     = 'Trim trailing whitespaces before write into buffer',
		group    = api.nvim_create_augroup('TrimWhitespaces', { clear = true }),
		pattern  = { '*' },
		callback = function()
			---@diagnostic disable-next-line: undefined-global
			local fn, cmd = vim.fn, vim.cmd
			local view    = fn.winsaveview()
			cmd([[%s/\s\+$//e]])
			fn.winrestview(view)
		end,
	})

	api.nvim_create_autocmd({ 'LspAttach' }, {
		desc     = 'Enable lsp features',
		group    = api.nvim_create_augroup('UserLspAttach', { clear = true }),
		callback = function(ev)
			---@diagnostic disable-next-line: undefined-global
			local lsp = vim.lsp
			lsp.completion.enable(true, ev.data.client_id, ev.buf, {
				autotrigger = true,
			})
			lsp.inlay_hint.enable(true, { bufnr = ev.buf })
			require('keymaps').on_lsp_attach(ev)
		end,
	})

	api.nvim_create_autocmd('BufEnter', {
		group = api.nvim_create_augroup('AutocompletionSanitizer', { clear = true }),
		callback = function(ev)
			---@diagnostic disable-next-line: undefined-global
			vim.bo[ev.buf].autocomplete = not vim.bo[ev.buf].buftype ~= ''
		end,
	})
end

return M
