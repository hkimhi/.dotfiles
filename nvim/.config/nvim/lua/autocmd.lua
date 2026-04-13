api = vim.api
global = vim.g

-- start terminal in insert mode
-- api.nvim_command("autocmd TermOpen * startinsert") -- OLD
-- api.nvim_create_autocmd("TermOpen", {
-- 	command = "startinsert",
-- })

-- start terminal with no line and relative numbers
-- api.nvim_command("autocmd TermOpen * setlocal nonumber norelativenumber") -- OLD
api.nvim_create_autocmd("TermOpen", {
	command = "setlocal nonumber norelativenumber nospell",
})

-- set filetype of *.geojson as 'json'
api.nvim_create_augroup("filetype_geojson", { clear = true })
api.nvim_create_autocmd("BufEnter", {
	group = "filetype_geojson",
	pattern = "*.geojson",
	command = "set filetype=json",
})

-- turn on spell checking, wrapping, and hide fold column for text files
local spell_group = api.nvim_create_augroup("enable_spell_check", { clear = true })
api.nvim_create_autocmd("FileType", {
	pattern = { "text", "markdown", "gitcommit", "latex" },
	group = spell_group,
	callback = function()
		vim.opt_local.spell = true
		vim.opt_local.wrap = true
		-- vim.opt_local.foldcolumn = "0"
	end,
})

-- format on write
-- api.nvim_create_augroup("__formatter__", { clear = true })
-- api.nvim_create_autocmd("BufWritePost", {
-- 	group = "__formatter__",
-- 	command = ":FormatWrite",
-- })

-- calls `vim.treesitter.start()` on launch to allow for real-time rainbow-delimiters
-- https://github.com/HiPhish/rainbow-delimiters.nvim/issues/2
-- api.nvim_create_autocmd("VimEnter", { command = "lua vim.treesitter.start()" })
-- HACK: temporary fix to ensure rainbow delimiters are highlighted in real-time
vim.api.nvim_create_autocmd("BufRead", {
	desc = "Ensure treesitter is initialized???",
	callback = function()
		-- if this fails then it means no parser is available for current buffer
		if pcall(vim.treesitter.start) then
			vim.treesitter.start()
		end
	end,
})

-- autocompletion from LSP
api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
})

-- set foldexpr to expression if possible
-- https://stackoverflow.com/questions/77220511/neovim-fold-code-with-foldmethod-syntax-or-foldmethod-expr-depending-on-tre
api.nvim_create_autocmd("FileType", {
	callback = function()
		local filetype = vim.bo.filetype

		-- defer setting foldmethod until end of event loop
		-- mainly useful for `foldmethod=syntax` -> before this was
		-- running before syntax was set so no folds were being generated
		vim.schedule(function()
			-- hide foldcolumn on certain buffers
			if filetype == "help" then
				vim.opt_local.foldcolumn = "0"
				return
			end

			if filetype == "html" or filetype == "htmldjango" or filetype == "conf" then
				vim.opt_local.foldmethod = "indent"
			elseif require("nvim-treesitter.parsers").has_parser() then
				-- set foldmethod to expr if treesitter parser available
				vim.opt_local.foldmethod = "expr"
			else
				-- default to syntax
				vim.opt_local.foldmethod = "syntax"
			end
		end)
	end,
})

-- lsp stuff
api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		-- keybindings
		vim.keymap.set("n", "grD", "<cmd>lua vim.lsp.buf.declaration()<CR>")
		vim.keymap.set("n", "grd", "<cmd>lua vim.lsp.buf.definition()<CR>")
		vim.keymap.set("n", "grs", "<cmd>lua vim.lsp.buf.document_symbol()<CR>")
		vim.keymap.set("n", "<leader>ds", vim.lsp.buf.document_symbol)
		vim.keymap.set("n", "grw", "<cmd>lua vim.lsp.buf.workspace_symbol<CR>")
		vim.keymap.set("n", "<leader>ws", vim.lsp.buf.workspace_symbol)
		-- if client and client.name == "clangd" then
		-- 	vim.keymap.set("n", "<leader>h", "<cmd>LspClangdSwitchSourceHeader<CR>", { buffer = args.buf })
		-- end

		-- -- highlighting
		-- if client and client.supports_method("textDocument/documentHighlight") then
		-- 	local group = vim.api.nvim_create_augroup("highlight_document", { clear = false })
		-- 	vim.api.nvim_clear_autocmds({ buffer = args.buf, group = group })
		--
		-- 	api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
		-- 		group = group,
		-- 		buffer = args.buf,
		-- 		command = "lua vim.lsp.buf.document_highlight()",
		-- 	})
		-- 	api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
		-- 		group = group,
		-- 		buffer = args.buf,
		-- 		command = "lua vim.lsp.buf.clear_references()",
		-- 	})
		-- end

		-- set foldexpr to LSP if supported
		if client and client.supports_method("textDocument/foldingRange") then
			local win = vim.api.nvim_get_current_win()
			vim.wo[win].foldmethod = "expr"
			vim.wo[win].foldexpr = "v:lua.vim.lsp.foldexpr()"
		end
	end,
})

-- api.nvim_create_autocmd("ColorScheme", {
-- 	pattern = "*",
-- 	callback = function()
-- 		-- disable the default highlight gruop
-- 		global.conflict_marker_highlight_groups = ''
--
-- 		-- include text after begin and end markers
-- 		global.conflict_marker_begin = '^<<<<<<<\\+ .*$'
-- 		global.conflict_marker_common_ancestors = '^|||||||\\+ .*$'
-- 		global.conflict_marker_end   = '^>>>>>>>\\+ .*$'
--
-- 		api.nvim_set_hl(0, 'ConflictMarkerBegin', { bg = '#2f7366' })
-- 		api.nvim_set_hl(0, 'ConflictMarkerOurs', { bg = '#2e5049' })
-- 		api.nvim_set_hl(0, 'ConflictMarkerTheirs', { bg = '#344f69' })
-- 		api.nvim_set_hl(0, 'ConflictMarkerEnd', { bg = '#2f628e' })
-- 		api.nvim_set_hl(0, 'ConflictMarkerCommonAncestorsHunk', { bg = '#754a81' })
-- 	end
-- })

-- set files that have _LOCAL_, _REMOTE_, or _BASE_ to readonly. Useful while diffing
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function()
    local name = vim.api.nvim_buf_get_name(0)

    if name:match("_LOCAL_") or name:match("_REMOTE_") or name:match("_BASE_") then
      vim.bo.readonly = true
      vim.bo.modifiable = false
    end
  end,
})
