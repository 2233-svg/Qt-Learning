include(FetchContent)

FetchContent_Declare(study_cppjieba
    URL https://codeload.github.com/yanyiwu/cppjieba/tar.gz/b3602bef7d1f67521a61788a74fb5801a0e62cd3
    URL_HASH SHA256=71dbdd893a2e1336ea3e8d4e580669dbcf2fd5bbb0618dba3dd2689092efcef3
    TLS_VERIFY ON
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_SUBDIR unused)
FetchContent_Declare(study_limonp
    URL https://codeload.github.com/yanyiwu/limonp/tar.gz/9d74077dfcdf8073536c97a00bb79d7a3c3fdaba
    URL_HASH SHA256=2fff67ade507900ab7acb3c630b7b91232ff882f1b6240990875056befaa731b
    TLS_VERIFY ON
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_SUBDIR unused)
FetchContent_MakeAvailable(study_cppjieba study_limonp)

add_library(StudyCompanionKeywords STATIC "${CMAKE_CURRENT_LIST_DIR}/../src/keywordextractor.cpp")
target_include_directories(StudyCompanionKeywords SYSTEM PRIVATE
    "${study_cppjieba_SOURCE_DIR}/include" "${study_limonp_SOURCE_DIR}/include")
target_include_directories(StudyCompanionKeywords PRIVATE "${CMAKE_CURRENT_BINARY_DIR}")
target_link_libraries(StudyCompanionKeywords PUBLIC Qt6::Core)
target_compile_features(StudyCompanionKeywords PRIVATE cxx_std_17)
if(MSVC)
    target_compile_options(StudyCompanionKeywords PRIVATE /utf-8)
endif()

set(keywordRuntime "${CMAKE_CURRENT_BINARY_DIR}/keyword-runtime")
file(MAKE_DIRECTORY "${keywordRuntime}")
set(hashes "#pragma once\n")
foreach(dictionary IN ITEMS jieba.dict.utf8 hmm_model.utf8 idf.utf8 stop_words.utf8)
    configure_file("${study_cppjieba_SOURCE_DIR}/dict/${dictionary}" "${keywordRuntime}/${dictionary}" COPYONLY)
    file(SHA256 "${keywordRuntime}/${dictionary}" checksum)
    string(MAKE_C_IDENTIFIER "${dictionary}_hash" checksumName)
    string(APPEND hashes "inline constexpr auto ${checksumName} = \"${checksum}\";\n")
endforeach()
file(CONFIGURE OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/keyword_runtime_hashes.h" CONTENT "${hashes}" @ONLY)
configure_file("${study_cppjieba_SOURCE_DIR}/LICENSE" "${keywordRuntime}/cppjieba-LICENSE.txt" COPYONLY)
configure_file("${study_limonp_SOURCE_DIR}/LICENSE" "${keywordRuntime}/limonp-LICENSE.txt" COPYONLY)

function(study_companion_deploy_keywords consumer)
    target_link_libraries(${consumer} PRIVATE StudyCompanionKeywords)
    add_custom_target(${consumer}KeywordRuntime
        COMMAND "${CMAKE_COMMAND}" -E copy_directory "${keywordRuntime}" "$<TARGET_FILE_DIR:${consumer}>/keyword-runtime"
        VERBATIM)
    add_dependencies(${consumer} ${consumer}KeywordRuntime)
endfunction()
