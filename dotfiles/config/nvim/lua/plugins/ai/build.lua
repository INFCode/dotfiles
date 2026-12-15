local make_avante = function(args)
  local path = args.path
  vim.notify("Building avante.nvim...", vim.log.levels.INFO)
  local notify_result = function(result)
    if result.code == 0 then
      vim.notify("Successfully built avante.nvim", vim.log.levels.INFO)
    else
      vim.notify("Failed to build avante.nvim, error code = " .. result.code, vim.log.levels.ERROR)
      vim.notify("Stdout: " .. result.stdout, vim.log.levels.ERROR)
      vim.notify("Stderr: " .. result.stderr, vim.log.levels.ERROR)
    end
  end
  vim.system({ "make" }, { cwd = path }, notify_result)
end

return make_avante
