set(CPM_VERSION 0.40.8)
set(CPM_FILE ${CMAKE_BINARY_DIR}/cmake/CPM_${CPM_VERSION}.cmake)
if(NOT EXISTS ${CPM_FILE})
    file(DOWNLOAD https://github.com/cpm-cmake/CPM.cmake/releases/download/v${CPM_VERSION}/CPM.cmake ${CPM_FILE}
        EXPECTED_HASH SHA256=78ba32abdf798bc616bab7c73aac32a17bbd7b06ad9e26a6add69de8f3ae4791)
endif()
include(${CPM_FILE})
