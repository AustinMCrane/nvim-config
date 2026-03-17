return {
  'iamcco/markdown-preview.nvim',
  cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview' },
  ft = { 'markdown' },
  build = 'cd app && npx --yes yarn install',
  config = function()
    vim.g.mkdp_auto_start = 0
    vim.g.mkdp_browser = ''
  end,
}
