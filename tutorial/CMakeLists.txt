# CMakeList for application for tutorial

set(TEST_SOURCES
    src/main.cpp
)

set(OBJ_DIR ${PROJECT_BINARY_DIR}/obj)
get_subdirectories(SUBDIRS ${CMAKE_CURRENT_LIST_DIR})

add_executable(app ${TEST_SOURCES})

# Find and link Vulkan
find_package(Vulkan REQUIRED)

# Set include directories BEFORE linking libraries
target_include_directories(app
    PUBLIC
        ${CMAKE_SOURCE_DIR}/tutorial/src
    PRIVATE
        $ENV{VULKAN_SDK}/Include
)

# Link libraries AFTER setting include directories
target_link_libraries(app 
    PRIVATE
        Vulkan::Vulkan
        dependencies
)

# Set compiler flags and definitions
target_compile_options(app PRIVATE
    $<$<CONFIG:Debug>:-g>
    $<$<CONFIG:Release>:-O2>
)

target_link_options(app PRIVATE
    $<$<CONFIG:Debug>:-g>
    $<$<CONFIG:Release>:-s>  # Strip symbols
)

# Define macros for Debug mode
target_compile_definitions(app PRIVATE
    $<$<CONFIG:Debug>:_DEBUG IC_ENABLE_ASSERTS>
    $<$<CONFIG:Release>:NDEBUG>
)

set_target_properties(app PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY_DEBUG   ${CMAKE_BINARY_DIR}/bin/Debug
    RUNTIME_OUTPUT_DIRECTORY_RELEASE ${CMAKE_BINARY_DIR}/bin/Release
)

copy_resources(app
    "${CMAKE_SOURCE_DIR}/shaders"
    "shaders"
)

copy_resources(app
    "${CMAKE_SOURCE_DIR}/texture"
    "texture"
)

copy_resources(app
    "${CMAKE_SOURCE_DIR}/resources"
    "resources"
)