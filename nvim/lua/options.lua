-- @doc only vim.o here

---@diagnostic disable-next-line: undefined-global
local opt          = vim.opt

-- Appearance settings
opt.termguicolors  = true
opt.cursorline     = true
opt.cursorcolumn   = false
opt.laststatus     = 3
opt.winborder      = 'rounded'
opt.wildoptions    = { 'pum', 'fuzzy' }
opt.wildmode       = { 'noselect:lastused', 'full' }
opt.cmdheight      = 0

-- Fill chars
opt.fillchars      = {
	vert      = '│',
	vertleft  = '┤',
	vertright = '├',
	verthoriz = '┼',
	horiz     = '─',
	horizup   = '┴',
	horizdown = '┬',
	foldopen  = '',
	foldclose = '',
	foldsep   = '│',
	diff      = '-',
	msgsep    = ' ',
	eob       = '~',
	lastline  = '@',
	trunc     = '>',
	truncrl   = '<',
}

-- List settings
opt.list           = true
opt.listchars      = {
	eol   = '↴',
	tab   = '󰌒 ',
	space = '·',
	trail = '-',
	nbsp  = '+',
}

-- Indent settings
opt.tabstop        = 4
opt.softtabstop    = 0
opt.shiftwidth     = 4
opt.smarttab       = true
opt.smartindent    = true
opt.breakindent    = true

-- Scroll settings
opt.scrolloff      = 10

-- Wrap settings
opt.linebreak      = false

-- Columns settings
opt.relativenumber = true
opt.number         = true
opt.numberwidth    = 1
opt.foldcolumn     = 'auto:9'
opt.signcolumn     = 'auto:1-9'

-- Fold settings
opt.foldlevel      = 99
opt.foldlevelstart = 99
opt.foldenable     = true

-- Split settings
opt.splitright     = true
opt.splitbelow     = true
opt.splitkeep      = 'screen'

-- Search settings
opt.ignorecase     = true
opt.smartcase      = true
opt.hlsearch       = true

-- Mouse settings
opt.mouse          = 'a'
opt.mousemodel     = 'popup_setpos'

opt.updatetime     = 100
opt.showmode       = true

opt.autoread       = true
opt.autowrite      = false

opt.autocomplete   = true
opt.complete       = { '.', 'w', 'b', 'u', 't', 'F', 'o' }
opt.completeopt    = { 'menuone', 'popup', 'noselect' }
