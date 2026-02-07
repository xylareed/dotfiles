vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false

vim.opt.relativenumber = true

vim.opt.termguicolors = true

vim.opt.background = "dark"
vim.cmd("colorscheme kanagawa")


vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.ocl",
  callback = function()
    vim.bo.filetype = "opencl"
  end,
})
