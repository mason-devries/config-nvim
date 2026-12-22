-- fold all file contents in a git diff without folding names
vim.api.nvim_create_user_command('GitDiffFolds', 
    function()
        -- set foldmethod to expr so we actually use the expression below
        vim.o.foldmethod = 'expr'
        -- mark anything that isn't a git diff as level 1
        vim.o.foldexpr = 'getline(v:lnum)!~\'^diff\\s--git\''
        -- collapse all folds
        vim.o.foldlevel = 0
        -- set buftype to nofile
        vim.bo.buftype = 'nofile'
        -- set filetype for highlighting
        vim.bo.ft = 'git'
    end,
    {})
