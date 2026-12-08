cmake_minimum_required(VERSION 3.16...3.31)

project(chapter_6 LANGUAGES CXX)

add_executable(listing_6_4 listing_6_4.cpp)
add_executable(listing_6_5 listing_6_5.cpp)
add_executable(listing_6_7 listing_6_7.cpp)
add_executable(listing_6_11 listing_6_11.cpp)
add_executable(listing_6_13 listing_6_13.cpp)
add_executable(listing_6_15 listing_6_15.cpp)
add_executable(listing_6_17 listing_6_17.cpp)
add_executable(listing_6_18 listing_6_18.cpp)
add_executable(listing_6_33 listing_6_33.cpp)

# Listings 6-21 and 6-22 use the Concepts TS syntax (`concept bool`), which only GCC
# implemented: -fconcepts before GCC 10, -fconcepts-ts in GCC 10-14, removed in GCC 15.
if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU" AND CMAKE_CXX_COMPILER_VERSION VERSION_LESS 15)
    if(CMAKE_CXX_COMPILER_VERSION VERSION_LESS 10)
        set(CONCEPTS_TS_FLAG -fconcepts)
    else()
        set(CONCEPTS_TS_FLAG -fconcepts-ts)
    endif()
    add_executable(listing_6_21 listing_6_21.cpp)
    add_executable(listing_6_22 listing_6_22.cpp)
    target_compile_options(listing_6_21 PRIVATE ${CONCEPTS_TS_FLAG})
    target_compile_options(listing_6_22 PRIVATE ${CONCEPTS_TS_FLAG})
    # TODO:
    # add_executable(listing_6_26 listing_6_26.cpp)
    # target_compile_options(listing_6_26 PRIVATE ${CONCEPTS_TS_FLAG})
endif()
