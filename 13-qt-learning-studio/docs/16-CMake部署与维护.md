# 第 16 课：最终 target、选修模块与部署

最后把前面逐课手敲的代码组织成可维护 CMake target。分层不是为了让目录看起来复杂，而是为了表达依赖方向：领域不依赖 UI；application 依赖领域和端口；基础设施实现端口；Widgets/QML 是可替换前端。

## 1. 最终 CMakeLists.txt

将项目根 `CMakeLists.txt` 替换为下面的完整文件。源文件列表是明确的；CMake 不用递归 glob，以免新增文件未审查就自动进入产品。

```cmake
cmake_minimum_required(VERSION 3.21)

project(QtLearningStudio
    VERSION 0.1.0
    DESCRIPTION "A from-scratch Qt Widgets learning project"
    LANGUAGES CXX
)

include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")
include(CTest)
include(GNUInstallDirs)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTORCC ON)

if(MSVC)
    add_compile_options(/utf-8 /W4)
endif()

find_package(Qt6 6.5 REQUIRED COMPONENTS Core Widgets)
find_package(Qt6 6.5 QUIET COMPONENTS Network)
find_package(Qt6 6.5 QUIET COMPONENTS Sql)

option(STUDIO_BUILD_TESTS "Build automated tests" ON)
option(STUDIO_BUILD_QUICK_LAB "Build the optional Qt Quick comparison app" OFF)
option(STUDIO_BUILD_MODERN_CPP_LABS "Build optional C++20/23 exercises" OFF)
option(STUDIO_BUILD_BENCHMARKS "Build the search-index benchmark" OFF)

add_library(studio_domain STATIC
    src/domain/chat/message.cpp
    src/domain/chat/message.h
    src/domain/chat/conversation.cpp
    src/domain/chat/conversation.h
    src/domain/study/study_task.cpp
    src/domain/study/study_task.h
)
target_include_directories(studio_domain PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/src")

add_library(studio_application STATIC
    src/application/use_cases/send_message_use_case.cpp
    src/application/use_cases/send_message_use_case.h
    src/application/ports/chat_completion_port.h
    src/application/ports/conversation_repository.h
)
target_include_directories(studio_application PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/src")
target_link_libraries(studio_application PUBLIC studio_domain)

add_library(studio_infrastructure_core STATIC
    src/infrastructure/persistence/json_conversation_codec.cpp
    src/infrastructure/persistence/json_conversation_codec.h
    src/infrastructure/persistence/json_conversation_repository.cpp
    src/infrastructure/persistence/json_conversation_repository.h
    src/infrastructure/catalog/course_search_index.cpp
    src/infrastructure/catalog/course_search_index.h
    src/application/tasks/course_index_controller.cpp
    src/application/tasks/course_index_controller.h
)
target_include_directories(studio_infrastructure_core PUBLIC
    "${CMAKE_CURRENT_SOURCE_DIR}/src"
)
target_link_libraries(studio_infrastructure_core PUBLIC studio_domain Qt6::Core)

if(Qt6Network_FOUND)
    add_library(studio_infrastructure_network STATIC
        src/infrastructure/ai/http_chat_completion_provider.cpp
        src/infrastructure/ai/http_chat_completion_provider.h
        src/infrastructure/security/http_security_policy.cpp
        src/infrastructure/security/http_security_policy.h
        src/infrastructure/security/environment_credential_source.cpp
        src/infrastructure/security/environment_credential_source.h
    )
    target_include_directories(studio_infrastructure_network PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/src"
    )
    target_link_libraries(studio_infrastructure_network PUBLIC
        studio_application Qt6::Core Qt6::Network
    )
else()
    message(STATUS "Qt Network not found: the offline Widgets app remains available")
endif()

if(Qt6Sql_FOUND)
    add_library(studio_infrastructure_sqlite STATIC
        src/infrastructure/persistence/sqlite_conversation_repository.cpp
        src/infrastructure/persistence/sqlite_conversation_repository.h
        src/infrastructure/persistence/sqlite_study_progress_repository.cpp
        src/infrastructure/persistence/sqlite_study_progress_repository.h
    )
    target_include_directories(studio_infrastructure_sqlite PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/src"
    )
    target_link_libraries(studio_infrastructure_sqlite PUBLIC
        studio_application studio_domain Qt6::Core Qt6::Sql
    )
else()
    message(STATUS "Qt Sql not found: JSON export and the offline app remain available")
endif()

add_library(studio_presentation STATIC
    src/presentation/shell/main_window.cpp
    src/presentation/shell/main_window.h
    src/presentation/widgets/controls/painted_button.cpp
    src/presentation/widgets/controls/painted_button.h
    src/presentation/widgets/navigation/sidebar_widget.cpp
    src/presentation/widgets/navigation/sidebar_widget.h
    src/presentation/widgets/conversation/message_bubble.cpp
    src/presentation/widgets/conversation/message_bubble.h
    src/presentation/widgets/composer/composer_widget.cpp
    src/presentation/widgets/composer/composer_widget.h
    src/presentation/widgets/materials/course_filter_model.cpp
    src/presentation/widgets/materials/course_filter_model.h
    src/presentation/widgets/materials/course_item_delegate.cpp
    src/presentation/widgets/materials/course_item_delegate.h
    src/presentation/widgets/materials/materials_panel.cpp
    src/presentation/widgets/materials/materials_panel.h
)
target_include_directories(studio_presentation PUBLIC
    "${CMAKE_CURRENT_SOURCE_DIR}/src"
)
target_link_libraries(studio_presentation PUBLIC
    studio_application studio_domain Qt6::Widgets
)

add_executable(qt_learning_studio WIN32
    src/app/main.cpp
)
target_link_libraries(qt_learning_studio PRIVATE
    studio_presentation studio_application studio_domain studio_infrastructure_core
)
if(TARGET studio_infrastructure_network)
    target_link_libraries(qt_learning_studio PRIVATE studio_infrastructure_network)
endif()
if(TARGET studio_infrastructure_sqlite)
    target_link_libraries(qt_learning_studio PRIVATE studio_infrastructure_sqlite)
endif()

if(STUDIO_BUILD_TESTS AND BUILD_TESTING)
    find_package(Qt6 6.5 QUIET COMPONENTS Test)
    if(Qt6Test_FOUND)
        add_executable(tst_domain tests/unit/tst_domain.cpp)
        target_link_libraries(tst_domain PRIVATE studio_domain Qt6::Test)
        add_test(NAME domain COMMAND tst_domain)

        add_executable(tst_json_codec tests/integration/tst_json_codec.cpp)
        target_link_libraries(tst_json_codec PRIVATE
            studio_infrastructure_core studio_domain Qt6::Test
        )
        add_test(NAME json_codec COMMAND tst_json_codec)

        add_executable(tst_painted_button tests/ui/tst_painted_button.cpp)
        target_link_libraries(tst_painted_button PRIVATE studio_presentation Qt6::Test)
        add_test(NAME painted_button COMMAND tst_painted_button)
        set_tests_properties(painted_button PROPERTIES
            ENVIRONMENT "QT_QPA_PLATFORM=offscreen"
        )
    else()
        message(STATUS "Qt Test not found: test targets are skipped")
    endif()
endif()

if(STUDIO_BUILD_MODERN_CPP_LABS)
    add_subdirectory(labs/modern-cpp)
endif()

if(STUDIO_BUILD_BENCHMARKS)
    add_executable(studio_search_benchmark
        labs/benchmarks/search_benchmark.cpp
    )
    target_link_libraries(studio_search_benchmark PRIVATE
        studio_infrastructure_core Qt6::Core
    )
endif()

if(STUDIO_BUILD_QUICK_LAB)
    find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml QuickControls2)
    qt_policy(SET QTP0001 NEW)
    qt_policy(SET QTP0004 NEW)
    set_source_files_properties(labs/quick/Main.qml PROPERTIES
        QT_RESOURCE_ALIAS "Main.qml"
    )
    qt_add_executable(studio_quick_lab
        labs/quick/main.cpp
        labs/quick/study_bridge.cpp
        labs/quick/study_bridge.h
    )
    qt_add_qml_module(studio_quick_lab
        URI StudioQuickLab
        VERSION 1.0
        QML_FILES labs/quick/Main.qml
    )
    target_include_directories(studio_quick_lab PRIVATE labs/quick)
    target_link_libraries(studio_quick_lab PRIVATE
        Qt6::Quick Qt6::Qml Qt6::QuickControls2
    )
endif()

install(TARGETS qt_learning_studio
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
)
```

## 2. 维护边界

- `studio_domain` 不依赖 Widgets、Network 或 Sql。
- `studio_application` 依赖端口，不依赖具体 HTTP/SQL 类。
- Network/Sql/Quick 都是可选模块；缺少某个 SDK 时，基础 Widgets 目标仍可配置。
- 测试默认不访问网络，不需要 API key。
- 本机绝对路径只在被忽略的 `CMakeUserPresets.json`，可移植 preset 不写个人安装路径。

## 3. 构建、测试与部署

```powershell
cmake --preset qt-mingw-debug -S .\13-qt-learning-studio -DSTUDIO_BUILD_TESTS=ON
cmake --build --preset qt-mingw-debug
ctest --test-dir .\.build\studio-mingw-local --output-on-failure
cmake --install .\.build\studio-mingw-local --prefix .\.build\studio-install
```

Windows 发布包要用和构建 Kit 配套的 `windeployqt` 收集 Qt DLL、平台插件、图像格式插件和 QML 模块；在没有 Qt 安装目录的干净 Windows 账户下启动验证。只看到链接成功不等于部署完成。

## 验收

- 新建构建目录仍可从零配置、构建和测试。
- 只安装 Widgets 时，主程序仍可构建；Network/Sql/Quick 缺失时有清晰状态提示。
- CTest 独立运行、不会污染真实用户配置或数据库。
- 依赖方向与课程架构图相符，公开 include 目录只通过 target 暴露。
- 部署包在无开发 Kit 的环境启动，支持输入法、DPI 和中文路径。
