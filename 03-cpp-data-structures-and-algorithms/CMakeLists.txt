cmake_minimum_required(VERSION 3.20)
project(cpp_dsa_practice LANGUAGES CXX)
include("../common/Utf8.cmake")
option(BUILD_DSA_WORKBENCH "Build the Qt data-structure visualization workbench" ON)
option(BUILD_DSA_GTEST_TESTS "Build randomized DSA property tests with GoogleTest" OFF)
option(ENABLE_DSA_SANITIZERS "Enable AddressSanitizer and UndefinedBehaviorSanitizer for DSA tests" OFF)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_executable(dsa_practice
    src/main.cpp
    include/algorithms.hpp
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

if(ENABLE_DSA_SANITIZERS)
    if(MSVC)
        target_compile_options(dsa_practice PRIVATE /fsanitize=address)
        target_link_options(dsa_practice PRIVATE /INCREMENTAL:NO)
        set_tests_properties(dsa_all PROPERTIES
            ENVIRONMENT "ASAN_WIN_CONTINUE_ON_INTERCEPTION_FAILURE=1")
        get_filename_component(_dsa_compiler_directory "${CMAKE_CXX_COMPILER}" DIRECTORY)
        set(_dsa_asan_runtime "${_dsa_compiler_directory}/clang_rt.asan_dynamic-x86_64.dll")
        if(NOT EXISTS "${_dsa_asan_runtime}")
            message(FATAL_ERROR "MSVC AddressSanitizer runtime was not found beside ${CMAKE_CXX_COMPILER}.")
        endif()
        add_custom_command(TARGET dsa_practice POST_BUILD
            COMMAND "${CMAKE_COMMAND}" -E copy_if_different
                "${_dsa_asan_runtime}" "$<TARGET_FILE_DIR:dsa_practice>"
            VERBATIM)
    elseif(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
        target_compile_options(dsa_practice PRIVATE -fsanitize=address,undefined -fno-omit-frame-pointer)
        target_link_options(dsa_practice PRIVATE -fsanitize=address,undefined)
    else()
        message(FATAL_ERROR "ENABLE_DSA_SANITIZERS requires MSVC, Clang, or GCC.")
    endif()
endif()

if(BUILD_DSA_GTEST_TESTS)
    find_package(GTest CONFIG QUIET)
    if(NOT GTest_FOUND)
        include(FetchContent)
        set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
        FetchContent_Declare(googletest
            URL https://github.com/google/googletest/archive/refs/tags/v1.14.0.zip
            DOWNLOAD_EXTRACT_TIMESTAMP TRUE
        )
        FetchContent_MakeAvailable(googletest)
    endif()

    add_executable(dsa_property_tests tests/dsa_property_tests.cpp)
    target_include_directories(dsa_property_tests PRIVATE include)
    target_link_libraries(dsa_property_tests PRIVATE GTest::gtest_main)
    if(MSVC)
        target_compile_options(dsa_property_tests PRIVATE /utf-8)
    endif()
    if(ENABLE_DSA_SANITIZERS)
        if(MSVC)
            target_compile_options(gtest PRIVATE /fsanitize=address)
            target_compile_options(gtest_main PRIVATE /fsanitize=address)
            target_compile_options(dsa_property_tests PRIVATE /fsanitize=address)
            target_link_options(dsa_property_tests PRIVATE /INCREMENTAL:NO)
            add_custom_command(TARGET dsa_property_tests POST_BUILD
                COMMAND "${CMAKE_COMMAND}" -E copy_if_different
                    "${_dsa_asan_runtime}" "$<TARGET_FILE_DIR:dsa_property_tests>"
                VERBATIM)
        else()
            target_compile_options(dsa_property_tests PRIVATE -fsanitize=address,undefined -fno-omit-frame-pointer)
            target_link_options(dsa_property_tests PRIVATE -fsanitize=address,undefined)
        endif()
    endif()
    add_test(NAME dsa_property_tests COMMAND dsa_property_tests)
    if(MSVC AND ENABLE_DSA_SANITIZERS)
        set_tests_properties(dsa_property_tests PROPERTIES
            ENVIRONMENT "ASAN_WIN_CONTINUE_ON_INTERCEPTION_FAILURE=1")
    endif()
endif()

if(BUILD_DSA_WORKBENCH)
    if(MSVC AND CMAKE_GENERATOR_INSTANCE AND NOT DEFINED ENV{VCINSTALLDIR})
        set(ENV{VCINSTALLDIR} "${CMAKE_GENERATOR_INSTANCE}/VC/")
    endif()
    include("../cmake/QtLearningQt.cmake")
    find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)
    set(CMAKE_AUTOMOC ON)
    add_executable(dsa_workbench
        workbench/src/main.cpp
        workbench/src/code_editor.cpp
        workbench/src/code_editor.hpp
        workbench/src/curriculum.hpp
        workbench/src/hash_exercise.hpp
        workbench/src/mainwindow.cpp
        workbench/src/mainwindow.hpp
        workbench/src/ring_queue_exercise.hpp
        workbench/src/visual_canvas.cpp
        workbench/src/visual_canvas.hpp
        workbench/src/trace_api.hpp
        workbench/src/tree_exercise.hpp
    )
    file(GLOB DSA_WORKBENCH_EXERCISES CONFIGURE_DEPENDS
        "${CMAKE_CURRENT_SOURCE_DIR}/workbench/exercises/*.cpp")
    set_source_files_properties(${DSA_WORKBENCH_EXERCISES} PROPERTIES HEADER_FILE_ONLY TRUE)
    target_sources(dsa_workbench PRIVATE ${DSA_WORKBENCH_EXERCISES})
    target_link_libraries(dsa_workbench PRIVATE Qt6::Widgets)
    qt_learning_deploy_runtime(dsa_workbench)
    target_compile_definitions(dsa_workbench PRIVATE
        DSA_SOURCE_ROOT="${CMAKE_CURRENT_SOURCE_DIR}"
        DSA_CMAKE_COMMAND="${CMAKE_COMMAND}"
        DSA_CXX_COMPILER="${CMAKE_CXX_COMPILER}"
        DSA_GENERATOR="${CMAKE_GENERATOR}"
        DSA_GENERATOR_PLATFORM="${CMAKE_GENERATOR_PLATFORM}"
        DSA_GENERATOR_TOOLSET="${CMAKE_GENERATOR_TOOLSET}"
        DSA_MAKE_PROGRAM="${CMAKE_MAKE_PROGRAM}"
    )
    if(MSVC)
        target_compile_options(dsa_workbench PRIVATE /W4 /permissive- /utf-8)
    else()
        target_compile_options(dsa_workbench PRIVATE -Wall -Wextra -Wpedantic)
    endif()
endif()
