require("nvim-treesitter.configs").setup({
	ensure_installed = { "lua", "vimdoc", "javascript", "html", "typescript" }, -- Example: ensure Lua and other parsers are installed
	highlight = {
		enable = true,
		-- disable = { "lua" }, -- Example: disable highlighting for Lua if needed
	},
	indent = { enable = true },
	-- Other options like textobjects, playground, etc.
})

