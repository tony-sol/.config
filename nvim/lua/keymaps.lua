local M           = {}

---@diagnostic disable-next-line: undefined-global
local keymap, api = vim.keymap, vim.api

local function feedkeys(keys)
	api.nvim_feedkeys(api.nvim_replace_termcodes(keys, true, false, true), 'n', false)
end

function M.init()
	---@diagnostic disable-next-line: undefined-global
	local command, fn          = vim.cmd, vim.fn

	local telescope_builtin    = function() return require('telescope.builtin') end
	local telescope_extensions = function() return require('telescope').extensions end
	local hop                  = function() return require('hop') end
	local gitsigns             = function() return require('gitsigns') end
	local tree_api             = function() return require('nvim-tree.api') end

	keymap.set({ 'i', 's' }, '<Tab>',
		function()
			---@diagnostic disable-next-line:undefined-global
			local snippet = vim.snippet
			if fn.pumvisible() == 1 and fn.complete_info({ 'selected' }).selected ~= -1 then
				feedkeys('<C-y>')
			elseif snippet.active { direction = 1 } then
				snippet.jump(1)
			else
				feedkeys('<Tab>')
			end
		end,
		{ desc = 'Accept completion or jump to next snippet placeholder' }
	)
	keymap.set({ 'i', 's' }, '<S-Tab>',
		function()
			---@diagnostic disable-next-line:undefined-global
			local snippet = vim.snippet
			if snippet.active { direction = -1 } then
				snippet.jump(-1)
			else
				feedkeys('<S-Tab>')
			end
		end,
		{ desc = 'Jump to previous snippet placeholder' }
	)
	keymap.set({ 'i' }, '<CR>',
		function()
			if fn.pumvisible() == 1 then
				feedkeys('<C-e><CR>')
			else
				feedkeys('<CR>')
			end
		end,
		{ desc = 'Close completion menu and insert newline' }
	)
	keymap.set({ 'n' }, '<leader>q',
		function()
			command.quit()
		end,
		{ desc = 'Window: quit' }
	)
	keymap.set({ 'n' }, '<leader>Q',
		function()
			command.quitall()
		end,
		{ desc = 'Window: quit all' }
	)
	keymap.set({ 'n' }, '<leader><leader>s',
		function()
			command.new()
			---@diagnostic disable-next-line:undefined-global
			local bo     = vim.bo
			bo.buftype   = "nofile"
			bo.bufhidden = "hide"
			bo.swapfile  = false
		end,
		{ desc = 'New scratch' }
	)
	keymap.set({ 'n' }, '<M-z>',
		function()
			---@diagnostic disable-next-line:undefined-global
			local opt = vim.opt_local
			---@diagnostic disable-next-line:undefined-field
			opt.wrap = not opt.wrap:get()
		end,
		{ desc = 'Toggle softwrap' }
	)
	keymap.set({ 'n' }, 'zp',
		function()
			require('ufo.preview'):peekFoldedLinesUnderCursor()
		end,
		{ desc = 'Fold preview' }
	)
	keymap.set({ 'n' }, '<leader>O',
		function()
			require('outline').toggle { focus_outline = false }
		end,
		{ desc = 'Outline' }
	)
	keymap.set({ 'n' }, '<leader>N',
		function()
			tree_api().tree.toggle()
		end,
		{ desc = 'NvimTree' }
	)
	keymap.set({ 'n' }, '<leader>nf',
		function()
			tree_api().tree.focus()
		end,
		{ desc = 'NvimTree: focus' }
	)
	keymap.set({ 'n' }, '<leader>nr',
		function()
			tree_api().tree.reload()
		end,
		{ desc = 'NvimTree: refresh' }
	)
	keymap.set({ 'n' }, '<leader>K',
		function()
			require('kubectl').toggle()
		end,
		{ desc = 'Kubectl' }
	)
	keymap.set({ 'n' }, '<leader>T',
		function()
			require('telescope.command').load_command()
		end,
		{ desc = 'Telescope' }
	)
	keymap.set({ 'n' }, '<leader>tG',
		function()
			telescope_extensions()['live_grep_args'].live_grep_args()
		end,
		{ desc = 'Telescope: Live Grep Args' }
	)
	keymap.set({ 'n' }, '<leader>tN',
		function()
			telescope_extensions()['notify'].notify()
		end,
		{ desc = 'Telescope: Notify' }
	)
	keymap.set({ 'n' }, '<leader>tu',
		function()
			telescope_extensions()['undo'].undo()
		end,
		{ desc = 'Telescope: undo' }
	)
	keymap.set({ 'n' }, '<leader>tT',
		function()
			telescope_extensions()['todo-comments'].todo()
		end,
		{ desc = 'Telescope: Todo-Comments' }
	)
	keymap.set({ 'n' }, '<leader>tA',
		function()
			telescope_extensions()['ast_grep'].ast_grep()
		end,
		{ desc = 'Telescope: AST-grep' }
	)
	keymap.set({ 'n' }, '<leader>tb',
		function()
			telescope_builtin().buffers()
		end,
		{ desc = 'Telescope: buffers' }
	)
	keymap.set({ 'n' }, '<leader>td',
		function()
			telescope_builtin().diagnostics()
		end,
		{ desc = 'Telescope: diagnostics' }
	)
	keymap.set({ 'n' }, '<leader>tm',
		function()
			telescope_builtin().marks()
		end,
		{ desc = 'Telescope: marks' }
	)
	keymap.set({ 'n' }, '<leader>tr',
		function()
			telescope_builtin().registers()
		end,
		{ desc = 'Telescope: registers' }
	)
	keymap.set({ 'n' }, '<leader>tR',
		function()
			telescope_builtin().resume()
		end,
		{ desc = 'Telescope: resume' }
	)
	keymap.set({ 'n' }, '<leader>tf',
		function()
			telescope_builtin().current_buffer_fuzzy_find()
		end,
		{ desc = 'Telescope: current buffer fuzzy find' }
	)
	keymap.set({ 'n' }, '<leader>tF',
		function()
			telescope_builtin().find_files()
		end,
		{ desc = 'Telescope: find files' }
	)
	keymap.set({ 'n' }, '<leader>to',
		function()
			telescope_builtin().oldfiles()
		end,
		{ desc = 'Telescope: old (recent) files' }
	)
	keymap.set({ 'n' }, '<leader>tt',
		function()
			telescope_builtin().treesitter()
		end,
		{ desc = 'Telescope: treesitter' }
	)
	keymap.set({ 'n' }, '<leader>tgc',
		function()
			telescope_builtin().git_commits()
		end,
		{ desc = 'Telescope: git commits' }
	)
	keymap.set({ 'n' }, '<leader>tgC',
		function()
			telescope_builtin().git_bcommits()
		end,
		{ desc = 'Telescope: git buffer commits' }
	)
	keymap.set({ 'n' }, '<leader>tgb',
		function()
			telescope_builtin().git_branches()
		end,
		{ desc = 'Telescope: git branches' }
	)
	keymap.set({ 'n' }, '<leader>tgs',
		function()
			telescope_builtin().git_status()
		end,
		{ desc = 'Telescope: git status' }
	)
	keymap.set({ 'n' }, '<leader>tgS',
		function()
			telescope_builtin().git_stash()
		end,
		{ desc = 'Telescope: git stash' }
	)
	keymap.set({ 'n' }, '<leader>tlr',
		function()
			telescope_builtin().lsp_references()
		end,
		{ desc = 'Telescope: LSP references' }
	)
	keymap.set({ 'n' }, '<leader>tld',
		function()
			telescope_builtin().lsp_definitions()
		end,
		{ desc = 'Telescope: LSP definitions' }
	)
	keymap.set({ 'n' }, '<leader>tli',
		function()
			telescope_builtin().lsp_implementations()
		end,
		{ desc = 'Telescope: LSP implementations' }
	)
	keymap.set({ 'n' }, '<leader>tlci',
		function()
			telescope_builtin().lsp_incoming_calls()
		end,
		{ desc = 'Telescope: LSP incoming calls' }
	)
	keymap.set({ 'n' }, '<leader>tlco',
		function()
			telescope_builtin().lsp_outgoing_calls()
		end,
		{ desc = 'Telescope: LSP outgoing calls' }
	)
	keymap.set({ 'n' }, '<leader>tls',
		function()
			telescope_builtin().lsp_document_symbols()
		end,
		{ desc = 'Telescope: LSP document symbols' }
	)
	keymap.set({ 'n' }, '<leader>tj',
		function()
			telescope_builtin().jumplist()
		end,
		{ desc = 'Telescope: jumplist' }
	)
	keymap.set({ 'n' }, '<leader>th',
		function()
			telescope_builtin().command_history()
		end,
		{ desc = 'Telescope: history' }
	)
	keymap.set({ 'n' }, '<leader>tc',
		function()
			telescope_builtin().commands()
		end,
		{ desc = 'Telescope: commands' }
	)
	keymap.set({ 'n' }, '<leader>hp',
		function()
			hop().hint_patterns()
		end,
		{ desc = 'Hop: by pattern' }
	)
	keymap.set({ 'n' }, '<leader>hP',
		function()
			hop().hint_patterns { multi_windows = true }
		end,
		{ desc = 'Hop: by pattern mutli-windows' }
	)
	keymap.set({ 'n' }, '<leader>hw',
		function()
			hop().hint_words()
		end,
		{ desc = 'Hop: by word' }
	)
	keymap.set({ 'n' }, '<leader>hW',
		function()
			hop().hint_words { multi_windows = true }
		end,
		{ desc = 'Hop: by word mutli-windows' }
	)
	keymap.set({ 'n' }, '<leader>hl',
		function()
			hop().hint_lines()
		end,
		{ desc = 'Hop: by line' }
	)
	keymap.set({ 'n' }, '<leader>hL',
		function()
			hop().hint_lines { multi_windows = true }
		end,
		{ desc = 'Hop: by line mutli-windows' }
	)
	keymap.set({ 'n' }, '<leader>hs',
		function()
			hop().hint_lines_skip_whitespace()
		end,
		{ desc = 'Hop: by line start' }
	)
	keymap.set({ 'n' }, '<leader>hS',
		function()
			hop().hint_lines_skip_whitespace { multi_windows = true }
		end,
		{ desc = 'Hop: by line start mutli-windows' }
	)
	keymap.set({ 'n' }, ']c',
		function()
			gitsigns().nav_hunk('next')
		end,
		{ desc = 'Gitsigns: next hunk' }
	)
	keymap.set({ 'n' }, '[c',
		function()
			gitsigns().nav_hunk('prev')
		end,
		{ desc = 'Gitsigns: previous hunk' }
	)
	keymap.set({ 'o', 'x' }, 'ih',
		function()
			gitsigns().select_hunk()
		end,
		{ desc = 'Gitsigns: select hunk' }
	)
	keymap.set({ 'n', 'v' }, '<leader>gq',
		function()
			gitsigns().setloclist()
		end,
		{ desc = 'Gitsigns: setloclist' }
	)
	keymap.set({ 'n', 'v' }, '<leader>gr',
		function()
			gitsigns().reset_hunk()
		end,
		{ desc = 'Gitsigns: reset hunk' }
	)
	keymap.set({ 'n' }, '<leader>gR',
		function()
			gitsigns().reset_buffer()
		end,
		{ desc = 'Gitsigns: reset buffer' }
	)
	keymap.set({ 'n', 'v' }, '<leader>gs',
		function()
			gitsigns().stage_hunk()
		end,
		{ desc = 'Gitsigns: stage hunk' }
	)
	keymap.set({ 'n' }, '<leader>gS',
		function()
			gitsigns().stage_buffer()
		end,
		{ desc = 'Gitsigns: stage buffer' }
	)
	keymap.set({ 'n' }, '<leader>gu',
		function()
			gitsigns().undo_stage_hunk()
		end,
		{ desc = 'Gitsigns: undo stage hunk' }
	)
	keymap.set({ 'n' }, '<leader>gp',
		function()
			gitsigns().preview_hunk()
		end,
		{ desc = 'Gitsigns: preview hunk' }
	)
	keymap.set({ 'n' }, '<leader>gP',
		function()
			gitsigns().preview_hunk_inline()
		end,
		{ desc = 'Gitsigns: preview hunk inline' }
	)
	keymap.set({ 'n' }, '<leader>gb',
		function()
			gitsigns().blame_line()
		end,
		{ desc = 'Gitsigns: blame line' }
	)
	keymap.set({ 'n' }, '<leader>gB',
		function()
			gitsigns().blame_line { full = true }
		end,
		{ desc = 'Gitsigns: blame line full' }
	)
	keymap.set({ 'n' }, '<leader>gd',
		function()
			gitsigns().diffthis()
		end,
		{ desc = 'Gitsigns: diff this' }
	)
	keymap.set({ 'n' }, '<leader>gD',
		function()
			gitsigns().diffthis('~')
		end,
		{ desc = 'Gitsigns: diff this ~' }
	)
	keymap.set({ 'n' }, '<leader>gtb',
		function()
			gitsigns().toggle_current_line_blame()
		end,
		{ desc = 'Gitsigns: toggle current line blame' }
	)
	keymap.set({ 'n' }, '<leader>gtd',
		function()
			gitsigns().toggle_deleted()
		end,
		{ desc = 'Gitsigns: toggle deleted' }
	)
	keymap.set({ 'n' }, '<leader>gtw',
		function()
			gitsigns().toggle_word_diff()
		end,
		{ desc = 'Gitsigns: toggle word diff' }
	)
	keymap.set({ 'n' }, '<leader>gtl',
		function()
			gitsigns().toggle_linehl()
		end,
		{ desc = 'Gitsigns: toggle line highlight' }
	)
	keymap.set({ 'n' }, '<leader>gtn',
		function()
			gitsigns().toggle_numhl()
		end,
		{ desc = 'Gitsigns: toggle line number highlight' }
	)
	keymap.set({ 'n' }, '<leader>gts',
		function()
			gitsigns().toggle_signs()
		end,
		{ desc = 'Gitsigns: toggle signs' }
	)
	keymap.set({ 'n' }, '<leader>b]',
		function()
			command.sbnext()
		end,
		{ desc = 'Buffers: split and open next' }
	)
	keymap.set({ 'n' }, '<leader>b[',
		function()
			command.sbprevious()
		end,
		{ desc = 'Buffers: split and open previous' }
	)
	keymap.set({ 'n' }, '<leader>bd',
		function()
			command.bdelete()
		end,
		{ desc = 'Buffers: close' }
	)
	keymap.set({ 'n' }, ']t',
		function()
			command.tabnext()
		end,
		{ desc = 'Tabs: next' }
	)
	keymap.set({ 'n' }, '[t',
		function()
			command.tabprevious()
		end,
		{ desc = 'Tabs: previous' }
	)
end

function M.on_lsp_attach(ev)
	---@diagnostic disable: undefined-global
	local inspect    = vim.inspect
	local lsp        = vim.lsp
	local diagnostic = vim.diagnostic
	---@diagnostic enable: undefined-global
	local utils      = require('utils')
	local dap        = require('dap')
	local dap_ui     = require('dapui')

	local opts       = {
		buffer = ev.buf,
	}
	keymap.set({ 'n' }, '<space>df',
		function()
			diagnostic.open_float()
		end,
		utils.merge(opts, { desc = 'Diagnostic: open float' })
	)
	keymap.set({ 'n' }, '<space>dl',
		function()
			diagnostic.setloclist()
		end,
		utils.merge(opts, { desc = 'Diagnostic: location list' })
	)
	keymap.set({ 'n' }, '<space>dq',
		function()
			diagnostic.setqflist()
		end,
		utils.merge(opts, { desc = 'Diagnostic: quickfix list' })
	)
	keymap.set({ 'n' }, 'grD',
		function()
			lsp.buf.declaration()
		end,
		opts -- utils.merge(opts, { desc = 'Lsp: go to declaration' })
	)
	keymap.set({ 'n' }, 'grd',
		function()
			lsp.buf.definition()
		end,
		opts -- utils.merge(opts, { desc = 'Lsp: go to definition' })
	)
	keymap.set({ 'n' }, '<space>i',
		function()
			local filter = { bufnr = opts.buffer }
			lsp.inlay_hint.enable(not lsp.inlay_hint.is_enabled(filter), filter)
		end,
		utils.merge(opts, { desc = 'Lsp: inlay hints' })
	)
	keymap.set({ 'n' }, '<space>wa',
		function()
			lsp.buf.add_workspace_folder()
		end,
		utils.merge(opts, { desc = 'Lsp: add workspace folder' })
	)
	keymap.set({ 'n' }, '<space>wr',
		function()
			lsp.buf.remove_workspace_folder()
		end,
		utils.merge(opts, { desc = 'Lsp: remove workspace folder' })
	)
	keymap.set({ 'n' }, '<space>wl',
		function()
			print(inspect(lsp.buf.list_workspace_folders()))
		end,
		utils.merge(opts, { desc = 'Lsp: list workspace folders' })
	)
	keymap.set({ 'n' }, '<space>f',
		function()
			lsp.buf.format { async = true }
		end,
		utils.merge(opts, { desc = 'Lsp: format' })
	)
	keymap.set({ 'n' }, '<leader>D',
		function()
			dap_ui.toggle()
		end,
		utils.merge(opts, { desc = 'Debug UI' })
	)
	keymap.set({ 'n' }, '<leader>dc',
		function()
			dap.continue()
		end,
		utils.merge(opts, { desc = 'DAP: continue' })
	)
	keymap.set({ 'n' }, '<leader>do',
		function()
			dap.step_over()
		end,
		utils.merge(opts, { desc = 'DAP: step over' })
	)
	keymap.set({ 'n' }, '<leader>di',
		function()
			dap.step_into()
		end,
		utils.merge(opts, { desc = 'DAP: step into' })
	)
	keymap.set({ 'n' }, '<leader>dO',
		function()
			dap.step_out()
		end,
		utils.merge(opts, { desc = 'DAP: step out' })
	)
	keymap.set({ 'n' }, '<leader>db',
		function()
			dap.toggle_breakpoint()
		end,
		utils.merge(opts, { desc = 'DAP: toggle breakpoint' })
	)
	keymap.set({ 'n' }, '<leader>dB',
		function()
			dap.set_breakpoint()
		end,
		utils.merge(opts, { desc = 'DAP: set breakpoint' })
	)
	keymap.set({ 'n' }, '<leader>dR',
		function()
			dap.repl.open()
		end,
		utils.merge(opts, { desc = 'DAP: open REPL' })
	)
	keymap.set({ 'n' }, '<leader>dr',
		function()
			dap.run_last()
		end,
		utils.merge(opts, { desc = 'DAP: run last' })
	)
end

return M
