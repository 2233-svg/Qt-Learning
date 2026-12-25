cmake_minimum_required(VERSION 3.20)
project(dsa_workbench LANGUAGES CXX)
include("../../cmake/QtLearningQt.cmake")
find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)
if(MSVC AND CMAKE_GENERATOR_INSTANCE AND NOT DEFINED ENV{VCINSTALLDIR})
    set(ENV{VCINSTALLDIR} "${CMAKE_GENERATOR_INSTANCE}/VC/")
endif()
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
add_executable(dsa_workbench
    src/code_editor.cpp
    src/code_editor.hpp
    src/curriculum.hpp
    src/hash_exercise.hpp
    src/main.cpp
    src/mainwindow.cpp
    src/mainwindow.hpp
    src/ring_queue_exercise.hpp
    src/visual_canvas.cpp
    src/visual_canvas.hpp
    src/trace_api.hpp
    src/tree_exercise.hpp
)
file(GLOB DSA_WORKBENCH_EXERCISES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/exercises/*.cpp")
set_source_files_properties(${DSA_WORKBENCH_EXERCISES} PROPERTIES HEADER_FILE_ONLY TRUE)
target_sources(dsa_workbench PRIVATE ${DSA_WORKBENCH_EXERCISES})
target_link_libraries(dsa_workbench PRIVATE Qt6::Widgets)
get_filename_component(_dsa_source_root "${CMAKE_CURRENT_LIST_DIR}/.." ABSOLUTE)
target_compile_definitions(dsa_workbench PRIVATE
    DSA_SOURCE_ROOT="${_dsa_source_root}"
    DSA_CMAKE_COMMAND="${CMAKE_COMMAND}"
    DSA_CXX_COMPILER="${CMAKE_CXX_COMPILER}"
    DSA_GENERATOR="${CMAKE_GENERATOR}"
    DSA_GENERATOR_PLATFORM="${CMAKE_GENERATOR_PLATFORM}"
    DSA_GENERATOR_TOOLSET="${CMAKE_GENERATOR_TOOLSET}"
    DSA_MAKE_PROGRAM="${CMAKE_MAKE_PROGRAM}"
)
qt_learning_deploy_runtime(dsa_workbench)
