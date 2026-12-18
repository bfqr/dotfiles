local close = { { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Fermer la revue" } } }

return {
	{ "tpope/vim-fugitive" },
	{ "lewis6991/gitsigns.nvim", opts = {} },
	{
		"sindrets/diffview.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose", "DiffviewRefresh" },
		opts = {
			use_icons = false,
			file_panel = { listing_style = "list", win_config = { width = 28 } },
			keymaps = {
				view = close,
				file_panel = close,
				file_history_panel = close,
			},
		},
	},
}
