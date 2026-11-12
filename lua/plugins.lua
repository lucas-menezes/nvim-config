return {
  "rebelot/kanagawa.nvim",
  "kyazdani42/nvim-tree.lua",
  "kyazdani42/nvim-web-devicons",
  "romgrk/barbar.nvim",
  "nvim-lualine/lualine.nvim",
  {"nvim-treesitter/nvim-treesitter", lazy = false, build = ":TSUpdate" },
  {"roxma/nvim-yarp", build = "pip install -r requirements.txt" },
  {
    "ncm2/ncm2",
    config = function()
      vim.opt.completeopt = { "noinsert", "menuone", "noselect" }

      local r_filetypes = { r = true, rmd = true, quarto = true, rnoweb = true, rhelp = true, rtypst = true }
      vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
        group = vim.api.nvim_create_augroup("CompletionEngine", { clear = true }),
        callback = function(ev)
          if r_filetypes[vim.bo[ev.buf].filetype] then
            vim.call("ncm2#disable_for_buffer")
          else
            vim.call("ncm2#enable_for_buffer")
          end
        end,
      })
    end,
  },
  "ncm2/ncm2-bufword",
  "ncm2/ncm2-path",
  "JuliaEditorSupport/julia-vim",
  "ncm2/ncm2-jedi",
  "kylechui/nvim-surround",
  {
    "R-nvim/R.nvim",
    lazy = false,
    opts = {
      R_args = { "--quiet", "--no-save" },
      external_term = "",
      hook = {
        on_filetype = function()
          vim.keymap.set("n", "<C-x>", "<Plug>RDSendLine", { buffer = true, desc = "Send R line and move down" })
          vim.keymap.set("x", "<C-x>", "<Plug>RSendSelection", { buffer = true, desc = "Send R selection" })
          vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "R documentation" })
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "R definition" })
          vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, { buffer = true, desc = "Rename R symbol" })
        end,
      },
    },
    config = function(_, opts)
      require("r").setup(opts)
    end,
  },
  { "gaalcaras/ncm-R", enabled = false },
  {
    "hrsh7th/nvim-cmp",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local cmp = require("cmp")
      cmp.setup({ enabled = false })
      cmp.setup.filetype({ "r", "rmd", "quarto", "rnoweb", "rhelp", "rtypst" }, {
        enabled = true,
        snippet = {
          expand = function(args)
            vim.snippet.expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-n>"] = cmp.mapping.select_next_item(),
          ["<C-k>"] = cmp.mapping.select_prev_item(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = false }),
        }),
        sources = { { name = "nvim_lsp" } },
      })
    end,
  },
  { "R-nvim/cmp-r", enabled = false },
  { "saghen/blink.lib", enabled = false },
  { "Saghen/blink.cmp", enabled = false },
  "hello-world-bfree/nvim-duckdb",
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },
  "quarto-dev/quarto-nvim",
  { "jalvesaq/Nvim-R", enabled = false },
  "sirver/UltiSnips",
  "ncm2/ncm2-ultisnips",
  "roxma/vim-hug-neovim-rpc",
  {
	'chomosuke/typst-preview.nvim',
  	lazy = false, 
  	version = '1.*',
  	opts = {}, 
  }
}
