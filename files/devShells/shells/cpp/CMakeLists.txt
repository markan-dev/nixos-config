cmake_minimum_required(VERSION 3.16)

set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_COMPILER clang++)
set(CMAKE_C_COMPILER clang)
set(PROJECT_NAME project)

project(${PROJECT_NAME})

set(SOURCES src/main.cpp)

add_executable(${PROJECT_NAME} ${SOURCES})

target_include_directories(${PROJECT_NAME} PRIVATE include)
