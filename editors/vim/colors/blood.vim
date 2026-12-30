" Vim color file — Blood (official blood-lang.org #dc1f3a palette)
" Maintainer: BloodGit / Blood contributors

set background=dark
hi clear
if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'blood'

" Helper: hi <group> gui/cterm colors
" Official blood-lang.org palette:
"   Primary Blood Red:  #dc1f3a (160)
"   Bright Crimson:     #ff4057 (203) / #f4475f (203) / #e8324c (197)
"   Rose / Soft Red:    #ff5e90 (204) / #ff93ae (211) / #ff9ab8 (211)
"   Blush / Cream:      #f1d5e3 (224) / #fff3ec (231)
"   Warm Amber:         #ffe6a3 (223)
"   Lilac / Plum:       #c5b0ce (182) / #544061 (59) / #2a1626 (235)
"   Crimson Surface:    #4c1f2e (52)  / #4b1a26 (52)
"   Ground:             #0a0a0a (232)
"   Elevated Surface:   #111012 (233) / #161418 (234)
"   Border / Rule:      #262626 (235)
"   Primary Ink:        #f2f2f2 (255)
"   Secondary Ink:      #a2a2a2 (247) / #8a8a8a (245)
"   Muted / Comments:   #686868 (242)

" ---------- UI Chrome ----------
hi Normal         guifg=#f2f2f2 guibg=#0a0a0a ctermfg=255 ctermbg=232 gui=NONE cterm=NONE
hi NormalNC       guifg=#f2f2f2 guibg=#0a0a0a ctermfg=255 ctermbg=232 gui=NONE cterm=NONE
hi NormalFloat    guifg=#f2f2f2 guibg=#111012 ctermfg=255 ctermbg=233 gui=NONE cterm=NONE
hi FloatBorder    guifg=#262626 guibg=#111012 ctermfg=235 ctermbg=233 gui=NONE cterm=NONE
hi FloatTitle     guifg=#ff4057 guibg=#111012 ctermfg=203 ctermbg=233 gui=bold cterm=bold

hi Cursor         guifg=#0a0a0a guibg=#dc1f3a ctermfg=232 ctermbg=160
hi lCursor        guifg=#0a0a0a guibg=#ff4057 ctermfg=232 ctermbg=203
hi CursorLine     guibg=#161418 ctermbg=234 gui=NONE cterm=NONE
hi CursorColumn   guibg=#161418 ctermbg=234 gui=NONE cterm=NONE
hi ColorColumn    guibg=#111012 ctermbg=233 gui=NONE cterm=NONE

hi Visual         guifg=NONE    guibg=#4c1f2e ctermfg=NONE ctermbg=52 gui=NONE cterm=NONE
hi VisualNOS      guifg=NONE    guibg=#4b1a26 ctermfg=NONE ctermbg=52 gui=NONE cterm=NONE

hi Search         guifg=#0a0a0a guibg=#ffe6a3 ctermfg=232 ctermbg=223 gui=NONE cterm=NONE
hi IncSearch      guifg=#fff3ec guibg=#dc1f3a ctermfg=231 ctermbg=160 gui=bold cterm=bold
hi CurSearch      guifg=#fff3ec guibg=#ff4057 ctermfg=231 ctermbg=203 gui=bold cterm=bold
hi MatchParen     guifg=#fff3ec guibg=#4c1f2e ctermfg=231 ctermbg=52  gui=bold cterm=bold

hi LineNr         guifg=#686868 guibg=#0a0a0a ctermfg=242 ctermbg=232 gui=NONE cterm=NONE
hi CursorLineNr   guifg=#ff4057 guibg=#161418 ctermfg=203 ctermbg=234 gui=bold cterm=bold
hi SignColumn     guifg=#686868 guibg=#0a0a0a ctermfg=242 ctermbg=232 gui=NONE cterm=NONE
hi Folded         guifg=#a2a2a2 guibg=#161418 ctermfg=247 ctermbg=234 gui=italic cterm=NONE
hi FoldColumn     guifg=#686868 guibg=#0a0a0a ctermfg=242 ctermbg=232 gui=NONE cterm=NONE

hi StatusLine     guifg=#f2f2f2 guibg=#161418 ctermfg=255 ctermbg=234 gui=bold cterm=bold
hi StatusLineNC   guifg=#8a8a8a guibg=#111012 ctermfg=245 ctermbg=233 gui=NONE cterm=NONE
hi TabLine        guifg=#8a8a8a guibg=#111012 ctermfg=245 ctermbg=233 gui=NONE cterm=NONE
hi TabLineFill    guifg=#686868 guibg=#0a0a0a ctermfg=242 ctermbg=232 gui=NONE cterm=NONE
hi TabLineSel     guifg=#fff3ec guibg=#4c1f2e ctermfg=231 ctermbg=52  gui=bold cterm=bold

hi Pmenu          guifg=#f2f2f2 guibg=#111012 ctermfg=255 ctermbg=233 gui=NONE cterm=NONE
hi PmenuSel       guifg=#fff3ec guibg=#4c1f2e ctermfg=231 ctermbg=52  gui=bold cterm=bold
hi PmenuSbar      guibg=#161418 ctermbg=234
hi PmenuThumb     guibg=#dc1f3a ctermbg=160

hi VertSplit      guifg=#262626 guibg=#0a0a0a ctermfg=235 ctermbg=232 gui=NONE cterm=NONE
hi WinSeparator   guifg=#262626 guibg=#0a0a0a ctermfg=235 ctermbg=232 gui=NONE cterm=NONE
hi EndOfBuffer    guifg=#262626 guibg=#0a0a0a ctermfg=235 ctermbg=232 gui=NONE cterm=NONE
hi NonText        guifg=#262626 ctermfg=235 gui=NONE cterm=NONE
hi Whitespace     guifg=#262626 ctermfg=235 gui=NONE cterm=NONE
hi SpecialKey     guifg=#544061 ctermfg=59  gui=NONE cterm=NONE

hi Title          guifg=#ff4057 ctermfg=203 gui=bold cterm=bold
hi Directory      guifg=#c5b0ce ctermfg=182 gui=bold cterm=bold
hi MoreMsg        guifg=#ff93ae ctermfg=211 gui=bold cterm=bold
hi ModeMsg        guifg=#f2f2f2 ctermfg=255 gui=bold cterm=bold
hi Question       guifg=#ffe6a3 ctermfg=223 gui=bold cterm=bold
hi WildMenu       guifg=#fff3ec guibg=#dc1f3a ctermfg=231 ctermbg=160 gui=bold cterm=bold
hi Conceal        guifg=#686868 ctermfg=242

" ---------- Diffs ----------
hi DiffAdd        guifg=#f2f2f2 guibg=#13261d ctermfg=255 ctermbg=22  gui=NONE cterm=NONE
hi DiffDelete     guifg=#ff93ae guibg=#3b101b ctermfg=211 ctermbg=52  gui=NONE cterm=NONE
hi DiffChange     guifg=#f2f2f2 guibg=#2a1626 ctermfg=255 ctermbg=235 gui=NONE cterm=NONE
hi DiffText       guifg=#fff3ec guibg=#544061 ctermfg=231 ctermbg=59  gui=bold cterm=bold

" ---------- Spelling ----------
hi SpellBad       guisp=#dc1f3a gui=undercurl ctermfg=203 cterm=underline
hi SpellCap       guisp=#ffe6a3 gui=undercurl ctermfg=223 cterm=underline
hi SpellRare      guisp=#c5b0ce gui=undercurl ctermfg=182 cterm=underline
hi SpellLocal     guisp=#ff93ae gui=undercurl ctermfg=211 cterm=underline

" ---------- Standard Syntax Groups ----------
hi Comment        guifg=#686868 ctermfg=242 gui=italic cterm=NONE
hi SpecialComment guifg=#8a8a8a ctermfg=245 gui=italic cterm=NONE
hi Todo           guifg=#0a0a0a guibg=#ffe6a3 ctermfg=232 ctermbg=223 gui=bold cterm=bold

hi Constant       guifg=#ff5e90 ctermfg=204 gui=NONE cterm=NONE
hi String         guifg=#ff93ae ctermfg=211 gui=NONE cterm=NONE
hi Character      guifg=#f1d5e3 ctermfg=224 gui=NONE cterm=NONE
hi Number         guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
hi Float          guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
hi Boolean        guifg=#f4475f ctermfg=203 gui=bold cterm=bold

hi Identifier     guifg=#f2f2f2 ctermfg=255 gui=NONE cterm=NONE
hi Function       guifg=#fff3ec ctermfg=231 gui=NONE cterm=NONE

hi Statement      guifg=#dc1f3a ctermfg=160 gui=bold cterm=bold
hi Conditional    guifg=#ff4057 ctermfg=203 gui=bold cterm=bold
hi Repeat         guifg=#ff4057 ctermfg=203 gui=bold cterm=bold
hi Label          guifg=#e8324c ctermfg=197 gui=NONE cterm=NONE
hi Operator       guifg=#a2a2a2 ctermfg=247 gui=NONE cterm=NONE
hi Keyword        guifg=#dc1f3a ctermfg=160 gui=bold cterm=bold
hi Exception      guifg=#ff4057 ctermfg=203 gui=bold cterm=bold

hi PreProc        guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
hi Include        guifg=#dc1f3a ctermfg=160 gui=NONE cterm=NONE
hi Define         guifg=#e8324c ctermfg=197 gui=NONE cterm=NONE
hi Macro          guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
hi PreCondit      guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE

hi Type           guifg=#c5b0ce ctermfg=182 gui=NONE cterm=NONE
hi StorageClass   guifg=#e8324c ctermfg=197 gui=bold cterm=bold
hi Structure      guifg=#dc1f3a ctermfg=160 gui=bold cterm=bold
hi Typedef        guifg=#c5b0ce ctermfg=182 gui=NONE cterm=NONE

hi Special        guifg=#ff5e90 ctermfg=204 gui=NONE cterm=NONE
hi SpecialChar    guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
hi Tag            guifg=#ff4057 ctermfg=203 gui=NONE cterm=NONE
hi Delimiter      guifg=#8a8a8a ctermfg=245 gui=NONE cterm=NONE
hi Debug          guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE

hi Underlined     guifg=#ff9ab8 ctermfg=211 gui=underline cterm=underline
hi Ignore         guifg=#262626 ctermfg=235
hi Error          guifg=#fff3ec guibg=#dc1f3a ctermfg=231 ctermbg=160 gui=bold cterm=bold
hi ErrorMsg       guifg=#ff4057 guibg=#0a0a0a ctermfg=203 ctermbg=232 gui=bold cterm=bold
hi WarningMsg     guifg=#ffe6a3 guibg=#0a0a0a ctermfg=223 ctermbg=232 gui=bold cterm=bold

" ---------- Neovim Treesitter & LSP Diagnostics ----------
if has('nvim')
  hi! link @comment                  Comment
  hi! link @comment.doc              SpecialComment
  hi! link @comment.documentation    SpecialComment

  hi @keyword                        guifg=#dc1f3a ctermfg=160 gui=bold cterm=bold
  hi @keyword.control                guifg=#ff4057 ctermfg=203 gui=bold cterm=bold
  hi @keyword.conditional            guifg=#ff4057 ctermfg=203 gui=bold cterm=bold
  hi @keyword.repeat                 guifg=#ff4057 ctermfg=203 gui=bold cterm=bold
  hi @keyword.return                 guifg=#ff4057 ctermfg=203 gui=bold cterm=bold
  hi @keyword.exception              guifg=#ff4057 ctermfg=203 gui=bold cterm=bold
  hi @keyword.function               guifg=#dc1f3a ctermfg=160 gui=bold cterm=bold
  hi @keyword.storage                guifg=#dc1f3a ctermfg=160 gui=bold cterm=bold
  hi @keyword.modifier               guifg=#e8324c ctermfg=197 gui=bold cterm=bold
  hi @keyword.type                   guifg=#dc1f3a ctermfg=160 gui=bold cterm=bold
  hi @keyword.operator               guifg=#e8324c ctermfg=197 gui=NONE cterm=NONE

  hi @string                         guifg=#ff93ae ctermfg=211 gui=NONE cterm=NONE
  hi @string.escape                  guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
  hi @string.special                 guifg=#ff5e90 ctermfg=204 gui=NONE cterm=NONE
  hi @string.special.symbol          guifg=#ff5e90 ctermfg=204 gui=NONE cterm=NONE
  hi @character                      guifg=#f1d5e3 ctermfg=224 gui=NONE cterm=NONE

  hi @function                       guifg=#fff3ec ctermfg=231 gui=NONE cterm=NONE
  hi @function.call                  guifg=#fff3ec ctermfg=231 gui=NONE cterm=NONE
  hi @function.method                guifg=#fff3ec ctermfg=231 gui=NONE cterm=NONE
  hi @function.builtin               guifg=#f1d5e3 ctermfg=224 gui=NONE cterm=NONE

  hi @type                           guifg=#c5b0ce ctermfg=182 gui=NONE cterm=NONE
  hi @type.builtin                   guifg=#c5b0ce ctermfg=182 gui=italic cterm=NONE
  hi @constructor                    guifg=#ff9ab8 ctermfg=211 gui=NONE cterm=NONE
  hi @variant                        guifg=#ff9ab8 ctermfg=211 gui=NONE cterm=NONE

  hi @attribute                      guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
  hi @number                         guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
  hi @number.float                   guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
  hi @boolean                        guifg=#f4475f ctermfg=203 gui=bold cterm=bold
  hi @constant                       guifg=#ff5e90 ctermfg=204 gui=NONE cterm=NONE
  hi @constant.builtin               guifg=#f4475f ctermfg=203 gui=NONE cterm=NONE

  hi @variable                       guifg=#f2f2f2 ctermfg=255 gui=NONE cterm=NONE
  hi @variable.builtin               guifg=#ff9ab8 ctermfg=211 gui=italic cterm=NONE
  hi @variable.special               guifg=#ff9ab8 ctermfg=211 gui=italic cterm=NONE
  hi @variable.parameter             guifg=#f1d5e3 ctermfg=224 gui=NONE cterm=NONE
  hi @variable.member                guifg=#f2f2f2 ctermfg=255 gui=NONE cterm=NONE
  hi @property                       guifg=#f2f2f2 ctermfg=255 gui=NONE cterm=NONE

  hi @module                         guifg=#c5b0ce ctermfg=182 gui=NONE cterm=NONE
  hi @namespace                      guifg=#c5b0ce ctermfg=182 gui=NONE cterm=NONE
  hi @operator                       guifg=#a2a2a2 ctermfg=247 gui=NONE cterm=NONE
  hi @punctuation.bracket            guifg=#a2a2a2 ctermfg=247 gui=NONE cterm=NONE
  hi @punctuation.delimiter          guifg=#8a8a8a ctermfg=245 gui=NONE cterm=NONE
  hi @punctuation.special            guifg=#ff5e90 ctermfg=204 gui=NONE cterm=NONE

  " LSP Diagnostics
  hi DiagnosticError                 guifg=#ff4057 ctermfg=203 gui=NONE cterm=NONE
  hi DiagnosticWarn                  guifg=#ffe6a3 ctermfg=223 gui=NONE cterm=NONE
  hi DiagnosticInfo                  guifg=#c5b0ce ctermfg=182 gui=NONE cterm=NONE
  hi DiagnosticHint                  guifg=#8a8a8a ctermfg=245 gui=NONE cterm=NONE

  hi DiagnosticUnderlineError        guisp=#dc1f3a gui=undercurl cterm=underline
  hi DiagnosticUnderlineWarn         guisp=#ffe6a3 gui=undercurl cterm=underline
  hi DiagnosticUnderlineInfo         guisp=#c5b0ce gui=undercurl cterm=underline
  hi DiagnosticUnderlineHint         guisp=#8a8a8a gui=undercurl cterm=underline

  hi DiagnosticVirtualTextError      guifg=#ff4057 guibg=#260d14 ctermfg=203 ctermbg=52
  hi DiagnosticVirtualTextWarn       guifg=#ffe6a3 guibg=#211c10 ctermfg=223 ctermbg=234
  hi DiagnosticVirtualTextInfo       guifg=#c5b0ce guibg=#1c1622 ctermfg=182 ctermbg=234
  hi DiagnosticVirtualTextHint       guifg=#8a8a8a guibg=#161418 ctermfg=245 ctermbg=234

  hi! link DiagnosticSignError       DiagnosticError
  hi! link DiagnosticSignWarn        DiagnosticWarn
  hi! link DiagnosticSignInfo        DiagnosticInfo
  hi! link DiagnosticSignHint        DiagnosticHint

  " Terminal palette
  let g:terminal_color_0  = '#0a0a0a'
  let g:terminal_color_1  = '#dc1f3a'
  let g:terminal_color_2  = '#34d399'
  let g:terminal_color_3  = '#ffe6a3'
  let g:terminal_color_4  = '#c5b0ce'
  let g:terminal_color_5  = '#ff5e90'
  let g:terminal_color_6  = '#f1d5e3'
  let g:terminal_color_7  = '#f2f2f2'
  let g:terminal_color_8  = '#686868'
  let g:terminal_color_9  = '#ff4057'
  let g:terminal_color_10 = '#6ee7b7'
  let g:terminal_color_11 = '#fff3ec'
  let g:terminal_color_12 = '#c5b0ce'
  let g:terminal_color_13 = '#ff93ae'
  let g:terminal_color_14 = '#ff9ab8'
  let g:terminal_color_15 = '#ffffff'
endif
