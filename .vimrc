noremap j k
noremap k j
tnoremap <C-W><Left>  <C-W>h
tnoremap <C-W><Down>  <C-W>j
tnoremap <C-W><Up>    <C-W>k
tnoremap <C-W><Right> <C-W>l

" Turn on smart auto-indentation
set autoindent
set smartindent

" Indentation settings from https://gist.github.com/LunarLambda/4c444238fb364509b72cfb891979f1dd
set expandtab
set tabstop=4      " Optional, if you want files with tabs to look the same too.
set shiftwidth=4
set softtabstop=-1 " Use value of shiftwidth
set smarttab       " Always use shiftwidth


filetype plugin indent on
" Turn on auto-backup before editing
set backup
" Use ~/.backup as the backup directory
set backupdir=~/.backup
" Wrap long line at reasonable places (only affect 
" display, not content)
set wrap
set linebreak
" Make vim less like vi
set nocompatible

" uncomment to turn on line number
set number

set confirm

" uncomment the following to show ruler (line,colum position)
set ruler 

" some advanced options requested by students.  Use them only if
" you know what you are doing (I don't know what they do!)
" set hidden 
" set wildmenu 
" set showcmd 
" set hlsearch 
" set visualbell 
" set ignorecase 
" set smartcase

" The following should give 16 colors on old Windows machine
"set t_AB=?%p1%{8}%<%t%p1%{40}%+%e%p1%{92}%+%;%dm
"set t_AF=?%p1%{8}%<%t%p1%{30}%+%e%p1%{82}%+%;%dm
"set t_Co=16

" For students who are used to using the psvm/sout/sop abbreviation, you can
" uncomment the following.
"
abbr psvm public static void main(String[] args){<CR>}<esc>O
abbr sout System.out.println("");<esc>2hi
abbr sop System.out.print("");<esc>2hi

" The following line is recommended by vimtex
syntax enable

"" PLUGINS
" vim-rainbow
" let g:rainbow_active = 1

" For lightline
" set laststatus=2
" let g:lightline = { 'colorscheme': 'wombat' }

call plug#begin()

Plug 'lervag/vimtex'
let g:vimtex_view_general_viewer = 'okular'

Plug 'preservim/nerdcommenter'

Plug 'SirVer/ultisnips'

Plug 'honza/vim-snippets'

Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && yarn install' }

call plug#end()

