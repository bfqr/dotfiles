return {
	{
		"projekt0n/github-nvim-theme",
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("github_dark_default")
			vim.keymap.set("n", "<leader>tt", function()
				vim.cmd.colorscheme(vim.o.background == "dark" and "github_light_default" or "github_dark_default")
			end, { desc = "GitHub clair / sombre" })
		end,
	},
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose", "DiffviewRefresh" },
		opts = {
			use_icons = false,
			file_panel = { listing_style = "list", win_config = { width = 28 } },
			keymaps = {
				view = { { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Fermer la revue" } } },
				file_panel = { { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Fermer la revue" } } },
				file_history_panel = { { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Fermer la revue" } } },
			},
		},
	},
}
