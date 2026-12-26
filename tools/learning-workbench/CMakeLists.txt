cmake_minimum_required(VERSION 3.21)
project(learning_workbench LANGUAGES CXX)

include(CTest)
get_filename_component(repository "${CMAKE_CURRENT_LIST_DIR}/../.." ABSOLUTE)
include("${repository}/common/Utf8.cmake")
include("${repository}/cmake/QtLearningQt.cmake")
find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)

set(dsa "${repository}/03-cpp-data-structures-and-algorithms/workbench/src")
add_library(learning_workspace STATIC workspace.cpp lesson_catalog.cpp git_practice.cpp gtest_results.cpp io_cards.cpp
    concurrency_view.cpp concurrency_sample.cpp io_process_view.cpp course_evidence.cpp widget_preview.cpp
    "${dsa}/code_editor.cpp" "${dsa}/visual_canvas.cpp")
target_compile_features(learning_workspace PUBLIC cxx_std_20)
target_include_directories(learning_workspace PUBLIC "${dsa}" "${CMAKE_CURRENT_SOURCE_DIR}")
target_link_libraries(learning_workspace PUBLIC Qt6::Widgets)
if(WIN32)
    target_link_libraries(learning_workspace PRIVATE psapi)
endif()
target_compile_definitions(learning_workspace PRIVATE
    LEARNING_REPOSITORY="${repository}"
    LEARNING_CMAKE="${CMAKE_COMMAND}"
    LEARNING_GENERATOR="${CMAKE_GENERATOR}"
    LEARNING_PLATFORM="${CMAKE_GENERATOR_PLATFORM}"
    LEARNING_TOOLSET="${CMAKE_GENERATOR_TOOLSET}"
    LEARNING_COMPILER="${CMAKE_CXX_COMPILER}"
    LEARNING_MAKE_PROGRAM="${CMAKE_MAKE_PROGRAM}"
    LEARNING_QT_KIT="${QT_LEARNING_QT_PREFIX}")
if(MSVC AND CMAKE_GENERATOR_INSTANCE AND NOT DEFINED ENV{VCINSTALLDIR})
    set(ENV{VCINSTALLDIR} "${CMAKE_GENERATOR_INSTANCE}/VC/")
endif()
function(add_practice_executable course)
    set(app "${course}_practice")
    add_executable(${app} WIN32 main.cpp)
    target_compile_definitions(${app} PRIVATE PRACTICE_COURSE_ID="${course}")
    set_target_properties(${app} PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/$<CONFIG>")
    target_link_libraries(${app} PRIVATE learning_workspace)
endfunction()

if(PRACTICE_COURSE)
    add_practice_executable("${PRACTICE_COURSE}")
    set(app "${PRACTICE_COURSE}_practice")
    qt_learning_deploy_runtime(${app})
elseif(BUILD_TESTING)
    file(READ "${CMAKE_CURRENT_LIST_DIR}/catalog.json" courses)
    string(JSON count LENGTH "${courses}")
    math(EXPR last "${count} - 1")
    foreach(index RANGE ${last})
        string(JSON path ERROR_VARIABLE no_path GET "${courses}" ${index} workbench)
        if(no_path STREQUAL "NOTFOUND")
            string(JSON id GET "${courses}" ${index} id)
            add_practice_executable("${id}")
            add_test(NAME "practice_start_${id}" COMMAND "${id}_practice" --verify-startup)
            set_tests_properties("practice_start_${id}" PROPERTIES TIMEOUT 20
                ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_PLUGIN_PATH=${QT_LEARNING_QT_PREFIX}/plugins")
        endif()
    endforeach()
    qt_learning_deploy_runtime(git_practice)
    add_executable(learning_workbench_check tests.cpp)
    target_link_libraries(learning_workbench_check PRIVATE learning_workspace)
    add_test(NAME learning_workbench_check COMMAND learning_workbench_check)
    set_tests_properties(learning_workbench_check PROPERTIES TIMEOUT 300
        ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_PLUGIN_PATH=${QT_LEARNING_QT_PREFIX}/plugins")
    add_executable(git_practice_check git_practice_test.cpp)
    target_link_libraries(git_practice_check PRIVATE learning_workspace)
    add_test(NAME git_practice_check COMMAND git_practice_check)
    set_tests_properties(git_practice_check PROPERTIES TIMEOUT 90
        ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_PLUGIN_PATH=${QT_LEARNING_QT_PREFIX}/plugins")
    add_executable(project_preview_check project_preview_test.cpp)
    target_link_libraries(project_preview_check PRIVATE learning_workspace)
    add_test(NAME project_preview_check COMMAND project_preview_check)
    set_tests_properties(project_preview_check PROPERTIES TIMEOUT 210
        ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_PLUGIN_PATH=${QT_LEARNING_QT_PREFIX}/plugins")
endif()
