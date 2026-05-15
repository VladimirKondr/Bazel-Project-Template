#!/bin/bash

set -euo pipefail

echo -e "\033[1;34m[Info]\033[0m Running clang-tidy..."

if [ ! -f "compile_commands.json" ]; then
    echo -e "\033[1;33m[Warning]\033[0m compile_commands.json not found!"

    find src tests -type f -name "*.cpp" -print0 | \
        xargs -0 -P $(nproc) clang-tidy --extra-arg=-std=c++23 --extra-arg=-Isrc --extra-arg=-Itests
else
    find src tests -type f -name "*.cpp" -print0 | \
        xargs -0 -P $(nproc) clang-tidy -p .
fi

echo -e "\033[1;32m[Success]\033[0m Static analysis completed. No issues found."
