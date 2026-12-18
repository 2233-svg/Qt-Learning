cmake_minimum_required(VERSION 3.21)
project(QtCppLearningPath VERSION 1.0 LANGUAGES CXX)
include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/../cmake/QtLearningQt.cmake")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTORCC ON)
if(MSVC)
    add_compile_options(/utf-8 /W4)
endif()
if(MSVC)
    add_compile_options(/utf-8 /W4)
endif()
if(MSVC)
    add_compile_options(/utf-8 /W4)
endif()

find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)

qt_add_executable(qt_learning_demo
    src/main.cpp
    src/mainwindow.h
    src/mainwindow.cpp
    src/paintwidget.h
    src/paintwidget.cpp
)
target_link_libraries(qt_learning_demo PRIVATE Qt6::Widgets)

# Copy deployment files from the selected Qt kit beside Windows executables.
if(WIN32)
    get_target_property(_qt_qmake Qt6::qmake IMPORTED_LOCATION)
    get_filename_component(_qt_bin_dir "${_qt_qmake}" DIRECTORY)
    find_program(QT_LEARNING_WINDEPLOYQT windeployqt HINTS "${_qt_bin_dir}" NO_DEFAULT_PATH)
    if(NOT QT_LEARNING_WINDEPLOYQT)
        message(FATAL_ERROR "windeployqt is missing from this Qt kit; install the Qt deployment tools.")
    endif()
endif()
function(deploy_qt_learning_target target)
    if(WIN32)
        set(_qml_args)
        if(ARGC GREATER 1)
            list(APPEND _qml_args --qmldir "${ARGV1}")
        endif()
        add_custom_command(TARGET ${target} POST_BUILD
            COMMAND "${QT_LEARNING_WINDEPLOYQT}" --no-translations ${_qml_args} "$<TARGET_FILE:${target}>"
            VERBATIM)
    endif()
endfunction()
deploy_qt_learning_target(qt_learning_demo)

# Copy deployment files from the selected Qt kit beside Windows executables.
if(WIN32)
    get_target_property(_qt_qmake Qt6::qmake IMPORTED_LOCATION)
    get_filename_component(_qt_bin_dir "${_qt_qmake}" DIRECTORY)
    find_program(QT_LEARNING_WINDEPLOYQT windeployqt HINTS "${_qt_bin_dir}" NO_DEFAULT_PATH)
    if(NOT QT_LEARNING_WINDEPLOYQT)
        message(FATAL_ERROR "windeployqt is missing from this Qt kit; install the Qt deployment tools.")
    endif()
endif()
function(deploy_qt_learning_target target)
    if(WIN32)
        add_custom_command(TARGET ${target} POST_BUILD
            COMMAND "${QT_LEARNING_WINDEPLOYQT}" --no-translations
                "$<TARGET_FILE:${target}>"
            VERBATIM)
    endif()
endfunction()
deploy_qt_learning_target(qt_learning_demo)

# On Windows, copy the Qt runtime and plugins beside each executable.
# This uses the selected kit instead of a machine-specific Qt installation path.
if(WIN32)
    get_target_property(_qt_qmake Qt6::qmake IMPORTED_LOCATION)
    get_filename_component(_qt_bin_dir "${_qt_qmake}" DIRECTORY)
    find_program(QT_LEARNING_WINDEPLOYQT windeployqt HINTS "${_qt_bin_dir}" NO_DEFAULT_PATH)
    if(NOT QT_LEARNING_WINDEPLOYQT)
        message(FATAL_ERROR "windeployqt is missing from this Qt kit; install the Qt deployment tools.")
    endif()
endif()

function(deploy_qt_learning_target target)
    if(WIN32)
        add_custom_command(TARGET ${target} POST_BUILD
            COMMAND "${QT_LEARNING_WINDEPLOYQT}" --no-translations --qmldir "${CMAKE_CURRENT_FUNCTION_LIST_DIR}/labs/quick"
                "$<TARGET_FILE:${target}>"
            VERBATIM)
    endif()
endfunction()
deploy_qt_learning_target(qt_learning_demo)

option(BUILD_NETWORK_LAB "Build the Qt Network lesson" OFF)
option(BUILD_SQL_LAB "Build the Qt SQL lesson" OFF)
option(BUILD_THREADS_LAB "Build the Qt Threads lesson" OFF)
option(BUILD_QUICK_LAB "Build the Qt Quick lesson" OFF)

if(BUILD_NETWORK_LAB)
    find_package(Qt6 6.5 REQUIRED COMPONENTS Network)
    qt_add_executable(qt_network_lab labs/network/main.cpp)
    target_link_libraries(qt_network_lab PRIVATE Qt6::Widgets Qt6::Network)
    deploy_qt_learning_target(qt_network_lab)
    deploy_qt_learning_target(qt_network_lab)
    deploy_qt_learning_target(qt_network_lab)
endif()

if(BUILD_SQL_LAB)
    find_package(Qt6 6.5 REQUIRED COMPONENTS Sql)
    qt_add_executable(qt_sql_lab labs/sql/main.cpp)
    target_link_libraries(qt_sql_lab PRIVATE Qt6::Widgets Qt6::Sql)
    deploy_qt_learning_target(qt_sql_lab)
    deploy_qt_learning_target(qt_sql_lab)
    deploy_qt_learning_target(qt_sql_lab)
endif()

if(BUILD_THREADS_LAB)
    qt_add_executable(qt_threads_lab
        labs/threads/main.cpp
        labs/threads/worker.h
        labs/threads/worker.cpp
    )
    target_link_libraries(qt_threads_lab PRIVATE Qt6::Widgets)
    deploy_qt_learning_target(qt_threads_lab)
    deploy_qt_learning_target(qt_threads_lab)
    deploy_qt_learning_target(qt_threads_lab)
endif()

if(BUILD_QUICK_LAB)
    find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml)
    add_subdirectory(labs/quick)
endif()




