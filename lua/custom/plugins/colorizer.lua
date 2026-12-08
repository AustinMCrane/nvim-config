return {
  -- Maintained fork of norcalli/nvim-colorizer.lua (the original uses deprecated vim.tbl_flatten)
  'catgoose/nvim-colorizer.lua',
  event = 'BufReadPre',
  opts = {
    filetypes = {
      '*', -- Highlight all files, but customize some others.
      css = { rgb_fn = true }, -- Enable parsing rgb(...) and rgba(...) functions in css.
      html = { names = false }, -- Disable parsing "names" like Blue or gray
    },
  },
}
