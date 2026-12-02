return {
	'catgoose/nvim-colorizer.lua',
	event = "BufReadPre",
	config = function()
		require("colorizer").setup({
			filetypes = { "*" },
			options = {
				parsers = {
					css = true,
					names = {
						enable = false
					},
					hex = {
						default = true,
						rgb = true,
						rgba = true,
						rrggbb = true,
						rrggbbaa = true,
						hash_aarrggbb = false,
						aarrggbb = true,
						no_hash = false,
					},
					rgb = { enable = true },
					hsl = { enable = true },
					oklch = { enable = true },
					tailwind = {
						enable = true,
						update_names = true,
						lsp = {
							enable = true,
							disable_document_color = false,
						},
					},
					sass = {
						enable = true,
						parsers = {
							css = true
						},
					},
					xterm = { enable = true },
					xcolor = { enable = false },
					hsluv = { enable = false },
					css_var_rgb = { enable = true },
					css_var = {
						enable = true,
						parsers = {
							css = true
						}
					},
				},
			},
		})
	end
}
