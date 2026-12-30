" Vim syntax file
" Language: Blood (0.0.19)
" Maintainer: BloodGit / Blood contributors
" Reference: blood/editors/textmate/blood.tmLanguage.json

if exists('b:current_syntax')
  finish
endif

let s:cpo_save = &cpo
set cpo&vim

syn case match

" Operators (placed early so comments, floats, and .Variants take precedence)
syn match bloodOperator '->\|=>\|==\|!=\|<=\|>=\|<<=\|>>=\|<<\|>>\|&&\|||\|??\|\.\.=\|\.\.\.\|\.\.\|[+\-*/%&|^]=\|[+\-*/%&|^!~=<>.?]'

" Storage types and modifiers
syn keyword bloodStorageType fn nextgroup=bloodFuncName skipwhite
syn keyword bloodStorageType struct enum trait impl service layer bundle type test prop namespace
syn keyword bloodModifier pub priv mut move view linear shareable extern default dyn

" Control flow, contracts, effects, and literals
syn keyword bloodConditional if else match
syn keyword bloodRepeat loop while for in
syn keyword bloodControl continue return break try catch defer errdefer provide
syn keyword bloodKeyword let const requires ensures needs fails where from is assert fail quote
syn keyword bloodBoolean true false
syn keyword bloodSelf self
syn keyword bloodSelfType Self

" Function definitions and calls
syn match bloodFuncName contained '\<[a-z_][A-Za-z0-9_]*\>'
syn match bloodFuncCall '\<[a-z_][A-Za-z0-9_]*\>\%(\s*(\)\@='

" Contextual concurrency keywords (not after `.`, `#`, or `$`)
syn match bloodConcurrency '\%([.#$]\)\@<!\<scope\>\%(\s*\%({\|(\s*max_concurrency\s*=\)\)\@='
syn match bloodConcurrency '\%([.#$]\)\@<!\<with_timeout\>\%(\s*(\)\@='
syn match bloodConcurrency '\%([.#$]\)\@<!\<\%(fork\|all\|race_ok\|race\)\>\%(\s*{\)\@='

" Types, scalar primitives, and .Variant shorthand
syn match bloodScalarType '\.\@<!\<\%(bool\|str\|u8\|u16\|u32\|u64\|i8\|i16\|i32\|i64\|f16\|f32\|f64\)\>'
syn match bloodScalarType '\<\%(simd\|buf\)\>\%(\s*<\)\@='
syn match bloodType '\<[A-Z][A-Za-z0-9_]*\>'
syn match bloodVariant '\.[A-Z][A-Za-z0-9_]*\>'

" Raw identifiers (r#fn, r#test, r#requires) — plain identifiers, not keywords
syn match bloodRawIdent '\<r#[A-Za-z_][A-Za-z0-9_]*'

" Numbers (decimal, float, hex, octal, binary + width suffixes)
syn match bloodNumber '\<\d\%([\d_]*\d\)\=\%([ui]\%(8\|16\|32\|64\)\)\=\>'
syn match bloodFloat '\<\d\%([\d_]*\d\)\=[eE][+-]\=\d\%([\d_]*\d\)\=\>'
syn match bloodFloat '\<\d\%([\d_]*\d\)\=\.\d\%([\d_]*\d\)\=\%([eE][+-]\=\d\%([\d_]*\d\)\=\)\=\>'
syn match bloodFloat '\<\d\%([\d_]*\d\)\=\%(\.\d\%([\d_]*\d\)\=\)\=\%([eE][+-]\=\d\%([\d_]*\d\)\=\)\=_\=f\%(32\|64\)\>'
syn match bloodNumber '\<0[bB][01]\%([01_]*[01]\)\=\%([ui]\%(8\|16\|32\|64\)\)\=\>'
syn match bloodNumber '\<0[oO][0-7]\%([0-7_]*[0-7]\)\=\%([ui]\%(8\|16\|32\|64\)\)\=\>'
syn match bloodNumber '\<0[xX]\x\%([\x_]*\x\)\=\%([ui]\%(8\|16\|32\|64\)\)\=\>'

" String escapes and interpolation / quote holes
syn match bloodEscape contained '\\\%(["'\\nrt0]\|x\x\{2}\|u{+\=\x\+}\)'
syn match bloodEscapeDollar contained '\$\$'
syn match bloodInterpName '\$[A-Za-z_][A-Za-z0-9_]*'
syn match bloodInterpHole '\$([A-Za-z_][A-Za-z0-9_]*)'
syn region bloodInterpBrace contained start='{' end='}' contains=TOP,bloodInterpBrace
syn region bloodInterpExpr matchgroup=bloodInterpDelim start='\${' end='}' contains=TOP,bloodInterpBrace

" Character literals
syn match bloodChar "'\%(\\\%(["'\\nrt0]\|x\x\{2}\|u{+\=\x\+}\)\|[^\\'\n\r]\)'"

" Strings: normal, byte/C, line-aligned block, and raw (verbatim)
syn region bloodString start='"' skip='\\.' end='"' contains=bloodEscape,bloodEscapeDollar,bloodInterpExpr,bloodInterpHole,bloodInterpName,@Spell keepend
syn region bloodByteString matchgroup=bloodStringPrefix start='\<[bc]"\%(""\)\@!' skip='\\.' end='"' contains=bloodEscape keepend
syn region bloodBlockString start='\%(\w\)\@<!"""[ \t]*$' end='^[ \t]*"""\%("\)\@!' contains=bloodEscape,bloodEscapeDollar,bloodInterpExpr,bloodInterpHole,bloodInterpName,@Spell keepend
syn region bloodRawString matchgroup=bloodStringPrefix start='\<r\z(#*\)"' end='"\z1' keepend

" Attributes and pins (@derive, @budget, @inline, @overflow, @#...)
syn match bloodAttribute '@#\=[A-Za-z_][A-Za-z0-9_]*\%(\.[A-Za-z_][A-Za-z0-9_]*\)*' nextgroup=bloodAttrArgs
syn region bloodAttrArgs contained start='(' end=')' contains=bloodRawString,bloodString,bloodNumber,bloodFloat,bloodRawIdent,bloodBoolean,bloodScalarType,bloodType,bloodVariant,bloodComment,bloodDocComment,bloodAttrArgs

" Comments (Blood supports // and /// only; /* */ is refused)
syn keyword bloodTodo contained TODO FIXME NOTE HACK XXX SAFETY
syn match bloodComment '//.*$' contains=bloodTodo,@Spell
syn match bloodDocComment '///.*$' contains=bloodTodo,@Spell
syn match bloodShebang '\%1l^#!.*$' contains=@Spell

" Highlight links
hi def link bloodShebang      Comment
hi def link bloodComment      Comment
hi def link bloodDocComment   SpecialComment
hi def link bloodTodo         Todo

hi def link bloodAttribute    PreProc
hi def link bloodStringPrefix StorageClass
hi def link bloodRawString    String
hi def link bloodBlockString  String
hi def link bloodByteString   String
hi def link bloodString       String
hi def link bloodChar         Character
hi def link bloodEscape       SpecialChar
hi def link bloodEscapeDollar SpecialChar
hi def link bloodInterpName   Special
hi def link bloodInterpHole   Special
hi def link bloodInterpDelim  Delimiter

hi def link bloodRawIdent     Identifier
hi def link bloodStorageType  Structure
hi def link bloodModifier     StorageClass
hi def link bloodConditional  Conditional
hi def link bloodRepeat       Repeat
hi def link bloodControl      Keyword
hi def link bloodConcurrency  Keyword
hi def link bloodKeyword      Statement
hi def link bloodBoolean      Boolean
hi def link bloodSelf         Constant
hi def link bloodSelfType     Type

hi def link bloodNumber       Number
hi def link bloodFloat        Float
hi def link bloodScalarType   Type
hi def link bloodType         Type
hi def link bloodVariant      Constant
hi def link bloodFuncCall     Function
hi def link bloodFuncName     Function
hi def link bloodOperator     Operator

syn sync minlines=250

let b:current_syntax = 'blood'

let &cpo = s:cpo_save
unlet s:cpo_save
