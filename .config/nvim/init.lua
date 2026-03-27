local lazypath = vim.fn.stdpath"data" .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system{
        "git", "clone", "--filter=blob:none",
	"https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
    }
end
vim.opt.rtp:prepend(lazypath)

require"lazy".setup{
    "rose-pine/neovim",
    "sheerun/vim-polyglot",
}

vim.cmd"colorscheme rose-pine"

vim.opt.number = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
