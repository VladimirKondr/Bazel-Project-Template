#!/bin/bash

set -euo pipefail

echo -e "\033[1;34m[Info]\033[0m Running clang-format..."

find src tests -type f \( -name "*.cpp" -o -name "*.hpp" -o -name "*.h" \) -print0 | \
    xargs -0 -P $(nproc) clang-format --dry-run --Werror

echo -e "\033[1;32m[Success]\033[0m Code formatting check complete. No issues found"
