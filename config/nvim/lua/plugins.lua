local api = vim.api
local g = vim.g

-- lazy.nvim package manager setup
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- add plugins here, of the form {<name>, <options>}
require("lazy").setup({
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		opts = {
			defaults = {
				-- sorting_strategy = "ascending",
				-- layout_config = {
				-- 	prompt_position = "top"
				-- },
				mappings = {
					i = {
						["<C-e>"] = "close",

						-- reverse <Tab>/<S-Tab> and <C-n>/<C-p>
						["<Tab>"] = "move_selection_worse",
						["<S-Tab>"] = "move_selection_better",
						["<C-n>"] = function(bufnr)
							require("telescope.actions").toggle_selection(bufnr)
							require("telescope.actions").move_selection_next(bufnr)
						end,
						["<C-p>"] = function(bufnr)
							require("telescope.actions").toggle_selection(bufnr)
							require("telescope.actions").move_selection_previous(bufnr)
						end,
					},
				},
			},
			extensions = {
				file_browser = {
					hidden = true,
					grouped = true,
				},
			},
		},
	},
	{
		-- dir = "/tmp/tmp.LoiSrU5DHf/telescope-file-browser.nvim",
		"nvim-telescope/telescope-file-browser.nvim",
	},
	{
		"brenoprata10/nvim-highlight-colors",
		config = function()
			require("nvim-highlight-colors").setup()
			api.nvim_create_autocmd("ColorScheme", { command = "HighlightColors On" })
		end,
	},
	"tpope/vim-fugitive",
	-- {
	-- 	-- TODO start using this after you've gotten used to normal nvim
	-- 	"ThePrimeagen/harpoon",
	-- 	branch = "harpoon2",
	-- 	dependencies = { "nvim-lua/plenary.nvim" },
	-- },
	{
		"leath-dub/snipe.nvim",
		keys = {
			{
				"gl",
				function()
					require("snipe").open_buffer_menu()
				end,
				desc = "Open snipe buffer menu",
			},
		},
		opts = {
			preselect_current = true,
			text_align = "file-first",
			ui = {
				position = "center",
			},
		},
	},
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			-- vim.o.foldexpr=nvim_treesitter#foldexpr()
			vim.cmd("set foldexpr=nvim_treesitter#foldexpr()")

			require("nvim-treesitter").setup({
				highlight = {
					enable = false,
				},
			})
		end,
	},
	-- "mbbill/undotree",
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-nvim-lsp-signature-help",
			"hrsh7th/cmp-nvim-lsp-document-symbol",
			"hrsh7th/cmp-cmdline",
			"hrsh7th/cmp-path",
			"f3fora/cmp-spell",
			"saadparwaiz1/cmp_luasnip",
		},
	},
	{
		"L3MON4D3/LuaSnip",
		dependencies = {
			"rafamadriz/friendly-snippets",
		},
	},
	"neovim/nvim-lspconfig",
	{
		"mason-org/mason.nvim",
		opts = {
			formatters = {
				clangformat = {
					command = "clang-format",
					args = { "-style=Google" },
					filetype = true,
				},
			},
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		-- enabled = false,
		-- need `config=true` or `opts` set for `require(<>).setup(opts)` to be called
		config = true,
		-- opts = {
		-- 	ensure_installed = {
		-- 		"ast_grep",
		-- 		"cssls",
		-- 		"html",
		-- 		"bashls",
		-- 		"lua_ls",
		-- 		"pylsp",
		-- 		"clangd",
		-- 	},
		-- },
		dependencies = {
			{
				"mason-org/mason.nvim",
				opts = {
					formatters = {
						clangformat = {
							command = "clang-format",
							args = { "-style=Google" },
							filetype = true,
						},
					},
				},
			},
			"neovim/nvim-lspconfig",
		},
	},
	"mhartington/formatter.nvim",
	{
		"folke/which-key.nvim",
		opts = {
			preset = "modern",
		},
	},
	"folke/zen-mode.nvim",
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
			"MunifTanjim/nui.nvim",
			"3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
		},
		opts = {
			sources = {
				"filesystem",
				"buffers",
				"git_status",
				"document_symbols", -- non-default option
			},
			event_handlers = {
				{
					event = "neo_tree_window_after_open",
					handler = function()
						vim.opt_local.foldcolumn = "0"
					end,
				},
			},
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		opts = {
			options = {
				disabled_filetypes = {
					statusline = { "neo-tree" },
				},
			},
			sections = {
				lualine_b = { "diagnostics" },
				-- lualine_c = { { "bufnr", separator = "" }, "filename" },
				lualine_c = { "bufnr", "filename" },
			},
			inactive_sections = {
				-- lualine_c = { { "bufnr", separator = "" }, "filename" },
				lualine_c = { "bufnr", "filename" },
			},
		},
	},
	"ellisonleao/gruvbox.nvim",
	{
		"vidocqh/data-viewer.nvim",
		config = true,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"kkharji/sqlite.lua", -- Optional, sqlite support
		},
		cmd = "DataViewer",
	},
	"shaunsingh/solarized.nvim",
	{
		"numToStr/Comment.nvim",
		lazy = false,
		config = function()
			-- use <C-/> to toggle line comment
			vim.keymap.set("n", "<C-_>", "gcc", { remap = true, silent = true })
			vim.keymap.set("v", "<C-_>", "gc", { remap = true, silent = true })

			-- https://github.com/kovidgoyal/kitty/discussions/5554
			-- kitty terminal doesn't recognize <C-_>, needs <C-/>
			vim.keymap.set("n", "<C-/>", "gcc", { remap = true, silent = true })
			vim.keymap.set("v", "<C-/>", "gc", { remap = true, silent = true })
		end,
	},
	"hiphish/rainbow-delimiters.nvim",
	"jiangmiao/auto-pairs",
	"lukas-reineke/indent-blankline.nvim",
	"tpope/vim-surround",
	{
		"HakonHarnes/img-clip.nvim",
		event = "VeryLazy",
		keys = {
			-- suggested keymap
			{ "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste image from system clipboard" },
		},
	},
	-- "jannis-baum/vivify.vim",
	{
		"kawre/leetcode.nvim",
		build = ":TSUpdate html",
		dependencies = {
			"nvim-telescope/telescope.nvim",
			"nvim-lua/plenary.nvim", -- required by telescope
			"MunifTanjim/nui.nvim",

			-- optional
			"nvim-treesitter/nvim-treesitter",
			"rcarriga/nvim-notify",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			-- configuration goes here
			lang = "c",
		},
	},
	{
		"maxmx03/fluoromachine.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			local fm = require("fluoromachine")

			fm.setup({
				glow = false,
				theme = "fluoromachine",
				-- transparent = true,
			})
		end,
	},
	{
		"sakhnik/nvim-gdb",
		enabled = false,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			enabled = false,
			file_types = { "markdown" },
		},
	},
	{
		"3rd/image.nvim",
		-- dependencies = {
		-- 	"luarocks.nvim",
		-- },
		opts = {
			processor = "magick_cli",
			max_width = 100,
			max_height = 12,
			max_height_window_percentage = math.huge,
			max_width_window_percentage = math.huge,
			window_overlap_clear_enabled = true,
		},
	},
	"lambdalisue/vim-suda",
	{
		"kosayoda/nvim-lightbulb",
		enabled = false,
		opts = {
			code_lenses = true,
			priority = 50,
			autocmd = {
				enabled = true,
			},
		},
	},
	{
		"aznhe21/actions-preview.nvim",
		opts = {
			telescope = {
				sorting_strategy = "ascending",
				layout_strategy = "vertical",
				layout_config = {
					width = 0.7,
					height = 0.8,
					prompt_position = "bottom",
					preview_cutoff = 20,
					preview_height = function(_, _, max_lines)
						return max_lines - 15
					end,
				},
			},
		},
		config = function(_, opts)
			require("actions-preview").setup(opts)
			vim.keymap.set({ "v", "n" }, "gra", require("actions-preview").code_actions)
		end,
	},
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			sign_priority = 100,
			on_attach = function(bufnr)
				local gitsigns = require("gitsigns")
				local function map(mode, lhs, rhs, o)
					o = o or {}
					o.buffer = bufnr
					vim.keymap.set(mode, lhs, rhs, o)
				end

				-- hunk navigation
				map("n", "]h", function()
					gitsigns.nav_hunk("next")
				end)
				map("n", "[h", function()
					gitsigns.nav_hunk("prev")
				end)

				-- hunk stage
				map("n", "<leader>hS", gitsigns.stage_buffer, { desc = "stage buffer" })
				map("n", "<leader>hs", gitsigns.stage_hunk, { desc = "stage hunk" })
				map("v", "<leader>hs", function()
					gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, { desc = "stage hunk(s)" })

				-- hunk reset
				map("n", "<leader>hR", gitsigns.reset_buffer, { desc = "reset buffer" })
				map("n", "<leader>hr", gitsigns.reset_hunk, { desc = "reset hunk" })
				map("v", "<leader>hr", function()
					gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, { desc = "reset hunk(s)" })

				map("n", "<leader>hp", gitsigns.preview_hunk, { desc = "preview hunk" })
				map("n", "<leader>hi", gitsigns.preview_hunk_inline, { desc = "preview hunk inline" })
			end,
		},
	},
	{
		"nvimdev/lspsaga.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			lightbulb = {
				virtual_text = false,
			},
		},
	},
	{
		"mfussenegger/nvim-lint",
		enabled = false,

		config = function()
			local lint = require("lint")

			lint.linters_by_ft = {
				bash = { "shellcheck" },
				sh = { "shellcheck" },
			}

			local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
			vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
				group = lint_augroup,
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},
	{
		"chentoast/marks.nvim",
		opts = {},
	},
	{
		"fei6409/log-highlight.nvim",
		opts = {},
	},
	{
		"nathangrigg/vim-beancount",
		enabled = false,
	}
})
