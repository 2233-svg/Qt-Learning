include(ExternalProject)

set(whisperVersion 1.8.4)
set(whisperSource "${CMAKE_CURRENT_BINARY_DIR}/whisper-source")
set(whisperBuild "${CMAKE_CURRENT_BINARY_DIR}/whisper-build")
set(whisperExecutable "${whisperBuild}/bin/whisper-cli.exe")
if(CMAKE_CONFIGURATION_TYPES)
    set(whisperExecutable "${whisperBuild}/bin/Release/whisper-cli.exe")
endif()
set(whisperRuntime "${CMAKE_CURRENT_BINARY_DIR}/whisper-runtime")
set(whisperDownloads "${CMAKE_CURRENT_BINARY_DIR}/whisper-download")
ExternalProject_Add(StudyCompanionWhisperBuild
    URL "https://codeload.github.com/ggml-org/whisper.cpp/tar.gz/refs/tags/v${whisperVersion}"
    URL_HASH SHA256=b26f30e52c095ccb75da40b168437736605eb280de57381887bf9e2b65f31e66
    TLS_VERIFY ON DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    DOWNLOAD_DIR "${whisperDownloads}" SOURCE_DIR "${whisperSource}" BINARY_DIR "${whisperBuild}"
    CMAKE_ARGS -DBUILD_SHARED_LIBS=OFF -DGGML_NATIVE=OFF -DGGML_OPENMP=OFF
        -DWHISPER_BUILD_TESTS=OFF -DWHISPER_BUILD_EXAMPLES=ON -DWHISPER_BUILD_SERVER=OFF
        -DCMAKE_BUILD_TYPE=Release -DCMAKE_RUNTIME_OUTPUT_DIRECTORY=${whisperBuild}/bin
    BUILD_COMMAND "${CMAKE_COMMAND}" --build <BINARY_DIR> --config Release --target whisper-cli
    INSTALL_COMMAND ""
    BUILD_BYPRODUCTS "${whisperExecutable}")
ExternalProject_Add(StudyCompanionWhisperModel
    URL "https://huggingface.co/ggerganov/whisper.cpp/resolve/5359861c739e955e79d9a303bcbc70fb988958b1/ggml-base.bin"
    URL_HASH SHA256=60ed5bc3dd14eea856493d334349b405782ddcaf0028d4b5df4088345fba2efe
    TLS_VERIFY ON DOWNLOAD_NO_EXTRACT TRUE DOWNLOAD_DIR "${whisperDownloads}"
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND "")
add_custom_command(OUTPUT "${whisperRuntime}/whisper-cli.exe"
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${whisperRuntime}"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${whisperExecutable}"
        "${whisperDownloads}/ggml-base.bin" "${whisperRuntime}"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${whisperSource}/LICENSE" "${whisperRuntime}/LICENSE-whisper.cpp"
    DEPENDS StudyCompanionWhisperBuild StudyCompanionWhisperModel
    VERBATIM)
set(whisperCopy copy_directory)
if(CMAKE_VERSION VERSION_GREATER_EQUAL 3.26)
    set(whisperCopy copy_directory_if_different)
endif()
add_custom_target(StudyCompanionWhisper
    COMMAND "${CMAKE_COMMAND}" -E ${whisperCopy} "${whisperRuntime}" "$<TARGET_FILE_DIR:StudyCompanion>/whisper-runtime"
    DEPENDS "${whisperRuntime}/whisper-cli.exe"
    VERBATIM)
add_dependencies(StudyCompanion StudyCompanionWhisper)
install(DIRECTORY "${whisperRuntime}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/whisper-runtime")
