" ~/.vimrc

" ---------------------------------------------------------------------------
" Basics
" ---------------------------------------------------------------------------
set encoding=utf-8
filetype plugin indent on
syntax on

set backspace=indent,eol,start   " backspace over everything
set ruler
set showcmd
set laststatus=2
set visualbell
set showmatch
set wildmenu                     " menu for tab-completion on the : line
set ignorecase smartcase
set incsearch hlsearch           " search as you type, highlight matches
set shortmess-=S                 " show match count, e.g. [3/12]
set scrolloff=4                  " keep a few lines visible around the cursor
set splitbelow splitright
set clipboard=unnamed,unnamedplus " yank/paste via the system clipboard
set expandtab shiftwidth=2 softtabstop=2
set numberwidth=3
" set mouse=a
" set nowrap

" Persistent undo, kept in /tmp (cleared on reboot)
let &undodir = '/tmp/vim-undo-' . $USER
if !isdirectory(&undodir)
  call mkdir(&undodir, 'p', 0700)
endif
set undofile

let mapleader = ','

" Search colours: other matches dim, the current match bright.
" Set again whenever a colour scheme is loaded, since schemes reset them.
function! s:SearchColors() abort
  highlight Search    ctermfg=NONE ctermbg=239 cterm=NONE
  highlight IncSearch ctermfg=16   ctermbg=214 cterm=bold
  highlight CurSearch ctermfg=16   ctermbg=214 cterm=bold
endfunction
augroup search_colors
  autocmd!
  autocmd ColorScheme * call s:SearchColors()
augroup END
call s:SearchColors()

" ---------------------------------------------------------------------------
" Mappings
" ---------------------------------------------------------------------------
" F3 or Space-n toggles line numbers
"nnoremap <F3> :set invnumber<CR>
"inoremap <F3> <C-O>:set invnumber<CR>
nnoremap <Space>n :set invnumber<CR>

" In visual mode, ,y copies "/full/path/file:start-end" (e.g. for Claude Code)
xnoremap <Space>y :<C-u>let @+ = expand('%:p') . ':' . line("'<") . '-' . line("'>")<CR>


" j/k move by screen line on wrapped text; counts like 5j still use real lines
nnoremap <expr> j v:count ? 'j' : 'gj'
nnoremap <expr> k v:count ? 'k' : 'gk'

" ---------------------------------------------------------------------------
" Reopen files at the last cursor position
" ---------------------------------------------------------------------------
augroup restore_cursor
  autocmd!
  autocmd BufReadPost *
        \ if line("'\"") > 1 && line("'\"") <= line("$") && &filetype !~# 'commit'
        \ |   execute "normal! g`\""
        \ | endif
augroup END
