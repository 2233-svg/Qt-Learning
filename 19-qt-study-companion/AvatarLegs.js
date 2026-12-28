.pragma library
.import QtQuick3D 6.5 as Quick3D

function copyPosition(point) {
    return Qt.vector3d(point.x, point.y, point.z)
}

function copyRotation(rotation) {
    return Qt.quaternion(rotation.scalar, rotation.x, rotation.y, rotation.z)
}

function bindLeg(actor, side, suffix) {
    const thigh = actor["rig_thigh" + suffix + "_" + side]
    const knee = actor["rig_knee" + suffix + "_" + side]
    const foot = actor["rig_ankle" + suffix + "_" + side]
    if (!thigh || !knee || !foot || knee.parent !== thigh || foot.parent !== knee)
        return null

    const upper = knee.scenePosition.minus(thigh.scenePosition).length()
    const lower = foot.scenePosition.minus(knee.scenePosition).length()
    if (upper < 0.01 || lower < 0.01)
        return null

    const k = actor["rig_knee_helper_" + side]
    const a = actor["rig_ankle_helper_" + side]
    const kneeHelper = k && k.parent === thigh ? k : null
    const ankleHelper = a && a.parent === knee ? a : null
    return { thigh: thigh, knee: knee, foot: foot, upper: upper, lower: lower,
        thighRotation: copyRotation(thigh.rotation), kneeRotation: copyRotation(knee.rotation),
        footRotation: copyRotation(foot.sceneRotation), contact: copyPosition(foot.scenePosition),
        kneeHelper: kneeHelper, ankleHelper: ankleHelper,
        kneeHelperRotation: kneeHelper ? copyRotation(kneeHelper.rotation) : null,
        ankleHelperRotation: ankleHelper ? copyRotation(ankleHelper.sceneRotation) : null,
        forward: Qt.vector3d(side === "l" ? 0.055 : -0.055, 0, 1) }
}

function aim(node, from, to, follow = null) {
    const a = from.normalized()
    const b = to.normalized()
    const axis = a.crossProduct(b)
    const axisLength = axis.length()
    if (axisLength < 0.00001)
        return

    const angle = Math.atan2(axisLength, a.dotProduct(b)) * 180 / Math.PI
    const direction = axis.times(1 / axisLength)
    node.rotate(angle, direction, Quick3D.Node.SceneSpace)
    if (follow)
        follow.rotate(angle * 0.55, direction, Quick3D.Node.SceneSpace)
}

function solve(leg) {
    leg.thigh.rotation = leg.thighRotation
    leg.knee.rotation = leg.kneeRotation
    if (leg.kneeHelper)
        leg.kneeHelper.rotation = leg.kneeHelperRotation

    const hip = leg.thigh.scenePosition
    const offset = leg.contact.minus(hip)
    const direction = offset.normalized()
    const distance = Math.min(leg.upper + leg.lower - 0.00005,
        Math.max(Math.abs(leg.upper - leg.lower) + 0.00005, offset.length()))
    const along = (leg.upper * leg.upper - leg.lower * leg.lower + distance * distance) / (2 * distance)
    const bend = Math.sqrt(Math.max(0, leg.upper * leg.upper - along * along))
    const forward = leg.forward.minus(direction.times(leg.forward.dotProduct(direction))).normalized()
    const kneeTarget = hip.plus(direction.times(along)).plus(forward.times(bend))

    aim(leg.thigh, leg.knee.scenePosition.minus(hip), kneeTarget.minus(hip))
    const knee = leg.knee.scenePosition
    aim(leg.knee, leg.foot.scenePosition.minus(knee), leg.contact.minus(knee), leg.kneeHelper)
    leg.foot.rotation = leg.knee.sceneRotation.inverted().times(leg.footRotation)
    if (leg.ankleHelper)
        leg.ankleHelper.rotation = leg.knee.sceneRotation.inverted().times(leg.ankleHelperRotation)
}

function bind(actor) {
    if (!actor.rig_waist)
        return null
    const left = bindLeg(actor, "l", "")
    const right = bindLeg(actor, "r", "")
    if (!left || !right)
        return null

    const chains = [left, right]
    for (const side of ["l", "r"]) {
        const secondary = bindLeg(actor, side, "_fk")
        if (secondary)
            chains.push(secondary)
    }
    return { chains: chains, waist: copyPosition(actor.rig_waist.position),
        scale: (left.upper + left.lower + right.upper + right.lower) / 2 }
}

function move(body, waist, angles) {
    const shift = Math.max(-1, Math.min(1, angles.shift))
    const lean = Math.max(-0.5, Math.min(0.8, angles.lean))
    const dip = Math.max(0, Math.min(1.4, angles.dip))
    const depth = 0.0042 + 0.012 * dip + 0.005 * Math.abs(shift)
    waist.position = body.waist.plus(Qt.vector3d(0.034 * shift, -depth, 0.019 * lean).times(body.scale))
    waist.rotate(-2.4 * shift, Qt.vector3d(0, 0, 1), Quick3D.Node.SceneSpace)
    waist.rotate(-2.7 * lean, Qt.vector3d(1, 0, 0), Quick3D.Node.SceneSpace)
    for (const chain of body.chains)
        solve(chain)
}
