# Ironfang application target - declared through Clayground's clay_app() helper.
# The entry point must be Main.qml (Clayground convention).
include(clayapp)

# Runtime 3D assets (balsam output under assets/runtime) and audio live outside app/, so
# each file gets an alias that keeps the "assets/..." path Qt.resolvedUrl() expects.
#  * desktop: compiled into the binary as resources (qrc:/assets/...)
#  * WebAssembly: NOT embedded - scripts/build-wasm.sh ships them as separate files that
#    Qt's loader preloads into the in-memory filesystem (/game/assets/...), so the 40 MB
#    wasm stays cacheable on its own and assets download in parallel.
file(GLOB_RECURSE IRONFANG_RUNTIME_ASSETS CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/assets/runtime/*")
file(GLOB IRONFANG_AUDIO_ASSETS CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/assets/audio/*.wav")
set(IRONFANG_RES_FILES ${IRONFANG_AUDIO_ASSETS})
if(NOT EMSCRIPTEN)
    list(APPEND IRONFANG_RES_FILES ${IRONFANG_RUNTIME_ASSETS})
endif()
foreach(_f IN LISTS IRONFANG_RES_FILES)
    file(RELATIVE_PATH _rel "${CMAKE_SOURCE_DIR}" "${_f}")
    set_source_files_properties("${_f}" PROPERTIES QT_RESOURCE_ALIAS "${_rel}")
endforeach()

# Loc.qml is a QML singleton (pragma Singleton); qt_add_qml_module needs to be told
set_source_files_properties(Loc.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

file(GLOB IRONFANG_CLAN_ICONS RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}" CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/icons/clan/*.png")

clay_app(ironfang
    VERSION 0.2.0

    SOURCES
        src/webaudio.h src/webaudio.cpp
        src/launchenv.h src/launchenv.cpp

    LINK_LIBS
        Qt::Core
        Qt::Qml
        Qt::Quick
        Qt::Quick3D
        Qt::Quick3DHelpers
        Qt::Quick3DAssetUtils
        Qt::QuickTimeline
        Qt::Multimedia

    QML_FILES
        Main.qml
        QmlModules.qml
        IronfangGame.qml
        GameWorld.qml
        RtsCamera.qml
        UnitView.qml
        BuildingView.qml
        Projectile.qml
        HealthBar3D.qml
        TacticalMap.qml
        Epilogue.qml
        DialoguePanel.qml
        scripts/Dialogue.js
        Hud.qml
        Frontend.qml
        Storage.qml
        Loc.qml
        AudioController.qml
        AssetShowcase.qml
        scripts/NavGrid.js
        scripts/Steering.js
        scripts/Economy.js
        scripts/Production.js
        scripts/Controls.js
        scripts/Checkpoint.js
        scripts/CampaignSmoke.js
        scripts/Abilities.js
        scripts/Environment.js
        scripts/Tactics.js
        scripts/Combat.js
        scripts/Gather.js
        scripts/EnemyAI.js
        scripts/Touch.js
        scripts/Mission.js
        scripts/Objectives.js
        scripts/Triggers.js
        scripts/Save.js
        scripts/Campaign.js
        scripts/Clan.js
        missions/classic_siege.js
        missions/m1_embers.js
        missions/m2_stolen_mine.js
        missions/m3_hold.js
        missions/m4_ashlands.js
        missions/m5_hammerfall.js
        missions/m6_traitors_gate.js
        missions/m7_broken_crown.js
        scripts/Tutorial.js
        missions/campaign.js
        i18n/en.js
        i18n/pt_BR.js
        i18n/de.js
        i18n/ru.js
        i18n/fr.js
        i18n/pl.js
        i18n/tr.js
        i18n/es.js
        i18n/it.js
        config/characters.js
        config/assets.js
        config/balance.js
        config/assetmeta.js

    RES_FILES
        ${IRONFANG_RES_FILES}
        ${IRONFANG_CLAN_ICONS}
)

if(APPLE AND NOT IOS AND NOT EMSCRIPTEN)
    set(IRONFANG_ICNS "${CMAKE_CURRENT_SOURCE_DIR}/icons/app/ironfang.icns")
    set_source_files_properties("${IRONFANG_ICNS}" PROPERTIES MACOSX_PACKAGE_LOCATION Resources)
    target_sources(ironfang PRIVATE "${IRONFANG_ICNS}")
    set_target_properties(ironfang PROPERTIES
        MACOSX_BUNDLE_ICON_FILE ironfang.icns
        MACOSX_BUNDLE_BUNDLE_NAME "Ironfang"
        MACOSX_BUNDLE_GUI_IDENTIFIER "com.ironfang.game")
endif()

if(EMSCRIPTEN)
    # Clayground defaults the wasm heap to 64 MB; the runtime assets compiled into the binary
    # (QRC) plus Qt Quick 3D need more. The heap still grows on demand (ALLOW_MEMORY_GROWTH).
    set_target_properties(ironfang PROPERTIES QT_WASM_INITIAL_MEMORY "256MB")
endif()

# Qt copies RES_FILES into the qml-module output dir but never deletes orphans. Stale maps/qads
# from older balsam imports then shadow the new package when Qt.resolvedUrl loads relative to
# the module (Asset Showcase / Loader3D). Resync with --delete semantics after every build.
if(NOT EMSCRIPTEN)
    add_custom_command(TARGET ironfang POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E rm -rf "${CMAKE_CURRENT_BINARY_DIR}/ironfang/assets/runtime"
        COMMAND ${CMAKE_COMMAND} -E copy_directory
                "${CMAKE_SOURCE_DIR}/assets/runtime"
                "${CMAKE_CURRENT_BINARY_DIR}/ironfang/assets/runtime"
        COMMENT "Sync assets/runtime into qml module output (drop stale maps/qads)")
endif()

# C++ helpers (QML_ELEMENT types) live in src/; the generated type registration includes them by name
target_include_directories(ironfang PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src")
