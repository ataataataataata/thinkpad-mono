-- Small Neovim config, no plugins. Everything here is built into Neovim.
-- Colors come from colors/focus.lua (loaded by plugin/zz-focus.lua). Type :Keys for the shortcut list.

vim.g.mapleader = " "

local o = vim.o
o.number = true
o.relativenumber = true       -- jump with 5j / 12k using the numbers on the left
o.cursorline = true
o.signcolumn = "yes"          -- keeps the text from jumping when a diagnostic appears
o.scrolloff = 8
o.wrap = false
o.termguicolors = true
o.splitright = true
o.splitbelow = true
o.mouse = "a"                 -- the mouse works too while you learn the keys
o.clipboard = "unnamedplus"   -- yank/paste share the system clipboard (wl-clipboard)
o.ignorecase = true
o.smartcase = true            -- case-insensitive unless you type a capital letter
o.tabstop = 4
o.shiftwidth = 4
o.expandtab = true
o.undofile = true             -- undo survives closing the file
o.swapfile = false
o.updatetime = 250
o.timeoutlen = 500
o.showmode = false
vim.opt.wildoptions:append("fuzzy")
o.wildmode = "noselect:lastused,full" -- show the list, pick nothing until Tab
o.laststatus = 3              -- one status line for all splits
o.winborder = "single"        -- sharp corners, like the rest of the desktop
o.smoothscroll = true
o.confirm = true              -- ask to save instead of failing on :q
o.inccommand = "split"        -- live preview of :s/old/new
o.list = true                 -- indent guides and trailing spaces
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3     -- tree
o.grepprg = "rg --vimgrep --smart-case"
o.grepformat = "%f:%l:%c:%m"

-- completion pops up while typing (words from open files, plus the language server when there is one)
o.autocomplete = false        -- off for plain writing, switched on for code just below
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "python", "javascript", "javascriptreact", "typescript", "typescriptreact", "rust", "java", "sh", "bash", "lua" },
  callback = function(args) vim.bo[args.buf].autocomplete = true end,
})
o.complete = ".,w,b,o"
o.completeopt = "menuone,noselect,popup,fuzzy"
o.pumheight = 10

local map = function(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { desc = desc }) end

-- :find asks fd, which skips what .gitignore skips (no node_modules)
local found
function _G.FocusFind(arg)
  found = found or vim.fn.systemlist({ "fd", "--type", "f", "--hidden", "--exclude", ".git" })
  return arg == "" and found or vim.fn.matchfuzzy(found, arg)
end
if vim.fn.executable("fd") == 1 then o.findfunc = "v:lua.FocusFind" else vim.opt.path:append("**") end
-- the match list follows what you type after :find and :b
vim.api.nvim_create_autocmd("CmdlineEnter", { callback = function() found = nil end })
vim.api.nvim_create_autocmd("CmdlineChanged", { pattern = ":", callback = function()
  local line = vim.fn.getcmdline()
  if line:match("^find ") or line:match("^b ") then vim.fn.wildtrigger() end
end })
vim.api.nvim_create_autocmd("QuickFixCmdPost", { pattern = "*grep*", command = "cwindow" })

-- files and search
map("n", "<leader>f", ":find ", "Find file (fuzzy, Tab completes)")
map("n", "<leader>g", ":grep ", "Search text in project")
map("n", "<leader>e", "<cmd>Explore<cr>", "File explorer")
map("n", "<leader>b", ":b ", "Pick open buffer")
map("n", "<leader>o", function()
  local files = vim.tbl_filter(function(f) return vim.fn.filereadable(f) == 1 end, vim.v.oldfiles)
  vim.ui.select(vim.list_slice(files, 1, 15), { prompt = "Recent files" }, function(f)
    if f then vim.cmd.edit(vim.fn.fnameescape(f)) end
  end)
end, "Recent files")
map("n", "<leader>*", "<cmd>silent grep! -w <cword> | cwindow<cr>", "Search word under cursor")
map("n", "<leader>c", function()
  vim.cmd(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and "cclose" or "copen")
end, "Toggle result list")
map("n", "<leader>D", function() vim.diagnostic.setqflist() end, "All diagnostics")
map("n", "<Esc>", "<cmd>nohlsearch<cr>", "Clear search highlight")

-- save and quit
map("n", "<leader>w", "<cmd>write<cr>", "Save")
map("n", "<leader>q", "<cmd>quit<cr>", "Quit window")
map({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr><Esc>", "Save")
map("n", "<leader>x", "<cmd>bdelete<cr>", "Close buffer")
map("n", "<leader>v", "<cmd>vsplit<cr>", "Split right")
map("n", "<leader>s", "<cmd>split<cr>", "Split below")
map("n", "<C-Left>", "<cmd>vertical resize -4<cr>", "Narrower split")
map("n", "<C-Right>", "<cmd>vertical resize +4<cr>", "Wider split")
map("n", "<C-Up>", "<cmd>resize +2<cr>", "Taller split")
map("n", "<C-Down>", "<cmd>resize -2<cr>", "Shorter split")

-- keep the cursor mid-screen when jumping; paste over a selection without losing the copy
map("n", "<C-d>", "<C-d>zz", "Half page down")
map("n", "<C-u>", "<C-u>zz", "Half page up")
map("n", "n", "nzzzv", "Next match")
map("n", "N", "Nzzzv", "Previous match")
map("x", "p", "P", "Paste, keep clipboard")

-- windows: Ctrl + h/j/k/l, same directions as everywhere else
map("n", "<C-h>", "<C-w>h", "Window left")
map("n", "<C-j>", "<C-w>j", "Window down")
map("n", "<C-k>", "<C-w>k", "Window up")
map("n", "<C-l>", "<C-w>l", "Window right")

-- lines: move the selection up/down, keep the selection when indenting
map("v", "J", ":m '>+1<cr>gv=gv", "Move selection down")
map("v", "K", ":m '<-2<cr>gv=gv", "Move selection up")
map("v", "<", "<gv", "Indent left")
map("v", ">", ">gv", "Indent right")

-- Tab / Shift-Tab walk the completion list, Enter or just typing on accepts
vim.keymap.set("i", "<Tab>", function() return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>" end, { expr = true })
vim.keymap.set("i", "<S-Tab>", function() return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>" end, { expr = true })

-- diagnostics (errors and warnings from the language server)
vim.diagnostic.config({ virtual_text = true, severity_sort = true, float = { border = "single" } })
map("n", "<leader>d", vim.diagnostic.open_float, "Show diagnostic")

-- language servers: only turned on when the program is installed, so a missing one never errors
local servers = {
  clangd = { cmd = { "clangd" }, filetypes = { "c", "cpp" }, root_markers = { "compile_commands.json", ".git" } },
  ts_ls = { cmd = { "typescript-language-server", "--stdio" },
            filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
            root_markers = { "package.json", "tsconfig.json", ".git" } },
  pyright = { cmd = { "pyright-langserver", "--stdio" }, filetypes = { "python" },
              root_markers = { "pyproject.toml", "setup.py", ".git" } },
  rust_analyzer = { cmd = { "rust-analyzer" }, filetypes = { "rust" }, root_markers = { "Cargo.toml", ".git" } },
  bashls = { cmd = { "bash-language-server", "start" }, filetypes = { "sh", "bash" }, root_markers = { ".git" } },
  lua_ls = { cmd = { "lua-language-server" }, filetypes = { "lua" }, root_markers = { ".luarc.json", ".git" } },
}
for name, cfg in pairs(servers) do
  if vim.fn.executable(cfg.cmd[1]) == 1 then
    vim.lsp.config(name, cfg)
    vim.lsp.enable(name)
  end
end
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { buffer = args.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
    -- K (hover), grn (rename), gra (code action), grr (references) are already built in
  end,
})

-- run the current file in a terminal split at the bottom (so programs that read input work)
-- Space r runs it, Space t opens a plain shell. In the split: Esc leaves typing mode, q closes it.
local function bottom_terminal(cmd)
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.b[b].run_terminal then pcall(vim.api.nvim_buf_delete, b, { force = true }) end
  end
  vim.cmd("botright 12new")
  vim.fn.jobstart(cmd or { vim.o.shell }, { term = true })
  vim.b.run_terminal = true
  vim.wo.number, vim.wo.relativenumber, vim.wo.signcolumn = false, false, "no"
  vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { buffer = true })
  vim.keymap.set("n", "q", "<cmd>bdelete!<cr>", { buffer = true })
  vim.cmd("startinsert")
end

local runners = {
  c = "gcc -Wall -Wextra -g %s -o /tmp/nvim-run && /tmp/nvim-run",
  cpp = "g++ -std=c++20 -Wall -Wextra -g %s -o /tmp/nvim-run && /tmp/nvim-run",
  python = "python3 %s",
  javascript = "node %s",
  rust = "rustc %s -o /tmp/nvim-run && /tmp/nvim-run",
  java = "java %s",
  sh = "bash %s",
  lua = "nvim -l %s",
  typst = "typst compile %s /tmp/nvim-run.pdf && zathura /tmp/nvim-run.pdf",
}
map("n", "<leader>r", function()
  local tpl = runners[vim.bo.filetype]
  if not tpl then return vim.notify("No runner for filetype '" .. vim.bo.filetype .. "'") end
  if vim.api.nvim_buf_get_name(0) == "" then return vim.notify("Save the file first (Space w :w name)") end
  vim.cmd("silent! update")
  bottom_terminal({ "sh", "-c", tpl:format(vim.fn.shellescape(vim.fn.expand("%:p"))) .. '; printf "\\n[exit %s]  Esc, then q closes\\n" $?' })
end, "Run this file")
map("n", "<leader>t", function() bottom_terminal() end, "Terminal")

-- format: language server if there is one, otherwise re-indent the whole file
map("n", "<leader>=", function()
  if #vim.lsp.get_clients({ bufnr = 0 }) > 0 then return vim.lsp.buf.format() end
  local view = vim.fn.winsaveview()
  vim.cmd("normal! gg=G")
  vim.fn.winrestview(view)
end, "Format file")

-- closing brackets and quotes (tiny built-in version of an autopairs plugin)
local function around()
  local line, col = vim.api.nvim_get_current_line(), vim.fn.col(".")
  return line:sub(col - 1, col - 1), line:sub(col, col)
end
local closers = { ["("] = ")", ["["] = "]", ["{"] = "}" }
for open, close in pairs(closers) do
  vim.keymap.set("i", open, open .. close .. "<Left>")
  vim.keymap.set("i", close, function()
    local _, nxt = around()
    return nxt == close and "<Right>" or close
  end, { expr = true })
end
for _, q in ipairs({ '"', "'", "`" }) do
  vim.keymap.set("i", q, function()
    local prev, nxt = around()
    if nxt == q then return "<Right>" end
    if prev:match("[%w_\\]") or nxt:match("[%w_]") then return q end   -- don't, already-typed words
    return q .. q .. "<Left>"
  end, { expr = true })
end
vim.keymap.set("i", "<CR>", function()
  if vim.fn.pumvisible() == 1 then return "<CR>" end
  local prev, nxt = around()
  if closers[prev] == nxt and nxt ~= "" then return "<CR><Esc>O" end   -- {|}  becomes an indented block
  return "<CR>"
end, { expr = true })
vim.keymap.set("i", "<BS>", function()
  local prev, nxt = around()
  if closers[prev] == nxt and nxt ~= "" then return "<BS><Del>" end
  return "<BS>"
end, { expr = true })

-- undo history as a tree (built into Neovim): Space u opens it on the left, Enter on a state goes back to it
map("n", "<leader>u", function()
  vim.cmd("packadd nvim.undotree")
  require("undotree").open({ command = "topleft 30vnew" })
end, "Undo tree")

-- manual page of the word under the cursor, inside Neovim (printf -> man 3 printf), q closes it
map("n", "<leader>m", function()
  local word = vim.fn.expand("<cword>")
  if word == "" then return end
  -- in C/C++ files the library page (section 3) is the one you want, e.g. printf(3), not the shell command
  if vim.tbl_contains({ "c", "cpp" }, vim.bo.filetype) and vim.fn.system({ "man", "-w", "3", word }) ~= "" and vim.v.shell_error == 0 then
    vim.cmd("Man 3 " .. word)
  else
    vim.cmd("Man " .. word)
  end
end, "Manual page of word")

-- web and config files use 2 spaces (a project's .editorconfig still wins)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact", "json", "jsonc", "html", "css", "yaml", "lua", "markdown" },
  callback = function(args)
    if not (vim.b[args.buf].editorconfig or {}).indent_size then vim.bo.tabstop, vim.bo.shiftwidth = 2, 2 end
  end,
})
-- indent guides follow the file's indent width
local function guides()
  local w = vim.fn.shiftwidth()
  vim.opt_local.listchars = { leadmultispace = "▏" .. string.rep(" ", w - 1), tab = "▏ ", trail = "·", nbsp = "␣" }
end
vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, { callback = vim.schedule_wrap(guides) })

-- status line: mode, file, then problems, git branch, type and position
local modes = { n = "NORMAL", i = "INSERT", v = "VISUAL", V = "V-LINE", ["\22"] = "V-BLOCK", c = "COMMAND", R = "REPLACE", t = "TERMINAL", s = "SELECT" }
function _G.FocusStatus()
  local m = vim.api.nvim_get_mode().mode:sub(1, 1)
  local hl = (m == "i" or m == "R") and "StatusInsert" or "StatusMode"
  return table.concat({
    "%#", hl, "# ", modes[m] or m, " %#StatusLine#  %<%f %m%r%=",
    vim.diagnostic.status(), "%#StatusDim#  ", (vim.b.branch or ""):gsub("%%", "%%%%"),
    "  %{&filetype}  %#StatusLine#%l:%c  %p%% ",
  })
end
o.statusline = "%!v:lua.FocusStatus()"
vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained" }, { callback = function(args)
  local dir = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(args.buf), ":h")
  if vim.bo[args.buf].buftype ~= "" or vim.fn.isdirectory(dir) == 0 then return end
  vim.system({ "git", "-C", dir, "branch", "--show-current" }, { text = true }, vim.schedule_wrap(function(r)
    if not vim.api.nvim_buf_is_valid(args.buf) then return end
    vim.b[args.buf].branch = r.code == 0 and vim.trim(r.stdout) or ""
    vim.cmd("redrawstatus")
  end))
end })

-- small touches
vim.api.nvim_create_autocmd("TextYankPost", { callback = function() vim.hl.on_yank({ timeout = 120 }) end })

-- :Keys (or Space ?) shows every shortcut in a window, q closes it
vim.api.nvim_create_user_command("Keys", function()
  local lines = {}
  for _, m in ipairs(vim.api.nvim_get_keymap("n")) do
    -- only the maps from this file; Neovim's defaults have their own descriptions
    if m.desc and (m.lhs:sub(1, 1) == " " or (m.lhs:match("^<C%-") and not m.lhs:match("^<C%-W>")) or m.lhs:match("^[nN]$")) then
      table.insert(lines, string.format(" %-14s %s", (m.lhs:gsub("^ ", "Space ")), m.desc))
    end
  end
  table.sort(lines)
  vim.list_extend(lines, { "", " built into Neovim",
    " gcc / gc       comment line / selection", " ]d  [d         next / previous problem",
    " ]q  [q         next / previous result", " ]b  [b         next / previous buffer",
    " K              documentation", " grn  gra  grr  rename / code action / references",
    " ciw  ci\"       change word / inside quotes", " .              repeat last change" })
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable, vim.bo[buf].bufhidden = false, "wipe"
  local h = math.min(#lines, vim.o.lines - 4)
  vim.api.nvim_open_win(buf, true, { relative = "editor", width = 58, height = h, style = "minimal",
    row = math.floor((vim.o.lines - h) / 2) - 1, col = math.floor((vim.o.columns - 58) / 2), title = " keys " })
  vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf, nowait = true })
  vim.keymap.set("n", "<Esc>", "<cmd>close<cr>", { buffer = buf, nowait = true })
end, {})
map("n", "<leader>?", "<cmd>Keys<cr>", "This list")

-- Start screen (only when nvim is opened without a file): recent files and a few keys.
vim.opt.shortmess:append("I")
vim.opt.fillchars:append({ eob = " " })   -- no ~ on empty lines
local function start_screen()
  if vim.fn.argc() > 0 or vim.api.nvim_buf_get_name(0) ~= "" or vim.api.nvim_buf_line_count(0) > 1
     or vim.api.nvim_buf_get_lines(0, 0, 1, false)[1] ~= "" then return end
  local recent = {}
  for _, f in ipairs(vim.v.oldfiles) do
    if #recent < 5 and vim.fn.filereadable(f) == 1 and not f:match("COMMIT_EDITMSG") then table.insert(recent, f) end
  end
  -- each row is a list of { text, highlight } pieces
  local rule = { string.rep("\u{2500}", 40), "StartLine" }
  local pad = { string.rep(" ", 11), "StartDim" }
  local rows = {
    { pad, { "█▄ █ █ █ █ █▀▄▀█", "StartTitle" } },
    { pad, { "█ ▀█ ▀▄▀ █ █ ▀ █", "StartLogo" } },
    {}, { rule }, {},
  }
  local function item(k, name, dir)
    table.insert(rows, { { "  " .. k, "StartKey" }, { "   " .. name, "StartText" }, { dir and "  " .. dir or "", "StartDim" } })
  end
  if #recent > 0 then
    table.insert(rows, { { "recent", "StartDim" } })
    for i, f in ipairs(recent) do
      local dir = vim.fn.fnamemodify(f, ":~:h")
      if #dir > 18 then dir = "..." .. dir:sub(-15) end
      item(i, ("%-14s"):format(vim.fn.fnamemodify(f, ":t"):sub(1, 22)), dir)
    end
    table.insert(rows, {})
  end
  table.insert(rows, { { "actions", "StartDim" } })
  item("n", "new file") item("f", "find file") item("e", "explore") item("q", "quit")
  vim.list_extend(rows, { {}, { rule }, { { vim.fn.fnamemodify(vim.fn.getcwd(), ":~"), "StartDim" } } })
  for group, spec in pairs({ StartTitle = { fg = "#ffffff", bold = true }, StartKey = { fg = "#ffffff", bold = true },
      StartText = { fg = "#b4b4b4" }, StartLogo = { fg = "#949494" }, StartDim = { fg = "#8a8a8a" }, StartLine = { fg = "#2a2a2a" } }) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_set_current_buf(buf)
  local left = string.rep(" ", math.max(0, math.floor((vim.api.nvim_win_get_width(0) - 40) / 2)))
  local top = math.max(0, math.floor((vim.api.nvim_win_get_height(0) - #rows) / 2))
  local lines = {}
  for _ = 1, top do table.insert(lines, "") end
  for _, r in ipairs(rows) do
    local text = ""
    for _, piece in ipairs(r) do text = text .. piece[1] end
    table.insert(lines, text == "" and "" or left .. text)
  end
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable, vim.bo[buf].bufhidden = false, "wipe"
  local saved = { number = vim.wo.number, relativenumber = vim.wo.relativenumber,
                  cursorline = vim.wo.cursorline, signcolumn = vim.wo.signcolumn, list = vim.wo.list }
  vim.wo.number, vim.wo.relativenumber, vim.wo.cursorline, vim.wo.signcolumn = false, false, false, "no"
  vim.wo.list = false
  vim.api.nvim_create_autocmd("BufWipeout", { buffer = buf, callback = vim.schedule_wrap(function()
    for k, v in pairs(saved) do vim.wo[k] = v end
    vim.o.laststatus, vim.o.ruler = 3, true
  end) })
  for i, r in ipairs(rows) do
    local col = #left
    for _, piece in ipairs(r) do
      vim.api.nvim_buf_add_highlight(buf, -1, piece[2], top + i - 1, col, col + #piece[1])
      col = col + #piece[1]
    end
  end
  vim.o.laststatus, vim.o.ruler = 0, false              -- nothing but the list on this screen
  for i = top + 1, #lines do                            -- put the cursor on the first choice
    if lines[i]:match("^%s+[%w]   ") then vim.api.nvim_win_set_cursor(0, { i, #left + 2 }) break end
  end
  local function key(k, fn) vim.keymap.set("n", k, fn, { buffer = buf, nowait = true }) end
  key("n", function() vim.cmd("enew") end)
  key("i", function() vim.cmd("enew") vim.cmd("startinsert") end)
  key("e", function() vim.cmd("Explore") end)
  key("f", function() vim.cmd("enew") vim.api.nvim_feedkeys(":find ", "n", false) end)
  key("q", function() vim.cmd("quit") end)
  for i, f in ipairs(recent) do key(tostring(i), function() vim.cmd.edit(vim.fn.fnameescape(f)) end) end
end
vim.api.nvim_create_autocmd("VimEnter", { callback = start_screen })

-- smooth cursor (the one plugin: ~/.local/share/nvim/site/pack/plugins/start/smear-cursor.nvim)
-- short and quick so it is easy on the eyes; delete this block to turn it off
local ok, smear = pcall(require, "smear_cursor")
if ok then
  smear.setup({
    stiffness = 0.8,
    trailing_stiffness = 0.6,
    stiffness_insert_mode = 0.7,
    trailing_stiffness_insert_mode = 0.7,
    damping = 0.95,
    damping_insert_mode = 0.95,
    distance_stop_animating = 0.5,
  })
end
