-- Prose-friendly settings for markdown and text files
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("prose_settings", { clear = true }),
  pattern = { "markdown", "text" },
  callback = function()
    -- Soft wrap at word boundaries
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.textwidth = 0

    -- Spell checking
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "en_us"

    -- Conceal syntax (e.g., **bold** renders as bold)
    vim.opt_local.conceallevel = 2

    -- Navigate by visual lines
    vim.keymap.set("n", "j", "gj", { buffer = true })
    vim.keymap.set("n", "k", "gk", { buffer = true })
  end,
})
