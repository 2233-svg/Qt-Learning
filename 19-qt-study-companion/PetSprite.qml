pragma ComponentBehavior: Bound
import QtQuick
import "AvatarMotion.js" as Motion

Item {
    id: sprite

    enum Pose { Idle, Greet, Thinking, Talking, Focusing, Celebrate, Concern, Preparing }

    required property url rigSource
    property string characterId: ""
    signal rigFinished(url source, bool ready)
    property bool paused: false
    property bool reducedMotion: false
    property string ambientMode: "normal"
    property bool panelOpen: false
    property bool waitingConfirmation: false
    property int animationSeed: Math.floor(Math.random() * 2147483647)
    property int restingPose: PetSprite.Idle
    property int reaction: -1
    property int reactionSerial: 0
    property string speechText: ""
    property real speechDuration: 0
    property string speechTone: ""
    property point lookTarget: Qt.point(0, 0)
    property bool trackingCursor: false
    property bool pressed: false
    property string feedback: ""
    property int feedbackSerial: 0
    property bool previewing: false
    readonly property int pose: reaction < 0 ? restingPose : reaction
    readonly property bool supports3D: GraphicsInfo.api !== GraphicsInfo.Software
    readonly property bool useAvatar: rigSource.toString() !== "" && supports3D
    readonly property var loadedAvatar: avatar.item
    readonly property bool avatarReady: useAvatar && loadedAvatar !== null && loadedAvatar.ready === true
    readonly property real frameAspect: avatarReady ? loadedAvatar.frameAspect : 0
    readonly property point headPoint: avatarReady ? loadedAvatar.headPoint : Qt.point(width / 2, height * 0.18)
    readonly property bool moving: visible && avatarReady && !reducedMotion

    objectName: "petSprite"
    onReducedMotionChanged: if (reducedMotion) resetPerformance()

    function speak(text: string, tone: string, duration) {
        if (previewing || !avatarReady || reducedMotion)
            return
        const speechDuration = duration > 0 ? duration
            : Math.min(4100, Math.max(1550, text.length * 106))
        startPose(PetSprite.Talking, speechDuration, text, tone)
    }

    function startPose(pose: int, duration: int, text: string, tone: string) {
        reactionTimer.stop()
        setFeedback("")
        speechText = text
        speechDuration = duration / 1000
        speechTone = tone
        reaction = pose
        reactionSerial += 1
        reactionTimer.interval = duration
        reactionTimer.start()
    }

    function preview(action) {
        if (!avatarReady || reducedMotion)
            return
        previewing = true
        if (action.reaction) {
            startPose(PetSprite.Idle, Motion.previewDuration(action.reaction), "", "")
            setFeedback(action.reaction)
        } else if (action.speech) {
            startPose(PetSprite.Talking, 3200, action.speech, action.tone)
        } else {
            startPose(action.pose, action.duration, "", "")
        }
    }

    function clearReaction() {
        reactionTimer.stop()
        if (previewing)
            setFeedback("")
        reaction = -1
        previewing = false
    }

    function resetPerformance() {
        clearReaction()
        touchCooldown.stop()
        setFeedback("")
    }

    function setFeedback(kind: string) {
        feedback = kind
        feedbackSerial += 1
    }

    function react(kind: string, userGesture = false) {
        if (!avatarReady || reducedMotion || (previewing && !userGesture))
            return
        if (previewing)
            clearReaction()
        const touch = kind === "click" || kind === "head"
        if (touch && touchCooldown.running && kind === touchCooldown.lastKind)
            return
        setFeedback(kind)
        if (touch) {
            touchCooldown.lastKind = kind
            touchCooldown.restart()
        }
    }

    Timer {
        id: touchCooldown
        interval: 920
        property string lastKind: ""
    }

    Timer {
        id: reactionTimer
        onTriggered: sprite.clearReaction()
    }

    Loader {
        id: avatar
        objectName: "avatarView"
        active: sprite.useAvatar
        anchors.fill: parent
        sourceComponent: StudyAvatar {
            rigSource: sprite.rigSource
            characterId: sprite.characterId
            pose: sprite.pose
            moving: sprite.moving
            reducedMotion: sprite.reducedMotion
            ambientMode: sprite.ambientMode
            panelOpen: sprite.panelOpen
            waitingConfirmation: sprite.waitingConfirmation
            animationSeed: sprite.animationSeed
            reactionSerial: sprite.reactionSerial
            speechText: sprite.speechText
            speechDuration: sprite.speechDuration
            speechTone: sprite.speechTone
            lookTarget: sprite.lookTarget
            trackingCursor: sprite.trackingCursor
            pressed: sprite.pressed
            dragging: sprite.paused
            feedback: sprite.feedback
            feedbackSerial: sprite.feedbackSerial
            previewing: sprite.previewing
            onRigFinished: (source, ready) => sprite.rigFinished(source, ready)
        }
    }
}
