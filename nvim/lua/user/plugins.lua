-- Bootstrap Lazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Color scheme
  { import = 'user.plugins.tokyonight' },

  -- Add, change, and delete surrounding text.
  { 'tpope/vim-surround' },

  -- Pairs of handy bracket mappings, like [b and ]b.
  { 'tpope/vim-unimpaired' },

  -- Indent autodetection with editorconfig support.
  { 'tpope/vim-sleuth' },

  -- Allow plugins to enable repeating of commands.
  { 'tpope/vim-repeat' },

  -- Enable * searching with visually selected text.
  { 'nelstrom/vim-visual-star-search' },

  -- Automatically create parent dirs when saving.
  { 'jessarcher/vim-heritage' },

  -- Text objects for HTML attributes.
  { 'whatyouhide/vim-textobj-xmlattr', dependencies = 'kana/vim-textobj-user'},

  -- Automatically set the working directory to the project root.
  { import = 'user.plugins.vim-rooter' },

  -- Automatically add closing brackets, quotes, etc.
  { 'windwp/nvim-autopairs', config = true },

  -- All closing buffers without closing the split window.
  { import = 'user.plugins.bufdelete' },

  -- Automatically fix indentation when pasting code.
  { import = 'user.plugins.vim-pasta' },

  -- Fuzzy finder
  { import = 'user.plugins.telescope' },

  -- File tree sidebar
  { import = 'user.plugins.nvim-tree' },

  -- A Status line.
  { import = 'user.plugins.lualine' },

  -- Add a dashboard.
  { import = 'user.plugins.dashboard-nvim' },

  -- Git integration.
  { import = 'user.plugins.gitsigns' },

  -- Git commands.
  { import = 'user.plugins.fugitive' },

  -- Improved syntax highlighting
  { import = 'user.plugins.treesitter' },

  -- Auto close and rename HTML/JSX/Vue/Blade tags
  { 'windwp/nvim-ts-autotag', config = true },

  -- Language Server Protocol.
  { import = 'user.plugins.lspconfig' },

  -- Completion
  { import = 'user.plugins.cmp' },

  -- PHP Refactoring Tools
  { import = 'user.plugins.phpactor' },

  -- Project Configuration.
  { import = 'user.plugins.projectionist' },

  -- Testing helper
  { import = 'user.plugins.vim-test' },

  -- Github Copilot
  -- { import = 'user.plugins.copilot'},

  -- Colorize Hex Codes
  { import = 'user.plugins.colorizer' },

  -- Working with variants of a word.
  { 'tpope/vim-abolish' },

  -- Better Code Folding
  { import = 'user.plugins.ufo' },

  -- Allow tree to action lsp file operations
  { 'antosha417/nvim-lsp-file-operations', dependencies = { "nvim-lua/plenary.nvim", "kyazdani42/nvim-tree.lua"}, config = true },

  -- Code Actions
  { 'stevearc/dressing.nvim' },

  -- Vim Blade
  { 'jwalton512/vim-blade' },

  -- Vim to Tmux
  { 'preservim/vimux' },

  -- Auto Format Code
  { import = 'user.plugins.conform' },

  -- Swagger Preview
  { import = 'user.plugins.swagger-preview' },

  -- HTTP Server
  { import = 'user.plugins.rest' },
})
