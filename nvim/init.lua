require("config.lazy")

-- general vim settings

vim.opt.tabstop = 3
vim.opt.shiftwidth = 3
vim.opt.softtabstop = 3
vim.opt.number = true

-- color scheme

local theme = "sonokai"
theme = "ayu"
vim.cmd.colorscheme(theme)

-- load plugins

require("lazy").setup("plugins")


local cmp = require('cmp')
cmp.setup({
	sources = {
		{ name = 'nvim_lsp' },
	},
  mapping = cmp.mapping.preset.insert({
		['<C-Space>'] = cmp.mapping.complete(),
		['<CR>'] = cmp.mapping.confirm({ select = true }),
	}),
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config("*", {
    capabilities = capabilities,
})

vim.lsp.config("ols", {
	cmd = { "/home/rel/Repos/ols/ols" };
	filetypes = { "odin" };
	capabilities = capabilities;
	init_options = {
		collections = {
			{ name = "core", path = vim.fn.expand('/home/rel/Repos/Odin/core') },
			{ name = "shared", path = vim.fn.expand('/home/rel/Repos/Odin/shared') },
			{ name = "vendor", path = vim.fn.expand('/home/rel/Repos/Odin/vendor') },
		},
	};

})

vim.lsp.config("zls", {
	cmd = { "/usr/bin/zls" };
	filetypes = { "zig" };
})

vim.lsp.enable("zls")
vim.lsp.enable("ols")

