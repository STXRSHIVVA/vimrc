" =========================
" Basics
" =========================
set number
set relativenumber
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent
set autoindent
set nowrap
set scrolloff=8
set incsearch
set ignorecase
set smartcase
syntax on
filetype plugin indent on

" =========================
" UI
" =========================
colorscheme desert
set fillchars=eob:\ 
highlight EndOfBuffer guifg=bg
highlight NonText guifg=bg

" =========================
" Compile & Run shortcuts
" =========================
nnoremap <leader>e :Ex<CR>
nnoremap <leader>v :Vex<CR>
nnoremap <F5> :w<CR>:!g++ -std=gnu++17 -Wall -O2 % -o %< && ./%<<CR>
nnoremap <F6> :w<CR>:!python3 %<CR>

" =========================
" Clipboard
" =========================
set clipboard=unnamedplus
set backspace=indent,eol,start
set cindent

" =========================
" Auto pairs
" =========================
inoremap ( ()<Left>
inoremap [ []<Left>
inoremap { {}<Left>
inoremap " ""<Left>
inoremap ' ''<Left>

" =========================
" PLUGINS (ONLY ONE BLOCK)
" =========================
call plug#begin('~/.vim/plugged')

Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'preservim/nerdtree'

call plug#end()

nnoremap <leader>n :NERDTreeToggle<CR>


" =========================
" coc.nvim settings
" =========================
set completeopt=menuone,noinsert,noselect

" TAB completion
inoremap <silent><expr> <TAB>
      \ pumvisible() ? "\<C-n>" :
      \ coc#refresh()

inoremap <silent><expr> <S-TAB>
      \ pumvisible() ? "\<C-p>" : "\<C-h>"

" Enter confirms completion
inoremap <silent><expr> <CR> pumvisible() ? "\<C-y>" : "\<CR>"

" Manual completion trigger
inoremap <silent><expr> <C-Space> coc#refresh()

" =========================
" UltiSnips settings
" =========================
let g:UltiSnipsExpandTrigger="<tab>"
let g:UltiSnipsJumpForwardTrigger="<tab>"
let g:UltiSnipsJumpBackwardTrigger="<s-tab>"

