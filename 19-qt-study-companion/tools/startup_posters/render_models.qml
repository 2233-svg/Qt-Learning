import QtQuick
import QtTest
import "../../" as Project

// Renders the sixteen character posters' source models with the same live
// StudyAvatar rig used by the desktop pet. The transparent PNGs are then
// composed into editorial covers by tools/build_startup_posters.py.
TestCase {
    name: "StartupPosterModelRenderer"
    when: windowShown
    width: 2400
    height: 1600

    Project.StudyAvatar {
        id: avatar
        anchors.fill: parent
        visible: true
        rigSource: Qt.resolvedUrl("../../assets/local-model/avatar/OfficialRig.qml")
        characterId: "dracaena"
        pose: 0
        moving: false
        reactionSerial: 0
        speechText: ""
        speechDuration: 0
        speechTone: ""
        lookTarget: Qt.point(0, 0)
        trackingCursor: false
        pressed: false
        dragging: false
        feedback: ""
        feedbackSerial: 0
        previewing: true
    }

    property bool saved: false
    property bool loadSettled: false
    property bool loadSucceeded: false
    property var models: [
        { id: "dracaena", character: "dracaena", rig: "avatar/OfficialRig.qml" },
        { id: "remielle", character: "remielle", rig: "presets/preset-03/OfficialRig.qml" },
        { id: "jufufu", character: "jufufu", rig: "presets/preset-07/OfficialRig.qml" },
        { id: "vivian", character: "vivian", rig: "presets/preset-08/OfficialRig.qml" },
        { id: "yixuan", character: "yixuan", rig: "presets/preset-09/OfficialRig.qml" },
        { id: "nangongyu", character: "nangongyu", rig: "presets/preset-11/OfficialRig.qml" },
        { id: "trigger", character: "trigger", rig: "presets/preset-13/OfficialRig.qml" },
        { id: "lindwyn", character: "lindwyn", rig: "presets/preset-15/OfficialRig.qml" },
        { id: "elda", character: "elda", rig: "presets/preset-17/OfficialRig.qml" },
        { id: "burnice", character: "burnice", rig: "presets/preset-19/OfficialRig.qml" },
        { id: "yuzuha", character: "yuzuha", rig: "presets/preset-20/OfficialRig.qml" },
        { id: "alice", character: "alice", rig: "presets/preset-21/OfficialRig.qml" },
        { id: "airi", character: "airi", rig: "presets/preset-22/OfficialRig.qml" },
        { id: "ellen", character: "ellen", rig: "presets/preset-24/OfficialRig.qml" },
        { id: "norma", character: "norma", rig: "presets/preset-25/OfficialRig.qml" },
        { id: "claret", character: "claret", rig: "presets/preset-27/OfficialRig.qml" }
    ]

    function test_renderAllSources() {
        for (const model of models) {
            avatar.characterId = model.character
            loadSettled = false
            loadSucceeded = false
            const requested = Qt.resolvedUrl("../../assets/local-model/" + model.rig)
            avatar.rigSource = requested
            tryVerify(() => loadSettled, 30000)
            verify(loadSucceeded)
            tryVerify(() => avatar.ready, 5000)
            for (let frame = 0; frame < 30; ++frame)
                avatar.advance(1 / 60)
            wait(80)
            saved = false
            avatar.grabToImage(function(result) {
                saved = result.saveToFile(
                    Qt.resolvedUrl("../../out/startup-posters-work/renders/"
                                   + model.id + ".png"))
            })
            tryVerify(() => saved, 10000)
            verify(saved)
        }
    }

    Connections {
        target: avatar
        function onRigFinished(source, ready) {
            if (source.toString() === avatar.rigSource.toString()) {
                loadSucceeded = ready
                loadSettled = true
            }
        }
    }
}
