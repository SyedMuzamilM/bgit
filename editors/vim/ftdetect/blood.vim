" Blood language filetype detection
augroup blood_ftdetect
  autocmd!
  autocmd BufRead,BufNewFile *.blood setfiletype blood
augroup END
