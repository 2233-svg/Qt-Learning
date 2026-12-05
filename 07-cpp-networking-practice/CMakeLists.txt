cmake_minimum_required(VERSION 3.16)
project(cpp_networking_practice LANGUAGES CXX)
include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
find_package(Threads REQUIRED)

add_library(net_common INTERFACE)
target_include_directories(net_common INTERFACE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(net_common INTERFACE Threads::Threads)
if(WIN32)
  target_link_libraries(net_common INTERFACE ws2_32)
endif()

foreach(target tcp_echo_server tcp_echo_client udp_echo_server udp_echo_client
               framed_tcp_server framed_tcp_client threaded_tcp_server dns_lookup)
  add_executable(${target} src/${target}.cpp)
  target_link_libraries(${target} PRIVATE net_common)
endforeach()
