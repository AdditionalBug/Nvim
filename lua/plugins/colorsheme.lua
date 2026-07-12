-- return {
--   "bluz71/vim-nightfly-colors",
--   name = "nightfly",
--   lazy = false,
--   priority = 1000,
--   config = function()
--     -- Optional: Customization before loading
--     vim.g.nightflyTransparent = false -- Built-in transparency support
--     vim.g.nightflyVirtualTextColor = true

--     vim.cmd([[colorscheme nightfly]])
--   end,
-- }

-- return {
--   {
--     "craftzdog/solarized-osaka.nvim",
--     lazy = false,
--     priority = 1000,
--     opts = {
--       transparent = true, -- Enable transparency
--       terminal_colors = true,
--       styles = {
--         comments = { italic = true },
--         keywords = { italic = true },
--       },
--     },
--     config = function(_, opts)
--       require("solarized-osaka").setup(opts)
--       vim.cmd([[colorscheme solarized-osaka]])
--     end,
--   },
-- }

-- return {
--   "ellisonleao/gruvbox.nvim",
--   priority = 1000,
--   config = function()
--     require("gruvbox").setup({
--       terminal_colors = true,
--       transparent_mode = true, -- <--- Add this line!
--       undercurl = true,
--       italic = {
--         strings = true,
--         emphasis = true,
--         comments = true,
--         operators = false,
--         folds = true,
--       },
--     })
--     vim.cmd("colorscheme gruvbox")

--     -- Optional: If the above doesn't clear everything (like signcolumns)
--     -- Add these manual overrides after the colorscheme command:
--     vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
--     vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
--   end,
-- }
--

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha", -- latte, frappe, macchiato, mocha
        background = {
          light = "latte",
          dark = "mocha",
        },
        transparent_background = true,
        integrations = {
          telescope = true,
          treesitter = true,
          mason = true,
          neotree = true,
          nvimtree = true,
        },
      })
      vim.cmd.colorscheme("catppuccin-mocha")
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-mocha",
    },
  },
}
