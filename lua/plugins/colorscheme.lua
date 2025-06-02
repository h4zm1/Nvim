return {
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = true,
    priority = 1000,
    opts = function()
      return {
        transparent = true,
      }
    end,
  },
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    config = function()
      require("cyberdream").setup({
        variant = "auto",
        transparent = true,
        italic_comments = true,
        hide_fillchars = true,
        terminal_colors = true,
        -- cache = true,
        -- borderless_pickers = true,

        overrides = function(c)
          return {
            CursorLine = { bg = c.bg },
            CursorLineNr = { fg = c.magenta },
            Comment = { fg = "#696969" },
          }
        end,
        extensions = {
          cmp = false,
          blinkcmp = false,
          treesitter = false,
        },
      })

      vim.cmd("colorscheme cyberdream")
    end,
  },
}
