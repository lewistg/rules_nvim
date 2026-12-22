describe('nvim version', function()
  it('nvim version is correct', function()
    local rlocation = require('rules_nvim.rlocation')
    local nvim_bin = rlocation.get_nvim_bin()

    local nvim_environment = require('rules_nvim.nvim_environment')
    local xdg_dirs = nvim_environment.set_up_nvim_environment('nvim_env')

    local nvim_channel = vim.fn.jobstart({ nvim_bin, '--embed' }, {
      rpc = true,
      env = xdg_dirs,
    })

    local actual_nvim_version = vim.rpcrequest(
      nvim_channel,
      'nvim_exec_lua',
      'return require("multiple_nvim_versions").get_nvim_version()',
      {}
    )

    local expected_nvim_version = os.getenv('NVIM_VERSION')
    vim.print("Expecting nvim version: " .. expected_nvim_version)

    assert.are.same(expected_nvim_version, actual_nvim_version)
  end)
end)
