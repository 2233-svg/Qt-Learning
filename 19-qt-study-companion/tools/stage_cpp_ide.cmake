find_program(robocopy NAMES robocopy.exe REQUIRED)
set(extensions "editor/lib/vscode/extensions")
file(SHA256 "${CMAKE_CURRENT_LIST_DIR}/bundle_cpp_ide.cmake" bundleSignature)
set(stamp "${IDE_RUNTIME}/.bundle-sha256")
if(EXISTS "${stamp}")
    file(READ "${stamp}" installedSignature)
    if(installedSignature STREQUAL bundleSignature
        AND EXISTS "${IDE_RUNTIME}/editor/lib/node.exe"
        AND EXISTS "${IDE_RUNTIME}/editor/out/node/entry.js"
        AND EXISTS "${IDE_RUNTIME}/toolchain/bin/g++.exe"
        AND EXISTS "${IDE_RUNTIME}/toolchain/bin/clangd.exe"
        AND EXISTS "${IDE_RUNTIME}/toolchain/bin/gdb.exe"
        AND EXISTS "${IDE_RUNTIME}/toolchain/bin/cmake.exe"
        AND EXISTS "${IDE_RUNTIME}/toolchain/bin/ninja.exe"
        AND EXISTS "${IDE_RUNTIME}/${extensions}/llvm-vs-code-extensions.vscode-clangd/package.json"
        AND EXISTS "${IDE_RUNTIME}/${extensions}/eclipse-cdt.cdt-gdb-vscode/package.json"
        AND EXISTS "${IDE_RUNTIME}/${extensions}/ms-vscode.cmake-tools/package.json")
        return()
    endif()
endif()

function(copy_ide_tree package destination)
    execute_process(
        COMMAND "${robocopy}" "${IDE_PACKAGES}/${package}" "${IDE_RUNTIME}/${destination}"
            /E /MT:12 /R:1 /W:1 /NFL /NDL /NJH /NJS /NP
        RESULT_VARIABLE result
    )
    if(NOT result MATCHES "^[0-7]$")
        message(FATAL_ERROR "Could not deploy ${package} (${result})")
    endif()
endfunction()

copy_ide_tree(StudyCompanionCodeServer editor)
copy_ide_tree(StudyCompanionWinLibs toolchain)
copy_ide_tree(StudyCompanionClangdExtension/extension "${extensions}/llvm-vs-code-extensions.vscode-clangd")
copy_ide_tree(StudyCompanionGdbExtension/extension "${extensions}/eclipse-cdt.cdt-gdb-vscode")
copy_ide_tree(StudyCompanionCMakeExtension/extension "${extensions}/ms-vscode.cmake-tools")
file(WRITE "${stamp}" "${bundleSignature}")
