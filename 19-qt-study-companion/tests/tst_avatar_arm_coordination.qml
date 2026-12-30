import QtQuick
import QtTest
import ".." as Project

TestCase {
    name: "AvatarArmCoordination"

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

    function rotation(node) {
        const q = node.rotation
        return Qt.quaternion(q.scalar, q.x, q.y, q.z)
    }

    function angleBetween(a, b) {
        const cosine = Math.abs(a.normalized().dotProduct(b.normalized()))
        return 2 * Math.acos(Math.min(1, cosine)) * 180 / Math.PI
    }

    function test_contactMovesShoulderAndElbowHelpers() {
        tryVerify(() => avatar.ready)
        const shoulder = avatar.actor.rig_shoulder_helper_l
        const elbow = avatar.actor.rig_elbow_helper_l
        const neutral = Object.assign({}, avatar.motion.values, { clap: 0, clapGap: 0 })
        avatar.applyArms(neutral)
        const shoulderRest = rotation(shoulder)
        const elbowRest = rotation(elbow)

        avatar.applyArms(Object.assign({}, neutral, { clap: 0.8 }))
        verify(angleBetween(shoulderRest, rotation(shoulder)) > 3)
        verify(angleBetween(elbowRest, rotation(elbow)) > 3)

        avatar.applyArms(neutral)
        verify(angleBetween(shoulderRest, rotation(shoulder)) < 0.1)
        verify(angleBetween(elbowRest, rotation(elbow)) < 0.1)
    }

    function test_fallbackExtendsPointingFinger() {
        tryVerify(() => avatar.ready)
        const boundHands = avatar.hands
        avatar.hands = null
        try {
            const index = avatar.actor.rig_index_base_r
            const middle = avatar.actor.rig_middle_base_r
            avatar.applyHand("r", 0, 0, 0, 0.8, 0, 0, 0)
            const indexCurled = rotation(index)
            const middleCurled = rotation(middle)

            avatar.applyHand("r", 0, 0, 0, 0.8, 0, 0, 1)
            verify(angleBetween(indexCurled, rotation(index)) > 10)
            verify(angleBetween(middleCurled, rotation(middle)) < 0.1)
        } finally {
            avatar.hands = boundHands
        }
    }
}
