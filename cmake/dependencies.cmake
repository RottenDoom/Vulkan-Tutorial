include(FetchContent)

# GLFW
FetchContent_Declare(
    glfw
    GIT_REPOSITORY "https://github.com/glfw/glfw.git"
    GIT_TAG        master  # or latest stable
)

set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)

FetchContent_MakeAvailable(glfw)

# GLM
FetchContent_Declare(
    glm
    GIT_REPOSITORY "https://github.com/g-truc/glm.git"
    GIT_TAG 1.0.1
)

FetchContent_MakeAvailable(glm)

# stb
FetchContent_Declare(
    stb
    GIT_REPOSITORY "https://github.com/nothings/stb.git"
    GIT_TAG master
)
FetchContent_MakeAvailable(stb)

# fastgltf
FetchContent_Declare(
    fastgltf
    GIT_REPOSITORY "https://github.com/spnda/fastgltf.git"
    GIT_TAG main
)
FetchContent_MakeAvailable(fastgltf)

# tinyobjloader
FetchContent_Declare(
    tinyobjloader
    GIT_REPOSITORY "https://github.com/tinyobjloader/tinyobjloader.git"
    GIT_TAG release
)
FetchContent_MakeAvailable(tinyobjloader)

# tinygltf
FetchContent_Declare(
    tinygltf
    GIT_REPOSITORY "https://github.com/syoyo/tinygltf.git"
    GIT_TAG release
)
FetchContent_MakeAvailable(tinygltf)

add_library(dependencies INTERFACE)

# [INSIGHTS] Add these directly to third pasty in my engine
target_link_libraries(dependencies
    INTERFACE
        glfw
        glm
        fastgltf
        tinygltf
        tinyobjloader
)

target_include_directories(dependencies
    INTERFACE
        ${stb_SOURCE_DIR}
)