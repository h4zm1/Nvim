return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        direction = "float",
        shade_filetypes = {},
        hide_numbers = true,
        insert_mappings = true,
        terminal_mappings = true,
        start_in_insert = true,
        close_on_exit = true,
        shell = vim.o.shell,
      })
      vim.keymap.set("n", "<F4>", "<cmd>ToggleTerm<cr>", { desc = "Toggle floating terminal" })
      vim.keymap.set("t", "<F4>", "<cmd>ToggleTerm<cr>", { desc = "Toggle floating terminal" }) -- for terminal mode
    end,
  },
}
