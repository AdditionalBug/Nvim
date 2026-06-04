vim.keymap.set("n", "<leader>q", function()
  Snacks.bufdelete()
end, { desc = "Close Buffer" })

vim.keymap.set("n", "<leader><leader>", function()
  Snacks.picker.files({
    cwd = vim.fn.expand("%:p:h"),
  })
end, { desc = "Find Files (Current File Dir)" })

-- Ctrl + Left/Right = move word by word
-- vim.keymap.set("n", "<C-Right>", "w", { desc = "Next word" })
-- vim.keymap.set("n", "<C-Left>", "b", { desc = "Previous word" })

-- vim.keymap.set("i", "<C-Right>", "<C-o>w", { desc = "Next word" })
-- vim.keymap.set("i", "<C-Left>", "<C-o>b", { desc = "Previous word" })

--

vim.keymap.set({ "n", "i" }, "<C-s>", ":w<CR>", { desc = "Save File" })
--
vim.keymap.set("n", "<A-left>", "^", { desc = "Go to start of code" })
vim.keymap.set("n", "<A-right>", "$", { desc = "Go to end of line" })

vim.keymap.set("i", "<A-left>", "<C-o>^", { desc = "Go to start of code" })
vim.keymap.set("i", "<A-right>", "<C-o>$", { desc = "Go to end of line" })

vim.keymap.set("v", "<A-right>", "$", { desc = "Go to end of line" })
vim.keymap.set("v", "<A-left>", "^", { desc = "Go to start of code" })
--
--
vim.keymap.set("i", "<C-BS>", "<C-w>", { desc = "Delete word backwards" })
vim.keymap.set("i", "<C-h>", "<C-w>", { desc = "Delete word backwards" })
vim.keymap.set("c", "<C-BS>", "<C-w>", { desc = "Delete word backwards" })
vim.keymap.set("c", "<C-h>", "<C-w>", { desc = "Delete word backwards" })

vim.keymap.set("n", "<C-Delete>", "dw", { desc = "Delete word forward" })

vim.keymap.set("i", "<C-Delete>", "<C-o>dw", { desc = "Delete word forward" })
---
---
vim.keymap.set("n", "<C-a>", "ggVG", { desc = "Select all" })

vim.keymap.set("v", "<C-a>", "<Esc>ggVG", { desc = "Select all" })

vim.keymap.set("i", "<C-a>", "<Esc>ggVG", { desc = "Select all" })
---
---
vim.keymap.set("n", "<A-Up>", "[m", { desc = "Previous function/class" })
vim.keymap.set("n", "<A-Down>", "]m", { desc = "Next function/class" })

vim.keymap.set("x", "<A-Up>", "[m", { desc = "Previous function/class" })
vim.keymap.set("x", "<A-Down>", "]m", { desc = "Next function/class" })

vim.keymap.set("i", "<A-Up>", "<C-o>[m", { desc = "Previous function/class" })
vim.keymap.set("i", "<A-Down>", "<C-o>]m", { desc = "Next function/class" })

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })

vim.keymap.set({ "n", "v" }, "<leader>p", [["+p]], { desc = "Paste from system clipboard" })
vim.keymap.set("n", "<leader>P", [["+P]], { desc = "Paste before from system clipboard" })

vim.keymap.set({ "n", "v" }, "<leader>d", [["+d]], { desc = "Delete to system clipboard" })

-- Normal Mode: Alt+V highlights the word under the cursor
vim.keymap.set("n", "<A-v>", "viw", { desc = "Select current word" })
