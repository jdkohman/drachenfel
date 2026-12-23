local project_root = vim.uv.cwd()

vim.api.nvim_create_autocmd("BufWritePost", {
  group = vim.api.nvim_create_augroup("ProjectMarkdownBuild", { clear = true }),
  -- Only trigger for .md files inside this project's directory tree
  pattern = project_root .. "/*.md",
  callback = function()
    -- Run asynchronously in the project root so Neovim doesn't freeze
    vim.system({ "./make.sh" }, { cwd = project_root }, function(out)
      vim.schedule(function()
        if out.code ~= 0 then
          vim.notify("make.sh failed:\n" .. (out.stderr or ""), vim.log.levels.ERROR)
        else
          vim.notify("Build complete", vim.log.levels.INFO)
        end
      end)
    end)
  end,
})
