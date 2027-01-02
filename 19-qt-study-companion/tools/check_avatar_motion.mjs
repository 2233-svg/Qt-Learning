import assert from "node:assert/strict"
import { readFileSync } from "node:fs"

function qmlLibrary(file, names) {
    const source = readFileSync(new URL(file, import.meta.url), "utf8")
        .replace(/^\.pragma library\s*/, "")
    return new Function(`${source}\nreturn {${names.join(",")}}`)()
}

const motion = qmlLibrary("../AvatarMotion.js", ["create", "step", "actionLengths", "previewDuration"])
const profiles = qmlLibrary("../AvatarPerformances.js", ["forCharacter"])
const input = {
    x: 0, y: 0, trackingCursor: false, pressed: false, dragging: false,
    feedback: "", feedbackSerial: 0, speechText: "", speechDuration: 0,
    speechTone: "", previewing: true
}

function sequence(style, name, fps, serial = 1) {
    const state = motion.create(style, 0)
    const frames = []
    const total = Math.ceil((motion.previewDuration(name) / 1000 + 0.6) * fps)
    for (let index = 0; index < total; ++index) {
        const frame = motion.step(state, "idle", 0, 1 / fps,
                                  { ...input, feedback: name, feedbackSerial: serial }, style)
        assert.ok(Object.values(frame.angles).every(Number.isFinite), `${name}: invalid angle at frame ${index}`)
        frames.push({ ...frame.angles, open: frame.open, wide: frame.wide,
                      round: frame.round, blink: frame.blink })
    }
    return frames
}

const main = readFileSync(new URL("../Main.qml", import.meta.url), "utf8")
const previewNames = [...main.matchAll(/reaction: "([^"]+)"/g)].map(match => match[1])
const eventNames = ["listen", "inspect", "taskStart", "taskDone", "missed", "cancel", "focusStart", "focusDone"]
assert.ok(previewNames.includes("nod") && previewNames.includes("headPat"))
assert.ok(!previewNames.includes("click") && !previewNames.includes("head"))
assert.equal(previewNames.length, 20, "Every named preview action needs an inspection")

const facialKeys = ["smile", "happy", "laugh", "squint", "eyeX", "eyeY", "open", "wide", "round"]
const actionContracts = {
    nod: frames => frames.some(frame => Math.abs(frame.headPitch) > 7),
    headPat: frames => frames.some(frame => Math.abs(frame.headRoll) > 8),
    surprise: frames => frames.some(frame => frame.coverMouth > 0.9 && frame.coverChest > 0.9 && frame.open > 0.5),
    confused: frames => frames.some(frame => frame.questionRight > 0.9 && Math.abs(frame.headRoll) > 8
                                             && Math.abs(frame.eyeX) > 0.2),
    proud: frames => frames.some(frame => frame.handsOnHips > 0.9 && frame.happy > 0.4),
    angry: frames => frames.some(frame => frame.crossArms > 0.9 && frame.squint > 0.4 && frame.round > 0.1),
    shy: frames => frames.some(frame => frame.shyFace > 0.9 && frame.happy > 0.35 && Math.abs(frame.eyeY) > 0.08),
    ponder: frames => frames.some(frame => frame.cheekRight > 0.9 && frame.squint > 0.1 && frame.eyeY > 0.1),
    wave: frames => frames.some(frame => frame.waveLeft > 0.9 && Math.abs(frame.waveSwing) > 0.7
                                          && frame.happy > 0.35),
    cheer: frames => frames.some(frame => frame.cheerArms > 0.9 && frame.cheerBounce > 0.7
                                          && frame.happy > 0.4 && frame.laugh > 0.2),
    fear: frames => frames.some(frame => frame.defendArms > 0.9 && frame.open > 0.35 && frame.wide > 0.2),
    yawn: frames => {
        const covered = frames.findIndex(frame => frame.coverMouth > 0.8 && frame.open > 0.45)
        const stretched = frames.findIndex(frame => frame.stretchArms > 0.8)
        return covered >= 0 && stretched > covered && frames.some(frame => frame.happy > 0.15)
    },
    shrug: frames => frames.some(frame => frame.shrugLeft > 0.9 && frame.shrugRight > 0.9
                                           && frame.round > 0.1 && frame.eyeY > 0.1),
    peek: frames => frames.some(frame => Math.abs(frame.headYaw) > 14 && Math.abs(frame.headRoll) > 9
                                          && Math.abs(frame.eyeX) > 0.3 && frame.round > 0.08),
    scratch: frames => frames.some(frame => frame.scratchRight > 0.9 && Math.abs(frame.scratchStroke) > 0.6
                                             && frame.wide > 0.06),
    clap: frames => frames.some(frame => frame.clap > 0.9 && frame.laugh > 0.07 && frame.happy > 0.35),
    heart: frames => frames.some(frame => frame.heart > 0.9 && frame.happy > 0.4 && frame.smile > 0.4),
    point: frames => frames.some(frame => frame.pointRight > 0.9 && frame.rightPoint > 0.9
                                           && Math.abs(frame.eyeX) > 0.2),
    pray: frames => frames.some(frame => frame.pray > 0.9 && frame.happy > 0.15 && frame.smile > 0.25),
    focusDone: frames => frames.some(frame => frame.coverChest > 0.9 && frame.happy > 0.3
                                              && frame.smile > 0.3)
}
const returnChannels = {
    nod: [], headPat: [],
    surprise: ["coverMouth", "coverChest"], confused: ["questionRight", "questionLeft"],
    proud: ["handsOnHips"], angry: ["crossArms"], shy: ["shyFace"],
    ponder: ["cheekRight", "cheekLeft"], wave: ["waveLeft", "waveRight", "waveSwing"],
    cheer: ["cheerArms", "cheerBounce"], fear: ["defendArms"],
    yawn: ["coverMouth", "stretchArms"], shrug: ["shrugLeft", "shrugRight"],
    peek: [], scratch: ["scratchRight", "scratchLeft", "scratchStroke"],
    clap: ["clap"], heart: ["heart"], point: ["pointRight", "pointLeft", "rightPoint"],
    pray: ["pray"], focusDone: ["coverChest"]
}
const absolutePeak = (frames, key) => Math.max(...frames.map(frame => Math.abs(frame[key] || 0)))

for (const style of [profiles.forCharacter("dracaena"), profiles.forCharacter("pmx-test-rig")]) {
    for (const fps of [30, 60]) {
        for (const name of new Set([...previewNames, ...eventNames])) {
            assert.ok(motion.actionLengths[name], `Unknown preview: ${name}`)
            const performed = sequence(style, name, fps)
            assert.deepEqual(performed, sequence(style, name, fps, 37), `${name}: preview varies with event count`)
            const resting = sequence(style, "", fps)
            const channels = Object.keys(resting[0])
            assert.ok(resting.some((frame, i) => channels.some(channel =>
                Math.abs(frame[channel] - performed[i][channel]) > 0.04)), `${name}: preview stays idle`)
        }

        const resting = sequence(style, "", 60)
        const restingFace = Object.fromEntries(facialKeys.map(key => [key, absolutePeak(resting, key)]))
        for (const name of previewNames) {
            const performed = sequence(style, name, 60)
            assert.ok(actionContracts[name], `${name}: missing action contract`)
            assert.ok(actionContracts[name](performed), `${name}: gesture does not match its source label`)

            const heldFrom = Math.floor(motion.actionLengths[name] * 0.35 * 60)
            const heldTo = Math.min(performed.length, Math.floor(motion.actionLengths[name] * 0.72 * 60) + 1)
            const held = performed.slice(heldFrom, heldTo)
            const expressionChanged = facialKeys.some(key =>
                absolutePeak(held, key) > restingFace[key] + 0.08)
            assert.ok(expressionChanged, `${name}: expression is not held with the gesture`)

            let largestStep = 0
            for (let index = 1; index < performed.length; ++index) {
                for (const key of Object.keys(performed[index])) {
                    largestStep = Math.max(largestStep,
                        Math.abs(performed[index][key] - performed[index - 1][key]))
                }
            }
            assert.ok(largestStep < 1.5, `${name}: per-frame jump of ${largestStep}`)

            const final = performed[performed.length - 1]
            for (const key of returnChannels[name])
                assert.ok(Math.abs(final[key] || 0) < 0.05, `${name}: ${key} did not return to rest`)
            for (const key of ["open", "wide", "round"])
                assert.ok(Math.abs(final[key] || 0) < 0.05, `${name}: ${key} remained active after the gesture`)
        }
    }

    const state = motion.create(style, 0)
    let frame
    for (let i = 0; i < 48; ++i)
        frame = motion.step(state, "idle", 0, 1 / 60, { ...input, feedback: "wave", feedbackSerial: 1 }, style)
    const before = { ...frame.angles }
    frame = motion.step(state, "talking", 2, 1 / 60,
                        { ...input, feedbackSerial: 2, speechText: "好的", speechDuration: 2 }, style)
    for (const key of ["leftElbow", "rightElbow", "wrist", "headPitch"])
        assert.ok(Math.abs(before[key] - frame.angles[key]) < 6, `Transition jumps on ${key}`)

    const clap = sequence(style, "clap", 60)
    assert.ok(clap.some(frame => frame.clap > 0.9 && frame.clapGap < 0.24), "Clap never closes")
    assert.ok(clap.some((frame, i) => i > 54 && frame.clap > 0.9 && frame.clapGap > 0.5), "Clap never reopens")
    assert.ok(sequence(style, "ponder", 60).some(frame => frame.cheekRight > 0.9), "Ponder misses its contact phase")
    assert.ok(sequence(style, "heart", 60).some(frame => frame.heart > 0.9), "Heart misses its contact phase")
    assert.ok(sequence(style, "pray", 60).some(frame => frame.pray > 0.9), "Prayer misses its contact phase")
    const surprise = sequence(style, "surprise", 60)
    assert.ok(surprise.some(frame => frame.coverMouth > 0.9 && frame.coverChest > 0.9),
        "Surprise must cover the mouth while resting the other hand on the chest")
    assert.ok(surprise[surprise.length - 1].coverMouth < 0.05
        && surprise[surprise.length - 1].coverChest < 0.05, "Surprise must lower both hands after holding the pose")

    const speechTones = ["neutral", "correct", "partial", "incorrect", "clarify"]
    const replyPoses = speechTones.map(speechTone => {
        const speech = motion.create(style, 0)
        let pose
        for (let frame = 0; frame < 56; ++frame) {
            pose = motion.step(speech, "talking", 1, 1 / 60,
                               { ...input, speechTone, speechText: "好的", speechDuration: 3 }, style)
        }
        return JSON.stringify(pose.angles)
    })
    assert.equal(new Set(replyPoses).size, speechTones.length, "Reply tones must produce distinct poses")
}

console.log(`Verified ${previewNames.length} named previews, ${eventNames.length} feedback events and five reply tones on both profiles.`)
