-- use 'esc' to exit insert mode in terminal
vim.keymap.set("t", "<esc>", "<C-\\><C-n>")

-- disable middle-mouse click completely
vim.keymap.set({"n", "i", "v", "c"}, "<MiddleMouse>", "<Nop>")
vim.keymap.set({"n", "i", "v", "c"}, "<2-MiddleMouse>", "<Nop>")
vim.keymap.set({"n", "i", "v", "c"}, "<3-MiddleMouse>", "<Nop>")
vim.keymap.set({"n", "i", "v", "c"}, "<4-MiddleMouse>", "<Nop>")

-- use fb to enter file browser
-- vim.api.nvim_set_keymap(
-- 	"n",
-- 	"<C-Space>",
-- 	"<cmd>lua require 'telescope'.extensions.file_browser.file_browser()<CR>",
-- 	{ noremap = true }
-- )
-- vim.keymap.set("n", "<C-Space>", "<cmd>Telescope file_browser path=%:p:h select_buffer=true path_display=truncate<CR>")
local builtin = require("telescope.builtin")

vim.keymap.set("n", "<C-Space>", function()
	require("telescope").extensions.file_browser.file_browser({
		path = "%:p:h",
		select_buffer = true,
	})
end)

vim.keymap.set("n", "<C-f>", builtin.current_buffer_fuzzy_find, { desc = "Telescope search current buffer" })
vim.keymap.set("n", "<Leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers sort_mru=true<CR>", { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fm", "<cmd>Telescope man_pages sections=1,2,3,4,5,6,7,8,9<CR>", { desc = "Telescope man pages" })
vim.keymap.set("n", "<leader>fo", builtin.lsp_document_symbols, { desc = "Telescope LSP list current buffer symbols" })
vim.keymap.set("n", "<leader>fO", builtin.lsp_dynamic_workspace_symbols, { desc = "Telescope LSP dynamically list workspace symbols" })
vim.keymap.set("n", "<leader>fr", builtin.lsp_references, { desc = "Telescope LSP references" })
vim.keymap.set("n", "<leader>fi", builtin.lsp_incoming_calls , { desc = "Telescope LSP incoming calls" })
vim.keymap.set("n", "<leader>fI", builtin.lsp_outgoing_calls , { desc = "Telescope LSP outgoing calls" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })

-- diagnostics
vim.keymap.set("n", "<leader>da", builtin.diagnostics, { silent = true, desc = "List diagnostics in all buffers" })
vim.keymap.set("n", "<leader>dd", function()
	builtin.diagnostics({ bufnr = 0 })
end, { silent = true, desc = "List diagnostics in current buffer" })

-- use CTRL+h to enter undotree
-- vim.keymap.set("n", "<C-h>", vim.cmd.UndotreeToggle)

-- use <leader>f to format current buffer
-- vim.keymap.set("n", "<leader>f", ":Format<CR>", { silent = true })
-- use <leader>F to format and write current buffer
-- vim.keymap.set("n", "<leader>F", ":FormatWrite<CR>", { silent = true })

-- don't copy text when deleting by throwing it all into the black hole register ("_)
-- vim.keymap.set("n", "d", '"_d', { remap = false, silent = true })
-- vim.keymap.set("v", "d", '"_d', { remap = false, silent = true })

vim.keymap.set("n", "<leader>;", ":lua vim.diagnostic.open_float()<CR>", { silent = true, desc = "open diagnostic float" })
vim.keymap.set("n", "<leader>l", ":lua ToggleVirtualLines()<CR>", { silent = true, desc = "Toggle virtual lines" })
-- vim.keymap.set("n", "<leader>;", ":lua ToggleVirtualText()<CR>", { silent = true, desc = "Toggle virtual text" })

function ToggleVirtualText()
	local current_state = vim.diagnostic.config().virtual_text
	vim.diagnostic.config({ virtual_text = not current_state })
end

function ToggleVirtualLines()
	local current_state = vim.diagnostic.config().virtual_lines
	vim.diagnostic.config({ virtual_lines = not current_state })
end

vim.keymap.set("n", "<leader>r", "<cmd>RenderMarkdown toggle<CR>", { silent = true, desc = "Toggle markdown rendering" })

function ToggleMarkdownImages()
	if require("image").is_enabled() then
		require("image").disable()
	else
		require("image").enable()
	end
end

vim.keymap.set("n", "<leader>i", ":lua ToggleMarkdownImages()<CR>", { silent = true, desc = "Toggle markdown image rendering" })

-- keymaps for conflicts (using nvim as mergetool)
-- reference (needed because linematch became default on nvim v0.11): https://vi.stackexchange.com/questions/48378/neovim-git-merge-problem
-- reference to linematch issue on github: https://github.com/neovim/neovim/issues/22696
vim.keymap.set("n", "<leader>1", function()
	if vim.o.diff then
		vim.cmd(":?<<<<<<<?,/>>>>>>>/diffget LOCAL | nohlsearch | let @/=''")
	end
end, { silent = true, desc = "diffget LOCAL, overwrite entire hunk" })
vim.keymap.set("n", "<leader>2", function()
	if vim.o.diff then
		vim.cmd(":?<<<<<<<?,/>>>>>>>/diffget REMOTE | nohlsearch | let @/=''")
	end
end, { silent = true, desc = "diffget REMOTE, overwrite entire hunk" })
