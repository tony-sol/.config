-- @doc only vim.filetype here

---@diagnostic disable-next-line: undefined-global
vim.filetype.add {
	extension = {
		-- terraform | tofu
		['tfrc']           = 'terraform',
		['terraformrc']    = 'terraform',
		-- vscode jsonc
		['code-workspace'] = 'jsonc',
		-- podman machine ignition
		['ign']            = 'json',
		-- vial layout
		['vil']            = 'json',
	},
	filename = {
		-- homebrew brewfile
		['Brewfile']     = 'ruby',
		['brewfile']     = 'ruby',
		-- tofu
		['tofurc']       = 'terraform',
		['.tofurc']      = 'terraform',
		-- terraform
		['terraformrc']  = 'terraform',
		['.terraformrc'] = 'terraform',
	},
	pattern = {
		-- kubernetes config
		['.*/%.?kube/config']         = 'yaml',
		['.*/%.?kube/.*[%./]config']  = 'yaml',
		-- json lock
		['.*%.json%.lock']            = 'json',
		-- vscode jsonc
		['.*/%.vscode/.*%.json']      = 'jsonc',
		-- ssh config
		['.*/.*%.?ssh%.config']       = 'sshconfig',
		['.*/.*%.?ssh/.*[%./]config'] = 'sshconfig',
		['.*/.*%.?ssh/config']        = 'sshconfig',
	},
}
