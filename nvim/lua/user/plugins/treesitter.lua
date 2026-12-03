return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  dependencies = {
    'JoosepAlviste/nvim-ts-context-commentstring',
    { 'nvim-treesitter/nvim-treesitter-textobjects', branch = 'main' },
  },
  config = function()
    local ts = require('nvim-treesitter')

    -- Register custom Blade parser
    require('nvim-treesitter.parsers').blade = {
      install_info = {
        url = 'https://github.com/EmranMR/tree-sitter-blade',
        files = { 'src/parser.c' },
        branch = 'main',
      },
      filetype = 'blade',
    }

    local parsers = {
      'bash', 'blade', 'c', 'cmake', 'comment', 'cpp', 'css', 'csv', 'diff', 'dockerfile',
      'gitcommit', 'gitignore', 'go', 'gomod', 'gosum', 'gotmpl', 'gowork',
      'html', 'http', 'javascript', 'jsdoc', 'json', 'lua',
      'markdown', 'markdown_inline', 'php', 'phpdoc', 'printf',
      'python', 'regex', 'rust', 'scss', 'sql', 'templ', 'tmux', 'toml',
      'tsx', 'typescript', 'vue', 'xml', 'yaml',
    }

    ts.install(parsers)

    -- Blade filetype detection
    vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
      group = vim.api.nvim_create_augroup('BladeFiltypeRelated', { clear = true }),
      pattern = '*.blade.php',
      callback = function()
        vim.bo.filetype = 'blade'
      end,
    })

    -- Enable treesitter highlighting and indent for all configured parsers + blade
    local ft_patterns = { 'blade' }
    for _, parser in ipairs(parsers) do
      vim.list_extend(ft_patterns, vim.treesitter.language.get_filetypes(parser))
    end

    vim.api.nvim_create_autocmd('FileType', {
      pattern = ft_patterns,
      callback = function(args)
        vim.treesitter.start(args.buf)
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })

    -- Wire up ts-context-commentstring for built-in gc commenting
    require('ts_context_commentstring').setup {}

    -- Textobjects
    require('nvim-treesitter-textobjects').setup {
      select = { lookahead = true },
    }

    local ts_select = require('nvim-treesitter-textobjects.select')
    local textobjects = {
      ['if'] = '@function.inner',
      ['af'] = '@function.outer',
      ['ia'] = '@parameter.inner',
      ['aa'] = '@parameter.outer',
    }
    for key, obj in pairs(textobjects) do
      vim.keymap.set({ 'x', 'o' }, key, function()
        ts_select.select_textobject(obj, 'textobjects')
      end)
    end
  end,
}
