-- -- Experimental
-- require('vim._core.ui2').enable({
--   targets = {'cmd', 'dialog', 'msg', 'pager'},
--   cmd = { height = 0.75, },
--   dialog = {
--     height = 0.75,
--   },
--   msg = {
--     height = 0.75,
--     timeout = 4000,
--   },
--   pager = {
--     height = 0.999,
--   },
-- })
--

vim.g.tex_flavor = "tex"
vim.g.disable_autoformat = true

-- NOTE: Has to use vim.opt here for append
vim.opt.isfname:append("@-@")
vim.o.fileformat = "unix"

vim.o.mouse = ""
vim.o.mousehide = true
vim.o.clipboard = "unnamedplus"

-- True color
vim.o.termguicolors = true

-- Enable local configs
vim.o.exrc = true
vim.o.secure = true

-- Line numbers: current + relative
vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.scrolloff = 12

-- Tab defaults
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.smartindent = true

-- Decrease update time
vim.o.updatetime = 200
vim.o.timeoutlen = 300

-- Color column
vim.o.colorcolumn = "80"

-- Keep signcolumn on by default
vim.o.signcolumn = "yes"

-- Search (`/...`) syntax and behavior
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false
vim.o.incsearch = true

-- Vertical splits split to the right by default
vim.o.splitright = true

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true
vim.o.undodir = os.getenv("HOME") .. "/.cache/nvim/undodir"
vim.o.swapfile = false
vim.o.backup = false

-- Completion experience
vim.o.completeopt = "menuone,noselect,popup,fuzzy"
