vim.g.mapleader = " "

local set = vim.opt

-- options --
set.number = true
set.relativenumber = true
set.cursorline = true
vim.opt.cursorlineopt = "number"
set.signcolumn = "yes"
set.scrolloff = 8
set.wrap = false
set.laststatus = 2
set.termguicolors = true
set.background = "dark"
set.fillchars:append({ eob = " " })
set.shiftwidth = 4
set.tabstop = 4
set.softtabstop = 4
set.expandtab = true
set.autoindent = true
set.smartindent = true
set.smarttab = true
set.ignorecase = true
set.smartcase = true
set.incsearch = true
set.backspace = "indent,eol,start"
set.clipboard = "unnamedplus"
set.swapfile = false
set.backup = false
set.undofile = true

-- keymaps --
local map = vim.keymap.set
map("n", "<leader>w", "<cmd>w<cr>")
map("n", "<leader>q", "<cmd>q<cr>")
map("n", "<leader>e", "<cmd>Explore<cr>")

-- autocmds --
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "bash", "c", "go", "python", "rust", "nix", "lua", "html", "css", "astro" },
    callback = function()
        vim.treesitter.start()
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "nix", "c", "cpp" },
    callback = function()
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

-- ui --
require('github-theme').setup({
    options = {
        transparent = true,
    },
})
vim.cmd.colorscheme("github_dark_tritanopia")
vim.api.nvim_set_hl(0, "CursorLineNr", {
    fg = "#79c0ff",
    bold = true,
})

require("lualine").setup({ options = { theme = "auto" } })
require("nvim-web-devicons").setup({})
require('gitsigns').setup({
    signs = {
        add          = { text = '+' },
        change       = { text = '┃' },
        delete       = { text = '_' },
        topdelete    = { text = '‾' },
        changedelete = { text = '~' },
        untracked    = { text = '┆' },
    },
})
require("nvim-highlight-colors").setup({})

-- editing --
require("nvim-autopairs").setup({})
require("nvim-ts-autotag").setup({})
require("blink.cmp").setup({
    keymap = { preset = "enter" },
    sources = { default = { "lsp", "path", "snippets", "buffer" } },
})

-- lsp --
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = false,
})
vim.lsp.config("lua_ls", {
    settings = { Lua = { diagnostics = { globals = { "vim", "hl", "Snacks" } } } },
})
vim.lsp.config("astro", {
    cmd = function(dispatchers, config)
        return vim.lsp.rpc.start({ "astro-ls", "--stdio" }, dispatchers, {
            cwd = config.cmd_cwd,
            env = { NODE_PATH = config.root_dir .. "/node_modules" },
        })
    end,
    init_options = {
        typescript = {},
    },
})
vim.lsp.enable({
    "lua_ls",
    "nixd",
    "bashls",
    "clangd",
    "gopls",
    "basedpyright",
    "rust_analyzer",
    "astro",
    "ts_ls",
    "emmet_language_server",
    "qmlls"
})

-- format --
require("conform").setup({
    formatters_by_ft = {
        nix = { "nixfmt" },
        lua = { "stylua" },
        c = { "clang_format" },
        cpp = { "clang_format" },
        go = { "gofmt" },
    },
    formatters = {
        prettier = {
            prepend_args = { "--tab-width", "4" },
        },
    },
    format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
    },
})
