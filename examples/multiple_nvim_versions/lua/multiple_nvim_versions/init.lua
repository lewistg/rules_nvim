local M = {}

function M.get_nvim_version()
  local version = vim.version()
  return string.format('%s.%s.%s', version.major, version.minor, version.patch)
end

return M
