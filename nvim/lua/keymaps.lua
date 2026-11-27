local M          = {}

---@diagnostic disable-next-line: undefined-global
local keymap, fn = vim.keymap, vim.fn
local which      = require('which-key')

local function feedkeys(keys)
	---@diagnostic disable-next-line: undefined-global
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(keys, true, false, true), 'n', false)
end

function M.load()
	---@diagnostic disable-next-line: undefined-global
	local command, diagnostic = vim.cmd, vim.diagnostic

	keymap.set({ 'i', 's' }, '<Tab>', function()
			---@diagnostic disable-next-line: undefined-global
			local snippet = vim.snippet
			if fn.pumvisible() == 1 then
				feedkeys('<C-n>')
			elseif snippet.active { direction = 1 } then
				snippet.jump(1)
			else
				feedkeys('<Tab>')
			end
		end,
		{ desc = 'Accept completion or jump to next snippet placeholder' }
	)
	keymap.set({ 'i', 's' }, '<S-Tab>', function()
			---@diagnostic disable-next-line: undefined-global
			local snippet = vim.snippet
			if fn.pumvisible() == 1 then
				feedkeys('<C-p>')
			elseif snippet.active { direction = -1 } then
				snippet.jump(-1)
			else
				feedkeys('<S-Tab>')
			end
		end,
		{ desc = 'Jump to previous snippet placeholder' }
	)
	keymap.set({ 'n' }, '<M-z>', function()
			---@diagnostic disable-next-line: undefined-global
			local opt = vim.opt_local
			---@diagnostic disable-next-line: undefined-field
			opt.wrap = not opt.wrap:get()
		end,
		{ desc = 'Toggle softwrap' }
	)

	which.add {
		{ '<leader>b',  group = 'Buffers...' },
		{ '<C-w><C-d>', group = 'Diagnostic...' },
	}
	keymap.set({ 'n' }, '<leader><leader>s', function()
			command.new()
			---@diagnostic disable-next-line: undefined-global
			local bo     = vim.bo
			bo.buftype   = 'nofile'
			bo.bufhidden = 'hide'
			bo.swapfile  = false
		end,
		{ desc = 'New scratch' }
	)
	keymap.set({ 'n' }, '<leader>b]', command.sbnext,
		{ desc = 'split and open next' }
	)
	keymap.set({ 'n' }, '<leader>b[', command.sbprevious,
		{ desc = 'split and open previous' }
	)
	keymap.set({ 'n' }, '<leader>bd', command.bdelete,
		{ desc = 'close' }
	)
	keymap.set({ 'n' }, '<C-w><C-d>l', diagnostic.setloclist,
		{ desc = 'location list' }
	)
	keymap.set({ 'n' }, '<C-w><C-d>q', diagnostic.setqflist,
		{ desc = 'quickfix list' }
	)
	keymap.set({ 'n' }, '<leader>q', command.quit,
		{ desc = 'quit window' }
	)
	keymap.set({ 'n' }, '<leader>Q', command.quitall,
		{ desc = 'quit all windows' }
	)
end

function M.on_lsp_attach(ev)
	---@diagnostic disable-next-line: undefined-global
	local lsp = vim.lsp

	which.add {
		buffer = ev.buf,
		{ 'gr',  group = 'LSP...' },
		{ 'gra', desc = 'code actions',         mode = { 'n', 'x' } },
		{ 'gri', desc = 'go to implementation' },
		{ 'grn', desc = 'rename' },
		{ 'grr', desc = 'go to references' },
		{ 'grt', desc = 'go to type definition' },
		{ 'grx', desc = 'codelens: run' },
		{ 'grw', group = 'LSP Workspace...' },
	}
	keymap.set({ 'n' }, 'grD', lsp.buf.declaration,
		{
			desc = 'go to Declaration',
			buf  = ev.buf,
		}
	)
	keymap.set({ 'n' }, 'grd', lsp.buf.definition,
		{
			desc = 'go to definition',
			buf  = ev.buf,
		}
	)
	keymap.set({ 'n' }, 'grh', function()
			local filter = { bufnr = ev.buf }
			lsp.inlay_hint.enable(not lsp.inlay_hint.is_enabled(filter), filter)
		end,
		{
			desc = 'inlay hints',
			buf  = ev.buf,
		}
	)
	keymap.set({ 'n' }, 'grf', function()
			lsp.buf.format { async = true }
		end,
		{
			desc = 'format',
			buf  = ev.buf,
		}
	)
	keymap.set({ 'n' }, 'grwa', lsp.buf.add_workspace_folder,
		{
			desc = 'add folder',
			buf  = ev.buf,
		}
	)
	keymap.set({ 'n' }, 'grwr', lsp.buf.remove_workspace_folder,
		{
			desc = 'remove folder',
			buf  = ev.buf,
		}
	)
	keymap.set({ 'n' }, 'grwl', function()
			---@diagnostic disable-next-line: undefined-global
			vim.notify(vim.inspect(lsp.buf.list_workspace_folders()))
		end,
		{
			desc = 'list folders',
			buf  = ev.buf,
		}
	)
end

return M
