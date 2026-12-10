require("kanagawa").setup({
  undercurl = true,
  commentStyle = { italic = true },
  functionStyle = { bold = false },
  keywordStyle = { italic = false },
  statementStyle = { bold = true },
  typeStyle = { bold = false },
  transparent = true,
  dimInactive = false,
  terminalColors = true,
  colors = {
    theme = {
      all = {
        ui = {
          bg_gutter = "none"
        }
      }
    }
  },

  overrides = function (colors)
    local theme = colors.theme
    return {
      -- Dark completion (popup) menu
      -- Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },
      -- PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
      -- PmenuSbar = { bg = theme.ui.bg_m1 },
      -- PmenuThumb = { bg = theme.ui.bg_p2 },
      -- PmenuExtra = { bg = theme.ui.bg_p1 },

      -- NormalFloat = { bg = theme.ui.bg_m3 },
      -- FloatBorder = { bg = theme.ui.bg_m3, fg = theme.ui.bg_m3 },
      -- FloatTitle = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },

      -- NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },
      -- MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },

      DiagnosticFloatingWarn = { fg = colors.theme.ui.fg },
      DiagnosticFloatingError = { fg = colors.theme.ui.fg },
      DiagnosticFloatingInfo = { fg = colors.theme.ui.fg },
      DiagnosticFloatingHint = { fg = colors.theme.ui.fg }
    }
  end
})

require("gruvbox").setup({
  terminal_colors = true, -- add neovim terminal colors
  undercurl = true,
  underline = true,
  bold = false,
  italic = {
    strings = false,
    emphasis = false,
    comments = true,
    operators = false,
    folds = false
  },
  strikethrough = true,
  invert_selection = false,
  invert_signs = false,
  invert_tabline = false,
  inverse = true,         -- invert background for search, diffs, statuslines and errors
  contrast = "",          -- can be "hard", "soft" or empty string
  palette_overrides = {},
  overrides = {
    CursorLineNr = { bg = "NONE" },
    MasonNormal = { bg = "#282828" }
  },
  dim_inactive = false,
  transparent_mode = false
})

vim.cmd.colorscheme([[kanagawa]])
