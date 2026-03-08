" venice.vim
" A native Vim colorscheme tuned for long-form reading.

hi clear

if exists("syntax_on")
  syntax reset
endif

let g:colors_name = "venice"
set background=dark

let s:bg = "#0e1415"
let s:panel = "#182325"
let s:panel_hi = "#223032"
let s:fg = "#d7dbc7"
let s:fg_soft = "#b9c2a3"
let s:comment = "#76807a"
let s:leaf = "#a8c46a"
let s:venice = "#89a35f"
let s:sage = "#b7c78e"
let s:olive = "#78885d"
let s:gold = "#d9b56d"
let s:orange = "#d08a3d"
let s:danger = "#c46b5c"

function! s:hi(group, guifg, guibg, gui, ctermfg, ctermbg, cterm) abort
  let l:parts = ["hi", a:group]

  if !empty(a:guifg)
    call add(l:parts, "guifg=" . a:guifg)
  endif
  if !empty(a:guibg)
    call add(l:parts, "guibg=" . a:guibg)
  endif
  if !empty(a:gui)
    call add(l:parts, "gui=" . a:gui)
  endif
  if a:ctermfg >= 0
    call add(l:parts, "ctermfg=" . a:ctermfg)
  endif
  if a:ctermbg >= 0
    call add(l:parts, "ctermbg=" . a:ctermbg)
  endif
  if !empty(a:cterm)
    call add(l:parts, "cterm=" . a:cterm)
    call add(l:parts, "term=" . a:cterm)
  endif

  execute join(l:parts, " ")
endfunction

function! s:link(from, to) abort
  execute "hi! link" a:from a:to
endfunction

call s:hi("Normal",         s:fg,      s:bg,       "NONE",            252, 233, "NONE")
call s:hi("Cursor",         s:bg,      s:gold,     "NONE",            233, 179, "NONE")
call s:hi("CursorLine",     "",        s:panel,    "NONE",            -1, 234, "NONE")
call s:hi("CursorColumn",   "",        s:panel,    "NONE",            -1, 234, "NONE")
call s:hi("ColorColumn",    "",        s:panel,    "NONE",            -1, 234, "NONE")
call s:hi("CursorLineNr",   s:gold,    s:panel,    "bold",            179, 234, "bold")
call s:hi("LineNr",         s:comment, s:bg,       "NONE",            243, 233, "NONE")
call s:hi("SignColumn",     s:comment, s:bg,       "NONE",            243, 233, "NONE")
call s:hi("StatusLine",     s:fg_soft, s:panel_hi, "NONE",            250, 235, "NONE")
call s:hi("StatusLineNC",   s:comment, s:panel,    "NONE",            243, 234, "NONE")
call s:hi("VertSplit",      s:olive,   s:bg,       "NONE",            101, 233, "NONE")
call s:hi("WinSeparator",   s:olive,   s:bg,       "NONE",            101, 233, "NONE")
call s:hi("Pmenu",          s:fg,      s:panel_hi, "NONE",            252, 235, "NONE")
call s:hi("PmenuSel",       s:gold,    s:panel,    "bold",            179, 234, "bold")
call s:hi("PmenuThumb",     s:venice,  s:panel_hi, "NONE",            107, 235, "NONE")
call s:hi("Visual",         "",        s:panel_hi, "NONE",            -1, 235, "NONE")
call s:hi("Search",         s:gold,    s:bg,       "underline,bold",  179, 233, "underline,bold")
call s:hi("IncSearch",      s:orange,  s:bg,       "underline,bold",  173, 233, "underline,bold")
call s:hi("MatchParen",     s:gold,    s:bg,       "bold,underline",  179, 233, "bold,underline")
call s:hi("NonText",        s:comment, s:bg,       "NONE",            243, 233, "NONE")
call s:hi("EndOfBuffer",    s:comment, s:bg,       "NONE",            243, 233, "NONE")
call s:hi("Directory",      s:leaf,    s:bg,       "NONE",            149, 233, "NONE")
call s:hi("Title",          s:leaf,    s:bg,       "bold",            149, 233, "bold")
call s:hi("Question",       s:leaf,    s:bg,       "bold",            149, 233, "bold")
call s:hi("MoreMsg",        s:leaf,    s:bg,       "bold",            149, 233, "bold")
call s:hi("ModeMsg",        s:gold,    s:bg,       "bold",            179, 233, "bold")
call s:hi("WarningMsg",     s:orange,  s:bg,       "bold",            173, 233, "bold")
call s:hi("ErrorMsg",       s:danger,  s:bg,       "bold",            167, 233, "bold")
call s:hi("DiffAdd",        s:leaf,    s:bg,       "underline",       149, 233, "underline")
call s:hi("DiffChange",     s:gold,    s:bg,       "underline",       179, 233, "underline")
call s:hi("DiffDelete",     s:danger,  s:bg,       "underline",       167, 233, "underline")
call s:hi("DiffText",       s:orange,  s:bg,       "bold,underline",  173, 233, "bold,underline")

call s:hi("Comment",        s:comment, s:bg,       "italic",          243, 233, "italic")
call s:hi("Constant",       s:gold,    s:bg,       "NONE",            179, 233, "NONE")
call s:hi("String",         s:leaf,    s:bg,       "NONE",            149, 233, "NONE")
call s:hi("Character",      s:leaf,    s:bg,       "NONE",            149, 233, "NONE")
call s:hi("Number",         s:gold,    s:bg,       "NONE",            179, 233, "NONE")
call s:hi("Boolean",        s:gold,    s:bg,       "NONE",            179, 233, "NONE")
call s:hi("Float",          s:gold,    s:bg,       "NONE",            179, 233, "NONE")
call s:hi("Identifier",     s:fg_soft, s:bg,       "NONE",            250, 233, "NONE")
call s:hi("Function",       s:venice,  s:bg,       "NONE",            107, 233, "NONE")
call s:hi("Statement",      s:orange,  s:bg,       "NONE",            173, 233, "NONE")
call s:hi("Keyword",        s:orange,  s:bg,       "NONE",            173, 233, "NONE")
call s:hi("Label",          s:orange,  s:bg,       "NONE",            173, 233, "NONE")
call s:hi("Operator",       s:olive,   s:bg,       "NONE",            107, 233, "NONE")
call s:hi("PreProc",        s:olive,   s:bg,       "NONE",            107, 233, "NONE")
call s:hi("Include",        s:olive,   s:bg,       "NONE",            107, 233, "NONE")
call s:hi("Define",         s:olive,   s:bg,       "NONE",            107, 233, "NONE")
call s:hi("Macro",          s:leaf,    s:bg,       "NONE",            149, 233, "NONE")
call s:hi("PreCondit",      s:olive,   s:bg,       "NONE",            107, 233, "NONE")
call s:hi("Type",           s:sage,    s:bg,       "NONE",            151, 233, "NONE")
call s:hi("StorageClass",   s:olive,   s:bg,       "NONE",            107, 233, "NONE")
call s:hi("Structure",      s:sage,    s:bg,       "NONE",            151, 233, "NONE")
call s:hi("Typedef",        s:sage,    s:bg,       "NONE",            151, 233, "NONE")
call s:hi("Special",        s:gold,    s:bg,       "NONE",            179, 233, "NONE")
call s:hi("SpecialChar",    s:gold,    s:bg,       "NONE",            179, 233, "NONE")
call s:hi("Tag",            s:leaf,    s:bg,       "NONE",            149, 233, "NONE")
call s:hi("Delimiter",      s:comment, s:bg,       "NONE",            243, 233, "NONE")
call s:hi("SpecialComment", s:comment, s:bg,       "italic",          243, 233, "italic")
call s:hi("Debug",          s:gold,    s:bg,       "NONE",            179, 233, "NONE")
call s:hi("Underlined",     s:gold,    s:bg,       "underline",       179, 233, "underline")
call s:hi("Error",          s:danger,  s:bg,       "bold",            167, 233, "bold")
call s:hi("Todo",           s:gold,    s:bg,       "bold",            179, 233, "bold")

call s:hi("Added",          s:leaf,    s:bg,       "NONE",            149, 233, "NONE")
call s:hi("Changed",        s:gold,    s:bg,       "NONE",            179, 233, "NONE")
call s:hi("Removed",        s:danger,  s:bg,       "NONE",            167, 233, "NONE")

" TypeScript-specific refinements to keep flow/declarations from collapsing.
call s:hi("typescriptRepeat",           s:orange,  s:bg, "NONE",        173, 233, "NONE")
call s:hi("typescriptConditional",      s:orange,  s:bg, "NONE",        173, 233, "NONE")
call s:hi("typescriptConditionalElse",  s:orange,  s:bg, "NONE",        173, 233, "NONE")
call s:hi("typescriptCase",             s:gold,    s:bg, "NONE",        179, 233, "NONE")
call s:hi("typescriptBlock",            s:gold,    s:bg, "NONE",        179, 233, "NONE")
call s:hi("typescriptBranch",           s:gold,    s:bg, "NONE",        179, 233, "NONE")
call s:hi("typescriptDefault",          s:gold,    s:bg, "NONE",        179, 233, "NONE")
call s:hi("typescriptVariable",         s:olive,   s:bg, "NONE",        107, 233, "NONE")
call s:hi("typescriptAliasKeyword",     s:olive,   s:bg, "NONE",        107, 233, "NONE")
call s:hi("typescriptInterfaceKeyword", s:olive,   s:bg, "NONE",        107, 233, "NONE")
call s:hi("typescriptCastKeyword",      s:olive,   s:bg, "NONE",        107, 233, "NONE")
call s:hi("typescriptPredefinedType",   s:sage,    s:bg, "NONE",        151, 233, "NONE")

" Python-specific refinements to separate flow from imports and branch control.
call s:hi("pythonConditional",          s:orange,  s:bg, "NONE",        173, 233, "NONE")
call s:hi("pythonRepeat",               s:orange,  s:bg, "NONE",        173, 233, "NONE")
call s:hi("pythonStatement",            s:gold,    s:bg, "NONE",        179, 233, "NONE")
call s:hi("pythonInclude",              s:olive,   s:bg, "NONE",        107, 233, "NONE")
call s:hi("pythonDecorator",            s:olive,   s:bg, "NONE",        107, 233, "NONE")
call s:hi("pythonException",            s:gold,    s:bg, "NONE",        179, 233, "NONE")

" HTML-backed groups used by Vim's markdown syntax.
call s:hi("htmlTag",        s:comment, s:bg,       "NONE",            243, 233, "NONE")
call s:hi("htmlTagName",    s:leaf,    s:bg,       "bold",            149, 233, "bold")
call s:hi("htmlLink",       s:orange,  s:bg,       "underline,bold",  173, 233, "underline,bold")
call s:hi("htmlBold",       s:fg,      s:bg,       "bold",            252, 233, "bold")
call s:hi("htmlItalic",     s:fg,      s:bg,       "italic",          252, 233, "italic")
call s:hi("htmlBoldItalic", s:fg,      s:bg,       "bold,italic",     252, 233, "bold,italic")
call s:hi("htmlStrike",     s:comment, s:bg,       "strikethrough",   243, 233, "strikethrough")
call s:hi("htmlH1",         s:gold,    s:bg,       "bold,underline",  179, 233, "bold,underline")
call s:hi("htmlH2",         s:leaf,    s:bg,       "bold",            149, 233, "bold")
call s:hi("htmlH3",         s:sage,    s:bg,       "bold",            151, 233, "bold")
call s:hi("htmlH4",         s:olive,   s:bg,       "bold",            107, 233, "bold")
call s:hi("htmlH5",         s:fg_soft, s:bg,       "NONE",            250, 233, "NONE")
call s:hi("htmlH6",         s:comment, s:bg,       "italic",          243, 233, "italic")

" Markdown readability tweaks.
call s:hi("markdownHeadingDelimiter",    s:orange,  s:bg, "bold",        173, 233, "bold")
call s:hi("markdownH1Delimiter",         s:orange,  s:bg, "bold",        173, 233, "bold")
call s:hi("markdownH2Delimiter",         s:orange,  s:bg, "bold",        173, 233, "bold")
call s:hi("markdownH3Delimiter",         s:orange,  s:bg, "bold",        173, 233, "bold")
call s:hi("markdownH4Delimiter",         s:orange,  s:bg, "NONE",        173, 233, "NONE")
call s:hi("markdownH5Delimiter",         s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownH6Delimiter",         s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownBlockquote",          s:sage,    s:bg, "italic",      151, 233, "italic")
call s:hi("markdownListMarker",          s:orange,  s:bg, "bold",        173, 233, "bold")
call s:hi("markdownOrderedListMarker",   s:orange,  s:bg, "bold",        173, 233, "bold")
call s:hi("markdownRule",                s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownCode",                s:leaf,    s:bg, "NONE",        149, 233, "NONE")
call s:hi("markdownCodeBlock",           s:sage,    s:bg, "NONE",        151, 233, "NONE")
call s:hi("markdownCodeDelimiter",       s:orange,  s:bg, "bold",        173, 233, "bold")
call s:hi("markdownLinkText",            s:orange,  s:bg, "underline,bold", 173, 233, "underline,bold")
call s:hi("markdownUrl",                 s:orange,  s:bg, "underline",   173, 233, "underline")
call s:hi("markdownUrlDelimiter",        s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownLinkDelimiter",       s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownLinkTextDelimiter",   s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownUrlTitle",            s:sage,    s:bg, "italic",      151, 233, "italic")
call s:hi("markdownUrlTitleDelimiter",   s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownId",                  s:orange,  s:bg, "NONE",        173, 233, "NONE")
call s:hi("markdownIdDeclaration",       s:orange,  s:bg, "bold",        173, 233, "bold")
call s:hi("markdownFootnote",            s:sage,    s:bg, "bold",        151, 233, "bold")
call s:hi("markdownFootnoteDefinition",  s:sage,    s:bg, "bold",        151, 233, "bold")
call s:hi("markdownBold",                s:fg,      s:bg, "bold",        252, 233, "bold")
call s:hi("markdownItalic",              s:fg,      s:bg, "italic",      252, 233, "italic")
call s:hi("markdownBoldItalic",          s:fg,      s:bg, "bold,italic", 252, 233, "bold,italic")
call s:hi("markdownBoldDelimiter",       s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownItalicDelimiter",     s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownBoldItalicDelimiter", s:comment, s:bg, "NONE",        243, 233, "NONE")
call s:hi("markdownStrike",              s:comment, s:bg, "strikethrough", 243, 233, "strikethrough")
call s:hi("markdownStrikeDelimiter",     s:comment, s:bg, "NONE",        243, 233, "NONE")

call s:link("Conditional", "Keyword")
call s:link("Repeat", "Keyword")
call s:link("Exception", "Keyword")
call s:link("SpecialKey", "NonText")
call s:link("Folded", "Comment")
call s:link("FoldColumn", "LineNr")
call s:link("TabLine", "StatusLineNC")
call s:link("TabLineFill", "StatusLineNC")
call s:link("TabLineSel", "StatusLine")
call s:link("WildMenu", "PmenuSel")
call s:link("QuickFixLine", "Search")
call s:link("qfLineNr", "LineNr")
