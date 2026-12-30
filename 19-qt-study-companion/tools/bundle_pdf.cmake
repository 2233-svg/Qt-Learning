include(ExternalProject)

set(pdfRelease 26.09.0)
set(pdfRuntime "${CMAKE_CURRENT_BINARY_DIR}/poppler-${pdfRelease}")
ExternalProject_Add(StudyCompanionPdfDownload
    URL "https://github.com/oschwartz10612/poppler-windows/releases/download/v${pdfRelease}-0/Release-${pdfRelease}-0.zip"
    URL_HASH SHA256=7a6f256a0ddf7536182246a5733331bf4677cbcc34f4663774947ad34556c8d0
    TLS_VERIFY ON
    DOWNLOAD_DIR "${CMAKE_CURRENT_BINARY_DIR}/pdf-download"
    SOURCE_DIR "${pdfRuntime}"
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND ""
)

# Keep Poppler in a separate directory to avoid DLL name collisions with Qt.
set(pdfStage "${CMAKE_CURRENT_BINARY_DIR}/pdf-runtime")
set(pdfCopyCommand copy_directory)
if(CMAKE_VERSION VERSION_GREATER_EQUAL 3.26)
    set(pdfCopyCommand copy_directory_if_different)
endif()
add_custom_command(
    OUTPUT "${pdfStage}/.prepared"
    COMMAND "${CMAKE_COMMAND}" -D "PDF_ROOT=${pdfRuntime}" -D "PDF_STAGE=${pdfStage}"
        -P "${CMAKE_CURRENT_LIST_DIR}/stage_pdf.cmake"
    DEPENDS StudyCompanionPdfDownload "${CMAKE_CURRENT_LIST_DIR}/stage_pdf.cmake"
        "${CMAKE_CURRENT_LIST_DIR}/pdf-runtime-notice.txt"
    VERBATIM
)
add_custom_target(StudyCompanionPdf
    COMMAND "${CMAKE_COMMAND}" -E ${pdfCopyCommand} "${pdfStage}" "$<TARGET_FILE_DIR:StudyCompanion>/pdf-runtime"
    DEPENDS "${pdfStage}/.prepared"
    VERBATIM
)
add_dependencies(StudyCompanion StudyCompanionPdf)
install(DIRECTORY "${pdfStage}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/pdf-runtime"
    PATTERN .prepared EXCLUDE)
