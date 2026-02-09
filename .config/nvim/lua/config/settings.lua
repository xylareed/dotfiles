
-- base46 setup
vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46_cache/"

for _, v in ipairs(vim.fn.readdir(vim.g.base46_cache)) do
	dofile(vim.g.base46_cache .. v)
end

-- lines, tabs, spacing
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false

vim.opt.relativenumber = true

-- colors
vim.opt.termguicolors = true
vim.opt.background = "dark"
-- vim.cmd("colorscheme flexoki")

-- extras
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.ocl",
  callback = function()
    vim.bo.filetype = "opencl"
  end,
})
