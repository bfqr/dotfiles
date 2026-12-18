vim.g.mapleader = " "

vim.opt.guicursor = ""
vim.opt.clipboard = "unnamedplus"

vim.opt.number = true
vim.opt.cursorline = true
vim.opt.diffopt:append("algorithm:histogram")

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.swapfile = false
if vim.fn.isdirectory(vim.fn.expand("~/.vim/undodir")) == 1 then
	vim.opt.undodir = vim.fn.expand("~/.vim/undodir")
end
vim.opt.undofile = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"

vim.opt.updatetime = 500

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Surligner le texte copié",
	group = vim.api.nvim_create_augroup("HighlightYank", { clear = true }),
	callback = function()
		vim.hl.on_yank({ higroup = "IncSearch", timeout = 200 })
	end,
})
