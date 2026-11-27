local utils = require('utils')

return {
	{
		'ramilito/kubectl.nvim',
		dependencies = {
			{
				'saghen/blink.lib',
			},
		},
		opts         = {
			diff = {
				bin = nil,
			},
			float_size = utils.modalSize,
		},
		keys         = function(_, keys)
			local kubectl = function() return require('kubectl') end
			return utils.push(keys,
				{ '<leader>k', kubectl().toggle, mode = { 'n' }, desc = 'Kubectl' }
			)
		end,
	},
}
