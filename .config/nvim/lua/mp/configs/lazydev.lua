local utils = require('mp.lib.utils')

require('lazydev').setup({
    library = { 'plenary.nvim' },
    enabled = function()
        return not utils.in_root('.luarc.json')
    end,
})
