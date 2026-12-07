cmake_minimum_required(VERSION 3.20)

# The tests that need no Windows, built natively but 32-bit, for working on Linux. SetupTest, DeviceHookTest and
# ExportsTest create a Direct3D 9 device or load the DLL and stay with the Windows build (the top CMakeLists.txt).
#
#   cmake -S tests -B build-linux-tests -G Ninja -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_CXX_FLAGS=-m32
#   cmake --build build-linux-tests && ctest --test-dir build-linux-tests --output-on-failure

project(FoliageAATests LANGUAGES CXX)

if(NOT CMAKE_SIZEOF_VOID_P EQUAL 4)
	message(FATAL_ERROR "The tests must be built 32-bit (clang++ with -m32), like the plugin.")
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
enable_testing()

function(foliage_test name)
	add_executable(${name} ${name}.cpp ${ARGN})
	target_include_directories(${name} PRIVATE ../src)
	target_compile_options(${name} PRIVATE -Wall -Wextra)
	add_test(NAME ${name} COMMAND ${name})
endfunction()

foliage_test(CoverageTest ../src/Coverage.cpp)
foliage_test(ShaderPatchTest ../src/ShaderPatch.cpp)
foliage_test(SupersampleTest ../src/Shadow.cpp ../src/Supersample.cpp ../src/Coverage.cpp ../src/ShaderPatch.cpp)
foliage_test(PluginEntryTest ../src/PluginEntry.cpp ../src/Coverage.cpp)
