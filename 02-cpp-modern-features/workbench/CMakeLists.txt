cmake_minimum_required(VERSION 3.28)
project(modern_cpp_workbench VERSION 1.0 LANGUAGES CXX)

include("${CMAKE_CURRENT_LIST_DIR}/../../cmake/QtLearningQt.cmake")
find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)

set(editor "${CMAKE_CURRENT_LIST_DIR}/../../03-cpp-data-structures-and-algorithms/workbench/src")
add_executable(modern_cpp_workbench
    "${editor}/code_editor.cpp"
    "${editor}/code_editor.hpp"
    src/feature_canvas.cpp
    src/feature_canvas.hpp
    src/feature_chapters.hpp
    src/feature_guidance.hpp
    src/main.cpp
    src/mainwindow.cpp
    src/mainwindow.hpp
    src/scenario_catalog.hpp
    src/scenario_context.hpp
)
target_include_directories(modern_cpp_workbench PRIVATE "${editor}")
target_link_libraries(modern_cpp_workbench PRIVATE Qt6::Widgets)
qt_learning_deploy_runtime(modern_cpp_workbench)

get_filename_component(FEATURE_SOURCE_ROOT "${CMAKE_CURRENT_LIST_DIR}/.." ABSOLUTE)
target_compile_definitions(modern_cpp_workbench PRIVATE
    FEATURE_SOURCE_ROOT="${FEATURE_SOURCE_ROOT}"
    FEATURE_CMAKE_COMMAND="${CMAKE_COMMAND}"
    FEATURE_CXX_COMPILER="${CMAKE_CXX_COMPILER}"
    FEATURE_GENERATOR="${CMAKE_GENERATOR}"
    FEATURE_GENERATOR_PLATFORM="${CMAKE_GENERATOR_PLATFORM}"
    FEATURE_GENERATOR_TOOLSET="${CMAKE_GENERATOR_TOOLSET}"
    FEATURE_MAKE_PROGRAM="${CMAKE_MAKE_PROGRAM}"
)

if(MSVC)
    target_compile_options(modern_cpp_workbench PRIVATE /W4 /permissive- /utf-8 /Zc:__cplusplus)
else()
    target_compile_options(modern_cpp_workbench PRIVATE -Wall -Wextra -Wpedantic)
endif()
