pragma ComponentBehavior: Bound
import QtQuick

Item {
    id: sprite

    enum Pose { Idle, Greet, Thinking, Talking, Focusing, Celebrate, Concern, Preparing }

    required property url rigSource
    property string characterId: ""
    signal rigFinished(url source, bool ready)
    property bool paused: false
    property bool reducedMotion: false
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
    readonly property int pose: reaction < 0 ? restingPose : reaction
    readonly property bool supports3D: GraphicsInfo.api !== GraphicsInfo.Software
    readonly property bool useAvatar: rigSource.toString() !== "" && supports3D
    readonly property var loadedAvatar: avatar.item
    readonly property bool avatarReady: useAvatar && loadedAvatar !== null && loadedAvatar.ready === true
    readonly property real frameAspect: avatarReady ? loadedAvatar.frameAspect : 0
    readonly property point headPoint: avatarReady ? loadedAvatar.headPoint : Qt.point(width / 2, height * 0.18)
    readonly property bool moving: visible && avatarReady && !reducedMotion

    objectName: "petSprite"

    function speak(text: string, tone: string, duration) {
        const speechDuration = duration > 0 ? duration
            : Math.min(4100, Math.max(1550, text.length * 106))
        play(PetSprite.Talking, speechDuration, text)
        speechTone = tone
    }

    function play(pose: int, duration: int, text: string) {
        if (!useAvatar || reducedMotion)
            return
        reactionTimer.stop()
        speechText = text
        speechDuration = duration / 1000
        speechTone = ""
        reaction = pose
        reactionSerial += 1
        reactionTimer.interval = duration
        reactionTimer.start()
    }

    function clearReaction() {
        reactionTimer.stop()
        reaction = -1
    }

    function resetPerformance() {
        clearReaction()
        touchCooldown.stop()
        feedback = ""
        feedbackSerial += 1
    }

    function react(kind: string) {
        if (!avatarReady || reducedMotion)
            return
        const touch = kind === "click" || kind === "head"
        if (touch && touchCooldown.running && kind === touchCooldown.lastKind)
            return
        feedback = kind
        feedbackSerial += 1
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
        onTriggered: sprite.reaction = -1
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
            onRigFinished: (source, ready) => sprite.rigFinished(source, ready)
        }
    }
}
