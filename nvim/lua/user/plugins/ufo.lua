return {
  'kevinhwang91/nvim-ufo',
  dependencies = {'kevinhwang91/promise-async'},
  event = "BufReadPost",
  opts = {
    provider_selector = function()
      return { 'treesitter', 'indent' }
    end,
    close_fold_kinds_for_ft = {
      default = {
        "imports",
        "comments",
      },
    },
  },
}
