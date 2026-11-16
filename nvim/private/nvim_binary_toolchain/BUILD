load(":nvim_toolchain.bzl", "nvim_toolchain")

nvim_toolchain(
    name = "nvim_linux",
    nvim_bin = "@nvim//:bin/nvim",
)

toolchain(
    name = "nvim_linux_toolchain",
    target_compatible_with = [
        "@platforms//os:linux",
        "@platforms//cpu:x86_64",
    ],
    toolchain = ":nvim_linux",
    toolchain_type = "//nvim:toolchain_type",
)
