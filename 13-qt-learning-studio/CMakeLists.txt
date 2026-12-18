cmake_minimum_required(VERSION 3.21)

project(QtLearningStudio
    VERSION 0.1.0
    DESCRIPTION "A from-scratch Qt Widgets learning project"
    LANGUAGES CXX
)

include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/../cmake/QtLearningQt.cmake")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)

if(MSVC)
    add_compile_options(/utf-8 /W4)
endif()

find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)

add_executable(qt_learning_studio WIN32
    src/app/main.cpp
    src/presentation/shell/main_window.cpp
    src/presentation/shell/main_window.h
)

target_include_directories(qt_learning_studio PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/src"
)

target_link_libraries(qt_learning_studio PRIVATE Qt6::Widgets)
qt_learning_deploy_runtime(qt_learning_studio)
