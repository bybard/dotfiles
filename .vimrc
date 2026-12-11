" --- 1. Restore Right-Click Paste ---
" Disable Vim's mouse capture so Windows Terminal handles right-click pasting
set mouse=

" --- 2. Relative Line Numbers ---
set number          " Shows actual line number on the cursor's current line
set relativenumber  " Shows relative line numbers on all other lines

" --- 3. Gruvbox Theme ---
syntax on
set background=dark

" Enable 24-bit truecolor (recommended for Windows Terminal)
if has('termguicolors')
  set termguicolors
endif

colorscheme gruvbox

set belloff=all
