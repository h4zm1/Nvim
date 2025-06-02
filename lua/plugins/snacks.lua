local function buildRgCmd(opts)
  local expression = "(" .. table.concat(opts.sign_list, "|") .. "):"

  if opts.match_comment_symbols then
    expression = [[([^\S\r\n]*(]]
      .. table.concat(opts.comment_symbols, "|")
      .. [[)[^\S\r\n]*)\s*(]]
      .. table.concat(opts.sign_list, "|")
      .. [[):\s*]]
  end

  -- Build glob exclusions
  local glob_excludes = { "**/node_modules/*", "**/.git/*" }

  -- Add custom exclusions if provided
  if opts.exclude_files and #opts.exclude_files > 0 then
    for _, pattern in ipairs(opts.exclude_files) do
      table.insert(glob_excludes, pattern)
    end
  end

  local glob_pattern = "-g '!{" .. table.concat(glob_excludes, ",") .. "}'"

  local rg_command = "rg "
    .. glob_pattern
    .. " -w '"
    .. expression
    .. "' "
    .. table.concat(opts.dirs, " ")
    .. " --hidden --follow --sortr modified --no-heading --color never --with-filename --line-number --column"

  return rg_command
end

local function getTodos(opts)
  if next(opts.sign_list) == nil then
    return {}
  end

  local rg_command = buildRgCmd(opts)

  local rg_res = vim.fn.systemlist(rg_command)
  local todos = {}

  local todo_count = 0
  for i, line in pairs(rg_res) do
    todo_count = todo_count + 1
    local filename, row, col, text = line:match("^(.+):(%d+):(%d+):(.*)$")
    local sign_sym = ""

    for _, sign_s in ipairs(opts.sign_list) do
      local start_pos, end_pos = text:find(sign_s .. ":")
      if start_pos then
        sign_sym = text:sub(start_pos, end_pos)
        text = text:sub(end_pos + 1)
      end
    end

    local todo = {
      index = i + 5 ~= 10 and i + 5 or 0,
      file = filename:match("^%s*(.-)%s*$"),
      line = row,
      column = col,
      sign = sign_sym,
      desc = text:match("^%s*(.-)%s*$"),
    }
    table.insert(todos, todo)

    if todo_count == opts.limit then
      break
    end
  end

  return todos
end

local function load_header()
  local header_folder = vim.fn.stdpath("config") .. "/lua/plugins/img/"
  local files = vim.fn.globpath(header_folder, "**/*.lua", true, true)

  if #files == 0 then
    return nil
  end

  -- Just use the first file (or only file if there's just one)
  local file = files[1]
  local relative_path = file:sub(#header_folder + 1)
  local module_name = "plugins.img." .. relative_path:gsub("/", "."):gsub("\\", "."):gsub("%.lua$", "")

  package.loaded[module_name] = nil

  local ok, module = pcall(require, module_name)
  if ok and module.header then
    return module.header
  else
    return nil
  end
end

-- Function to convert img2art format to Folke dashboard format
local function convert_img2art_to_folke(header)
  if not header or not header.val then
    return nil
  end

  local lines = {}

  for line_idx, line_text in ipairs(header.val) do
    -- For Folke dashboard, we need to create text segments with highlights
    local segments = {}

    if header.opts and header.opts.hl and header.opts.hl[line_idx] then
      -- Sort highlights by start position
      local highlights = header.opts.hl[line_idx]
      table.sort(highlights, function(a, b)
        return a[2] < b[2]
      end)

      local last_end = 0

      for _, hl_info in ipairs(highlights) do
        local hl_group = hl_info[1]
        local start_pos = hl_info[2]
        local end_pos = hl_info[3]

        -- Add any unhighlighted text before this highlight
        if start_pos > last_end then
          local text = line_text:sub(last_end + 1, start_pos)
          if text ~= "" then
            table.insert(segments, { text, hl = "Normal" })
          end
        end

        -- Add the highlighted segment
        local text = line_text:sub(start_pos + 1, end_pos)
        if text ~= "" then
          table.insert(segments, { text, hl = hl_group })
        end

        last_end = end_pos
      end

      -- Add any remaining text after the last highlight
      if last_end < #line_text then
        local text = line_text:sub(last_end + 1)
        if text ~= "" then
          table.insert(segments, { text, hl = "Normal" })
        end
      end

      -- If we have segments, create a formatted line
      if #segments > 0 then
        table.insert(lines, {
          text = segments,
          align = "center",
        })
      else
        -- Fallback to plain text if no segments
        table.insert(lines, {
          text = line_text,
          align = "center",
        })
      end
    else
      -- No highlights for this line, just use plain text
      table.insert(lines, {
        text = line_text,
        align = "center",
      })
    end
  end

  return lines
end

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    explorer = { enabled = false },
    dashboard = {
      -- width = 100,
      pane_gap = -20,
      row = 10,
      autokeys = "1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
      preset = {
        keys = {
          {
            { key = "n", hidden = true, action = ":ene | startinsert" },
            { key = "f", hidden = true, action = ":lua Snacks.dashboard.pick('files')" },
            { key = "r", hidden = true, action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { key = "g", hidden = true, action = ":lua Snacks.dashboard.pick('live_grep')" },
            { key = "s", hidden = true, section = "session" },
            { key = "l", hidden = true, action = ":Lazy", enabled = package.loaded.lazy ~= nil },
            { key = "x", hidden = true, action = ":LazyExtras", enabled = package.loaded.lazy ~= nil },
            {
              key = "c",
              hidden = true,
              action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            },
            { key = "q", hidden = true, action = ":qa", enabled = package.loaded.lazy ~= nil },
          },
        },
      },
      formats = {
        key = { "" },
        file = function(item)
          return {
            { item.key, hl = "key" },
            { " " },
            { item.file:sub(2):match("^(.*[/])"), hl = "NonText" },
            { item.file:match("([^/]+)$"), hl = "Normal" },
          }
        end,
        icon = { "" },
      },
      sections = {
        -- hidden
        { section = "keys" },
        -- not hidden
        {
          pane = 1,
          -- Custom header section
          function()
            local header = load_header()
            if header then
              local converted_lines = convert_img2art_to_folke(header)
              if converted_lines then
                return converted_lines
              end
            end
            -- Fallback if no header is loaded
            return { { text = "Neovim", align = "center" } }
          end,
          indent = 20,
        },
        {
          pane = 2,
          indent = 21,
          {
            { text = "" },
            {
              text = {
                { "n ", hl = "key" },
                { "New file", hl = "Normal" },
                { "", width = 12 },
                { "g ", hl = "key" },
                { "Grep text", hl = "Normal" },
              },
            },
            { text = "", padding = 1 },
            {
              text = {
                { "f ", hl = "key" },
                { "Find file", hl = "Normal" },
                { "", width = 11 },
                { "s ", hl = "key" },
                { "Reload session", hl = "Normal" },
              },
            },
            { text = "", padding = 1 },
            {
              text = {
                { "r ", hl = "key" },
                { "Recent files", hl = "Normal" },
                { "", width = 8 },
                { "l ", hl = "key" },
                { "Lazy", hl = "Normal" },
              },
            },
            { text = "", padding = 1 },
            {
              text = {
                { "x ", hl = "key" },
                { "Extras", hl = "Normal" },
                { "", width = 14 },
                { "c ", hl = "key" },
                { "Config", hl = "Normal" },
              },
            },
          },
          { text = "", padding = 2 },
          { title = "Projects", padding = 1, indent = 21 },
          { section = "projects", limit = 5, padding = 2, indent = 20 },
          { title = "TODO List", padding = 1, indent = 21 },
          {
            indent = 21,
            padding = 2,
            function()
              local todo_opts = {
                limit = 15,
                match_comment_symbols = true,
                comment_symbols = { "--", "//", "#", "/*" },
                dirs = {
                  vim.fn.expand("~/AppData/Local/nvim"),
                  vim.fn.expand("~/IdeaProjects"),
                },
                sign_list = { "TODO", "ERROR", "FIX", "FIXME", "BUG" },
                exclude_files = {
                  "**/*.bat",
                  "**/gradlew",
                  "**/cache/**",
                  "**/*.yml",
                },
              }

              local todos = getTodos(todo_opts)

              return vim.tbl_map(function(todo)
                return {
                  autokey = true,
                  text = {
                    { tostring(todo.index) .. " ", hl = "key" },
                    { todo.sign .. string.rep(" ", 7 - #todo.sign), hl = "NonText" },
                    {
                      (todo.desc:len() > 35) and todo.desc:sub(1, 35) .. "…" or todo.desc,
                      hl = "Normal",
                    },
                  },
                  action = function()
                    vim.fn.chdir(todo.file:match("^(.*[\\/])[^\\/]+$")) -- :cd into dir
                    vim.cmd("edit " .. todo.file) -- open file
                    vim.cmd(todo.line) -- go to line
                  end,
                }
              end, todos)
            end,
          },
          {
            width = 10,

            function()
              local fortune = require("fortune").get_fortune()
              local lines = {}

              -- If fortune is a table of strings
              if type(fortune) == "table" then
                for _, line in ipairs(fortune) do
                  table.insert(lines, {
                    text = line,
                    align = "left", -- or "left" if you prefer
                  })
                end
              -- If fortune is a single string
              elseif type(fortune) == "string" then
                -- Split by newlines if it's a multi-line string
                for line in fortune:gmatch("[^\r\n]+") do
                  table.insert(lines, {
                    text = line,
                    align = "center",
                  })
                end
              end

              return lines
            end,
          },
        },
      },
    },
  },
  config = function(_, opts)
    require("snacks").setup(opts)

    -- Create an autocmd group
    local group = vim.api.nvim_create_augroup("SnacksDashboardHighlights", { clear = true })

    -- Set highlights initially and after any colorscheme change
    local function set_highlights()
      vim.api.nvim_set_hl(0, "SnacksDashboardKey", { fg = "#5ceef6" })
      vim.api.nvim_set_hl(0, "SnacksDashboardTitle", { fg = "#c49aee" })
    end

    set_highlights()

    vim.api.nvim_create_autocmd("ColorScheme", {
      group = group,
      callback = set_highlights,
    })
  end,
}
