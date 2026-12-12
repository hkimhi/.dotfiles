local api = vim.api
local global = vim.g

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
api.nvim_create_autocmd("FileType", {
	pattern = "geojson",
	command = "set filetype=json",
})

-- set commenstring for beancount files
api.nvim_create_autocmd("FileType", {
    pattern = { "beancount", "bean" },
    command = "set commentstring=;\\ %s"
})

-- turn on spell checking, wrapping, and hide fold column for text files
-- local spell_group = api.nvim_create_augroup("enable_spell_check", { clear = true })
-- api.nvim_create_autocmd("FileType", {
-- 	pattern = { "text", "markdown", "gitcommit", "latex" },
-- 	group = spell_group,
-- 	callback = function()
-- 		vim.opt_local.spell = true
-- 		vim.opt_local.wrap = true
-- 		-- vim.opt_local.foldcolumn = "0"
-- 	end,
-- })

-- format on write
-- api.nvim_create_augroup("__formatter__", { clear = true })
-- api.nvim_create_autocmd("BufWritePost", {
-- 	group = "__formatter__",
-- 	command = ":FormatWrite",
-- })

-- autocompletion from LSP
api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
})

-- Start treesitter, set foldexpr to treesitter
api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
		vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
	end,
})

-- configure folding, using treesitter when possible
api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local filetype = args.match

        -- hide foldcolumn on certain buffers
        if filetype == "help" then
            vim.wo.foldcolumn = "0"
            return
        end

        if filetype == "html" or filetype == "htmldjango" or filetype == "conf" then
            vim.wo.foldmethod = "indent"
            return
        end

        local has_treesitter = pcall(vim.treesitter.get_parser, args.buf)
        if has_treesitter then
            vim.wo.foldmethod = "expr"
            vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
            return
        end

        -- default to syntax
        vim.wo.foldmethod = "syntax"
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
		-- if client and client:supports_method("textDocument/documentHighlight") then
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
		if client and client:supports_method("textDocument/foldingRange") then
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
  callback = function(args)
    local name = vim.api.nvim_buf_get_name(args.buf)

    if name:match("_LOCAL_") or name:match("_REMOTE_") or name:match("_BASE_") then
      vim.bo[args.buf].readonly = true
      vim.bo[args.buf].modifiable = false
    end
  end,
})

-- set c & cpp / headers (see c_syntax_for_h) to include architecture include
-- hardcoded to x86_64-linux-gnu cause that's all I currently use on all my machines
vim.api.nvim_create_autocmd("FileType", {
	pattern = {'c', 'cpp'},
	callback = function()
		vim.opt_local.path:append("/usr/include/x86_64-linux-gnu")
	end,
})
