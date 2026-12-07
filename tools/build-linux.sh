#!/usr/bin/env bash
# Builds FoliageAA.dll on Linux with clang-cl and lld-link against xwin's winsysroot
# (cmake/toolchain-linux-clang-cl.cmake), after running the tests that need no Windows natively (clang++ -m32,
# tests/CMakeLists.txt). SetupTest, DeviceHookTest and ExportsTest need Windows and a Direct3D 9 device: they run
# only in the MSVC build (README, Building).
#
#   tools/build-linux.sh    tests, then the DLL into build/linux/
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cmake -S "$root/tests" -B "$root/build/linux-tests" -G Ninja -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_CXX_FLAGS=-m32 >/dev/null
cmake --build "$root/build/linux-tests"
ctest --test-dir "$root/build/linux-tests" --output-on-failure

cmake -S "$root" -B "$root/build/linux" -G Ninja -DCMAKE_BUILD_TYPE=Release \
	--toolchain "$root/cmake/toolchain-linux-clang-cl.cmake" >/dev/null
cmake --build "$root/build/linux" --target FoliageAA
ls -la "$root/build/linux/FoliageAA.dll"
md5sum "$root/build/linux/FoliageAA.dll"
