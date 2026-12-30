import QtQuick
import QtTest
import ".." as Project
import "../AvatarHair.js" as Hair

TestCase {
    name: "AvatarHair"

    Project.StudyAvatar {
        id: avatar
        rigSource: Qt.resolvedUrl("../assets/local-model/avatar/OfficialRig.qml")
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

    function test_hairLagRespectsFrameRateAndMotionPreference() {
        tryVerify(() => avatar.ready)
        const hair = avatar.hair
        verify(hair !== null && hair.joints.length === 4, "Default model needs both rear hair strands")
        const root = hair.joints[0]
        const testAngle = (fps) => {
            Hair.reset(hair)
            avatar.rotateJoint("head", 0, 0, 0)
            Hair.move(hair, 1 / fps)
            for (let frame = 1; frame <= 0.20 * fps; ++frame) {
                avatar.rotateJoint("head", 0, 0, 80 * frame / fps)
                Hair.move(hair, 1 / fps)
            }
            verify(root.value.y < 0, "Hair should lag behind the head turn")
            const offset = root.value.length() * 180 / Math.PI
            verify(offset > 1 && offset <= 5.2)
            for (let frame = 0; frame < fps; ++frame) {
                Hair.move(hair, 1 / fps)
                verify(Number.isFinite(root.node.rotation.length()))
            }
            verify(root.value.length() < 0.0001, "Hair should return to its rest rotation")
            return offset
        }

        verify(Math.abs(testAngle(30) - testAngle(60)) < 0.25, "Hair lag should be close at 30 and 60 FPS")
        Hair.reset(hair)
        avatar.rotateJoint("head", 0, 0, 0)
        Hair.move(hair, 1 / 60)
        avatar.rotateJoint("head", 0, 0, 20)
        Hair.move(hair, 1 / 60)
        verify(root.value.length() > 0)
        avatar.reducedMotion = true
        verify(root.node.rotation.fuzzyEquals(root.rest))
        compare(root.value.length(), 0)
        verify(hair.previous === null)
        avatar.reducedMotion = false
    }
}
