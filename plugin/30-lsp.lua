vim.pack.add({
    G.gh('neovim/nvim-lspconfig'),
    G.gh('mason-org/mason.nvim'),
    G.gh('mason-org/mason-lspconfig.nvim'),
    G.gh('WhoIsSethDaniel/mason-tool-installer.nvim'),
})

require('mason').setup({
    ui = {
        border = 'single',
        icons = {
            package_installed = '*',
            package_pending = '+',
            package_uninstalled = '-',
        },
    },
})

require('mason-lspconfig').setup({ automatic_enable = false })

require('mason-tool-installer').setup({
    ensure_installed = {
        'lua_ls',
        'stylua',
        'pyrefly',
        'ruff',
        'bashls',
        'shellcheck',
        'shellharden',
        'shfmt',
        'biome',
        'prettier',
        'tombi',
    },
})

vim.lsp.enable({ 'lua_ls', 'pyrefly', 'bashls', 'qmlls' })

G.map('n', '<leader>vl', function()
    vim.diagnostic.config({
        virtual_lines = not vim.diagnostic.config().virtual_lines,
    })
end, 'Toggle diagnostic virtual lines')

G.map('n', '<leader>lf', vim.lsp.buf.format, 'LSP format buffer')
G.map('n', '<leader>d', vim.diagnostic.open_float, 'Show diagnostics')

-- Make lsp semantic highlighting always below treesitter
-- vim.hl.priorities.semantic_tokens = 95
