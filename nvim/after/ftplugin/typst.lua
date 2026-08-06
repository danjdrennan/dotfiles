-- Display settings; tinymist provides formatting
local o = vim.opt_local
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.spell = true
o.textwidth = 72
o.colorcolumn = "72"
o.wrap = false

o.makeprg = "typst compile"
o.errorformat = '%E File "%f"\\, line %l\\, in %\\+%.%#,' ..
    '%Z%\\s\\+^,' ..
    '%C%\\s%\\+%m,' ..
    '%-G%.%#'
