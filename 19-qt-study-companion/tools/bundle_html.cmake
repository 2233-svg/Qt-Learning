include(FetchContent)

FetchContent_Declare(study_lexbor
    URL https://codeload.github.com/lexbor/lexbor/tar.gz/refs/tags/v3.0.0
    URL_HASH SHA256=eafaa79ef9871f0bbb1978eda8677d184f7ecdcaa203d7cd25b3f86e32c014c2
    TLS_VERIFY ON
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_SUBDIR unused)
FetchContent_MakeAvailable(study_lexbor)

set(LEXBOR_BUILD_SHARED OFF)
set(LEXBOR_BUILD_STATIC ON)
add_subdirectory("${study_lexbor_SOURCE_DIR}" "${study_lexbor_BINARY_DIR}" EXCLUDE_FROM_ALL)
