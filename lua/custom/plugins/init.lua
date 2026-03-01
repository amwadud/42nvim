-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

return {
  {
    'stevearc/oil.nvim',
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {},
    -- Optional dependencies
    dependencies = { { 'nvim-mini/mini.icons', opts = {} } },
    -- dependencies = { 'nvim-tree/nvim-web-devicons' }, -- use if you prefer nvim-web-devicons
    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
  },
  {
    'jellydn/quick-code-runner.nvim',
    dependencies = { 'MunifTanjim/nui.nvim' },
    opts = {
      debug = true,
    },
    cmd = { 'QuickCodeRunner', 'QuickCodePad' },
    keys = {
      {
        '<leader>cr',
        ':QuickCodeRunner<CR>',
        desc = 'Quick Code Runner',
        mode = 'v',
      },
      {
        '<leader>cp',
        ':QuickCodePad<CR>',
        desc = 'Quick Code Pad',
      },
    },
  },
  {
    'rachartier/tiny-inline-diagnostic.nvim',
    event = 'VeryLazy',
    priority = 1000,
    config = function()
      require('tiny-inline-diagnostic').setup()
      vim.diagnostic.config { virtual_text = false } -- Disable Neovim's default virtual text diagnostics
    end,
  },
  {
    'mfussenegger/nvim-dap-python',
    dependencies = { 'mfussenegger/nvim-dap' },
    ft = 'python',
    config = function()
      -- Choose one of the following:
      -- 1) System Python with global debugpy:
      require('dap-python').setup 'python3'
      -- 2) Virtualenv Python with debugpy:
      -- require('dap-python').setup('/path/to/venv/bin/python')
      -- 3) uv-managed debugpy:
      -- require('dap-python').setup('uv')
      -- 4) Direct debugpy-adapter executable:
      -- require('dap-python').setup('debugpy-adapter')

      -- Optional: customize setup options
      -- require('dap-python').setup('python3', {
      --   include_configs = true,   -- add default launch configs
      --   console = 'integratedTerminal',
      --   pythonPath = nil,         -- auto-detect from VIRTUAL_ENV or venv folders
      -- })
    end,
  },
  {
    '2kabhishek/nerdy.nvim',
    dependencies = {
      'folke/snacks.nvim',
    },
    cmd = 'Nerdy',
    opts = {
      max_recents = 30, -- Configure recent icons limit
      copy_to_clipboard = false, -- Copy glyph to clipboard instead of inserting
      copy_register = '+', -- Register to use for copying (if `copy_to_clipboard` is true)
    },
    keys = {
      { '<leader>in', ':Nerdy list<CR>', desc = 'Browse nerd icons' },
      { '<leader>iN', ':Nerdy recents<CR>', desc = 'Browse recent nerd icons' },
    },
  },
  { 'CRAG666/code_runner.nvim', config = true },
  {
    -- themes.
    'aikhe/fleur.nvim',
  },
  {
    'sainnhe/gruvbox-material',
    config = function()
      -- Set the soft version of gruvbox-material
      vim.g.gruvbox_material_background = 'soft' -- Set the background to soft
      vim.cmd [[colorscheme gruvbox-material]] -- Apply the colorscheme
    end,
  },
  {
    'm4xshen/hardtime.nvim',
    lazy = false,
    dependencies = { 'MunifTanjim/nui.nvim' },
    opts = {},
  },
  {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
      bigfile = { enabled = true },
      dashboard = { enabled = true },
      explorer = { enabled = true },
      indent = { enabled = true },
      input = { enabled = true },
      picker = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      scope = { enabled = true },
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      words = { enabled = true },
    },
    keys = {
      { '<leader>z', function() Snacks.zen() end, desc = 'Toggle Zen Mode' },
    },
  },
  {
    'SuperBo/fugit2.nvim',
    build = false,
    opts = {
      width = 100,
    },
    dependencies = {
      'MunifTanjim/nui.nvim',
      'nvim-tree/nvim-web-devicons',
      'nvim-lua/plenary.nvim',
      {
        'chrisgrieser/nvim-tinygit', -- optional: for Github PR view
        dependencies = { 'stevearc/dressing.nvim' },
      },
    },
    cmd = { 'Fugit2', 'Fugit2Diff', 'Fugit2Graph' },
    keys = {
      { '<leader>F', mode = 'n', '<cmd>Fugit2<cr>' },
    },
  },
}
