" Move current line
nnoremap <A-Up> :m .-2<CR>==
nnoremap <A-Down> :m .+1<CR>==

" Move selected lines
vnoremap <A-Up> :m '<-2<CR>gv=gv
vnoremap <A-Down> :m '>+1<CR>gv=gv

" Copy entire file to system clipboard
nnoremap <leader>a :%w !xclip -selection clipboard<CR>

" Copy selected text to system clipboard
vnoremap <leader>y :w !xclip -selection clipboard<CR>

" Paste from system clipboard
nnoremap <leader>p :r !xclip -selection clipboard -o<CR>
