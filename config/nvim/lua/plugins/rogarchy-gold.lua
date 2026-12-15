-- Rogarchy Gold — Option A (yellow-gold monochrome) overrides for Neovim
return {
  {
    "folke/tokyonight.nvim",
    opts = {
      on_highlights = function(hl, c)
        local gold = {
          bg = "#000000",
          bg_dark = "#090909",
          bg_highlight = "#1a1a1a",
          bright_yellow = "#FFEB99",
          bright_red = "#FFDD75",
          red = "#FFBB00",
          yellow = "#FFD400",
          orange = "#E6A400",
          brown = "#886107",
          muted = "#7a7a7a",
          fg = "#FFD400",
          fg_gutter = "#505050",
          fg_dark = "#ececec",
          selection = "#FFDA62",
        }
        hl.Normal = { fg = gold.fg, bg = gold.bg }
        hl.NormalFloat = { fg = gold.fg_dark, bg = gold.bg_dark }
        hl.FloatBorder = { fg = gold.brown, bg = gold.bg_dark }
        hl.CursorLine = { bg = gold.bg_highlight }
        hl.CursorLineNr = { fg = gold.yellow, bold = true }
        hl.LineNr = { fg = gold.fg_gutter }
        hl.Visual = { bg = gold.selection, fg = gold.bg }
        hl.Search = { bg = gold.yellow, fg = gold.bg }
        hl.IncSearch = { bg = gold.bright_yellow, fg = gold.bg }
        hl.Pmenu = { fg = gold.fg_dark, bg = gold.bg_dark }
        hl.PmenuSel = { fg = gold.bg, bg = gold.yellow, bold = true }
        hl.Comment = { fg = gold.brown, italic = true }
        hl.String = { fg = gold.orange }
        hl.Character = { fg = gold.orange }
        hl.Number = { fg = gold.red }
        hl.Constant = { fg = gold.red }
        hl.Function = { fg = gold.bright_yellow }
        hl.Identifier = { fg = gold.bright_red }
        hl.Statement = { fg = gold.yellow, bold = true }
        hl.Keyword = { fg = gold.yellow, bold = true }
        hl.Type = { fg = gold.bright_red }
        hl.Operator = { fg = gold.yellow }
        hl.PreProc = { fg = gold.orange }
        hl.Special = { fg = gold.bright_yellow }
        hl.Error = { fg = gold.red, bold = true }
        hl.Todo = { fg = gold.bg, bg = gold.yellow, bold = true }
        hl.DiagnosticError = { fg = gold.red }
        hl.DiagnosticWarn = { fg = gold.yellow }
        hl.DiagnosticInfo = { fg = gold.orange }
        hl.DiagnosticHint = { fg = gold.brown }
        hl.DiagnosticUnderlineError = { sp = gold.red, undercurl = true }
        hl.DiagnosticUnderlineWarn = { sp = gold.yellow, undercurl = true }
        hl.DiagnosticUnderlineInfo = { sp = gold.orange, undercurl = true }
        hl.DiagnosticUnderlineHint = { sp = gold.brown, undercurl = true }
        hl.GitSignsAdd = { fg = gold.orange }
        hl.GitSignsChange = { fg = gold.yellow }
        hl.GitSignsDelete = { fg = gold.red }
        hl["@variable"] = { fg = gold.fg_dark }
        hl["@property"] = { fg = gold.bright_red }
        hl["@string"] = { fg = gold.orange }
        hl["@keyword"] = { fg = gold.yellow, bold = true }
        hl["@function"] = { fg = gold.bright_yellow }
        hl["@type"] = { fg = gold.bright_red }
        hl["@comment"] = { fg = gold.brown, italic = true }
        hl.TelescopeBorder = { fg = gold.brown, bg = gold.bg_dark }
        hl.TelescopeNormal = { fg = gold.fg_dark, bg = gold.bg_dark }
        hl.TelescopePromptBorder = { fg = gold.yellow, bg = gold.bg_dark }
        hl.TelescopeSelection = { fg = gold.yellow, bg = gold.bg_highlight, bold = true }
        hl.NeoTreeNormal = { fg = gold.fg_dark, bg = gold.bg }
        hl.NeoTreeNormalNC = { fg = gold.fg_dark, bg = gold.bg }
      end,
    },
  },
}
