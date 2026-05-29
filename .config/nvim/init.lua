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
    "habamax/vim-godot",
}

vim.cmd"colorscheme ryochan"

vim.opt.list = true
vim.opt.listchars = {
    tab = "> ",
    trail = "_",
    nbsp = "␣",
    extends = ">",
    precedes = "<",
    conceal = "*",
}

vim.opt.number = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.cursorline = true
vim.opt.cursorcolumn = true
vim.opt.colorcolumn = "80"
vim.opt.wrap = false

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>s", "a{<CR>}<Esc>O<Tab>")
vim.keymap.set("n", "<leader>S", "a{<CR>};<Esc>O<Tab>")

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = "*.gd",
    callback = function()
        vim.bo.filetype = "gdscript"
    end,
})
