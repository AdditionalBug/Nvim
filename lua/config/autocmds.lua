-- Force ALL Neovim windows, floats, and plugin borders to be completely transparent
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- Core Neovim UI Elements
    local hl_groups = {
      "NormalFloat", -- Main floating windows (LSP docs, etc.)
      "FloatBorder", -- Borders of floating windows
      "FloatTitle", -- Titles on floating windows
      "NormalNC", -- Non-current (inactive) windows
      "SignColumn", -- Column on the left where git signs / line numbers live
      "FoldColumn", -- Column where folding markers live
      "EndOfBuffer", -- The "~" lines at the end of a file

      -- Telescope (Search Popups)
      "TelescopeNormal",
      "TelescopeBorder",
      "TelescopePromptNormal",
      "TelescopePromptBorder",
      "TelescopeResultsNormal",
      "TelescopeResultsBorder",
      "TelescopePreviewNormal",
      "TelescopePreviewBorder",

      -- Lazy & Mason Dashboards
      "LazyNormal",
      "LazyBorder",
      "MasonNormal",
      "MasonBorder",

      -- CMP (Autocomplete Dropdown Menu)
      "Pmenu", -- Popup menu normal background
      "PmenuSel", -- Selected item in popup menu (Keep or tweak color)
      "PmenuSbar", -- Popup menu scrollbar
      "PmenuThumb", -- Popup menu scrollbar thumb
    }

    for _, group in ipairs(hl_groups) do
      vim.cmd(string.format("highlight %s guibg=NONE ctermbg=NONE", group))
    end

    -- Optional: Make floating window borders distinct if they get lost without a background
    -- Uncomment the line below if you want clear, bright borders around your transparent floats:
    -- vim.cmd("highlight FloatBorder guifg=#89b4fa ctermfg=Blue")
  end,
})

-- Instantly re-apply color logic on reload
vim.cmd("colorscheme catppuccin-mocha")
