local function gt(pkg)
    return { src = "https://github.com/" .. pkg }
end

vim.pack.add({
    gt("folke/tokyonight.nvim"),
    gt("j-hui/fidget.nvim"),
}, { confirm = false })

-- remove disable packages
local deletes = {}
for _, pkg in ipairs(vim.pack.get()) do
    if pkg.active == false then
        table.insert(deletes, pkg.spec.name)
    end
end
vim.pack.del(deletes, { force = true })

-- check and update packages
local updates = {}
for _, pkg in ipairs(vim.pack.get()) do
    if pkg.rev ~= pkg.rev_to then
        table.insert(updates, pkg.spec.name)
    end
end
vim.pack.update(updates, { force = true })

-- autoload config plugins
local PLUGIN_ROOT = vim.fs.normalize(vim.fn.stdpath("config") .. "/lua/plugin")
local PLUGIN_PREFIX = "plugin."

local function _load_plugin(filename, filetype)
    if filetype ~= "file" or vim.fs.ext(filename) ~= "lua" or filename == "init.lua" then
        return
    end
    local ok, _ = pcall(require, PLUGIN_PREFIX .. string.sub(filename, 0, -5))
    if ok == false then
        vim.notify("Can't require plugin-file: " .. filename, vim.log.levels.ERROR)
    end
end

for filename, filetype in vim.fs.dir(PLUGIN_ROOT, {}) do
    _load_plugin(filename, filetype)
end
