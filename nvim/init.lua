local modern = vim.fn.has("nvim-0.11") == 1
local root = vim.fn.stdpath("data") .. (modern and "/lazy-review" or "/lazy")
local lazypath = root .. "/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local output = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
  if vim.v.shell_error ~= 0 then error(output) end
end
vim.opt.rtp:prepend(lazypath)
require("options")

if not modern then
  require("lazy").setup("plugins")
  return
end

-- Keep the 2024 editor plugins isolated from fresh Homebrew installs.
require("lazy").setup({
  require("plugins.review"),
  require("plugins.alpha"),
  require("plugins.lualine"),
  require("plugins.nvim-tree"),
  require("plugins.telescope"),
  { "tpope/vim-fugitive" },
  { "lewis6991/gitsigns.nvim", opts = {} },
}, {
  root = root,
  lockfile = vim.fn.stdpath("config") .. "/review-lock.json",
})
