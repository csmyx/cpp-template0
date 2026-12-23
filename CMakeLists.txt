cmake_minimum_required(VERSION 3.28)
project(__PROJECT_NAME__ LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

option(USE_LIBCXX "Link against libc++ instead of libstdc++ (requires Clang)" OFF)

# Generate compile_commands.json in the build directory.
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Default to Debug for single-config generators; presets select Debug/Release explicitly.
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Debug CACHE STRING "Build type (Debug or Release)" FORCE)
endif()
if(CMAKE_BUILD_TYPE AND NOT CMAKE_BUILD_TYPE MATCHES "^(Debug|Release|RelWithDebInfo|MinSizeRel)$")
    message(FATAL_ERROR "Unsupported CMAKE_BUILD_TYPE: ${CMAKE_BUILD_TYPE}")
endif()

# Expose compile_commands.json at the project root for clangd and other tools.
file(REMOVE "${CMAKE_SOURCE_DIR}/compile_commands.json")
file(CREATE_LINK
    "${CMAKE_BINARY_DIR}/compile_commands.json"
    "${CMAKE_SOURCE_DIR}/compile_commands.json"
    SYMBOLIC)

add_executable(__PROJECT_NAME__ src/main.cpp)

if(USE_LIBCXX)
    if(NOT CMAKE_CXX_COMPILER_ID MATCHES "Clang")
        message(FATAL_ERROR "USE_LIBCXX=ON requires clang++ (got ${CMAKE_CXX_COMPILER_ID})")
    endif()
    target_compile_options(__PROJECT_NAME__ PRIVATE -stdlib=libc++)
    target_link_options(__PROJECT_NAME__ PRIVATE -stdlib=libc++)
endif()
