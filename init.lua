vim.o.termguicolors = true
vim.api.nvim_set_hl(0, "Normal", { bg = "#000000" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#000000" })

vim.opt.tabstop = 4 -- A Tab character looks like 4 spaces
vim.opt.shiftwidth = 4 -- Indent by 4 spaces
vim.opt.expandtab = true -- Use spaces, not literal tab characters

-- Don't fucking insert a newline at the end of my file
vim.opt.fixeol = false

vim.o.laststatus = 3

vim.o.statusline = " %f %= %l:%c "

vim.cmd([[
  hi StatusLine guibg=#1e1e1e guifg=#d0d0d0
  hi StatusLineNC guibg=#161616 guifg=#707070
]])

vim.keymap.set({'n', 'v'}, 'y', '"+y', { noremap = true })
vim.keymap.set({'n', 'v'}, 'Y', '"+Y', { noremap = true })
vim.keymap.set({'n', 'v'}, 'p', '"+p', { noremap = true })
vim.keymap.set({'n', 'v'}, 'P', '"+P', { noremap = true })
vim.keymap.set({'n', 'v'}, 'd', '"+d', { noremap = true })
vim.keymap.set({'n', 'v'}, 'D', '"+D', { noremap = true })

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("semantic_colors")
require("lazy").setup("plugins")

