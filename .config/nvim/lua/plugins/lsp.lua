return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			gopls = {
				init_options = {
					semanticTokens = false,
				},
				settings = {
					gopls = {
						-- ref: https://github.com/golang/tools/tree/master/gopls/doc
						gofumpt = true,
						codelenses = {
							gc_details = false,
							generate = false,
							regenerate_cgo = false,
							run_govulncheck = false,
							test = true,
							tidy = true,
							upgrade_dependency = false,
							vendor = false,
						},
						hints = {
							assignVariableTypes = false,
							compositeLiteralFields = false,
							compositeLiteralTypes = false,
							constantValues = false,
							functionTypeParameters = false,
							parameterNames = false,
							rangeVariableTypes = false,
						},
						analyses = {
							nilness = false,
							unusedparams = true,
							unusedwrite = true,
							useany = true,
						},
						usePlaceholders = true,
						completeUnimported = true,
						staticcheck = false,
						directoryFilters = { "-.git", "-node_modules", "-deleted" },
					},
				},
			},
		},
	},
}
