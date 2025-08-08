vim.o.signcolumn = "yes"
vim.api.nvim_set_hl(0, "Signcolumn", {link="Normal"})

vim.keymap.set('n', '<leader>of', vim.lsp.buf.format)
vim.keymap.set('n', "<leader>r", vim.lsp.buf.rename)

local lsp = require('lsp-zero')

lsp.setup()

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	update_in_insert = true,
	underline = true,
	severity_sort = false,
	float = true,
})

local lspconfig_defaults = require('lspconfig').util.default_config
lspconfig_defaults.capabilities = vim.tbl_deep_extend(
	'force',
	lspconfig_defaults.capabilities,
	require('cmp_nvim_lsp').default_capabilities()
)

require"lspconfig".pyright.setup{}
require"lspconfig".gopls.setup{}

local cmp = require('cmp')

vim.api.nvim_set_hl(0, "CmpNormal", {link = "Normal"})
vim.api.nvim_set_hl(0, "CmpSecondary", {link = "Conceal"})

cmp.setup {
	window = {
		completion = {
			-- border = "rounded",
			border = {"┌", "─", "┐", "│", "┘", "─", "└", "│"},
            -- border = { "┎", "─", "┒", "┃", "┚", "─", "┖", "┃"},
			-- border = { "┏", "─", "┓", "┃", "┛", "─", "┗", "┃" },
			winhighlight = "Normal:CmpNormal,FloatBorder:CmpSecondary",
		},
		documentation = {
			--	border = "rounded",
			 border = {"┌", "─", "┐", "│", "┘", "─", "└", "│"},
			--border = {   "┎", "─", "┒", "┃", "┚", "─", "┖", "┃"},
			-- border = { "┏", "─", "┓", "┃", "┛", "─", "┗", "┃" },
            winhighlight = "Normal:CmpNormal,FloatBorder:CmpSecondary",
		}
	},
	sources = {
		{ name = 'nvim_lsp' },
	},
	mapping = cmp.mapping.preset.insert {
		-- `Enter` key to confirm completion
		['<CR>'] = cmp.mapping.confirm({select = false}),
		['<Down>'] = cmp.mapping.select_next_item({behavior = cmp.SelectBehavior.Insert}),
		['<Up>'] = cmp.mapping.select_prev_item({behavior = cmp.SelectBehavior.Insert}),

		-- Ctrl+Space to trigger completion menu
		['<C-Space>'] = cmp.mapping.complete(),

		-- Scroll up and down in the completion documentation
		['<C-u>'] = cmp.mapping.scroll_docs(-4),
		['<C-d>'] = cmp.mapping.scroll_docs(4),
	},
	snippet = {
		expand = function(args)
			vim.snippet.expand(args.body)
		end,
	},
}
