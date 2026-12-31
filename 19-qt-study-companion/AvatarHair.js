.pragma library
.import QtQuick3D 6.5 as Quick3D

const rootSpring = { frequency: 17, damping: 0.78, lag: 0.10, limit: 5 * Math.PI / 180 }
const tipSpring = { frequency: 12, damping: 0.72, lag: 0.072, limit: 6 * Math.PI / 180 }

function snapshot(node) {
    const q = node.sceneRotation
    return Qt.quaternion(q.scalar, q.x, q.y, q.z)
}

function descendsFrom(node, ancestor) {
    for (let parent = node.parent; parent; parent = parent.parent) {
        if (parent === ancestor)
            return true
    }
    return false
}

function joint(node, tuning, parent = null) {
    const q = node.rotation
    const zero = Qt.vector3d(0, 0, 0)
    return { node: node, rest: Qt.quaternion(q.scalar, q.x, q.y, q.z), tuning: tuning, parent: parent,
        value: zero, velocity: zero }
}

function bind(actor) {
    const head = actor.rig_head
    const chains = actor.rigHairChains
    if (!head || !Array.isArray(chains))
        return null
    const joints = []
    for (const chain of chains) {
        if (!Array.isArray(chain) || chain.length !== 2)
            continue
        const [root, tip] = chain
        if (root && tip && descendsFrom(root, head) && descendsFrom(tip, root)) {
            const base = joint(root, rootSpring)
            joints.push(base, joint(tip, tipSpring, base))
        }
    }
    return joints.length ? { head: head, previous: null, joints: joints } : null
}

function reset(hair) {
    hair.previous = null
    const zero = Qt.vector3d(0, 0, 0)
    for (const bone of hair.joints) {
        bone.node.rotation = bone.rest
        bone.value = zero
        bone.velocity = zero
    }
}

function limit(vector, maximum) {
    const length = vector.length()
    return length > maximum ? vector.times(maximum / length) : vector
}

function updateJoint(bone, angularVelocity, headRotation, dt) {
    const { frequency, damping, lag, limit: maximum } = bone.tuning
    // Like a VRM spring chain, a tip takes its motion from the upstream
    // segment as well as its center (the head). Integrate the base first.
    const drive = bone.parent ? angularVelocity.minus(bone.parent.velocity.times(0.65)) : angularVelocity
    const target = limit(drive.times(lag), maximum)
    const displacement = bone.value.minus(target)
    // Exact underdamped spring step with a constant target over this frame.
    const decayRate = frequency * damping
    const oscillation = frequency * Math.sqrt(1 - damping * damping)
    const decay = Math.exp(-decayRate * dt)
    const cosine = Math.cos(oscillation * dt)
    const sine = Math.sin(oscillation * dt) / oscillation
    bone.value = target.plus(displacement.times(cosine).plus(
        bone.velocity.plus(displacement.times(decayRate)).times(sine)).times(decay))
    bone.velocity = bone.velocity.times(cosine).minus(
        displacement.times(frequency * frequency).plus(bone.velocity.times(decayRate)).times(sine)).times(decay)

    const angle = Math.min(maximum, bone.value.length())
    bone.node.rotation = bone.rest
    if (angle > 0.0001)
        bone.node.rotate(angle * 180 / Math.PI, headRotation.times(bone.value.normalized()), Quick3D.Node.SceneSpace)
}

function move(hair, dt) {
    const rotation = snapshot(hair.head)
    const previous = hair.previous
    hair.previous = rotation
    if (!previous || dt <= 0)
        return

    // Use the shortest rotation back toward the previous head pose. This is
    // the inertial offset, expressed in the current head's local space.
    const delta = rotation.inverted().times(previous).normalized()
    const sign = delta.scalar < 0 ? -1 : 1
    const axis = Qt.vector3d(delta.x, delta.y, delta.z).times(sign)
    const length = axis.length()
    const angle = 2 * Math.atan2(length, Math.abs(delta.scalar))
    const velocity = length > 0.00001 ? axis.times(angle / (length * dt)) : Qt.vector3d(0, 0, 0)
    for (const bone of hair.joints)
        updateJoint(bone, velocity, rotation, dt)
}
