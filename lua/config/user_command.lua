local user_cmd = vim.api.nvim_create_user_command

user_cmd("PackList", function()
    print("Installed packages:")
    for idx, pkg in ipairs(vim.pack.get()) do
        local msg = idx .. ". " .. pkg.spec.name
        if pkg.active == true then
            msg = msg .. ", " .. "enabled"
        else
            msg = msg .. ", " .. "disabled"
        end

        if pkg.rev ~= pkg.rev_to then
            msg = msg .. ", " .. "has new version"
        else
            msg = msg .. ", " .. "is actual"
        end
        print(msg)
    end
end, { desc = "Show installed vim.pack packages" })
