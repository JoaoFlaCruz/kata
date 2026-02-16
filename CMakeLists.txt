cmake_minimum_required(VERSION 3.24)
project(cpp_kata LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# 1) Sua biblioteca (AGORA é um target real, não "-ltest_lib")
add_library(test_lib STATIC
  src/test_lib/test_lib.cpp
  src/calculadora/calculadora.cpp
)

# Onde ficam os headers (para #include "test_lib/test_lib.hpp")
target_include_directories(test_lib PUBLIC
  ${CMAKE_CURRENT_SOURCE_DIR}/src
  ${CMAKE_CURRENT_SOURCE_DIR}/src/test_lib
  ${CMAKE_CURRENT_SOURCE_DIR}/src/calculadora
)

# 2) Seu executável
add_executable(app
  src/main.cpp
)
target_link_libraries(app PRIVATE test_lib)

# 3) Testes (GoogleTest)
include(CTest)
if(BUILD_TESTING)
  include(FetchContent)
  set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)

  FetchContent_Declare(
    googletest
    URL https://github.com/google/googletest/archive/refs/tags/v1.14.0.zip
  )
  FetchContent_MakeAvailable(googletest)

  add_executable(unit_tests
    tests/test_lib/test_lib_test.cpp
    tests/calculadora/calculadora_test.cpp
  )

  target_link_libraries(unit_tests PRIVATE test_lib GTest::gtest_main)

  include(GoogleTest)
  gtest_discover_tests(unit_tests)
endif()
