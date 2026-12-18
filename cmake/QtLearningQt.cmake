if(DEFINED QT_LEARNING_QT_PREFIX_OVERRIDE AND NOT QT_LEARNING_QT_PREFIX_OVERRIDE STREQUAL "")
    set(_qt_learning_prefix "${QT_LEARNING_QT_PREFIX_OVERRIDE}")
else()
    set(_qt_learning_config "${CMAKE_CURRENT_LIST_DIR}/../tools/qt-toolchain.json")
    if(NOT EXISTS "${_qt_learning_config}")
        message(FATAL_ERROR "Qt-Learning toolchain config is missing: ${_qt_learning_config}")
    endif()

    file(READ "${_qt_learning_config}" _qt_learning_json)
    string(JSON _qt_learning_prefix ERROR_VARIABLE _qt_learning_json_error
        GET "${_qt_learning_json}" qtPrefix)
    if(NOT _qt_learning_json_error STREQUAL "NOTFOUND")
        message(FATAL_ERROR "tools/qt-toolchain.json must contain a string field named qtPrefix.")
    endif()
endif()

if(NOT IS_ABSOLUTE "${_qt_learning_prefix}")
    get_filename_component(_qt_learning_prefix
        "${CMAKE_CURRENT_LIST_DIR}/../${_qt_learning_prefix}" ABSOLUTE)
endif()

set(_qt_learning_config_file "${_qt_learning_prefix}/lib/cmake/Qt6/Qt6Config.cmake")
if(NOT EXISTS "${_qt_learning_config_file}")
    message(FATAL_ERROR
        "Qt6Config.cmake was not found at '${_qt_learning_config_file}'. "
        "Update qtPrefix in tools/qt-toolchain.json to this computer's matching Qt Kit root.")
endif()

set(QT_LEARNING_QT_PREFIX "${_qt_learning_prefix}" CACHE PATH
    "Qt Kit selected by the Qt-Learning toolchain" FORCE)
set(Qt6_DIR "${_qt_learning_prefix}/lib/cmake/Qt6" CACHE PATH
    "Qt 6 package selected by the Qt-Learning toolchain" FORCE)
list(PREPEND CMAKE_PREFIX_PATH "${_qt_learning_prefix}")

message(STATUS "Qt-Learning Qt Kit: ${_qt_learning_prefix}")

function(qt_learning_deploy_runtime target)
    if(WIN32)
        set(_qt_learning_windeployqt "${QT_LEARNING_QT_PREFIX}/bin/windeployqt.exe")
        if(NOT EXISTS "${_qt_learning_windeployqt}")
            message(FATAL_ERROR
                "windeployqt.exe is missing from '${QT_LEARNING_QT_PREFIX}/bin'. "
                "Install the Qt deployment tools for this kit.")
        endif()

        set(_qt_learning_deploy_options --no-translations)
        if(ARGC GREATER 1)
            list(SUBLIST ARGV 1 -1 _qt_learning_extra_options)
            list(APPEND _qt_learning_deploy_options ${_qt_learning_extra_options})
        endif()

        set(_qt_learning_release_crt_directory "")
        if(MSVC AND DEFINED ENV{VCINSTALLDIR})
            file(GLOB _qt_learning_crt_candidates LIST_DIRECTORIES true
                "$ENV{VCINSTALLDIR}/Redist/MSVC/*/x64/Microsoft.VC*.CRT")
            list(SORT _qt_learning_crt_candidates COMPARE NATURAL ORDER DESCENDING)
            foreach(_qt_learning_crt_candidate IN LISTS _qt_learning_crt_candidates)
                if(EXISTS "${_qt_learning_crt_candidate}/vcruntime140.dll" AND
                   EXISTS "${_qt_learning_crt_candidate}/msvcp140.dll")
                    set(_qt_learning_release_crt_directory "${_qt_learning_crt_candidate}")
                    break()
                endif()
            endforeach()
        endif()
        if(_qt_learning_release_crt_directory)
            list(APPEND _qt_learning_deploy_options
                "$<$<CONFIG:Release>:--no-compiler-runtime>")
        endif()

        set(_qt_learning_deploy_option_arguments)
        set(_qt_learning_deploy_option_count 0)
        foreach(_qt_learning_deploy_option IN LISTS _qt_learning_extra_options)
            list(APPEND _qt_learning_deploy_option_arguments
                "-DQT_LEARNING_DEPLOY_OPTION_${_qt_learning_deploy_option_count}=${_qt_learning_deploy_option}")
            math(EXPR _qt_learning_deploy_option_count
                "${_qt_learning_deploy_option_count} + 1")
        endforeach()
        add_custom_command(TARGET ${target} POST_BUILD
            COMMAND "${CMAKE_COMMAND}"
                "-DQT_LEARNING_WINDEPLOYQT=${_qt_learning_windeployqt}"
                "-DQT_LEARNING_DEPLOY_OPTION_COUNT=${_qt_learning_deploy_option_count}"
                ${_qt_learning_deploy_option_arguments}
                "-DQT_LEARNING_EXECUTABLE=$<TARGET_FILE:${target}>"
                "-DQT_LEARNING_RUNTIME_SOURCE=${_qt_learning_release_crt_directory}"
                "-DQT_LEARNING_RUNTIME_DESTINATION=$<TARGET_FILE_DIR:${target}>"
                "-DQT_LEARNING_CONFIGURATION=$<CONFIG>"
                -P "${CMAKE_CURRENT_FUNCTION_LIST_DIR}/DeployQtRuntime.cmake"
            VERBATIM)
    endif()
endfunction()
