# A project which takes every dependency itself: the nio libraries only call find_package()
include(${CMAKE_CURRENT_LIST_DIR}/../cmake/get-cpm.cmake)
set(NIO_FETCH_DEPENDENCIES OFF CACHE BOOL "The dependencies of the nio libraries come from this provider" FORCE)

# sources only, the target is declared here
function(add_header_library package target url hash)
    CPMAddPackage(NAME ${package} URL ${url} URL_HASH SHA256=${hash} DOWNLOAD_ONLY YES)
    add_library(${package} INTERFACE)
    target_include_directories(${package} SYSTEM INTERFACE ${${package}_SOURCE_DIR}/include)
    target_compile_features(${package} INTERFACE cxx_std_20)
    add_library(${target} ALIAS ${package})
endfunction()

# A package which is not listed here goes the usual find_package() way: Boost is the system one
function(add_dependency name)
    if(name MATCHES "^nio-(core|formats)$")
        CPMAddPackage(NAME ${name} GIT_REPOSITORY https://github.com/nio-cpp/${CMAKE_MATCH_1}.git GIT_TAG main)
    elseif(name STREQUAL "anyany")
        if(NOT TARGET anyany::anyanylib)
            add_header_library(anyany anyany::anyanylib
                https://github.com/kelbon/AnyAny/archive/06189afc510f32124bd0b38f7a2f2244e493a023.tar.gz
                eb0178b1fb4beb493869e184c3ff9cbf3681c7cb43ad63b74a14a1f34363eeb9)
        endif()
    elseif(name STREQUAL "pfr-non-boost")
        if(NOT TARGET pfr::pfr-non-boost)
            add_header_library(pfr-non-boost pfr::pfr-non-boost
                https://github.com/apolukhin/pfr_non_boost/archive/b1a9798677adc191e21dd7904fb42cbe2f2889a7.tar.gz
                1b5f1195db247cf67df411d089bb7de4871c672e007575dfae9dca05b6d4c34a)
        endif()
    elseif(name STREQUAL "clinok")
        if(NOT TARGET clinok::clinoklib)
            CPMAddPackage(NAME clinok DOWNLOAD_ONLY YES
                URL https://github.com/kelbon/clinok/archive/61d186a78595700661df7a1d75c08f649096435c.tar.gz
                URL_HASH SHA256=fa0650cf49cc159b43cb31314e3d9c3ac9a9d1d2857e70bb08d9d15f7a6aaf33)
            add_library(clinoklib STATIC ${clinok_SOURCE_DIR}/src/clinok/utils.cpp)
            target_include_directories(clinoklib SYSTEM PUBLIC ${clinok_SOURCE_DIR}/include)
            target_compile_features(clinoklib PUBLIC cxx_std_20)
            add_library(clinok::clinoklib ALIAS clinoklib)
        endif()
    else()
        return()
    endif()
    set(${name}_FOUND TRUE PARENT_SCOPE)
endfunction()

macro(my_provider method package_name)
    add_dependency(${package_name})
endmacro()

cmake_language(SET_DEPENDENCY_PROVIDER my_provider SUPPORTED_METHODS FIND_PACKAGE)
