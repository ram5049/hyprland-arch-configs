-- Leader should already be set in init.lua
-- vim.g.mapleader = " "

local map = vim.keymap.set

-- =========================
-- Telescope
-- =========================
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>")
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>")

-- =========================
-- LSP keymaps
-- =========================
map("n", "gd", vim.lsp.buf.definition)
map("n", "gr", vim.lsp.buf.references)
map("n", "K", vim.lsp.buf.hover)
map("n", "<leader>rn", vim.lsp.buf.rename)
map("n", "<leader>ca", vim.lsp.buf.code_action)

-- =========================
-- Neo-tree
-- =========================
map("n", "<leader>e", "<cmd>Neotree toggle<CR>")

-- =========================
-- Terminal toggle (RIGHT split)
-- =========================
local term_buf = nil
local term_win = nil

local function toggle_terminal()
    -- if terminal window exists, close it
    if term_win and vim.api.nvim_win_is_valid(term_win) then
        vim.api.nvim_win_close(term_win, true)
        term_win = nil
        return
    end

    -- open terminal on right side
    vim.cmd("botright vsplit")

    -- reuse buffer if exists
    if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
        vim.api.nvim_set_current_buf(term_buf)
    else
        vim.cmd("terminal")
        term_buf = vim.api.nvim_get_current_buf()
    end

    term_win = vim.api.nvim_get_current_win()
    vim.cmd("startinsert")
end

map("n", "<leader>t", toggle_terminal, { silent = true })

-- =========================
-- Terminal mode escape
-- =========================
map("t", "<Esc><Esc>", "<C-\\><C-n>")

-- =========================
-- Terminal window navigation
-- =========================
map("t", "<C-h>", "<C-\\><C-n><C-w>h")
map("t", "<C-l>", "<C-\\><C-n><C-w>l")
map("t", "<C-j>", "<C-\\><C-n><C-w>j")
map("t", "<C-k>", "<C-\\><C-n><C-w>k")

-- =========================
-- Normal mode window navigation
-- =========================
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

vim.keymap.set("x", "d", '"_d', { desc = "Delete without copying" })

-- Select all text in Normal, Visual, and Select modes
vim.keymap.set({ 'n', 'x', 's' }, '<C-a>', 'ggVG', { desc = 'Select all text' })

-- Comment selected text in Visual mode using Alt+Shift+A
vim.keymap.set('x', '<A-S-a>', 'gc', { remap = true, desc = 'Toggle comment on selection' })



-- Move current line up/down in Normal mode
vim.keymap.set('n', '<A-Down>', ':m .+1<CR>==', { silent = true, desc = 'Move line down' })
vim.keymap.set('n', '<A-Up>', ':m .-2<CR>==', { silent = true, desc = 'Move line up' })

-- Move selected lines up/down in Visual mode
vim.keymap.set('x', '<A-Down>', ":m '>+1<CR>gv=gv", { silent = true, desc = 'Move selection down' })
vim.keymap.set('x', '<A-Up>', ":m '<-2<CR>gv=gv", { silent = true, desc = 'Move selection up' })

-- Stop automatic comment continuation when pressing enter
vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    vim.opt.formatoptions:remove({ "c", "r", "o" })
  end,
})
