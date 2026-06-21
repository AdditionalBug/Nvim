return {
  {
    "mbbill/undotree",
    keys = {
      { "<leader>ut", "<cmd>UndotreeToggle<cr>", desc = "Undo Tree Visualizer" },
    },
    config = function()
      -- Layout 3: Tree on the right, Diff panel on the bottom
      vim.g.undotree_WindowLayout = 3
      vim.g.undotree_SetFocusWhenToggle = 1

      -- LINUX FIX: Use the native Linux diff tool instead of Windows fc
      vim.g.undotree_DiffCommand = "diff"

      vim.g.undotree_TreeNodeShape = "*"
      vim.g.undotree_TreeVertShape = "|"
      vim.g.undotree_TreeSplitShape = "/"
      vim.g.undotree_TreeReturnShape = "\\"

      -- Makes the panel slightly wider for better visibility
      vim.g.undotree_SplitWidth = 35
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = function()
      -- Maps Control + u to Undo (Caution: This replaces 'Scroll Up')
      vim.keymap.set("n", "<C-u>", "u", { desc = "Undo" })

      -- Maps Control + z to Redo (Matches standard behavior)
      vim.keymap.set("n", "<C-z>", "<C-r>", { desc = "Redo" })
    end,
  },
}
