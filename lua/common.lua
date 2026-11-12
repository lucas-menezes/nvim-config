
vim.wo.number = true

vim.g.mouse = 'a'
vim.opt.encoding = "utf-8"

vim.opt.swapfile = false

vim.opt.scrolloff = 7
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.fileformat = "unix"
vim.opt.wrap = true

vim.opt.spell = true

vim.opt.spelllang = { "pt_br", "en" }

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text", "gitcommit", "latex", "tex", "typst" },
  callback = function()
    vim.opt_local.spell = true
  end,
})

local function map(mode, lhs, rhs, desc, opts)
	opts = opts or {silent = true}
	opts.desc = desc
	vim.keymap.set(mode, lhs, rhs, opts)
end

map('n', '<C-x>', 'yy<C-w><C-j>pi<cr><C-\\><C-n><C-w><C-k>j', 'REPL paste and execute')
map({'n', 't'}, '<C-h>', '<C-w>h', 'Transition to left split')
map({'n', 't'}, '<C-j>', '<C-w>j', 'Transition to under split')
map({'n', 't'}, '<C-k>', '<C-w>k', 'Transition to upper split')
map({'n', 't'}, '<C-l>', '<C-w>l', 'Transition to right split')
map('n', '<M-e>', '<cmd>vsplit<cr><C-w>l', 'Create vertical split')
map('n', '<M-o>', '<cmd>split<cr><C-w>j', 'Create horizontal split')

map('n', '<M-q>', '<cmd>q<cr>', 'Close current split')
map('t', '<M-w>', '<C-\\><C-n>', 'Return to normal mode from terminal mode')
map('x', '<C-x>', '}$y<C-w><C-j>pi<cr><C-\\><C-n><C-w><C-k>j', 'REPL paste and execute while selecting text')
map('n', '<C-e>', '<cmd>split<cr><C-w>j<cmd>term<cr>', 'Open new terminal under current split')
map('n', '<C-n>v', '<cmd>NvimTreeOpen<cr>', 'Open NeovimTree')
map('i', '<C-p>', '%>%')
map('n', '<M-j><M-o>','<cmd>vsplit<cr><cmd>split<cr><C-w>j<cmd>term<cr><C-w>l<cmd>split<cr><C-w>j<cmd>term<cr>iduckdb<cr><C-\\><C-n><C-w>hijulia<cr><Esc><cmd>NvimTreeOpen<cr>','Open splitted buffer between julia and DuckDB')
map('n', '<M-r><M-o>','<cmd>vsplit<cr><cmd>split<cr><C-w>j<cmd>term<cr><C-w>l<cmd>split<cr><C-w>j<cmd>term<cr>iduckdb<cr><C-\\><C-n><C-w>hiradian<cr><Esc><cmd>NvimTreeOpen<cr>','Open splitted buffer between R and DuckDB')
map('n', '!', '^', 'Substitute Home command on normal mode')
map('n', '<M-c>', '6i`<Esc>2hi{r}<cr><Esc><S-o>', 'Quarto chunck cell')

vim.cmd([[set completeopt=noinsert,menuone,noselect]])
