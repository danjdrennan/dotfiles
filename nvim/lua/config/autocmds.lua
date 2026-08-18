local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Strip trailing whitespace on save
autocmd("BufWritePre", {
  group = augroup("StripWhitespace", { clear = true }),
  pattern = "*",
  command = [[%s/\s\+$//e]],
})

-- Highlight on yank
autocmd("TextYankPost", {
  group = augroup("YankHighlight", { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

autocmd("BufWritePost", {
  group = augroup("FormatOnSave", { clear = true }),
  pattern = "*",
  callback = function()
    if not (vim.g.disable_autoformat or vim.b.disable_autoformat or
      vim.t.disable_autoformat or vim.w.disable_autoformat) then
      local bufnr = vim.api.nvim_get_current_buf()
      local clients = vim.lsp.get_clients({ bufnr = bufnr })

      local formatters = {}
      for _, client in ipairs(clients) do
        -- See `:h lsp-format` for api changes to get formatting options.
        -- 2024-11-14, neovim(454ae672) updated this api call.
        if client:supports_method('textDocument/formatting') then
          table.insert(formatters, client)
        end
      end

      if #formatters > 0 then
        vim.lsp.buf.format({ id = formatters[1].id })
      end
    end
  end,
})
