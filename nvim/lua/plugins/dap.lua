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
				opts = {
				},
				lazy = true,
				keys = function(_, keys)
					local dap = function() return require('dap') end
					return utils.push(keys,
						{ '<leader>dc', function() dap().continue() end, mode = { 'n' }, desc = 'continue' },
						{ '<leader>dO', function() dap().step_over() end, mode = { 'n' }, desc = 'step over' },
						{ '<leader>di', function() dap().step_into() end, mode = { 'n' }, desc = 'step into' },
						{ '<leader>do', function() dap().step_out() end, mode = { 'n' }, desc = 'step out' },
						{
							'<leader>db',
							function() dap().toggle_breakpoint() end,
							mode = { 'n' },
							desc =
							'toggle breakpoint'
						},
						{
							'<leader>dB',
							---@diagnostic disable-next-line: undefined-global
							function() dap().set_breakpoint(vim.fn.input('Condition: ')) end,
							mode = { 'n' },
							desc = 'set breakpoint with condition'
						},
						{ '<leader>dR', function() dap().repl.toggle() end, mode = { 'n' }, desc = 'REPL open' },
						{ '<leader>dr', function() dap().run_last() end, mode = { 'n' }, desc = 'run last' }
					)
				end,
			},
		},
		opts         = {
		},
		keys         = function(_, keys)
			local dapui = function() return require('dapui') end
			return utils.push(keys,
				{ '<leader>D', function() dapui().toggle() end, mode = { 'n' }, desc = 'Debug UI' }
			)
		end,
	},
}
