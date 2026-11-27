local utils = require('utils')

return {
	{
		'rcarriga/nvim-dap-ui',
		dependencies = {
			{
				'nvim-neotest/nvim-nio',
			},
			{
				'mfussenegger/nvim-dap',
				lazy = true,
			},
		},
		opts         = {
		},
		lazy         = true,
		keys         = function(_, keys)
			-- which.add {
			-- 	{ '<leader>d', group = 'DAP...' },
			-- }
			local dap    = function() return require('dap') end
			local dap_ui = function() return require('dapui') end
			return utils.push(keys,
				-- { '<leader>D', function() dap_ui().toggle() end, mode = { 'n' }, desc = 'Debug UI' },
				{ '<leader>D', dap_ui().toggle, mode = { 'n' }, desc = 'Debug UI' },
				{ '<leader>dc', dap().continue, mode = { 'n' }, desc = 'continue' },
				{ '<leader>dO', dap().step_over, mode = { 'n' }, desc = 'step over' },
				{ '<leader>di', dap().step_into, mode = { 'n' }, desc = 'step into' },
				{ '<leader>do', dap().step_out, mode = { 'n' }, desc = 'step out' },
				{ '<leader>db', dap().toggle_breakpoint, mode = { 'n' }, desc = 'toggle breakpoint' },
				{
					'<leader>dB',
					---@diagnostic disable-next-line: undefined-global
					function() dap().set_breakpoint(vim.fn.input('Condition: ')) end,
					mode = { 'n' },
					desc = 'set breakpoint with condition'
				},
				{ '<leader>dR', dap().repl.toggle, mode = { 'n' }, desc = 'REPL open' },
				{ '<leader>dr', dap().run_last, mode = { 'n' }, desc = 'run last' }
			)
		end,
	},
}
