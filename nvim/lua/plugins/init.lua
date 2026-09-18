return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
      { "<C-f>", mode = { "i" }, function() require("flash").jump() end, desc = "Flash insert mode"},
    },
  },
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    keys = {
      { "<leader><space>", function() Snacks.picker.smart({ cwd = vim.fn.getcwd() }) end, desc = "Smart Find Files" },
      { "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
      { "<C-g>", function() Snacks.picker.grep() end, desc = "Grep" },
      { "<leader>;", function() Snacks.picker.command_history() end, desc = "Command History" },
      { "<leader>gf", function() Snacks.picker.git_diff() end, desc = "Git Diff (Hunks)" },
      { "<leader>cf", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
      { "<leader>.", function() Snacks.picker.recent() end, desc = "Recent" },
      { '<leader>s/', function() Snacks.picker.search_history() end, desc = "Search History" },
    },
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
      bigfile = { enabled = true },
      dashboard = { enabled = true },
      explorer = { enabled = false, hidden = true },
      indent = { enabled = false },
      input = { enabled = true },
      picker = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true, hidden = true },
      scope = { enabled = true },
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      words = { enabled = true },
      image = { enabled = true }
    },
  },
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = { "lua-language-server", "typescript-language-server" },
    }
  },
  { 'nvim-mini/mini.files', version = '*' },
  {
      "tpope/vim-rails",
      lazy = false
  },
  {
    "kylechui/nvim-surround",
    version = "^3.0.0",
    event = "VeryLazy",
    config = function()
        require("nvim-surround").setup({
        })
    end
  },
  {
    "sindrets/diffview.nvim",
    dependencies = {
      'nvim-lua/plenary.nvim', -- Required dependency
      'nvim-tree/nvim-web-devicons', -- Optional, for file icons
    },
    cmd = {
      'DiffviewOpen',
      'DiffviewClose',
      'DiffviewToggleFiles',
      'DiffviewFocusFiles',
      'DiffviewRefresh',
      'DiffviewFileHistory',
    },
  },
  {
    'MagicDuck/grug-far.nvim',
    -- Note (lazy loading): grug-far.lua defers all it's requires so it's lazy by default
    -- additional lazy config to defer loading is not really needed...
    keys = { 
      { "<leader>sr", "<cmd>GrugFar<cr>", desc = "Find & Replace (grug-far)" },
      { "<leader>sg", function() 
         require("grug-far").open({ engine = "astgrep" })
        end, desc = "Find & Replace with sg (grug-far)"
      },
    },
    config = function()
      -- optional setup call to override plugin options
      -- alternatively you can set options with vim.g.grug_far = { ... }
      require('grug-far').setup({
          engine = "ripgrep"
      });
    end
  }
}

