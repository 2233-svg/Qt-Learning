cmake_minimum_required(VERSION 3.21)

project(PriceMonitor VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Core Widgets Network Sql)

add_library(price_monitor_core
    src/price_types.cpp
    src/price_types.h
    src/url_parser.cpp
    src/url_parser.h
    src/price_parser.cpp
    src/price_parser.h
    src/price_fetcher.cpp
    src/price_fetcher.h
    src/sqlite_store.cpp
    src/sqlite_store.h
)

target_include_directories(price_monitor_core PUBLIC src)
target_link_libraries(price_monitor_core PUBLIC Qt6::Core Qt6::Network Qt6::Sql)

add_executable(price_monitor
    src/main.cpp
    src/mainwindow.cpp
    src/mainwindow.h
)
target_link_libraries(price_monitor PRIVATE price_monitor_core Qt6::Widgets)

enable_testing()
add_executable(price_monitor_url_tests tests/url_parser_tests.cpp)
target_link_libraries(price_monitor_url_tests PRIVATE price_monitor_core Qt6::Core)
add_test(NAME price_monitor_url_tests COMMAND price_monitor_url_tests)

add_executable(price_monitor_parser_tests tests/price_parser_tests.cpp)
target_link_libraries(price_monitor_parser_tests PRIVATE price_monitor_core Qt6::Core)
add_test(NAME price_monitor_parser_tests COMMAND price_monitor_parser_tests)

add_executable(price_monitor_store_tests tests/store_tests.cpp)
target_link_libraries(price_monitor_store_tests PRIVATE price_monitor_core Qt6::Core Qt6::Sql)
add_test(NAME price_monitor_store_tests COMMAND price_monitor_store_tests)

if(WIN32)
    get_filename_component(QT_INSTALL_PREFIX "${Qt6_DIR}/../../../" ABSOLUTE)
    set_tests_properties(price_monitor_url_tests price_monitor_parser_tests price_monitor_store_tests
        PROPERTIES ENVIRONMENT "PATH=${QT_INSTALL_PREFIX}/bin")
endif()
