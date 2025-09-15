cmake_minimum_required(VERSION 3.15)
include(ProcessorCount)

project(trusted_lift_tools)

if (NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Debug)
endif()

message(STATUS "Build type: ${CMAKE_BUILD_TYPE}")

# Compile Configuration
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_CXX_FLAGS                "-Wall -march=native -fPIC ${CMAKE_CXX_FLAGS}")
set(CMAKE_CXX_FLAGS_DEBUG          "-g -O0 ${CMAKE_CXX_FLAGS_DEBUG}")
set(CMAKE_CXX_FLAGS_RELEASE        "-O3 ${CMAKE_CXX_FLAGS_RELEASE}")
set(CMAKE_CXX_FLAGS_RELWITHDEBINFO "${CMAKE_CXX_FLAGS_RELEASE} -g ${CMAKE_CXX_FLAGS_RELWITHDEBINFO}")

list(APPEND CMAKE_PREFIX_PATH "$ENV{LLVM_BUILD}")

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
add_compile_options(-Wno-deprecated-declarations)

# LLVM
find_package(LLVM REQUIRED CONFIG)
include(AddLLVM)
message(STATUS "Found LLVM ${LLVM_PACKAGE_VERSION}")
message(STATUS "Using LLVMConfig.cmake in: ${LLVM_DIR}")
list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")
include_directories(${LLVM_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})

# pybind
set(PYBIND11_FINDPYTHON ON)
find_package(Python3 COMPONENTS Interpreter Development REQUIRED)
add_subdirectory(thirdparty/pybind11)

# Sources in this proj
include_directories(include)

llvm_map_components_to_libnames(LLVM_LIBS analysis core irreader
                                passes scalaropts support
                                transformutils asmparser)

message(STATUS "LLVMCore library path: ${LLVM_LIBRARY_DIRS}")

pybind11_add_module(lift_tools "lib/tools.cpp")
target_sources(lift_tools PRIVATE "lib/tools.cpp")
target_link_libraries(lift_tools PRIVATE pybind11::module ${Python3_LIBRARIES} ${LLVM_LIBS})
target_include_directories(lift_tools PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)

