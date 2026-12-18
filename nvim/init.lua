local root = vim.fn.stdpath("data") .. "/lazy-review"
local lazypath = root .. "/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local output = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
	if vim.v.shell_error ~= 0 then
		error(output)
	end
end
vim.opt.rtp:prepend(lazypath)
require("options")

require("lazy").setup("plugins", { root = root })
require("keymaps")
require("review")
