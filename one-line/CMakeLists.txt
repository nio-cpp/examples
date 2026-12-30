cmake_minimum_required(VERSION 3.24)
project(one-line LANGUAGES CXX)

include(../cmake/get-cpm.cmake)

CPMAddPackage("gh:nio-cpp/formats#main")

add_executable(app main.cpp)
target_link_libraries(app PRIVATE nio::formats::json)
