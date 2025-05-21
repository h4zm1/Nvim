return {
  "nvim-treesitter/nvim-treesitter-context",
  config = function()
    local context = require("treesitter-context")
    vim.keymap.set("n", "<leader>uo", context.toggle, { desc = "toggle treesitter context" })
  end,
}
