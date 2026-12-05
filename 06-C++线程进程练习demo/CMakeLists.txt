cmake_minimum_required(VERSION 3.20)
project(cpp_concurrency_practice LANGUAGES CXX)
include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_executable(concurrency_demo
    src/main.cpp
    src/thread_demos.cpp
    src/process_demo.cpp
)
target_include_directories(concurrency_demo PRIVATE include)
if(MSVC)
    target_compile_options(concurrency_demo PRIVATE /W4 /utf-8)
else()
    target_compile_options(concurrency_demo PRIVATE -Wall -Wextra -Wpedantic)
    find_package(Threads REQUIRED)
    target_link_libraries(concurrency_demo PRIVATE Threads::Threads)
endif()

enable_testing()
add_test(NAME list_demos COMMAND concurrency_demo list)
