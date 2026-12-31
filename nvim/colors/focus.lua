-- Focus palette, derived from the Draftpaper colorscheme structure (only the palette differs).
vim.cmd.highlight("clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd.syntax("reset") end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "focus"

local p = {
  bg = "#0a0a0a", bg_alt = "#111111", fg = "#c4c4c4",
  dim = "#808080", chrome = "#111111", chrome_fg = "#c4c4c4",
  surface = "#141414", border = "#2a2a2a",
  accent = "#c4c4c4", on_accent = "#0a0a0a", sel_bg = "#2a2a2a", sel_fg = "#c4c4c4",
  red = "#cfa57a", green = "#95b89a", yellow = "#d9b87a", blue = "#c8c8c8",
  magenta = "#b3a3c9", cyan = "#8fbcbb", white = "#c4c4c4",
  br_red = "#ddbb95", br_green = "#adcbb1", br_yellow = "#e6cb95", br_blue = "#dddddd",
  br_magenta = "#c8bbda", br_cyan = "#aad0cf", br_white = "#ffffff",
}
local function hi(group, spec) vim.api.nvim_set_hl(0, group, spec) end
local function link(group, to) vim.api.nvim_set_hl(0, group, { link = to }) end

-- editor chrome
hi("Normal",        { fg = p.fg, bg = p.bg })
hi("NormalFloat",   { fg = p.chrome_fg, bg = p.surface })
hi("FloatBorder",   { fg = p.border, bg = p.surface })
hi("NormalNC",      { fg = p.fg, bg = p.bg })
hi("Cursor",        { fg = p.on_accent, bg = p.accent })
hi("CursorLine",    { bg = p.bg_alt })
hi("CursorColumn",  { bg = p.bg_alt })
hi("ColorColumn",   { bg = p.bg_alt })
hi("LineNr",        { fg = p.dim })
hi("CursorLineNr",  { fg = p.accent, bold = true })
hi("SignColumn",    { bg = p.bg })
hi("FoldColumn",    { fg = p.dim, bg = p.bg })
hi("Folded",        { fg = p.dim, bg = p.bg_alt })
hi("VertSplit",     { fg = p.border, bg = p.bg })
hi("WinSeparator",  { fg = p.border, bg = p.bg })
hi("StatusLine",    { fg = p.chrome_fg, bg = p.chrome })
hi("StatusLineNC",  { fg = p.dim, bg = p.bg_alt })
hi("TabLine",       { fg = p.chrome_fg, bg = p.chrome })
hi("TabLineFill",   { bg = p.chrome })
hi("TabLineSel",    { fg = p.on_accent, bg = p.accent, bold = true })
hi("WildMenu",      { fg = p.on_accent, bg = p.accent })
hi("Pmenu",         { fg = p.chrome_fg, bg = p.surface })
hi("PmenuSel",      { fg = p.sel_fg, bg = p.sel_bg })
hi("PmenuSbar",     { bg = p.surface })
hi("PmenuThumb",    { bg = p.border })
hi("Visual",        { fg = p.sel_fg, bg = p.sel_bg })
hi("VisualNOS",     { fg = p.sel_fg, bg = p.sel_bg })
hi("Search",        { fg = p.on_accent, bg = p.accent })
hi("IncSearch",     { fg = p.on_accent, bg = p.br_yellow })
hi("CurSearch",     { fg = p.on_accent, bg = p.br_yellow })
hi("MatchParen",    { fg = p.accent, bold = true, underline = true })
hi("NonText",       { fg = p.dim })
hi("Whitespace",    { fg = p.dim })
hi("SpecialKey",    { fg = p.dim })
hi("EndOfBuffer",   { fg = p.bg })
hi("Title",         { fg = p.accent, bold = true })
hi("Directory",     { fg = p.fg, bold = true })
hi("ModeMsg",       { fg = p.accent, bold = true })
hi("MoreMsg",       { fg = p.br_green })
hi("Question",      { fg = p.br_green })
hi("ErrorMsg",      { fg = p.br_red, bold = true })
hi("WarningMsg",    { fg = p.br_yellow })
hi("QuickFixLine",  { bg = p.bg_alt })
hi("Conceal",       { fg = p.dim })
hi("SpellBad",      { sp = p.br_red, undercurl = true })
hi("SpellCap",      { sp = p.br_blue, undercurl = true })
hi("SpellRare",     { sp = p.br_magenta, undercurl = true })
hi("SpellLocal",    { sp = p.br_cyan, undercurl = true })

-- syntax: grays only. Weight and brightness carry the structure; color is left for errors.
local soft = "#a1a1a1"
for _, g in ipairs({ "Identifier", "Operator", "Delimiter", "Special", "SpecialChar" }) do hi(g, { fg = p.fg }) end
for _, g in ipairs({ "Statement", "Keyword", "Conditional", "Repeat", "Label", "Exception" }) do hi(g, { fg = p.fg, bold = true }) end
for _, g in ipairs({ "Function" }) do hi(g, { fg = "#ffffff" }) end
for _, g in ipairs({ "Constant", "String", "Character", "Number", "Boolean", "Float", "Type", "StorageClass",
                     "Structure", "Typedef", "PreProc", "Include", "Define", "Macro", "Debug" }) do hi(g, { fg = soft }) end
hi("Comment",        { fg = p.dim, italic = true })
hi("SpecialComment", { fg = p.dim, bold = true })
hi("Underlined",     { fg = p.fg, underline = true })
hi("Error",          { fg = p.br_red, bold = true })
hi("Todo",           { fg = p.on_accent, bg = p.accent, bold = true })
hi("Added",          { fg = p.green })
hi("Changed",        { fg = p.yellow })
hi("Removed",        { fg = p.red })

-- diff
hi("DiffAdd",       { bg = p.bg_alt, fg = p.br_green })
hi("DiffChange",    { bg = p.bg_alt })
hi("DiffDelete",    { bg = p.bg_alt, fg = p.br_red })
hi("DiffText",      { bg = p.bg_alt, fg = p.br_yellow, bold = true })
hi("diffAdded",     { fg = p.green })
hi("diffRemoved",   { fg = p.red })
hi("diffChanged",   { fg = p.yellow })

-- diagnostics / lsp
hi("DiagnosticError", { fg = p.br_red })
hi("DiagnosticWarn",  { fg = p.br_yellow })
hi("DiagnosticInfo",  { fg = p.br_blue })
hi("DiagnosticHint",  { fg = p.br_cyan })
hi("DiagnosticUnderlineError", { sp = p.br_red, undercurl = true })
hi("DiagnosticUnderlineWarn",  { sp = p.br_yellow, undercurl = true })
hi("DiagnosticUnderlineInfo",  { sp = p.br_blue, undercurl = true })
hi("DiagnosticUnderlineHint",  { sp = p.br_cyan, undercurl = true })
hi("LspReferenceText",  { bg = p.bg_alt })
hi("LspReferenceRead",  { bg = p.bg_alt })
hi("LspReferenceWrite", { bg = p.bg_alt, underline = true })

-- treesitter / semantic
link("@variable", "Identifier")
link("@variable.builtin", "Special")
link("@variable.parameter", "Identifier")
link("@variable.member", "Identifier")
link("@constant", "Constant")
link("@constant.builtin", "Constant")
link("@module", "Type")
link("@string", "String")
link("@string.escape", "SpecialChar")
link("@string.regexp", "SpecialChar")
link("@character", "Character")
link("@number", "Number")
link("@boolean", "Boolean")
link("@type", "Type")
link("@type.builtin", "Type")
link("@attribute", "PreProc")
link("@property", "Identifier")
link("@function", "Function")
link("@function.builtin", "Special")
link("@function.macro", "Macro")
link("@constructor", "Type")
link("@operator", "Operator")
link("@keyword", "Keyword")
link("@keyword.import", "Include")
link("@keyword.return", "Keyword")
link("@punctuation", "Delimiter")
link("@comment", "Comment")
link("@markup.heading", "Title")
link("@markup.link", "Underlined")
link("@markup.raw", "String")
link("@tag", "Keyword")
link("@tag.attribute", "Identifier")
link("@tag.delimiter", "Delimiter")

-- terminal inside nvim
vim.g.terminal_color_0, vim.g.terminal_color_8 = "#181818", "#808080"
vim.g.terminal_color_1, vim.g.terminal_color_9 = "#cfa57a", "#ddbb95"
vim.g.terminal_color_2, vim.g.terminal_color_10 = "#95b89a", "#adcbb1"
vim.g.terminal_color_3, vim.g.terminal_color_11 = "#d9b87a", "#e6cb95"
vim.g.terminal_color_4, vim.g.terminal_color_12 = "#c8c8c8", "#dddddd"
vim.g.terminal_color_5, vim.g.terminal_color_13 = "#b3a3c9", "#c8bbda"
vim.g.terminal_color_6, vim.g.terminal_color_14 = "#8fbcbb", "#aad0cf"
vim.g.terminal_color_7, vim.g.terminal_color_15 = "#a1a1a1", "#c4c4c4"

-- Anything still chromatic (Neovim defines many groups of its own) becomes the gray of equal brightness.
-- Errors, warnings and diffs keep their color: there it carries information.
local function gray(c)
  local r, g, b = math.floor(c / 65536), math.floor(c / 256) % 256, c % 256
  local y = math.floor(0.299 * r + 0.587 * g + 0.114 * b + 0.5)
  return y * 65536 + y * 256 + y
end
for name in pairs(vim.api.nvim_get_hl(0, {})) do
  if not (name:match("Diagnostic") or name:match("Error") or name:match("Warn") or name:match("Invalid")
          or name:match("[Dd]iff") or name:match("Added") or name:match("Changed") or name:match("Removed")
          or name:match("Cursor") or name:match("^Spell")) then
    local h = vim.api.nvim_get_hl(0, { name = name, link = false })
    if h.fg or h.bg then
      h.fg, h.bg = h.fg and gray(h.fg), h.bg and gray(h.bg)
      h.link = nil
      vim.api.nvim_set_hl(0, name, h)
    end
  end
end

-- Shades of gray by role: brightest is structure, dimmest is comments.
hi("Statement", { fg = "#e8e8e8", bold = true })
hi("Keyword", { fg = "#e8e8e8", bold = true })
hi("Conditional", { fg = "#e8e8e8", bold = true })
hi("Repeat", { fg = "#e8e8e8", bold = true })
hi("Label", { fg = "#e8e8e8", bold = true })
hi("Exception", { fg = "#e8e8e8", bold = true })
hi("Function", { fg = "#c4c4c4" })
hi("Identifier", { fg = "#bcbcbc" })
hi("Type", { fg = "#ababab" })
hi("StorageClass", { fg = "#ababab" })
hi("Structure", { fg = "#ababab" })
hi("Typedef", { fg = "#ababab" })
hi("Number", { fg = "#c8c8c8" })
hi("Float", { fg = "#c8c8c8" })
hi("Boolean", { fg = "#c8c8c8" })
hi("Constant", { fg = "#c8c8c8" })
hi("String", { fg = "#9e9e9e" })
hi("Character", { fg = "#9e9e9e" })
hi("PreProc", { fg = "#949494" })
hi("Include", { fg = "#949494" })
hi("Define", { fg = "#949494" })
hi("Macro", { fg = "#949494" })
hi("Operator", { fg = "#a0a0a0" })
hi("Delimiter", { fg = "#a0a0a0" })
hi("Comment", { fg = "#8a8a8a", italic = true })
hi("Special", { fg = "#b4b4b4" })
hi("@variable", { fg = "#bcbcbc" })

-- The one accent, the same as the niri focus ring: where you are and what mode you are in.
local accent = "#c8c8c8"
hi("CursorLineNr",  { fg = accent, bold = true })
hi("LineNr",        { fg = "#7c7c7c" })
hi("StatusLine",    { fg = "#c4c4c4", bg = "#111111" })
hi("StatusDim",     { fg = "#808080", bg = "#111111" })
hi("StatusMode",    { fg = "#0a0a0a", bg = "#c4c4c4", bold = true })
hi("StatusInsert",  { fg = "#0a0a0a", bg = "#95b89a", bold = true })
hi("Whitespace",    { fg = "#333333" })
hi("NonText",       { fg = "#4a4a4a" })
hi("WinSeparator",  { fg = "#2a2a2a" })
hi("NormalFloat",   { fg = "#c4c4c4", bg = "#111111" })
hi("FloatBorder",   { fg = "#2a2a2a", bg = "#111111" })
hi("FloatTitle",    { fg = accent, bg = "#111111", bold = true })
hi("PmenuMatch",    { fg = accent, bold = true })
hi("PmenuMatchSel", { fg = accent, bg = "#2a2a2a", bold = true })
hi("MatchParen",    { fg = accent, bold = true })
