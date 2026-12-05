cmake_minimum_required(VERSION 3.21)

project(QtLearningStudio
    VERSION 0.1.0
    DESCRIPTION "A Qt learning workspace built around a modern AI chat interface"
    LANGUAGES CXX
)

include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)

if(MSVC)
    add_compile_options(/utf-8 /W4)
endif()

find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)

add_executable(qt_learning_studio
    src/main.cpp
    src/mainwindow.cpp
    src/mainwindow.h
)

target_link_libraries(qt_learning_studio PRIVATE Qt6::Widgets)
