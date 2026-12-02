return {
	'folke/which-key.nvim',
	config = function()
		local wk = require('which-key')
		wk.setup {
			presets = {
				operators = false,
				motions = false,
				text_objects = false
			}
		}
		wk.add({
			{'<leader>a',   group = '+terminal' },
			{'<leader>b',   group = '+buffer / bookmark' },
			{'<leader>c',   group = '+cd' },
			{'<leader>d',   group = '+diff' },
			{'<leader>f',   group = '+file' },
			{'<leader>g',   group = '+git' },
			{'<leader>gc',  group = '+commits' },
			{'<leader>h',   group = '+hunk' },
			{'<leader>ht',  group = '+toggle' },
			{'<leader>i',   group = '+insert' },
			{'<leader>id',  group = '+date / time' },
			{'<leader>idd', group = '+date' },
			{'<leader>idt', group = '+time' },
			{'<leader>V',   group = '+vimwiki' },
			-- TODO: Remap this to something like <leader>mr..
			{'<leader>r',   group = '+seeing_is_believing' },
			{'<leader>t',   group = '+t' },
			{'<leader>w',   group = '+window' },
			{'<leader>.',   group = '+multiple cursors' },
			{'<leader>.g',  group = '+selection' },
			{'\\D',         group = '+diagnostic' },
			{'\\g',         group = '+generate' },
			{'\\j',         group = '+jump' },
			{'\\d',         group = '+dap' },
			{'\\dt',        group = '+toggle' },
			{'\\dT',        group = '+telescope' },
			{'<leader>;',   group = "+settings" },
			{'<leader>;l',  group = "+line numbers" },
			{'<leader>9',   desc = 'colorscheme inspect' },
			{'<leader>tm',  desc = 'table mode toggle' },
			{'<leader>tt',  desc = 'convert to table' },
			{'<leader>./',  desc = 'select with regex' },
			{'<leader>.\\', desc = 'add cursor @ pos' },
			{'<leader>.A',  desc = 'select all @ pos' },
			{'<leader>.gS', desc = 'last selection' },
		}, {
			mode = { "n" }
		})
		wk.add({
			{'<leader>b',   group = '+buffer / bookmark' },
			{'<leader>d',   group = '+diff' },
			{'<leader>g',   group = '+git' },
			{'<leader>h',   group = '+hunk' },
			{'<leader>t',   group = '+t' },
			{'<leader>w',   group = '+window' },
			{'<leader>.',   group = '+multiple cursors' },
			{'<leader>.g',  group = '+selection' },
			{'<leader>T',   desc = 'convert delim to table' },
			{'<leader>tm',  desc = 'table mode toggle' },
			{'<leader>tt',  desc = 'convert to table' },
			{'<leader>./',  desc = 'select with regex' },
			{'<leader>.\\', desc = 'add cursor @ pos' },
			{'<leader>.A',  desc = 'select all @ pos' },
			{'<leader>.gS', desc = 'last selection' },
		}, {
			mode = { "v" }
		})
	end
}

