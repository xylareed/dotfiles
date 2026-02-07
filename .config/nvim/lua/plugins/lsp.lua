return {
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {},
		dependencies = {
			{
			  "mason-org/mason.nvim", opts = {
				  PATH = "append"
			  },
			},
			"neovim/nvim-lspconfig",
		},
	},
	{ "j-hui/fidget.nvim" , opts = {} },
	{ "hrsh7th/cmp-nvim-lsp", lazy = true },
	{ "hrsh7th/cmp-path", lazy = true },
	{ 'numToStr/Comment.nvim', },
  	{
  	  "hrsh7th/nvim-cmp",
  	  name = "nvim-cmp",
  	  event = "VeryLazy",
  	  config = function()
  	    require("config.nvim-cmp")
  	  end,
  	},
	{
      -- WhichKey helps you remember your Neovim keymaps,
      -- by showing available keybindings in a popup as you type.
      'folke/which-key.nvim',
      opts = {
        preset = 'helix', --'modern', --"classic", --
        sort = { 'order', 'group', 'manual', 'mod' },
      },
    },
}
