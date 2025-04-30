return {
  {
    "saghen/blink.compat",
    -- use the latest release, via version = '*', if you also use the latest release for blink.cmp
    version = "*",
    -- lazy.nvim will automatically load the plugin when it's required by blink.cmp
    lazy = true,
    -- make sure to set opts so that lazy.nvim calls blink.compat's setup
    opts = {},
  },

  {
    "saghen/blink.cmp",
    -- event = "InsertEnter",
    -- dependencies = "rafamadriz/friendly-snippets",
    -- version = "v0.*",
    opts = {
      completion = {
        ghost_text = { enabled = false },
        menu = {
          auto_show = false,
          -- border = "rounded",

          border = {
            { "󱐋", "WarningMsg" },
            "─",
            "╮",
            "│",
            "╯",
            "─",
            "╰",
            "│",
            -- },
          },

          draw = {
            -- We don't need label_description now because label and label_description are already
            -- combined together in label by colorful-menu.nvim.
            columns = { { "kind_icon" }, { "label", gap = 1 } },
            components = {
              label = {
                text = function(ctx)
                  return require("colorful-menu").blink_components_text(ctx)
                end,
                highlight = function(ctx)
                  return require("colorful-menu").blink_components_highlight(ctx)
                end,
              },
            },
          },
        },
        documentation = {
          auto_show = true,
          window = {
            -- border = "rounded",
            -- window = {
            border = {
              { "", "DiagnosticHint" },
              "─",
              "╮",
              "│",
              "╯",
              "─",
              "╰",
              "│",
            },
          },
        },
      },
      keymap = {

        -- ["<A-k>"] = { "scroll_documentation_up", "fallback" },
        -- ["<A-j>"] = { "scroll_documentation_down", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-up>"] = { "scroll_documentation_up", "fallback" },
        ["<C-down>"] = { "scroll_documentation_down", "fallback" },

        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
        -- ["<Tab>"] = { "show", "show_documentation", "hide_documentation" },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer", "html-css" },
        providers = {
          ["html-css"] = {
            name = "html-css",
            module = "blink.compat.source",
          },
        },
        -- min_keyword_length = function(ctx)
        --   return ctx.trigger.kind == "manual" and 0 or 3
        -- end,
      },
    },
    opts_extend = { "sources.default" },
  },
}
