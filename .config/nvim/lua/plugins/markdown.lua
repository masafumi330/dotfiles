-- Keep LazyVim's Markdown extra without installing or running markdownlint.
local function without_markdownlint(tools)
	return vim.tbl_filter(function(tool)
		return tool ~= "markdownlint-cli2"
	end, tools or {})
end

return {
	{
		"mason-org/mason.nvim",
		opts = function(_, opts)
			opts.ensure_installed = without_markdownlint(opts.ensure_installed)
		end,
	},
	{
		"mfussenegger/nvim-lint",
		opts = function(_, opts)
			opts.linters_by_ft.markdown = without_markdownlint(opts.linters_by_ft.markdown)
		end,
	},
	{
		"stevearc/conform.nvim",
		opts = function(_, opts)
			opts.formatters["markdownlint-cli2"] = nil
			for _, ft in ipairs({ "markdown", "markdown.mdx" }) do
				opts.formatters_by_ft[ft] = without_markdownlint(opts.formatters_by_ft[ft])
			end
		end,
	},
}
