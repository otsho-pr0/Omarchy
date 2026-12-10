return
{
	"saghen/blink.cmp",

	version = "1.*",

	---@module "blink.cmp"
	---@type blink.cmp.Config
	opts = {
		keymap =
			{
				preset = "default",
				["<Tab>"] = { "accept", "fallback" },
				["<C-k>"] = { "select_prev", "fallback" },
				["<C-j>"] = { "select_next", "fallback" },
				["<C-Space>"] = { "show", "show_documentation", "hide_documentation" }
			},

		appearance = { nerd_font_variant = "normal" },

		completion =
			{
				documentation = { auto_show = true },
				ghost_text = { enabled = true }
			},

		sources =
			{
				default = { "lsp", "path", "buffer" },
			},

		signature = { enabled = true },

		fuzzy = { implementation = "prefer_rust_with_warning" }
	},
	opts_extend = { "sources.default" }
}
