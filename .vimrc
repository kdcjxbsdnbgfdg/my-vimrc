let g:netrw_banner = 0
let g:lsp_diagnostics_virtual_text_align = "after"
let g:lsp_diagnostics_virtual_text_prefix = "~ "
let g:lsp_diagnostics_virtual_text_wrap = "truncate"
let g:lsp_diagnostics_signs_enabled = 0
let g:lsp_document_highlight_enabled = 1
let g:lsp_semantic_enabled = 0
let g:lsp_semantic_delay = 0

set nu rnu
set tabstop=4 shiftwidth=4
set incsearch ignorecase
set autowriteall
set autoindent cindent
set undodir=$HOME/.vim/undodir undofile
set showcmd

"Can you believe that the plugins are where it says plug"
call plug#begin()
Plug 'mbbill/undotree'
Plug 'junegunn/vim-plug'
Plug 'sainnhe/everforest'
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
Plug 'vim-utils/vim-man'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
call plug#end()
colorscheme everforest
set background=dark
set ssop-=options ssop+=localoptions

au User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
func! s:on_lsp_buffer_enabled() abort
    nnoremap <buffer> K <plug>(lsp-hover)
    nnoremap <buffer> gd <plug>(lsp-definition)
    nnoremap <buffer> <silent> R :LspRename<cr>
endf

nnoremap <silent> U <cmd>UndotreeToggle<cr>

aug vimsession
    if filereadable('.vim_session') && argc() < 1
        au VimLeavePre * mks! .vim_session
        au VimEnter * so .vim_session
    endif
aug end

" for closing the autocomplete popup
inoremap <expr> <C-c> pumvisible() ? asyncomplete#close_popup() : "\<Esc>"

au FileType c call s:on_filetype_c()
func! s:on_filetype_c() abort
	setlocal omnifunc=lsp#complete complete=o
endf
