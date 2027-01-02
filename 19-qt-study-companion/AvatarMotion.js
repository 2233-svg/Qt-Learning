.pragma library

const idle = {
    chestYaw: 0, chestRoll: 0, headYaw: 0, headPitch: -1, headRoll: 0,
    shift: 0, dip: 0.35, lean: 0,
    leftArm: -35, rightArm: 34, leftElbow: 8, rightElbow: -7,
    leftReach: -3, rightReach: -2, leftBend: -9, rightBend: -7,
    palm: -7, wrist: -2, wristPitch: 3, rightWrist: 1, rightWristPitch: 2, rightPalm: 7,
    fingerCurl: 0.25, rightFingerCurl: 0.28, peace: 0, smile: 0.055, laugh: 0, squint: 0, happy: 0,
    eyeX: 0, eyeY: 0, fingerRipple: 0, rightFingerRipple: 0, point: 0, rightPoint: 0,
    cheekLeft: 0, cheekRight: 0, clap: 0, clapGap: 1, heart: 0, pray: 0,
    coverMouth: 0, coverChest: 0, handsOnHips: 0, crossArms: 0, shyFace: 0,
    questionLeft: 0, questionRight: 0, waveLeft: 0, waveRight: 0, waveSwing: 0,
    scratchLeft: 0, scratchRight: 0, scratchStroke: 0, pointLeft: 0, pointRight: 0,
    shrugLeft: 0, shrugRight: 0, defendArms: 0, cheerArms: 0, cheerBounce: 0,
    stretchArms: 0, shoulderRaise: 0
}

const actionLengths = {
    nod: 1.18, headPat: 1.48, surprise: 2.22, confused: 2.06, proud: 2.30, angry: 2.32,
    shy: 2.50, ponder: 2.45, wave: 2.35, cheer: 2.60, fear: 2.28, yawn: 2.62,
    stretch: 2.62, shrug: 2.25, peek: 2.20, scratch: 2.40, clap: 2.25, heart: 2.38,
    point: 2.20, pray: 2.30, listen: 1.12, inspect: 1.55, missed: 1.26,
    cancel: 1.12, focusStart: 1.12, focusDone: 2.16, taskStart: 1.36, taskDone: 1.30,
    lift: 0.55, settle: 0.50
}

function previewDuration(name) {
    return Math.round(((actionLengths[name] || 1) + 0.30) * 1000)
}

const characterRest = { leftArm: -41, rightArm: 40, leftReach: -6, rightReach: -5 }

// Each clip specifies angles relative to the PMX rest pose, in degrees.
const clips = {
    greet: { chestYaw: -4, chestRoll: -1.5, headYaw: 3, headRoll: -5, shift: 0.42,
        leftArm: -7, leftElbow: 83, leftReach: -9, palm: -48, fingerCurl: 0.08,
        smile: 0.32, happy: 0.11 },
    thinking: { chestYaw: 5, chestRoll: 2, headYaw: -6, headPitch: 2, headRoll: 7,
        shift: -0.5, lean: 0.28, squint: 0.17, smile: 0.065 },
    preparing: { chestYaw: -1, headYaw: 1, headPitch: -2.8, headRoll: -1.5,
        shift: 0.18, smile: 0.19, happy: 0.08 },
    talking: { chestYaw: -2, headYaw: 1.5, headPitch: 0.8, smile: 0.15 },
    focusing: { chestYaw: 3, chestRoll: 1.6, headYaw: -4, headPitch: 6, headRoll: 2,
        leftArm: -37, rightArm: 37, shift: -0.22, lean: 0.25, squint: 0.20 },
    celebrate: { chestYaw: -6, chestRoll: -2, headYaw: 3, headRoll: -7, headPitch: -5,
        leftArm: -12, leftElbow: 109, leftReach: -8, palm: -61, fingerCurl: 0.85, peace: 1, shift: 0.56,
        smile: 0.46, laugh: 0.30, happy: 0.23 },
    concern: { chestYaw: 2, chestRoll: 1.2, headYaw: -2, headPitch: 3, headRoll: 5,
        squint: 0.26, smile: 0 }
}

const jointSpeeds = {
    leftArm: 10, rightArm: 10, leftElbow: 7.5, rightElbow: 7.5,
    leftReach: 9, rightReach: 9, leftBend: 8, rightBend: 8,
    palm: 8, wrist: 8, wristPitch: 8, rightWrist: 8, rightWristPitch: 8, rightPalm: 8,
    fingerCurl: 10, rightFingerCurl: 10, peace: 10, shift: 4.2, dip: 5, lean: 4.5,
    headRoll: 10, headPitch: 9, headYaw: 13, chestYaw: 7, chestRoll: 7, clapGap: 34,
    waveSwing: 26, scratchStroke: 30, cheerBounce: 22, shoulderRaise: 12
}

function create(performance = null, feedbackSerial = -1) {
    const values = Object.assign({}, idle)
    if (performance) {
        Object.assign(values, characterRest)
        addPose(values, performance.idle, 1)
    }
    return { time: 0, phase: 0, pose: "", reaction: -1, blinkAt: 2.4,
        action: "", feedbackSerial: feedbackSerial, feedbackAt: 0, hold: 0, lift: 0,
        feedbackCounts: {}, transitionFrom: null, transitionAt: 0,
        fidgetAt: 3.5, fidgetSide: 1, stillFor: 0, lookX: 0, lookY: 0,
        gazeX: 0, gazeY: 0, open: 0, wide: 0, round: 0, speech: null,
        actionOpen: 0, actionWide: 0, actionRound: 0, actionBlink: 0,
        actionOpenTarget: 0, actionWideTarget: 0, actionRoundTarget: 0, actionBlinkTarget: 0,
        variant: 0, idleActionAt: 9 + Math.random() * 6, idleActionStarted: -100,
        idleActionKind: -1, values: values, targetHistory: [], springs: {}, neck: null }
}

function smooth(t) {
    t = Math.max(0, Math.min(1, t))
    return t * t * (3 - 2 * t)
}

// VRM LookAt bone range maps limit inner and outer yaw separately, and
// use asymmetric vertical limits. The PMX rigs keep their authored rest axes.
function eyeAngles(yaw, pitch, side) {
    const inner = side === "l" ? yaw > 0 : yaw < 0
    const yawLimit = inner ? 9 : 12
    const pitchLimit = pitch < 0 ? 8 : 10
    return {
        yaw: yawLimit * Math.tanh(yaw / yawLimit),
        pitch: pitchLimit * Math.tanh(pitch / pitchLimit)
    }
}

function envelope(time, start, peak, end) {
    return time < peak ? smooth((time - start) / (peak - start))
                       : 1 - smooth((time - peak) / (end - peak))
}

function heldGesture(time, start, reach, release, end) {
    return smooth((time - start) / (reach - start)) * (1 - smooth((time - release) / (end - release)))
}

const handChannels = {
    palm: true, rightPalm: true, wrist: true, rightWrist: true, wristPitch: true,
    rightWristPitch: true, fingerCurl: true, rightFingerCurl: true, peace: true, point: true, rightPoint: true
}
const armChannels = {
    leftElbow: true, rightElbow: true, leftBend: true, rightBend: true
}
const shoulderChannels = { leftArm: true, rightArm: true, leftReach: true, rightReach: true }
const balanceChannels = { shift: true, lean: true, dip: true }
const expressionChannels = { eyeX: true, eyeY: true, smile: true, squint: true, happy: true, laugh: true }

function addPose(goal, pose, body, arm = body, hand = arm, face = body, shoulder = arm, balance = body) {
    for (const key in pose) {
        const amount = expressionChannels[key] ? face : handChannels[key] ? hand
            : armChannels[key] ? arm : shoulderChannels[key] ? shoulder
            : balanceChannels[key] ? balance : body
        goal[key] += pose[key] * amount
    }
}

function travel(time, from, to) {
    const t = Math.max(0, Math.min(1, (time - from) / (to - from)))
    return t * t * t * (t * (6 * t - 15) + 10)
}

const paths = {
    offer: { clearance: 7, reach: 6, drop: 6 },
    consider: { clearance: 3.8, reach: 10, drop: 3.5 },
    acknowledge: { clearance: 9, reach: 3, drop: 7 },
    correct: { clearance: 3, reach: 7, drop: 4 },
    celebrate: { clearance: 11, reach: 4, drop: 9 }
}

function sculptPath(goal, pose, settle, returnArc, path) {
    const liftL = Math.min(1, Math.abs(pose.leftElbow || 0) / 58)
    const liftR = Math.min(1, Math.abs(pose.rightElbow || 0) / 58)
    // The elbow clears the torso on the way up. On the way down the elbow
    // drops first while the upper arm still supports the hand.
    goal.leftArm += liftL * (path.clearance * settle + 2 * returnArc)
    goal.rightArm -= liftR * (path.clearance * settle + 2 * returnArc)
    goal.leftReach -= liftL * (path.reach * settle + 1.6 * returnArc)
    goal.rightReach -= liftR * (path.reach * settle + 1.6 * returnArc)
    goal.leftElbow -= liftL * (3 * settle + path.drop * returnArc)
    goal.rightElbow += liftR * (3 * settle + path.drop * returnArc)
    goal.leftBend -= liftL * (4 * settle + 1.2 * returnArc)
    goal.rightBend -= liftR * (4 * settle + 1.2 * returnArc)
    goal.chestRoll += (liftR - liftL) * (2.3 * settle + 0.9 * returnArc)
}

function performGesture(goal, pose, t, start, arrive, release, end, amount = 1, path = paths.offer) {
    // Postural weight and eyes anticipate the gesture. The fingers arrive last.
    const weight = (enter, leave = enter) => amount * travel(t - enter, start, arrive)
        * (1 - travel(t - leave, release, end))
    const hand = weight(0.18, 0.16)
    addPose(goal, pose, weight(-0.02), weight(0.082, -0.02), hand,
        weight(-0.075, 0.10), weight(0.025, 0.04), weight(-0.10, 0.03))
    const lift = travel(t - 0.028, start, arrive)
    const lower = travel(t + 0.015, release, end)
    sculptPath(goal, pose, amount * 4 * lift * (1 - lift), amount * 4 * lower * (1 - lower), path)
    const fingers = 0.16 + 0.52 * envelope(t, start + 0.20, arrive + 0.16, end + 0.27)
    const openLeft = Math.abs(pose.palm || 0) / 50
    const openRight = Math.abs(pose.rightPalm || 0) / 50
    goal.wristPitch += 13 * openLeft * hand
    goal.rightWristPitch += 13 * openRight * hand
    if (!pose.fingerCurl)
        goal.fingerCurl -= 0.18 * openLeft * hand
    if (!pose.rightFingerCurl)
        goal.rightFingerCurl -= 0.18 * openRight * hand
    goal.fingerRipple += fingers * hand * (openLeft + Math.abs(pose.fingerCurl || 0))
    goal.rightFingerRipple += fingers * hand * (openRight + Math.abs(pose.rightFingerCurl || 0))
    goal.fingerCurl += 0.48 * hand * (pose.point || 0)
    goal.rightFingerCurl += 0.48 * hand * (pose.rightPoint || 0)
}

function performIdle(goal, state, style, allowAction) {
    const t = (state.time - state.fidgetAt) * style.tempo
    if (t > 2.5) {
        state.fidgetAt = state.time + (3.9 + Math.random() * 3.1) / style.tempo
        state.fidgetSide *= -1
    }
    if (allowAction && state.time >= state.idleActionAt) {
        state.idleActionKind = (state.idleActionKind + 1 + Math.floor(Math.random() * 5)) % 6
        state.idleActionStarted = state.time
        state.idleActionAt = state.time + 8 + Math.random() * 7
    }
    const idleTime = (state.time - state.idleActionStarted) * style.tempo
    if (allowAction && idleTime >= 0 && idleTime < 2.65) {
        performRichReaction(goal, state, idleActionName(state.idleActionKind), idleTime,
                            state.idleActionKind, 0.62)
        return 0
    }
    if (!allowAction || t < 0 || t > 2.5)
        return 0
    performGesture(goal, style.fidget, t, 0, 0.61, 1.05, 2.16)
    return envelope(t, 0, 0.53, 1.91)
}

function idleActionName(kind) {
    return ["yawn", "stretch", "peek", "scratch", "shrug", "ponder"][Math.max(0, kind) % 6]
}

function mirrorPose(pose) {
    const mirrored = Object.assign({}, pose)
    const pairs = [
        ["leftArm", "rightArm", true], ["leftElbow", "rightElbow", true],
        ["leftReach", "rightReach", false], ["leftBend", "rightBend", false],
        ["wrist", "rightWrist", true], ["wristPitch", "rightWristPitch", false],
        ["palm", "rightPalm", true], ["fingerCurl", "rightFingerCurl", false],
        ["point", "rightPoint", false]
    ]
    for (const pair of pairs) {
        const left = pose[pair[0]] || 0
        const right = pose[pair[1]] || 0
        mirrored[pair[0]] = pair[2] ? -right : right
        mirrored[pair[1]] = pair[2] ? -left : left
    }
    mirrored.peace = 0
    return mirrored
}

function performCharacter(goal, state, style, input) {
    const t = state.phase * (input.previewing ? 1 : style.tempo)
    switch (state.pose) {
    case "greet":
        performGesture(goal, style.greet, t, 0, 0.39, 0.61, 1.28, 1, paths.acknowledge)
        if (style.greet.wrist)
            goal.wrist += Math.abs(style.greet.wrist) * 1.04 * wave(t)
        if (style.greet.rightWrist)
            goal.rightWrist -= Math.abs(style.greet.rightWrist) * 1.04 * wave(t)
        break
    case "thinking": {
        const look = smooth(t / 0.35)
        // Hold a quiet attentive posture between occasional deliberate adjustments.
        addPose(goal, style.think, look * 0.43, look * 0.12, look * 0.12, look * 0.52)
        const adjustment = t < 4 ? t : 1 + (t - 4) % 6.5
        performGesture(goal, style.think, adjustment, 0.89, 1.57, 2.17, 3.49, 0.74, paths.consider)
        goal.eyeY += 0.09 * envelope(adjustment, 0.65, 1.47, 2.60)
        break
    }
    case "preparing":
        performGesture(goal, style.present, t, 0.07, 0.32, 0.49, 0.98, 0.25)
        goal.headPitch -= 5 * envelope(t, 0.02, 0.28, 0.77)
        goal.eyeY -= 0.09 * envelope(t, 0, 0.16, 0.61)
        break
    case "focusing":
        addPose(goal, style.think, 0.35, 0.13, 0.13, 0.37)
        goal.headPitch += 2.1
        goal.eyeY += 0.09
        break
    case "talking": {
        const length = input.speechDuration * style.tempo
        const phrase = smooth((length - 0.95) / 1.45)
        const tone = input.speechTone
        const vitality = style.vitality
        const gesture = 0.55 + 0.45 * phrase
        const variant = input.previewing ? 0 : Math.abs(state.reaction) % 3
        const otherSide = variant === 1
        switch (tone) {
        case "correct":
            goal.headPitch += 7.5 * vitality * envelope(t, 0.02, 0.20, 0.45)
            goal.dip += 0.30 * vitality * envelope(t, 0, 0.19, 0.51)
            addPose(goal, style.correct, 0, 0, 0, 0.53 * envelope(t, 0.02, 0.30, 1.38))
            performGesture(goal, otherSide ? mirrorPose(style.correct) : style.correct,
                t, 0.11 + variant * 0.06, 0.55 + variant * 0.05, 0.88 + variant * 0.05,
                1.49 + variant * 0.08, gesture, variant === 2 ? paths.offer : paths.acknowledge)
            break
        case "incorrect":
            goal.headYaw += 7.5 * vitality * envelope(t, 0.015, 0.29, 0.67) * Math.sin((t - 0.15) * 15)
            goal.squint += 0.16 * envelope(t, 0, 0.32, 0.93)
            performGesture(goal, otherSide ? mirrorPose(style.incorrect) : style.incorrect,
                t, 0.29 + variant * 0.08, 0.82 + variant * 0.06, 1.18 + variant * 0.07,
                1.91 + variant * 0.09, gesture, paths.correct)
            break
        case "partial":
            goal.headPitch += 5.8 * vitality * envelope(t, 0.03, 0.23, 0.63)
            performGesture(goal, otherSide ? mirrorPose(style.correct) : style.correct,
                t, 0.06, 0.41, 0.45, 0.91, gesture * 0.40, paths.acknowledge)
            performGesture(goal, otherSide ? style.incorrect : mirrorPose(style.incorrect),
                t, 0.70, 1.13, 1.40, 2.03, gesture * 0.56, paths.correct)
            break
        case "clarify":
            addPose(goal, style.think, 0.31, 0, 0, 0.25)
            goal.headRoll += (style.think.headRoll > 0 ? 7 : -7) * envelope(t, 0.03, 0.49, 1.72)
            goal.lean += 0.39 * envelope(t, 0.13, 0.70, 1.78)
            goal.headPitch -= 4 * envelope(t, 0.04, 0.31, 1.23)
            performGesture(goal, otherSide ? mirrorPose(style.present) : style.present,
                t, 0.32 + variant * 0.07, 0.78 + variant * 0.06, 1.16 + variant * 0.05,
                1.86 + variant * 0.07, gesture * 0.58, paths.consider)
            break
        default:
            goal.headPitch += 5.5 * vitality * envelope(t, 0.05, 0.31, 0.70)
            performGesture(goal, otherSide ? mirrorPose(style.present) : style.present,
                t, 0.08 + variant * 0.08, 0.59 + variant * 0.05, 0.90 + variant * 0.06,
                1.61 + variant * 0.07, gesture, variant === 2 ? paths.acknowledge : paths.offer)
            performGesture(goal, otherSide ? style.present : mirrorPose(style.present),
                t, 1.19 + variant * 0.11, 1.67 + variant * 0.09, 1.89 + variant * 0.09,
                2.60 + variant * 0.09, phrase * 0.47 * smooth((length - 1.75) / 0.70),
                variant === 1 ? paths.acknowledge : paths.consider)
        }
        break
    }
    case "concern":
        performGesture(goal, style.incorrect, t, 0.04, 0.46, 0.73, 1.42, 0.52)
        break
    case "celebrate":
        performGesture(goal, style.celebrate, t, 0.02, 0.53, 1.29, 2.43, 1, paths.celebrate)
        goal.dip += style.vitality * (0.36 * envelope(t, 0, 0.20, 0.49)
            - 0.22 * envelope(t, 0.31, 0.57, 0.97))
        performGesture(goal, style.correct, t, 1.47, 1.82, 2.02, 2.60, 0.28)
        break
    }
}

function wave(time) {
    return envelope(time, 0.42, 0.71, 1.20) * Math.sin((time - 0.41) * 20)
}

function performRichReaction(goal, state, name, t, variant, strength = 1) {
    const flip = variant % 2 === 1
    const amount = (1 - (variant % 3) * 0.07) * strength
    const pulse = envelope(t, 0.03, 0.28, 0.72)
    const settle = envelope(t, 0.52, 1.02, 2.48)
    const side = flip ? -1 : 1
    // Facial changes rise with the posture, remain while the gesture is held
    // and relax with its release instead of fading after the opening frames.
    const holdExpression = (start, reach, release, end) =>
        heldGesture(t, start, reach, release, end) * strength
    const gesture = (pose, start, arrive, release, end, path = paths.offer, scale = amount) =>
        performGesture(goal, pose, t, start, arrive, release, end, scale, path)

    switch (name) {
    case "nod": {
        const first = envelope(t, 0.08, 0.28, 0.54)
        const second = envelope(t, 0.48, 0.70, 1.02)
        goal.headPitch += (11.5 * first + 7.0 * second) * amount
        goal.dip += (0.12 * first + 0.07 * second) * amount
        const face = holdExpression(0.06, 0.32, 0.86, 1.13)
        goal.smile += 0.16 * face
        goal.happy += 0.16 * face
        break
    }
    case "headPat": {
        const hold = holdExpression(0.06, 0.36, 1.02, 1.42)
        const nuzzle = envelope(t, 0.55, 0.74, 0.98) * strength
        goal.headRoll += side * 13 * hold
        goal.headPitch -= 4.5 * hold
        goal.headPitch += 3.2 * nuzzle
        goal.shift += side * 0.11 * hold
        goal.chestRoll += side * 2.4 * hold
        goal.dip += 0.05 * hold
        goal.shoulderRaise += 3.5 * hold
        goal.smile += 0.36 * hold
        goal.happy += 0.56 * hold
        state.actionBlinkTarget = 0.34 * envelope(t, 0.10, 0.23, 0.44) * strength
        break
    }
    case "surprise": {
        const cover = holdExpression(0.02, 0.34, 1.03, 2.10)
        const support = holdExpression(0.08, 0.46, 1.05, 2.08)
        const gasp = holdExpression(0.05, 0.30, 1.06, 1.52)
        goal.coverMouth = cover
        goal.coverChest = support
        goal.lean -= 0.43 * gasp
        goal.shift -= 0.38 * gasp
        goal.headPitch += 5.5 * gasp
        goal.headRoll += side * 3.2 * gasp
        goal.shoulderRaise += 6.0 * gasp
        state.actionOpenTarget = 0.62 * gasp
        state.actionRoundTarget = 0.46 * gasp
        state.actionWideTarget = 0.10 * gasp
        state.actionBlinkTarget = 0.82 * envelope(t, 0.84, 0.92, 1.10) * strength
        break
    }
    case "confused": {
        const hold = holdExpression(0.05, 0.32, 1.16, 1.98)
        const face = holdExpression(0.04, 0.26, 1.20, 1.94)
        if (flip)
            goal.questionLeft = holdExpression(0.12, 0.56, 1.24, 2.02)
        else
            goal.questionRight = holdExpression(0.12, 0.56, 1.24, 2.02)
        goal.headRoll += side * 14 * hold
        goal.headYaw += side * 6 * hold
        goal.headPitch -= 2 * hold
        goal.chestRoll += side * 2.2 * hold
        goal.shift += side * 0.10 * hold
        goal.shoulderRaise += 3.5 * face
        goal.eyeX += side * 0.30 * face
        goal.eyeY += 0.16 * face
        goal.squint += 0.12 * face
        goal.smile -= 0.05 * face
        state.actionRoundTarget = 0.24 * face
        break
    }
    case "proud": {
        const hold = holdExpression(0.05, 0.46, 1.22, 2.24)
        const face = holdExpression(0.04, 0.30, 1.28, 2.16)
        goal.handsOnHips = hold
        goal.chestRoll -= side * 3.2 * hold
        goal.chestYaw -= side * 2.5 * hold
        goal.headPitch -= 6.5 * hold
        goal.headRoll += side * 4.5 * face
        goal.shift += side * 0.30 * hold
        goal.dip -= 0.10 * hold
        goal.smile += 0.40 * face
        goal.happy += 0.54 * face
        goal.laugh += 0.05 * face
        goal.fingerCurl -= 0.20 * hold
        goal.rightFingerCurl -= 0.20 * hold
        break
    }
    case "angry": {
        const hold = holdExpression(0.05, 0.48, 1.24, 2.28)
        const face = holdExpression(0.04, 0.28, 1.28, 2.14)
        const hmph = envelope(t, 0.78, 0.98, 1.38) * strength
        goal.crossArms = hold
        goal.shoulderRaise += 6.5 * face
        goal.lean += 0.10 * face
        goal.headPitch += 5.5 * face
        goal.headRoll -= side * 4.5 * face
        goal.headYaw += side * 5.0 * hmph
        goal.chestRoll += side * 3.2 * face
        goal.shift -= side * 0.16 * face
        goal.squint += 0.78 * face
        goal.smile -= 0.145 * face
        goal.fingerCurl += 0.52 * hold
        goal.rightFingerCurl += 0.52 * hold
        state.actionRoundTarget = 0.22 * face
        break
    }
    case "shy": {
        const hold = holdExpression(0.06, 0.50, 1.40, 2.36)
        const face = holdExpression(0.05, 0.32, 1.40, 2.32)
        goal.shyFace = hold
        goal.shoulderRaise += 5.5 * face
        goal.dip += 0.06 * face
        goal.headPitch += 7.0 * face
        goal.headRoll -= side * 7.0 * face
        goal.chestRoll += side * 2.8 * face
        goal.shift += side * 0.10 * face
        goal.eyeX -= side * 0.18 * face
        goal.eyeY -= 0.14 * face
        goal.smile += 0.38 * face
        goal.happy += 0.46 * face
        break
    }
    case "ponder": {
        const hold = holdExpression(0.12, 0.66, 1.36, 2.30)
        const face = holdExpression(0.10, 0.44, 1.40, 2.24)
        if (flip)
            goal.cheekLeft = hold
        else
            goal.cheekRight = hold
        goal.headRoll += side * 9.0 * face
        goal.headYaw -= side * 5.0 * face
        goal.eyeX += side * 0.20 * face
        goal.eyeY += 0.16 * face
        goal.squint += 0.16 * face
        goal.smile -= 0.055 * face
        goal.chestRoll += side * 2.2 * face
        goal.shift += side * 0.09 * face
        goal[flip ? "fingerRipple" : "rightFingerRipple"] +=
            (0.16 + 0.14 * Math.sin((t - 0.66) * 12)) * face
        state.actionRoundTarget = 0.16 * face
        break
    }
    case "wave": {
        const hold = holdExpression(0.04, 0.40, 1.52, 2.32)
        const face = holdExpression(0.05, 0.32, 1.48, 2.26)
        if (flip)
            goal.waveRight = hold
        else
            goal.waveLeft = hold
        goal.waveSwing = Math.sin((t - 0.44) * 15)
            * heldGesture(t, 0.44, 0.56, 1.36, 1.58) * strength
        goal.headRoll -= side * 5.5 * face
        goal.headPitch -= 2.0 * face
        goal.shift += side * 0.10 * face
        goal.chestRoll -= side * 2.2 * face
        goal.shoulderRaise += 3.0 * face
        goal.smile += 0.36 * face
        goal.happy += 0.46 * face
        goal.laugh += 0.04 * face
        break
    }
    case "cheer": {
        const hold = holdExpression(0.03, 0.42, 1.46, 2.54)
        const face = holdExpression(0.04, 0.30, 1.48, 2.36)
        const hop = Math.max(envelope(t, 0.08, 0.34, 0.70),
                             envelope(t, 0.74, 0.98, 1.36)) * strength
        goal.cheerArms = hold
        goal.cheerBounce = hop
        goal.dip -= 0.34 * hop
        goal.shift += side * 0.16 * hold
        goal.headPitch -= 5.5 * face
        goal.headRoll += side * 4.5 * face
        goal.chestRoll -= side * 2.4 * face
        goal.shoulderRaise += 2.0 * face
        goal.smile += 0.36 * face
        goal.happy += 0.50 * face
        goal.laugh += 0.30 * face
        state.actionOpenTarget = 0.10 * face
        break
    }
    case "fear": {
        const hold = holdExpression(0.04, 0.40, 1.14, 2.24)
        const face = holdExpression(0.04, 0.28, 1.06, 1.78)
        const tremble = holdExpression(0.36, 0.52, 1.02, 1.26)
        goal.defendArms = hold
        goal.lean -= 0.38 * hold
        goal.shift -= side * 0.16 * hold + 0.028 * Math.sin(t * 32) * tremble
        goal.headPitch += 4.5 * face
        goal.headRoll += side * 5.5 * face
        goal.chestRoll += side * 3.0 * face
        goal.shoulderRaise += 8.5 * hold
        goal.eyeX += side * 0.12 * face
        goal.smile -= 0.14 * face
        goal.fingerCurl += 0.28 * hold
        goal.rightFingerCurl += 0.28 * hold
        state.actionOpenTarget = 0.78 * face
        state.actionWideTarget = 0.28 * face
        state.actionRoundTarget = 0.05 * face
        break
    }
    case "yawn":
    case "stretch": {
        const isYawn = name === "yawn"
        const cover = isYawn ? holdExpression(0.03, 0.30, 0.82, 1.02) : 0
        const extend = isYawn ? holdExpression(0.94, 1.36, 2.00, 2.56)
                              : holdExpression(0.06, 0.56, 1.34, 2.54)
        const fatigue = holdExpression(0.06, 0.30, 1.04, 1.46)
        goal.coverMouth = cover
        goal.stretchArms = extend
        goal.shoulderRaise += 8.0 * extend
        goal.headPitch -= 6.0 * extend
        goal.chestRoll -= side * 2.6 * extend
        goal.lean -= 0.10 * extend
        goal.dip -= 0.10 * extend
        if (isYawn) {
            goal.headPitch += 3.5 * cover
            goal.headRoll += side * 4.0 * cover
            goal.dip += 0.04 * cover
        }
        goal.smile += 0.12 * holdExpression(1.30, 1.62, 1.95, 2.20)
        goal.happy += 0.20 * holdExpression(1.30, 1.65, 1.98, 2.25)
        state.actionBlinkTarget = 0.84 * fatigue
        state.actionOpenTarget = 0.60 * fatigue
        state.actionRoundTarget = 0.24 * fatigue
        state.actionWideTarget = 0.06 * fatigue
        break
    }
    case "shrug": {
        const hold = holdExpression(0.06, 0.46, 1.24, 2.18)
        const face = holdExpression(0.05, 0.30, 1.30, 2.10)
        goal.shrugLeft = hold
        goal.shrugRight = hold
        goal.shoulderRaise += 8.5 * hold
        goal.chestRoll += side * 2.8 * face
        goal.headRoll += side * 8.0 * face
        goal.headPitch -= 2.2 * face
        goal.eyeY += 0.16 * face
        goal.shift += side * 0.08 * face
        goal.dip -= 0.03 * face
        goal.smile += 0.17 * face
        goal.squint += 0.05 * face
        goal.fingerCurl -= 0.15 * hold
        goal.rightFingerCurl -= 0.15 * hold
        state.actionRoundTarget = 0.15 * face
        break
    }
    case "peek": {
        const hold = holdExpression(0.06, 0.44, 1.26, 2.14)
        const face = holdExpression(0.05, 0.30, 1.26, 2.06)
        goal.shift += side * 0.92 * hold
        goal.lean += side * 0.44 * hold
        goal.chestRoll += side * 8.0 * hold
        goal.chestYaw -= side * 8.0 * hold
        goal.headYaw -= side * 19.0 * hold
        goal.headRoll += side * 12.0 * hold
        goal.headPitch -= 3.0 * hold
        goal.dip -= 0.06 * hold
        goal.shoulderRaise += 4.0 * hold
        goal.eyeX += side * 0.42 * face
        goal.eyeY += 0.03 * face
        goal.squint += 0.08 * face
        goal.smile += 0.24 * face
        goal.happy += 0.20 * face
        state.actionRoundTarget = 0.12 * face
        break
    }
    case "scratch": {
        const hold = holdExpression(0.10, 0.54, 1.36, 2.32)
        const face = holdExpression(0.09, 0.34, 1.36, 2.20)
        const beat = Math.sin((t - 0.56) * 19)
        if (flip)
            goal.scratchLeft = hold
        else
            goal.scratchRight = hold
        goal.scratchStroke = beat * heldGesture(t, 0.56, 0.72, 1.20, 1.42) * strength
        goal.headRoll += side * 7.5 * face
        goal.headYaw += side * 6.0 * face
        goal.headPitch += 1.8 * face
        goal.chestRoll += side * 2.4 * face
        goal.shift += side * 0.08 * face
        goal.shoulderRaise += 5.0 * face
        goal.eyeX -= side * 0.20 * face
        goal.eyeY -= 0.05 * face
        goal.squint += 0.07 * face
        goal.smile += 0.21 * face
        goal.happy += 0.08 * face
        goal[flip ? "fingerRipple" : "rightFingerRipple"] += (0.22 + 0.16 * beat) * hold
        state.actionWideTarget = 0.10 * face
        break
    }
    case "clap": {
        const hold = holdExpression(0.24, 0.62, 1.48, 2.08)
        const face = holdExpression(0.06, 0.32, 1.46, 2.14)
        const beat = envelope(t, 0.62, 0.70, 0.83) + envelope(t, 0.95, 1.03, 1.16)
            + envelope(t, 1.27, 1.35, 1.49)
        goal.clap = hold
        goal.clapGap = 1 - Math.max(heldGesture(t, 0.54, 0.70, 0.79, 0.91),
            heldGesture(t, 0.88, 1.03, 1.10, 1.23), heldGesture(t, 1.20, 1.35, 1.43, 1.57))
        goal.smile += 0.36 * face
        goal.happy += 0.46 * face
        goal.laugh += 0.10 * face
        goal.headRoll += side * 3.2 * face
        goal.headPitch += 2.8 * beat * strength
        goal.dip += 0.04 * beat * strength
        goal.chestRoll += side * 2.2 * face
        goal.shift += side * 0.10 * face
        goal.fingerCurl -= 0.17 * face
        goal.rightFingerCurl -= 0.17 * face
        goal.fingerRipple += 0.32 * hold
        goal.rightFingerRipple += 0.32 * hold
        break
    }
    case "heart": {
        const hold = holdExpression(0.33, 0.72, 1.40, 2.22)
        const face = holdExpression(0.06, 0.34, 1.42, 2.26)
        goal.heart = hold
        goal.headRoll += side * 5.5 * face
        goal.headPitch -= 3.0 * face
        goal.chestRoll += side * 2.4 * face
        goal.shift += side * 0.10 * face
        goal.smile += 0.40 * face
        goal.happy += 0.52 * face
        goal.laugh += 0.06 * face
        break
    }
    case "point": {
        const hold = holdExpression(0.06, 0.46, 1.24, 2.14)
        const face = holdExpression(0.05, 0.30, 1.26, 2.04)
        if (flip) {
            goal.pointLeft = hold
            goal.point += 0.96 * hold
            goal.fingerCurl += 0.30 * hold
        } else {
            goal.pointRight = hold
            goal.rightPoint += 0.96 * hold
            goal.rightFingerCurl += 0.34 * hold
        }
        goal.headYaw -= side * 6.5 * face
        goal.headRoll += side * 3.2 * face
        goal.headPitch += 1.5 * face
        goal.chestYaw -= side * 4.0 * face
        goal.chestRoll += side * 2.2 * face
        goal.shift -= side * 0.10 * face
        goal.eyeX -= side * 0.27 * face
        goal.eyeY -= 0.03 * face
        goal.smile += 0.26 * face
        goal.happy += 0.12 * face
        break
    }
    case "pray": {
        const hold = holdExpression(0.33, 0.71, 1.34, 2.18)
        const face = holdExpression(0.06, 0.34, 1.34, 2.18)
        goal.pray = hold
        goal.headPitch += 5.5 * face
        goal.headRoll += side * 2.6 * face
        goal.chestRoll += side * 1.6 * face
        goal.dip += 0.03 * face
        goal.smile += 0.25 * face
        goal.happy += 0.22 * face
        goal.fingerCurl -= 0.08 * hold
        goal.rightFingerCurl -= 0.08 * hold
        state.actionBlinkTarget = 0.90 * heldGesture(t, 0.34, 0.54, 1.26, 1.64) * strength
        break
    }
    case "focusDone": {
        const hold = holdExpression(0.06, 0.50, 1.08, 1.98)
        const face = holdExpression(0.05, 0.32, 1.12, 1.94)
        goal.coverChest = hold
        goal.headPitch += 9.0 * envelope(t, 0.08, 0.38, 0.78) * strength
        goal.headPitch += 3.5 * envelope(t, 0.84, 1.02, 1.30) * strength
        goal.headRoll += side * 2.0 * face
        goal.dip -= 0.08 * face
        goal.chestRoll += side * 1.6 * face
        goal.shift += side * 0.06 * face
        goal.smile += 0.36 * face
        goal.happy += 0.42 * face
        goal.laugh += 0.04 * face
        break
    }
    case "focusStart":
        goal.headPitch += 7 * amount * envelope(t, 0.07, 0.32, 0.69)
        goal.headPitch -= 2.3 * envelope(t, 0.50, 0.72, 1.08)
        goal.smile += 0.13 * settle
        goal.dip += 0.10 * pulse
        goal.eyeY += 0.13 * settle
        break
    case "listen":
        goal.headPitch += 4.5 * pulse
        goal.headRoll += side * 4 * settle
        goal.lean += 0.18 * pulse
        goal.eyeY -= 0.11 * pulse
        break
    case "inspect":
        goal.headYaw += side * 7 * envelope(t, 0.08, 0.41, 0.76)
            - side * 5 * envelope(t, 0.56, 0.83, 1.36)
        goal.eyeX += side * 0.24 * envelope(t, 0, 0.24, 0.70)
        goal.headPitch += 4 * settle
        goal.squint += 0.18 * settle
        break
    case "missed":
        goal.headYaw += side * 7 * pulse * Math.sin(t * 12)
        goal.headPitch += 5 * settle
        goal.squint += 0.21 * settle
        goal.smile -= 0.06 * settle
        break
    case "cancel":
        goal.headPitch += 3.5 * pulse
        goal.chestRoll += side * 1.8 * settle
        goal.dip += 0.16 * settle
        goal.smile += 0.08 * settle
        break
    case "taskDone":
        goal.headPitch += (variant === 1 ? 8 : 6) * pulse
        goal.headRoll += side * 3 * settle
        goal.smile += 0.23 * settle
        goal.happy += 0.12 * settle
        break
    case "taskStart":
        gesture({ rightElbow: -15, rightReach: -8, rightBend: -9, rightPalm: 13 },
                0.08, 0.40, 0.63, 1.11, paths.consider, amount * 0.70)
        goal.headPitch += 5.8 * envelope(t, 0.05, 0.44, 1.15)
        goal.eyeY += 0.11 * pulse
        break
    case "lift":
        goal.headPitch += 3.8 * envelope(t, 0, 0.17, 0.55)
        goal.smile -= 0.04 * pulse
        break
    case "settle":
        goal.chestRoll -= 2.5 * envelope(t, 0, 0.12, 0.44)
        goal.dip += 0.36 * envelope(t, 0, 0.11, 0.45)
        break
    }
}

function ease(current, goal, speed, dt) {
    return current + (goal - current) * (1 - Math.exp(-speed * dt))
}

const springGroups = {
    root: { omega: 14.8, damping: 0.70, lag: 0.000 },
    spine: { omega: 13.0, damping: 0.67, lag: 0.035 },
    shoulder: { omega: 12.1, damping: 0.65, lag: 0.080 },
    elbow: { omega: 11.2, damping: 0.65, lag: 0.125 },
    wrist: { omega: 10.0, damping: 0.66, lag: 0.170 },
    fingers: { omega: 9.2, damping: 0.66, lag: 0.220 },
    head: { omega: 11.6, damping: 0.70, lag: 0.090 }
}

const spineNeckDelay = 0.045

function bodyDelays() {
    return {
        pelvis: springGroups.root.lag,
        spine: springGroups.spine.lag,
        shoulders: springGroups.shoulder.lag,
        elbows: springGroups.elbow.lag,
        wrists: springGroups.wrist.lag,
        fingers: springGroups.fingers.lag,
        head: springGroups.head.lag,
        neck: spineNeckDelay
    }
}

const springChannels = {
    shift: springGroups.root, dip: springGroups.root, lean: springGroups.root,
    chestRoll: springGroups.spine, chestYaw: springGroups.spine,
    lowerSpineRoll: springGroups.spine, lowerSpinePitch: springGroups.spine,
    leftArm: springGroups.shoulder, rightArm: springGroups.shoulder,
    leftReach: springGroups.shoulder, rightReach: springGroups.shoulder,
    leftElbow: springGroups.elbow, rightElbow: springGroups.elbow,
    leftBend: springGroups.elbow, rightBend: springGroups.elbow,
    wrist: springGroups.wrist, rightWrist: springGroups.wrist,
    wristPitch: springGroups.wrist, rightWristPitch: springGroups.wrist,
    palm: springGroups.wrist, rightPalm: springGroups.wrist,
    fingerCurl: springGroups.fingers, rightFingerCurl: springGroups.fingers,
    fingerRipple: springGroups.fingers, rightFingerRipple: springGroups.fingers,
    peace: springGroups.fingers, point: springGroups.fingers, rightPoint: springGroups.fingers,
    headRoll: springGroups.head, headPitch: springGroups.head, headYaw: springGroups.head
}

function cubicSegment(before, first, second, after, time) {
    const span = second.time - first.time
    if (span <= 0)
        return second.value
    const progress = Math.max(0, Math.min(1, (time - first.time) / span))
    const tangentStart = before && second.time > before.time
        ? (second.value - before.value) / (second.time - before.time) * span : second.value - first.value
    const tangentEnd = after && after.time > first.time
        ? (after.value - first.value) / (after.time - first.time) * span : second.value - first.value
    const t2 = progress * progress
    const t3 = t2 * progress
    return (2 * t3 - 3 * t2 + 1) * first.value
        + (t3 - 2 * t2 + progress) * tangentStart
        + (-2 * t3 + 3 * t2) * second.value
        + (t3 - t2) * tangentEnd
}

function delayedTarget(state, channel, time) {
    const history = state.targetHistory
    if (!history.length)
        return state.values[channel]
    if (time <= history[0].time)
        return history[0].values[channel]
    const last = history.length - 1
    if (time >= history[last].time)
        return history[last].values[channel]
    let low = 1
    let high = last
    while (low < high) {
        const middle = (low + high) >> 1
        if (time <= history[middle].time)
            high = middle
        else
            low = middle + 1
    }
    const before = low > 1 ? history[low - 2] : null
    const first = history[low - 1]
    const second = history[low]
    const after = low < last ? history[low + 1] : null
    return cubicSegment(
        before && { time: before.time, value: before.values[channel] },
        { time: first.time, value: first.values[channel] },
        { time: second.time, value: second.values[channel] },
        after && { time: after.time, value: after.values[channel] },
        time)
}

function recordTargets(state, time, goal) {
    state.targetHistory.push({ time: time, values: Object.assign({}, goal) })
    while (state.targetHistory.length > 64)
        state.targetHistory.shift()
}

function spring(state, channel, target, dt, omega, damping) {
    let joint = state.springs[channel]
    if (!joint) {
        joint = { value: state.values[channel] === undefined ? target : state.values[channel], velocity: 0 }
        state.springs[channel] = joint
    }
    const interval = Math.max(0, Math.min(0.05, dt))
    const steps = Math.max(1, Math.ceil(interval / (1 / 120)))
    const step = interval / steps
    for (let i = 0; i < steps; ++i) {
        const acceleration = omega * omega * (target - joint.value)
            - 2 * damping * omega * joint.velocity
        joint.velocity += acceleration * step
        joint.value += joint.velocity * step
    }
    return joint.value
}

function delayedNeck(state, channel, dt) {
    const dynamics = { omega: 12.4, damping: 0.72, lag: spineNeckDelay }
    return spring(state, "neck" + channel,
        delayedTarget(state, "head" + channel, state.time - dynamics.lag),
        dt, dynamics.omega, dynamics.damping)
}

function applyLimbDynamics(state, goal, time, dt) {
    recordTargets(state, time, goal)
    for (const key in goal) {
        const springStyle = springChannels[key]
        if (!springStyle) {
            state.values[key] = ease(state.values[key], goal[key], jointSpeeds[key] || 11, dt)
            continue
        }
        const target = delayedTarget(state, key, time - springStyle.lag)
        state.values[key] = spring(state, key, target, dt, springStyle.omega, springStyle.damping)
    }
}

function weightTransfer(time) {
    const phase = time % 14
    if (phase < 2.4)
        return -0.74 * smooth(phase / 2.4)
    if (phase < 4.4)
        return -0.74
    if (phase < 7.8)
        return -0.74 + 1.56 * smooth((phase - 4.4) / 3.4)
    if (phase < 10.4)
        return 0.82
    return 0.82 * (1 - smooth((phase - 10.4) / 3.6))
}

function applyIdleDetail(goal, state, weight, time) {
    const start = time - state.fidgetAt
    if (start > 1.5) {
        state.fidgetAt = time + 3.8 + Math.random() * 2.6
        state.fidgetSide *= -1
    }
    const release = weight * envelope(start, 0.06, 0.51, 1.46)
    const fingers = weight * envelope(start, 0.24, 0.74, 1.45)
    if (state.fidgetSide > 0) {
        goal.leftElbow += 7.2 * release
        goal.leftBend -= 4 * release
        goal.wristPitch += 4 * fingers
        goal.palm -= 6 * fingers
        goal.fingerCurl -= 0.12 * fingers
    } else {
        goal.rightElbow -= 6.4 * release
        goal.rightBend -= 4 * release
        goal.rightWristPitch += 4.5 * fingers
        goal.rightPalm += 5 * fingers
        goal.rightFingerCurl -= 0.12 * fingers
    }
    return release
}

function speechCues(text) {
    const parts = text.slice(0, 180).match(/[a-z]+|[，。！？、；：,.!?;:]|[^\x00-\x7F\s]/gi) || ["a", "i", "o"]
    const cues = []
    let cursor = 0
    for (const part of parts.slice(0, 40)) {
        const pause = /^[，。！？、；：,.!?;:]$/.test(part)
        const vowels = part.toLowerCase().match(/[aeiou]+/g)
        const groups = pause ? [""] : vowels || [part]
        for (const group of groups) {
            const vowel = group.charAt(0)
            const variant = group.charCodeAt(0) % 5
            const shape = pause ? "" : /[ou]/.test(vowel) || variant === 4 ? "round"
                : /[ie]/.test(vowel) || variant === 2 ? "wide" : "open"
            const length = pause ? 0.28 : 0.13 + 0.023 * (variant || 0)
            cues.push({ start: cursor, length: length, shape: shape })
            cursor += length
        }
    }
    return { cues: cues, length: cursor }
}

function speechAt(track, elapsed, duration) {
    const time = elapsed - 0.15
    const available = Math.min(track.length, Math.max(0.2, duration - 0.36))
    if (time < 0 || time > available || !track.length)
        return { open: 0, wide: 0, round: 0 }
    const cursor = time * Math.min(1.55, track.length / available)
    const cue = track.cues.find(key => cursor >= key.start && cursor < key.start + key.length)
    const result = { open: 0, wide: 0, round: 0 }
    if (cue && cue.shape) {
        const syllable = (cursor - cue.start) / cue.length
        result[cue.shape] = (0.40 + 0.60 * Math.sin(syllable * Math.PI))
            * smooth(time / 0.09) * smooth((available - time) / 0.16)
    }
    return result
}

function selectAction(state, input, style) {
    if (input.feedbackSerial === state.feedbackSerial)
        return
    state.feedbackSerial = input.feedbackSerial
    state.feedbackAt = state.time
    const kind = input.feedback
    state.action = kind === "click" ? "nod" : kind === "head" ? "headPat" : kind
    const previous = state.feedbackCounts[kind] || 0
    state.variant = input.previewing ? 0 : previous % 5
    if (input.leftArm === false && input.rightArm && kind === "wave")
        state.variant |= 1
    if (input.rightArm === false && input.leftArm && (kind === "ponder" || kind === "point"))
        state.variant |= 1
    if (kind && !input.previewing)
        state.feedbackCounts[kind] = previous + 1
    state.actionTempo = input.previewing || !style ? 1 : style.tempo
    state.idleActionStarted = -100
}

function applyInteraction(goal, state, input, dt, actionTime) {
    state.hold = ease(state.hold, input.pressed ? 1 : 0, 19, dt)
    state.lift = ease(state.lift, input.dragging ? 1 : 0, 11, dt)
    goal.headPitch += 1.9 * state.hold + 3.5 * state.lift
    goal.chestRoll += state.lift * 2
    goal.shift *= 1 - state.lift * 0.7
    goal.dip += 0.55 * state.lift + 0.18 * state.hold
    goal.leftArm += (-33 - goal.leftArm) * state.lift * 0.55
    goal.rightArm += (33 - goal.rightArm) * state.lift * 0.55
    goal.leftElbow += (16 - goal.leftElbow) * state.lift * 0.55
    goal.rightElbow += (-16 - goal.rightElbow) * state.lift * 0.55

    if (actionTime >= (actionLengths[state.action] || 0))
        return
    if (input.dragging && state.action !== "lift")
        return
    const strength = input.previewing || state.pose === "idle" ? 1
        : state.pose === "talking" ? 0.58 : 0.77
    performRichReaction(goal, state, state.action, actionTime, state.variant, strength)
}

function applyReplyExpression(goal, tone, time, phrase) {
    const emphasis = envelope(time, 0.04, 0.38, 1.24)
    const settle = envelope(time, 0.12, 0.68, 1.86)
    const explain = phrase * envelope(time, 0.62, 1.18, 2.05)
    if (tone === "correct") {
        goal.headPitch += 8 * envelope(time, 0.12, 0.34, 0.62)
            + 4.5 * envelope(time, 0.58, 0.76, 1.07)
        goal.smile += 0.37 * settle
        goal.happy += 0.29 * settle
        goal.headRoll -= 4 * settle
        goal.chestYaw -= 3 * settle
        goal.shift += 0.45 * settle
        goal.dip += 0.38 * emphasis
        goal.wrist -= 5 * explain
    } else if (tone === "incorrect") {
        const shake = envelope(time, 0.08, 0.46, 1.0)
        goal.headYaw += 10 * shake * Math.sin((time - 0.16) * 10)
        goal.headRoll += 5 * settle
        goal.squint += 0.18 * emphasis
        goal.smile = 0.06 + 0.1 * explain
        goal.headPitch += 3 * explain
        goal.shift -= 0.36 * settle
        goal.lean += 0.45 * explain
    } else if (tone === "partial") {
        goal.headPitch += 5.5 * emphasis
        goal.headRoll += 6 * settle
        goal.smile += 0.19 * emphasis
        goal.squint += 0.08 * settle
        goal.headYaw -= 3 * explain
    } else if (tone === "clarify") {
        goal.headRoll -= 9 * settle
        goal.headPitch -= 4 * emphasis
        goal.squint += 0.09 * settle
        goal.lean += 0.36 * settle
    } else {
        goal.headPitch -= 4 * envelope(time, 0.01, 0.18, 0.44)
        goal.headPitch += 2.5 * explain
        goal.smile += 0.14 * settle
    }
}

function performImportedAvatar(goal, pose, t, input, looking) {
    if (pose === "greet") {
        const wave = envelope(t, 0.30, 0.62, 1.42) * Math.sin((t - 0.42) * 14)
        goal.leftElbow += wave * 3
        goal.wrist += wave * 17
        goal.headPitch += envelope(t, 0.08, 0.28, 0.64) * 4
    } else if (pose === "thinking") {
        const ponder = envelope(t, 0.08, 0.52, 1.45)
        const shift = envelope(t, 0.72, 1.48, 3.10)
        goal.rightArm += 4 * shift
        goal.rightElbow -= 17 * shift
        goal.rightReach -= 12 * shift
        goal.rightBend -= 10 * shift
        goal.rightWristPitch += 5 * shift
        goal.headPitch -= 4 * shift
        goal.headRoll += 4 * ponder
        goal.squint += 0.08 * ponder
        goal.headYaw -= envelope(t, 0.12, 0.56, 2.75) * (looking ? 2 : 5)
    } else if (pose === "preparing") {
        const ready = envelope(t, 0, 0.28, 0.77)
        goal.headPitch -= 3 * ready
        goal.chestYaw -= 2 * ready
    } else if (pose === "talking") {
        const phrase = smooth((input.speechDuration - 1.05) / 1.35)
        const nod = envelope(t, 0.06, 0.34, 0.90)
        const correcting = input.speechTone === "incorrect"
        const asking = input.speechTone === "clarify"
        const approving = input.speechTone === "correct"
        if (correcting) {
            const explain = phrase * heldGesture(t, 0.59, 1.07, 1.42, 2.15)
            const hand = phrase * heldGesture(t, 0.72, 1.18, 1.51, 2.25)
            goal.rightArm -= 3 * explain
            goal.rightElbow -= 48 * explain
            goal.rightReach -= 22 * explain
            goal.rightBend -= 23 * explain
            goal.rightPalm += 34 * hand
            goal.rightWristPitch += 8 * hand
            goal.rightFingerCurl -= 0.14 * hand
            goal.chestYaw += 6 * explain
            goal.leftArm -= 1.8 * explain
        } else {
            const strength = approving ? 1 : asking ? 0.47 : 0.76
            const offer = phrase * strength * heldGesture(t, 0.17, 0.67, 1.04, 1.78)
            const hand = phrase * strength * heldGesture(t, 0.29, 0.77, 1.12, 1.89)
            goal.leftArm += 3 * offer
            goal.leftElbow += 57 * offer
            goal.leftReach -= 23 * offer
            goal.leftBend -= 31 * offer
            goal.palm -= 35 * hand
            goal.wristPitch += 8 * hand
            goal.wrist -= 8 * hand
            goal.fingerCurl -= 0.17 * hand
            goal.chestYaw -= 5.5 * offer
            goal.chestRoll -= 2.5 * offer
            goal.rightElbow -= 5 * offer
            goal.rightWrist += 2 * offer
        }
        goal.headPitch += (correcting || input.speechTone === "correct" ? 0 : 5 * nod)
            + phrase * envelope(t, 1.55, 1.88, 2.45) * 2
        applyReplyExpression(goal, input.speechTone, t, phrase)
    } else if (pose === "concern") {
        const soften = envelope(t, 0.06, 0.46, 1.38)
        goal.headPitch += 4.4 * soften
        goal.headRoll += 3 * soften
        goal.smile += 0.11 * soften
    } else if (pose === "celebrate") {
        const settle = envelope(t, 0, 0.38, 0.86)
        const release = smooth((t - 1.70) / 0.86)
        goal.chestRoll -= 2.2 * settle
        goal.headRoll += 4.5 * settle
        goal.leftElbow += 9 * settle
        goal.dip += 0.5 * envelope(t, 0, 0.18, 0.43) - 0.28 * envelope(t, 0.30, 0.57, 0.91)
        goal.shift *= 1 - release
        for (const key of ["leftArm", "leftElbow", "leftReach", "palm", "peace", "fingerCurl"])
            goal[key] += (idle[key] - goal[key]) * release
        goal.laugh *= (0.65 + 0.35 * settle) * (1 - release)
    }
}

function step(state, pose, reaction, dt, input, style = null) {
    state.time += dt
    const poseChanged = pose !== state.pose || reaction !== state.reaction
    if (poseChanged || input.feedbackSerial !== state.feedbackSerial) {
        const history = state.targetHistory
        state.transitionFrom = history.length ? history[history.length - 1].values : null
        state.transitionAt = state.time
    }
    selectAction(state, input, style)
    if (poseChanged) {
        state.pose = pose
        state.reaction = reaction
        state.phase = 0
        if (pose === "talking")
            state.speech = speechCues(input.speechText)
        if (pose === "greet" || pose === "concern")
            state.blinkAt = Math.min(state.blinkAt, state.time + 0.35)
    }
    state.phase += dt
    const t = state.phase
    const time = state.time
    const actionTime = (time - state.feedbackAt) * (state.actionTempo || 1)
    const actionPlaying = actionTime < (actionLengths[state.action] || 0)
    const allowIdleAction = !input.previewing && !actionPlaying && !input.pressed && !input.dragging
    const goal = Object.assign({}, idle, style ? characterRest : clips[pose] || {})
    state.actionOpenTarget = 0
    state.actionWideTarget = 0
    state.actionRoundTarget = 0
    state.actionBlinkTarget = 0
    if (style) {
        addPose(goal, style.idle, 1)
        performCharacter(goal, state, style, input)
    }

    const pace = style ? style.tempo : 1
    const pulse = time * pace
    const vitality = style ? style.vitality : 1
    const breath = Math.sin(pulse * 1.64) * 0.72 + Math.sin(pulse * 0.74) * 0.28
    const sway = vitality * (Math.sin(pulse * 0.58 - 0.6) * 0.72 + Math.sin(pulse * 0.91 + 0.3) * 0.28)
    const quiet = vitality * (actionPlaying ? 0.28 : pose === "idle" ? 1 : pose === "focusing" ? 0.38 : 0.55)
    const leftSwing = Math.sin(time * 1.63 - 1.0) * quiet
    const rightSwing = Math.sin(time * 1.41 + 1.3) * quiet
    goal.shift += (weightTransfer(pulse + 0.38) + sway * 0.16) * quiet
    goal.dip += quiet * (0.13 + 0.18 * Math.abs(sway))
    goal.lean += breath * quiet * 0.16
    const looking = input.trackingCursor && !input.dragging
    const attention = pose === "focusing" || pose === "celebrate" ? 0.45
        : pose === "thinking" || pose === "preparing" ? 0.42
        : pose === "talking" ? 0.32 + 0.48 * smooth(t / 1.5) : 1
    const curious = envelope((time + 3) % 11, 3.1, 4.15, 5.4)
    const detail = pose === "idle" && style ? performIdle(goal, state, style, allowIdleAction)
        : !style && allowIdleAction && pose === "idle" ? applyIdleDetail(goal, state, 1, time) : 0
    const cursorMoved = Math.hypot(input.x - state.lookX, input.y - state.lookY) > 0.018
    state.stillFor = cursorMoved ? 0 : state.stillFor + dt
    state.lookX = input.x
    state.lookY = input.y
    const glance = state.stillFor > 1.5 && looking ? detail * state.fidgetSide : 0
    const gaze = style ? style.gaze : 1
    state.gazeX = ease(state.gazeX, looking ? input.x * attention * gaze + 0.10 * glance
        : Math.sin(time * 0.53) * 0.17 + (pose === "idle" ? 0.18 * curious : 0), 19, dt)
    state.gazeY = ease(state.gazeY, looking ? input.y * attention * gaze + 0.06 * Math.abs(glance) : 0, 18, dt)
    goal.chestRoll += sway * 1.1
    goal.headRoll += sway * -0.57
    goal.headYaw = (looking ? goal.headYaw * 0.4 : goal.headYaw) + state.gazeX * 12
    goal.headPitch += state.gazeY * 8 + breath * 0.75
    if (pose === "idle" && !looking)
        goal.headRoll += curious * 1.8
    goal.leftArm += sway * 1.9 + leftSwing * 1.4
    goal.rightArm += sway * 1.4 - rightSwing * 1.5
    goal.leftElbow += 1.9 * leftSwing
    goal.rightElbow -= 1.6 * rightSwing
    goal.leftBend -= 2.0 * leftSwing
    goal.rightBend -= 1.8 * rightSwing
    goal.wrist += 2.8 * Math.sin(time * 1.63 - 1.48) * quiet
    goal.rightWrist -= 2.6 * Math.sin(time * 1.41 + 0.84) * quiet
    goal.wristPitch += 2.7 * Math.sin(time * 1.63 - 1.63) * quiet
    goal.rightWristPitch += 2.5 * Math.sin(time * 1.41 + 0.65) * quiet
    goal.fingerCurl += 0.048 * Math.sin(time * 1.63 - 1.92) * quiet
    goal.rightFingerCurl += 0.044 * Math.sin(time * 1.41 + 0.37) * quiet
    goal.fingerRipple += (0.12 + 0.05 * Math.sin(pulse * 1.17)) * quiet
    goal.rightFingerRipple += (0.12 + 0.05 * Math.sin(pulse * 1.06 + 2)) * quiet

    if (!style)
        performImportedAvatar(goal, pose, t, input, looking)

    let blink = 0
    if (time >= state.blinkAt) {
        blink = envelope(time - state.blinkAt, 0, 0.065, 0.185)
        if (time - state.blinkAt > 0.185)
            state.blinkAt = time + (2.65 + Math.random() * 2.3) / pace
    }
    applyInteraction(goal, state, input, dt, actionTime)
    state.actionOpen = ease(state.actionOpen, state.actionOpenTarget, 25, dt)
    state.actionWide = ease(state.actionWide, state.actionWideTarget, 25, dt)
    state.actionRound = ease(state.actionRound, state.actionRoundTarget, 25, dt)
    state.actionBlink = ease(state.actionBlink, state.actionBlinkTarget, 30, dt)
    // Root and pelvis lead. A cubic delayed target and underdamped overlay
    // carry motion through the spine, shoulders, elbows, wrists and fingers.
    goal.lowerSpineRoll = 1.8 * goal.shift
    goal.lowerSpinePitch = 3.2 * goal.lean
    if (state.transitionFrom) {
        const mix = travel(time - state.transitionAt, 0, 0.17)
        for (const key in goal)
            goal[key] = state.transitionFrom[key] * (1 - mix) + goal[key] * mix
        if (mix >= 1)
            state.transitionFrom = null
    }
    applyLimbDynamics(state, goal, time, dt)
    const speaking = pose === "talking" ? speechAt(state.speech, t, input.speechDuration)
                                        : { open: 0, wide: 0, round: 0 }
    const voice = style ? style.voice : 1
    state.open = ease(state.open, speaking.open * 0.34 * voice, 23, dt)
    state.wide = ease(state.wide, speaking.wide * 0.24 * voice, 23, dt)
    state.round = ease(state.round, speaking.round * 0.30 * voice, 23, dt)
    state.open = Math.max(state.open, state.actionOpen)
    state.wide = Math.max(state.wide, state.actionWide)
    state.round = Math.max(state.round, state.actionRound)
    const neck = { roll: delayedNeck(state, "Roll", dt),
        pitch: delayedNeck(state, "Pitch", dt), yaw: delayedNeck(state, "Yaw", dt) }
    return { angles: state.values, neck: neck, breath: breath * vitality,
        blink: Math.max(blink, state.actionBlink),
        gazeX: state.gazeX + state.values.eyeX, gazeY: state.gazeY + state.values.eyeY,
        open: state.open, wide: state.wide, round: state.round }
}
