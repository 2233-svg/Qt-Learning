cmake_minimum_required(VERSION 3.20)
project(cpp_dsa_practice LANGUAGES CXX)
include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_executable(dsa_practice
    src/main.cpp
    src/array_search.cpp
    src/sorting.cpp
    src/linear_structures.cpp
    src/binary_search_tree.cpp
    src/graph.cpp
    src/dynamic_programming.cpp
    src/advanced_structures.cpp
    src/advanced_graph.cpp
)
target_include_directories(dsa_practice PRIVATE include)
if(MSVC)
    target_compile_options(dsa_practice PRIVATE /W4 /utf-8)
else()
    target_compile_options(dsa_practice PRIVATE -Wall -Wextra -Wpedantic)
endif()

enable_testing()
add_test(NAME dsa_all COMMAND dsa_practice all)
