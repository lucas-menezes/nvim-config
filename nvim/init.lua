require("common")
require("julia")
require("config.lazy")
require("theme")
require("vimtree")
require('nvim-treesitter').setup {
  install_dir = vim.fn.stdpath('data') .. '/site'
}
require('nvim-treesitter').install {
  'julia', 'r', 'python', 'csv', 'markdown', 'markdown_inline', 'latex', 'rnoweb', 'typst', 'yaml'
}
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('RTreeSitter', { clear = true }),
  pattern = { 'r', 'rmd', 'quarto', 'rnoweb', 'rhelp', 'rtypst' },
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
    if lang and #vim.api.nvim_get_runtime_file('parser/' .. lang .. '.*', false) > 0 then
      vim.treesitter.start(ev.buf, lang)
    end
  end,
})
