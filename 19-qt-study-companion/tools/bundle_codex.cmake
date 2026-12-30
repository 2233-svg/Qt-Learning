include(ExternalProject)

set(codexVersion 0.153.4)
set(codexArchitecture "${CMAKE_CXX_COMPILER_ARCHITECTURE_ID}")
if(NOT codexArchitecture)
    set(codexArchitecture "${CMAKE_SYSTEM_PROCESSOR}")
endif()
string(TOLOWER "${codexArchitecture}" codexArchitecture)
if(codexArchitecture MATCHES "^(arm64|aarch64)")
    set(codexTarget aarch64-pc-windows-msvc)
    set(codexSha256 ac51b1a5932e07dffcaa6e98f4801f13b25192094739b732fc8b40ddb41bbda2)
else()
    set(codexTarget x86_64-pc-windows-msvc)
    set(codexSha256 a6ef3442cb12766a88b39311d79244289e4f9763e2c53ff4fbebc2cb653cc5f3)
endif()

set(codexArchive "codex-package-${codexTarget}.tar.gz")
set(codexSource "${CMAKE_CURRENT_BINARY_DIR}/codex-${codexVersion}-${codexTarget}")
set(codexDestination "codex-runtime")
set(codexNotices "${CMAKE_CURRENT_LIST_DIR}/codex-licenses")
ExternalProject_Add(StudyCompanionCodexDownload
    URL "https://github.com/openai/codex/releases/download/rust-v${codexVersion}/${codexArchive}"
    URL_HASH "SHA256=${codexSha256}"
    TLS_VERIFY ON
    DOWNLOAD_DIR "${CMAKE_CURRENT_BINARY_DIR}/codex-download"
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${codexSource}"
    CONFIGURE_COMMAND ""
    BUILD_COMMAND ""
    INSTALL_COMMAND ""
)

set(codexCopyCommand copy_directory)
if(CMAKE_VERSION VERSION_GREATER_EQUAL 3.26)
    set(codexCopyCommand copy_directory_if_different)
endif()
add_custom_target(StudyCompanionCodexRuntime
    COMMAND "${CMAKE_COMMAND}" -E ${codexCopyCommand}
        "${codexSource}" "$<TARGET_FILE_DIR:StudyCompanion>/${codexDestination}"
    COMMAND "${CMAKE_COMMAND}" -E ${codexCopyCommand}
        "${codexNotices}" "$<TARGET_FILE_DIR:StudyCompanion>/${codexDestination}/licenses"
    COMMENT "Deploying Codex CLI next to StudyCompanion.exe"
    VERBATIM
)
add_dependencies(StudyCompanionCodexRuntime StudyCompanionCodexDownload)
add_dependencies(StudyCompanion StudyCompanionCodexRuntime)

install(DIRECTORY "${codexSource}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/${codexDestination}")
install(DIRECTORY "${codexNotices}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/${codexDestination}/licenses")
