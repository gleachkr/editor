-- Remove Markdown's local outline key so the built-in LSP gO takes over.
if vim.fn.maparg('gO', 'n', false, true).buffer == 1 then
    vim.keymap.del('n', 'gO', { buffer = 0 })
end
