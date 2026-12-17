local map = Snacks.keymap.set
local del = vim.keymap.set

local function is_file_buffer(buf) return vim.bo[buf or 0].buftype == "" end

-- Overrides
map("x", "p", [["_dP]], { desc = "Paste without overwriting register" })

-- Quick Navigation
map("n", "R", function() Snacks.picker.recent() end, { desc = "Open recent files browser" })

-- Search
map("n", "<leader>ss", function() Snacks.picker.lines() end, { desc = "Buffer Lines" })
map("n", "<leader>sB", function() Snacks.picker.grep_buffers() end, { desc = "Grep Open Buffers" })
map("n", "<leader>sg", function() Snacks.picker.grep() end, { desc = "Grep" })
map({ "n", "x" }, "<leader>sw", function() Snacks.picker.grep_word() end, { desc = "Visual selection or word" })
map("n", "<leader>sr", "<cmd>GrugFar<CR>", { desc = "Search and replace" })

-- UI Toggles
map("n", "<leader>ee", "<cmd>Neotree toggle<CR>", { desc = "Toggle file explorer" })
map("n", "<leader>eg", "<cmd>Neotree git_status toggle right<CR>", { desc = "Toggle git explorer" })
map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "Open LazyGit" })
map("n", "<leader>kk", function() Snacks.terminal "lazydocker" end, { desc = "Open LazyDocker" })
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", { desc = "Toggle buffer diagnostics" })
map("n", "<leader>xg", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Toggle global diagnostics" })
map(
  "n",
  "<leader>tf",
  function() Snacks.terminal("bash", { win = { position = "float" } }) end,
  { desc = "Open floating terminal window" }
)
map("n", "<leader>tt", function() Snacks.terminal() end, { desc = "Open terminal split" })

-- File Manipulation
map("n", "<leader>w", function() pcall(vim.api.nvim_command, "write") end, { desc = "Save file" })

map("v", "<Tab>", ">gv", { noremap = true, silent = true, desc = "Indent selection", enabled = is_file_buffer })
map("v", "<S-Tab>", "<gv", { noremap = true, silent = true, desc = "Dedent selection", enabled = is_file_buffer })

-- Git
map("n", "<leader>gi", function() Snacks.picker.gh_issue { state = "all" } end, { desc = "Open Github Issues" })
map("n", "<leader>gp", function() Snacks.picker.gh_pr { state = "all" } end, { desc = "Open Github Pull Requests" })

-- Buffer
map("n", "<leader>bd", function() Snacks.bufdelete(0) end, { desc = "Delete current buffer" })
-- map("n", "<leader>bD", function() Snacks.bufdelete.other() end, { desc = "Delete all other buffers" })
map("n", "<leader>bD", function() Snacks.bufdelete.all() end, { desc = "Delete all buffers" })

-- Lsp Actions
map("n", "ma", function() vim.lsp.buf.code_action() end, { desc = "Open code actions" })
map("n", "mr", function() vim.lsp.buf.rename() end, { desc = "Rename Symbol" })
map("n", "md", function() vim.lsp.buf.hover() end, { desc = "Hover Documentation" })
map("n", "mR", function() Snacks.picker.lsp_references() end, { nowait = true, desc = "Find References" })
map("n", "mai", function() Snacks.picker.lsp_incoming_calls() end, { desc = "C[a]lls Incoming" })
map("n", "mao", function() Snacks.picker.lsp_outgoing_calls() end, { desc = "C[a]lls Outgoing" })

-- Lsp Navigation
map("n", "gd", function() Snacks.picker.lsp_definitions() end, { desc = "Goto Definition" })
map("n", "gD", function() Snacks.picker.lsp_declarations() end, { desc = "Goto Declaration" })
map("n", "gI", function() Snacks.picker.lsp_implementations() end, { desc = "Goto Implementation" })
map("n", "gy", function() Snacks.picker.lsp_type_definitions() end, { desc = "Goto T[y]pe Definition" })
map("n", "ms", function() Snacks.picker.lsp_symbols() end, { desc = "LSP Symbols" })

-- Terminal Actions
map("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
map("t", "<M-p>", [[<C-\><C-n>"+pi]], { desc = "Paste from system clipboard in terminal" })

-- Divider
local sep = require "utils.separator"
map("n", "<leader>---", function()
  vim.ui.input({ prompt = "Section title: " }, function(title)
    if title then
      local full_title = title ~= "" and title or "Section"
      local line = sep.make_separator(full_title)
      local row = vim.api.nvim_win_get_cursor(0)[1]
      vim.api.nvim_buf_set_lines(0, row, row, false, { line })
      vim.api.nvim_win_set_cursor(0, { row + 1, #line })
    end
  end)
end, { desc = "Insert section separator" })

-- Multicursor
local mc = require "utils.multicursor"
map("n", "s", mc.next_word, { desc = "Multicursor: add cursor and go to next match" })
map("x", "s", mc.next_selection, { desc = "Multicursor: add cursor and go to next match of selection" })
map("x", "S", mc.all_selection, { desc = "Multicursor: add cursor at every match of selection" })

-- Vimspector Debug (global)
map("n", "<leader>dd", "<Plug>VimspectorLaunch", { desc = "Start Debugging", remap = true })
map("n", "<leader>de", "<Plug>VimspectorReset", { desc = "Stop Debugging", remap = true })
map("n", "<leader>db", "<Plug>VimspectorToggleBreakpoint", { desc = "Toggle Breakpoint", remap = true })

-- Vimspector Debug (session-scoped)
map("n", "<leader>dc", "<Plug>VimspectorContinue", { desc = "Continue (debug)", remap = true })
map("n", "<leader>dn", "<Plug>VimspectorStepOver", { desc = "Step Over (debug)", remap = true })
map("n", "<leader>di", "<Plug>VimspectorStepInto", { desc = "Step Into (debug)", remap = true })
map("n", "<leader>do", "<Plug>VimspectorStepOut", { desc = "Step Out (debug)", remap = true })
