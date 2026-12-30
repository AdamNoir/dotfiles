set number
set relativenumber
set mouse=a
set cursorline
set tabstop=4
set shiftwidth=4
set expandtab
syntax on
call plug#begin()

" List your plugins here
Plug 'tpope/vim-sensible'
Plug 'morhetz/gruvbox'
Plug 'vim-airline/vim-airline'
Plug 'preservim/nerdtree'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
call plug#end()

" Aplicar Thema
set background=dark
if has('termguicolors')
  set termguicolors
endif
syntax enable
colorscheme gruvbox

" Atajo rápido: Ctrl+n para mostrar/ocultar el árbol
nnoremap <C-n> :NERDTreeToggle<CR>

" Mapeo de sugerencias ts
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ <SID>check_back_space() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! s:check_back_space() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction 
