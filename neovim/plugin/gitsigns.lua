local gitsigns = require('gitsigns')

gitsigns.setup({
    on_attach = function(bufnr)
        local function map(lhs, rhs, desc)
            vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map(']h', function() gitsigns.nav_hunk('next') end, 'Next Git hunk')
        map('[h', function() gitsigns.nav_hunk('prev') end, 'Previous Git hunk')
        map('<Leader>hp', gitsigns.preview_hunk, 'Preview Git hunk')
        map('<Leader>hs', gitsigns.stage_hunk, 'Stage or unstage Git hunk')
        map('<Leader>hr', gitsigns.reset_hunk, 'Reset Git hunk')
    end,
})

local function inherit_signcolumn_background()
    -- Let the gutter supply the background while keeping each sign's color.
    for _, prefix in ipairs({ 'GitSigns', 'GitSignsStaged' }) do
        for _, kind in ipairs({ 'Add', 'Change', 'Delete', 'Topdelete',
            'Changedelete', 'Untracked' }) do
            for _, suffix in ipairs({ '', 'Cul' }) do
                local name = prefix .. kind .. suffix
                local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
                if hl.bg or hl.ctermbg then
                    hl.bg, hl.ctermbg, hl.default = nil, nil, nil
                    vim.api.nvim_set_hl(0, name, hl)
                end
            end
        end
    end
end

inherit_signcolumn_background()
vim.api.nvim_create_autocmd('ColorScheme', {
    group = vim.api.nvim_create_augroup('GitsignsSignColumn', { clear = true }),
    callback = inherit_signcolumn_background,
})
