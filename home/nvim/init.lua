vim.g.mapleader = " "

local set = vim.opt

-- options
set.number = true
set.relativenumber = true
set.cursorline = true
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

set.mouse = "a"
set.backspace = "indent,eol,start"
set.clipboard = "unnamedplus"

set.swapfile = false
set.backup = false
set.undofile = true

-- keymaps
local map = vim.keymap.set
map("n", "<leader>w", "<cmd>w<cr>")
map("n", "<leader>q", "<cmd>q<cr>")
map("n", "<leader>e", "<cmd>Explore<cr>")

-- autocmds
vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		vim.opt_local.formatoptions:remove({ "c", "r", "o" })
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "nix",
	callback = function()
		vim.opt_local.shiftwidth = 2
		vim.opt_local.tabstop = 2
		vim.opt_local.softtabstop = 2
	end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
	group = vim.api.nvim_create_augroup("last_loc", { clear = true }),
	callback = function(args)
		local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
		if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- ui
require("tokyonight").setup({
	style = "night",
	transparent = true,
	on_highlights = function(hl)
		hl.Normal = { bg = "none" }
		hl.NormalNC = { bg = "none" }
		hl.SignColumn = { bg = "none" }
		hl.EndOfBuffer = { bg = "none" }
	end,
})
vim.cmd.colorscheme("tokyonight")

require("bufferline").setup({})
require("nvim-web-devicons").setup({})
require("lualine").setup({ options = { theme = "tokyonight" } })
require("nvim-highlight-colors").setup({})
require("ibl").setup({
	indent = { char = "│" },
	scope = { enabled = false },
})
require("gitsigns").setup({
	signs = {
		add = { text = "+" },
		change = { text = "┃" },
		delete = { text = "_" },
		topdelete = { text = "‾" },
		changedelete = { text = "~" },
		untracked = { text = "┆" },
	},
})

-- editing
require("nvim-autopairs").setup({})

require("blink.cmp").setup({
	keymap = { preset = "enter" },
	sources = { default = { "lsp", "path", "snippets", "buffer" } },
})

-- lsp
vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
})

vim.lsp.config("lua_ls", {
	settings = { Lua = { diagnostics = { globals = { "vim", "hl" } } } },
})

vim.lsp.enable({
	"lua_ls",
	"nixd",
	"bashls",
	"clangd",
	"gopls",
	"qmlls",
	"basedpyright",
	"rust_analyzer",
	"ts_ls",
	"emmet_language_server",
})

-- format
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		nix = { "nixfmt" },
		go = { "gofmt" },
		c = { "clang-format" },
		cpp = { "clang-format" },
		python = { "ruff_format" },
		html = { "prettier" },
		css = { "prettier" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		rust = { "rustfmt", lsp_format = "fallback" },
	},
	formatters = {
		["clang-format"] = { prepend_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 4}" } },
		prettier = { prepend_args = { "--tab-width", "4" } },
		shfmt = { prepend_args = { "-i", "4" } },
	},
	format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
})
