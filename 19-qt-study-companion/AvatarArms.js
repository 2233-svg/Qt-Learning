.pragma library
.import QtQuick3D 6.5 as Quick3D

function below(node, ancestor) {
    for (let parent = node.parent; parent; parent = parent.parent) {
        if (parent === ancestor)
            return true
    }
    return false
}

function helper(actor, name, side, joint) {
    const node = actor["rig_" + name + "_" + side]
    return node && node !== joint && !below(node, joint) && !below(joint, node) ? node : null
}

function bindArm(actor, side) {
    const clavicle = actor["rig_clavicle_" + side]
    const shoulder = actor["rig_upper_arm_" + side]
    const elbow = actor["rig_forearm_" + side]
    const wrist = actor["rig_wrist_" + side]
    if (!shoulder || !elbow || !wrist || !below(elbow, shoulder) || !below(wrist, elbow))
        return null
    const upper = elbow.scenePosition.minus(shoulder.scenePosition).length()
    const lower = wrist.scenePosition.minus(elbow.scenePosition).length()
    if (upper < 0.001 || lower < 0.001)
        return null

    const middle = actor["rig_middle_base_" + side] || actor["rig_index_base_" + side]
    const index = actor["rig_index_base_" + side]
    const outer = actor["rig_pinky_base_" + side] || actor["rig_ring_base_" + side]
    const fingers = middle && below(middle, wrist) ? middle.scenePosition.minus(wrist.scenePosition) : null
    const forward = fingers && fingers.length() > 0.001 ? fingers.normalized() : null
    const sign = side === "l" ? 1 : -1
    const palm = forward && index && outer && index !== outer
        ? outer.scenePosition.minus(index.scenePosition).crossProduct(forward).normalized().times(sign) : null
    const shoulderHelper = helper(actor, "shoulder_helper", side, shoulder)
    return { shoulder: shoulder, elbow: elbow, wrist: wrist, upper: upper, lower: lower,
        clavicleCarriesArm: !!clavicle && below(shoulder, clavicle),
        clavicleCarriesHelper: !!clavicle && !!shoulderHelper && below(shoulderHelper, clavicle),
        shoulderHelper: shoulderHelper, elbowHelper: helper(actor, "elbow_helper", side, elbow),
        hand: forward ? fingers.length() : lower * 0.24,
        forward: forward ? wrist.mapDirectionFromScene(forward).normalized() : null,
        palm: palm && palm.length() > 0.5 ? wrist.mapDirectionFromScene(palm).normalized() : null,
        sign: sign }
}

function bindReference(node) {
    return node ? { node: node, inverseRest: node.sceneRotation.inverted() } : null
}

function bind(actor) {
    return { left: bindArm(actor, "l"), right: bindArm(actor, "r"),
        head: bindReference(actor.rig_head), chest: bindReference(actor.rig_chest) }
}

function softUpperLimit(value, limit, radius) {
    const offset = value - limit
    if (offset <= -radius)
        return value
    if (offset >= radius)
        return limit

    // Integrate a smoothstep so the slope falls from 1 to 0 across the
    // transition. Both the speed and acceleration match at its endpoints.
    const t = (offset + radius) / (2 * radius)
    return value - radius * t * t * t * (2 - t)
}

function shoulderLift(elbow) {
    const lift = Math.max(0, (Math.abs(elbow) - 10) * 0.66)
    return softUpperLimit(lift, 42, 8)
}

function forwardReach(reach) {
    return Math.min(0, -softUpperLimit(-reach, 34, 5))
}

function project(vector, normal) {
    return vector.minus(normal.times(vector.dotProduct(normal)))
}

function perpendicular(vector) {
    const reference = Math.abs(vector.y) < 0.9 ? Qt.vector3d(0, 1, 0) : Qt.vector3d(1, 0, 0)
    return vector.crossProduct(reference).normalized()
}

// The ozz blending job sign-aligns quaternion layers before normalized
// accumulation. Blend the contact correction against the authored pose.
function applyRotationLayer(node, axis, angle, weight) {
    const amount = Math.max(0, Math.min(1, weight))
    if (amount < 0.0001 || Math.abs(angle) < 0.0001)
        return
    const half = angle * 0.5
    const scalar = Math.cos(half)
    const sine = Math.sin(half) * (scalar < 0 ? -1 : 1)
    const blended = Qt.quaternion(1 - amount + amount * Math.abs(scalar),
        amount * axis.x * sine, amount * axis.y * sine, amount * axis.z * sine).normalized()
    const parent = node.parent
    if (parent) {
        const rotation = parent.sceneRotation
        node.rotation = rotation.inverted().times(blended).times(rotation).times(node.rotation).normalized()
    } else {
        node.rotation = blended.times(node.rotation).normalized()
    }
}

function aim(node, from, to, weight, helper = null, share = 0) {
    const a = from.normalized()
    const b = to.normalized()
    const cross = a.crossProduct(b)
    const length = cross.length()
    const dot = a.dotProduct(b)
    if (length < 0.0001 && dot >= 0)
        return
    const axis = length >= 0.0001 ? cross.times(1 / length) : perpendicular(a)
    const angle = Math.atan2(length, dot)
    applyRotationLayer(node, axis, angle, weight)
    if (helper)
        applyRotationLayer(helper, axis, angle, weight * share)
}

function orientHand(arm, forward, palm, weight) {
    if (!arm.forward)
        return
    aim(arm.wrist, arm.wrist.mapDirectionToScene(arm.forward), forward, weight)
    if (!arm.palm)
        return

    const pin = arm.wrist.mapDirectionToScene(arm.forward).normalized()
    const current = project(arm.wrist.mapDirectionToScene(arm.palm), pin).normalized()
    const desired = project(palm, pin).normalized()
    if (desired.length() < 0.5)
        return
    const sine = pin.dotProduct(current.crossProduct(desired))
    applyRotationLayer(arm.wrist, pin, Math.atan2(sine, current.dotProduct(desired)), weight)

    // Share the added palm turn with the forearm while keeping the wrist's
    // contact orientation and position. Roll is around the elbow-wrist line.
    const sceneRotation = arm.wrist.sceneRotation
    const rotation = Qt.quaternion(sceneRotation.scalar, sceneRotation.x, sceneRotation.y, sceneRotation.z)
    const axis = arm.wrist.scenePosition.minus(arm.elbow.scenePosition).normalized()
    const roll = 21 * weight * sine * pin.dotProduct(axis)
    arm.elbow.rotate(roll, axis, Quick3D.Node.SceneSpace)
    if (arm.elbowHelper)
        arm.elbowHelper.rotate(roll * 0.24, axis, Quick3D.Node.SceneSpace)
    arm.wrist.rotation = arm.wrist.parent.sceneRotation.inverted().times(rotation).normalized()
}

function solve(arm, target, forward, palm, weight) {
    const shoulder = arm.shoulder.scenePosition
    const wrist = arm.wrist.scenePosition
    const offset = wrist.plus(target.minus(wrist).times(weight)).minus(shoulder)
    if (offset.length() < 0.0001)
        return
    const direction = offset.normalized()
    const distance = Math.min(arm.upper + arm.lower - 0.0001,
        Math.max(Math.abs(arm.upper - arm.lower) + 0.0001, offset.length()))
    const along = (arm.upper ** 2 - arm.lower ** 2 + distance ** 2) / (2 * distance)
    const bend = Math.sqrt(Math.max(0, arm.upper ** 2 - along ** 2))
    // Start on the authored elbow plane and steer out and down as the
    // contact pose takes over. The wrist's positional weight is applied once.
    const upper = arm.elbow.scenePosition.minus(shoulder)
    const authored = project(upper.normalized(), direction)
    const pole = project(Qt.vector3d(0.62 * arm.sign, -1, -0.16), direction)
    const preferred = pole.length() > 0.0001 ? pole.normalized() : perpendicular(direction)
    const steer = weight * weight * (3 - 2 * weight)
    const start = authored.length() > 0.0001 ? authored.normalized() : preferred
    const turn = steer * Math.atan2(direction.dotProduct(start.crossProduct(preferred)), start.dotProduct(preferred))
    const away = start.times(Math.cos(turn)).plus(direction.crossProduct(start).times(Math.sin(turn)))
    const elbowTarget = shoulder.plus(direction.times(along)).plus(away.times(bend))
    const wristTarget = shoulder.plus(direction.times(distance))
    aim(arm.shoulder, upper, elbowTarget.minus(shoulder), 1, arm.shoulderHelper, 0.23)
    const elbow = arm.elbow.scenePosition
    aim(arm.elbow, arm.wrist.scenePosition.minus(elbow), wristTarget.minus(elbow), 1, arm.elbowHelper, 0.41)
    orientHand(arm, forward, palm, weight)
}

function clampWeight(value) {
    return Math.min(1, Math.max(0, value))
}

function reachCheek(arm, head, weight) {
    if (!arm || !head || weight <= 0.0001)
        return
    const span = arm.upper + arm.lower
    const rotation = head.node.sceneRotation.times(head.inverseRest)
    const handUp = rotation.times(Qt.vector3d(arm.sign * 0.22, 1, -0.04).normalized())
    const cheek = head.node.scenePosition.plus(rotation.times(Qt.vector3d(arm.sign * 0.13, 0.16, 0.19)).times(span))
    solve(arm, cheek.minus(handUp.times(0.84 * arm.hand)), handUp,
          rotation.times(Qt.vector3d(-arm.sign, 0, -0.25)), clampWeight(weight))
}

function reachMouth(arm, head, weight) {
    if (!arm || !head || weight <= 0.0001)
        return
    const span = arm.upper + arm.lower
    const rotation = head.node.sceneRotation.times(head.inverseRest)
    // Lay the palm across the mouth with the fingers slightly inward instead
    // of pointing straight up. The forward offset clears the nose, hair and
    // broad wrist cuff while the arm passes in front of the chest.
    const fingers = rotation.times(Qt.vector3d(-arm.sign * 0.85, 0.55, 0).normalized())
    const mouth = head.node.scenePosition.plus(rotation.times(
        Qt.vector3d(-arm.sign * 0.02, 0.015, 0.40).times(span)))
    solve(arm, mouth.minus(fingers.times(0.84 * arm.hand)), fingers,
          rotation.times(Qt.vector3d(-arm.sign * 0.08, 0, -1)), clampWeight(weight))
}

function reachTogether(arm, center, span, rotation, angles, weight) {
    const clap = angles.clap / weight
    const heart = angles.heart / weight
    const pray = angles.pray / weight
    const offset = clap * (0.012 + 0.18 * clampWeight(angles.clapGap)) + heart * 0.096 + pray * 0.021
    const direction = rotation.times(Qt.vector3d(-arm.sign * heart * 0.66, 1, clap * 0.20).normalized())
    const localContact = Qt.vector3d(arm.sign * offset, -0.24 + 0.12 * pray, 0.36 + 0.12 * heart)
    const contact = center.plus(rotation.times(localContact).times(span))
    const palm = rotation.times(Qt.vector3d(-arm.sign * (clap + pray + 0.12 * heart), 0, heart))
    solve(arm, contact.minus(direction.times(0.62 * arm.hand)), direction, palm, clampWeight(weight))
}

function reachChest(arm, center, span, rotation, weight) {
    if (!arm || weight <= 0.0001)
        return
    const fingers = rotation.times(Qt.vector3d(-arm.sign * 0.66, 1, 0).normalized())
    const contact = center.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.096, -0.24, 0.48).times(span)))
    const palm = rotation.times(Qt.vector3d(-arm.sign * 0.12, 0, 1))
    solve(arm, contact.minus(fingers.times(0.62 * arm.hand)), fingers, palm, clampWeight(weight))
}

function move(arms, angles) {
    const left = arms.left
    const right = arms.right
    const together = angles.clap + angles.heart + angles.pray
    const chestWeight = angles.coverChest || 0
    if (left && right && (together > 0.0001 || chestWeight > 0.0001)) {
        const center = left.shoulder.scenePosition.plus(right.shoulder.scenePosition).times(0.5)
        const span = (left.upper + left.lower + right.upper + right.lower) / 2
        const chest = arms.chest
        const rotation = chest ? chest.node.sceneRotation.times(chest.inverseRest) : Qt.quaternion(1, 0, 0, 0)
        if (together > 0.0001) {
            reachTogether(left, center, span, rotation, angles, together)
            reachTogether(right, center, span, rotation, angles, together)
        }
        if (chestWeight > 0.0001)
            reachChest(left, center, span, rotation, chestWeight)
    }
    reachCheek(left, arms.head, angles.cheekLeft)
    reachCheek(right, arms.head, angles.cheekRight)
    if (right)
        reachMouth(right, arms.head, angles.coverMouth)
    else
        reachMouth(left, arms.head, angles.coverMouth)
}
