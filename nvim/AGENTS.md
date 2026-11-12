# Neovim configuration

- `init.lua` loads `lua/config/lazy.lua`; initialize lazy.nvim only once.
- Plugin specifications live in `lua/plugins.lua`.
- R.nvim provides the `r_ls` language server. R-related buffers use nvim-cmp with `nvim_lsp`; ncm2 remains enabled for other filetypes. Do not enable legacy Nvim-R, ncm-R, cmp-r, or blink alongside this setup.
- Check startup with `nvim --headless '+qa'`.
- For R integration checks, open a scratch buffer with `:setfiletype r`, wait for the `r_ls` client to initialize, and request `textDocument/completion` for `mea`; results should include `mean`.
- R.nvim initializes asynchronously. Let initialization finish before exiting headless filetype tests, and run R integration tests sequentially to avoid shared temporary-directory cleanup races.
