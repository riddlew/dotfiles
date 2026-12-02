return {
	{
		'rktjmp/lush.nvim'
	},
	{
		'bluz71/vim-nightfly-guicolors',
	},
	{
		"rebelot/kanagawa.nvim",
	},
	{
		'NLKNguyen/papercolor-theme',
	},
	{
		'rakr/vim-one',
	},
	{
		'metalelf0/jellybeans-nvim',
	},
	{
		'marko-cerovac/material.nvim',
		config = function()
			vim.g.material_style = "darker"
			require('material').setup{}
		end
	},
	{
		'ellisonleao/gruvbox.nvim',
		lazy = true,
		config = function()
			require('gruvbox').setup {
				undercurl = false,
				italic = {
					strings = false,
					comments = false,
					folds = false,
				}
			}
		end
	},
	{
		'owickstrom/vim-colors-paramount',
	},
	{
		'fxn/vim-monochrome',
	},
	{
		'askfiy/visual_studio_code',
		priority = 100,
		config = function()
			require('visual_studio_code').setup {
				mode = 'dark'
			}
		end
	},
	{
		'catppuccin/nvim',
		name = 'catppuccin',
		priority = 1000,
		config = function()
			require('catppuccin').setup({
				flavour = "macchiato",
				term_colors = false,
				background = {
					light = "macchiato",
					dark = "macchiato",
				},
				-- dim_inactive = {
				-- 	enabled = true,  -- dims the background color of inactive window
				-- 	shade = "dark",
				-- 	percentage = 0.01, -- percentage of the shade to apply to the inactive window
				-- },
				transparent_background = false,

				no_italic = true,
				no_bold = true,
				styles = {
					comments = {},
					conditionals = { "bold" },
					loops = {},
					functions = { "bold" },
					keywords = {},
					strings = { "bold" },
					variables = {},
					numbers = { "bold" },
					booleans = { "bold" },
					properties = {},
					types = { "bold" },
				},
				color_overrides = {
					all = {
						-- base = "#080808",
						base = "#121212",
						crust = "#121212",
						--	crust = "#080808",
						mantle = "#262626"

						-- rosewater = "#f4dbd6",
						-- flamingo = "#f0c6c6",
						-- pink = "#f5bde6",
						-- mauve = "#c6a0f6",
						-- red = "#ed8796",
						-- maroon = "#ee99a0",
						-- peach = "#f5a97f",
						-- yellow = "#eed49f",
						-- green = "#a6da95",
						-- teal = "#8bd5ca",
						-- sky = "#91d7e3",
						-- sapphire = "#7dc4e4",
						-- blue = "#8aadf4",
						-- lavender = "#b7bdf8",
						-- text = "#cad3f5",
						-- subtext1 = "#b8c0e0",
						-- subtext0 = "#a5adcb",
						-- overlay2 = "#939ab7",
						-- overlay1 = "#8087a2",
						-- overlay0 = "#6e738d",
						-- surface2 = "#5b6078",
						-- surface1 = "#494d64",
						-- surface0 = "#363a4f",
						-- base = "#24273a",
						-- mantle = "#1e2030",
						-- crust = "#181926",
					},
				},
				integrations = {
					cmp = true,
					gitsigns = true,
					nvimtree = true,
					treesitter = true,
					notify = false,
					mini = {
						enabled = true,
						indentscope_color = "",
					},
					-- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
				},
				highlight_overrides = {
					macchiato = function(C)
						return {
							NvimTreeNormal = { bg = C.none },
							CmpBorder = { fg = C.none },
							--Pmenu = { bg = C.none },
							--NormalFloat = { bg = C.none },
							FloatBorder = { bg = C.base, fg = C.text },
							WinSeparator = { bg = C.none, fg = C.none },
							TelescopeBorder = { link = "FloatBorder" },
							TelescopeNormal = { bg = C.base, fg = C.text },
							CursorLine = { bg = C.none },
							Cursor = { bg = "#FFFFFF" },
							LuaLine = { bg = C.none }
						}
					end,
				},
			})
		end
	},
	{
		'rose-pine/neovim',
	},
	{
		'folke/tokyonight.nvim',
		opts = {}
	},
}
