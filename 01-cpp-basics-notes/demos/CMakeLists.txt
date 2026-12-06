cmake_minimum_required(VERSION 3.20)
project(CppNotesDemos VERSION 1.0 LANGUAGES CXX)

include("${CMAKE_CURRENT_LIST_DIR}/../../common/Utf8.cmake")
include(CTest)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_executable(cpp_notes_demo
    src/main.cpp
    src/day01_foundations.cpp
    src/day02_functions_references.cpp
    src/day03_classes.cpp
    src/day04_construction.cpp
    src/day05_copy_and_layout.cpp
    src/day06_lifetime_and_friends.cpp
    src/day07_operators_and_static.cpp
    src/day08_singleton.cpp
    src/day09_inheritance.cpp
    src/day10_polymorphism.cpp
    src/day11_const_exceptions_casts.cpp
    src/day12_templates_and_sequences.cpp
    src/day13_associative_and_adapters.cpp
    src/day14_allocation_and_smart_pointers.cpp
    src/day15_red_black_tree.cpp
    ../../common/console_utf8.cpp
)
target_include_directories(cpp_notes_demo PRIVATE include)
if(MSVC)
    target_compile_options(cpp_notes_demo PRIVATE /W4 /permissive-)
else()
    target_compile_options(cpp_notes_demo PRIVATE -Wall -Wextra -Wpedantic)
endif()

enable_testing()
foreach(day RANGE 1 15)
    if(day LESS 10)
        set(day_id "0${day}")
    else()
        set(day_id "${day}")
    endif()
    add_test(NAME cpp_notes_day${day_id} COMMAND cpp_notes_demo day${day_id})
    set_tests_properties(cpp_notes_day${day_id} PROPERTIES TIMEOUT 10)
endforeach()
