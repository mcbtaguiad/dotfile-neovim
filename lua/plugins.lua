require("lazy").setup({
  { "nvim-lua/plenary.nvim" },

  -- Telescope
  { "nvim-telescope/telescope.nvim", dependencies = { "plenary.nvim" } },
  { "nvim-telescope/telescope-file-browser.nvim" },

  -- File explorer
  { "stevearc/oil.nvim" },

  -- Theme
  { "catppuccin/nvim", name = "catppuccin" },

  -- LSP
  { "neovim/nvim-lspconfig" },
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },

  -- Autocomplete
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "L3MON4D3/LuaSnip" },
  { "saadparwaiz1/cmp_luasnip" },
  { "rafamadriz/friendly-snippets" },
  { "windwp/nvim-autopairs" },

  -- Lint
  { "mfussenegger/nvim-lint" },

  -- UI
  { "nvim-tree/nvim-web-devicons" },
  { "nvim-lualine/lualine.nvim" },
  { "akinsho/bufferline.nvim" },

  -- Greeter & session
  { "goolord/alpha-nvim" },
  { "rmagatti/auto-session" },

  -- Diagnostics
  { "rachartier/tiny-inline-diagnostic.nvim" },

  -- Lazygit
  { "kdheepak/lazygit.nvim" },
})