return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		dependencies = {
			"nvim-treesitter/nvim-treesitter-textobjects",
			-- "windwp/nvim-ts-autotag",
		},
		config = function()
			-- import nvim-treesitter plugin
			local treesitter = require("nvim-treesitter.configs")

			-- CDS Custom Parser
			-- local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
			-- parser_config.cds = {
			-- 	install_info = {
			-- 		-- local path or git repo
			-- 		-- url = "https://github.com/cap-js-community/tree-sitter-cds.git",
			-- 		url = "~/.config/nvim/tree-sitter-cds/",
			-- 		-- url = vim.fn.expand("cds-lsp"),
			-- 		-- url = "/path/to/tree-sitter-cds",
			-- 		branch = "main",
			-- 		files = { "src/parser.c", "src/scanner.c" },
			-- 	},
			-- 	filetype = "cds", -- if filetype does not match the parser name
			-- }
			-- vim.treesitter.language.register("cds", "cds")
			--
			-- configure treesitter
			treesitter.setup({ -- enable syntax highlighting
				highlight = {
					enable = true,
				},
				-- enable indentation
				indent = { enable = true },
				-- enable autotagging (w/ nvim-ts-autotag plugin)
				-- autotag = {
				-- 	enable = true,
				-- },
				-- ensure these language parsers are installed
				ensure_installed = {
					"json",
					"javascript",
					"typescript",
					"tsx",
					"yaml",
					"html",
					"css",
					-- "prisma",
					"markdown",
					"markdown_inline",
					-- "svelte",
					-- "graphql",
					"bash",
					"lua",
					"vim",
					-- "dockerfile",
					"gitignore",
					-- "query",
					-- "go",
				},
				incremental_selection = {
					enable = true,
					keymaps = {
						init_selection = "<C-space>",
						node_incremental = "<C-space>",
						scope_incremental = false,
						node_decremental = "<bs>",
					},
				},
			})

			-- enable nvim-ts-context-commentstring plugin for commenting tsx and jsx
			-- require("ts_context_commentstring").setup({})
		end,
	},
}
