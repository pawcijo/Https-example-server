cmake_minimum_required(VERSION 3.16)
project(BeastRESTHTTPS)

# Require C++17
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find Boost libraries
find_package(Boost 1.70 REQUIRED COMPONENTS system thread)

# Find OpenSSL
find_package(OpenSSL REQUIRED)

# Include directories
include_directories(${Boost_INCLUDE_DIRS})
include_directories(${OPENSSL_INCLUDE_DIR})

# Add executable
add_executable(beast_rest_https Server.cpp)

# Link libraries
target_link_libraries(beast_rest_https
    ${Boost_SYSTEM_LIBRARY}
    ${Boost_THREAD_LIBRARY}
    OpenSSL::SSL
    OpenSSL::Crypto
    pthread
)
