-- Bootstrap lazy.nvim 

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
     -- If lazy.nvim doesn't exist, clone from Github (pull from ya bootstraps twin)
     vim.fn.system({
          "git", 
          "clone",
          "--filter=blob:none",
          "https://github.com/folke/lazy.nvim.git",
          "--branch=stable",
          lazypath,
     })
end
vim.opt.rtp:prepend(lazypath)

-- Tell lazy to use SSH for git repos
vim.g.lazy_git_url = "git@github.com:%s.git"

-- disable netrw (default nvim file explorer)

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- Setup lazy with plugins
require("lazy").setup({
     -- plugins go here
     
     -- Kanagawa Color Scheme
{
     "rebelot/kanagawa.nvim",

     config = function()
          require('kanagawa').setup()vim.cmd('colorscheme kanagawa')
     end,

},
     -- nvim-tree File Explorer

{
     "nvim-tree/nvim-tree.lua",
     
     config = function()
          require ("nvim-tree").setup({
               --options
               hijack_cursor = true,

          })

     end,
},





     -- lualine

{
     "nvim-lualine/lualine.nvim",
     dependencies = { 'nvim-tree/nvim-web-devicons' },
     config = function()
          require('lualine').setup({
               options = {
                    theme = 'kanagawa',
               }
                    
          })

     end,

},




     -- Telescope (File Search)
{
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- for faster file search
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    
    },
},


     -- Treesitter
{ 'nvim-treesitter/nvim-treesitter',
   lazy = false,
   build = ':TSUpdate',
},         

     -- Mason (LSP installer)
{
     "mason-org/mason-lspconfig.nvim",
     opts = {},
     dependencies = {
          { "mason-org/mason.nvim", opts = {} },
          "neovim/nvim-lspconfig",
     },
},
     -- lspconfig
{
     "neovim/nvim-lspconfig",
     config = function()
          local lspconfig = require("lspconfig")

          --Golang
          vim.lsp.config('gopls', {})
          --TypeScript
          vim.lsp.config('ts_ls', {})
          --C/C++
          vim.lsp.config('clangd', {})
          --Lua
          vim.lsp.config('lua_ls', {})
          --Python
          vim.lsp.config('pyright', {})
          --JSON
          vim.lsp.config('jsonls', {})
          --Bash
          vim.lsp.config('bashls', {})

          -- Enable then all
          vim.lsp.enable({'gopls', 'ts_ls', 'clangd', 'lua_ls', 'pyright', 'jsonls', 'bashls'})
     end,

},
     
     -- nvim-cmp (code completion)
{
     "hrsh7th/nvim-cmp",
     event = "InsertEnter",
     dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },

    config = function()
          local cmp = require("cmp")
          local luasnip = require("luasnip")

          cmp.setup({
           snippet = {
             expand = function(args)
               luasnip.lsp_expand(args.body)
             end,
           },
           mapping = cmp.mapping.preset.insert({
             ["<C-k>"] = cmp.mapping.select_prev_item(),
             ["<C-j>"] = cmp.mapping.select_next_item(),
             ["<C-Space>"] = cmp.mapping.complete(),
             ["<C-e>"] = cmp.mapping.abort(),
             ["<CR>"] = cmp.mapping.confirm({ select = false }),
             ["<Tab>"] = cmp.mapping(function(fallback)
               if cmp.visible() then
                 cmp.select_next_item()
               elseif luasnip.expand_or_jumpable() then
                 luasnip.expand_or_jump()
               else
                 fallback()
               end
             end, { "i", "s" }),
           }),
           sources = cmp.config.sources({
             { name = "nvim_lsp" },
             { name = "luasnip" },
             { name = "buffer" },
             { name = "path" },
           }),
         })
       end,
},

{
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    priority = 1000,
    config = function()
        require("tiny-inline-diagnostic").setup()
        vim.diagnostic.config({ virtual_text = false }) -- Disable Neovim's default virtual text diagnostics
    end,
},
{
     'akinsho/toggleterm.nvim', version = "*", opts = {--[[ things you want to change go here]]},

    config = function()
          require("toggleterm").setup()
     end,
},

{
     "ahmedkhalf/project.nvim",
     config = function()
    require("project_nvim").setup() 
     require('telescope').load_extension('projects')

    end,


},



{
     "greggh/claude-code.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim", -- Required for git operations
  },
  config = function()
    require("claude-code").setup()
  end,
},




}) -- closing brackets for lazy.vim plugins
