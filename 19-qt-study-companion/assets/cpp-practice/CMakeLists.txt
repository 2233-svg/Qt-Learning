cmake_minimum_required(VERSION 3.24)
project(CppPractice LANGUAGES CXX)

add_executable(practice main.cpp)
target_compile_features(practice PRIVATE cxx_std_23)
set_target_properties(practice PROPERTIES CXX_EXTENSIONS OFF)
if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    target_compile_options(practice PRIVATE -Wall -Wextra -Wpedantic)
endif()
