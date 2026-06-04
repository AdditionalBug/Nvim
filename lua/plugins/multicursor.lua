return {
  "jake-stewart/multicursor.nvim",
  branch = "1.0",
  config = function()
    local mc = require("multicursor-nvim")
    mc.setup()

    local set = vim.keymap.set

    -- Add cursor above/below
    set({ "n", "x" }, "<C-d>", function()
      mc.lineAddCursor(1)
    end)
    set({ "n", "x" }, "<C-u>", function()
      mc.lineAddCursor(-1)
    end)

    -- Match next/previous occurrence
    set({ "n", "x" }, "<leader>n", function()
      mc.matchAddCursor(1)
    end)
    set({ "n", "x" }, "<leader>N", function()
      mc.matchAddCursor(-1)
    end)

    -- Mouse support
    set("n", "<c-leftmouse>", mc.handleMouse)
    set("n", "<c-leftdrag>", mc.handleMouseDrag)
  end,
}
