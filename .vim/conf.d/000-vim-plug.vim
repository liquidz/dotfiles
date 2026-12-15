let s:plug_path = expand('~/.vim/autoload/plug.vim')
if !filereadable(s:plug_path)
  execute printf('silent !curl -fLo %s --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim', s:plug_path)
endif
execute 'source ' . s:plug_path

" =============================================================================
" plugins
" =============================================================================
call plug#begin(expand('~/.vim/plugged'))

" common {{{
Plug 'jparise/vim-graphql'
Plug 'mracos/mermaid.vim'
Plug 'aklt/plantuml-syntax'
Plug 'tpope/vim-dispatch'
Plug 'ConradIrwin/vim-bracketed-paste'
Plug 'kana/vim-operator-user'
Plug 'kana/vim-textobj-user'
Plug 'seroqn/foldmaker.vim'
Plug 'thinca/vim-visualstar'
Plug 'tpope/vim-endwise'
Plug 'tpope/vim-repeat'
Plug 'tyru/open-browser.vim'
Plug 'tyru/open-browser-github.vim'
Plug 'liquidz/vim-file-to-file'
Plug 'osyo-manga/vim-anzu'
Plug 'kana/vim-textobj-line'
Plug 'lambdalisue/readablefold.vim'
Plug 'thinca/vim-qfreplace'
Plug 'yuki-yano/vim-operator-replace'
Plug 'cocopon/iceberg.vim'
Plug 'easymotion/vim-easymotion'
Plug 'previm/previm'
Plug 'iberianpig/tig-explorer.vim'
Plug 'osyo-manga/vim-brightest'
Plug 'junegunn/vim-easy-align'
Plug 't9md/vim-quickhl'
Plug 'thinca/vim-quickrun'
Plug 'powerman/vim-plugin-AnsiEsc'
Plug 'tyru/caw.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'tyru/columnskip.vim'
Plug 'inside/vim-search-pulse'
Plug 'jiangmiao/auto-pairs'
Plug 'luochen1990/rainbow'
Plug 'machakann/vim-sandwich'
Plug 'mattn/vim-sonictemplate'
Plug 'rickhowe/diffchar.vim'
Plug 'rickhowe/spotdiff.vim'
" }}}

" clojure {{{
Plug 'guns/vim-sexp'
Plug '~/src/github.com/liquidz/leelan/editor/vim'
" elin は denops を使うので無効
"Plug '~/src/github.com/liquidz/elin'
"Plug '~/src/github.com/liquidz/elin-coc-source'
"Plug '~/src/github.com/liquidz/elin-format'
" }}}

if has('nvim')
  Plug 'nvim-lua/plenary.nvim'
  Plug 'kevinhwang91/nvim-bqf'
  Plug 'sindrets/diffview.nvim'
  Plug 'ibhagwan/fzf-lua'
  Plug 'MunifTanjim/nui.nvim'
  Plug 'rcarriga/nvim-notify'
  " master は Neovim 0.12 に非対応なので main を使う (要 tree-sitter-cli)
  Plug 'nvim-treesitter/nvim-treesitter', {'branch': 'main', 'do': ':TSUpdate'}
  Plug 'nvim-treesitter/nvim-treesitter-context'
  Plug 'mfussenegger/nvim-treehopper'
  Plug 'klen/nvim-config-local'
  Plug 'nvimtools/hydra.nvim'
  Plug 'rbgrouleff/bclose.vim'
  Plug 'nvim-tree/nvim-web-devicons'
  Plug 'lewis6991/gitsigns.nvim'
  Plug 'stevearc/oil.nvim'
  Plug 'TaDaa/vimade'
  Plug 'b0o/incline.nvim'
  Plug 'folke/noice.nvim'

  " telescope {{{
  Plug 'nvim-telescope/telescope-ui-select.nvim'
  Plug 'nvim-telescope/telescope-fzf-native.nvim', {'do': 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release'}
  Plug 'nvim-telescope/telescope.nvim'
  " }}}

  " clojure {{{
  Plug 'gpanders/nvim-parinfer'
  Plug '~/src/github.com/liquidz/elin-telescope.nvim'
  Plug '~/src/github.com/liquidz/elin-nvim-notify'
  " }}}
else
  Plug 'thinca/vim-localrc'
  Plug 'kana/vim-submode'
  Plug 'airblade/vim-gitgutter'
  Plug 'junegunn/fzf'
  Plug 'junegunn/fzf.vim'

  " clojure {{{
  Plug 'eraserhd/parinfer-rust', {'do': 'cargo build --release'}
  " }}}
endif

call plug#end()

" =============================================================================
" settings
" =============================================================================

" vim-operator-replace {{{
map <Leader>r <Plug>(operator-replace)
" }}}

" iceberg.vim {{{
if has('termguicolors')
  set termguicolors
endif

if has('nvim')
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
endif

silent! colorscheme iceberg
highlight! link Visual DiffText
" }}}

" vim-easymotion {{{
let g:EasyMotion_keys='hklyuiopnm,qwertzxcvbasdgjf'
map e <Plug>(easymotion-prefix)
" }}}

" previm {{{
if has('unix')
  let g:previm_open_cmd = 'env DISPLAY=:0 xdg-open'
endif
if has('mac')
  " set empty to use open-browser.vim
  let g:previm_open_cmd = ''
endif

aug PrevimSettings
  au!
  au BufNewFile,BufRead *.{md,mdwn,mkd,mkdn,mark*} set filetype=markdown
aug END
" }}}

" tig-explorer.vim {{{
function! s:tig_grep() abort
  let reg_save = @@
  try
    normal! yiw
    let pattern = @@
    if empty(pattern)
      silent execute ':TigGrep'
    else
      call feedkeys(printf(':TigGrep %s', pattern), 'n')
    endif
  finally
    let @@ = reg_save
  endtry
endfunction

nnoremap <LocalLeader>gf <Cmd>TigOpenCurrentFile<CR>
" telescope / nvim-deck を使っていない場合のみ有効にする
"nnoremap <silent> <LocalLeader>gg :call <SID>tig_grep()<CR>
nnoremap <LocalLeader>gs <Cmd>TigStatus<CR>
nnoremap <LocalLeader>gb <Cmd>TigBlame<CR>
" }}}

" vim-brightest {{{
let g:brightest#highlight = { "group" : "BrightestUndercurl" }
" }}}

" vim-easy-align {{{
vmap <Enter> <Plug>(EasyAlign)
let g:easy_align_delimiters = { '>': { 'pattern': '->\|=>' } }
" }}}

" vim-quickhl {{{
nmap <LocalLeader>m <Plug>(quickhl-manual-this)
xmap <LocalLeader>m <Plug>(quickhl-manual-this)
nmap <LocalLeader>M <Plug>(quickhl-manual-reset)
xmap <LocalLeader>M <Plug>(quickhl-manual-reset)

let g:quickhl_manual_keywords = [
      \ 'TODO', 'FIXME',
      \ ]
" }}}

" vim-quickrun {{{
source ~/.vim/conf.d/before/vim-quickrun.vim
" }}}

" caw.vim {{{
nmap <LocalLeader>c <Plug>(caw:prefix)
xmap <LocalLeader>c <Plug>(caw:prefix)

aug MyCawSetting
  au!
  au FileType clojure let b:caw_oneline_comment = ';;'
aug END
" }}}

" coc.nvim {{{
source ~/.vim/conf.d/before/coc.vim
" }}}

" columnskip.vim {{{
nmap cj <Plug>(columnskip-j)
nmap ck <Plug>(columnskip-k)
" }}}

" vim-search-pulse {{{
let g:vim_search_pulse_mode = 'cursor_line'
let g:vim_search_pulse_disable_auto_mappings = 1

nmap n <Plug>(anzu-n)<Plug>Pulse
nmap N <Plug>(anzu-N)<Plug>Pulse
nmap * <Plug>(anzu-star)<Plug>Pulse
nmap # <Plug>(anzu-sharp)<Plug>Pulse
" }}}

" auto-pairs {{{
aug AutoPairFileType
  au Filetype clojure let b:AutoPairs = {'"': '"', '```': '```' }
  au Filetype scheme let b:AutoPairs = {'"': '"', '```': '```' }
aug END
" }}}

" rainbow {{{
let g:rainbow_active = 1
let g:rainbow_conf = {
  \ 'ctermfgs': ['darkmagenta', 'red', 'darkcyan', 'brown', 'darkgreen', 'darkred'],
  \ 'parentheses': ['start=/(/ end=/)/ fold', 'start=/\[/ end=/\]/ fold', 'start=/{/ end=/}/ fold'],
  \ 'separately': {'*': 0, 'clojure': {}}
  \ }
" }}}

" vim-sandwich {{{
let g:textobj_sandwich_no_default_key_mappings = 1
omap ii <Plug>(textobj-sandwich-auto-i)
xmap ii <Plug>(textobj-sandwich-auto-i)
omap aa <Plug>(textobj-sandwich-auto-a)
xmap aa <Plug>(textobj-sandwich-auto-a)
" }}}

" vim-sonictemplate {{{
let g:sonictemplate_vim_template_dir = '$HOME/.vim/template'

" conf.d/after/vim-sonictemplate.vim の denops を使わない版
function! s:select_sonictemplate() abort
  let candidates = sonictemplate#complete('', '', 0)
  if has('nvim')
    call luaeval('vim.ui.select(_A, {prompt = "Select"}, function(choice) if choice then vim.fn["sonictemplate#apply"](choice, "n") end end)', candidates)
  else
    call fzf#run(fzf#wrap({
          \ 'source': candidates,
          \ 'sink': {s -> sonictemplate#apply(s, 'n')},
          \ }))
  endif
endfunction

function! s:my_sonictemplate() abort
  let line = getline(line('.'))
  let input = trim(strpart(line, 0, col('.')))

  if empty(input)
    call s:select_sonictemplate()
  else
    call sonictemplate#postfix()
  endif
endfunction

nnoremap <silent> <LocalLeader>l <Cmd>call <SID>my_sonictemplate()<CR>
inoremap <silent> <LocalLeader>l <Cmd>call <SID>my_sonictemplate()<CR>
" }}}

" spotdiff.vim {{{
vmap <silent> <LocalLeader>d <Plug>(VDiffthis)
nmap <silent> <LocalLeader>D <Plug>(VDiffoff!)
" }}}

" vim-sexp {{{
let g:clojure_syntax_keywords = {
     \ 'clojureDefine': ['s/defn', 's/fn', 's/defschema', 's/defmethod', 's/defprotocol', 's/defrecord'],
     \ 'clojureSpecial': ['merr/let'],
     \ }

let g:sexp_filetypes = 'clojure,lisp'
let g:sexp_enable_insert_mode_mappings=0
let g:sexp_mappings = {
     \ 'sexp_indent': '',
     \ 'sexp_indent_top': '',
     \ 'sexp_put_before': '',
     \ 'sexp_put_after': '',
     \ }

function! s:sexp_init() abort
  " nnoremap <buffer> HH :lprevious<CR>
  " nnoremap <buffer> LL :lnext<CR>

  imap <silent><buffer> <C-h> <Plug>(sexp_insert_backspace)
  inoremap <buffer> >> ->
  inoremap <buffer> tpp tap>
  inoremap ** **<Left>

  "" vim-sexp
  nmap <silent><buffer> <LocalLeader>kk <Plug>(sexp_swap_list_backward)
  xmap <silent><buffer> <LocalLeader>kk <Plug>(sexp_swap_list_backward)
  nmap <silent><buffer> <LocalLeader>kj <Plug>(sexp_swap_list_forward)
  xmap <silent><buffer> <LocalLeader>kj <Plug>(sexp_swap_list_forward)
  nmap <silent><buffer> <LocalLeader>kh <Plug>(sexp_swap_element_backward)
  xmap <silent><buffer> <LocalLeader>kh <Plug>(sexp_swap_element_backward)
  nmap <silent><buffer> <LocalLeader>kl <Plug>(sexp_swap_element_forward)
  xmap <silent><buffer> <LocalLeader>kl <Plug>(sexp_swap_element_forward)
  nmap <silent><buffer> <Leader>l <Plug>(sexp_insert_at_list_tail)<CR>
  nmap <silent><buffer> <Leader>o <Plug>(sexp_insert_at_list_tail)<Right><CR>
endfunction

aug my_sexp_mapping
  au!
  au FileType clojure call s:sexp_init()
aug END
" }}}

if !has('nvim')
  " vim-gitgutter {{{
  nmap gj <Plug>(GitGutterNextHunk)
  nmap gk <Plug>(GitGutterPrevHunk)

  aug MyGitGutterSetting
    au!
    au BufWritePost * GitGutter
  aug END
  " }}}

  " vim-submode {{{
  source ~/.vim/conf.d/after/vim-submode.vim
  " }}}

  " fzf.vim {{{
  let g:elin#internal#select#selector = 'fzf'

  function! s:find_git_root()
    return system('git rev-parse --show-toplevel 2> /dev/null')[:-2]
  endfunction

  command! FzfProjectFiles execute 'Files' s:find_git_root()

  nnoremap <C-p> <Cmd>FzfProjectFiles<CR>
  nnoremap <C-b> <Cmd>Buffers<CR>
  nnoremap <Leader>fb <Cmd>Buffers<CR>
  nnoremap <Leader>fl <Cmd>Lines<CR>
  nnoremap <Leader>hh <Cmd>Commands<CR>
  nmap <buffer> <Nop>(disable_command_palette) <Plug>(iced_command_palette)
  nnoremap <Leader><Leader> <Cmd>History<CR>
  " }}}

  " parinfer-rust {{{
  let g:parinfer_mode = 'smart'
  "let g:parinfer_force_balance = v:true
  "let g:parinfer_logfile = '/tmp/parinfer.log'

  function! s:parinfer_toggle() abort
    if g:parinfer_mode ==# 'smart'
      let g:parinfer_mode = 'paren'
    else
      let g:parinfer_mode = 'smart'
    endif
    echo printf('Parinfer is "%s" mode now', g:parinfer_mode)
  endfunction

  command! ParinferToggle call <SID>parinfer_toggle()
  nnoremap <Leader>pt :<C-u>ParinferToggle<CR>
  " }}}
  finish
endif

" ---- 以下 neovim のみ ----

" nvim-parinfer {{{
let g:parinfer_mode = 'smart'
" }}}

" mfussenegger/nvim-treehopper {{{
omap <silent> m :<C-U>lua require('tsht').nodes()<CR>
xnoremap <silent> m :lua require('tsht').nodes()<CR>
" }}}

" telescope.nvim {{{
source ~/.vim/conf.d/after/telescope.lua
" }}}

lua << EOB
local function safe_setup(name, fn)
  local ok, err = pcall(fn)
  if not ok then
    vim.notify(string.format('[vim-plug] %s: %s', name, err), vim.log.levels.WARN)
  end
end

-- nvim-notify {{{
safe_setup('nvim-notify', function()
  require("notify").setup({
    background_colour = "#000000",
    render = "minimal",
    animate = false,
    stages = "static",
    top_down = false,
  })
end)
-- }}}

-- nvim-treesitter {{{
safe_setup('nvim-treesitter', function()
  -- インストール済みなら何もしない (非同期)
  require('nvim-treesitter').install { "clojure", "scheme", "vim", "vimdoc", "javascript", "typescript", "tsx", "lua", "markdown", "markdown_inline" }

  -- treesitter でハイライトする filetype (clojure は除外)
  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('MyTreesitterHighlight', { clear = true }),
    pattern = { "scheme", "vim", "javascript", "typescript", "typescriptreact", "lua", "markdown" },
    callback = function(args)
      pcall(vim.treesitter.start, args.buf)
    end,
  })

  -- https://github.com/neovim/neovim/pull/26347#issuecomment-1837508178
  vim.treesitter.start = (function(wrapped)
    return function(bufnr, lang)
      lang = lang or vim.fn.getbufvar(bufnr or '', '&filetype')
      if lang == 'help' then
        return
      end
      wrapped(bufnr, lang)
    end
  end)(vim.treesitter.start)
end)
-- }}}

-- nvim-treesitter-context {{{
safe_setup('nvim-treesitter-context', function()
  require'treesitter-context'.setup{
    enable = true,
    max_lines = 1,
  }
end)
-- }}}

-- nvim-config-local {{{
safe_setup('nvim-config-local', function()
  require('config-local').setup({
    config_files = { ".local.vimrc" },
    lookup_parents = true,
    silent = true,
  })
end)
-- }}}

-- hydra.nvim {{{
safe_setup('hydra.nvim', function()
  local Hydra = require("hydra")

  Hydra({
    name = "Window",
    mode = "n",
    body = "<C-w>",
    heads = {
      { "+",  "<C-w>5+" },
      { "-",  "<C-w>5-" },
      { "<",  "<C-w>5<lt>" },
      { ">",  "<C-w>5>" },
      { "q",  "<C-w>q", { exit = true, desc = "quit" } },
      { "<Esc>", nil, { exit = true } },
    },
  })
end)
-- }}}

-- nvim-web-devicons {{{
safe_setup('nvim-web-devicons', function()
  require('nvim-web-devicons').setup()
end)
-- }}}

-- gitsigns.nvim {{{
safe_setup('gitsigns.nvim', function()
  require('gitsigns').setup {
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns
      local function map(mode, l, r, opts)
        opts = opts or {}
        opts.buffer = bufnr
        vim.keymap.set(mode, l, r, opts)
      end

      map('n', 'gj', function()
        if vim.wo.diff then return 'gj' end
        vim.schedule(function() gs.next_hunk() end)
        return '<Ignore>'
      end, {expr = true})

      map('n', 'gk', function()
        if vim.wo.diff then return 'gk' end
        vim.schedule(function() gs.prev_hunk() end)
        return '<Ignore>'
      end, {expr = true})

      map('v', '<LocalLeader>gc', function() gs.stage_hunk {vim.fn.line('.'), vim.fn.line('v')} end)
      map('n', '<LocalLeader>gu', gs.undo_stage_hunk)
      map('n', '<LocalLeader>gp', gs.preview_hunk)
    end
  }
end)
-- }}}

-- oil.nvim {{{
safe_setup('oil.nvim', function()
  require('oil').setup({
    columns = {
      "icon",
      -- "size",
      "mtime",
    },
    keymaps = {
      ["<C-h>"] = "actions.parent",
    },
    view_options = {
      show_hidden = true,
    },
  })
end)
-- }}}

-- vimade {{{
safe_setup('vimade', function()
  require('vimade').setup({
    recipe = {'default', {animate = false}},
    fadelevel = 0.5,
  })
end)
-- }}}

-- incline.nvim {{{
safe_setup('incline.nvim', function()
  local devicons = require 'nvim-web-devicons'

  require('incline').setup({
    render = function(props)
      local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ':t')
      if filename == '' then
        filename = '[No Name]'
      end

      local ft = vim.api.nvim_get_option_value("filetype", { buf = props.buf })
      local ft_icon, ft_color = devicons.get_icon_color(filename)

      local function get_coc_diagnostic_label()
        local icons = { error = '', warn = '', info = '', hint = '' }
        local label = {}

        -- 現在のバッファの診断情報を取得
        local bufnr = vim.api.nvim_get_current_buf()
        local is_coc_initialized = (vim.g.coc_service_initialized or 0) == 1
        local diagnostics = is_coc_initialized and vim.fn.CocAction('diagnosticList') or {}

        -- 重要度別にカウント（現在のバッファのみ）
        local counts = { error = 0, warn = 0, info = 0, hint = 0 }

        for _, diagnostic in ipairs(diagnostics) do
          if diagnostic.bufnr == bufnr then
            local severity = diagnostic.severity:lower()
            if severity == 'warning' then
              severity = 'warn'
            elseif severity == 'information' then
              severity = 'info'
            end

            if counts[severity] then
              counts[severity] = counts[severity] + 1
            end
          end
        end

        -- ラベルを構築
        for severity, icon in pairs(icons) do
          if counts[severity] > 0 then
            table.insert(label, { icon .. ' ' .. counts[severity] .. ' ', group = 'DiagnosticSign' .. severity })
          end
        end

        if #label > 0 then
          table.insert(label, { '┊ ' })
        end

        return label
      end

      local function get_icon()
        if ft == 'clojure' and vim.fn.exists('*elin#status') == 1 then
          local status = vim.fn['elin#status']()
          if status == '' then
            return ft_icon or ''
          end
          return status
        end
        return ft_icon or ''
      end

      return {
        { get_coc_diagnostic_label() },
        { get_icon() .. ' ', guifg = ft_color, guibg = 'none' },
        { filename .. ' ', gui = vim.bo[props.buf].modified and 'bold,italic' or 'bold' },
      }
    end,
  })
end)
-- }}}

-- noice.nvim {{{
safe_setup('noice.nvim', function()
  package.preload["noice.view.backend.eol_echo"] = function()
    local VirtualText = require("noice.view.backend.virtualtext")
    local EolEcho = VirtualText:extend("EolEchoView")

    function EolEcho:init(opts)
      EolEcho.super.init(self, opts)
      self.timer = (vim.uv or vim.loop).new_timer()
    end

    function EolEcho:show()
      -- 組み込みは _messages[1] を描画するので、最新1件だけに絞ってから委譲
      local last = self._messages[#self._messages]
      if last then
        self._messages = { last }
      end
      EolEcho.super.show(self)

      self:clear() -- 溜めない
      self.timer:stop()
      self.timer:start(self._opts.timeout or 3000, 0, vim.schedule_wrap(function()
        self:hide()
      end))
    end

    return EolEcho
  end

  require("noice").setup({
    views = {
      -- Define a view that uses the backend above
      eol_echo = {
        backend = "eol_echo",
        format = { "{message}" }, -- Without this, the default format with level/title is used
        hl_group = "NoiceVirtualText",
        timeout = 3000, -- Milliseconds until it disappears
      },
    },
    routes = {
      {
        filter = {
          event = "msg_show",
          kind = "",
          find = "written",
        },
        opts = { skip = true },
      },
      {
        filter = {
          event = "msg_show",
          kind = "search_count",
        },
        opts = { skip = true },
      },
      {
        filter = { event = "msg_show", kind = "echomsg", max_height = 1 },
        view = "eol_echo",
      },
    },
    cmdline = {
      view = "cmdline",
    },
    commands = {
      history = {
        view = "split",
        opts = { enter = true, format = "details" },
        filter = {
          any = {
            { event = "notify" },
            { event = "msg_show" }, -- echo系メッセージ
          },
        },
      },
    },
  })
end)
-- }}}

-- leelan {{{
safe_setup('leelan', function()
  vim.keymap.set({ 'x', 'o' }, 'al', '<Plug>(leelan_textobj_list)')
  vim.keymap.set({ 'x', 'o' }, 'aF', '<Plug>(leelan_textobj_top_list)')

  vim.keymap.set('n', '<Leader>et', '<Plug>(leelan_op_eval)<Plug>(leelan_textobj_top_list)')
  vim.keymap.set('n', '<Leader>ee', '<Plug>(leelan_op_eval)<Plug>(leelan_textobj_list)')
  vim.keymap.set('n', '<Leader>ei', '<Plug>(leelan_op_eval)iw')
  vim.keymap.set('n', '<Leader>enr', '<Plug>(leelan_reload)')

  vim.keymap.set('n', '<Leader>eb', '<Plug>(leelan_eval_current_buffer)')
  vim.keymap.set('n', '<Leader>tt', '<Plug>(leelan_op_test)<Plug>(leelan_textobj_top_list)')

  vim.keymap.set('n', '<Leader>ss', '<Plug>(leelan_toggle_output_buffer)')
  vim.keymap.set('n', '<Leader>sl', '<Plug>(leelan_clear_output_buffer)')

  vim.keymap.set('n', '<C-]>', '<Plug>(leelan_jump_to_definition)')
end)
-- }}}
EOB
