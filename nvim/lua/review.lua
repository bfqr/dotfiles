local builtin = require("telescope.builtin")

local function review()
	vim.cmd("checktime")
	vim.cmd("DiffviewOpen --untracked-files=all")
end

vim.api.nvim_create_user_command("Revue", review, { desc = "Comparer les changements Git" })

local actions = {
	{ "gr", "Revoir les changements Git", review },
	{
		"gu",
		"Actualiser la revue",
		function()
			vim.cmd.checktime()
			vim.cmd.DiffviewRefresh()
		end,
	},
	{ "gl", "Parcourir les commits", vim.cmd.DiffviewFileHistory },
	{
		"gh",
		"Historique du fichier",
		function()
			vim.cmd("DiffviewFileHistory %")
		end,
	},
	{ "gs", "État Git", vim.cmd.Git },
	{ "ff", "Trouver un fichier", builtin.find_files },
	{ "fs", "Chercher du texte dans le projet", builtin.live_grep },
	{ "fb", "Fichiers ouverts", builtin.buffers },
	{ "fg", "Fichiers suivis par Git", builtin.git_files },
	{ "fo", "Fichiers récents", builtin.oldfiles },
	{ "e", "Explorateur de fichiers", vim.cmd.NvimTreeToggle },
	{
		"tt",
		"GitHub clair / sombre",
		function()
			vim.cmd.colorscheme(vim.o.background == "dark" and "github_light_default" or "github_dark_default")
		end,
	},
	{ "fk", "Tous les raccourcis", builtin.keymaps },
}

for _, action in ipairs(actions) do
	vim.keymap.set("n", "<leader>" .. action[1], action[3], { desc = action[2] })
end

vim.keymap.set("n", "<leader><leader>", function()
	vim.ui.select(actions, {
		prompt = "Que veux-tu faire ?",
		format_item = function(action)
			return ("Espace %-3s  %s"):format(action[1], action[2])
		end,
	}, function(action)
		if action then
			vim.schedule(action[3])
		end
	end)
end, { desc = "Menu des actions" })

-- Reload external edits only when the buffer has no local changes.
vim.opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
	group = vim.api.nvim_create_augroup("ReviewReload", { clear = true }),
	callback = function(event)
		if vim.bo[event.buf].buftype == "" and not vim.bo[event.buf].modified and vim.fn.getcmdwintype() == "" then
			vim.cmd("checktime " .. event.buf)
		end
	end,
})
