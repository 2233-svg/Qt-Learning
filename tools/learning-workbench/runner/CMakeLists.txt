cmake_minimum_required(VERSION 3.21)
project(learning_exercise LANGUAGES CXX)

get_filename_component(repository "${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)
include("${repository}/common/Utf8.cmake")
find_package(Threads REQUIRED)
set(IO_DATA_DIR "${repository}/05-cpp-file-io-practice/data")
set(IO_OUTPUT_DIR "${CMAKE_BINARY_DIR}/../sandbox")
file(MAKE_DIRECTORY "${IO_OUTPUT_DIR}")
configure_file("${repository}/05-cpp-file-io-practice/cmake/practice_paths.h.in"
    "${CMAKE_CURRENT_BINARY_DIR}/practice_paths.h" @ONLY)

add_executable(exercise "${EXERCISE_SOURCE}" ${EXERCISE_EXTRA_SOURCES})
set_target_properties(exercise PROPERTIES
    CXX_STANDARD "${EXERCISE_STANDARD}" CXX_STANDARD_REQUIRED ON CXX_EXTENSIONS OFF
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin/$<CONFIG>")
target_include_directories(exercise PRIVATE
    "${CMAKE_CURRENT_BINARY_DIR}"
    "${repository}/tools/learning-workbench"
    "${repository}/common"
    "${repository}/03-cpp-data-structures-and-algorithms/workbench/src"
    ${EXERCISE_INCLUDE})
target_link_libraries(exercise PRIVATE Threads::Threads)
if(MSVC)
    target_compile_options(exercise PRIVATE /Zc:__cplusplus)
endif()
if(WIN32 AND EXERCISE_SOCKETS)
    target_link_libraries(exercise PRIVATE ws2_32)
endif()

if(EXERCISE_QT)
    include("${repository}/cmake/QtLearningQt.cmake")
    find_package(Qt6 6.5 REQUIRED COMPONENTS ${EXERCISE_QT})
    foreach(module IN LISTS EXERCISE_QT)
        target_link_libraries(exercise PRIVATE Qt6::${module})
    endforeach()
    if(EXERCISE_WIDGET_PREVIEW AND "Widgets" IN_LIST EXERCISE_QT)
        target_sources(exercise PRIVATE widget_observer.cpp)
    endif()
    if(EXERCISE_AUTOMOC)
        set_target_properties(exercise PROPERTIES AUTOMOC ON)
    endif()
    if(EXERCISE_SHADERS)
        find_path(EXERCISE_VULKAN_HEADERS vulkan/vulkan.h HINTS
            "$ENV{VULKAN_SDK}/Include" "$ENV{VULKAN_SDK}/include"
            "${repository}/.build/optional-deps/Vulkan-Headers-1.3.290/include" REQUIRED)
        include("${repository}/17-qt-desktop-to-gpu/cmake/triangle_shaders.cmake")
        list(GET EXERCISE_SHADERS 0 vertex_shader)
        list(GET EXERCISE_SHADERS 1 fragment_shader)
        course_triangle_shaders(exercise "${EXERCISE_VULKAN_HEADERS}" "${vertex_shader}" "${fragment_shader}")
    endif()
endif()

if(EXERCISE_GTEST)
    find_package(GTest 1.14 CONFIG QUIET)
    if(NOT GTest_FOUND)
        include(FetchContent)
        if(DEFINED ENV{QT_LEARNING_GOOGLETEST_SOURCE} AND NOT DEFINED FETCHCONTENT_SOURCE_DIR_GOOGLETEST)
            set(FETCHCONTENT_SOURCE_DIR_GOOGLETEST "$ENV{QT_LEARNING_GOOGLETEST_SOURCE}")
        endif()
        set(BUILD_GMOCK OFF CACHE BOOL "" FORCE)
        set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
        FetchContent_Declare(googletest
            URL https://codeload.github.com/google/googletest/zip/refs/tags/v1.14.0
            DOWNLOAD_EXTRACT_TIMESTAMP TRUE)
        FetchContent_MakeAvailable(googletest)
    endif()
    target_link_libraries(exercise PRIVATE GTest::gtest_main)
    if(MSVC)
        target_sources(exercise PRIVATE gtest_runtime.cpp)
    endif()
endif()
