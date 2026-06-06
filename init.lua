vim.g.netrw_liststyle = 3 -- Tree style listing
vim.g.python3_host_prog = '/usr/bin/python'
vim.g.mapleader = ' '

vim.cmd('filetype plugin indent on')

_G.G = {} -- Global table to reuse things

-- Helper functions
G.map = function(modes, lhs, rhs, desc_and_opts)
    local opts = { silent = true }
    if type(desc_and_opts) == 'string' then
        -- If string, pass it as desc
        opts.desc = desc_and_opts
    elseif type(desc_and_opts) == 'table' then
        -- If table, merge it with default opts
        opts = vim.tbl_extend('force', opts, desc_and_opts)
    end
    vim.keymap.set(modes, lhs, rhs, opts)
end

G.gh = function(x)
    return 'https://github.com/' .. x
end

G.lazy = function(pack_name, mod_name, opts)
    if not package.loaded[mod_name] then
        vim.cmd.packadd(pack_name)
        require(mod_name).setup(opts or {})
    end
end

-- Builtin plugins
vim.cmd.packadd('nvim.undotree')

-- Prosession
vim.g.prosession_dir = vim.fn.stdpath('cache') .. '/sessions'
vim.g.prosession_on_startup = 0
vim.pack.add({ G.gh('tpope/vim-obsession') })
vim.pack.add({ G.gh('dhruvasagar/vim-prosession') }, { load = function() end })

G.map('n', '<leader>sp', function()
    vim.cmd.packadd('vim-prosession')
end, 'Enable Prosession')

G.map('n', '<leader>ss', function()
    if vim.fn.exists(':Prosession') == 0 then
        vim.cmd.packadd('vim-prosession')
    end
    vim.cmd('Prosession')
end, 'Cmd Prosession')

-- Minimal lazy plugins
vim.pack.add({
    G.gh('shortcuts/no-neck-pain.nvim'),
    G.gh('catgoose/nvim-colorizer.lua'),
}, { load = function() end })

G.map('n', '<leader><Tab>', function()
    G.lazy('no-neck-pain.nvim', 'no-neck-pain', {
        width = 85,
        buffers = { right = { enabled = false } },
        colors = { blend = -0.1 },
    })
    vim.cmd('NoNeckPain')
end, 'Cmd NoNeckPain')

G.map('n', '<leader>cl', function()
    G.lazy('nvim-colorizer.lua', 'colorizer', {})
    vim.cmd('ColorizerToggle')
end, 'Cmd ColorizerToggle')

-- Minimal plugins
vim.pack.add({
    G.gh('arborist-ts/arborist.nvim'),
    G.gh('j-hui/fidget.nvim'),
    G.gh('nvimdev/indentmini.nvim'),
    G.gh('stevearc/oil.nvim'),
})

require('arborist').setup({
    update_cadence = 'manual',
    disable = { indent = { 'xml' } },
    ignore = { 'ini', 'conf', 'no-neck-pain' },
})

require('fidget').setup({ progress = { suppress_on_insert = true } })
require('indentmini').setup({ exclude = { 'markdown' }, minlevel = 2 })
require('oil').setup({ default_file_explorer = false, delete_to_trash = true })

G.map('n', '<leader>e', ':Oil<CR>', 'Open parent directory')
