" Basic settings
syntax on
filetype plugin indent on
set clipboard=unnamedplus
set nocompatible
set hidden
set wrap
set encoding=utf-8
set fileencoding=utf-8
let g:auto_save = 1
let g:auto_save_in_insert_mode = 0
let g:auto_save_silent = 1
set mouse=a

" Tab / indent / fold
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4
set autoindent
set smartindent
set foldmethod=manual
set foldlevel=99

" Performance
set updatetime=1000
set laststatus=2
set lazyredraw
set ttyfast

" UI
set showcmd
set showmode
set number
set relativenumber
set incsearch
set hlsearch
set scrolloff=8
set sidescrolloff=8
" set cursorline

set wildmenu
set wildmode=longest:full,full

if filereadable(expand("~/.vimrc.plug"))
    source ~/.vimrc.plug
endif

" Ignore compiled files
set wildignore=*.o,*~,*.pyc
if has("win16") || has("win32")
    set wildignore+=.git\*,.hg\*,.svn\*
else
    set wildignore+=*/.git/*,*/.hg/*,*/.svn/*,*/.DS_Store
endif

" set omnifunc=syntaxcomplete#Complete

let mapleader = ";"

colorscheme darcula

if has("patch-8.1.0360")
    set diffopt+=internal,algorithm:patience
endif

" --- FZF settings with bat preview ---
let $BAT_THEME='Dracula'
let $FZF_DEFAULT_OPTS='--color=16 --reverse --border'
" let g:fzf_preview_window = ['right:60%:wrap']
let g:fzf_preview_window = ['right:60%:wrap']
" let g:fzf_preview_window = ['right:50%:wrap', 'ctrl-/']

if executable('bat')
    let g:fzf_preview_command = 'bat -A --style=numbers --color=always --theme=Dracula --line-range :500 {}'
else
    let g:fzf_preview_command = 'cat {}'
endif

nnoremap <leader>rg :Rg<CR>
nnoremap <leader>f  :Files<CR>
nnoremap <leader>b  :Buffers<CR>
nnoremap <leader>gg :LazyGit<CR>
nnoremap <leader>vr :source ~/.vimrc<CR>

" --- NERDTree Configure ---
let NERDTreeDirArrows = 1
let NERDTreeMapKeys = 1
let g:nerdtree_vis_confirm_open = 0
let g:nerdtree_vis_confirm_delete = 0
let g:nerdtree_vis_confirm_copy = 0
let g:nerdtree_vis_confirm_move = 0
let g:nerdtree_vis_confirm_append_arglist = 0
let g:nerdtree_vis_confirm_set_arglist = 0
let g:NERDTreeHijackNetrw = 1
let g:NERDTreeLimitedSyntax = 1
let g:NERDTreeHighlightCursorline = 0

xnoremap <leader>n :call NERDTreeVisualSelection()<CR>
nnoremap <leader>n :NERDTreeFocus<CR>
nnoremap <leader>nm :NERDTreeMirror<CR>:NERDTreeFocus<CR>
nnoremap <leader>nt :NERDTreeToggle<CR>
nnoremap <leader>nf :NERDTreeFind<CR>
nnoremap <leader>nr :NERDTreeRefreshRoot<CR>

" --- Floaterm Configure ---
let g:floaterm_title         = 'terminal: $1/$2'
let g:floaterm_wintype       = 'float'
let g:floaterm_position      = 'center'
let g:floaterm_height 			 = 0.9
let g:floaterm_width 			 = 0.7
let g:floaterm_autoclose 		 = 1
let g:floaterm_autoinser 		 = 1

let g:floaterm_keymap_new = '<leader>ft'
let g:floaterm_keymap_toggle = '<leader>t'
let g:floaterm_keymap_prev = '<leader>fh'
let g:floaterm_keymap_next = '<leader>fl'

hi Floaterm guibg=black
hi FloatermBorder guibg=orange guifg=cyan
hi FloatermTitle guifg=red

" --- Claude Code Configure ---
let g:claude_code_position    = 'float'
let g:claude_code_float_height = 0.9
let g:claude_code_float_width  = 0.7
let g:claude_code_float_border = 'double'

" --- VIM Window ---
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap <leader>sv :vsplit<CR>
nnoremap <leader>sh :split<CR>
nnoremap <leader>sc :close<CR>
nnoremap <C-Up> :resize +2<CR>
nnoremap <C-Down> :resize -2<CR>
nnoremap <C-Left> :vertical resize -2<CR>
nnoremap <C-Right> :vertical resize +2<CR>

" --- VIM Tab ---
nnoremap <leader>tn :tabnext<CR>
nnoremap <leader>tp :tabprevious<CR>
nnoremap <leader>tt :tabnew<CR>
nnoremap <leader>td :tabclose<CR>
nnoremap <leader>tr :tabmove +1<CR>
nnoremap <leader>tl :tabmove -1<CR>

" Number jump
nnoremap <leader>1 1gt
nnoremap <leader>2 2gt
nnoremap <leader>3 3gt
nnoremap <leader>4 4gt
nnoremap <leader>5 5gt
nnoremap <leader>6 6gt
nnoremap <leader>7 7gt
nnoremap <leader>8 8gt
nnoremap <leader>9 9gt

nmap <leader>tb :TagbarToggle<CR>

" --- VIM Tag ---
let g:gutentags_enabled = 1
let g:gutentags_modules = ['ctags']
let g:gutentags_ctags_executable = 'ctags'
let g:gutentags_cache_dir = expand('/home/namdhay/.cache/tags/')
let g:gutentags_project_root = [
            \ '.hg',
            \ ]
let g:gutentags_add_default_project_roots = 1
let g:gutentags_ctags_extra_args = [
            \ '--exclude=.git',
            \ '--exclude=build',
            \ '--exclude=*.o',
            \ '--exclude=*.a',
            \ '--exclude=*.dtb',
            \ '--exclude=*.dtbo',
            \ ]

" --- VIM lightline ---
let g:lightline = {
            \ 'colorscheme': 'darcula',
            \ 'active': {
            \   'left': [ [ 'mode', 'paste' ],
            \             [ 'gitbranch', 'readonly', 'filename', 'modified' ] ]
            \ },
            \ 'component_function': {
            \   'gitbranch': 'FugitiveHead'
            \ },
            \ }

" --- VIM indentation ---
vnoremap < <gv
vnoremap > >gv

" --- Move lines up/down ---
set ttimeout
set ttimeoutlen=1

execute "set <M-j>=\ej"
execute "set <M-k>=\ek"

nnoremap <M-j> :move .+1<CR>==
nnoremap <M-k> :move .-2<CR>==

vnoremap <M-j> :move '>+1<CR>gv=gv
vnoremap <M-k> :move '<-2<CR>gv=gv

" --- Quick search and replace ---
nnoremap <leader>r :%s/\<<C-r><C-w>\>//g<Left><Left>
