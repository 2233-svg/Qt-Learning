.pragma library
.import QtQuick3D 6.5 as Quick3D

const fingers = [
    { name: "index", curl: 0.84, spread: -8, delay: 0.13 },
    { name: "middle", curl: 0.95, spread: 4, delay: 0.08 },
    { name: "ring", curl: 1.04, spread: 5, delay: 0.04 },
    { name: "pinky", curl: 1.12, spread: 11, delay: 0 }
]

function joint(actor, name, side) {
    return actor["rig_" + name + "_" + side]
}

function direction(from, to) {
    return to.scenePosition.minus(from.scenePosition).normalized()
}

function localDirection(node, axis) {
    return node.mapDirectionFromScene(axis).normalized()
}

function restRotation(node) {
    const rotation = node.rotation
    return Qt.quaternion(rotation.scalar, rotation.x, rotation.y, rotation.z)
}

function jointMotion(node, hinge, spread = null) {
    return { node: node, rotation: restRotation(node), hinge: localDirection(node, hinge),
        spread: spread ? localDirection(node, spread) : null }
}

function bindFinger(actor, side, name, palm) {
    const base = joint(actor, name + "_base", side)
    const middle = joint(actor, name + "_middle", side)
    const tip = joint(actor, name + "_tip", side)
    if (!base || !middle || base === middle)
        return null
    const first = direction(base, middle)
    const last = tip && middle !== tip ? direction(middle, tip) : first
    const firstHinge = first.crossProduct(palm).normalized()
    const lastHinge = last.crossProduct(palm).normalized()
    if (firstHinge.length() < 0.5 || lastHinge.length() < 0.5)
        return null
    return { base: jointMotion(base, firstHinge, palm),
        middle: jointMotion(middle, lastHinge), tip: tip ? jointMotion(tip, lastHinge) : null }
}

function bindHand(actor, side) {
    const forearm = joint(actor, "forearm", side)
    const wrist = joint(actor, "wrist", side)
    const index = joint(actor, "index_base", side)
    const little = joint(actor, "pinky_base", side) || joint(actor, "ring_base", side)
    const middle = joint(actor, "middle_base", side)
    if (!forearm || !wrist || !index || !little)
        return null

    const forward = direction(wrist, middle || index)
    const across = direction(index, little)
    const palm = across.crossProduct(forward).normalized().times(side === "l" ? 1 : -1)
    const twist = direction(forearm, wrist)
    if (palm.length() < 0.5 || twist.length() < 0.5)
        return null
    const digits = fingers.map(finger => bindFinger(actor, side, finger.name, palm))
    return { forearm: forearm, forearmTwist: localDirection(forearm, twist),
        wrist: wrist, rotation: restRotation(wrist), wristTwist: localDirection(wrist, twist),
        bend: localDirection(wrist, forward.crossProduct(palm).normalized()),
        deviation: localDirection(wrist, palm.times(side === "l" ? 1 : -1)),
        digits: digits, thumb: bindFinger(actor, side, "thumb", palm), side: side }
}

function bind(actor) {
    return { l: bindHand(actor, "l"), r: bindHand(actor, "r") }
}

function clamp(value, low, high) {
    return Math.max(low, Math.min(high, value))
}

function rotate(node, angle, axis) {
    if (Math.abs(angle) > 0.01)
        node.rotate(angle, axis, Quick3D.Node.LocalSpace)
}

function bend(joint, amount, spread = 0) {
    if (!joint)
        return
    joint.node.rotation = joint.rotation
    if (joint.spread)
        rotate(joint.node, spread, joint.spread)
    rotate(joint.node, amount, joint.hinge)
}

function move(hand, elbowHelper, deviation, extension, palmTurn, curlAmount, peace, ripple, point) {
    const twist = clamp(palmTurn, -75, 75)
    // Forearm pronation carries the palm through a turn. The wrist follows
    // with the remaining roll plus its own bend and side-to-side motion.
    const forearmRoll = twist * 0.44
    rotate(hand.forearm, forearmRoll, hand.forearmTwist)
    if (elbowHelper && Math.abs(forearmRoll) > 0.01) {
        const axis = hand.forearm.mapDirectionToScene(hand.forearmTwist).normalized()
        elbowHelper.rotate(forearmRoll * 0.24, axis, Quick3D.Node.SceneSpace)
    }
    hand.wrist.rotation = hand.rotation
    rotate(hand.wrist, twist - forearmRoll, hand.wristTwist)
    rotate(hand.wrist, clamp(deviation, -23, 23), hand.deviation)
    rotate(hand.wrist, -clamp(extension, -34, 34), hand.bend)

    const handed = hand.side === "l" ? -1 : 1
    for (let i = 0; i < fingers.length; ++i) {
        const digit = hand.digits[i]
        if (!digit)
            continue
        const finger = fingers[i]
        const resistance = i < 2 ? 1 - Math.max(peace * 0.95, i === 0 ? point : 0) : 1
        const curl = clamp((curlAmount - finger.delay * ripple) * finger.curl * resistance, -0.15, 1.05)
        const spread = finger.spread * (0.6 * (1 - clamp(curlAmount, 0, 1)) + (i < 2 ? peace : 0))
        bend(digit.base, 35 * curl, handed * spread)
        bend(digit.middle, 63 * curl)
        bend(digit.tip, 38 * curl)
    }
    if (hand.thumb) {
        const thumb = hand.thumb
        const close = clamp(curlAmount * 0.84 + peace * 0.17 - 0.09 * ripple, -0.12, 1)
        bend(thumb.base, 15 * close, handed * (36 * close - 14))
        bend(thumb.middle, 28 * close)
        bend(thumb.tip, 21 * close)
    }
}
