return {
  'stevearc/conform.nvim',
  opts = {
    formatters_by_ft = {
      c = { 'clang-format' },
      cpp = { 'clang-format' },
      css = { 'prettier' },
      go = { 'goimports', 'gofmt' },
      html = { 'prettier' },
      javascript = { 'prettierd', 'prettier', stop_after_first = true },
      javascriptreact = { 'prettierd', 'prettier', stop_after_first = true },
      php = { 'pint' },
      rust = { 'rustfmt' },
      typescript = { 'prettierd', 'prettier', stop_after_first = true },
      typescriptreact = { 'prettierd', 'prettier', stop_after_first = true },
      vue = { 'prettierd', 'prettier', stop_after_first = true },
      ['*'] = { 'trim_whitespace' },
    },
    format_on_save = { timeout = 500 },
  },
}
