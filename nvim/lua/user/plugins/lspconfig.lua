return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'williamboman/mason.nvim',
    'williamboman/mason-lspconfig.nvim',
    'b0o/schemastore.nvim',
  },
  config = function()
    -- Setup Mason to automatically install LSP servers
    require('mason').setup()
    require('mason-lspconfig').setup({ automatic_installation = true })

    local capabilities = require('cmp_nvim_lsp').default_capabilities(vim.lsp.protocol.make_client_capabilities())

    -- capabilities.textDocument.foldingRange = {
    --     dynamicRegistration = false,
    --     lineFoldingOnly = true
    -- }

    capabilities.textDocument.completion.completionItem.snippetSupport = true

    -- Emmet
    vim.lsp.config('emmet_ls', {
      capabilities = capabilities,
      filetypes = { "astro", "blade", "css", "eruby", "gotmpl", "html", "htmldjango", "javascriptreact", "less", "markdown", "markdown.mdx", "pug", "sass", "scss",
        "svelte", "templ", "template", "typescriptreact", "vue" },
    })
    vim.lsp.enable('emmet_ls')

    -- HTML
    vim.lsp.config('html',{
      capabilities = capabilities,
      filetypes = { 'html', 'templ', 'gotmpl', 'blade', 'markdown', 'markdown.mdx', 'template' },
    })
    vim.lsp.enable('html')

    -- CSS
    vim.lsp.config('cssls', {
      capabilities = capabilities,
    })
    vim.lsp.enable('cssls')

    -- HTMX
    vim.lsp.config('htmx', {
      capabilities = capabilities,
      filetypes = { 'html', 'templ', 'blade', 'gotmpl', 'template' },
    })
    vim.lsp.enable('htmx')

    -- Markdown
    vim.lsp.config('marksman', { capabilities = capabilities })
    vim.lsp.enable('marksman')

    -- Python
    vim.lsp.config('pyright', { capabilities = capabilities })
    vim.lsp.enable('pyright')

    -- Go
    vim.lsp.config('gopls', {
      capabilities = capabilities,
      filetypes = { "go", "gomod", "gowork", "gotmpl", "templ", "template" },
      settings = {
        gopls = {
            templateExtensions = { "tmpl", "templ" },
        }
      },
    })
    vim.lsp.enable('gopls')

    -- PHP
    vim.lsp.config('intelephense', {
      commands = {
        IntelephenseIndex = {
          function()
            vim.lsp.buf.execute_command({ command = 'intelephense.index.workspace' })
          end,
        },
      },
      on_attach = function(client, bufnr)
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
      end,
      capabilities = capabilities
    })
    vim.lsp.enable('intelephense')

    -- Typescript
    vim.lsp.config('ts_ls', {
      on_attach = function(client, bufnr)
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
      end,
      init_options = {
        plugins = {
          {
            name = "@vue/typescript-plugin",
            location = vim.fn.stdpath 'data' .. '/mason/packages/vue-language-server/node_modules/@vue/language-server',
            languages = {"vue"},
          },
        },
      },
      filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "vue",
      },
      capabilities = capabilities,
    })
    vim.lsp.enable('ts_ls')

    -- Vue
    vim.lsp.config('vue_ls', {
      on_attach = function(client, bufnr)
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
      end,
      capabilities = capabilities,
    })
    vim.lsp.enable('vue_ls')

    -- ESLint
    vim.lsp.config('eslint', {
      capabilities = capabilities,
      filetypes = {
        'javascript', 'javascriptreact',
        'typescript', 'typescriptreact',
        'vue',
      },
      on_attach = function(_, bufnr)
        vim.api.nvim_create_autocmd('BufWritePre', {
          buffer = bufnr,
          command = 'EslintFixAll',
        })
      end,
    })
    vim.lsp.enable('eslint')

    -- Tailwind CSS
    vim.lsp.config('tailwindcss', { capabilities = capabilities })
    vim.lsp.enable('tailwindcss')

    -- JSON
    vim.lsp.config('jsonls', {
      capabilities = capabilities,
      settings = {
        json = {
          schemas = require('schemastore').json.schemas(),
          validate = { enable = true },
        },
      },
    })
    vim.lsp.enable('jsonls')

    -- YAML
    vim.lsp.config('yamlls', {
      capabilities = capabilities,
      settings = {
        yaml = {
          schemaStore = {
            enable = false,
            url = "",
          },
          schemas = require('schemastore').yaml.schemas(),
        },
      },
    })
    vim.lsp.enable('yamlls')

    -- Rust
    -- Use stable's rust-analyzer directly, since the rustup proxy fails in projects
    -- pinned to toolchains that don't ship it (e.g. esp).
    local rust_analyzer = 'rust-analyzer'
    if vim.fn.executable('rustup') == 1 then
      local path = vim.trim(vim.fn.system({ 'rustup', 'which', '--toolchain', 'stable', 'rust-analyzer' }))
      if vim.v.shell_error == 0 then
        rust_analyzer = path
      end
    end
    vim.lsp.config('rust_analyzer', {
      capabilities = capabilities,
      cmd = { rust_analyzer },
      settings = {
        ["rust-analyzer"] = {
          diagnostics = {
            enable = false,
          },
        },
      },
    })
    vim.lsp.enable('rust_analyzer')

    -- C/C++
    vim.lsp.config('clangd', {
      capabilities = capabilities,
      cmd = { 'clangd', '--background-index', '--clang-tidy', '--header-insertion=iwyu' },
    })
    vim.lsp.enable('clangd')

    -- Keymaps
    vim.keymap.set('n', '<Leader>d', '<cmd>lua vim.diagnostic.open_float()<CR>')
    vim.keymap.set('n', '[d', '<cmd>lua vim.diagnostic.goto_prev()<CR>')
    vim.keymap.set('n', ']d', '<cmd>lua vim.diagnostic.goto_next()<CR>')
    vim.keymap.set('n', '<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<CR>')
    vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>')
    vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>')
    vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>')
    vim.keymap.set('n', '<Leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>')
    vim.keymap.set('n', 'zR', require('ufo').openAllFolds)
    vim.keymap.set('n', 'zM', require('ufo').closeAllFolds)

    -- Diagnostic configuration
    vim.diagnostic.config({
      virtual_text = false,
      float = {
        source = true,
      }
    })

    -- Sign configuration
    vim.fn.sign_define('DiagnosticSignError', { text = '', texthl = 'DiagnosticSignError' })
    vim.fn.sign_define('DiagnosticSignWarn', { text = '', texthl = 'DiagnosticSignWarn' })
    vim.fn.sign_define('DiagnosticSignInfo', { text = '', texthl = 'DiagnosticSignInfo' })
    vim.fn.sign_define('DiagnosticSignHint', { text = '', texthl = 'DiagnosticSignHint' })
  end,
}
