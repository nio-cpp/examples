# A project's own dependency provider which takes the nio libraries from nio_provide()
include(${CMAKE_CURRENT_LIST_DIR}/../cmake/get-cpm.cmake)

CPMAddPackage(NAME nio-cmake GIT_REPOSITORY https://github.com/nio-cpp/cmake.git GIT_TAG main DOWNLOAD_ONLY YES)
include(${nio-cmake_SOURCE_DIR}/nio-cpm.cmake)

macro(my_provider method package_name)
    nio_provide(${method} ${package_name} ${ARGN})
    # other packages: the rules of the project; an unhandled one goes the usual find_package() way
endmacro()

cmake_language(SET_DEPENDENCY_PROVIDER my_provider SUPPORTED_METHODS FIND_PACKAGE)
