return {
	{
		'nvim-treesitter/nvim-treesitter',
		dependencies = {
			{
				'nvim-treesitter/nvim-treesitter-context',
			},
			{
				'nvim-treesitter/nvim-treesitter-locals',
			},
			{
				'nvim-treesitter/nvim-treesitter-textobjects',
			},
		},
		build        = { ':TSInstall all', ':TSUpdate' },
		opts         = {
		},
	},
}
