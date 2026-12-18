include("${CMAKE_CURRENT_LIST_DIR}/../../../cmake/QtLearningQt.cmake")
find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml)
qt_policy(SET QTP0001 NEW)

qt_add_executable(qt_quick_lab main.cpp)
qt_add_qml_module(qt_quick_lab
    URI QtLearning
    VERSION 1.0
    QML_FILES Main.qml
    NO_IMPORT_SCAN
)
target_link_libraries(qt_quick_lab PRIVATE Qt6::Quick Qt6::Qml)
deploy_qt_learning_target(qt_quick_lab "${CMAKE_CURRENT_SOURCE_DIR}")
deploy_qt_learning_target(qt_quick_lab)
