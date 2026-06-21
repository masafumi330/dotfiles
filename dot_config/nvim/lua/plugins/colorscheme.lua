return {
	{
		"folke/tokyonight.nvim",
		disabled = true,
		opts = {
			on_highlights = function(hl, _)
				hl.WinSeparator = { fg = "#5eacd3", bold = true }
			end,
		},
	},
}
