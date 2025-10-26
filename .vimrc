" My vimrc, largely borrowed from an old co-worker
" s/o to Conan Huang

call plug#begin()

Plug 'scrooloose/nerdtree', { 'on':  'NERDTreeToggle' }
Plug 'rafi/awesome-vim-colorschemes'
Plug 'dense-analysis/ale'
Plug 'vimwiki/vimwiki'
Plug 'tpope/vim-fugitive'
Plug 'kblin/vim-fountain'

call plug#end()

nnoremap <C-n> :NERDTree<CR>

colorscheme molokai

set hlsearch
nnoremap <silent> <C-l> :nohl<CR>

set belloff=all
set sw=2
set ts=2
set expandtab
set autoindent
set nocompatible
filetype plugin on
set smartindent
set softtabstop=0
set number
set backspace=2
set incsearch
syntax on

set cursorline
hi CursorLine term=bold cterm=bold

" Speeds up redraw from cursorline and relative number issues
set lazyredraw

" -----------MENU----------
" Gives a menu in command
set wildmenu

" Sets up menu
set wildmode=list:longest,full

" -----------RELATIVE NUMBER TOGGLE----------
" Function and hotkey to toggle relativenumber
function! NumberToggle()
  if(&relativenumber==0)
    set relativenumber
  else
    set norelativenumber
  endif
endfunction
nnoremap <C-m> :call NumberToggle()<CR>
"
"command! -nargs=0 Sw w !sudo tee % > /dev/null

" --------TAB COMPLETION-------
" Tab completion
" will insert tab at beginning of line,
" will use completion if not at beginning
set wildmode=list:longest,list:full
function! InsertTabWrapper()
    let col = col('.') - 1
    if !col || getline('.')[col - 1] !~ '\k'
        return "\<tab>"
    else
        return "\<c-p>"
    endif
endfunction
inoremap <Tab> <c-r>=InsertTabWrapper()<cr>
inoremap <S-Tab> <c-n>
" . scan the current buffer, b scan other loaded buffers that are in the buffer list, u scan the unloaded buffers that
" are in the buffer list, w scan buffers from other windows, t tag completion
"set complete=.,b,u,w,t,]
set complete=.,b,u,w,t,]

" Keyword list
set complete+=k~/.vim/keywords.txt

" Remaps Enter to be Ctrl-Y when the autocomplete menu is open
inoremap <expr> <CR> pumvisible() ? "\<C-Y>" : "\<CR>"

" Use a line cursor within insert mode and a block cursor everywhere else.
"
" Reference chart of values:
"   Ps = 0  -> blinking block.
"   Ps = 1  -> blinking block (default).
"   Ps = 2  -> steady block.
"   Ps = 3  -> blinking underline.
"   Ps = 4  -> steady underline.
"   Ps = 5  -> blinking bar (xterm).
"   Ps = 6  -> steady bar (xterm).
"
" insert mode cursor
let &t_SI = "\e[5 q"

" normal mode cursor
let &t_EI = "\e[2 q"

" I don't really use vimwiki all that much any more, but leaving here for
" posterity

" --------VIMWIKI-------
let wiki_1 = {}
let wiki_1.path = '~/Documents/notes/'
let wiki_1.ext = 'md'
"let wiki_personal = {}
"let wiki_personal.path = '~/Documents/personal/'
"let wiki_personal.syntax = 'markdown'
"let wiki_personal.ext = 'md'
"let g:vimwiki_list = [wiki_1, wiki_personal]
let g:vimwiki_list = [wiki_1]
