-- local discipline = require("craftzdog.discipline")
-- discipline.cowboy()

local keymap = vim.keymap
local opts = { noremap = true, silent = true }
vim.api.nvim_exec("language en_US", true)
-- Increment/decrement
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- Delete a word backwards
keymap.set("n", "dw", 'vb"_d')

-- Select all
keymap.set("n", "<C-a>", "gg<S-v>G")
-- keymap.set("n", "²", "<cmd>Neotree focus<cr>", { desc = "NeoTree focus" })
vim.keymap.set("n", "X", "x", { noremap = true, silent = true })
-- Jumplist
keymap.set("n", "<C-m>", "<C-i>", opts)
-- keymap.set("n", "z", "w")
vim.keymap.set("n", "<localleader>", '<cmd>lua require("which-key").show("\\\\")<cr>')
keymap.set("n", "à", "(")
keymap.set("n", "²", "<cmd>NvimTreeToggle<cr>")
keymap.set("n", "<Space>D", "<cmd>:lua Snacks.dashboard() <CR>")
keymap.set("n", "<BS>", "<C-w>w")
-- html-css lsp seems to be taking the ggd keybind which is messing with gg one, can't have that
vim.keymap.del("n", "ggd")
keymap.set("n", "<F2>", "<cmd>BufferLinePick<CR>")

-- New tab
-- keymap.set("n", "te", ":tabedit")
-- keymap.set("n", "<cmd>bNext<cr>", "[b")
-- keymap.set("n", "<cmd>bPrevious<cr>", "]b")
--
-- keymap.set("n", "<tab>", ":tabnext<Return>", opts)
-- keymap.set("n", "<s-tab>", ":tabprev<Return>", opts)
-- vim.api.nvim_set_keymap("n", "<Tab>", ":bnext<cr>", { noremap = true })
-- vim.api.nvim_set_keymap("n", "<bs>", ":bprevious<cr>", { noremap = true })
-- Split window
-- keymap.set("n", "ss", ":split<Return>", opts)
-- keymap.set("n", "sv", ":vsplit<Return>", opts)
-- Move window
-- keymap.set("n", "sh", "<C-w>h")
-- keymap.set("n", "sk", "<C-w>k")
-- keymap.set("n", "sj", "<C-w>j")
-- keymap.set("n", "sl", "<C-w>l")

-- Resize window
-- keymap.set("n", "<C-w><left>", "<C-w><")
-- keymap.set("n", "<C-w><right>", "<C-w>>")
keymap.set("n", "<C-w><up>", "<C-w>+")
keymap.set("n", "<C-w><down>", "<C-w>-")
keymap.set("i", "<C-l>", "<C-Right>")

local keymap2 = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Map <leader>fs (find style) to live_grep for the word under the cursor
-- This function-based approach is generally more robust
-- keymap2("n", "<leader>fs", function()
--   local word = vim.fn.expand("<cword>") -- Get the word under the cursor
--   if word == "" then
--     print("No word under cursor")
--     return
--   end
--   require("fzf-lua").live_grep({
--     search = word,
--     -- only search in .scss, .css files
--     -- rg_opts = "--iglob='*.scss' --iglob='*.css' --ignore-case",
--
--     -- or prioritize .scss/.css files in the sort
--     fzf_opts = { [ "--tiebreak" ] = "index" },
--
--     _rg_glob = [[--glob=*.{css,scss} --glob=!*]],
--   })
-- end, { desc = "FZF: Grep for word under cursor" })

-- Diagnostics
-- keymap.set("n", "<C-j>", function()
--   vim.diagnostic.goto_next()
-- end, opts)

-- keymap.set("n", "<leader>r", function()
-- 	require("craftzdog.hsl").replaceHexWithHSL()
-- end)

-- keymap.set("n", "<leader>i", function()
-- 	require("craftzdog.lsp").toggleInlayHints()
-- end)

vim.api.nvim_create_user_command("ToggleAutoformat", function()
  require("craftzdog.lsp").toggleAutoformat()
end, {})
