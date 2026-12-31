include(ExternalProject)

set(tikaVersion 3.4.0)
set(tikaJar "tika-app-${tikaVersion}.jar")
set(tikaDownloads "${CMAKE_CURRENT_BINARY_DIR}/tika-download")
set(tikaJava "${CMAKE_CURRENT_BINARY_DIR}/tika-java")
set(tikaStage "${CMAKE_CURRENT_BINARY_DIR}/tika-runtime")
ExternalProject_Add(StudyCompanionTikaJar
    URL "https://repo.maven.apache.org/maven2/org/apache/tika/tika-app/${tikaVersion}/${tikaJar}"
    URL_HASH SHA256=c59db2203a85f3019f863ae2ece714d786d35f1c2e5852f9f0f7bf8382345857
    TLS_VERIFY ON
    DOWNLOAD_DIR "${tikaDownloads}"
    DOWNLOAD_NO_EXTRACT TRUE
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND "")
ExternalProject_Add(StudyCompanionTikaJava
    URL "https://cdn.azul.com/zulu/bin/zulu21.54.201-ca-jre21.0.13.1-win_x64.zip"
    URL_HASH SHA256=888995f738298e22c34c3e4bf72230573360e4b63a19455ec76c0bf59235a972
    TLS_VERIFY ON
    DOWNLOAD_DIR "${tikaDownloads}"
    SOURCE_DIR "${tikaJava}"
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND "")

add_custom_command(OUTPUT "${tikaStage}/tika-app.jar"
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${tikaStage}"
    COMMAND "${CMAKE_COMMAND}" -E copy_directory "${tikaJava}" "${tikaStage}/java"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${CMAKE_CURRENT_LIST_DIR}/tika-legacy.xml"
        "${CMAKE_CURRENT_LIST_DIR}/tika-logging.xml" "${tikaStage}"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${tikaDownloads}/${tikaJar}" "${tikaStage}/tika-app.jar"
    DEPENDS StudyCompanionTikaJar StudyCompanionTikaJava
        "${CMAKE_CURRENT_LIST_DIR}/tika-legacy.xml" "${CMAKE_CURRENT_LIST_DIR}/tika-logging.xml"
    VERBATIM)
add_custom_target(StudyCompanionTika
    COMMAND "${CMAKE_COMMAND}" -E copy_directory "${tikaStage}" "$<TARGET_FILE_DIR:StudyCompanion>/tika-runtime"
    DEPENDS "${tikaStage}/tika-app.jar"
    VERBATIM)
add_dependencies(StudyCompanion StudyCompanionTika)
install(DIRECTORY "${tikaStage}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/tika-runtime")
