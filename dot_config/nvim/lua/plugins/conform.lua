return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	opts = {
		formatters_by_ft = {
			-- Web系
			html = { "prettier" },
			css = { "prettier" },
			scss = { "prettier" },
			javascript = { "prettier" },
			javascriptreact = { "prettier" }, -- .jsx
			typescript = { "prettier" },
			typescriptreact = { "prettier" }, -- .tsx
			json = { "prettier" },
			jsonc = { "prettier" },
			yaml = { "prettier" },
			markdown = { "prettier" },

			-- バックエンド系
			lua = { "stylua" },
			go = { "goimports", "gofumpt" },

			-- インフラ系
			sh = { "shfmt" },
			bash = { "shfmt" },
			dockerfile = { "hadolint" },
			terraform = { "terraform_fmt" },
			sql = { "sql_formatter" },
		},
		formatters = {
			sql_formatter = {
				args = { "--language", "mysql" },
			},
		},
	},
}
