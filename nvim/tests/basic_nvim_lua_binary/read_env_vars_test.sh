#!/usr/bin/env bash

set -euo pipefail

ROOT="$(dirname "$0")"

mapfile -t lines < <("$ROOT/basic_nvim_lua_binary_with_env_var_runner.sh" 2>&1 | tr -d '\r')

[ "${lines[0]}" = "314159" ] && [ "${lines[1]}" = "11235813" ]
