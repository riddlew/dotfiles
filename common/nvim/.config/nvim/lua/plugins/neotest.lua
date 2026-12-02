return {
	"nvim-neotest/neotest",
	dependencies = {
		"nvim-neotest/nvim-nio",
		"nvim-lua/plenary.nvim",
		"nvim-treesitter/nvim-treesitter",
		"nvim-neotest/neotest-jest",
		"marilari88/neotest-vitest",
		"V13Axel/neotest-pest",
		"olimorris/neotest-rspec",
		"zidhuss/neotest-minitest",
	},
	opts = {
		adapters = {
			require("neotest-jest")({
				jestCommand = "npm test --",
				jestArguments = function(defaultArguments, context)
					return defaultArguments
				end,
				-- jestConfigFile = "custom.jest.config.ts",
				env = { CI = true },
				cwd = function(path)
					return vim.fn.getcwd()
				end,
				isTestFile = require("neotest-jest.jest-util").defaultIsTestFile,
			}),
			require("neotest-vitest"),
			require("neotest-pest"),
			require("neotest-rspec"),
			require("neotest-minitest"),
		}
	}
}
