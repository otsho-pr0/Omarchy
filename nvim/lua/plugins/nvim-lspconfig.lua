return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			qmlls = {
				cmd = { "qmlls6" },
				filetypes = { "qml", "qmljs" },
			},
			clangd = {
				cmd = {
					"clangd",
					"--background-index",
					"--clang-tidy",
					"--header-insertion=never",
					"--completion-style=detailed",
					"--function-arg-placeholders",
					"--fallback-style=microsoft"
				}
			}
		}
	}
}

