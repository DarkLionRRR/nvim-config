local function gt(pkg)
    return { src = "https://github.com/" .. pkg }
end

vim.pack.add({
    gt("folke/tokyonight.nvim"),
}, { confirm = false })

-- check and update packages
vim.pack.update(
    vim.iter(vim.pack.get())
        :filter(function (pkg) return pkg.rev != pkg.rev_to end)
        :map(function (pkg) return pkg.spec.name end)
        :totable(),
    { force = true }
)

-- remove disable packages
vim.pack.del(
    vim.iter(vim.pack.get())
        :filter(function (pkg) return pkg.active == false end)
        :map(function (pkg) return pkg.spec.name end)
        :totable()
)
