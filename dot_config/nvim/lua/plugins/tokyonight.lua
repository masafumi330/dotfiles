return {
	"folke/tokyonight.nvim",
	lazy = true,
	opts = {
		style = "storm",
		on_highlights = function(hl, c)
			hl.WinSeparator = { fg = c.blue, bold = true }
		end,
	},
}
