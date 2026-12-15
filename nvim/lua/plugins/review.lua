return {
	{
		"projekt0n/github-nvim-theme",
		priority = 1000,
		config = function()
			local last_appearance
			local function sync_appearance()
				local appearance = "dark"
				if vim.fn.has("mac") == 1 then
					local style = vim.fn.system({ "defaults", "read", "-g", "AppleInterfaceStyle" })
					if not style:match("^Dark") then
						appearance = "light"
					end
				end
				if appearance ~= last_appearance then
					vim.cmd.colorscheme("github_" .. appearance .. "_default")
					last_appearance = appearance
				end
			end

			sync_appearance()
			vim.api.nvim_create_autocmd({ "FocusGained", "VimResume" }, {
				group = vim.api.nvim_create_augroup("GitHubAppearance", { clear = true }),
				callback = sync_appearance,
			})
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
