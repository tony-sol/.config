local utils = require('utils')

return {
	{
		'neovim/nvim-lspconfig',
		event        = { 'BufReadPre', 'BufNewFile' },
		dependencies = {
			{
				'b0o/schemastore.nvim',
			},
		},
		config       = function()
			---@diagnostic disable-next-line: undefined-global
			local lsp         = vim.lsp
			local schemastore = require('schemastore')
			lsp.config('*', {
				capabilities = lsp.protocol.make_client_capabilities(),
			})
			lsp.config('gopls', {
				settings = {
					gopls = {
						analyses = {
							unusedparams = true,
						},
						staticcheck = true,
					},
				},
			})
			lsp.config('jsonls', {
				settings = {
					json = {
						schemas  = schemastore.json.schemas(),
						validate = {
							enable = true,
						},
					},
				},
			})
			lsp.config('yamlls', {
				settings = {
					yaml = {
						schemas     = schemastore.yaml.schemas(),
						schemaStore = {
							enable = false,
							-- @note Avoid TypeError: Cannot read properties of undefined (reading 'length')
							url    = '',
						},
						keyOrdering = false,
					},
				},
			})
		end
	},
	{
		'mason-org/mason-lspconfig.nvim',
		event        = { 'BufReadPre', 'BufNewFile' },
		dependencies = {
			{
				'neovim/nvim-lspconfig',
			},
			{
				'mason-org/mason.nvim',
				opts = {
					ui = {
						width  = utils.modalSize.width,
						height = utils.modalSize.height,
					},
				},
			},
		},
		opts         = {
			automatic_enable = true,
		},
	},
}
