local utils = require('mp.lib.utils')

vim.api.nvim_create_autocmd('FileType', {
    group = utils.augroup('options'),
    callback = function(args)
        vim.opt_local.formatoptions:remove({ 'c', 'o' })
        if utils.fold_enabled(args.match) then
            vim.opt_local.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
            vim.opt_local.foldmethod = 'expr'
        end
    end,
})

vim.api.nvim_create_autocmd('TextYankPost', {
    group = utils.augroup('yank'),
    callback = function()
        -- TODO: remove `on_yank` after update
        local hl_op = vim.hl.hl_op or vim.hl.on_yank
        hl_op()
    end,
})

vim.api.nvim_create_autocmd('VimResized', {
    group = utils.augroup('resize'),
    command = 'tabdo wincmd =',
})
