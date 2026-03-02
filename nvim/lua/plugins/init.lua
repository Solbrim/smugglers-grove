return {
	{
		"nvim-treesitter/nvim-treesitter",
	},
	{
		"tree-sitter-grammars/tree-sitter-markdown",
	},
	{
		"sainnhe/sonokai",
		lazy = false,
		priority = 1000,
		config = function()
        -- Optionally configure and load the colorscheme
        -- directly inside the plugin declaration.
        vim.g.sonokai_enable_italic = true
      end
	},
	{
			"Luxed/ayu-vim",
			lazy = false,
			priority = 1001,	
	},
	{
		"hrsh7th/nvim-cmp",
	},
	{
		"hrsh7th/cmp-nvim-lsp",
	},
}

