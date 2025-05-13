-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
-- if vim.loop.os_uname().sysname == "Windows_NT" then
--   vim.opt.shell = vim.fn.executable("pwsh") and "pwsh" or "powershell"
--   vim.opt.shellcmdflag =
--     "-NoLogo -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();$PSDefaultParameterValues[''Out-File:Encoding'']=''utf8'';Remove-Alias -Force -ErrorAction SilentlyContinue tee;"
--   vim.opt.shellredir = "2>&1 | %%{ '$_' } | Out-File %s; exit $LastExitCode"
--   vim.opt.shellpipe = "2>&1 | %%{ '$_' } | tee %s; exit $LastExitCode"
--   vim.opt.shellquote = ""
--   vim.opt.shellxquote = ""
-- end
local opt = vim.opt
-- Set shell to PowerShell 7 if on Win32 or Win64
if vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1 then
  opt.shell = "pwsh -NoLogo"
  opt.shellcmdflag =
    "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;"
  opt.shellredir = "-RedirectStandardOutput %s -NoNewWindow -Wait"
  opt.shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
  opt.shellquote = ""
  opt.shellxquote = ""
  vim.g.undotree_DiffCommand = "C:/Program Files/Git/usr/bin/diff.exe"
end
vim.opt.backup = false
vim.opt.swapfile = false
-- vim.opt.undodir = os.getenv("HOMEPATH") .. "/.nvim/undodir"
-- vim.opt.undodir = "C:/Program Files/Git/usr/bin"
vim.opt.undofile = true
opt.winminwidth = 0
vim.opt.foldmethod = "manual"
opt.wrap = true -- wrap long lines
opt.breakindent = true -- wrapped lines continue visually indented
opt.whichwrap = vim.o.whichwrap .. "<,>,[,],h,l" -- wrap cursor at end/start of lines
