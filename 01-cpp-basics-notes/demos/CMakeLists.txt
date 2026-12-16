cmake_minimum_required(VERSION 3.20)
project(CppNotesDemos VERSION 1.0 LANGUAGES CXX)

include("${CMAKE_CURRENT_LIST_DIR}/../../common/Utf8.cmake")
include(CTest)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(MSVC)
    add_compile_options(/W4 /permissive-)
else()
    add_compile_options(-Wall -Wextra -Wpedantic)
endif()

set(LESSON_SOURCES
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
)

# 保留统一选课入口。
add_executable(cpp_notes_demo src/main.cpp ${LESSON_SOURCES} ../../common/console_utf8.cpp)
target_include_directories(cpp_notes_demo PRIVATE include)
target_compile_definitions(cpp_notes_demo PRIVATE CPP_NOTES_COMBINED)

# 每个源文件也有自己的 main，可以单独编译，不依赖教学框架。
foreach(source IN LISTS LESSON_SOURCES)
    get_filename_component(name "${source}" NAME_WE)
    string(SUBSTRING "${name}" 0 5 day)
    add_executable(${day} "${source}")
    if(BUILD_TESTING)
        add_test(NAME cpp_notes_${day} COMMAND cpp_notes_demo ${day})
        add_test(NAME cpp_notes_${day}_standalone COMMAND ${day})
        set_tests_properties(cpp_notes_${day} cpp_notes_${day}_standalone PROPERTIES TIMEOUT 10)
    endif()
endforeach()
