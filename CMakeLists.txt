cmake_minimum_required(VERSION 3.10)
project(aclab3)

add_library(aclab3 STATIC src/calculator.cpp)

target_include_directories(aclab3 PUBLIC include)

add_executable(aclab3_exe src/main.cpp)

target_link_libraries(aclab3_exe aclab3)
