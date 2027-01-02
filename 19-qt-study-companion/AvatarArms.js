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
        head: bindReference(actor.rig_head), chest: bindReference(actor.rig_chest),
        waist: bindReference(actor.rig_waist) }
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

function solve(arm, target, forward, palm, weight, poleHint = null) {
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
    const pole = project(poleHint || Qt.vector3d(0.62 * arm.sign, -1, -0.16), direction)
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

function frameRotation(reference) {
    return reference ? reference.node.sceneRotation.times(reference.inverseRest)
                     : Qt.quaternion(1, 0, 0, 0)
}

function armSpan(arm) {
    return arm.upper + arm.lower
}

// A supporting palm rests against the side of the cheek with the fingers
// pointing up along the temple. Keeping the palm below the eye line leaves
// the expression visible and clears the side locks of hair.
function reachCheek(arm, head, weight) {
    if (!arm || !head || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(head)
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.30, 1, -0.02).normalized())
    const cheek = head.node.scenePosition.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.205, 0.020, 0.340).times(span)))
    solve(arm, cheek.minus(fingers.times(0.84 * arm.hand)), fingers,
          rotation.times(Qt.vector3d(-arm.sign, 0, -0.15)), clampWeight(weight),
          Qt.vector3d(arm.sign * 0.72, -0.78, -0.02))
}

// Both palms frame the lower cheeks for the shy gesture. The hands sit a
// little closer to the mouth than the single supporting hand used by ponder.
function reachShyFace(arm, head, weight) {
    if (!arm || !head || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(head)
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.22, 1, -0.03).normalized())
    const cheek = head.node.scenePosition.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.170, -0.048, 0.345).times(span)))
    solve(arm, cheek.minus(fingers.times(0.84 * arm.hand)), fingers,
          rotation.times(Qt.vector3d(-arm.sign, 0, -0.18)), clampWeight(weight),
          Qt.vector3d(arm.sign * 0.62, -0.86, -0.02))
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
    // Keep the broad wrist cuffs on their own side and let the fingers turn in
    // to meet, instead of placing both wrists on the same spot.
    const offset = clap * (0.075 + 0.14 * clampWeight(angles.clapGap)) + heart * 0.102 + pray * 0.082
    const direction = rotation.times(Qt.vector3d(
        -arm.sign * (clap * 0.10 + heart * 0.40 + pray * 0.09), 1, clap * 0.20).normalized())
    // The three shared gestures occupy separate parts of the torso. Clapping
    // sits slightly to one side at chest level so its repeated opening reads
    // from the front. Heart hands stay higher and farther forward, while
    // prayer settles lower over the sternum.
    const localX = arm.sign * offset + clap * 0.100
    const localY = clap * -0.155 + heart * -0.085 + pray * -0.310
    const localZ = clap * (0.440 + 0.080 * clampWeight(angles.clapGap))
        + heart * 0.470 + pray * 0.380
    const localContact = Qt.vector3d(localX, localY, localZ)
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

function reachHips(arm, waist, weight) {
    if (!arm || !waist || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(waist)
    // The dress and its flowers flare considerably at the hips. Keep both
    // wrists in front of the flare and let the fingers run inward and down
    // across the waist instead of passing through the fabric to reach it.
    const fingers = rotation.times(Qt.vector3d(-arm.sign * 0.52, -0.50, 0.68).normalized())
    const contact = waist.node.scenePosition.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.340, 0.200, 0.425).times(span)))
    solve(arm, contact.minus(fingers.times(0.84 * arm.hand)), fingers,
          rotation.times(Qt.vector3d(-arm.sign * 0.90, 0, -0.43)), clampWeight(weight),
          Qt.vector3d(arm.sign * 0.80, -0.58, -0.10))
}

function reachCrossed(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const front = arm.sign < 0
    // The right forearm folds across the upper chest. The left forearm rests
    // one hand-width lower and slightly in front so the two broad cuffs pass
    // each other instead of occupying the same volume at the centre line.
    const wristOffset = front ? Qt.vector3d(0.145, 0.300, 0.440)
                              : Qt.vector3d(-0.125, 0.060, 0.500)
    const fingers = rotation.times(Qt.vector3d(-arm.sign * 0.96, 0.22, 0).normalized())
    const wrist = chest.node.scenePosition.plus(rotation.times(wristOffset.times(span)))
    solve(arm, wrist, fingers,
          rotation.times(Qt.vector3d(-arm.sign * 0.08, front ? 0.08 : -0.08, -0.99)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.86, front ? -0.30 : -0.52, 0.12))
}

function reachQuestion(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.170, -0.215, 0.280).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.70, 0.10, 0.70).normalized())
    const palm = rotation.times(Qt.vector3d(arm.sign * 0.06, 0.84, 0.54))
    solve(arm, wrist, fingers, palm, clampWeight(weight), Qt.vector3d(arm.sign * 0.58, -0.90, 0.05))
}

function reachShrug(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // Lift both elbows near the ribs, then let the forearms open almost
    // horizontally to either side. The palms turn upward while the head
    // tilts toward one raised shoulder.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.400, arm.sign < 0 ? 0.020 : -0.025, 0.270).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.88, 0.05, 0.47).normalized())
    const palm = rotation.times(Qt.vector3d(arm.sign * 0.05, 0.90, 0.43))
    solve(arm, wrist, fingers, palm, clampWeight(weight),
          Qt.vector3d(arm.sign * 0.72, -0.82, 0.02))
}

function reachWave(arm, chest, weight, swing) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // Keep the whole waving hand above shoulder height and outside the
    // silhouette of the hair. Only the wrist and fingers swing; the upper
    // arm makes a broad, friendly arc.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.300, 0.250, 0.280).times(span)))
    const fingers = rotation.times(
        Qt.vector3d(arm.sign * 0.06 + swing * 0.48, 1, 0.07).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(-arm.sign * 0.12, 0, 1)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.82, -0.56, -0.02))
}

function reachScratch(arm, head, weight, stroke) {
    if (!arm || !head || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(head)
    // Scratching sits against the side of the hair above the ear instead of
    // hovering over the crown. The fingers angle inward while the elbow
    // stays high and wide.
    const fingers = rotation.times(Qt.vector3d(-arm.sign * 0.10, 1, 0.04).normalized())
    const contact = head.node.scenePosition.plus(rotation.times(
        Qt.vector3d(arm.sign * (0.255 + stroke * 0.014), 0.215 + stroke * 0.010, 0.350).times(span)))
    solve(arm, contact.minus(fingers.times(0.82 * arm.hand)), fingers,
          rotation.times(Qt.vector3d(-arm.sign * 0.82, 0, 0.57)), clampWeight(weight),
          Qt.vector3d(arm.sign * 0.92, -0.34, 0.08))
}

function reachPoint(arm, chest, weight, point) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // Point across the frame instead of directly toward the camera. This
    // makes the extended arm and index finger readable as a side silhouette.
    const direction = rotation.times(Qt.vector3d(arm.sign * 0.86, -0.10, 0.50).normalized())
    const wrist = shoulder.plus(direction.times(armSpan(arm) * (0.78 + 0.12 * point)))
    const palm = rotation.times(Qt.vector3d(arm.sign * 0.12, -0.24, 0.96))
    solve(arm, wrist, direction, palm, clampWeight(weight),
          Qt.vector3d(arm.sign * 0.68, -0.72, 0.06))
}

function reachDefend(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // Both open palms block the space in front of the shoulders. The wrists
    // stay wide enough that the cuffs frame the face instead of covering it,
    // while the elbows tuck down as the shoulders rise.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.160, 0.100, 0.390).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.18, 0.98, 0.03).normalized())
    solve(arm, wrist, fingers,
          rotation.times(Qt.vector3d(arm.sign * 0.10, 0.05, 1)), clampWeight(weight),
          Qt.vector3d(arm.sign * 0.70, -0.68, 0.04))
}

function reachCheer(arm, chest, weight, bounce) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // One open hand punches straight up above the head while the other hand
    // rests over the heart. A narrow vertical salute keeps the energy of a
    // cheer without opening both arms into a wide V silhouette.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.185, 0.655 + 0.030 * bounce, 0.250).times(span)))
    const fingers = rotation.times(
        Qt.vector3d(arm.sign * 0.18, 0.97, 0.05).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(arm.sign * 0.05, 0.08, 0.99)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.84, -0.24, 0.04))
}

function reachStretch(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    if (arm.sign > 0) {
        // The supporting arm relaxes diagonally down and away from the body.
        // The dress flowers flare well past the hip line, so keep the wrist
        // outside their silhouette instead of bending it back toward the waist.
        const wrist = shoulder.plus(rotation.times(
            Qt.vector3d(arm.sign * 0.56, -0.72, 0.16).times(span)))
        const fingers = rotation.times(
            Qt.vector3d(arm.sign * 0.10, -0.985, 0.12).normalized())
        solve(arm, wrist, fingers, rotation.times(Qt.vector3d(-arm.sign, 0, 0.18)),
              clampWeight(weight), Qt.vector3d(arm.sign * 0.28, -1, -0.04))
        return
    }
    // A side stretch uses one arm. The right arm draws a long diagonal
    // overhead while the left arm hangs loosely beside the body and follows
    // the torso bend. Only the proud reaction uses hip-level hand placement.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.450, 0.810, 0.100).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.48, 0.88, 0.04).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(-arm.sign * 0.08, 0, 1)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.88, 0.16, 0.06))
}

function reachThinkChin(arm, head, weight) {
    if (!arm || !head || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(head)
    // The closed fingers sit under the chin with the knuckles raised toward
    // the mouth. The wrist remains low enough that the broad cuff frames the
    // sleeve below the face instead of covering the expression.
    const fingers = rotation.times(Qt.vector3d(-arm.sign * 0.45, 0.89, 0.05).normalized())
    const contact = head.node.scenePosition.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.055, -0.225, 0.355).times(span)))
    solve(arm, contact.minus(fingers.times(0.80 * arm.hand)), fingers,
          rotation.times(Qt.vector3d(-arm.sign * 0.10, 0.18, 1)), clampWeight(weight),
          Qt.vector3d(arm.sign * 0.84, -0.54, 0.06))
}

function reachVisor(arm, head, weight) {
    if (!arm || !head || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(head)
    // A flat hand lies across the brow like a visor. The fingers reach toward
    // the centre line from the outer temple while the palm turns downward.
    const fingers = rotation.times(Qt.vector3d(-arm.sign * 0.94, 0.10, 0.28).normalized())
    const contact = head.node.scenePosition.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.055, 0.145, 0.390).times(span)))
    solve(arm, contact.minus(fingers.times(0.82 * arm.hand)), fingers,
          rotation.times(Qt.vector3d(0, -1, 0.12)), clampWeight(weight),
          Qt.vector3d(arm.sign * 0.88, -0.34, 0.08))
}

function reachBalance(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // The free arm reaches low and wide for balance while the other hand
    // shades the eyes. The palm faces down and the fingers stay relaxed.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.660, -0.160, 0.105).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.78, -0.58, 0.22).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(0, -0.72, 0.69)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.80, -0.54, 0.04))
}

function reachTalk(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // A small open palm sits between the chest and waist. It supports the
    // greeting and check-in speech without extending an arm across the frame.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.100, -0.200, 0.360).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.22, 0.78, 0.58).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(arm.sign * 0.10, 0.18, 0.98)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.58, -0.82, 0.05))
}

function reachWeigh(arm, chest, weight, swing) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // The two palms act like the pans of a balance scale. One sits higher and
    // farther forward, and the small swing alternates their heights so a
    // partially correct answer reads as checking the remaining step.
    const high = arm.sign > 0 ? 1 : -1
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.285, -0.090 + high * 0.075 * swing, 0.420).times(span)))
    const fingers = rotation.times(
        Qt.vector3d(arm.sign * 0.70, 0.12 + 0.08 * high, 0.58).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(arm.sign * 0.10, 0.94, 0.27)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.66, -0.82, 0.03))
}

function reachPraise(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // An open palm rises diagonally outward to acknowledge a correct answer.
    // The other arm relaxes at the side so this reads as praise rather than
    // a two-handed cheer.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.580, 0.200, 0.280).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.58, 0.76, 0.28).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(arm.sign * 0.10, 0.62, 0.78)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.82, -0.44, 0.05))
}

function reachStop(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // One upright palm faces forward to pause the explanation. Unlike fear,
    // only one hand is raised and the other arm relaxes at the side.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.120, 0.100, 0.450).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.12, 0.98, 0.05).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(arm.sign * 0.05, 0.05, 1)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.68, -0.68, 0.05))
}

function reachAsk(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const shoulder = arm.shoulder.scenePosition
    // Lift the pointing hand beside the shoulder. With the index finger
    // extended it becomes a readable question gesture distinct from the
    // closed thinking hand under the chin.
    const wrist = shoulder.plus(rotation.times(
        Qt.vector3d(arm.sign * 0.250, 0.120, 0.300).times(span)))
    const fingers = rotation.times(Qt.vector3d(arm.sign * 0.08, 0.98, 0.12).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(arm.sign * 0.12, 0.05, 1)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.74, -0.62, 0.05))
}

function reachWork(arm, chest, weight) {
    if (!arm || !chest || weight <= 0.0001)
        return
    const span = armSpan(arm)
    const rotation = frameRotation(chest)
    const offset = Qt.vector3d(arm.sign * 0.190, -0.260, 0.440).times(span)
    const wrist = chest.node.scenePosition.plus(rotation.times(offset))
    const fingers = rotation.times(Qt.vector3d(-arm.sign * 0.28, 0.32, 0.90).normalized())
    solve(arm, wrist, fingers, rotation.times(Qt.vector3d(-arm.sign * 0.85, 0.05, 0.52)),
          clampWeight(weight), Qt.vector3d(arm.sign * 0.68, -0.76, 0.02))
}

function move(arms, angles) {
    const left = arms.left
    const right = arms.right
    const both = [left, right].filter(Boolean)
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
    } else if (chestWeight > 0.0001 && right && !(angles.coverMouth > 0.0001)) {
        // A single right arm can still rest over the heart when the left arm
        // is unavailable and it is not already covering the mouth.
        reachChest(right, right.shoulder.scenePosition, armSpan(right), frameRotation(arms.chest), chestWeight)
    }
    const calm = angles.calmRight || 0
    if (calm > 0.0001 && right) {
        const center = left ? left.shoulder.scenePosition.plus(right.shoulder.scenePosition).times(0.5)
                            : right.shoulder.scenePosition
        const span = left ? (left.upper + left.lower + right.upper + right.lower) / 2
                          : armSpan(right)
        reachChest(right, center, span, frameRotation(arms.chest), calm)
    }
    const talk = angles.talkRight || 0
    if (talk > 0.0001 && right)
        reachTalk(right, arms.chest, talk)
    const praise = angles.praiseLeft || 0
    if (praise > 0.0001 && left)
        reachPraise(left, arms.chest, praise)
    const stop = angles.stopRight || 0
    if (stop > 0.0001 && right)
        reachStop(right, arms.chest, stop)
    const ask = angles.askRight || 0
    if (ask > 0.0001 && right)
        reachAsk(right, arms.chest, ask)
    const work = angles.workHands || 0
    if (work > 0.0001) {
        reachWork(left, arms.chest, work)
        reachWork(right, arms.chest, work)
    }
    const weigh = Math.max(angles.weighLeft || 0, angles.weighRight || 0)
    if (weigh > 0.0001) {
        const swing = angles.weighSwing || 0
        if ((angles.weighLeft || 0) > 0.0001)
            reachWeigh(left, arms.chest, angles.weighLeft, swing)
        if ((angles.weighRight || 0) > 0.0001)
            reachWeigh(right, arms.chest, angles.weighRight, swing)
    }

    const hips = angles.handsOnHips || 0
    if (hips > 0.0001) {
        reachHips(left, arms.waist, hips)
        reachHips(right, arms.waist, hips)
    }
    const crossed = angles.crossArms || 0
    if (crossed > 0.0001) {
        reachCrossed(left, arms.chest, crossed)
        reachCrossed(right, arms.chest, crossed)
    }
    const foldLeft = angles.foldLeft || 0
    const foldRight = angles.foldRight || 0
    if (foldLeft > 0.0001)
        reachCrossed(left, arms.chest, foldLeft)
    if (foldRight > 0.0001)
        reachCrossed(right, arms.chest, foldRight)
    const shy = angles.shyFace || 0
    if (shy > 0.0001) {
        reachShyFace(left, arms.head, shy)
        reachShyFace(right, arms.head, shy)
    }
    reachCheek(left, arms.head, angles.cheekLeft)
    reachCheek(right, arms.head, angles.cheekRight)
    const thinkLeft = angles.thinkLeft || 0
    const thinkRight = angles.thinkRight || 0
    if (thinkLeft > 0.0001)
        reachThinkChin(left, arms.head, thinkLeft)
    if (thinkRight > 0.0001)
        reachThinkChin(right, arms.head, thinkRight)
    const visorLeft = angles.visorLeft || 0
    const visorRight = angles.visorRight || 0
    if (visorLeft > 0.0001)
        reachVisor(left, arms.head, visorLeft)
    if (visorRight > 0.0001)
        reachVisor(right, arms.head, visorRight)
    const balanceLeft = angles.balanceLeft || 0
    const balanceRight = angles.balanceRight || 0
    if (balanceLeft > 0.0001)
        reachBalance(left, arms.chest, balanceLeft)
    if (balanceRight > 0.0001)
        reachBalance(right, arms.chest, balanceRight)

    const questionLeft = angles.questionLeft || 0
    const questionRight = angles.questionRight || 0
    if (questionLeft > 0.0001)
        reachQuestion(left || right, arms.chest, questionLeft)
    else if (questionRight > 0.0001)
        reachQuestion(right || left, arms.chest, questionRight)

    const waveLeft = angles.waveLeft || 0
    const waveRight = angles.waveRight || 0
    const swing = angles.waveSwing || 0
    if (waveLeft > 0.0001)
        reachWave(left || right, arms.chest, waveLeft, swing)
    else if (waveRight > 0.0001)
        reachWave(right || left, arms.chest, waveRight, swing)

    const scratchLeft = angles.scratchLeft || 0
    const scratchRight = angles.scratchRight || 0
    const stroke = angles.scratchStroke || 0
    if (scratchLeft > 0.0001)
        reachScratch(left || right, arms.head, scratchLeft, stroke)
    else if (scratchRight > 0.0001)
        reachScratch(right || left, arms.head, scratchRight, stroke)

    const pointLeft = angles.pointLeft || 0
    const pointRight = angles.pointRight || 0
    if (pointLeft > 0.0001)
        reachPoint(left || right, arms.chest, pointLeft, angles.point || 0)
    else if (pointRight > 0.0001)
        reachPoint(right || left, arms.chest, pointRight, angles.rightPoint || 0)

    reachShrug(left, arms.chest, angles.shrugLeft || 0)
    reachShrug(right, arms.chest, angles.shrugRight || 0)

    const defend = angles.defendArms || 0
    if (defend > 0.0001) {
        reachDefend(left, arms.chest, defend)
        reachDefend(right, arms.chest, defend)
    }
    const cheer = angles.cheerArms || 0
    if (cheer > 0.0001) {
        const raised = left || right
        if (raised)
            reachCheer(raised, arms.chest, cheer, angles.cheerBounce || 0)
    }
    const stretch = angles.stretchArms || 0
    if (stretch > 0.0001) {
        reachStretch(left, arms.chest, stretch)
        reachStretch(right, arms.chest, stretch)
    }
    // Yawn keeps the covering hand authoritative while its weight fades into
    // the overhead stretch.
    if (right)
        reachMouth(right, arms.head, angles.coverMouth)
    else
        reachMouth(left, arms.head, angles.coverMouth)
}
