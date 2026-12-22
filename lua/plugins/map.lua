local oil = require('oil')
local gsigns = require('gitsigns')
local tscope_bltn = require('telescope.builtin')
local tscope_exc = require('config/telescope_exclude')

-- files to ignore when just searching for source
tscope_exc.setup({patterns={
    "*.design.test.c",
    "*.adoc",
}})

local maps = {
    -- oil
    { 'n', '-', function() oil.toggle_float() end },
    -- gitsigns
    { 'n', '<leader>hn', function() gsigns.nav_hunk('next') end },
    { 'n', '<leader>hN', function() gsigns.nav_hunk('prev') end },
    { 'n', '<leader>hp', gsigns.preview_hunk_inline },
    { 'n', '<leader>hP', gsigns.preview_hunk },
    { { 'n', 'v' }, '<leader>hs', gsigns.stage_hunk },
    { { 'n', 'v' }, '<leader>hr', gsigns.reset_hunk },
    { { 'n', 'v' }, '<leader>hb', gsigns.blame },
    -- use a count to change between comparison bases for git gutters
    { 'n', '<leader>cb', function()
        if vim.v.count ~= 0 then
            gsigns.change_base("~" .. vim.v.count)
        else
            gsigns.change_base("HEAD")
        end
    end},
    -- telescope: search for...
    -- b[uffers]
    { 'n', '<leader>tb',  tscope_bltn.buffers },
    -- f[iles]
    { 'n', '<leader>tf',  tscope_bltn.find_files },
    { 'n', '<leader>tF',  function() tscope_bltn.find_files{ hidden = true, no_ignore = true, no_ignore_parent = true } end },
    -- r[egex pattern]
    { 'n', '<leader>tr',  function() tscope_bltn.live_grep{ additional_args = { "--glob", "!*.design.test.c", "--glob", "!*.adoc"}} end },
    { 'n', '<leader>tR',  function() tscope_bltn.live_grep{ additional_args = { '--no-ignore', '--hidden' }} end },
    -- s[election] (and word under cursor)
    { 'n', '<leader>ts',  function() tscope_bltn.grep_string{ additional_args = { "--glob", "!*.design.test.c", "--glob", "!*.adoc"}} end },
    { 'n', '<leader>tS',  function() tscope_bltn.grep_string{ additional_args = { '--no-ignore', '--hidden' }} end },
    -- c[urrent buffer]
    { 'n', '<leader>tc',  tscope_bltn.current_buffer_fuzzy_find },
    -- t[ags]
    { 'n', '<leader>tt',  tscope_bltn.tags },
    -- l[ast state]
    { 'n', '<leader>tl',  tscope_bltn.resume },
    -- g[it] c[ommits]
    { 'n', '<leader>tgc', tscope_bltn.git_commits },
    -- g[it] b[ranches]
    { 'n', '<leader>tgb', tscope_bltn.git_branches },
    -- g[it] s[tatus]
    { 'n', '<leader>tgs', tscope_bltn.git_status },
    -- o[ption] e[xclude] (toggle exclude non-source option)
    { 'n', '<leader>toe', tscope_exc.toggle},
}

-- assign maps
for _, v in ipairs(maps) do
    vim.keymap.set(v[1], v[2], v[3])
end
