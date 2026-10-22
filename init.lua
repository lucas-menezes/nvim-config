local vim = vim
local Plug = vim.fn['plug#']



vim.call('plug#begin')

Plug('rebelot/kanagawa.nvim')
Plug('kyazdani42/nvim-tree.lua')
Plug('kyazdani42/nvim-web-devicons')
Plug('romgrk/barbar.nvim')
Plug('nvim-lualine/lualine.nvim')
Plug('nvim-treesitter/nvim-treesitter', {['do'] = ':TSUpdate'})
Plug('ncm2/ncm2')
Plug('roxma/nvim-yarp', { ['do'] = 'pip install -r requirements.txt' })
Plug('ncm2/ncm2-bufword')
Plug('ncm2/ncm2-path')
Plug('JuliaEditorSupport/julia-vim')
Plug('autozimu/LanguageClient-neovim', {['branch'] = 'next', ['do'] = 'bash install.sh'})
Plug('ncm2/ncm2-jedi')
Plug('kylechui/nvim-surround')
Plug('R-nvim/R.nvim')
Plug('gaalcaras/ncm-R')
Plug('tpope/vim-dadbod')
Plug('romus204/tree-sitter-manager.nvim')
Plug('hrsh7th/nvim-cmp')
Plug('hrsh7th/cmp-nvim-lsp')
Plug('R-nvim/R.nvim')
Plug('R-nvim/cmp-r')
Plug('saghen/blink.lib')
Plug('Saghen/blink.cmp')
Plug('3rd/image.nvim')
Plug('hello-world-bfree/nvim-duckdb')
Plug('windwp/nvim-autopairs')
Plug('quarto-dev/quarto-nvim')

-- Maybe use coc-nvim?


vim.call('plug#end')

home = os.getenv("HOME")
package.path = home .. "/.config/nvim/?.lua;" .. package.path

require"common"
require"theme"
require"vimtree"
require"barbar"
require"lua_line"
require"img"
require"julia"

require("tree-sitter-manager").setup({
    -- Possibly embedded in Quarto, RMarkdown, Rnoweb, and RTypst
    ensure_installed = { "yaml" },
    -- Everything else
    auto_install = true,
})

require("blink-cmp").setup({
    sources = {
        default = {
            "lsp",
            "path",
        },
    },
    signature = { enabled = true },
})

local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup()

require("nvim-autopairs").setup {}
