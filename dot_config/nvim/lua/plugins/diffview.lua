return {
	{
		"sindrets/diffview.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
		keys = {
			{
				"<leader>gp",
				"<cmd>DiffviewOpen origin/production<cr>",
				desc = "Diffview Open against origin/production",
			},
			{
				"<leader>gh",
				"<cmd>DiffviewOpen HEAD^<cr>",
				desc = "Diffview Open against HEAD^",
			},
			-- { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
			-- { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview Branch History" },
			{ "<leader>gC", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
		},
		opts = {},
	},
}
