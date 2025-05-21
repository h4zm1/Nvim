return {
  -- {
  --   "craftzdog/solarized-osaka.nvim",
  --   lazy = true,
  --   priority = 1001,
  --   opts = function()
  --     return {
  --       transparent = true,
  --     }
  --   end,
  -- },

  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("cyberdream").setup({
        highlights = {},
        variant = "auto",
        transparent = true,
        italic_comments = true,
        hide_fillchars = true,
        terminal_colors = true,
        -- cache = true,
        -- borderless_pickers = true,

        overrides = function(c)
          return {
            --     TreesitterContext = { bg = "NONE", default = true },
            --     TreesitterContextLineNumber = { bg = "NONE", default = true },
            cursorline = { bg = c.bg },
            cursorlinenr = { fg = c.magenta },
            comment = { fg = "#696969" },
          }
        end,
        extensions = {
          cmp = false,
          blinkcmp = false,
          treesitter = true,
        },
      })

      vim.cmd("colorscheme cyberdream")
    end,
  },
}
