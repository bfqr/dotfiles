return {
	"nvim-lualine/lualine.nvim",
	opts = {
		options = { theme = "auto", icons_enabled = false, section_separators = "", component_separators = "" },
		sections = {
			lualine_a = { "mode" },
			lualine_b = { "branch", "diff" },
			lualine_c = { { "filename", path = 1 } },
			lualine_x = { "diagnostics" },
			lualine_y = {
				function()
					return "Espace Espace • Menu"
				end,
			},
			lualine_z = { "location" },
		},
	},
}
