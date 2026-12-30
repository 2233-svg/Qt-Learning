cmake_minimum_required(VERSION 3.24)
project(StudyCompanion VERSION 0.1.0 LANGUAGES CXX)

include(GNUInstallDirs)
if(WIN32)
    find_package(Qt6 6.5 QUIET CONFIG)
    set(localQtKit "${CMAKE_CURRENT_LIST_DIR}/qt-kit.txt")
    if(NOT Qt6_FOUND AND EXISTS "${localQtKit}")
        file(STRINGS "${localQtKit}" localQtPrefix LIMIT_COUNT 1 ENCODING UTF-8)
        if(localQtPrefix)
            list(PREPEND CMAKE_PREFIX_PATH "${localQtPrefix}")
            find_package(Qt6 6.5 QUIET CONFIG)
        endif()
    endif()
    set(qtLearningToolchain "${CMAKE_CURRENT_LIST_DIR}/../cmake/QtLearningQt.cmake")
    if(NOT Qt6_FOUND AND EXISTS "${qtLearningToolchain}")
        include("${qtLearningToolchain}")
    endif()
endif()
find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Quick3D QuickControls2 Network Sql Widgets)
qt_standard_project_setup(REQUIRES 6.5)
if(Qt6_VERSION VERSION_GREATER_EQUAL 6.8)
    qt_policy(SET QTP0004 NEW)
endif()

qt_add_executable(StudyCompanion WIN32
    src/main.cpp
    src/avatarimporter.cpp
    src/avatarimporter.h
    src/localcredentials.cpp
    src/localcredentials.h
    src/modelclient.cpp
    src/modelclient.h
    src/chatdatabasebackup.cpp
    src/chathistory.cpp
    src/datamigration.cpp
    src/portablebackup.cpp
    src/agentsession.cpp
    src/knowledgestore.cpp
    src/documentimport.cpp
    src/documentarchive.cpp
    src/officedocument.cpp
    src/documentocr.cpp
    src/studylearning.cpp
    src/studytools.cpp
    src/localembeddings.cpp
    src/desktoppresentation.cpp
    src/studycompanion.cpp
    src/studycompanion.h
)
target_compile_features(StudyCompanion PRIVATE cxx_std_17)
target_include_directories(StudyCompanion PRIVATE src)
qt_add_resources(StudyCompanion character_profiles
    PREFIX "/"
    FILES assets/character-profiles.json assets/companion-behavior.txt
)
target_link_libraries(StudyCompanion PRIVATE
    Qt6::Quick Qt6::Quick3D Qt6::QuickControls2 Qt6::Network Qt6::Sql Qt6::Widgets
)
include(tools/bundle_keywords.cmake)
study_companion_deploy_keywords(StudyCompanion)
install(DIRECTORY "${keywordRuntime}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/keyword-runtime")
if(WIN32)
    target_link_libraries(StudyCompanion PRIVATE advapi32)
    if(MSVC)
        target_link_libraries(StudyCompanion PRIVATE windowsapp windowscodecs)
        set_source_files_properties(src/documentocr.cpp PROPERTIES COMPILE_OPTIONS "/std:c++20")
    endif()
endif()
if(MSVC)
    target_compile_options(StudyCompanion PRIVATE /utf-8)
endif()

set_source_files_properties(Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)
set(STUDY_COMPANION_AVATAR_DIR "" CACHE PATH "Local converted Dracaene PMX directory")
set(STUDY_COMPANION_VOICE_LIBRARY "" CACHE PATH "Local official character voice library packaged with the app")
set(avatarSource "${STUDY_COMPANION_AVATAR_DIR}")
if(NOT avatarSource)
    set(preparedAvatar "${CMAKE_CURRENT_LIST_DIR}/assets/local-model/avatar")
    if(EXISTS "${preparedAvatar}/OfficialRig.qml")
        set(avatarSource "${preparedAvatar}")
    endif()
endif()
set(avatarDestination "avatars/dracaene")
set(avatarPresets "${CMAKE_CURRENT_LIST_DIR}/assets/local-model/presets")
set(STUDY_COMPANION_PMX_RUNTIME "" CACHE PATH "Optional frozen PMX converter directory")
qt_add_qml_module(StudyCompanion
    URI StudyCompanion
    VERSION 1.0
    QML_FILES
        Main.qml
        PetSprite.qml
        StudyAvatar.qml
        AvatarMotion.js
        AvatarPerformances.js
        AvatarLegs.js
        AvatarHands.js
        AvatarArms.js
        AvatarHair.js
        ChatWindow.qml
        ReplyBubble.qml
        FocusWindow.qml
        ModelSettings.qml
        PaperButton.qml
        PaperField.qml
        PaperIcon.qml
        PaperChoice.qml
        PaperCheck.qml
        PaperTabs.qml
        PaperTab.qml
        PaperScrollBar.qml
        PaperDialog.qml
        PaperNotice.qml
        PaperMenu.qml
        PaperMenuItem.qml
        Theme.qml
        ToolsPage.qml
        LearningPage.qml
        AvatarPage.qml
        RequestDetails.qml
        StatusLabel.qml
)

if(WIN32 AND TARGET Qt6::windeployqt)
    add_custom_command(TARGET StudyCompanion POST_BUILD
        COMMAND Qt6::windeployqt
            "$<IF:$<CONFIG:Debug>,--debug,--release>"
            --verbose 0
            --no-translations
            --no-compiler-runtime
            --qmldir "$<TARGET_PROPERTY:StudyCompanion,QT_QML_MODULE_OUTPUT_DIRECTORY>"
            "$<TARGET_FILE:StudyCompanion>"
        COMMENT "Deploying Qt runtime next to StudyCompanion.exe"
        VERBATIM
    )
endif()

install(TARGETS StudyCompanion RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
if(WIN32 AND CMAKE_SIZEOF_VOID_P EQUAL 8)
    include(tools/bundle_codex.cmake)
    include(tools/bundle_embeddings.cmake)
    if(NOT codexTarget MATCHES "^aarch64")
        include(tools/bundle_pdf.cmake)
    endif()
endif()
if(MSVC)
    set(CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS_SKIP TRUE)
    include(InstallRequiredSystemLibraries)
    if(CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS)
        install(PROGRAMS ${CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS} DESTINATION "${CMAKE_INSTALL_BINDIR}")
    endif()
endif()
set(pmxTools prepare_avatar.py pmx_local.py pmx_to_qt.py OfficialRampMaterial.qml official-ramp.frag)
list(TRANSFORM pmxTools PREPEND "${CMAKE_CURRENT_LIST_DIR}/tools/")
install(FILES ${pmxTools} DESTINATION "${CMAKE_INSTALL_BINDIR}/pmx-tools")
set(voiceTools build_voice_runtime.ps1 build_voice_runtime.bat voice_runtime.py
    prepare_official_voice_dataset.py prepare_voice_training.py setup_gpt_sovits_training.ps1)
list(TRANSFORM voiceTools PREPEND "${CMAKE_CURRENT_LIST_DIR}/tools/")
add_custom_target(StudyCompanionVoiceTools
    COMMAND "${CMAKE_COMMAND}" -E make_directory "$<TARGET_FILE_DIR:StudyCompanion>/voice-tools"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different ${voiceTools}
        "$<TARGET_FILE_DIR:StudyCompanion>/voice-tools"
    COMMENT "Deploying the local voice runtime builder"
    VERBATIM
)
add_dependencies(StudyCompanion StudyCompanionVoiceTools)
install(FILES ${voiceTools} DESTINATION "${CMAKE_INSTALL_BINDIR}/voice-tools")
install(FILES "${CMAKE_CURRENT_LIST_DIR}/tools/voice_runtime.py"
    DESTINATION "${CMAKE_INSTALL_BINDIR}/voice-runtime")

function(study_companion_deploy_directory targetName sourceDirectory relativeDestination
         copyCommand comment)
    file(GLOB_RECURSE deployedFiles CONFIGURE_DEPENDS LIST_DIRECTORIES false
        "${sourceDirectory}/*")
    set(stamp "${CMAKE_CURRENT_BINARY_DIR}/${targetName}.stamp")
    add_custom_command(
        OUTPUT "${stamp}"
        COMMAND "${CMAKE_COMMAND}" -E make_directory
            "$<TARGET_FILE_DIR:StudyCompanion>/${relativeDestination}"
        COMMAND "${CMAKE_COMMAND}" -E ${copyCommand}
            "${sourceDirectory}" "$<TARGET_FILE_DIR:StudyCompanion>/${relativeDestination}"
        COMMAND "${CMAKE_COMMAND}" -E touch "${stamp}"
        DEPENDS ${deployedFiles}
        COMMENT "${comment}"
        VERBATIM
    )
    add_custom_target(${targetName} DEPENDS "${stamp}")
    add_dependencies(StudyCompanion ${targetName})
endfunction()

set(vgmstreamDirectory "${CMAKE_CURRENT_LIST_DIR}/tools/vgmstream")
if(EXISTS "${vgmstreamDirectory}/vgmstream-cli.exe")
    study_companion_deploy_directory(StudyCompanionVgmstream
        "${vgmstreamDirectory}" "voice-tools/vgmstream"
        copy_directory "Deploying the local WEM audio decoder")
    install(DIRECTORY "${vgmstreamDirectory}/"
        DESTINATION "${CMAKE_INSTALL_BINDIR}/voice-tools/vgmstream")
endif()
set(voiceLibrarySource "${STUDY_COMPANION_VOICE_LIBRARY}")
set(voiceLibraryArchive "${CMAKE_CURRENT_LIST_DIR}/assets/voice-library.zip")
if(NOT voiceLibrarySource AND EXISTS "${CMAKE_CURRENT_LIST_DIR}/assets/voice-library/dracaena/clip-catalog.json")
    set(voiceLibrarySource "${CMAKE_CURRENT_LIST_DIR}/assets/voice-library")
endif()
if(NOT voiceLibrarySource AND EXISTS "${voiceLibraryArchive}")
    set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS "${voiceLibraryArchive}")
    file(READ "${voiceLibraryArchive}" voiceLibraryHeader LIMIT 4 HEX)
    if(NOT voiceLibraryHeader STREQUAL "504b0304")
        message(FATAL_ERROR "The character voice archive is not available as a ZIP. Run git lfs install and git lfs pull.")
    endif()
    file(SHA256 "${voiceLibraryArchive}" voiceLibraryHash)
    set(voiceLibrarySource "${CMAKE_CURRENT_BINARY_DIR}/bundled-voice-library/${voiceLibraryHash}")
    if(NOT EXISTS "${voiceLibrarySource}.stamp" OR NOT EXISTS "${voiceLibrarySource}/dracaena/clip-catalog.json")
        file(ARCHIVE_EXTRACT INPUT "${voiceLibraryArchive}" DESTINATION "${voiceLibrarySource}")
        file(TOUCH "${voiceLibrarySource}.stamp")
    endif()
endif()
if(voiceLibrarySource)
    if(NOT EXISTS "${voiceLibrarySource}/dracaena/clip-catalog.json")
        message(FATAL_ERROR "The local voice library directory is missing dracaena/clip-catalog.json.")
    endif()
    set(voiceLibraryCopyCommand copy_directory)
    if(CMAKE_VERSION VERSION_GREATER_EQUAL 3.26)
        set(voiceLibraryCopyCommand copy_directory_if_different)
    endif()
    file(GLOB voiceLibraryIndexes CONFIGURE_DEPENDS
        "${voiceLibrarySource}/*/index.json")
    set(voiceLibraryStamp "${CMAKE_CURRENT_BINARY_DIR}/StudyCompanionBundledVoiceLibrary-$<CONFIG>.stamp")
    add_custom_command(OUTPUT "${voiceLibraryStamp}"
        COMMAND "${CMAKE_COMMAND}" -E ${voiceLibraryCopyCommand}
            "${voiceLibrarySource}" "$<TARGET_FILE_DIR:StudyCompanion>/voice-library"
        COMMAND "${CMAKE_COMMAND}" -E touch "${voiceLibraryStamp}"
        DEPENDS ${voiceLibraryIndexes}
        COMMENT "Deploying the bundled character voice library next to the build executable"
        VERBATIM
    )
    add_custom_target(StudyCompanionBundledVoiceLibrary DEPENDS "${voiceLibraryStamp}")
    add_dependencies(StudyCompanion StudyCompanionBundledVoiceLibrary)
    install(DIRECTORY "${voiceLibrarySource}/"
        DESTINATION "${CMAKE_INSTALL_BINDIR}/voice-library")
endif()
if(STUDY_COMPANION_PMX_RUNTIME)
    install(DIRECTORY "${STUDY_COMPANION_PMX_RUNTIME}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/pmx-tools")
endif()
if(WIN32 AND TARGET Qt6::balsam AND TARGET Qt6::windeployqt)
    set(balsamDestination "${CMAKE_INSTALL_BINDIR}/pmx-tools/qt")
    install(PROGRAMS "$<TARGET_FILE:Qt6::balsam>" DESTINATION "${balsamDestination}")
    if(CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS)
        install(PROGRAMS ${CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS} DESTINATION "${balsamDestination}")
    endif()
    install(CODE "
        set(toolDir \"\${CMAKE_INSTALL_PREFIX}/${balsamDestination}\")
        file(WRITE \"\${toolDir}/qt.conf\" \"[Paths]\\nPlugins = .\\n\")
        execute_process(COMMAND \"$<TARGET_FILE:Qt6::windeployqt>\" --release --no-quick-import
            --no-translations --no-compiler-runtime --skip-plugin-types qmltooling
            --add-plugin-types assetimporters --dir \"\${toolDir}\"
            \"$<TARGET_FILE:Qt6::balsam>\" COMMAND_ERROR_IS_FATAL ANY)
    ")
endif()
if(EXISTS "${avatarPresets}/presets.json")
    study_companion_deploy_directory(StudyCompanionPresets
        "${avatarPresets}" "avatars/presets"
        copy_directory_if_different "Deploying the local 3D character catalog")
    install(DIRECTORY "${avatarPresets}/" DESTINATION "${CMAKE_INSTALL_BINDIR}/avatars/presets")
endif()
if(avatarSource)
    if(NOT EXISTS "${avatarSource}/OfficialRig.qml")
        message(FATAL_ERROR "The avatar directory is missing OfficialRig.qml. Run tools/prepare_avatar.py first.")
    endif()
    study_companion_deploy_directory(StudyCompanionAvatar
        "${avatarSource}" "${avatarDestination}"
        copy_directory "Deploying the local Dracaene 3D model")
    install(DIRECTORY "${avatarSource}/"
        DESTINATION "${CMAKE_INSTALL_BINDIR}/${avatarDestination}")
endif()
if(WIN32 AND Qt6_VERSION VERSION_GREATER_EQUAL 6.7)
    # The QML deployment script already copies these imports.
    set(deployOptions DEPLOY_TOOL_OPTIONS --no-quick-import)
endif()
qt_generate_deploy_qml_app_script(
    TARGET StudyCompanion
    OUTPUT_SCRIPT deployScript
    NO_UNSUPPORTED_PLATFORM_ERROR
    ${deployOptions}
)
install(SCRIPT ${deployScript})
