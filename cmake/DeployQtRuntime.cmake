if(NOT EXISTS "${QT_LEARNING_WINDEPLOYQT}" OR
   NOT EXISTS "${QT_LEARNING_EXECUTABLE}")
    message(FATAL_ERROR "Qt runtime deployment tools or target executable are unavailable.")
endif()

set(_qt_learning_deploy_arguments --no-translations)
if(QT_LEARNING_DEPLOY_OPTION_COUNT GREATER 0)
    math(EXPR _qt_learning_last_deploy_option
        "${QT_LEARNING_DEPLOY_OPTION_COUNT} - 1")
    foreach(_qt_learning_option_index RANGE 0 ${_qt_learning_last_deploy_option})
        set(_qt_learning_option_variable
            "QT_LEARNING_DEPLOY_OPTION_${_qt_learning_option_index}")
        list(APPEND _qt_learning_deploy_arguments "${${_qt_learning_option_variable}}")
    endforeach()
endif()
if(QT_LEARNING_CONFIGURATION STREQUAL "Debug")
    list(APPEND _qt_learning_deploy_arguments --debug)
elseif(QT_LEARNING_CONFIGURATION STREQUAL "Release")
    list(APPEND _qt_learning_deploy_arguments --release)
    if(IS_DIRECTORY "${QT_LEARNING_RUNTIME_SOURCE}")
        list(APPEND _qt_learning_deploy_arguments --no-compiler-runtime)
    endif()
endif()
list(APPEND _qt_learning_deploy_arguments "${QT_LEARNING_EXECUTABLE}")

execute_process(
    COMMAND "${QT_LEARNING_WINDEPLOYQT}" ${_qt_learning_deploy_arguments}
    RESULT_VARIABLE _qt_learning_deploy_result)
if(NOT _qt_learning_deploy_result EQUAL 0)
    message(FATAL_ERROR "windeployqt failed with exit code ${_qt_learning_deploy_result}.")
endif()

if("qtposition_nmea" IN_LIST _qt_learning_deploy_arguments)
    file(REMOVE
        "${QT_LEARNING_RUNTIME_DESTINATION}/position/qtposition_nmea.dll"
        "${QT_LEARNING_RUNTIME_DESTINATION}/position/qtposition_nmead.dll")
endif()

if(QT_LEARNING_CONFIGURATION STREQUAL "Release" AND
   IS_DIRECTORY "${QT_LEARNING_RUNTIME_SOURCE}")
    file(GLOB _qt_learning_runtime_libraries
        "${QT_LEARNING_RUNTIME_SOURCE}/*.dll")
    if(NOT _qt_learning_runtime_libraries)
        message(FATAL_ERROR "No MSVC runtime DLLs were found in the selected redist directory.")
    endif()
    file(COPY ${_qt_learning_runtime_libraries}
        DESTINATION "${QT_LEARNING_RUNTIME_DESTINATION}")
endif()
