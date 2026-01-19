local handlers = require("vim.lsp.handlers")
return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "williamboman/mason.nvim", opts = {} },
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		-- Allows extra capabilities provided by blink.cmp
		"saghen/blink.cmp",
	},
	config = function()
		local lspconfig = require("lspconfig")
		local nvim_capabilities = vim.lsp.protocol.make_client_capabilities()
		local capabilities = require("blink.cmp").get_lsp_capabilities(nvim_capabilities)

		-- CDS LSP config
		-- lspconfig.cds_lsp.setup({
		-- 	default_config = {
		-- 		cmd = {
		-- 			vim.fn.expand("cds-lsp"),
		-- 			"--stdio",
		-- 		},
		-- 		filetypes = { "cds" },
		-- 		root_dir = lspconfig.util.root_pattern(".git", "package.json"),
		-- 		settings = {},
		-- 	},
		-- })
		--
		-- Install and configure LSP(s)
		require("mason-lspconfig").setup({
			ensure_installed = { "lua_ls", "ts_ls" },
			automatic_enable = true,
			automatic_installation = false,
			handlers = function(server_name)
				require("lspconfig")[server_name].setup({
					capabilities = capabilities,
				})
			end,
		})

		-- install and configure tools
		require("mason-tool-installer").setup({
			ensure_installed = {
				"stylua",
				"prettierd",
				"prettier",
				"eslint_d",
			},
		})

		-- Diagnostic Config
		-- See :help vim.diagnostic.Opts
		vim.diagnostic.config({
			severity_sort = true,
			float = { border = "rounded", source = "if_many" },
			underline = { severity = vim.diagnostic.severity.ERROR },
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "󰅚 ",
					[vim.diagnostic.severity.WARN] = "󰀪 ",
					[vim.diagnostic.severity.INFO] = "󰋽 ",
					[vim.diagnostic.severity.HINT] = "󰌶 ",
				},
			},
			virtual_text = {
				source = "if_many",
				spacing = 2,
				format = function(diagnostic)
					local diagnostic_message = {
						[vim.diagnostic.severity.ERROR] = diagnostic.message,
						[vim.diagnostic.severity.WARN] = diagnostic.message,
						[vim.diagnostic.severity.INFO] = diagnostic.message,
						[vim.diagnostic.severity.HINT] = diagnostic.message,
					}
					return diagnostic_message[diagnostic.severity]
				end,
			},
		})
	end,
}
