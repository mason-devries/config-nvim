-- function to rebuild compile_commands under desired environment (else assembly) and restart lsp 
vim.api.nvim_create_user_command("ClangRebuild", function(opts)
    local target = opts.args ~= "" and opts.args or "assembly"

    vim.cmd("!" .. "rake clobber && rake crt:log[compile_commands.json,Object] " .. target .. ":build")
    vim.cmd("lsp restart clangd")
end, { nargs = "*" })
vim.cmd('cabbrev clangrb ClangRebuild')
