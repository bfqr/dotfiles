local function review()
	vim.cmd("checktime")
	vim.cmd("DiffviewOpen --untracked-files=all")
end

vim.api.nvim_create_user_command("Revue", review, { desc = "Comparer les changements Git" })

local actions = {
	{ "gr", "Revoir les changements Git", review },
	{ "gu", "Actualiser la revue", "<Cmd>checktime<CR><Cmd>DiffviewRefresh<CR>" },
	{ "gl", "Parcourir les commits", "<Cmd>DiffviewFileHistory<CR>" },
	{ "gh", "Historique du fichier", "<Cmd>DiffviewFileHistory %<CR>" },
	{ "gs", "État Git", "<Cmd>Git<CR>" },
	{ "ff", "Trouver un fichier" },
	{ "fs", "Chercher du texte dans le projet" },
	{ "fb", "Fichiers ouverts" },
	{ "e", "Explorateur de fichiers" },
	{ "tt", "GitHub clair / sombre" },
	{ "fk", "Tous les raccourcis" },
}

for _, action in ipairs(actions) do
	if action[3] then
		vim.keymap.set("n", "<leader>" .. action[1], action[3], { desc = action[2] })
	end
end

vim.keymap.set("n", "<leader><leader>", function()
	vim.ui.select(actions, {
		prompt = "Que veux-tu faire ?",
		format_item = function(action)
			return ("Espace %-3s  %s"):format(action[1], action[2])
		end,
	}, function(action)
		if action then
			vim.schedule(function()
				vim.api.nvim_feedkeys(vim.g.mapleader .. action[1], "m", false)
			end)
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
