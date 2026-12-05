cmake_minimum_required(VERSION 3.20)
project(CppFileIOPractice LANGUAGES CXX)
include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")

# 本项目无需 GoogleTest，也无需从网络下载任何库。
# 所有目标使用 C++17，可通过 Visual Studio 的“打开文件夹”直接配置。
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set_property(GLOBAL PROPERTY USE_FOLDERS ON)
find_package(Threads REQUIRED)

# 只提供路径，避免练习依赖启动工作目录。Windows 中文路径使用 UTF-8 转 path。
set(IO_DATA_DIR "${CMAKE_CURRENT_SOURCE_DIR}/data")
set(IO_OUTPUT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/sandbox")
configure_file(cmake/practice_paths.h.in generated/practice_paths.h @ONLY)
file(MAKE_DIRECTORY "${IO_OUTPUT_DIR}")

# 未写 main 的题目没有可执行程序；因此不加入默认的“全部生成”。
# 选择并完成某题后，单独生成对应目标即可。
add_custom_target(practice_ready ALL
    COMMAND ${CMAKE_COMMAND} -E echo "Practice project configured. Implement an exercise and build its ioNN target."
    VERBATIM
)

function(add_io_exercise target source stage)
    add_executable(${target} EXCLUDE_FROM_ALL ${source} ../common/console_utf8.cpp)
    target_include_directories(${target} PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/generated")
    target_link_libraries(${target} PRIVATE Threads::Threads)
    if(MSVC)
        # 中文注释和源字符串按 UTF-8 编译；打开合理警告，不用警告即错误限制初学者。
        target_compile_options(${target} PRIVATE /utf-8 /W4 /permissive-)
        target_compile_definitions(${target} PRIVATE NOMINMAX WIN32_LEAN_AND_MEAN UNICODE _UNICODE)
    else()
        target_compile_options(${target} PRIVATE -Wall -Wextra -Wpedantic)
    endif()
    set_target_properties(${target} PROPERTIES
        FOLDER "${stage}"
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin/$<CONFIG>"
        VS_DEBUGGER_WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}"
    )
endfunction()

add_io_exercise(io01_write_text exercises/01_write_text.cpp stage1)
add_io_exercise(io02_read_lines exercises/02_read_lines.cpp stage1)
add_io_exercise(io03_append_modes exercises/03_append_modes.cpp stage1)
add_io_exercise(io04_formatted_input exercises/04_formatted_input.cpp stage1)
add_io_exercise(io05_stream_states exercises/05_stream_states.cpp stage2)
add_io_exercise(io06_raii_exceptions exercises/06_raii_exceptions.cpp stage2)
add_io_exercise(io07_binary_copy exercises/07_binary_copy.cpp stage2)
add_io_exercise(io08_seek_records exercises/08_seek_records.cpp stage2)
add_io_exercise(io09_paths_directories exercises/09_paths_directories.cpp stage3)
add_io_exercise(io10_traverse_filter exercises/10_traverse_filter.cpp stage3)
add_io_exercise(io11_utf8_newlines exercises/11_utf8_newlines.cpp stage3)
add_io_exercise(io12_csv_parser exercises/12_csv_parser.cpp stage3)
add_io_exercise(io13_config_parser exercises/13_config_parser.cpp stage4)
add_io_exercise(io14_binary_protocol exercises/14_binary_protocol.cpp stage4)
add_io_exercise(io15_external_sort exercises/15_external_sort.cpp stage4)
add_io_exercise(io16_log_rotation exercises/16_log_rotation.cpp stage4)
add_io_exercise(io17_safe_replace exercises/17_safe_replace.cpp stage5)
add_io_exercise(io18_concurrent_pipeline exercises/18_concurrent_pipeline.cpp stage5)
add_io_exercise(io19_windows_mapping exercises/19_windows_mapping.cpp stage5)
add_io_exercise(io20_durability exercises/20_durability.cpp stage5)
add_io_exercise(io21_hostile_input exercises/21_hostile_input.cpp stage6)
add_io_exercise(io22_io_benchmark exercises/22_io_benchmark.cpp stage6)
add_io_exercise(io23_capstone_sync exercises/23_capstone_sync.cpp stage6)
add_io_exercise(io24_capstone_store exercises/24_capstone_store.cpp stage6)
