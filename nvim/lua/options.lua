-- @doc only vim.o here

---@diagnostic disable-next-line: undefined-global
local opt          = vim.opt

opt.termguicolors  = true
opt.cursorline     = true
opt.updatetime     = 100
opt.laststatus     = 3
opt.winborder      = 'rounded'
opt.pumborder      = 'none' -- @todo change to 'rounded' after https://github.com/neovim/neovim/issues/38248
opt.pumblend       = 0
opt.wildoptions    = { 'pum', 'fuzzy' }
opt.wildmode       = { 'noselect:lastused', 'full' }
opt.cmdheight      = 0
opt.messagesopt    = { 'hit-enter', 'history:10000', 'progress:c' }

opt.fillchars      = {
	vert      = '│',
	vertleft  = '┤',
	vertright = '├',
	verthoriz = '┼',
	horiz     = '─',
	horizup   = '┴',
	horizdown = '┬',
	foldopen  = '󰅀', -- nf-md-chevron_down
	foldclose = '󰅂', -- nf-md-chevron_right
	foldsep   = '│',
	diff      = '-',
	msgsep    = ' ',
	eob       = '~',
	lastline  = '@',
	trunc     = '>',
	truncrl   = '<',
}

opt.list           = true
opt.listchars      = {
	eol   = '↴',
	tab   = '󰌒 ',
	space = '·',
	trail = '-',
	nbsp  = '+',
}

opt.tabstop        = 4
opt.softtabstop    = 0
opt.shiftwidth     = 4
opt.smarttab       = true
opt.smartindent    = true
opt.breakindent    = true
opt.scrolloff      = 10
opt.linebreak      = false

opt.relativenumber = true
opt.number         = true
opt.numberwidth    = 1
opt.foldcolumn     = 'auto:9'
opt.signcolumn     = 'auto:1-9'
opt.statuscolumn   = '%C%s%-l '

opt.foldlevel      = 99
opt.foldlevelstart = 99
opt.foldenable     = true

opt.splitright     = true
opt.splitbelow     = true
opt.splitkeep      = 'screen'

opt.ignorecase     = true
opt.smartcase      = true
opt.hlsearch       = true

opt.mouse          = 'a'
opt.mousemodel     = 'popup_setpos'

opt.autoread       = true
opt.autowrite      = false

opt.autocomplete   = true
opt.complete       = { '.', 'w', 'b', 'u', 't', 'F', 'o' }
opt.completeopt    = { 'menuone', 'popup', 'noselect' }
