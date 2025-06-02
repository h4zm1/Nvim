return {
  "rmagatti/auto-session", -- This plugin is for restoring session from our last work period
  config = function()
    local auto_session = require("auto-session")

    auto_session.setup({
      auto_restore_enabled = false,
      bypass_save_filetypes = { "snacks_dashboard" },
      auto_session_suppress_dirs = { "~/", "~/Downloads", "~/Documents", "~/Desktop/" },
    })

    local keymap = vim.keymap

    keymap.set("n", "<leader>qr", "<cmd>SessionRestore<CR>", { desc = "Restore session for cwd" }) -- restore last workspace session for current directory
    keymap.set("n", "<leader>qs", "<cmd>SessionSave<CR>", { desc = "Save session for auto session root dir" }) -- save workspace session for current working directory
  end,
}
-- return {
--   "rmagatti/auto-session",
--   lazy = false,
--   -- require("auto-session").setup({
--   --   bypass_save_filetypes = { "alpha", "dashboard", "snacks_dashboard" }, -- or whatever dashboard you use
--   -- }),
--   -- ---enables autocomplete for opts
--   ---@module "auto-session"
--   ---@type AutoSession.Config
--   opts = {
--     suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
--     -- bypass_save_filetypes = { "snacks_dashboard" },
--     auto_restore = true,
--     -- log_level = 'debug',
--   },
-- }
