include(ExternalProject)

set(pmxPython "${CMAKE_CURRENT_BINARY_DIR}/pmx-python")
set(pmxPillow "${CMAKE_CURRENT_BINARY_DIR}/pmx-pillow")
set(pmxPythonConfig "${CMAKE_CURRENT_BINARY_DIR}/pmx-python-config/python313._pth")
file(CONFIGURE OUTPUT "${pmxPythonConfig}" CONTENT "python313.zip\n.\n..\n")

ExternalProject_Add(StudyCompanionPmxPython
    URL "https://www.python.org/ftp/python/3.13.11/python-3.13.11-embed-amd64.zip"
    URL_HASH SHA256=1ec066fb61ba5e8c73e29e048cd07c26850f74585e3a116005135b31b8004890
    TLS_VERIFY ON
    SOURCE_DIR "${pmxPython}"
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND ""
)
ExternalProject_Add(StudyCompanionPmxPillow
    URL "https://files.pythonhosted.org/packages/3f/82/8a3739a5e470b3c6cbb1d21d315800d8e16bff503d1f16b03a4ec3212786/pillow-12.2.0-cp313-cp313-win_amd64.whl"
    URL_HASH SHA256=390ede346628ccc626e5730107cde16c42d3836b89662a115a921f28440e6a3b
    DOWNLOAD_NAME pillow-12.2.0-cp313-win_amd64.zip
    TLS_VERIFY ON
    SOURCE_DIR "${pmxPillow}"
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND ""
)
add_dependencies(StudyCompanion StudyCompanionPmxPython StudyCompanionPmxPillow)

set(pmxPythonDestination "${CMAKE_INSTALL_BINDIR}/pmx-tools/python")
install(DIRECTORY "${pmxPython}/" "${pmxPillow}/" DESTINATION "${pmxPythonDestination}"
    PATTERN python313._pth EXCLUDE)
install(FILES "${pmxPythonConfig}" DESTINATION "${pmxPythonDestination}")
