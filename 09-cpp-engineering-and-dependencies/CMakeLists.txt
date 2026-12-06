cmake_minimum_required(VERSION 3.24)
project(CppPracticeCore VERSION 1.0.0 LANGUAGES CXX)
include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")
include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

option(PRACTICE_ENABLE_ASAN "Enable AddressSanitizer where supported" OFF)
option(PRACTICE_BUILD_BENCHMARK "Build the simple benchmark executable" ON)
option(PRACTICE_FETCH_GTEST "Fetch GoogleTest for the optional test example" OFF)

add_library(practice_core src/math.cpp)
add_library(practice::core ALIAS practice_core)
target_compile_features(practice_core PUBLIC cxx_std_20)
target_include_directories(practice_core PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
set_target_properties(practice_core PROPERTIES CXX_EXTENSIONS OFF EXPORT_NAME core)
if(MSVC)
  target_compile_options(practice_core PRIVATE /W4 /utf-8)
else()
  target_compile_options(practice_core PRIVATE -Wall -Wextra -Wpedantic)
endif()
if(PRACTICE_ENABLE_ASAN)
  if(MSVC)
    target_compile_options(practice_core PUBLIC /fsanitize=address)
  elseif(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
    target_compile_options(practice_core PUBLIC -fsanitize=address,undefined -fno-omit-frame-pointer)
    target_link_options(practice_core PUBLIC -fsanitize=address,undefined)
  endif()
endif()

add_executable(core_consumer examples/consumer.cpp)
target_sources(core_consumer PRIVATE ../common/console_utf8.cpp)
target_link_libraries(core_consumer PRIVATE practice::core)
add_executable(core_tests tests/core_tests.cpp)
target_sources(core_tests PRIVATE ../common/console_utf8.cpp)
target_link_libraries(core_tests PRIVATE practice::core)
enable_testing()
add_test(NAME core_unit_tests COMMAND core_tests)
if(PRACTICE_FETCH_GTEST)
  include(FetchContent)
  set(gtest_force_shared_crt ON CACHE BOOL "Use shared CRT on Windows" FORCE)
  FetchContent_Declare(GTest
    GIT_REPOSITORY https://github.com/google/googletest.git
    GIT_TAG v1.15.0)
  FetchContent_MakeAvailable(GTest)
  add_executable(core_gtest tests/gtest_tests.cpp)
  target_sources(core_gtest PRIVATE ../common/console_utf8.cpp)
  target_link_libraries(core_gtest PRIVATE practice::core GTest::gtest_main)
  include(GoogleTest)
  gtest_discover_tests(core_gtest)
endif()

if(PRACTICE_BUILD_BENCHMARK)
  add_executable(core_benchmark examples/benchmark.cpp)
  target_sources(core_benchmark PRIVATE ../common/console_utf8.cpp)
  target_link_libraries(core_benchmark PRIVATE practice::core)
  add_executable(algorithm_benchmark examples/algorithm_benchmark.cpp)
  target_sources(algorithm_benchmark PRIVATE ../common/console_utf8.cpp)
  target_compile_features(algorithm_benchmark PRIVATE cxx_std_20)
  target_compile_features(algorithm_benchmark PRIVATE cxx_std_20)
  target_compile_features(algorithm_benchmark PRIVATE cxx_std_20)
endif()

# Separate project used to verify the installed package export contract.
add_test(NAME installed_package_consumer
  COMMAND ${CMAKE_COMMAND}
    -DSOURCE_DIR=${CMAKE_CURRENT_SOURCE_DIR}/package-smoke
    -DBINARY_DIR=${CMAKE_CURRENT_BINARY_DIR}/package-smoke-build
    -DMAIN_BINARY_DIR=${CMAKE_CURRENT_BINARY_DIR}
    -DPACKAGE_PREFIX=${CMAKE_CURRENT_BINARY_DIR}/install
    -DCONFIG=$<CONFIG>
    -DGENERATOR=${CMAKE_GENERATOR}
    -DGENERATOR_PLATFORM=${CMAKE_GENERATOR_PLATFORM}
    -DCXX_COMPILER=${CMAKE_CXX_COMPILER}
    -DCONFIG=$<CONFIG>
    -DGENERATOR=${CMAKE_GENERATOR}
    -DGENERATOR_PLATFORM=${CMAKE_GENERATOR_PLATFORM}
    -DCXX_COMPILER=${CMAKE_CXX_COMPILER}
    -DCONFIG=$<CONFIG>
    -DGENERATOR=${CMAKE_GENERATOR}
    -DGENERATOR_PLATFORM=${CMAKE_GENERATOR_PLATFORM}
    -DCXX_COMPILER=${CMAKE_CXX_COMPILER}
    -P ${CMAKE_CURRENT_SOURCE_DIR}/cmake/run_package_smoke.cmake)

install(TARGETS practice_core EXPORT PracticeCoreTargets
  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
install(DIRECTORY include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
install(EXPORT PracticeCoreTargets NAMESPACE practice:: DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/PracticeCore)
configure_package_config_file(cmake/PracticeCoreConfig.cmake.in
  ${CMAKE_CURRENT_BINARY_DIR}/PracticeCoreConfig.cmake
  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/PracticeCore)
write_basic_package_version_file(${CMAKE_CURRENT_BINARY_DIR}/PracticeCoreConfigVersion.cmake
  VERSION ${PROJECT_VERSION} COMPATIBILITY SameMajorVersion)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/PracticeCoreConfig.cmake
              ${CMAKE_CURRENT_BINARY_DIR}/PracticeCoreConfigVersion.cmake
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/PracticeCore)
