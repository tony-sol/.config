return {
	{
		'rcarriga/nvim-dap-ui',
		lazy         = true,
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
	},
}
