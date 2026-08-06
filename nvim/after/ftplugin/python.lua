-- Display settings; ruff handles formatting and reads pyproject.toml natively.
-- Override the builtin ftplugin's PEP 8 defaults (4-space) with our preference.
local o = vim.opt_local
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.textwidth = 80
o.colorcolumn = "80"
o.wrap = false
