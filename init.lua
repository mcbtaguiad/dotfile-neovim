-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git","clone","--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("plugins")

-- =========================
--        OPTIONS
-- =========================
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.o.sessionoptions = "buffers,curdir,tabpages,winsize,help,globals,localoptions"
vim.o.number = true
vim.o.mouse = 'a'
vim.o.showmode = false
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 500
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.inccommand = 'split'
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.confirm = true

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('n', '<C-h>', '<C-w><C-h>')
vim.keymap.set('n', '<C-l>', '<C-w><C-l>')
vim.keymap.set('n', '<C-j>', '<C-w><C-j>')
vim.keymap.set('n', '<C-k>', '<C-w><C-k>')

vim.keymap.set("n","<C-Up>","<cmd>resize +2<CR>")
vim.keymap.set("n","<C-Down>","<cmd>resize -2<CR>")
vim.keymap.set("n","<C-Left>","<cmd>vertical resize -2<CR>")
vim.keymap.set("n","<C-Right>","<cmd>vertical resize +2<CR>")

-- =========================
--        AUTOPAIRS
-- =========================
require("nvim-autopairs").setup({ check_ts = true })

local cmp = require('cmp')
local luasnip = require('luasnip')
local cmp_autopairs = require("nvim-autopairs.completion.cmp")
cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

require('luasnip.loaders.from_vscode').lazy_load()

cmp.setup({
  snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
      else fallback() end
    end, { 'i','s' }),
    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then luasnip.jump(-1)
      else fallback() end
    end, { 'i','s' }),
  }),
  sources = {
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  },
})

-- =========================
--        THEME
-- =========================
require("catppuccin").setup({
  flavour = "mocha",
  transparent_background = true,
  dim_inactive = { enabled = true },
  styles = {
    comments = { "italic" },
    functions = { "bold" },
  },
})
vim.cmd.colorscheme("catppuccin")

vim.cmd([[
hi Normal guibg=NONE ctermbg=NONE
hi NormalNC guibg=NONE ctermbg=NONE
hi SignColumn guibg=NONE ctermbg=NONE
hi VertSplit guibg=NONE ctermbg=NONE
hi StatusLine guibg=NONE ctermbg=NONE
hi LineNr guibg=NONE ctermbg=NONE
]])

-- =========================
--        TELESCOPE
-- =========================
local telescope = require("telescope")
local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")
local builtin = require("telescope.builtin")

telescope.setup({
  defaults = {
    mappings = {
      i = {
        ["<C-y>"] = function(buf)
          local entry = action_state.get_selected_entry()
          local path = entry.path or entry.filename
          vim.fn.setreg("+", path)
          vim.fn.setreg("", path)
          print("Yanked: " .. path)
          actions.close(buf)
        end,
      },
      n = {
        ["y"] = function(buf)
          local entry = action_state.get_selected_entry()
          local path = entry.path or entry.filename
          vim.fn.setreg("+", path)
          vim.fn.setreg("", path)
          print("Yanked: " .. path)
          actions.close(buf)
        end,
      },
    },
  },
})

telescope.load_extension('file_browser')

vim.keymap.set('n', '<Space>sf', builtin.find_files)
vim.keymap.set('n', '<Space>sg', builtin.live_grep)
vim.keymap.set('n', '<Space>sb', builtin.buffers)
vim.keymap.set('n', '<Space>sh', builtin.help_tags)
vim.keymap.set('n', '<leader>sr', builtin.resume)
vim.keymap.set('n', '<leader>s.', builtin.oldfiles)

vim.keymap.set('n', '<Space>fb', function()
  telescope.extensions.file_browser.file_browser({
    path = "%:p:h",
    hidden = true,
  })
end)

-- =========================
--        OIL
-- =========================
require("oil").setup({ default_file_explorer = false })
vim.keymap.set('n', '<Space>o', require("oil").open)

-- =========================
--        DIAGNOSTICS
-- =========================
vim.diagnostic.config({ virtual_text = false })
require("tiny-inline-diagnostic").setup({
  options = {
    show_source = "if_many",
    multilines = true,
    use_icons_from_diagnostic = true,
    break_line = { enabled = true, after = 40 },
  },
})

vim.keymap.set('n','[d',vim.diagnostic.goto_prev)
vim.keymap.set('n',']d',vim.diagnostic.goto_next)
vim.keymap.set('n','<leader>e',vim.diagnostic.open_float)
vim.keymap.set('n','<leader>q',vim.diagnostic.setloclist)

vim.lsp.inlay_hint.enable()

-- [[ LazyGit ]]
vim.keymap.set("n", "<leader>gg", ":LazyGit<CR>", { silent = true, desc = "Open LazyGit" })


-- =========================
--        LUALINE
-- =========================
require("lualine").setup({
  options = {
    theme = "catppuccin",
    globalstatus = true,
    section_separators = "",
    component_separators = "",
  },
})

-- =========================
--        BUFFERLINE
-- =========================
require("bufferline").setup({
  options = {
    mode = "buffers",
    diagnostics = "nvim_lsp",
    separator_style = "slant",
    always_show_bufferline = false,
  },
})

vim.keymap.set("n","<S-h>","<cmd>BufferLineCyclePrev<CR>")
vim.keymap.set("n","<S-l>","<cmd>BufferLineCycleNext<CR>")
vim.keymap.set("n","<leader>bd","<cmd>bdelete<CR>")

-- =========================
--        ALPHA
-- =========================
local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.val = {
" ",
"  ███╗   ██╗██╗██╗  ██╗",
"  ████╗  ██║██║╚██╗██╔╝",
"  ██╔██╗ ██║██║ ╚███╔╝ ",
"  ██║╚██╗██║██║ ██╔██╗ ",
"  ██║ ╚████║██║██╔╝ ██╗",
"  ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝",
" ",
}

dashboard.section.buttons.val = {
dashboard.button("e","  New file","<cmd>ene<CR>"),
dashboard.button("SPC sf","  Find file"),
dashboard.button("SPC sg","  Live grep"),
dashboard.button("SPC o","  File explorer"),
dashboard.button("SPC sl","  Restore session","<cmd>SessionManager load_last_session<CR>"),
dashboard.button("q","  Quit","<cmd>qa<CR>"),
}

dashboard.section.footer.val = "Minimal Neovim on Ubuntu 🐧"
alpha.setup(dashboard.opts)

-- =========================
--        AUTOSESSION
-- =========================
require("auto-session").setup({
  auto_session_enable_last_session = true,
  auto_save_enabled = true,
})

vim.keymap.set("n","<leader>qs","<cmd>AutoSession save<CR>")
vim.keymap.set("n","<leader>ql","<cmd>AutoSession restore<CR>")
vim.keymap.set("n","<leader>qd","<cmd>AutoSession delete<CR>")

-- =========================
--        LSP
-- =========================
require("mason").setup()
require("mason-lspconfig").setup({
  automatic_installation = false,
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()

local on_attach = function(_, bufnr)
  local opts = { buffer = bufnr }
  vim.keymap.set('n','gd',vim.lsp.buf.definition,opts)
  vim.keymap.set('n','gD',vim.lsp.buf.declaration,opts)
  vim.keymap.set('n','gr',vim.lsp.buf.references,opts)
  vim.keymap.set('n','gi',vim.lsp.buf.implementation,opts)
  vim.keymap.set('n','K',vim.lsp.buf.hover,opts)
  vim.keymap.set('n','<leader>rn',vim.lsp.buf.rename,opts)
  vim.keymap.set('n','<leader>ca',vim.lsp.buf.code_action,opts)
end

local servers = {
  "lua_ls",
  "ts_ls",   
  "gopls",
  "pyright",
  "bashls",
  "nil_ls",
}

for _, server in ipairs(servers) do
  vim.lsp.config(server, {
    on_attach = on_attach,
    capabilities = capabilities,
  })
  vim.lsp.enable(server)
end

-- =========================
--        LINT
-- =========================
local lint = require("lint")
lint.linters_by_ft = {
  javascript = { 'eslint' },
  typescript = { 'eslint' },
  javascriptreact = { 'eslint' },
  typescriptreact = { 'eslint' },
  python = { 'pylint' },
  go = { 'golangcilint' },
  sh = { 'shellcheck' },
}

local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })

vim.api.nvim_create_autocmd({ 'BufWritePost', 'InsertLeave' }, {
  group = lint_augroup,
  callback = function()
    if vim.bo.buftype == "" and vim.fn.expand("%") ~= "" then
      lint.try_lint()
    end
  end,
})

vim.keymap.set('n','<leader>l', function() lint.try_lint() end)