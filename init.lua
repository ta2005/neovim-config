-- ========================================================
-- OPTIONS
-- ========================================================
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = false
vim.o.number = true
vim.o.relativenumber = true
vim.opt.laststatus = 1
vim.opt.path:append("**")
vim.opt.exrc = true
vim.opt.virtualedit="block"
vim.opt.undolevels = 10000
vim.opt.updatetime = 200

-- vim.opt.guicursor="a:blinkon1"
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.matchparen_disable_cursor_hl = 1
vim.g.netrw_list_hide = "\\(^\\|\\s\\s\\)\\zs\\.\\S\\+"
vim.g.netrw_banner = 0

vim.opt.wrap = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.mouse = "h"
vim.opt.mousefocus = false
vim.opt.mousehide = false
vim.opt.showmode = false
vim.opt.inccommand = "split"
vim.opt.undodir = os.getenv("HOME") .. "/.local/state/nvim/undodir"
vim.opt.undofile = true
vim.opt.backup=true
vim.opt.backupdir=os.getenv("HOME") .. "/.local/state/nvim/backup//"
vim.opt.autowrite=true
vim.opt.smoothscroll=true
vim.opt.foldmethod="marker"

-- ========================================================
-- KEYMAPS
-- ========================================================
vim.keymap.set('n', '&', ":&&<CR>")
vim.keymap.set({'n','x'}, 'gj','j')
vim.keymap.set({'n','x'}, 'gk','k')
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "0", "g0", { silent = true })
vim.keymap.set({ "n", "x" }, "g0", "0", { silent = true })
vim.keymap.set({ "n", "x" }, "$", "g$", { silent = true })
vim.keymap.set({ "n", "x" }, "g$", "$", { silent = true })
vim.keymap.set('n', '<leader>f', vim.cmd.Ex)
vim.keymap.set('n', '<leader>/', '/\\v')
vim.keymap.set('v', '<leader>/', '/\\v')
vim.keymap.set('n', '<leader>r', "<cmd>update<CR><cmd>make<CR>")
vim.keymap.set('n', '<leader>x', "<cmd>update %<CR><cmd>!chmod +x %<CR>", { silent = true })
vim.keymap.set("n", "<leader>s", [[:s/\<<C-r><C-w>\>//gI<Left><Left><Left>]])
vim.keymap.set('n', '<Esc>', ":noh<CR>", { silent = true })
vim.keymap.set('n', '<leader>y', ":%y+<CR>", { silent = true })
vim.keymap.set('x', '<leader>y', '"+y', { silent = true })
vim.keymap.set('n', '<leader>p', '"+p', { silent = true })
vim.keymap.set('x', '<leader>p', '"_d"+P', { silent = true })
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
vim.keymap.set("x", "<", "<gv")
vim.keymap.set("x", ">", ">gv")

-- fzf.vim keymaps
vim.keymap.set('n', '<leader>pf', ':Files<CR>', { desc = 'Find Files' })
vim.keymap.set('n', '<leader>pb', ':Buffers<CR>', { desc = 'Find Buffers' })
vim.keymap.set('n', '<leader>pg', ':Rg<CR>', { desc = 'Live Grep via Ripgrep' })

-- ========================================================
-- PLUGINS
-- ========================================================
vim.pack.add({
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/navarasu/onedark.nvim",
    -- "difftool",
    -- "/usr/share/vim/vimfiles/plugin/fzf.vim"
    "https://github.com/rafamadriz/friendly-snippets",
    "https://github.com/nvim-mini/mini.snippets",
    "https://github.com/junegunn/fzf.vim"
})

require('onedark').setup {
    style = 'darker'
}
require('onedark').load()
require('lualine').setup()
local gen_loader = require('mini.snippets').gen_loader
require('mini.snippets').setup({
 snippets = {
    gen_loader.from_lang({
      lang_patterns = {
        cs = { 'csharp/**/*.json' },
      },
    }),
    },
  })

vim.lsp.enable({
    "jdtls", "lua_ls", "html",
    "emmet_language_server", "cssls","clangd",
    "gopls","ty"
})


vim.diagnostic.config({
    virtual_text = true, -- show inline error messages

    signs = true,        -- show symbols in sign column underline = true,    --

    update_in_insert = false,
    severity_sort = true,

    float = { border = "rounded", source = "always" -- show the LSP source in float

},
})



vim.lsp.config['ocamllsp'] = {
    cmd = { 'ocamllsp' },
    filetypes = { 'ocaml',

    'ocaml.interface', 'ocaml.menhir', 'ocaml.ocamllex', 'dune', 'reason' },

    root_markers = { { 'dune-project', 'dune-workspace' }, { "*.opam", "esy.json",

    "package.json" }, '.git' },
    settings = {},
}

vim.lsp.enable 'ocamllsp'

vim.env.FZF_DEFAULT_COMMAND = 'fd --type f --strip-cwd-prefix'
