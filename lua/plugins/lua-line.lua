return {
  "nvim-lualine/lualine.nvim",
  -- event = "VeryLazy",
  opts = function(_, opts)
    local function clock()
      return os.date("%I:%M %p") -- 12-hour format with AM/PM
    end
    opts.sections.lualine_z = {
      -- "location",
      { clock, color = { fg = "#f2b463" } },
    }
    opts.options = {
      disabled_filetypes = { statusline = { "dashboard", "alpha", "ministarter", "snacks_dashboard" } },
      component_separators = { left = " ", right = " " },
      section_separators = { left = " ", right = " " },
    }
    return opts
  end,
}
