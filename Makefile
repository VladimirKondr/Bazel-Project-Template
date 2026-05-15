.PHONY: test asan ubsan compdb format clean

test:
	bazel test //... --test_output=errors

asan:
	bazel test //... --config=asan

ubsan:
	bazel test //... --config=ubsan

compdb:
	bazel run @wolfd_bazel_compile_commands//:generate_compile_commands -- //...

format:
	find . -iname "*.cpp" -o -iname "*.hpp" | xargs clang-format -i

clean:
	bazel clean
