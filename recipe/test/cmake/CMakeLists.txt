cmake_minimum_required(VERSION 3.16)
project(qt5_downstream LANGUAGES CXX)

# Consume Qt through its CMake config files, as downstream packages do. This fails
# if build-time paths (e.g. the linux sysroot) leaked into Qt5*Config*.cmake.
find_package(Qt5 REQUIRED COMPONENTS Core Gui Widgets OpenGL)

add_executable(hello_cmake ../main.cpp)
target_link_libraries(hello_cmake PRIVATE Qt5::Core Qt5::Gui Qt5::Widgets Qt5::OpenGL)

enable_testing()
add_test(NAME hello_cmake COMMAND hello_cmake)
