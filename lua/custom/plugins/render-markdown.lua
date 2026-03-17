return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  ft = { 'markdown' },
  opts = {
    heading = { enabled = true },
    code = { enabled = true, style = 'full' },
    checkbox = { enabled = true },
  },
}
