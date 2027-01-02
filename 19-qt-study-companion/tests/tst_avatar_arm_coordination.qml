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

    function scenePoint(node) {
        return node.mapPositionToScene(Qt.vector3d(0, 0, 0))
    }

    function neutralAngles() {
        const angles = Object.assign({}, Motion.create(avatar.performance, avatar.feedbackSerial).values)
        const channels = ["clap", "heart", "pray", "cheekLeft", "cheekRight", "coverMouth", "coverChest",
            "handsOnHips", "crossArms", "shyFace", "questionLeft", "questionRight", "waveLeft",
            "waveRight", "scratchLeft", "scratchRight", "shrugLeft", "shrugRight", "defendArms",
            "cheerArms", "stretchArms", "thinkLeft", "thinkRight", "foldLeft", "foldRight",
            "hipLeft", "hipRight", "visorLeft", "visorRight", "balanceLeft", "balanceRight",
            "talkRight", "praiseLeft", "stopRight", "askRight", "workHands", "calmRight",
            "weighLeft", "weighRight", "weighSwing"]
        for (const channel of channels)
            angles[channel] = 0
        angles.clapGap = 1
        return angles
    }

    function test_contactMovesShoulderAndElbowHelpers() {
        tryVerify(() => avatar.ready)
        const shoulder = avatar.actor.rig_shoulder_helper_l
        const elbow = avatar.actor.rig_elbow_helper_l
        const neutral = Object.assign({}, avatar.motion.values, {
            clap: 0, clapGap: 0, coverMouth: 0, coverChest: 0
        })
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

    function test_surpriseHandsCoverMouthAndRestOnChest() {
        tryVerify(() => avatar.ready)
        avatar.rotateJoint("chest", 0, 0, 0)
        avatar.rotateJoint("neck", 0, 0, 0)
        avatar.rotateJoint("head", 0, 0, 0)
        const actor = avatar.actor
        const head = actor.rig_head
        const base = Object.assign({}, Motion.create(avatar.performance, avatar.feedbackSerial).values, {
            clap: 0, clapGap: 1, heart: 0, pray: 0, cheekLeft: 0, cheekRight: 0,
            coverMouth: 0, coverChest: 0
        })
        avatar.applyArms(Object.assign({}, base, { coverMouth: 1, coverChest: 1 }))

        const wrist = avatar.arms.right.wrist.scenePosition
        const fingertip = actor.rig_middle_tip_r.scenePosition
        const across = fingertip.minus(wrist)
        const palm = wrist.plus(across.times(0.5))
        const mouth = head.scenePosition.plus(Qt.vector3d(0, 0.016, 0.132))
        verify(wrist.minus(head.scenePosition).length() < 0.30, "Covering hand stayed away from the face")
        verify(Math.abs(across.x) > Math.abs(across.y), "Covering hand should lie across the mouth")
        const cover = palm.minus(mouth)
        verify(Math.hypot(cover.x, cover.y) < 0.045, "Covering palm missed the mouth")
        verify(cover.z > 0.07 && cover.z < 0.16, "Covering palm needs visible clearance in front of the face")
        verify(wrist.z > 0.20, "Covering wrist cuff intersects the face or collar")
        for (const joint of ["rig_index_tip_r", "rig_middle_tip_r", "rig_pinky_tip_r", "rig_thumb_tip_r"])
            verify(actor[joint].scenePosition.z > 0.165, joint + " penetrated the face or hair")

        const chestWrist = avatar.arms.left.wrist.scenePosition
        const chestFingertip = actor.rig_middle_tip_l.scenePosition
        verify(Math.abs(chestFingertip.x) < 0.06, "Supporting hand did not settle over the chest")
        verify(chestWrist.y < chestFingertip.y && chestFingertip.y < head.scenePosition.y - 0.15,
               "Supporting hand should rest below the face")
        verify(chestWrist.z > 0.24, "Supporting wrist cuff intersects the outfit")
        verify(chestFingertip.z > 0.20, "Supporting hand fell behind the chest")
    }

    function test_mouthCoverFollowsHeadTurn() {
        tryVerify(() => avatar.ready)
        const actor = avatar.actor
        const head = actor.rig_head
        const arm = avatar.arms.right
        const angles = Object.assign({}, Motion.create(avatar.performance, avatar.feedbackSerial).values, {
            clap: 0, heart: 0, pray: 0, cheekLeft: 0, cheekRight: 0,
            coverMouth: 1, coverChest: 0
        })
        avatar.rotateJoint("head", 0, 0, 0)
        avatar.applyArms(angles)
        const wristRest = head.mapPositionFromScene(arm.wrist.scenePosition)
        const fingertips = ["rig_index_tip_r", "rig_middle_tip_r", "rig_pinky_tip_r", "rig_thumb_tip_r"]
        const fingertipRest = fingertips.map(joint => head.mapPositionFromScene(actor[joint].scenePosition))
        try {
            avatar.rotateJoint("head", 8, -8, 36)
            avatar.applyArms(angles)
            const wristTurned = head.mapPositionFromScene(arm.wrist.scenePosition)
            verify(wristTurned.minus(wristRest).length() < 0.01, "Covering hand slid away from the mouth")
            for (let index = 0; index < fingertips.length; ++index) {
                const turned = head.mapPositionFromScene(actor[fingertips[index]].scenePosition)
                verify(turned.minus(fingertipRest[index]).length() < 0.01,
                       fingertips[index] + " drifted from the mouth")
            }
        } finally {
            avatar.rotateJoint("head", 0, 0, 0)
        }
    }

    function test_chestHandFollowsChestTurn() {
        tryVerify(() => avatar.ready)
        const chest = avatar.actor.rig_chest
        const arm = avatar.arms.left
        const angles = Object.assign({}, Motion.create(avatar.performance, avatar.feedbackSerial).values, {
            clap: 0, heart: 0, pray: 0, cheekLeft: 0, cheekRight: 0,
            coverMouth: 0, coverChest: 1
        })
        avatar.rotateJoint("chest", 0, 0, 0)
        avatar.applyArms(angles)
        const wristRest = chest.mapPositionFromScene(arm.wrist.scenePosition)
        const fingertipRest = chest.mapPositionFromScene(avatar.actor.rig_middle_tip_l.scenePosition)
        try {
            avatar.rotateJoint("chest", 6, -5, 25)
            avatar.applyArms(angles)
            const wristTurned = chest.mapPositionFromScene(arm.wrist.scenePosition)
            const fingertipTurned = chest.mapPositionFromScene(avatar.actor.rig_middle_tip_l.scenePosition)
            verify(wristTurned.minus(wristRest).length() < 0.01, "Supporting hand drifted from the chest")
            verify(fingertipTurned.minus(fingertipRest).length() < 0.01, "Supporting fingers slid across the chest")
        } finally {
            avatar.rotateJoint("chest", 0, 0, 0)
        }
    }

    function test_surpriseReachesAndReturnsSmoothly() {
        tryVerify(() => avatar.ready)
        avatar.feedback = ""
        avatar.motion = Motion.create(avatar.performance, avatar.feedbackSerial)
        for (let frame = 0; frame < 60; ++frame)
            avatar.advance(1 / 60)

        const origin = Qt.vector3d(0, 0, 0)
        const right = avatar.arms.right
        const left = avatar.arms.left
        const rightSpan = right.upper + right.lower
        const leftSpan = left.upper + left.lower
        let previousRight = right.wrist.mapPositionToScene(origin)
        let previousLeft = left.wrist.mapPositionToScene(origin)
        const rightRest = previousRight
        const leftRest = previousLeft
        let rightVelocity = Qt.vector3d(0, 0, 0)
        let leftVelocity = Qt.vector3d(0, 0, 0)
        let rightReach = 0
        let leftReach = 0
        let rightRise = 0
        let rightRelease = 0
        let leftRise = 0
        let leftRelease = 0

        avatar.feedback = "surprise"
        ++avatar.feedbackSerial
        for (let frame = 1; frame <= 180; ++frame) {
            avatar.advance(1 / 60)
            const rightPosition = right.wrist.mapPositionToScene(origin)
            const leftPosition = left.wrist.mapPositionToScene(origin)
            const nextRight = rightPosition.minus(previousRight)
            const nextLeft = leftPosition.minus(previousLeft)
            const rightJump = nextRight.minus(rightVelocity).length() / rightSpan
            const leftJump = nextLeft.minus(leftVelocity).length() / leftSpan
            if (frame <= 60) {
                rightRise = Math.max(rightRise, rightJump)
                leftRise = Math.max(leftRise, leftJump)
            } else if (frame > 72) {
                rightRelease = Math.max(rightRelease, rightJump)
                leftRelease = Math.max(leftRelease, leftJump)
            }
            rightReach = Math.max(rightReach, rightPosition.minus(rightRest).length() / rightSpan)
            leftReach = Math.max(leftReach, leftPosition.minus(leftRest).length() / leftSpan)
            rightVelocity = nextRight
            leftVelocity = nextLeft
            previousRight = rightPosition
            previousLeft = leftPosition
        }
        verify(rightReach > 0.45, "Covering arm did not reach the face")
        verify(leftReach > 0.35, "Supporting arm did not reach the chest")
        verify(rightRise <= 0.022, "Covering arm moved abruptly on the way up: " + rightRise)
        verify(leftRise <= 0.014, "Supporting arm moved abruptly on the way up: " + leftRise)
        verify(rightRelease <= 0.008, "Covering arm moved abruptly on the way down: " + rightRelease)
        verify(leftRelease <= 0.008, "Supporting arm moved abruptly on the way down: " + leftRelease)
        verify(previousRight.minus(rightRest).length() / rightSpan < 0.08, "Covering hand did not return to rest")
        verify(previousLeft.minus(leftRest).length() / leftSpan < 0.08, "Supporting hand did not return to rest")
        avatar.feedback = ""
    }

    function test_contactPosesClearClothingAndOtherHands() {
        tryVerify(() => avatar.ready)
        const actor = avatar.actor
        const base = neutralAngles()
        const fingerTips = ["index_tip", "middle_tip", "ring_tip", "pinky_tip", "thumb_tip"]

        avatar.applyArms(Object.assign({}, base, {
            handsOnHips: 1, fingerCurl: 0.05, rightFingerCurl: 0.08
        }))
        for (const side of ["l", "r"]) {
            verify(scenePoint(avatar.arms[side === "l" ? "left" : "right"].wrist).z > 0.18,
                   "Hip wrist sank into the dress")
            for (const finger of fingerTips)
                verify(scenePoint(actor["rig_" + finger + "_" + side]).z > 0.23,
                       "Hip " + finger + "_" + side + " crossed the dress or flowers")
        }

        avatar.applyArms(Object.assign({}, base, {
            crossArms: 1, fingerCurl: 0.77, rightFingerCurl: 0.80
        }))
        const rightWrist = scenePoint(avatar.arms.right.wrist)
        const leftWrist = scenePoint(avatar.arms.left.wrist)
        verify(rightWrist.x > 0.04 && leftWrist.x < -0.04, "Crossed forearms did not reach opposite sides")
        verify(Math.abs(rightWrist.y - leftWrist.y) > 0.12, "Crossed cuffs occupy the same vertical band")
        verify(rightWrist.z > 0.30 && leftWrist.z > 0.34, "Crossed cuffs sank into the chest")
        for (const side of ["l", "r"])
            for (const finger of fingerTips)
                verify(scenePoint(actor["rig_" + finger + "_" + side]).z > 0.23,
                       "Crossed hand intersects the outfit at " + finger + "_" + side)

        avatar.applyArms(Object.assign({}, base, { shyFace: 1 }))
        for (const side of ["l", "r"])
            for (const finger of fingerTips)
                verify(scenePoint(actor["rig_" + finger + "_" + side]).z > 0.115,
                       "Shy hand intersects the face or side hair at " + finger + "_" + side)

        avatar.applyArms(Object.assign({}, base, { cheekRight: 1 }))
        for (const finger of fingerTips)
            verify(scenePoint(actor["rig_" + finger + "_r"]).z > 0.115,
                   "Ponder hand intersects the cheek or hair at " + finger)

        avatar.applyArms(Object.assign({}, base, { scratchRight: 1 }))
        for (const finger of fingerTips)
            verify(scenePoint(actor["rig_" + finger + "_r"]).z > 0.115,
                   "Scratch hand intersects the temple or hair at " + finger)

        for (const gesture of ["clap", "heart", "pray"]) {
            const posed = Object.assign({}, base, {
                clapGap: gesture === "clap" ? 0 : 1,
                fingerCurl: gesture === "clap" ? 0.08 : gesture === "pray" ? 0.17 : base.fingerCurl,
                rightFingerCurl: gesture === "clap" ? 0.11 : gesture === "pray" ? 0.20 : base.rightFingerCurl
            })
            posed[gesture] = 1
            avatar.applyArms(posed)
            for (const finger of ["index_tip", "middle_tip", "ring_tip", "pinky_tip"]) {
                const right = scenePoint(actor["rig_" + finger + "_r"])
                const left = scenePoint(actor["rig_" + finger + "_l"])
                verify(right.x < left.x,
                       gesture + " crossed the fingers of both hands at " + finger)
            }
        }

        avatar.applyArms(Object.assign({}, base, {
            clap: 1, clapGap: 1, fingerCurl: 0.08, rightFingerCurl: 0.11
        }))
        const openGap = scenePoint(actor.rig_middle_tip_l).x - scenePoint(actor.rig_middle_tip_r).x
        avatar.applyArms(Object.assign({}, base, {
            clap: 1, clapGap: 0, fingerCurl: 0.08, rightFingerCurl: 0.11
        }))
        const closedGap = scenePoint(actor.rig_middle_tip_l).x - scenePoint(actor.rig_middle_tip_r).x
        verify(openGap > closedGap + 0.08, "Clap does not open between contacts")

        function clearOfOutfit(tag, overrides, minimum) {
            avatar.applyArms(Object.assign({}, base, overrides))
            for (const side of ["l", "r"]) {
                const minimumDepth = minimum[side]
                if (minimumDepth === undefined)
                    continue
                for (const finger of fingerTips) {
                    const depth = scenePoint(actor["rig_" + finger + "_" + side]).z
                    verify(depth > minimumDepth,
                           tag + " hand intersects the outfit at " + finger + "_" + side
                           + " depth " + depth.toFixed(3) + " minimum " + minimumDepth)
                }
            }
        }
        clearOfOutfit("Thinking", { thinkRight: 1, foldLeft: 0.88, rightFingerCurl: 0.78 },
                      { r: 0.10, l: 0.23 })
        clearOfOutfit("Cheer", { cheerArms: 1, cheerBounce: 1, calmRight: 0.90,
                                 fingerCurl: 0.05, rightFingerCurl: 0.08 },
                      { l: 0.10, r: 0.23 })
        clearOfOutfit("Neutral speech", { talkRight: 1, fingerCurl: 0.07 }, { r: 0.24 })
        clearOfOutfit("Correct praise", { praiseLeft: 1, fingerCurl: 0.05,
                                          rightFingerCurl: 0.08 },
                      { l: 0.15 })
        clearOfOutfit("Partial weighing", { weighLeft: 1, weighRight: 1, weighSwing: 0.7,
                                            fingerCurl: 0.05, rightFingerCurl: 0.08 },
                      { l: 0.20, r: 0.20 })
        verify(scenePoint(avatar.arms.left.wrist).x > scenePoint(avatar.arms.right.wrist).x + 0.10,
               "Weighing hands crossed through each other")
        clearOfOutfit("Incorrect pause", { stopRight: 1, rightFingerCurl: 0.06 },
                      { r: 0.24 })
        clearOfOutfit("Clarifying question", { askRight: 1, rightPoint: 0.88,
                                               rightFingerCurl: 0.62 }, { r: 0.15 })
        clearOfOutfit("Focusing work hold", { workHands: 1, fingerCurl: 0.25, rightFingerCurl: 0.29 },
                      { l: 0.30, r: 0.30 })
        verify(scenePoint(avatar.arms.left.wrist).x > scenePoint(avatar.arms.right.wrist).x + 0.08,
               "Focusing hands crossed through each other")
        clearOfOutfit("Focus complete", { calmRight: 1, rightFingerCurl: 0.08 }, { r: 0.23 })
    }

    function test_stretchAuxiliaryArmLeavesTheHip() {
        tryVerify(() => avatar.ready)
        const base = neutralAngles()
        avatar.applyArms(Object.assign({}, base, {
            handsOnHips: 1, fingerCurl: 0.05, rightFingerCurl: 0.08
        }))
        const hipWrist = scenePoint(avatar.arms.left.wrist)
        const hipFinger = scenePoint(avatar.actor.rig_middle_tip_l)

        avatar.applyArms(Object.assign({}, base, {
            stretchArms: 1, shoulderRaise: 4.5, fingerCurl: 0.20, rightFingerCurl: 0.08
        }))
        const supportWrist = scenePoint(avatar.arms.left.wrist)
        const supportFinger = scenePoint(avatar.actor.rig_middle_tip_l)
        const raisedWrist = scenePoint(avatar.arms.right.wrist)
        verify(supportWrist.minus(hipWrist).length() > 0.24,
               "The stretch left its auxiliary wrist on the hip")
        verify(supportWrist.x > hipWrist.x + 0.18,
               "The auxiliary wrist did not move outward past the waist")
        verify(supportFinger.x > hipFinger.x + 0.28,
               "The auxiliary fingers remained tucked behind the dress flowers")
        verify(supportWrist.y < hipWrist.y - 0.06,
               "The auxiliary wrist did not relax below waist height")
        verify(supportWrist.z > 0.05 && supportFinger.z > 0.05,
               "The hanging auxiliary hand sank into the dress")
        verify(raisedWrist.y > supportWrist.y + 0.80
               && raisedWrist.x < supportWrist.x - 0.70,
               "The stretch did not raise one arm high on the opposite side")
    }

    function test_everyPreviewGestureMovesAndReturnsSmoothly_data() {
        return [
            { tag: "nod", leftReach: 0, rightReach: 0 },
            { tag: "headPat", leftReach: 0, rightReach: 0 },
            { tag: "surprise", leftReach: 0.35, rightReach: 0.45 },
            { tag: "confused", leftReach: 0, rightReach: 0.45 },
            { tag: "proud", leftReach: 0.30, rightReach: 0.30 },
            { tag: "angry", leftReach: 0.50, rightReach: 0.50 },
            { tag: "shy", leftReach: 0.60, rightReach: 0.60 },
            { tag: "ponder", leftReach: 0.25, rightReach: 0.50 },
            { tag: "wave", leftReach: 0.45, rightReach: 0 },
            { tag: "cheer", leftReach: 0.60, rightReach: 0.60 },
            { tag: "fear", leftReach: 0.50, rightReach: 0.50 },
            { tag: "yawn", leftReach: 0.22, rightReach: 0.60 },
            { tag: "shrug", leftReach: 0.40, rightReach: 0.40 },
            { tag: "peek", leftReach: 0.45, rightReach: 0.35 },
            { tag: "scratch", leftReach: 0, rightReach: 0.55 },
            { tag: "clap", leftReach: 0.40, rightReach: 0.40 },
            { tag: "heart", leftReach: 0.40, rightReach: 0.40 },
            { tag: "point", leftReach: 0, rightReach: 0.50 },
            { tag: "pray", leftReach: 0.40, rightReach: 0.40 },
            { tag: "focusDone", leftReach: 0, rightReach: 0.40 }
        ]
    }

    function test_everyPreviewGestureMovesAndReturnsSmoothly(data) {
        tryVerify(() => avatar.ready)
        avatar.feedback = ""
        avatar.motion = Motion.create(avatar.performance, avatar.feedbackSerial)
        for (let frame = 0; frame < 120; ++frame)
            avatar.advance(1 / 60)

        const origin = Qt.vector3d(0, 0, 0)
        const arms = [avatar.arms.left, avatar.arms.right]
        const spans = arms.map(arm => arm.upper + arm.lower)
        const rest = arms.map(arm => arm.wrist.mapPositionToScene(origin))
        let previous = rest.slice()
        let velocity = [Qt.vector3d(0, 0, 0), Qt.vector3d(0, 0, 0)]
        let peakSpeed = [0, 0]
        let peakStep = [0, 0]
        let reach = [0, 0]

        avatar.feedback = data.tag
        ++avatar.feedbackSerial
        const frames = Math.ceil((Motion.actionLengths[data.tag] + 0.75) * 60)
        for (let frame = 0; frame < frames; ++frame) {
            avatar.advance(1 / 60)
            for (let side = 0; side < 2; ++side) {
                const position = arms[side].wrist.mapPositionToScene(origin)
                const nextVelocity = position.minus(previous[side])
                peakSpeed[side] = Math.max(peakSpeed[side], nextVelocity.length() / spans[side])
                peakStep[side] = Math.max(peakStep[side],
                    nextVelocity.minus(velocity[side]).length() / spans[side])
                reach[side] = Math.max(reach[side], position.minus(rest[side]).length() / spans[side])
                velocity[side] = nextVelocity
                previous[side] = position
            }
        }
        for (let side = 0; side < 2; ++side) {
            verify(peakSpeed[side] < 0.11, data.tag + " wrist moves too quickly on side " + side)
            verify(peakStep[side] < 0.025, data.tag + " wrist changes velocity abruptly on side " + side)
            verify(previous[side].minus(rest[side]).length() / spans[side] < 0.12,
                   data.tag + " wrist does not settle after the gesture on side " + side)
        }
        if (data.leftReach > 0)
            verify(reach[0] > data.leftReach, data.tag + " did not use the left arm")
        if (data.rightReach > 0)
            verify(reach[1] > data.rightReach, data.tag + " did not use the right arm")
        avatar.feedback = ""
    }
}
