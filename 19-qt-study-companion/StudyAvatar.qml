import QtQuick
import QtQuick3D
import "AvatarMotion.js" as Motion
import "AvatarLegs.js" as Legs
import "AvatarHands.js" as Hands
import "AvatarArms.js" as Arms
import "AvatarHair.js" as Hair
import "AvatarPerformances.js" as Performances

View3D {
    id: view

    required property url rigSource
    property string characterId: ""
    required property int pose
    required property bool moving
    property bool reducedMotion: false
    property string ambientMode: "normal"
    property bool panelOpen: false
    property bool waitingConfirmation: false
    property int animationSeed: 0x5a17c0de
    required property int reactionSerial
    required property string speechText
    required property real speechDuration
    required property string speechTone
    required property point lookTarget
    required property bool trackingCursor
    required property bool pressed
    required property bool dragging
    required property string feedback
    required property int feedbackSerial
    property bool previewing: false
    signal rigFinished(url source, bool ready)

    readonly property bool ready: rig.status === Loader3D.Ready && actor && actor.rig_head !== undefined
    readonly property real frameHeight: actor && actor.avatarHeight > 0 ? actor.avatarHeight : 2.73
    readonly property real frameWidth: actor && actor.avatarWidth > 0 ? Math.max(1.55, actor.avatarWidth * 1.16) : 1.55
    readonly property real frameAspect: frameWidth / frameHeight
    readonly property real magnification: Math.max(1, Math.min(height / frameHeight, width / 1.55))
    readonly property point headPoint: Qt.point(width / 2 + headX * magnification,
                                                height / 2 - (headY - camera.y) * magnification)
    readonly property vector3d screenNormal: Qt.vector3d(0, 0, 1)
    readonly property vector3d screenHorizontal: Qt.vector3d(1, 0, 0)
    readonly property vector3d screenVertical: Qt.vector3d(0, 1, 0)
    readonly property vector3d forearmAxis: Qt.vector3d(0.8, -0.6, 0)
    readonly property var poseNames: ["idle", "greet", "thinking", "talking", "focusing", "celebrate", "concern", "preparing"]

    environment: SceneEnvironment {
        backgroundMode: SceneEnvironment.Transparent
        antialiasingMode: SceneEnvironment.MSAA
        antialiasingQuality: SceneEnvironment.High
        tonemapMode: SceneEnvironment.TonemapModeLinear
    }

    camera: OrthographicCamera {
        id: camera
        y: view.actor && view.actor.avatarCenter !== undefined ? view.actor.avatarCenter : 1.25
        z: 5
        clipNear: 0.1
        clipFar: 10
        horizontalMagnification: view.magnification
        verticalMagnification: view.magnification
    }

    DirectionalLight {
        color: "#f8fbff"
        brightness: 0.89
        eulerRotation: Qt.vector3d(-23, -19, 0)
    }
    DirectionalLight {
        color: "#bed4f1"
        brightness: 0.23
        eulerRotation: Qt.vector3d(-15, 118, 0)
    }

    Loader3D {
        id: rig
        asynchronous: true
        source: view.rigSource
        onLoaded: {
            view.joints = {}
            view.motion = Motion.create(view.performance, view.feedbackSerial, view.animationSeed)
            const compatible = view.ready
            view.body = compatible ? Legs.bind(view.actor) : null
            view.hands = compatible ? Hands.bind(view.actor) : null
            view.arms = compatible ? Arms.bind(view.actor) : null
            view.hair = compatible ? Hair.bind(view.actor) : null
            if (compatible) {
                const head = view.actor.rig_head.scenePosition
                const eye = view.actor.rig_eye_l || view.actor.rig_eye_r
                view.headX = head.x
                view.headY = eye ? eye.scenePosition.y : head.y + view.frameHeight * 0.045
                view.armOffset = Qt.point(view.restArmOffset("l"), -view.restArmOffset("r"))
                view.advance(1 / 60)
            }
            const loadedSource = source
            Qt.callLater(view.reportRigResult, loadedSource, compatible)
        }
        onStatusChanged: {
            if (status === Loader3D.Error) {
                const failedSource = source
                Qt.callLater(view.reportRigResult, failedSource, false)
            }
        }
    }

    function reportRigResult(source, compatible) {
        if (source.toString() === rigSource.toString())
            rigFinished(source, compatible)
    }

    FrameAnimation {
        running: view.ready && view.moving
        onTriggered: {
            if (view.hair && frameTime > 0.10)
                Hair.reset(view.hair)
            const elapsed = Math.min(frameTime, 1 / 20)
            if (view.ambientMode === "quiet") {
                view.quietAccumulator += elapsed
                if (view.quietAccumulator < 1 / 30)
                    return
                const reducedStep = Math.min(view.quietAccumulator, 1 / 20)
                view.quietAccumulator = 0
                view.advance(reducedStep)
            } else {
                view.quietAccumulator = 0
                view.advance(elapsed)
            }
        }
    }

    readonly property var performance: Performances.forCharacter(characterId)
    property var motion: Motion.create(null, -1, animationSeed)
    onPerformanceChanged: motion = Motion.create(performance, feedbackSerial, animationSeed)
    onAnimationSeedChanged: motion = Motion.create(performance, feedbackSerial, animationSeed)
    property var joints: ({})
    property var body: null
    property var hands: null
    property var arms: null
    property var hair: null
    readonly property var motionCapabilities: ({
        leftArm: !!arms && !!arms.left,
        rightArm: !!arms && !!arms.right,
        heart: !!actor && !!arms && !!arms.left && !!arms.right && !!hands && !!hands.l && !!hands.r
            && !!actor.rig_thumb_tip_l && !!actor.rig_thumb_tip_r
            && !!actor.rig_index_tip_l && !!actor.rig_index_tip_r,
        speech: !!actor && actor.morph_talk_open !== undefined
    })
    property point armOffset: Qt.point(0, 0)
    property real headX: 0
    property real headY: 2.15
    property real quietAccumulator: 0
    readonly property var actor: rig.item
    onMovingChanged: {
        if (!moving && ready && hair)
            Hair.reset(hair)
    }
    onReducedMotionChanged: {
        if (reducedMotion && ready) {
            if (hair)
                Hair.reset(hair)
            motion = Motion.create(performance, feedbackSerial, animationSeed)
            advance(1 / 60)
        }
    }
    onAmbientModeChanged: {
        quietAccumulator = 0
        if (hair)
            Hair.reset(hair)
    }

    function restArmOffset(side) {
        const shoulder = actor["rig_upper_arm_" + side]
        const elbow = actor["rig_forearm_" + side]
        if (!shoulder || !elbow)
            return 0
        const from = shoulder.scenePosition
        const to = elbow.scenePosition
        const angle = Math.atan2(to.y - from.y, Math.abs(to.x - from.x)) * 180 / Math.PI
        // The authored clips assume the angle of the default model's upper arm.
        return Math.max(-7, Math.min(7, -37.9 - angle))
    }

    function rotateJoint(name, roll, pitch, yaw) {
        let entry = joints[name]
        if (!entry) {
            const bone = actor["rig_" + name]
            const rotation = bone ? bone.rotation : null
            entry = { node: bone, base: rotation
                      ? Qt.quaternion(rotation.scalar, rotation.x, rotation.y, rotation.z) : null }
            joints[name] = entry
        }
        const bone = entry.node
        if (!bone)
            return null
        bone.rotation = entry.base
        if (Math.abs(roll) > 0.01)
            bone.rotate(roll, screenNormal, Node.SceneSpace)
        if (Math.abs(pitch) > 0.01)
            bone.rotate(pitch, screenHorizontal, Node.SceneSpace)
        if (Math.abs(yaw) > 0.01)
            bone.rotate(yaw, screenVertical, Node.SceneSpace)
        return bone
    }

    function applyArm(side, arm, roll, reach, elbow, bend, shift, raise = 0) {
        const sign = side === "l" ? 1 : -1
        const lift = sign * Arms.shoulderLift(elbow)
        const upperRoll = roll + lift
        // Share a small part of the lift with the shoulder girdle while
        // preserving the authored total rotation of the upper arm.
        const support = arm && arm.clavicleCarriesArm ? lift * 0.14 : 0
        // Positive reach folds the hand behind the torso on this rig and makes
        // the forearm disappear through the dress. Keep hand paths at or in
        // front of the body while retaining their authored forward extension.
        const forward = Arms.forwardReach(reach)
        const depth = sign * forward * 0.55
        const neutralRoll = side === "l" ? -35 : 34
        rotateJoint("clavicle_" + side, shift * 1.2 + (upperRoll - neutralRoll) * 0.11 + support
                    + (side === "l" ? raise : -raise),
                    forward * 0.16, depth * 0.42)
        rotateJoint("upper_arm_" + side, upperRoll - support, forward, depth)
        const helperSupport = arm && !arm.clavicleCarriesHelper ? support * 0.65 : 0
        rotateJoint("shoulder_helper_" + side, upperRoll * 0.23 + helperSupport, forward * 0.25, 0)
        rotateJoint("forearm_" + side, elbow, bend, 0)
        rotateJoint("elbow_helper_" + side, elbow * 0.41, bend * 0.41, 0)
    }

    function applyArms(a) {
        const raise = a.shoulderRaise || 0
        applyArm("l", arms ? arms.left : null, a.leftArm + armOffset.x, a.leftReach, a.leftElbow, a.leftBend, a.shift, raise)
        applyArm("r", arms ? arms.right : null, a.rightArm + armOffset.y, a.rightReach, a.rightElbow, a.rightBend, a.shift, raise)
        applyHand("l", a.wrist, a.wristPitch, a.palm, a.fingerCurl, a.peace, a.fingerRipple, a.point)
        applyHand("r", a.rightWrist, a.rightWristPitch, a.rightPalm, a.rightFingerCurl, 0, a.rightFingerRipple, a.rightPoint)
        if (arms)
            Arms.move(arms, a)
    }

    function applyHand(side, roll, pitch, palm, curlAmount, peace, ripple, point = 0) {
        const hand = hands ? hands[side] : null
        if (hand) {
            const arm = arms ? (side === "l" ? arms.left : arms.right) : null
            Hands.move(hand, arm ? arm.elbowHelper : null, roll, pitch, palm, curlAmount, peace, ripple, point)
            return
        }
        const wrist = rotateJoint("wrist_" + side, roll + palm * 0.11, pitch, 0)
        if (wrist && Math.abs(palm) > 0.01) {
            const axis = side === "l" ? forearmAxis : Qt.vector3d(-forearmAxis.x, forearmAxis.y, 0)
            wrist.rotate(palm, axis, Node.LocalSpace)
        }

        for (const finger of ["index", "middle", "ring", "pinky"]) {
            const spread = finger === "index" ? -9 : finger === "middle" ? 6 : 0
            const fingerLength = finger === "index" ? 0.72 : finger === "middle" ? 0.87 : 1.12
            const resistance = finger === "index" ? 1 - Math.max(point, peace * 0.87)
                : finger === "middle" ? 1 - peace * 0.87 : 1
            const curl = (curlAmount - Math.max(0, 1.12 - fingerLength) * 0.25 * ripple) * fingerLength * resistance
            rotateJoint(finger + "_base_" + side, spread * peace, -21 * curl, 0)
            rotateJoint(finger + "_middle_" + side, 0, -38 * curl, 0)
            rotateJoint(finger + "_tip_" + side, 0, -22 * curl, 0)
        }
    }

    function advance(dt) {
        if (!actor)
            return

        const frame = Motion.step(motion, reducedMotion ? "idle" : poseNames[pose], reactionSerial, dt, {
            x: lookTarget.x, y: lookTarget.y, trackingCursor: trackingCursor,
            pressed: pressed && !reducedMotion, dragging: dragging && !reducedMotion,
            feedback: feedback, feedbackSerial: feedbackSerial,
            previewing: previewing || reducedMotion,
            leftArm: motionCapabilities.leftArm, rightArm: motionCapabilities.rightArm,
            speechText: speechText, speechDuration: speechDuration, speechTone: speechTone,
            ambient: ambientMode, panelOpen: panelOpen, waitingConfirmation: waitingConfirmation
        }, performance)
        const a = frame.angles
        if (body) {
            Legs.move(body, rotateJoint("waist", 0, 0, 0), a)
            rotateJoint("lower_spine", a.lowerSpineRoll, a.lowerSpinePitch, -1.9 * a.shift)
        }
        const hasEyes = actor.rig_eye_l !== undefined || actor.rig_eye_r !== undefined
        const armAsymmetry = (a.leftArm + 35) - (a.rightArm - 34) + 0.7 * (a.leftReach + a.rightReach)
        const gestureYaw = Math.max(-7, Math.min(7, armAsymmetry * 0.09))
        rotateJoint("chest", a.chestRoll, 1.3 * frame.breath, a.chestYaw + gestureYaw)
        rotateJoint("neck", 0.29 * frame.neck.roll, 0.31 * frame.neck.pitch, 0.25 * frame.neck.yaw)
        rotateJoint("head", 0.71 * a.headRoll,
                    0.69 * a.headPitch + (hasEyes ? 0 : frame.gazeY * 1.8),
                    0.75 * a.headYaw + (hasEyes ? 0 : frame.gazeX * 2.8))
        const eyePitch = 5.6 * frame.gazeY - 0.20 * a.headPitch
        const eyeYaw = 8.0 * frame.gazeX - 0.20 * a.headYaw
        const leftEye = Motion.eyeAngles(eyeYaw, eyePitch, "l")
        const rightEye = Motion.eyeAngles(eyeYaw, eyePitch, "r")
        rotateJoint("eye_l", 0, leftEye.pitch, leftEye.yaw)
        rotateJoint("eye_r", 0, rightEye.pitch, rightEye.yaw)
        applyArms(a)
        if (hair && !reducedMotion)
            Hair.move(hair, dt)

        const blink = frame.blink
        const speaking = Math.min(1, frame.open + frame.wide + frame.round)
        const hasSmile = actor.morph_smile !== undefined
        const hasLaugh = actor.morph_laugh !== undefined
        const smile = a.smile * (1 - 0.83 * speaking)
            + (!hasLaugh && hasSmile ? a.laugh * (1 - speaking) * 0.42 : 0)
        const hasHappyEyes = actor.morph_happy_eyes !== undefined
        const happy = hasHappyEyes ? a.happy : 0
        applyMorph("morph_blink", blink)
        applyMorph("morph_happy_eyes", (1 - blink) * happy)
        applyMorph("morph_focus_eyes", (1 - blink) * a.squint * (1 - 0.78 * happy))
        applyMorph("morph_smile", smile)
        applyMorph("morph_laugh", a.laugh * (1 - speaking) + (!hasSmile ? smile * 0.58 : 0))
        applyMorph("morph_talk_open", frame.open
            + (actor.morph_talk_wide === undefined ? frame.wide * 0.35 : 0)
            + (actor.morph_talk_round === undefined ? frame.round * 0.7 : 0))
        applyMorph("morph_talk_wide", frame.wide)
        applyMorph("morph_talk_round", frame.round)
    }

    function applyMorph(name, weight) {
        if (actor[name] !== undefined)
            actor[name] = Math.max(0, Math.min(1, weight))
    }
}
