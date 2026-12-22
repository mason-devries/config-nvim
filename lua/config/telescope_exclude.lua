local M = {}

local config = {
    patterns = {}
}

local enabled = true

function M.setup(opts)
    config = vim.tbl_deep_extend("force", config, opts or {})
end

function M.get_args()
    if not enabled then
        return {}
    end

    local args = {}
    for _, pattern in ipairs(config.patterns) do
        table.insert(args, "--glob")
        table.insert(args, "!" .. pattern)
    end

    return args
end

function M.toggle()
    enabled = not enabled
    print("Excluding files from telescope grep: " .. (enabled and vim.inspect(config.patterns) or "<none>"))
    return enabled
end

function M.is_enabled()
    return enabled
end

return M

