.pragma library
.import QtQuick3D 6.5 as Quick3D

function below(node, ancestor) {
    for (let parent = node.parent; parent; parent = parent.parent) {
        if (parent === ancestor)
            return true
    }
    return false
}

function bindArm(actor, side) {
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
    return { shoulder: shoulder, elbow: elbow, wrist: wrist, upper: upper, lower: lower,
        hand: forward ? fingers.length() : lower * 0.24,
        forward: forward ? wrist.mapDirectionFromScene(forward).normalized() : null,
        palm: palm && palm.length() > 0.5 ? wrist.mapDirectionFromScene(palm).normalized() : null,
        sign: sign }
}

function bind(actor) {
    return { left: bindArm(actor, "l"), right: bindArm(actor, "r"), head: actor.rig_head }
}

function aim(node, from, to, weight = 1) {
    const a = from.normalized()
    const b = to.normalized()
    const axis = a.crossProduct(b)
    const length = axis.length()
    if (length > 0.0001)
        node.rotate(weight * Math.atan2(length, a.dotProduct(b)) * 180 / Math.PI,
                    axis.times(1 / length), Quick3D.Node.SceneSpace)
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
    // Keep elbows low and out to the side, outside the face and chest.
    const pole = Qt.vector3d(0.62 * arm.sign, -1, -0.16)
    const away = pole.minus(direction.times(pole.dotProduct(direction))).normalized()
    const elbowTarget = shoulder.plus(direction.times(along)).plus(away.times(bend))
    const wristTarget = shoulder.plus(direction.times(distance))
    aim(arm.shoulder, arm.elbow.scenePosition.minus(shoulder), elbowTarget.minus(shoulder), weight)
    const elbow = arm.elbow.scenePosition
    aim(arm.elbow, arm.wrist.scenePosition.minus(elbow), wristTarget.minus(elbow), weight)

    if (arm.forward) {
        aim(arm.wrist, arm.wrist.mapDirectionToScene(arm.forward), forward, weight)
        if (arm.palm) {
            const pin = arm.wrist.mapDirectionToScene(arm.forward).normalized()
            const current = arm.wrist.mapDirectionToScene(arm.palm).normalized()
            const desired = palm.minus(pin.times(palm.dotProduct(pin))).normalized()
            if (desired.length() > 0.5) {
                const radians = Math.atan2(pin.dotProduct(current.crossProduct(desired)), current.dotProduct(desired))
                arm.wrist.rotate(weight * radians * 180 / Math.PI, pin, Quick3D.Node.SceneSpace)
            }
        }
    }
}

function clampWeight(value) {
    return Math.min(1, Math.max(0, value))
}

function reachCheek(arm, head, weight) {
    if (!arm || !head || weight < 0.01)
        return
    const span = arm.upper + arm.lower
    const handUp = Qt.vector3d(arm.sign * 0.22, 1, -0.04).normalized()
    const cheek = head.scenePosition.plus(Qt.vector3d(arm.sign * 0.13, 0.16, 0.19).times(span))
    solve(arm, cheek.minus(handUp.times(0.84 * arm.hand)), handUp,
          Qt.vector3d(-arm.sign, 0, -0.25), clampWeight(weight))
}

function reachTogether(arm, center, span, angles, weight) {
    const clap = angles.clap / weight
    const heart = angles.heart / weight
    const pray = angles.pray / weight
    const offset = clap * (0.012 + 0.18 * clampWeight(angles.clapGap)) + heart * 0.096 + pray * 0.021
    const direction = Qt.vector3d(-arm.sign * heart * 0.66, 1, clap * 0.20).normalized()
    const contact = center.plus(Qt.vector3d(arm.sign * offset, -0.24 + 0.12 * pray,
                                             0.36 + 0.12 * heart).times(span))
    const palm = Qt.vector3d(-arm.sign * (clap + pray + 0.12 * heart), 0, heart)
    solve(arm, contact.minus(direction.times(0.62 * arm.hand)), direction, palm, clampWeight(weight))
}

function move(arms, angles) {
    const left = arms.left
    const right = arms.right
    const together = angles.clap + angles.heart + angles.pray
    if (left && right && together > 0.01) {
        const center = left.shoulder.scenePosition.plus(right.shoulder.scenePosition).times(0.5)
        const span = (left.upper + left.lower + right.upper + right.lower) / 2
        reachTogether(left, center, span, angles, together)
        reachTogether(right, center, span, angles, together)
    }
    reachCheek(left, arms.head, angles.cheekLeft)
    reachCheek(right, arms.head, angles.cheekRight)
}
