-- Display settings; texlab provides formatting via latexindent
local o = vim.opt_local
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.spell = true
o.textwidth = 72
o.colorcolumn = "73"
o.wrap = false

o.makeprg = "latexmk -pdf"
o.errorformat = '%E File "%f"\\, line %l\\, in %\\+%.%#,' ..
    '%Z%\\s\\+^,' ..
    '%C%\\s%\\+%m,' ..
    '%-G%.%#'
