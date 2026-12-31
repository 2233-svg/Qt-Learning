include(ExternalProject)

set(STUDY_COMPANION_IDE_DOWNLOAD_CACHE "${CMAKE_CURRENT_BINARY_DIR}/cpp-ide-download"
    CACHE PATH "Optional cache for verified C++ practice runtime archives")
set(idePackages "${CMAKE_CURRENT_BINARY_DIR}/cpp-ide-packages")
set(ideInstall "${CMAKE_INSTALL_BINDIR}/cpp-ide-runtime")
function(study_companion_ide_package name url hash archive)
    ExternalProject_Add(${name}
        URL "${url}"
        URL_HASH "SHA256=${hash}"
        DOWNLOAD_NAME "${archive}"
        DOWNLOAD_DIR "${STUDY_COMPANION_IDE_DOWNLOAD_CACHE}"
        SOURCE_DIR "${idePackages}/${name}"
        TLS_VERIFY ON
        DOWNLOAD_EXTRACT_TIMESTAMP TRUE
        CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND ""
    )
endfunction()

study_companion_ide_package(StudyCompanionCodeServer
    "https://github.com/coder/code-server/releases/download/v4.151.0/code-server-4.151.0-windows-amd64.tar.gz"
    5a6b0e7f6044877beb09ab6ec3a80f4df09dce88f30609e1cd863cfce3ee734c
    code-server-4.151.0-windows-amd64.tar.gz)
study_companion_ide_package(StudyCompanionWinLibs
    "https://github.com/brechtsanders/winlibs_mingw/releases/download/16.2.0posix-23.1.3-14.0.0-ucrt-r3/winlibs-x86_64-posix-seh-gcc-16.2.0-llvm-23.1.3-mingw-w64ucrt-14.0.0-r3.7z"
    122a0693808e426336ccf876434a26071c1780b6d1a50f544f54097409c35bf6
    winlibs-16.2.0-llvm-23.1.3-ucrt-r3.7z)
study_companion_ide_package(StudyCompanionClangdExtension
    "https://github.com/clangd/vscode-clangd/releases/download/0.6.0/vscode-clangd-0.6.0.vsix"
    7137240a84b7948b07f58cd99b3d1961f5e6223e92641521ce422588f422c42a
    vscode-clangd-0.6.0.zip)
study_companion_ide_package(StudyCompanionGdbExtension
    "https://github.com/eclipse-cdt-cloud/cdt-gdb-vscode/releases/download/v3.0.0/cdt-gdb-vscode-3.0.0.vsix"
    a1900a87d73f2723e1bdca595ba945c29d91755da4aac8bcc7ce09373a6eb4f6
    cdt-gdb-vscode-3.0.0.zip)
study_companion_ide_package(StudyCompanionCMakeExtension
    "https://github.com/microsoft/vscode-cmake-tools/releases/download/v1.25.10/cmake-tools.vsix"
    047d252153bfb8e21b42f1da2d057e2c9d4d15696abf5f192697211b80edcee0
    cmake-tools-1.25.10.zip)

set(ideRuntime "$<TARGET_FILE_DIR:StudyCompanion>/cpp-ide-runtime")
set(ideExtensions "editor/lib/vscode/extensions")
add_custom_target(StudyCompanionCppIdeRuntime
    COMMAND "${CMAKE_COMMAND}" "-DIDE_PACKAGES=${idePackages}" "-DIDE_RUNTIME=${ideRuntime}"
        -P "${CMAKE_CURRENT_LIST_DIR}/stage_cpp_ide.cmake"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${CMAKE_CURRENT_LIST_DIR}/cpp-ide-notices.txt"
        "${ideRuntime}/THIRD-PARTY-SOURCES.txt"
    COMMENT "Deploying the complete code-server workbench and C++ toolchain"
    VERBATIM
)
add_dependencies(StudyCompanionCppIdeRuntime StudyCompanionCodeServer StudyCompanionWinLibs
    StudyCompanionClangdExtension StudyCompanionGdbExtension StudyCompanionCMakeExtension)
add_dependencies(StudyCompanion StudyCompanionCppIdeRuntime)

install(DIRECTORY "${idePackages}/StudyCompanionCodeServer/" DESTINATION "${ideInstall}/editor")
install(DIRECTORY "${idePackages}/StudyCompanionWinLibs/" DESTINATION "${ideInstall}/toolchain")
install(DIRECTORY "${idePackages}/StudyCompanionClangdExtension/extension/"
    DESTINATION "${ideInstall}/${ideExtensions}/llvm-vs-code-extensions.vscode-clangd")
install(DIRECTORY "${idePackages}/StudyCompanionGdbExtension/extension/"
    DESTINATION "${ideInstall}/${ideExtensions}/eclipse-cdt.cdt-gdb-vscode")
install(DIRECTORY "${idePackages}/StudyCompanionCMakeExtension/extension/"
    DESTINATION "${ideInstall}/${ideExtensions}/ms-vscode.cmake-tools")
install(FILES "${CMAKE_CURRENT_LIST_DIR}/cpp-ide-notices.txt"
    DESTINATION "${ideInstall}" RENAME THIRD-PARTY-SOURCES.txt)
