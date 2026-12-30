include(ExternalProject)

set(embeddingRelease b13810)
if(codexTarget MATCHES "^aarch64")
    set(embeddingArch arm64)
    set(embeddingEngineHash f0e141d5580350070eb6a6473aac0a9a7ec62756a0bcaeec46eb73b83289ed28)
else()
    set(embeddingArch x64)
    set(embeddingEngineHash 569042e4175c4c478a426aed1d6493c658fe41ae4217b60791125d998faa8e88)
endif()
set(embeddingEngine "${CMAKE_CURRENT_BINARY_DIR}/embedding-engine-${embeddingRelease}")
set(embeddingEngineArchive "llama-${embeddingRelease}-bin-win-cpu-${embeddingArch}.zip")
set(embeddingWeights "${CMAKE_CURRENT_BINARY_DIR}/embedding-download")
set(embeddingModelName bge-small-zh-v1.5-q8_0.gguf)
set(embeddingModelPath "CompendiumLabs/bge-small-zh-v1.5-gguf/resolve/5bf683e6a1bd454bbb60ba051088c50731d63fcb/${embeddingModelName}")

ExternalProject_Add(StudyCompanionEmbeddingEngine
    URL "https://github.com/ggml-org/llama.cpp/releases/download/${embeddingRelease}/${embeddingEngineArchive}"
    URL_HASH "SHA256=${embeddingEngineHash}"
    TLS_VERIFY ON
    DOWNLOAD_DIR "${embeddingWeights}"
    SOURCE_DIR "${embeddingEngine}"
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND ""
)
ExternalProject_Add(StudyCompanionEmbeddingWeights
    URL "https://huggingface.co/${embeddingModelPath}" "https://hf-mirror.com/${embeddingModelPath}"
    URL_HASH SHA256=5a88d266870fbd27c6f329df60de80e2d4cf3bbd5e6f080bd5c1b2e5abb12039
    TLS_VERIFY ON
    DOWNLOAD_DIR "${embeddingWeights}"
    DOWNLOAD_NAME "${embeddingModelName}"
    DOWNLOAD_NO_EXTRACT ON
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND ""
)
set(embeddingDestination embedding-runtime)
set(embeddingNotices "${CMAKE_CURRENT_LIST_DIR}/embedding-licenses")
set(embeddingCopyCommand copy_directory)
if(CMAKE_VERSION VERSION_GREATER_EQUAL 3.26)
    set(embeddingCopyCommand copy_directory_if_different)
endif()
add_custom_target(StudyCompanionEmbeddings
    COMMAND "${CMAKE_COMMAND}" -E ${embeddingCopyCommand}
        "${embeddingEngine}" "$<TARGET_FILE_DIR:StudyCompanion>/${embeddingDestination}"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${embeddingWeights}/${embeddingModelName}"
        "$<TARGET_FILE_DIR:StudyCompanion>/${embeddingDestination}/${embeddingModelName}"
    COMMAND "${CMAKE_COMMAND}" -E ${embeddingCopyCommand}
        "${embeddingNotices}" "$<TARGET_FILE_DIR:StudyCompanion>/${embeddingDestination}/licenses"
    VERBATIM
)
add_dependencies(StudyCompanionEmbeddings StudyCompanionEmbeddingEngine StudyCompanionEmbeddingWeights)
add_dependencies(StudyCompanion StudyCompanionEmbeddings)
install(DIRECTORY "${embeddingEngine}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/${embeddingDestination}")
install(FILES "${embeddingWeights}/${embeddingModelName}" DESTINATION "${CMAKE_INSTALL_BINDIR}/${embeddingDestination}")
install(DIRECTORY "${embeddingNotices}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/${embeddingDestination}/licenses")
