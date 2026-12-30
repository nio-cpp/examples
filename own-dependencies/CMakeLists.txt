cmake_minimum_required(VERSION 3.24)
set(CMAKE_PROJECT_TOP_LEVEL_INCLUDES ${CMAKE_CURRENT_LIST_DIR}/provider.cmake)
project(own-dependencies LANGUAGES CXX)

find_package(nio-formats REQUIRED COMPONENTS json)

add_executable(app main.cpp)
target_link_libraries(app PRIVATE nio::formats::json)
