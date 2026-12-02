local new_lsp_setup = function()
	local navic = require("nvim-navic")
	--local capabilities = require("cmp_nvim_lsp").default_capabilities()
	local capabilities = require("blink.cmp").get_lsp_capabilities()

	capabilities.textDocument.completion.completionItem.snippetSupport = true

	-- Global defaults for all servers
	vim.lsp.config("*", {
		capabilities = capabilities,
		root_markers = {".git", "*.sln", ".vs", ".vscode", ".idea"}
	})

	vim.lsp.config.emmet_language_server = {
		filetypes = {
			"astro", "css", "eruby", "html", "htmldjango", "javascriptreact",
			"less", "pug", "sass", "scss", "svelte", "typescriptreact", "vue", "liquid",
		},
	}

	vim.lsp.config.omnisharp = {
		cmd = { "omnisharp" },
	}

	vim.lsp.config.sqlls = {
		root_markers = { "sqllsrc.json"},
	}

	-- LspAttach: keymaps + navic + signature
	vim.api.nvim_create_autocmd("LspAttach", {
		callback = function(ev)
			local client = vim.lsp.get_client_by_id(ev.data.client_id)
			if not client then return end

			-- navic needs documentSymbolProvider
			if client:supports_method("textDocument/documentSymbol") then
				navic.attach(client, ev.buf)
			end

			require("lsp_signature").on_attach({
				bind = true,
				handler_opts = { border = "none" },
				max_width = 80,
				floating_window = false,
				floating_window_above_cur_line = false,
				hint_enable = false,
				select_signature_key = "<C-a>",
			}, ev.buf)

			local map = function(keys, fn, desc)
				vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
			end

			map("gd", vim.lsp.buf.definition, "Go to Definition")
			map("gr", vim.lsp.buf.references, "Go to References")
			-- map("K", vim.lsp.buf.hover, "Hover")
			map("<leader>rn", vim.lsp.buf.rename, "Rename")
			map("<leader>ca", vim.lsp.buf.code_action, "Code Action")

			local function scroll_float(forward)
				return function()
					for _, win in ipairs(vim.api.nvim_list_wins()) do
						local config = vim.api.nvim_win_get_config(win)
						if config.relative ~= "" then
							vim.api.nvim_win_call(win, function()
								vim.cmd(forward and "normal! \4" or "normal! \21")
							end)
							return
						end
					end
					-- fallback to default behavior when no float is open
					vim.cmd(forward and "normal! \4" or "normal! \21")
				end
			end

			vim.keymap.set('n', '<C-f>', scroll_float(true), { silent = true })
			vim.keymap.set('n', '<C-b>', scroll_float(false), { silent = true })
		end,
	})

	vim.diagnostic.config({
		virtual_text = false,
		signs = true,
		update_in_insert = true,
		underline = true,
	})

	-- Enable all servers (rustaceanvim handles rust itself, don't list rust_analyzer here)
	vim.lsp.enable({
		"angularls",
		-- "basedpyright",
		"bashls",
		"clangd",
		-- "cmake",
		"cssls",
		"cssmodules_ls",
		"dockerls",
		"docker_compose_language_service",
		"emmet_language_server",
		"gopls",
		"html",
		"intelephense",
		"jdtls",
		"jsonls",
		"lua_ls",
		"omnisharp",
		"prismals",
		-- "pyright",
		"solargraph",
		"sqlls",
		"tailwindcss",
		"ts_ls",
		"yamlls",
	})
end







--
-- 	-- ensure correct ruby version is being used by rvm (if you changed default, you have to restart WSL or new terminal sessions will not use the new default until WSL is restarted).
-- 	-- gem install --user-install solargraph
-- 	lspconfig.solargraph.setup{
-- 		capabilities = capabilities,
-- 		-- root_dir = root_dir,
-- 		root_dir = get_root_dirs("solargraph"),
-- 	}
--
-- 	-- Turn off virtual text on side (cannot scroll to view offscreen). Instead,
-- 	-- use underline and display diagnostics using \d or \D.
-- 	vim.diagnostic.config({
-- 		virtual_text = false,
-- 		-- virtual_text = true,
-- 		signs = true,
-- 		update_in_insert = true,
-- 		underline = true
-- 	})
--
-- 	require'rust-tools'.setup({
-- 		tools = {
-- 			inlay_hints = {
-- 				-- parameter_hints_prefix = " <- ",
-- 				parameter_hints_prefix = "  ",
-- 				-- other_hints_prefix = " -> ",
-- 				other_hints_prefix = "  ",
-- 			},
-- 		},
-- 	})
-- end

return {
	{
		'williamboman/mason.nvim'
	},
	{
		'williamboman/mason-lspconfig.nvim',
		dependencies = { 'williamboman/mason.nvim' },
		config = function()
			require('mason').setup()
			require('mason-lspconfig').setup({
				automatic_enabled = true
			})
		end
	},
	{
		'neovim/nvim-lspconfig',
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"saghen/blink.cmp",
			"SmiteshP/nvim-navic",
			"ray-x/lsp_signature.nvim"
		},
		config = new_lsp_setup
	},
	{ 'ray-x/lsp_signature.nvim' },
	{ 'SmiteshP/nvim-navic' },
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				ruby = { "rubocop" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				php = { { "pint", "php_cs_fixer" } },
			},
		},
	},
	{
		"mrcjkb/rustaceanvim",
		version = "^8",
		lazy = false,
		ft = { "rust" },
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()
			capabilities.textDocument.completion.completionItem.snippetSupport = true

			vim.g.rustaceanvim = {
				server = {
					capabilities = capabilities,
					default_settings = {
						['rust-analyzer'] = {
							cargo = { allFeatures = true },
						},
					},
				},
			}
		end,
	},
	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = {
			"rafamadriz/friendly-snippets",
			{ "saghen/blink.compat", version = "1.*", opts = {} },
			"petertriho/cmp-git",
		},
		opts = {
			keymap = {
				preset = "none",
				['<Tab>'] = {
					function(cmp)
						if cmp.snippet_active() then
							return cmp.accept()
						else
							return cmp.select_and_accept()
						end
					end,
					"snippet_forward",
					"fallback"
				},
				["<S-Tab>"] = { "snippet_backward", "fallback" },
				["<C-space>"] = { "show", "fallback" },
				["<C-y>"] = { "select_and_accept" },
				["<C-e>"] = { "cancel", "fallback" },
				["<C-n>"] = { "show", "select_next", "fallback" },
				["<C-p>"] = { "show", "select_prev", "fallback" },
				["<C-b>"] = { "scroll_documentation_up", "fallback" },
				["<C-f>"] = { "scroll_documentation_down", "fallback" },
				["<C-s>"] = { "show_signature", "hide_signature", "fallback" },
			},
			appearance = {
				nerd_font_variant = "mono"
			},
			completion = {
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
				},
				trigger = {
					show_on_insert_on_trigger_character = true, -- false to hide popup
				},
				list = {
					selection = {
						preselect = false,
						auto_insert = false
					}
				},
				ghost_text = { enabled = false },
				-- menu = {
				-- 	draw = {
				-- 		components = {
				-- 			kind_icon = {
				-- 				-- Class         = 'ﴯ',
				-- 				Class         = '',
				-- 				Color         = '',
				-- 				Constant      = '',
				-- 				-- Constructor   = '',
				-- 				Constructor   = '',
				-- 				Enum          = '',
				-- 				EnumMember    = '',
				-- 				Event         = '',
				-- 				-- Field         = '',
				-- 				Field         = '',
				-- 				File          = '',
				-- 				Folder        = '',
				-- 				Function      = '',
				-- 				Interface     = '',
				-- 				Keyword       = '',
				-- 				Method        = '',
				-- 				Module        = '',
				-- 				Operator      = '',
				-- 				-- Property      = '',
				-- 				-- Property      = '',
				-- 				Property      = '',
				-- 				Reference     = '',
				-- 				Snippet       = '',
				-- 				Struct        = 'פּ',
				-- 				Text          = '',
				-- 				TypeParameter = '𝙏',
				-- 				Unit          = '塞',
				-- 				Variable      = '',
				-- 				Value         = ''
				-- 			}
				-- 		},
				-- 	},
				-- },
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer", "git" },
				per_filetype = {
					gitcommit = { "git", "buffer" },
				},
				providers = {
					git = {
						name = "git",
						module = "blink.compat.source",
					},
					buffer = {
						min_keyword_length = 5,
					},
				},
			},
			cmdline = {
				-- Enables completion for :, /, and ?
				sources = function()
					local type = vim.fn.getcmdtype()

					if type == "/" or type == "?" then
						return { "buffer" }
					elseif type == ":" then
						return { "path", "cmdline" }
					end

					return {}
				end
			},
			snippets = { preset = "luasnip" }
		},
	},
}
