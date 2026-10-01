cmake_minimum_required(VERSION 3.16)

set(CMAKE_C_COMPILER clang)
set(CMAKE_C_STANDARD 23)
set(PROJECT_NAME project)

project(${PROJECT_NAME})

set(SOURCES src/main.c)

add_executable(${PROJECT_NAME} ${SOURCES})

target_include_directories(${PROJECT_NAME} PRIVATE include)
