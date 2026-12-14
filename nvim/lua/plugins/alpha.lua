return {
	"goolord/alpha-nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },

	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.startify")

		dashboard.section.header.val = {
			"Revue de code",
			"",
			"Espace Espace   Menu des actions",
			"Espace gr       Changements Git",
			"Espace ff       Trouver un fichier",
			"Espace fs       Chercher du texte",
			"",
			"Dans la revue   Tab  fichier suivant   ]c  bloc suivant   g?  aide   q  fermer",
		}

		alpha.setup(dashboard.opts)
	end,
}
