call plug#begin()
Plug 'junegunn/vim-plug'
Plug 'mbbill/undotree'
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
Plug 'vim-utils/vim-man'
Plug 'timonv/vim-cargo'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'sainnhe/everforest'
Plug 'hdiniz/vim-gradle'
call plug#end()
colorscheme everforest
set background=dark
set ssop-=options ssop+=localoptions

" what is this for lol
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <cr>    pumvisible() ? asyncomplete#close_popup() : "\<Esc>"
" apparently for moving between files or something idk
"nnoremap <key> :ls<CR>:b<Space>

" lsp settings
let g:netrw_banner = 0 " idk what this one does lol
let g:lsp_diagnostics_highlights_enabled = 0
let g:lsp_diagnostics_virtual_text_align = "after"
let g:lsp_diagnostics_virtual_text_prefix = "~ "
let g:lsp_diagnostics_virtual_text_wrap = "truncate"
let g:lsp_diagnostics_signs_enabled = 0
let g:lsp_document_highlight_enabled = 0
let g:lsp_semantic_enabled = 0
let g:lsp_semantic_delay = 0

set nu rnu
set scl=no
set tabstop=4 shiftwidth=4
set incsearch ignorecase
set autowriteall
set autoindent cindent
set undodir=$HOME/.vim/undodir undofile
set showcmd

hi LspWarningVirtualText cterm = NONE

au User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
func! s:on_lsp_buffer_enabled() abort
    nnoremap <buffer> K <plug>(lsp-hover)
    nnoremap <buffer> gd <plug>(lsp-definition)
    nnoremap <buffer> <silent> R :LspRename<cr>
endf

aug vimsession
    if filereadable('.vim_session') && argc() < 1
        au VimLeavePre * mks! .vim_session
        au VimEnter * so .vim_session
    endif
aug end

au FileType c call s:on_filetype_c()
func! s:on_filetype_c() abort
	setlocal omnifunc=lsp#complete complete=o
endf
