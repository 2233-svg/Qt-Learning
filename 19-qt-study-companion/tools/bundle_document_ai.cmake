include(ExternalProject)
find_program(documentAiPowerShell NAMES powershell.exe pwsh REQUIRED)
set(documentAiDownloads "${CMAKE_CURRENT_BINARY_DIR}/document-ai-download")
set(documentAiRuntime "${CMAKE_CURRENT_BINARY_DIR}/document-ai-runtime")
set(documentAiPython python-3.12.10-embed-amd64.zip)
set(documentAiPip pip-25.3-py3-none-any.whl)
set(documentAiReranker bge-reranker-base.onnx)
ExternalProject_Add(StudyCompanionDocumentPython
    URL "https://www.python.org/ftp/python/3.12.10/${documentAiPython}"
    URL_HASH SHA256=4acbed6dd1c744b0376e3b1cf57ce906f9dc9e95e68824584c8099a63025a3c3
    TLS_VERIFY ON DOWNLOAD_NO_EXTRACT TRUE DOWNLOAD_DIR "${documentAiDownloads}"
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND "")
ExternalProject_Add(StudyCompanionDocumentPip
    URL "https://files.pythonhosted.org/packages/44/3c/d717024885424591d5376220b5e836c2d5293ce2011523c9de23ff7bf068/${documentAiPip}"
    URL_HASH SHA256=9655943313a94722b7774661c21049070f6bbb0a1516bf02f7c8d5d9201514cd
    TLS_VERIFY ON DOWNLOAD_NO_EXTRACT TRUE DOWNLOAD_DIR "${documentAiDownloads}"
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND "")
ExternalProject_Add(StudyCompanionDocumentReranker
    URL "https://huggingface.co/BAAI/bge-reranker-base/resolve/2cfc18c9415c912f9d8155881c133215df768a70/onnx/model.onnx?download=true"
    URL_HASH SHA256=15b9a8c3da82eddf263df571281166e00e9308fe19d077084b642ebfcaf06d2b
    TLS_VERIFY ON TIMEOUT 1800 DOWNLOAD_NO_EXTRACT TRUE DOWNLOAD_DIR "${documentAiDownloads}"
    DOWNLOAD_NAME "${documentAiReranker}"
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND "")

add_custom_command(OUTPUT "${documentAiRuntime}/.prepared"
    COMMAND "${documentAiPowerShell}" -NoProfile -NonInteractive -ExecutionPolicy Bypass
        -File "${CMAKE_CURRENT_LIST_DIR}/build_document_ai.ps1" -Destination "${documentAiRuntime}"
        -PythonArchive "${documentAiDownloads}/${documentAiPython}" -PipWheel "${documentAiDownloads}/${documentAiPip}"
        -RerankerModel "${documentAiDownloads}/${documentAiReranker}"
    DEPENDS "${CMAKE_CURRENT_LIST_DIR}/bundle_document_ai.cmake"
        "${CMAKE_CURRENT_LIST_DIR}/build_document_ai.ps1" "${CMAKE_CURRENT_LIST_DIR}/document_ai.py"
    VERBATIM)
add_custom_target(StudyCompanionDocumentAi DEPENDS "${documentAiRuntime}/.prepared")
add_dependencies(StudyCompanionDocumentAi
    StudyCompanionDocumentPython StudyCompanionDocumentPip StudyCompanionDocumentReranker)
add_dependencies(StudyCompanion StudyCompanionDocumentAi)
install(DIRECTORY "${documentAiRuntime}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/document-ai-runtime")
