function setup(config)
  config.action("open in nvim", function()
    local file = context.file()
    if not file or file == "" then return end

    local quoted = "'" .. file:gsub("'", "'\\''") .. "'"
    exec_shell("nvim -- " .. quoted)
  end, {
    key = "e",
    scope = "revisions.details",
    desc = "open in nvim",
  })
end
