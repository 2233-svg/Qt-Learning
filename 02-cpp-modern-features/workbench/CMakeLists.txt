cmake_minimum_required(VERSION 3.28)
project(modern_cpp_workbench VERSION 1.0 LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)

add_executable(modern_cpp_workbench
    src/main.cpp
    src/mainwindow.cpp
    src/mainwindow.hpp
    src/scenario_catalog.hpp
    src/scenario_context.hpp
)
target_link_libraries(modern_cpp_workbench PRIVATE Qt6::Widgets)

if(WIN32)
    get_target_property(QT_QMAKE Qt6::qmake IMPORTED_LOCATION)
    get_filename_component(QT_BIN_DIR "${QT_QMAKE}" DIRECTORY)
    find_program(QT_WINDEPLOYQT windeployqt HINTS "${QT_BIN_DIR}" REQUIRED NO_DEFAULT_PATH)
    add_custom_command(TARGET modern_cpp_workbench POST_BUILD
        COMMAND "${QT_WINDEPLOYQT}" --no-translations "$<TARGET_FILE:modern_cpp_workbench>"
        VERBATIM)
endif()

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
