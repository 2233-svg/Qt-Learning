import assert from "node:assert/strict"
import { existsSync, readFileSync } from "node:fs"

function qmlLibrary(file, names) {
    const source = readFileSync(new URL(file, import.meta.url), "utf8")
        .replace(/^\.pragma library\s*/, "")
    return new Function(`${source}\nreturn {${names.join(",")}}`)()
}

const motion = qmlLibrary("../AvatarMotion.js",
    ["create", "step", "actionLengths", "previewDuration", "actionPolicies", "ambientProfiles"])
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
const avatarPage = readFileSync(new URL("../AvatarPage.qml", import.meta.url), "utf8")
const companionCpp = readFileSync(new URL("../src/studycompanion.cpp", import.meta.url), "utf8")
const motionSource = readFileSync(new URL("../AvatarMotion.js", import.meta.url), "utf8")
const performanceSource = readFileSync(new URL("../AvatarPerformances.js", import.meta.url), "utf8")
const armSource = readFileSync(new URL("../AvatarArms.js", import.meta.url), "utf8")
const studyAvatarSource = readFileSync(new URL("../StudyAvatar.qml", import.meta.url), "utf8")
const whiteRig = readFileSync(new URL("../assets/local-model/presets/preset-03/OfficialRig.qml", import.meta.url), "utf8")
const blackRig = readFileSync(new URL("../assets/local-model/presets/preset-05/OfficialRig.qml", import.meta.url), "utf8")
const catalog = JSON.parse(readFileSync(
    new URL("../assets/local-model/presets/presets.json", import.meta.url), "utf8"))
const characterProfiles = JSON.parse(readFileSync(
    new URL("../assets/character-profiles.json", import.meta.url), "utf8"))
const previewNames = [...main.matchAll(/reaction: "([^"]+)"/g)].map(match => match[1])
const eventNames = ["listen", "inspect", "taskStart", "taskDone", "missed", "cancel", "focusStart", "focusDone", "reminder"]
assert.ok(previewNames.includes("nod") && previewNames.includes("headPat"))
assert.ok(!previewNames.includes("click") && !previewNames.includes("head"))
assert.equal(previewNames.length, 20, "Every named preview action needs an inspection")
assert.equal(catalog.length, 22, "Retired character variants returned to the catalog")
assert.ok(!catalog.some(entry => entry.id === "preset-26"), "Qingyi preset returned to the catalog")
assert.ok(!Object.prototype.hasOwnProperty.call(characterProfiles, "qingyi"),
    "Qingyi character profile is still selectable")
assert.ok(!/\bqingyi\s*:/.test(performanceSource), "Qingyi performance profile remains")
assert.ok(!existsSync(new URL("../assets/local-model/presets/preset-26", import.meta.url)),
    "Qingyi preset files remain")
for (const retired of ["preset-01", "preset-04", "preset-06"]) {
    assert.ok(!catalog.some(entry => entry.id === retired), `${retired} is a retired wing duplicate`)
    assert.ok(!characterProfiles.remielle.presets.includes(retired), `${retired} remains selectable`)
}
assert.deepEqual(characterProfiles.remielle.presets, ["preset-02", "preset-03", "preset-05"])
for (const percent of [175, 200, 225, 250, 275]) {
    assert.match(avatarPage, new RegExp(`\\b${percent}\\b`), `${percent}% is missing from avatar sizes`)
}
assert.match(avatarPage, /root\.companion\.avatarSizeMaximum/,
    "The largest avatar size must come from the same limit used by settings")
assert.match(companionCpp, /qBound\(MinimumAvatarSize,\s*percent,\s*MaximumAvatarSize\)/,
    "Avatar size setter does not enforce the extended limit")
assert.match(main, /Math\.min\(38 \+ modelHeight, screenWorkArea\.height\)/,
    "Large avatar windows must stay within the screen work area")
assert.equal((motionSource.match(/goal\.handsOnHips\s*=/g) || []).length, 1,
    "Only the proud reaction may assign the two-handed hip pose")
assert.match(motionSource, /case "proud":\s*\{[\s\S]*?goal\.handsOnHips\s*=/,
    "The two-handed hip pose must belong to the proud reaction")
assert.ok(!/goal\.(?:hipLeft|hipRight)\s*=/.test(motionSource),
    "An auxiliary gesture still assigns a single hand to the hip")
assert.equal((armSource.match(/reachHips\(/g) || []).length, 3,
    "Hip contact may only be invoked from the shared two-handed hip pose")
assert.ok(!/angles\.(?:hipLeft|hipRight)/.test(armSource),
    "Single-hand hip channels must not reach the avatar")
const stretchArmSource = armSource.match(/function reachStretch[\s\S]*?\n\}/)
assert.ok(stretchArmSource, "Missing the side-stretch arm implementation")
assert.ok(!/reachHips|\bwaist\b|\bhips\b/.test(stretchArmSource[0].replace(/\/\/.*$|^\s*\*.*$/gm, "")),
    "The auxiliary arm during a stretch must hang freely instead of resting on the hip")
assert.ok(!/Math\.random/.test(motionSource),
    "Animation timing must use the seeded generator so idle variation stays reproducible")
assert.match(whiteRig, /id: part_4_material[\s\S]*?objectName: "look-skin"[\s\S]*?rampTexture: skinRamp/,
    "Remielle White lower-body skin must use the skin ramp instead of the cloth ramp")
assert.match(blackRig, /id: part_19_material[\s\S]*?objectName: "look-skin"[\s\S]*?rampTexture: skinRamp/,
    "Remielle Black lower-body skin must use the skin ramp instead of the cloth ramp")
assert.match(whiteRig, /id: part_21_material[\s\S]*?objectName: "look-hair"[\s\S]*?rampTexture: hairRamp[\s\S]*?detailTexture: detail\d+Texture[\s\S]*?detailStrength: 1\.000[\s\S]*?sphereTexture: sphere\d+Texture[\s\S]*?sphereMode: 2\.0[\s\S]*?sphereStrength: 1\.800/,
    "Remielle hair must merge its MMD highlight overlay and additive sphere map")
let layeredMaterials = 0
let sphereMaterials = 0
for (const entry of catalog) {
    const directory = new URL(`../assets/local-model/presets/${entry.id}/`, import.meta.url)
    const rig = readFileSync(new URL("OfficialRig.qml", directory), "utf8")
    const ids = new Set([...rig.matchAll(/\bid: (\w+)/g)].map(match => match[1]))
    for (const match of rig.matchAll(/^\s+(?:colorTexture|rampTexture|detailTexture|sphereTexture): (\w+)/gm))
        assert.ok(ids.has(match[1]), `${entry.id}: texture id ${match[1]} is not declared`)
    for (const match of rig.matchAll(/source: "([^"]+)"/g)) {
        if (match[1].startsWith("node.") || match[1].startsWith("qrc:"))
            continue
        assert.ok(existsSync(new URL(match[1], directory)), `${entry.id}: missing texture ${match[1]}`)
    }
    const materials = [...rig.matchAll(/^    OfficialRampMaterial \{\r?\n([\s\S]*?)^    \}/gm)]
    for (const [, body] of materials) {
        if (/^\s+detailTexture: /m.test(body)) {
            layeredMaterials += 1
            assert.match(body, /^\s+detailStrength: 1\.000/m, `${entry.id}: detail layer without strength`)
            if (/^\s+detailGrade: /m.test(body))
                assert.match(body, /^\s+detailGrade: Qt\.vector3d\([0-9.]+, [0-9.]+, [0-9.]+\)/m,
                    `${entry.id}: malformed detail grade`)
        }
        if (/^\s+sphereTexture: /m.test(body)) {
            sphereMaterials += 1
            assert.match(body, /^\s+sphereMode: [12]\.0/m, `${entry.id}: sphere map without a PMX blend mode`)
        }
        const ramp = body.match(/^\s+rampTexture: (\w+)/m)
        if (ramp) {
            const file = new URL(`ramps/${ramp[1].replace(/Ramp$/, "")}.png`, directory)
            assert.ok(existsSync(file), `${entry.id}: missing ramp ${file.pathname}`)
            const bytes = readFileSync(file)
            const width = bytes.readUInt32BE(16)
            const height = bytes.readUInt32BE(20)
            assert.ok(width > 1 || height > 1, `${entry.id}: ${ramp[1]} fell back to a single pixel`)
        }
    }
}
assert.ok(layeredMaterials >= 50, `Only ${layeredMaterials} materials received the MMD highlight overlay`)
assert.ok(sphereMaterials >= 60, `Only ${sphereMaterials} materials received an MMD sphere map`)
assert.match(studyAvatarSource, /ambientMode === "quiet"[\s\S]*?1 \/ 30/,
    "Quiet mode must throttle procedural animation updates")
assert.match(studyAvatarSource, /ambient: ambientMode, panelOpen: panelOpen, waitingConfirmation: waitingConfirmation/,
    "Ambient and sustained context layers must reach the animation controller")
assert.match(main, /ambientMode: pet\.companion\.doNotDisturb \? "quiet" : "normal"/,
    "Do-not-disturb mode must lower desktop pet animation energy")
assert.match(main, /onDailyReminderChanged\(\)[\s\S]*?character\.react\("reminder"\)/,
    "Proactive reminders must trigger a lightweight desktop pet acknowledgement")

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
    ponder: frames => frames.some(frame => frame.thinkRight > 0.9 && frame.foldLeft > 0.9
                                          && frame.squint > 0.08 && frame.eyeY > 0.15
                                          && frame.round > 0.08),
    wave: frames => frames.some(frame => frame.waveLeft > 0.9 && Math.abs(frame.waveSwing) > 0.7
                                          && frame.hipRight < 0.05 && frame.happy > 0.35),
    cheer: frames => frames.some(frame => frame.cheerArms > 0.9 && frame.cheerBounce > 0.7
                                          && frame.calmRight > 0.85 && frame.happy > 0.4 && frame.laugh > 0.2
                                          && frame.fingerCurl < 0.16 && frame.rightFingerCurl < 0.16),
    fear: frames => frames.some(frame => frame.defendArms > 0.9 && frame.open > 0.35
                                          && frame.wide > 0.2 && frame.fingerRipple > 0.25),
    yawn: frames => {
        const covered = frames.findIndex(frame => frame.coverMouth > 0.8 && frame.open > 0.45)
        const stretched = frames.findIndex(frame => frame.stretchArms > 0.8)
        return covered >= 0 && stretched > covered && frames.some(frame => frame.happy > 0.15
            && frame.stretchArms > 0.8 && frame.blink > 0.45)
    },
    shrug: frames => frames.some(frame => frame.shrugLeft > 0.9 && frame.shrugRight > 0.9
                                           && frame.round > 0.1 && frame.eyeY > 0.08),
    peek: frames => frames.some(frame => Math.abs(frame.headYaw) > 14 && Math.abs(frame.headRoll) > 9
                                          && Math.abs(frame.eyeX) > 0.3 && frame.round > 0.08),
    scratch: frames => frames.some(frame => frame.scratchRight > 0.9 && frame.hipLeft < 0.05
                                             && Math.abs(frame.scratchStroke) > 0.6 && frame.round > 0.04),
    clap: frames => frames.some(frame => frame.clap > 0.9 && frame.laugh > 0.07 && frame.happy > 0.35
                                          && frame.round > 0.04),
    heart: frames => frames.some(frame => frame.heart > 0.9 && frame.happy > 0.4 && frame.smile > 0.4),
    point: frames => frames.some(frame => frame.pointRight > 0.9 && frame.hipLeft < 0.05
                                           && frame.rightPoint > 0.9 && Math.abs(frame.eyeX) > 0.2),
    pray: frames => frames.some(frame => frame.pray > 0.9 && frame.happy > 0.14 && frame.smile > 0.25),
    focusDone: frames => frames.some(frame => frame.calmRight > 0.9 && frame.happy > 0.3
                                              && frame.smile > 0.3 && frame.rightFingerCurl < 0.16)
}
const returnChannels = {
    nod: [], headPat: [],
    surprise: ["coverMouth", "coverChest"], confused: ["questionRight", "questionLeft"],
    proud: ["handsOnHips"], angry: ["crossArms"], shy: ["shyFace"],
    ponder: ["thinkRight", "thinkLeft", "foldLeft", "foldRight"],
    wave: ["waveLeft", "waveRight", "waveSwing"],
    cheer: ["cheerArms", "cheerBounce", "calmRight"], fear: ["defendArms"],
    yawn: ["coverMouth", "stretchArms"], shrug: ["shrugLeft", "shrugRight"],
    peek: ["visorRight", "visorLeft", "balanceLeft", "balanceRight"],
    scratch: ["scratchRight", "scratchLeft", "scratchStroke"],
    clap: ["clap"], heart: ["heart"],
    point: ["pointRight", "pointLeft", "rightPoint"],
    pray: ["pray"], focusDone: ["calmRight"]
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
            if (name !== "proud") {
                assert.ok(absolutePeak(performed, "hipLeft") < 0.05
                    && absolutePeak(performed, "hipRight") < 0.05,
                    `${name}: uses the hand-on-hip channel outside the proud pose`)
            }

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
    assert.ok(sequence(style, "ponder", 60).some(frame => frame.thinkRight > 0.9 && frame.foldLeft > 0.9),
        "Ponder misses its chin-and-waist thinking pose")
    assert.ok(sequence(style, "heart", 60).some(frame => frame.heart > 0.9), "Heart misses its contact phase")
    assert.ok(sequence(style, "pray", 60).some(frame => frame.pray > 0.9), "Prayer misses its contact phase")
    const surprise = sequence(style, "surprise", 60)
    assert.ok(surprise.some(frame => frame.coverMouth > 0.9 && frame.coverChest > 0.9),
        "Surprise must cover the mouth while resting the other hand on the chest")
    assert.ok(surprise[surprise.length - 1].coverMouth < 0.05
        && surprise[surprise.length - 1].coverChest < 0.05, "Surprise must lower both hands after holding the pose")

    const learningPose = (pose, speechTone = "neutral") => {
        const state = motion.create(style, 0)
        let frame
        for (let index = 0; index < 56; ++index) {
            frame = motion.step(state, pose, 1, 1 / 60,
                                { ...input, speechTone, speechText: "好的", speechDuration: 3 }, style)
        }
        return frame.angles
    }
    const thinking = learningPose("thinking")
    assert.ok(thinking.thinkRight > 0.9 && thinking.foldLeft > 0.8 && thinking.hipLeft < 0.05
        && thinking.headRoll > 9 && thinking.eyeY > 0.18 && thinking.rightFingerCurl > 0.65,
        "Thinking must form a tilted chin-rest silhouette")
    const neutral = learningPose("talking", "neutral")
    assert.ok(neutral.talkRight > 0.9 && neutral.praiseLeft < 0.08 && neutral.stopRight < 0.08
        && neutral.askRight < 0.08 && neutral.weighLeft < 0.08,
        "Neutral speech must use its compact explanatory palm")
    const correct = learningPose("talking", "correct")
    assert.ok(correct.praiseLeft > 0.9 && correct.hipRight < 0.05
        && correct.talkRight < 0.08 && correct.stopRight < 0.08
        && correct.smile > 0.32 && correct.happy > 0.25,
        "Correct praise must raise one hand while the other arm stays relaxed")
    const partial = learningPose("talking", "partial")
    assert.ok(partial.weighLeft > 0.9 && partial.weighRight > 0.9
        && Math.abs(partial.weighSwing) > 0.3 && partial.headRoll > 6
        && partial.talkRight < 0.08 && partial.praiseLeft < 0.08,
        "Partial credit must show an alternating two-hand weighing gesture")
    const incorrect = learningPose("talking", "incorrect")
    assert.ok(incorrect.stopRight > 0.9 && incorrect.hipLeft < 0.05
        && incorrect.askRight < 0.08 && incorrect.praiseLeft < 0.08
        && incorrect.squint > 0.18 && incorrect.smile < 0.08,
        "Incorrect feedback must pause with one upright palm and a serious face")
    const clarify = learningPose("talking", "clarify")
    assert.ok(clarify.askRight > 0.9 && clarify.hipLeft < 0.05 && clarify.rightPoint > 0.7
        && clarify.stopRight < 0.08 && clarify.praiseLeft < 0.08
        && Math.abs(clarify.headRoll) > 9 && clarify.eyeX > 0.15,
        "Clarifying feedback must raise a questioning index finger with a head tilt")
    const focusing = learningPose("focusing")
    assert.ok(focusing.workHands > 0.9 && focusing.headPitch > 8
        && focusing.squint > 0.25 && focusing.lean > 0.25 && focusing.eyeY > 0.16,
        "Focusing must settle both hands into the low working hold and look down")
    const replyPoses = [neutral, correct, partial, incorrect, clarify].map(pose => JSON.stringify(pose))
    assert.equal(new Set(replyPoses).size, 5, "Reply tones must produce distinct arm silhouettes")

    const stateCases = [
        ["thinking", "neutral", ["thinkRight", "foldLeft"]],
        ["talking", "neutral", ["talkRight"]],
        ["talking", "correct", ["praiseLeft"]],
        ["talking", "partial", ["weighLeft", "weighRight"]],
        ["talking", "incorrect", ["stopRight"]],
        ["talking", "clarify", ["askRight"]],
        ["focusing", "neutral", ["workHands"]]
    ]
    for (const [pose, speechTone, active] of stateCases) {
        const state = motion.create(style, 0)
        let previous = null
        let largestStep = 0
        for (let index = 0; index < 132; ++index) {
            const frame = motion.step(state, pose, 1, 1 / 60,
                { ...input, speechTone, speechText: "这一段要慢慢讲清楚。", speechDuration: 3 }, style)
            if (previous) {
                for (const key of Object.keys(frame.angles))
                    largestStep = Math.max(largestStep, Math.abs(frame.angles[key] - previous[key]))
            }
            previous = { ...frame.angles }
        }
        assert.ok(largestStep < 1.5,
            `${pose}/${speechTone}: state pose jumped by ${largestStep.toFixed(3)} in one frame`)
        for (let index = 0; index < 96; ++index)
            motion.step(state, "idle", 0, 1 / 60,
                { ...input, speechTone: "neutral", speechText: "", speechDuration: 0 }, style)
        for (const key of active)
            assert.ok(Math.abs(state.values[key]) < 0.06,
                `${pose}/${speechTone}: ${key} did not settle after leaving the state`)
    }

    if (!style)
        continue
    const liveInput = { ...input, previewing: false }
    const replyTrack = sequence(style, "reminder", 60)
    assert.ok(replyTrack.some(frame => frame.headPitch > 2.5 && frame.smile > 0.14 && frame.happy > 0.05),
        "Reminder must answer with a quiet nod and a small smile")
    assert.ok(absolutePeak(replyTrack, "learned") === 0 && absolutePeak(replyTrack, "hipLeft") < 0.05,
        "Reminder must stay lighter than the expressive preview actions")

    // Seeded variation is reproducible, and successive idle actions change
    // both their choice and their amplitude without repeating back to back.
    const firstSeed = motion.create(style, 0, 0x1234)
    const sameSeed = motion.create(style, 0, 0x1234)
    const otherSeed = motion.create(style, 0, 0x9876)
    assert.equal(firstSeed.weightCycle, sameSeed.weightCycle, "Seeded rhythm is not reproducible")
    assert.equal(firstSeed.idleActionAt, sameSeed.idleActionAt, "Seeded idle schedule is not reproducible")
    assert.notEqual(firstSeed.weightCycle, otherSeed.weightCycle, "Different sessions share one identical rhythm")
    assert.notEqual(firstSeed.saccadeAt, otherSeed.saccadeAt, "Different sessions share one gaze schedule")

    const idleState = motion.create(style, 0, 0x2468)
    const idleHistory = []
    let previousIdleStart = idleState.idleActionStarted
    for (let frame = 0; frame < 50 * 60; ++frame) {
        motion.step(idleState, "idle", 0, 1 / 60, liveInput, style)
        if (idleState.idleActionStarted !== previousIdleStart) {
            idleHistory.push({ time: idleState.idleActionStarted, kind: idleState.idleActionKind,
                strength: idleState.idleStrength })
            previousIdleStart = idleState.idleActionStarted
        }
    }
    assert.ok(idleHistory.length >= 3, "Long idle did not produce enough varied small actions")
    for (let index = 1; index < idleHistory.length; ++index) {
        assert.notEqual(idleHistory[index].kind, idleHistory[index - 1].kind,
            "The same idle action repeated back to back")
        assert.ok(idleHistory[index].time - idleHistory[index - 1].time >= 8,
            "Idle actions ignored their cooldown")
    }
    assert.ok(new Set(idleHistory.map(entry => entry.strength)).size > 1,
        "Idle actions never vary their amplitude")

    // Quiet mode lowers the cadence and amplitude of the living layer, keeps
    // breathing and saccades alive, and suppresses larger automatic actions.
    function ambientRange(ambient) {
        const state = motion.create(style, 0, 0x13579)
        const low = {}
        const high = {}
        let previous = null
        let largestStep = 0
        for (let frame = 0; frame < 8 * 60; ++frame) {
            const result = motion.step(state, "idle", 0, 1 / 60, { ...liveInput, ambient }, style)
            for (const key of ["headRoll", "shift", "wrist", "rightWrist"]) {
                const value = result.angles[key]
                low[key] = Math.min(low[key] ?? value, value)
                high[key] = Math.max(high[key] ?? value, value)
            }
            if (previous) {
                for (const key in result.angles)
                    largestStep = Math.max(largestStep, Math.abs(result.angles[key] - previous[key]))
            }
            previous = { ...result.angles }
        }
        return { range: Object.fromEntries(Object.keys(low).map(key => [key, high[key] - low[key]])),
            idleStarted: state.idleActionStarted, largestStep }
    }
    const normalAmbient = ambientRange("normal")
    const quietAmbient = ambientRange("quiet")
    assert.ok(quietAmbient.range.shift < normalAmbient.range.shift * 0.65
        && quietAmbient.range.headRoll < normalAmbient.range.headRoll * 0.65,
        "Quiet mode did not soften the breathing and weight-shift layers")
    assert.ok(quietAmbient.range.wrist < normalAmbient.range.wrist * 0.65
        || quietAmbient.range.rightWrist < normalAmbient.range.rightWrist * 0.65,
        "Quiet mode left the wrist follow-through at full strength")
    assert.ok(quietAmbient.idleStarted < 0, "Quiet mode started a large automatic idle action")
    assert.ok(quietAmbient.largestStep < 1.5, "Quiet mode introduced a discontinuity")

    // Event priorities interrupt upward immediately and queue softer feedback.
    const priorityState = motion.create(style, 0, 77)
    motion.step(priorityState, "idle", 0, 1 / 60,
        { ...liveInput, feedback: "focusDone", feedbackSerial: 1 }, style)
    assert.equal(priorityState.action, "focusDone")
    assert.ok(priorityState.recoveryUntil > priorityState.feedbackAt + motion.actionLengths.focusDone,
        "A high-priority action did not reserve recovery time")
    motion.step(priorityState, "idle", 0, 1 / 60,
        { ...liveInput, feedback: "listen", feedbackSerial: 2 }, style)
    assert.equal(priorityState.action, "focusDone", "Soft feedback interrupted a settled high-priority action")
    assert.equal(priorityState.pendingAction?.kind, "listen", "Soft feedback was dropped instead of queued")
    let pendingActivated = false
    let priorityJump = 0
    let priorityPrevious = { ...priorityState.values }
    for (let frame = 0; frame < Math.ceil(motion.actionLengths.focusDone * 60) + 8; ++frame) {
        const result = motion.step(priorityState, "idle", 0, 1 / 60,
            { ...liveInput, feedback: "listen", feedbackSerial: 2 }, style)
        for (const key in result.angles)
            priorityJump = Math.max(priorityJump, Math.abs(result.angles[key] - priorityPrevious[key]))
        priorityPrevious = { ...result.angles }
        if (priorityState.action === "listen") {
            pendingActivated = true
            break
        }
    }
    assert.ok(pendingActivated && priorityState.pendingAction === null,
        "Queued feedback never ran after the high-priority release")
    assert.ok(priorityJump < 1.5, "Priority hand-off jumped instead of blending")

    const preemptState = motion.create(style, 0, 78)
    motion.step(preemptState, "idle", 0, 1 / 60,
        { ...liveInput, feedback: "inspect", feedbackSerial: 1 }, style)
    motion.step(preemptState, "idle", 0, 1 / 60,
        { ...liveInput, feedback: "lift", feedbackSerial: 2 }, style)
    assert.equal(preemptState.action, "lift", "Direct manipulation failed to preempt background feedback")
    assert.equal(preemptState.pendingAction, null, "Interruption left stale queued feedback")

    const cooldownState = motion.create(style, 0, 79)
    motion.step(cooldownState, "idle", 0, 1 / 60,
        { ...liveInput, feedback: "inspect", feedbackSerial: 1 }, style)
    const firstInspectAt = cooldownState.feedbackAt
    for (let frame = 0; frame < 6; ++frame)
        motion.step(cooldownState, "idle", 0, 1 / 60,
            { ...liveInput, feedback: "inspect", feedbackSerial: 2 }, style)
    assert.equal(cooldownState.feedbackAt, firstInspectAt, "Repeated low-priority feedback bypassed its cooldown")
    for (let frame = 0; frame < 24; ++frame)
        motion.step(cooldownState, "idle", 0, 1 / 60,
            { ...liveInput, feedback: "inspect", feedbackSerial: 2 }, style)
    motion.step(cooldownState, "idle", 0, 1 / 60,
        { ...liveInput, feedback: "inspect", feedbackSerial: 3 }, style)
    assert.ok(cooldownState.feedbackAt > firstInspectAt, "Feedback did not return after its cooldown")

    // Sustained context is a posture layer rather than another feedback clip.
    const postureState = motion.create(style, 0, 0x55aa)
    let postureJump = 0
    let posturePrevious = null
    for (let frame = 0; frame < 120; ++frame) {
        const result = motion.step(postureState, "idle", 0, 1 / 60, {
            ...liveInput, panelOpen: frame >= 30, waitingConfirmation: frame >= 60
        }, style)
        if (posturePrevious) {
            for (const key in result.angles)
                postureJump = Math.max(postureJump, Math.abs(result.angles[key] - posturePrevious[key]))
        }
        posturePrevious = { ...result.angles }
    }
    assert.ok(postureState.presence > 0.85 && postureState.waiting > 0.85,
        "Panel and confirmation posture layers did not blend in")
    assert.ok(postureJump < 1.5, `Sustained posture layers caused a hard switch: ${postureJump}`)

    // Lip shapes are driven only by speech, mix three visemes, pause on
    // punctuation and return to silence after the duration expires.
    const speechState = motion.create(style, 0, 80)
    let maxOpen = 0
    let maxWide = 0
    let maxRound = 0
    for (let frame = 0; frame < 170; ++frame) {
        const result = motion.step(speechState, "talking", 1, 1 / 60, {
            ...liveInput, speechText: "你好，请说明 a i u。", speechDuration: 2, speechTone: "neutral"
        }, style)
        maxOpen = Math.max(maxOpen, result.open)
        maxWide = Math.max(maxWide, result.wide)
        maxRound = Math.max(maxRound, result.round)
    }
    assert.ok(maxOpen > 0.05 && maxWide > 0.04 && maxRound > 0.05,
        "Speech did not mix open, wide and round mouth shapes")
    assert.ok(speechState.open < 0.03 && speechState.wide < 0.03 && speechState.round < 0.03,
        "Mouth shapes stayed open after speech ended")
}

console.log(`Verified ${previewNames.length} named previews and five reply tones on the character and generic profiles; verified ${eventNames.length} feedback events, priority recovery, quiet mode, controlled idle variation and lip sync on the dracaena profile.`)
