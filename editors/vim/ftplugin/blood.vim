" Blood language filetype plugin
if exists('b:did_ftplugin')
  finish
endif
let b:did_ftplugin = 1

setlocal commentstring=//\ %s
setlocal comments=:///\ ,://
setlocal shiftwidth=4
setlocal tabstop=4
setlocal softtabstop=4
setlocal expandtab
setlocal formatoptions-=t formatoptions+=croql
setlocal suffixesadd=.blood

let b:undo_ftplugin = 'setlocal commentstring< comments< shiftwidth< tabstop< softtabstop< expandtab< formatoptions< suffixesadd<'
