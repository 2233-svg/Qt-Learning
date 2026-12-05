cmake_minimum_required(VERSION 3.20)

project(GTestLearningDemos LANGUAGES CXX)
include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")

# 统一使用 C++17。Visual Studio 会根据这个设置选择相应的编译标准。
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Windows 下让 GoogleTest 与 Visual Studio 默认的动态运行库设置保持一致，避免链接冲突。
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)

# 第一次配置时通过 FetchContent 下载 GoogleTest；之后 CMake 会复用下载内容。
# 因此首次配置需要网络连接。
include(FetchContent)
FetchContent_Declare(
    googletest
    URL https://github.com/google/googletest/archive/refs/tags/v1.14.0.zip
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
)
FetchContent_MakeAvailable(googletest)

enable_testing()

# 所有练习放在一个可执行文件中，每个测试源文件聚焦一个主题。
add_executable(gtest_learning_demos
    ../common/console_utf8.cpp
    tests/test_assertions.cpp
    tests/test_fixture.cpp
    tests/test_parameterized.cpp
    tests/test_trace_and_exceptions.cpp
)

target_link_libraries(gtest_learning_demos PRIVATE GTest::gtest_main)

# 源文件使用 UTF-8 编码，显式告知 MSVC，确保中文注释和字符串可正确编译。
if(MSVC)
    target_compile_options(gtest_learning_demos PRIVATE /utf-8)
endif()

# 将整个测试程序注册到 CTest。这样在含中文的 Windows 路径下，也不依赖
# GoogleTest 测试发现脚本临时生成清单文件时的系统代码页转换。
add_test(NAME gtest_learning_demos COMMAND gtest_learning_demos)
