local M = { "abecodes/tabout.nvim" }

M.event = "InsertEnter"
M.opts = {
  act_as_tab = false,
  tabkey = "<Tab>",
  -- tabkey = "e",
  default_tab = "<S-Space>",
  act_as_shift_tab = false,
  enable_backwards = true,
  completion = false,
  tabouts = {
    { open = "'", close = "'" },
    { open = '"', close = '"' },
    { open = "`", close = "`" },
    { open = "(", close = ")" },
    { open = "[", close = "]" },
    { open = "{", close = "}" },
  },
  ignore_beginning = true,
  exclude = {},
}

function M.config(_, opts)
  require("tabout").setup(opts)
end

return M
