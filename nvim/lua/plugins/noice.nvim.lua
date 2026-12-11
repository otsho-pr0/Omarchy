return {
	"folke/noice.nvim",
	opts = {
		lsp = {
			hover = {
				enabled = true,
				view = "hover"
			},
			signature = {
				enabled = true,
				auto_open = {
					enabled = true,
					trigger = true
				}
			}
		},
		views = {
			hover = {
				border = {
					style = "rounded"
				},
				position = { row = 2, col = 2 },
				size = {
					max_width = 60,
					max_height = 15
				},
			},
		},
	},
}

