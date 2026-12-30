import QtQuick
import QtTest
import ".." as Project
import "../AvatarMotion.js" as Motion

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

    function test_contactFollowsHeadTurn() {
        tryVerify(() => avatar.ready)
        const arm = avatar.arms.right
        const head = avatar.actor.rig_head
        const angles = Object.assign({}, avatar.motion.values, { cheekRight: 1 })
        avatar.rotateJoint("head", 0, 0, 0)
        avatar.applyArms(angles)
        const cheekWrist = head.mapPositionFromScene(arm.wrist.scenePosition)

        try {
            avatar.rotateJoint("head", 8, -8, 36)
            avatar.applyArms(angles)
            const turnedWrist = head.mapPositionFromScene(arm.wrist.scenePosition)
            verify(turnedWrist.minus(cheekWrist).length() < 0.01, "Hand slid away from the cheek")
        } finally {
            avatar.rotateJoint("head", 0, 0, 0)
        }
    }

    function test_contactFollowsChestTurn() {
        tryVerify(() => avatar.ready)
        const chest = avatar.actor.rig_chest
        const wrist = avatar.arms.left.wrist
        const angles = Object.assign({}, avatar.motion.values, { heart: 1 })
        avatar.rotateJoint("chest", 0, 0, 0)
        avatar.applyArms(angles)
        const heartWrist = chest.mapPositionFromScene(wrist.scenePosition)

        try {
            avatar.rotateJoint("chest", 6, -5, 25)
            avatar.applyArms(angles)
            const turnedWrist = chest.mapPositionFromScene(wrist.scenePosition)
            verify(turnedWrist.minus(heartWrist).length() < 0.01, "Hand drifted when the chest turned")
        } finally {
            avatar.rotateJoint("chest", 0, 0, 0)
        }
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

    function test_wristPathRemainsSmooth_data() {
        return [
            { tag: "wave", action: "wave", side: "l", raiseLimit: 0.019, releaseLimit: 0.0092 },
            { tag: "point", action: "point", side: "r", raiseLimit: 0.010, releaseLimit: 0.004 }
        ]
    }

    function test_wristPathRemainsSmooth(data) {
        tryVerify(() => avatar.ready)
        avatar.feedback = ""
        avatar.motion = Motion.create(avatar.performance, avatar.feedbackSerial)
        for (let frame = 0; frame < 60; ++frame)
            avatar.advance(1 / 60)

        const arm = data.side === "l" ? avatar.arms.left : avatar.arms.right
        const span = arm.upper + arm.lower
        const wristOrigin = Qt.vector3d(0, 0, 0)
        let previous = arm.wrist.mapPositionToScene(wristOrigin)
        const rest = previous
        let velocity = Qt.vector3d(0, 0, 0)
        let raisePeak = 0
        let releasePeak = 0
        let reach = 0

        avatar.feedback = data.action
        ++avatar.feedbackSerial
        for (let frame = 1; frame <= 210; ++frame) {
            avatar.advance(1 / 60)
            const position = arm.wrist.mapPositionToScene(wristOrigin)
            const nextVelocity = position.minus(previous)
            const jump = nextVelocity.minus(velocity).length() / span
            if (frame <= 66)
                raisePeak = Math.max(raisePeak, jump)
            else if (frame > 90)
                releasePeak = Math.max(releasePeak, jump)
            reach = Math.max(reach, position.minus(rest).length() / span)
            velocity = nextVelocity
            previous = position
        }
        verify(reach > 0.45, "Wrist did not reach the gesture")
        verify(raisePeak <= data.raiseLimit, "Wrist velocity changed abruptly while raising: " + raisePeak)
        verify(releasePeak <= data.releaseLimit, "Wrist velocity changed abruptly while lowering: " + releasePeak)
        verify(previous.minus(rest).length() / span < 0.08, "Wrist did not return to rest")
        avatar.feedback = ""
    }
}
