// Generated locally from the supplied PMX. See the source model's notices.
import QtQuick
import QtQuick3D

Node {
    id: node

    Texture { id: skinRamp; source: "ramps/skin.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hairRamp; source: "ramps/hair.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: clothRamp; source: "ramps/cloth.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere0Texture; source: "layers/sphere_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail0Texture; source: "layers/detail_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

    readonly property var rigHairChains: [[joint_150, joint_152], [joint_162, joint_163]]
    property alias rig_chest: chest
    property alias rig_neck: neck
    property alias rig_head: head
    property alias rig_eye_l: eye_l
    property alias rig_eye_r: eye_r
    property alias rig_upper_arm_l: upper_arm_l
    property alias rig_upper_arm_r: upper_arm_r
    property alias rig_forearm_l: forearm_l
    property alias rig_forearm_r: forearm_r
    property alias rig_wrist_l: wrist_l
    property alias rig_wrist_r: wrist_r
    property alias rig_elbow_helper_l: elbow_helper_l
    property alias rig_elbow_helper_r: elbow_helper_r
    property alias rig_index_base_l: index_base_l
    property alias rig_index_middle_l: index_middle_l
    property alias rig_index_tip_l: index_tip_l
    property alias rig_middle_base_l: middle_base_l
    property alias rig_middle_middle_l: middle_middle_l
    property alias rig_middle_tip_l: middle_tip_l
    property alias rig_ring_base_l: ring_base_l
    property alias rig_ring_middle_l: ring_middle_l
    property alias rig_ring_tip_l: ring_tip_l
    property alias rig_pinky_base_l: pinky_base_l
    property alias rig_pinky_middle_l: pinky_middle_l
    property alias rig_pinky_tip_l: pinky_tip_l
    property alias rig_index_base_r: index_base_r
    property alias rig_index_middle_r: index_middle_r
    property alias rig_index_tip_r: index_tip_r
    property alias rig_middle_base_r: middle_base_r
    property alias rig_middle_middle_r: middle_middle_r
    property alias rig_middle_tip_r: middle_tip_r
    property alias rig_ring_base_r: ring_base_r
    property alias rig_ring_middle_r: ring_middle_r
    property alias rig_ring_tip_r: ring_tip_r
    property alias rig_pinky_base_r: pinky_base_r
    property alias rig_pinky_middle_r: pinky_middle_r
    property alias rig_pinky_tip_r: pinky_tip_r
    property alias rig_thumb_base_l: thumb_base_l
    property alias rig_thumb_middle_l: thumb_middle_l
    property alias rig_thumb_tip_l: thumb_tip_l
    property alias rig_thumb_base_r: thumb_base_r
    property alias rig_thumb_middle_r: thumb_middle_r
    property alias rig_thumb_tip_r: thumb_tip_r
    property alias rig_waist: waist
    property alias rig_lower_spine: lower_spine
    property alias rig_clavicle_l: clavicle_l
    property alias rig_clavicle_r: clavicle_r
    property alias rig_thigh_l: thigh_l
    property alias rig_knee_l: knee_l
    property alias rig_ankle_l: ankle_l
    property alias rig_thigh_r: thigh_r
    property alias rig_knee_r: knee_r
    property alias rig_ankle_r: ankle_r
    property alias rig_thigh_fk_l: thigh_fk_l
    property alias rig_knee_fk_l: knee_fk_l
    property alias rig_ankle_fk_l: ankle_fk_l
    property alias rig_thigh_fk_r: thigh_fk_r
    property alias rig_knee_fk_r: knee_fk_r
    property alias rig_ankle_fk_r: ankle_fk_r
    property alias rig_knee_helper_l: knee_helper_l
    property alias rig_knee_helper_r: knee_helper_r
    property real morph_blink: 0
    property real morph_happy_eyes: 0
    property real morph_focus_eyes: 0
    property real morph_talk_open: 0
    property real morph_laugh: 0
    property real morph_smile: 0
    property real morph_talk_wide: 0
    property real morph_talk_round: 0
    property real avatarCenter: 1.589898
    property real avatarHeight: 3.514412
    property real avatarWidth: 1.921186

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData498: "maps/textureData498.png"
    property url textureData508: "maps/textureData508.png"
    property url textureData514: "maps/textureData514.png"
    property url textureData524: "maps/textureData524.png"
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData514
    }
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData498
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData508
    }
    Texture {
        id: _4_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData524
    }
    MorphTarget {
        id: smile_morphtarget
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_1_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget411
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget412
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget413
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_2_material
        objectName: "cutout_2"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget418
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget419
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget420
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget421
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget422
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget423
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget424
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget425
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget430
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget431
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget432
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget433
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget434
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget435
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget436
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget437
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_4_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget442
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget443
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget444
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget445
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget446
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget447
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget448
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget449
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_5_material
        objectName: "part_5"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: blend_6_material
        objectName: "blend_6"
        baseColor: "#66ffffff"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_7_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget462
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget463
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget464
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget465
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget466
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget467
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget468
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget469
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_8_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget474
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget475
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget476
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget477
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget478
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget479
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget480
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget481
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: blend_9_material
        objectName: "blend_9"
        baseColor: "#59ffffff"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget486
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget487
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget488
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget489
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget490
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget491
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget492
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_10_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.952, 0.925)
        shadowFloor: 0.780
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.026
        colorSaturation: 1.018
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.935, 0.983, 0.976)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.952, 0.925)
        shadowFloor: 0.780
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.026
        colorSaturation: 1.018
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.935, 0.983, 0.976)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.952, 0.925)
        shadowFloor: 0.780
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.026
        colorSaturation: 1.018
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.935, 0.983, 0.976)
        roughnessValue: 0.560
    }
    MorphTarget {
        id: blink_morphtarget394
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget395
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: talk_round_morphtarget493
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget396
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _4_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.045, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.053
        rimAmount: 0.042
        colorContrast: 1.085
        colorSaturation: 1.060
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.962, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: talk_open_morphtarget397
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget398
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _4_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.085, 1.105, 1.105)
        shadowFloor: 0.778
        specularAmount: 0.093
        rimAmount: 0.067
        colorContrast: 1.097
        colorSaturation: 1.080
        brightnessLift: 0.002
        emissiveFloor: 0.059
        rimPower: 2.550
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.903, 0.975, 0.964)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _4_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.085, 1.105, 1.105)
        shadowFloor: 0.778
        specularAmount: 0.093
        rimAmount: 0.067
        colorContrast: 1.097
        colorSaturation: 1.080
        brightnessLift: 0.002
        emissiveFloor: 0.059
        rimPower: 2.550
        rimColor: Qt.vector3d(0.460, 0.860, 0.800)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.903, 0.975, 0.964)
        roughnessValue: 0.420
    }
    Skin {
        id: skin533
        joints: [
            joint_000,
            joint_001,
            joint_002,
            joint_003,
            waist,
            joint_005,
            lower_spine,
            chest,
            joint_008,
            neck,
            head,
            joint_011,
            joint_012,
            eye_r,
            joint_014,
            eye_l,
            joint_016,
            joint_017,
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_021,
            joint_022,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
            joint_026,
            joint_027,
            joint_028,
            joint_029,
            joint_030,
            joint_031,
            joint_032,
            joint_033,
            joint_034,
            joint_035,
            joint_036,
            joint_037,
            joint_038,
            joint_039,
            joint_040,
            joint_041,
            clavicle_l,
            joint_043,
            upper_arm_l,
            joint_045,
            joint_046,
            joint_047,
            joint_048,
            forearm_l,
            joint_050,
            joint_051,
            joint_052,
            joint_053,
            wrist_l,
            joint_055,
            thumb_base_l,
            thumb_middle_l,
            thumb_tip_l,
            index_base_l,
            index_middle_l,
            index_tip_l,
            middle_base_l,
            middle_middle_l,
            middle_tip_l,
            ring_base_l,
            ring_middle_l,
            ring_tip_l,
            pinky_base_l,
            pinky_middle_l,
            pinky_tip_l,
            joint_071,
            joint_072,
            elbow_helper_l,
            joint_074,
            clavicle_r,
            joint_076,
            upper_arm_r,
            joint_078,
            joint_079,
            joint_080,
            joint_081,
            forearm_r,
            joint_083,
            joint_084,
            joint_085,
            joint_086,
            wrist_r,
            joint_088,
            thumb_base_r,
            thumb_middle_r,
            thumb_tip_r,
            index_base_r,
            index_middle_r,
            index_tip_r,
            middle_base_r,
            middle_middle_r,
            middle_tip_r,
            ring_base_r,
            ring_middle_r,
            ring_tip_r,
            pinky_base_r,
            pinky_middle_r,
            pinky_tip_r,
            joint_104,
            joint_105,
            elbow_helper_r,
            joint_107,
            joint_108,
            joint_109,
            joint_110,
            joint_111,
            joint_112,
            joint_113,
            joint_114,
            joint_115,
            joint_116,
            joint_117,
            joint_118,
            joint_119,
            joint_120,
            joint_121,
            joint_122,
            joint_123,
            joint_124,
            joint_125,
            joint_126,
            joint_127,
            joint_128,
            joint_129,
            joint_130,
            joint_131,
            joint_132,
            joint_133,
            joint_134,
            joint_135,
            joint_136,
            joint_137,
            joint_138,
            joint_139,
            joint_140,
            joint_141,
            joint_142,
            joint_143,
            joint_144,
            joint_145,
            joint_146,
            joint_147,
            joint_148,
            joint_149,
            joint_150,
            joint_151,
            joint_152,
            joint_153,
            joint_154,
            joint_155,
            joint_156,
            joint_157,
            joint_158,
            joint_159,
            joint_160,
            joint_161,
            joint_162,
            joint_163,
            joint_164,
            joint_165,
            joint_166,
            joint_167,
            joint_168,
            joint_169,
            joint_170,
            joint_171,
            joint_172,
            joint_173,
            joint_174,
            joint_175,
            joint_176,
            joint_177,
            joint_178,
            joint_179,
            joint_180,
            joint_181,
            joint_182,
            joint_183,
            joint_184,
            joint_185,
            joint_186,
            joint_187,
            joint_188,
            joint_189,
            joint_190,
            joint_191,
            joint_192,
            joint_193,
            joint_194,
            joint_195,
            joint_196,
            joint_197,
            joint_198,
            joint_199,
            joint_200,
            joint_201,
            joint_202,
            joint_203,
            joint_204,
            joint_205,
            joint_206,
            joint_207,
            joint_208,
            joint_209,
            joint_210,
            joint_211,
            joint_212,
            joint_213,
            joint_214,
            joint_215,
            joint_216,
            joint_217,
            joint_218,
            joint_219,
            joint_220,
            joint_221,
            joint_222,
            joint_223,
            joint_224,
            joint_225,
            joint_226,
            joint_227,
            joint_228,
            joint_229,
            joint_230,
            joint_231,
            joint_232,
            joint_233,
            joint_234,
            joint_235,
            joint_236,
            joint_237,
            joint_238,
            joint_239,
            joint_240,
            joint_241,
            joint_242,
            joint_243,
            joint_244,
            joint_245,
            joint_246,
            joint_247,
            joint_248,
            joint_249,
            joint_250,
            joint_251,
            joint_252,
            joint_253,
            joint_254,
            joint_255,
            joint_256,
            joint_257,
            joint_258,
            joint_259,
            joint_260,
            joint_261,
            joint_262,
            joint_263,
            joint_264,
            joint_265,
            joint_266,
            joint_267,
            joint_268,
            joint_269,
            joint_270,
            joint_271,
            joint_272,
            joint_273,
            joint_274,
            joint_275,
            joint_276,
            joint_277,
            joint_278,
            joint_279,
            joint_280,
            joint_281,
            joint_282,
            joint_283,
            joint_284,
            joint_285,
            joint_286,
            joint_287,
            joint_288,
            joint_289,
            joint_290,
            joint_291,
            joint_292,
            joint_293,
            joint_294,
            joint_295,
            joint_296,
            joint_297,
            joint_298,
            joint_299,
            joint_300,
            joint_301,
            joint_302,
            joint_303,
            joint_304,
            joint_305,
            joint_306,
            joint_307,
            joint_308,
            joint_309,
            joint_310,
            joint_311,
            joint_312,
            joint_313,
            joint_314,
            joint_315,
            joint_316,
            joint_317,
            joint_318,
            joint_319,
            joint_320,
            joint_321,
            joint_322,
            joint_323,
            joint_324,
            joint_325,
            joint_326,
            joint_327,
            joint_328,
            joint_329,
            joint_330,
            joint_331,
            joint_332,
            joint_333,
            joint_334,
            joint_335,
            joint_336,
            joint_337,
            joint_338,
            joint_339,
            joint_340,
            joint_341,
            joint_342,
            joint_343,
            joint_344,
            joint_345,
            joint_346,
            joint_347,
            joint_348,
            joint_349,
            joint_350,
            joint_351,
            joint_352,
            joint_353,
            joint_354,
            joint_355,
            joint_356,
            joint_357,
            joint_358,
            joint_359,
            joint_360,
            joint_361,
            joint_362,
            joint_363,
            joint_364,
            joint_365,
            joint_366,
            joint_367,
            joint_368,
            thigh_r,
            knee_r,
            ankle_r,
            joint_372,
            thigh_l,
            knee_l,
            ankle_l,
            joint_376,
            knee_helper_l,
            joint_378,
            knee_helper_r,
            joint_380,
            joint_381,
            joint_382,
            joint_383,
            joint_384,
            joint_385
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.62106, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.65205, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.87715, 0, 0, 1, 0.0740534, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.90113, 0, 0, 1, 0.00139927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.9095, 0, 0, 1, -0.000906196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -2.07913, 0, 0, 1, -0.0214606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -2.25276, 0, 0, 1, -0.0359724, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -2.6311, 0, 0, 1, 0.0840174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.07143e-07, 0, 1, 0, -2.75298, 0, 0, 1, 0.0736753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -3.23237, 0, 0, 1, -0.0302929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07151e-06, 0, 1, 0, -3.23219, 0, 0, 1, -0.154499, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0480186, 0, 1, 0, -2.86702, 0, 0, 1, 0.0140857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0619188, 0, 1, 0, -2.86692, 0, 0, 1, -0.0500308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0480187, 0, 1, 0, -2.86701, 0, 0, 1, 0.0140856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0619191, 0, 1, 0, -2.86693, 0, 0, 1, -0.0500309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.80074, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.80074, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192174, 0, 1, 0, -1.06016, 0, 0, 1, -0.0138756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226353, 0, 1, 0, -0.270487, 0, 0, 1, 0.056513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160776, 0, 1, 0, -0.0957678, 0, 0, 1, -0.102797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.80074, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.80074, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192175, 0, 1, 0, -1.06016, 0, 0, 1, -0.0138761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226353, 0, 1, 0, -0.270487, 0, 0, 1, 0.056513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.160776, 0, 1, 0, -0.0957678, 0, 0, 1, -0.102797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159633, 0, 1, 0, -1.85942, 0, 0, 1, 0.174106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167885, 0, 1, 0, -1.72672, 0, 0, 1, 0.185914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159628, 0, 1, 0, -1.85942, 0, 0, 1, 0.174106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167887, 0, 1, 0, -1.72672, 0, 0, 1, 0.185914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.35714e-08, 0, 1, 0, -2.04539, 0, 0, 1, 0.131657, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -1.93968, 0, 0, 1, 0.203097, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.14286e-08, 0, 1, 0, -1.8305, 0, 0, 1, 0.264345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -1.70446, 0, 0, 1, 0.281321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0801579, 0, 1, 0, -2.18195, 0, 0, 1, -0.132767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0816244, 0, 1, 0, -2.08646, 0, 0, 1, -0.135902, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0801579, 0, 1, 0, -2.18195, 0, 0, 1, -0.132767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0816248, 0, 1, 0, -2.08646, 0, 0, 1, -0.135902, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00578168, 0, 1, 0, -2.13659, 0, 0, 1, 0.138952, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122895, 0, 1, 0, -2.12411, 0, 0, 1, 0.142018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0336932, 0, 1, 0, -2.57792, 0, 0, 1, 0.0847309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0336932, 0, 1, 0, -2.57792, 0, 0, 1, 0.0847309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188229, 0, 1, 0, -2.53774, 0, 0, 1, 0.081185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188229, 0, 1, 0, -2.53774, 0, 0, 1, 0.081185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.384804, 0, 1, 0, -2.37683, 0, 0, 1, 0.0904378, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.282352, 0, 1, 0, -2.46069, 0, 0, 1, 0.0856154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351449, 0, 1, 0, -2.40413, 0, 0, 1, 0.0888678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.420546, 0, 1, 0, -2.34757, 0, 0, 1, 0.0921201, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.515853, 0, 1, 0, -2.26956, 0, 0, 1, 0.099138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.695219, 0, 1, 0, -2.12271, 0, 0, 1, 0.0951353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.611515, 0, 1, 0, -2.19124, 0, 0, 1, 0.0970032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.671303, 0, 1, 0, -2.14229, 0, 0, 1, 0.095669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.731092, 0, 1, 0, -2.09334, 0, 0, 1, 0.0943348, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814796, 0, 1, 0, -2.02482, 0, 0, 1, 0.0924669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.852354, 0, 1, 0, -1.95853, 0, 0, 1, 0.0924669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.824586, 0, 1, 0, -2.00612, 0, 0, 1, 0.0661733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.860106, 0, 1, 0, -1.95635, 0, 0, 1, 0.0253458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.882554, 0, 1, 0, -1.92653, 0, 0, 1, 0.00899897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.924688, 0, 1, 0, -1.95184, 0, 0, 1, 0.0567357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.966328, 0, 1, 0, -1.91308, 0, 0, 1, 0.0590181, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.994816, 0, 1, 0, -1.89177, 0, 0, 1, 0.0606163, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.928303, 0, 1, 0, -1.95247, 0, 0, 1, 0.0845702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.968889, 0, 1, 0, -1.9136, 0, 0, 1, 0.0867326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00605, 0, 1, 0, -1.88961, 0, 0, 1, 0.0881511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.918444, 0, 1, 0, -1.95345, 0, 0, 1, 0.113151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.958693, 0, 1, 0, -1.91391, 0, 0, 1, 0.11252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.993608, 0, 1, 0, -1.89283, 0, 0, 1, 0.112057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.900996, 0, 1, 0, -1.94877, 0, 0, 1, 0.13668, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.935295, 0, 1, 0, -1.91495, 0, 0, 1, 0.135124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.955167, 0, 1, 0, -1.90034, 0, 0, 1, 0.134533, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814796, 0, 1, 0, -2.02482, 0, 0, 1, 0.0924672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.51585, 0, 1, 0, -2.26955, 0, 0, 1, 0.0991367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.515853, 0, 1, 0, -2.26956, 0, 0, 1, 0.099138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0336935, 0, 1, 0, -2.57792, 0, 0, 1, 0.0847308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0336935, 0, 1, 0, -2.57792, 0, 0, 1, 0.0847308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188229, 0, 1, 0, -2.53774, 0, 0, 1, 0.0811845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188229, 0, 1, 0, -2.53774, 0, 0, 1, 0.0811845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.384804, 0, 1, 0, -2.37683, 0, 0, 1, 0.0873001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.282089, 0, 1, 0, -2.46091, 0, 0, 1, 0.0841046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.351274, 0, 1, 0, -2.40428, 0, 0, 1, 0.086257, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.420459, 0, 1, 0, -2.34764, 0, 0, 1, 0.0884094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.26956, 0, 0, 1, 0.0991366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695219, 0, 1, 0, -2.12271, 0, 0, 1, 0.0951336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.611515, 0, 1, 0, -2.19124, 0, 0, 1, 0.0970017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.671304, 0, 1, 0, -2.14229, 0, 0, 1, 0.0956673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.731092, 0, 1, 0, -2.09334, 0, 0, 1, 0.0943329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814796, 0, 1, 0, -2.02482, 0, 0, 1, 0.0924648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.852354, 0, 1, 0, -1.95853, 0, 0, 1, 0.0924648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.824586, 0, 1, 0, -2.00612, 0, 0, 1, 0.0661712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.860106, 0, 1, 0, -1.95635, 0, 0, 1, 0.0253437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.882554, 0, 1, 0, -1.92653, 0, 0, 1, 0.00899675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.924688, 0, 1, 0, -1.95184, 0, 0, 1, 0.0567333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.966328, 0, 1, 0, -1.91308, 0, 0, 1, 0.0590156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.994816, 0, 1, 0, -1.89177, 0, 0, 1, 0.0606138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.928303, 0, 1, 0, -1.95247, 0, 0, 1, 0.0845678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.968889, 0, 1, 0, -1.9136, 0, 0, 1, 0.0867302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00605, 0, 1, 0, -1.88961, 0, 0, 1, 0.0881485, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.918444, 0, 1, 0, -1.95345, 0, 0, 1, 0.113148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.958694, 0, 1, 0, -1.91391, 0, 0, 1, 0.112518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.993609, 0, 1, 0, -1.89283, 0, 0, 1, 0.112055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.900996, 0, 1, 0, -1.94877, 0, 0, 1, 0.136677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.935295, 0, 1, 0, -1.91495, 0, 0, 1, 0.135122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.955167, 0, 1, 0, -1.90034, 0, 0, 1, 0.134531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814796, 0, 1, 0, -2.02482, 0, 0, 1, 0.0924647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.26955, 0, 0, 1, 0.0991367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.26956, 0, 0, 1, 0.0991366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.32894, 0, 0, 1, -0.150314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.03012e-15, 0, 1, 0, -2.29463, 0, 0, 1, -0.149183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0802966, 0, 1, 0, -2.59632, 0, 0, 1, -0.0142485, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108056, 0, 1, 0, -2.64388, 0, 0, 1, 0.0891429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0802966, 0, 1, 0, -2.59632, 0, 0, 1, -0.0142487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108057, 0, 1, 0, -2.64388, 0, 0, 1, 0.089143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -2.64379, 0, 0, 1, 0.156615, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156651, 0, 1, 0, -2.56018, 0, 0, 1, -0.00568634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174834, 0, 1, 0, -2.48971, 0, 0, 1, -0.0171062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193017, 0, 1, 0, -2.41924, 0, 0, 1, -0.0285261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201783, 0, 1, 0, -2.35844, 0, 0, 1, -0.0300281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210549, 0, 1, 0, -2.29765, 0, 0, 1, -0.0315302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216114, 0, 1, 0, -2.24258, 0, 0, 1, -0.0318497, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221679, 0, 1, 0, -2.18751, 0, 0, 1, -0.0321692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225356, 0, 1, 0, -2.13674, 0, 0, 1, -0.0321285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.229033, 0, 1, 0, -2.08598, 0, 0, 1, -0.0320878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156651, 0, 1, 0, -2.56018, 0, 0, 1, -0.00568598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174834, 0, 1, 0, -2.48971, 0, 0, 1, -0.0171057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193016, 0, 1, 0, -2.41924, 0, 0, 1, -0.0285254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201783, 0, 1, 0, -2.35844, 0, 0, 1, -0.0300277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210549, 0, 1, 0, -2.29765, 0, 0, 1, -0.0315301, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216114, 0, 1, 0, -2.24258, 0, 0, 1, -0.0318495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.22168, 0, 1, 0, -2.18751, 0, 0, 1, -0.0321689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225356, 0, 1, 0, -2.13674, 0, 0, 1, -0.0321283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.229033, 0, 1, 0, -2.08598, 0, 0, 1, -0.0320876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0185725, 0, 1, 0, -2.7569, 0, 0, 1, -0.0658553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0185721, 0, 1, 0, -2.7569, 0, 0, 1, -0.0658553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.14286e-06, 0, 1, 0, -2.7583, 0, 0, 1, -0.0717322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.125741, 0, 1, 0, -2.89342, 0, 0, 1, -0.030601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.125741, 0, 1, 0, -2.89342, 0, 0, 1, -0.0306009, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0802807, 0, 1, 0, -2.89324, 0, 0, 1, -0.0652839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0802798, 0, 1, 0, -2.89324, 0, 0, 1, -0.0652841, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0337079, 0, 1, 0, -2.87689, 0, 0, 1, -0.0724091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0337071, 0, 1, 0, -2.87689, 0, 0, 1, -0.0724088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.14286e-07, 0, 1, 0, -2.75438, 0, 0, 1, -0.0557582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.14286e-07, 0, 1, 0, -2.76264, 0, 0, 1, -0.056866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.89286e-07, 0, 1, 0, -2.84449, 0, 0, 1, 0.274483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0224639, 0, 1, 0, -2.78235, 0, 0, 1, 0.337392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.027165, 0, 1, 0, -2.69118, 0, 0, 1, 0.428758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0318672, 0, 1, 0, -2.60001, 0, 0, 1, 0.520124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0224648, 0, 1, 0, -2.78235, 0, 0, 1, 0.337392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0271659, 0, 1, 0, -2.69118, 0, 0, 1, 0.428758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0318678, 0, 1, 0, -2.60001, 0, 0, 1, 0.520124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127096, 0, 1, 0, -3.01006, 0, 0, 1, -0.0281363, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151205, 0, 1, 0, -2.88371, 0, 0, 1, 0.0104611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161896, 0, 1, 0, -2.76574, 0, 0, 1, 0.0726021, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194109, 0, 1, 0, -2.70371, 0, 0, 1, 0.180098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15962, 0, 1, 0, -2.87863, 0, 0, 1, 0.0681505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165026, 0, 1, 0, -2.80346, 0, 0, 1, 0.130076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128029, 0, 1, 0, -2.89836, 0, 0, 1, -0.0579423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140909, 0, 1, 0, -2.80174, 0, 0, 1, -0.0283404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139525, 0, 1, 0, -2.72334, 0, 0, 1, 0.0347394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0446362, 0, 1, 0, -3.09631, 0, 0, 1, -0.0257464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0568439, 0, 1, 0, -3.13646, 0, 0, 1, -0.0102044, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0402847, 0, 1, 0, -3.15206, 0, 0, 1, 0.0492289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133528, 0, 1, 0, -3.03133, 0, 0, 1, 0.0376652, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175161, 0, 1, 0, -2.95399, 0, 0, 1, 0.0793155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186944, 0, 1, 0, -2.86087, 0, 0, 1, 0.100246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111606, 0, 1, 0, -3.02589, 0, 0, 1, -0.0204694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147071, 0, 1, 0, -2.95006, 0, 0, 1, -0.016307, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126715, 0, 1, 0, -2.87761, 0, 0, 1, -0.0549055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149716, 0, 1, 0, -2.88172, 0, 0, 1, -0.0211654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169574, 0, 1, 0, -2.87767, 0, 0, 1, 0.0186225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149994, 0, 1, 0, -3.00168, 0, 0, 1, 0.0407766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179009, 0, 1, 0, -2.92127, 0, 0, 1, 0.0610672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0656956, 0, 1, 0, -3.02183, 0, 0, 1, -0.0786336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0856209, 0, 1, 0, -2.94818, 0, 0, 1, -0.0892035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0897788, 0, 1, 0, -2.90676, 0, 0, 1, -0.089495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110061, 0, 1, 0, -2.94497, 0, 0, 1, -0.0639625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109524, 0, 1, 0, -2.89551, 0, 0, 1, -0.0651623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0742075, 0, 1, 0, -2.94919, 0, 0, 1, -0.104093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0782431, 0, 1, 0, -2.91057, 0, 0, 1, -0.105531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0112152, 0, 1, 0, -3.03911, 0, 0, 1, -0.083963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0503776, 0, 1, 0, -2.93928, 0, 0, 1, -0.103095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0278838, 0, 1, 0, -2.87968, 0, 0, 1, -0.100809, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0190948, 0, 1, 0, -2.94237, 0, 0, 1, -0.118928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00318527, 0, 1, 0, -2.90984, 0, 0, 1, -0.118183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0379928, 0, 1, 0, -2.94642, 0, 0, 1, -0.113905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.045614, 0, 1, 0, -2.91196, 0, 0, 1, -0.114603, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128113, 0, 1, 0, -2.88774, 0, 0, 1, 0.0053643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118499, 0, 1, 0, -2.80771, 0, 0, 1, 0.00746621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0989614, 0, 1, 0, -2.73443, 0, 0, 1, -0.00763889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0929658, 0, 1, 0, -2.77376, 0, 0, 1, -0.033165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130797, 0, 1, 0, -2.8873, 0, 0, 1, 0.00470216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1185, 0, 1, 0, -2.80771, 0, 0, 1, 0.00746618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0955932, 0, 1, 0, -2.73209, 0, 0, 1, -0.00476888, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111788, 0, 1, 0, -2.7695, 0, 0, 1, -0.0238985, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115521, 0, 1, 0, -2.75986, 0, 0, 1, 0.0422854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226353, 0, 1, 0, 0, 0, 0, 1, 0.056513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226353, 0, 1, 0, -0.270487, 0, 0, 1, 0.056513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.160776, 0, 1, 0, -0.0957678, 0, 0, 1, -0.102797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226353, 0, 1, 0, 0, 0, 0, 1, 0.056513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226353, 0, 1, 0, -0.270487, 0, 0, 1, 0.056513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160776, 0, 1, 0, -0.0957678, 0, 0, 1, -0.102797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.35888, 0, 0, 1, 0.0364195, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0853276, 0, 1, 0, -2.4382, 0, 0, 1, -0.0441095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107136, 0, 1, 0, -2.43759, 0, 0, 1, -0.151753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100881, 0, 1, 0, -2.30393, 0, 0, 1, -0.160294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0888048, 0, 1, 0, -2.29388, 0, 0, 1, -0.0309747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101249, 0, 1, 0, -2.30392, 0, 0, 1, -0.159405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0853276, 0, 1, 0, -2.4382, 0, 0, 1, -0.0441095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107136, 0, 1, 0, -2.43759, 0, 0, 1, -0.151753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100881, 0, 1, 0, -2.30393, 0, 0, 1, -0.160294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0888048, 0, 1, 0, -2.29388, 0, 0, 1, -0.0309747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101249, 0, 1, 0, -2.30392, 0, 0, 1, -0.159405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0418034, 0, 1, 0, -2.89473, 0, 0, 1, -0.114254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0240206, 0, 1, 0, -2.84878, 0, 0, 1, -0.112627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01114, 0, 1, 0, -2.89358, 0, 0, 1, -0.118556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0482623, 0, 1, 0, -2.85022, 0, 0, 1, -0.120293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0460672, 0, 1, 0, -2.85326, 0, 0, 1, -0.108475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0916163, 0, 1, 0, -2.77041, 0, 0, 1, -0.107286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0812154, 0, 1, 0, -2.89127, 0, 0, 1, -0.104812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.066809, 0, 1, 0, -2.83978, 0, 0, 1, -0.101458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11204, 0, 1, 0, -2.87078, 0, 0, 1, -0.0645624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111045, 0, 1, 0, -2.80483, 0, 0, 1, -0.061763, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0898899, 0, 1, 0, -2.88858, 0, 0, 1, -0.0893493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0779981, 0, 1, 0, -2.83081, 0, 0, 1, -0.0886691, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158021, 0, 1, 0, -2.84754, 0, 0, 1, -0.0187362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143135, 0, 1, 0, -2.84139, 0, 0, 1, -0.0519811, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140217, 0, 1, 0, -2.70903, 0, 0, 1, 0.000136865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143446, 0, 1, 0, -2.57961, 0, 0, 1, -0.143986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0929651, 0, 1, 0, -2.53871, 0, 0, 1, -0.138525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181884, 0, 1, 0, -2.64912, 0, 0, 1, 0.140428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102838, 0, 1, 0, -2.58997, 0, 0, 1, -0.124474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178254, 0, 1, 0, -2.8461, 0, 0, 1, 0.0197251, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139448, 0, 1, 0, -2.68479, 0, 0, 1, -0.00230767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17074, 0, 1, 0, -2.78917, 0, 0, 1, 0.0907901, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149711, 0, 1, 0, -2.66566, 0, 0, 1, -0.0453791, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136281, 0, 1, 0, -2.60108, 0, 0, 1, -0.0762782, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134863, 0, 1, 0, -2.7442, 0, 0, 1, -0.00589455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107046, 0, 1, 0, -2.69428, 0, 0, 1, 0.00134865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116073, 0, 1, 0, -2.70709, 0, 0, 1, 0.01592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129683, 0, 1, 0, -2.73422, 0, 0, 1, 0.0460654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154202, 0, 1, 0, -2.61423, 0, 0, 1, 0.0265357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167919, 0, 1, 0, -2.56745, 0, 0, 1, -0.00364108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111165, 0, 1, 0, -2.73832, 0, 0, 1, -0.0243299, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153283, 0, 1, 0, -2.60396, 0, 0, 1, 0.0343578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158556, 0, 1, 0, -2.55428, 0, 0, 1, -0.00129174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0664543, 0, 1, 0, -3.13877, 0, 0, 1, 0.0117412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0872025, 0, 1, 0, -3.10788, 0, 0, 1, -0.119165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0114041, 0, 1, 0, -2.98701, 0, 0, 1, -0.0680555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0612678, 0, 1, 0, -2.81327, 0, 0, 1, 0.199597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0843084, 0, 1, 0, -2.72535, 0, 0, 1, 0.245574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0988018, 0, 1, 0, -2.649, 0, 0, 1, 0.294599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106265, 0, 1, 0, -2.60983, 0, 0, 1, 0.320853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115069, 0, 1, 0, -2.57187, 0, 0, 1, 0.349216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12572, 0, 1, 0, -2.53506, 0, 0, 1, 0.379747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138408, 0, 1, 0, -2.49918, 0, 0, 1, 0.41222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15301, 0, 1, 0, -2.46386, 0, 0, 1, 0.446124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16909, 0, 1, 0, -2.42854, 0, 0, 1, 0.480664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.185896, 0, 1, 0, -2.39254, 0, 0, 1, 0.514764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202364, 0, 1, 0, -2.35499, 0, 0, 1, 0.547059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.217114, 0, 1, 0, -2.31486, 0, 0, 1, 0.575905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228454, 0, 1, 0, -2.27098, 0, 0, 1, 0.59937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234376, 0, 1, 0, -2.22201, 0, 0, 1, 0.615242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.23256, 0, 1, 0, -2.16643, 0, 0, 1, 0.621022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220371, 0, 1, 0, -2.10259, 0, 0, 1, 0.613928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194858, 0, 1, 0, -2.02866, 0, 0, 1, 0.590894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152761, 0, 1, 0, -1.94266, 0, 0, 1, 0.54857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0612678, 0, 1, 0, -2.81327, 0, 0, 1, 0.199597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0843084, 0, 1, 0, -2.72535, 0, 0, 1, 0.245574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0988018, 0, 1, 0, -2.649, 0, 0, 1, 0.294599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106265, 0, 1, 0, -2.60983, 0, 0, 1, 0.320853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115069, 0, 1, 0, -2.57187, 0, 0, 1, 0.349216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12572, 0, 1, 0, -2.53506, 0, 0, 1, 0.379747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138408, 0, 1, 0, -2.49918, 0, 0, 1, 0.41222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15301, 0, 1, 0, -2.46386, 0, 0, 1, 0.446124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16909, 0, 1, 0, -2.42854, 0, 0, 1, 0.480664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.185896, 0, 1, 0, -2.39254, 0, 0, 1, 0.514764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202364, 0, 1, 0, -2.35499, 0, 0, 1, 0.547059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217114, 0, 1, 0, -2.31486, 0, 0, 1, 0.575905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228454, 0, 1, 0, -2.27098, 0, 0, 1, 0.59937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234376, 0, 1, 0, -2.22201, 0, 0, 1, 0.615242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.23256, 0, 1, 0, -2.16643, 0, 0, 1, 0.621022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220371, 0, 1, 0, -2.10259, 0, 0, 1, 0.613928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194858, 0, 1, 0, -2.02866, 0, 0, 1, 0.590894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152761, 0, 1, 0, -1.94266, 0, 0, 1, 0.54857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287487, 0, 1, 0, -2.42508, 0, 0, 1, 0.187849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316863, 0, 1, 0, -2.34796, 0, 0, 1, 0.209941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.337253, 0, 1, 0, -2.30156, 0, 0, 1, 0.229077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.360756, 0, 1, 0, -2.25973, 0, 0, 1, 0.246816, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.38609, 0, 1, 0, -2.22059, 0, 0, 1, 0.264502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.412137, 0, 1, 0, -2.18252, 0, 0, 1, 0.283266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437952, 0, 1, 0, -2.14411, 0, 0, 1, 0.304027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.462752, 0, 1, 0, -2.10424, 0, 0, 1, 0.32749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.485925, 0, 1, 0, -2.06202, 0, 0, 1, 0.354147, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.507027, 0, 1, 0, -2.0168, 0, 0, 1, 0.384276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.52578, 0, 1, 0, -1.9682, 0, 0, 1, 0.417943, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.542073, 0, 1, 0, -1.91605, 0, 0, 1, 0.455001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.555964, 0, 1, 0, -1.86048, 0, 0, 1, 0.495087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.567679, 0, 1, 0, -1.80182, 0, 0, 1, 0.537629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.577609, 0, 1, 0, -1.74067, 0, 0, 1, 0.581837, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.586317, 0, 1, 0, -1.67789, 0, 0, 1, 0.626712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.594528, 0, 1, 0, -1.61456, 0, 0, 1, 0.67104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.60314, 0, 1, 0, -1.55202, 0, 0, 1, 0.713394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.613215, 0, 1, 0, -1.49186, 0, 0, 1, 0.752133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.625983, 0, 1, 0, -1.43593, 0, 0, 1, 0.785403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.668765, 0, 1, 0, -1.6042, 0, 0, 1, 0.764065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.695745, 0, 1, 0, -1.51393, 0, 0, 1, 0.848944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.724145, 0, 1, 0, -1.4219, 0, 0, 1, 0.931482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753835, 0, 1, 0, -1.32762, 0, 0, 1, 1.01092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287487, 0, 1, 0, -2.42508, 0, 0, 1, 0.187849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.316863, 0, 1, 0, -2.34796, 0, 0, 1, 0.209941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.337253, 0, 1, 0, -2.30156, 0, 0, 1, 0.229077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.360756, 0, 1, 0, -2.25973, 0, 0, 1, 0.246816, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.38609, 0, 1, 0, -2.22059, 0, 0, 1, 0.264502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.412137, 0, 1, 0, -2.18252, 0, 0, 1, 0.283266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437952, 0, 1, 0, -2.14411, 0, 0, 1, 0.304027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.462752, 0, 1, 0, -2.10424, 0, 0, 1, 0.32749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.485925, 0, 1, 0, -2.06202, 0, 0, 1, 0.354147, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.507027, 0, 1, 0, -2.0168, 0, 0, 1, 0.384276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.52578, 0, 1, 0, -1.9682, 0, 0, 1, 0.417943, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.542073, 0, 1, 0, -1.91605, 0, 0, 1, 0.455001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.555964, 0, 1, 0, -1.86048, 0, 0, 1, 0.495087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.567679, 0, 1, 0, -1.80182, 0, 0, 1, 0.537629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.577609, 0, 1, 0, -1.74067, 0, 0, 1, 0.581837, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.586317, 0, 1, 0, -1.67789, 0, 0, 1, 0.626712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.594528, 0, 1, 0, -1.61456, 0, 0, 1, 0.67104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.60314, 0, 1, 0, -1.55202, 0, 0, 1, 0.713394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.613215, 0, 1, 0, -1.49186, 0, 0, 1, 0.752133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.625983, 0, 1, 0, -1.43593, 0, 0, 1, 0.785403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.668766, 0, 1, 0, -1.60419, 0, 0, 1, 0.764065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695746, 0, 1, 0, -1.51393, 0, 0, 1, 0.848944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.724145, 0, 1, 0, -1.4219, 0, 0, 1, 0.931482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753836, 0, 1, 0, -1.32761, 0, 0, 1, 1.01092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195389, 0, 1, 0, -2.41719, 0, 0, 1, 0.0251285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172854, 0, 1, 0, -2.41186, 0, 0, 1, 0.147413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105219, 0, 1, 0, -2.41824, 0, 0, 1, 0.193537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.42472, 0, 0, 1, 0.196403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105219, 0, 1, 0, -2.41824, 0, 0, 1, 0.193537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172854, 0, 1, 0, -2.41186, 0, 0, 1, 0.147413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195389, 0, 1, 0, -2.41719, 0, 0, 1, 0.0251285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201811, 0, 1, 0, -2.36017, 0, 0, 1, 0.0283482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.176182, 0, 1, 0, -2.35946, 0, 0, 1, 0.153956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106463, 0, 1, 0, -2.36474, 0, 0, 1, 0.198403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.36864, 0, 0, 1, 0.198812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106463, 0, 1, 0, -2.36474, 0, 0, 1, 0.198403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.176182, 0, 1, 0, -2.35946, 0, 0, 1, 0.153956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201811, 0, 1, 0, -2.36017, 0, 0, 1, 0.0283482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.208233, 0, 1, 0, -2.30314, 0, 0, 1, 0.031568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179511, 0, 1, 0, -2.30707, 0, 0, 1, 0.160498, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107707, 0, 1, 0, -2.31124, 0, 0, 1, 0.203269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.31257, 0, 0, 1, 0.201221, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107707, 0, 1, 0, -2.31124, 0, 0, 1, 0.203269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179511, 0, 1, 0, -2.30707, 0, 0, 1, 0.160498, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.208233, 0, 1, 0, -2.30314, 0, 0, 1, 0.031568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214654, 0, 1, 0, -2.24612, 0, 0, 1, 0.0347877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18284, 0, 1, 0, -2.25468, 0, 0, 1, 0.167041, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108951, 0, 1, 0, -2.25775, 0, 0, 1, 0.208135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.2565, 0, 0, 1, 0.20363, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108951, 0, 1, 0, -2.25775, 0, 0, 1, 0.208135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18284, 0, 1, 0, -2.25468, 0, 0, 1, 0.167041, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214654, 0, 1, 0, -2.24612, 0, 0, 1, 0.0347877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221076, 0, 1, 0, -2.1891, 0, 0, 1, 0.0380075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186168, 0, 1, 0, -2.20228, 0, 0, 1, 0.173584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.110195, 0, 1, 0, -2.20425, 0, 0, 1, 0.213001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.20042, 0, 0, 1, 0.206039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110195, 0, 1, 0, -2.20425, 0, 0, 1, 0.213001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186168, 0, 1, 0, -2.20228, 0, 0, 1, 0.173584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221076, 0, 1, 0, -2.1891, 0, 0, 1, 0.0380075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301099, 0, 1, 0, -2.52321, 0, 0, 1, 0.144471, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.301099, 0, 1, 0, -2.52321, 0, 0, 1, 0.144471, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.80074, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192175, 0, 1, 0, -1.06016, 0, 0, 1, -0.0138761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226353, 0, 1, 0, -0.270487, 0, 0, 1, 0.056513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182635, 0, 1, 0, -0.0793289, 0, 0, 1, -0.0687141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.80074, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192174, 0, 1, 0, -1.06016, 0, 0, 1, -0.0138756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226353, 0, 1, 0, -0.270487, 0, 0, 1, 0.056513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182635, 0, 1, 0, -0.0793289, 0, 0, 1, -0.0687141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192175, 0, 1, 0, -1.06016, 0, 0, 1, -0.0138756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192751, 0, 1, 0, -1.35044, 0, 0, 1, -0.00033041, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192174, 0, 1, 0, -1.06016, 0, 0, 1, -0.0138761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192745, 0, 1, 0, -1.35044, 0, 0, 1, -0.000331553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192745, 0, 1, 0, -1.31044, 0, 0, 1, -0.0146173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192751, 0, 1, 0, -1.31044, 0, 0, 1, -0.0146161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.308618, 0, 1, 0, -1.36091, 0, 0, 1, 0.0144821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.312132, 0, 1, 0, -1.41607, 0, 0, 1, 0.0130342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.312988, 0, 1, 0, -1.46994, 0, 0, 1, 0.0116194, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: root
        objectName: "ROOT"
        Node {
            id: joint_000
            objectName: "joint_000"
            Node {
                id: joint_002
                objectName: "joint_002"
                position: Qt.vector3d(0, 1.62106, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0309886, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.225105, -0.0740534)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(0, 0.0239724, 0.0726541)
                            Node {
                                id: joint_017
                                objectName: "joint_017"
                                position: Qt.vector3d(0.159016, -0.100383, -0.0186682)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0331584, -0.740581, 0.033943)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0341787, -0.789675, -0.0703886)
                                            Node {
                                                id: joint_021
                                                objectName: "joint_021"
                                                position: Qt.vector3d(-0.065577, -0.174719, 0.15931)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_l
                                    objectName: "thigh_l"
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.0331584, -0.740581, 0.033943)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0341787, -0.789675, -0.0703886)
                                            Node {
                                                id: joint_376
                                                objectName: "joint_376"
                                                position: Qt.vector3d(-0.043718, -0.191158, 0.125227)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0331586, -0.740581, 0.033943)
                                    }
                                    Node {
                                        id: joint_378
                                        objectName: "joint_378"
                                        position: Qt.vector3d(0.033735, -0.450298, 0.0203979)
                                        Node {
                                            id: joint_382
                                            objectName: "joint_382"
                                            position: Qt.vector3d(0, -0.0400038, 0.0142857)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_022
                                objectName: "joint_022"
                                position: Qt.vector3d(-0.159016, -0.100383, -0.0186682)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0331586, -0.740581, 0.0339436)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0341786, -0.789675, -0.0703891)
                                            Node {
                                                id: joint_026
                                                objectName: "joint_026"
                                                position: Qt.vector3d(0.065577, -0.174719, 0.15931)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_r
                                    objectName: "thigh_r"
                                    Node {
                                        id: knee_r
                                        objectName: "knee_r"
                                        position: Qt.vector3d(-0.0331586, -0.740581, 0.0339436)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0341786, -0.789675, -0.0703891)
                                            Node {
                                                id: joint_372
                                                objectName: "joint_372"
                                                position: Qt.vector3d(0.043718, -0.191158, 0.125227)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0331584, -0.740581, 0.0339436)
                                        Node {
                                            id: joint_384
                                            objectName: "joint_384"
                                            position: Qt.vector3d(-0.119958, 0.355904, -0.0269103)
                                        }
                                        Node {
                                            id: joint_385
                                            objectName: "joint_385"
                                            position: Qt.vector3d(-0.120814, 0.409775, -0.0254955)
                                        }
                                    }
                                    Node {
                                        id: joint_380
                                        objectName: "joint_380"
                                        position: Qt.vector3d(-0.0337287, -0.450299, 0.020399)
                                        Node {
                                            id: joint_381
                                            objectName: "joint_381"
                                            position: Qt.vector3d(0, -0.0400042, 0.0142857)
                                        }
                                    }
                                    Node {
                                        id: joint_383
                                        objectName: "joint_383"
                                        position: Qt.vector3d(-0.149602, -0.439835, 0.00558539)
                                    }
                                }
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(0.159633, -0.0417028, -0.172707)
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(0.167885, -0.17441, -0.184515)
                            }
                            Node {
                                id: joint_029
                                objectName: "joint_029"
                                position: Qt.vector3d(-0.159628, -0.0417034, -0.172707)
                            }
                            Node {
                                id: joint_030
                                objectName: "joint_030"
                                position: Qt.vector3d(-0.167887, -0.174409, -0.184515)
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0323432, 0.0749596)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.169636, 0.0205544)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(1.78571e-08, 0.17363, 0.0145118)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(5.35714e-08, 0.378337, -0.11999)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(1.78571e-08, 0.121882, 0.0103422)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(-1.07143e-07, 0.479388, 0.103968)
                                                Node {
                                                    id: joint_012
                                                    objectName: "joint_012"
                                                    position: Qt.vector3d(-1.07151e-06, -0.000184195, 0.124206)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0480187, 0.114034, 0.0595896)
                                                Node {
                                                    id: joint_014
                                                    objectName: "joint_014"
                                                    position: Qt.vector3d(-0.0139002, -9.15527e-05, 0.0641165)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0480186, 0.114032, 0.0595897)
                                                Node {
                                                    id: joint_016
                                                    objectName: "joint_016"
                                                    position: Qt.vector3d(0.0139003, -8.7738e-05, 0.0641165)
                                                }
                                            }
                                            Node {
                                                id: joint_132
                                                objectName: "joint_132"
                                                position: Qt.vector3d(0.0185724, 0.00391878, 0.139531)
                                            }
                                            Node {
                                                id: joint_133
                                                objectName: "joint_133"
                                                position: Qt.vector3d(-0.0185722, 0.00391878, 0.139531)
                                            }
                                            Node {
                                                id: joint_134
                                                objectName: "joint_134"
                                                position: Qt.vector3d(1.03571e-06, 0.00532041, 0.145408)
                                            }
                                            Node {
                                                id: joint_135
                                                objectName: "joint_135"
                                                position: Qt.vector3d(0.125741, 0.140439, 0.104276)
                                            }
                                            Node {
                                                id: joint_136
                                                objectName: "joint_136"
                                                position: Qt.vector3d(-0.125741, 0.140439, 0.104276)
                                            }
                                            Node {
                                                id: joint_137
                                                objectName: "joint_137"
                                                position: Qt.vector3d(0.0802806, 0.140262, 0.138959)
                                            }
                                            Node {
                                                id: joint_138
                                                objectName: "joint_138"
                                                position: Qt.vector3d(-0.0802799, 0.140262, 0.138959)
                                            }
                                            Node {
                                                id: joint_139
                                                objectName: "joint_139"
                                                position: Qt.vector3d(0.0337078, 0.123912, 0.146084)
                                            }
                                            Node {
                                                id: joint_140
                                                objectName: "joint_140"
                                                position: Qt.vector3d(-0.0337072, 0.123911, 0.146084)
                                            }
                                            Node {
                                                id: joint_141
                                                objectName: "joint_141"
                                                position: Qt.vector3d(1.07143e-07, 0.00140217, 0.129433)
                                            }
                                            Node {
                                                id: joint_142
                                                objectName: "joint_142"
                                                position: Qt.vector3d(1.07143e-07, 0.00965554, 0.130541)
                                            }
                                            Node {
                                                id: joint_143
                                                objectName: "joint_143"
                                                position: Qt.vector3d(-6.96429e-07, 0.0915053, -0.200807)
                                                Node {
                                                    id: joint_144
                                                    objectName: "joint_144"
                                                    position: Qt.vector3d(0.0224645, -0.062136, -0.0629095)
                                                    Node {
                                                        id: joint_145
                                                        objectName: "joint_145"
                                                        position: Qt.vector3d(0.00470107, -0.0911713, -0.0913663)
                                                        Node {
                                                            id: joint_146
                                                            objectName: "joint_146"
                                                            position: Qt.vector3d(0.00470216, -0.091174, -0.0913661)
                                                        }
                                                    }
                                                }
                                                Node {
                                                    id: joint_147
                                                    objectName: "joint_147"
                                                    position: Qt.vector3d(-0.0224642, -0.062136, -0.0629096)
                                                    Node {
                                                        id: joint_148
                                                        objectName: "joint_148"
                                                        position: Qt.vector3d(-0.00470116, -0.0911713, -0.0913663)
                                                        Node {
                                                            id: joint_149
                                                            objectName: "joint_149"
                                                            position: Qt.vector3d(-0.00470193, -0.0911734, -0.0913662)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_150
                                                objectName: "joint_150"
                                                position: Qt.vector3d(0.127096, 0.257078, 0.101812)
                                                Node {
                                                    id: joint_151
                                                    objectName: "joint_151"
                                                    position: Qt.vector3d(0.0241082, -0.126349, -0.0385974)
                                                    Node {
                                                        id: joint_152
                                                        objectName: "joint_152"
                                                        position: Qt.vector3d(0.010691, -0.117969, -0.0621409)
                                                        Node {
                                                            id: joint_153
                                                            objectName: "joint_153"
                                                            position: Qt.vector3d(0.0322131, -0.0620362, -0.107496)
                                                            Node {
                                                                id: joint_229
                                                                objectName: "joint_229"
                                                                position: Qt.vector3d(-0.0122244, -0.0545845, 0.0396697)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_230
                                                            objectName: "joint_230"
                                                            position: Qt.vector3d(-0.0590576, -0.175769, 0.197076)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_154
                                                        objectName: "joint_154"
                                                        position: Qt.vector3d(0.00841585, -0.00508608, -0.0576894)
                                                        Node {
                                                            id: joint_155
                                                            objectName: "joint_155"
                                                            position: Qt.vector3d(0.00540529, -0.0751653, -0.0619252)
                                                            Node {
                                                                id: joint_233
                                                                objectName: "joint_233"
                                                                position: Qt.vector3d(0.00571428, -0.014286, 0.0392856)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_234
                                                            objectName: "joint_234"
                                                            position: Qt.vector3d(-0.00990977, -0.212967, 0.11353)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_235
                                                        objectName: "joint_235"
                                                        position: Qt.vector3d(-0.0149231, -0.282634, 0.0867393)
                                                    }
                                                }
                                                Node {
                                                    id: joint_156
                                                    objectName: "joint_156"
                                                    position: Qt.vector3d(0.000932114, -0.111697, 0.029806)
                                                    Node {
                                                        id: joint_157
                                                        objectName: "joint_157"
                                                        position: Qt.vector3d(0.0128804, -0.096623, -0.0296019)
                                                        Node {
                                                            id: joint_158
                                                            objectName: "joint_158"
                                                            position: Qt.vector3d(-0.00138401, -0.078398, -0.0630798)
                                                            Node {
                                                                id: joint_226
                                                                objectName: "joint_226"
                                                                position: Qt.vector3d(0.000691984, -0.0143106, 0.0346025)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_227
                                                            objectName: "joint_227"
                                                            position: Qt.vector3d(0.00253738, -0.222128, 0.115646)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_228
                                                        objectName: "joint_228"
                                                        position: Qt.vector3d(-0.0350634, -0.359651, 0.080583)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_159
                                                objectName: "joint_159"
                                                position: Qt.vector3d(-0.0446364, 0.343331, 0.0994217)
                                                Node {
                                                    id: joint_160
                                                    objectName: "joint_160"
                                                    position: Qt.vector3d(-0.0122077, 0.0401508, -0.015542)
                                                    Node {
                                                        id: joint_161
                                                        objectName: "joint_161"
                                                        position: Qt.vector3d(0.0165592, 0.0155918, -0.0594332)
                                                        Node {
                                                            id: joint_245
                                                            objectName: "joint_245"
                                                            position: Qt.vector3d(-0.0261696, -0.0132811, 0.0374877)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_246
                                                        objectName: "joint_246"
                                                        position: Qt.vector3d(-0.0303586, -0.0285857, 0.108961)
                                                    }
                                                }
                                                Node {
                                                    id: joint_247
                                                    objectName: "joint_247"
                                                    position: Qt.vector3d(0.0332321, -0.109299, 0.0423091)
                                                }
                                            }
                                            Node {
                                                id: joint_162
                                                objectName: "joint_162"
                                                position: Qt.vector3d(-0.133528, 0.27835, 0.0360101)
                                                Node {
                                                    id: joint_163
                                                    objectName: "joint_163"
                                                    position: Qt.vector3d(-0.0416336, -0.0773452, -0.0416503)
                                                    Node {
                                                        id: joint_164
                                                        objectName: "joint_164"
                                                        position: Qt.vector3d(-0.0117824, -0.0931178, -0.0209303)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_165
                                                objectName: "joint_165"
                                                position: Qt.vector3d(-0.111606, 0.272906, 0.0941447)
                                                Node {
                                                    id: joint_166
                                                    objectName: "joint_166"
                                                    position: Qt.vector3d(-0.0354647, -0.0758286, -0.00416241)
                                                    Node {
                                                        id: joint_167
                                                        objectName: "joint_167"
                                                        position: Qt.vector3d(0.0203559, -0.0724476, 0.0385985)
                                                        Node {
                                                            id: joint_225
                                                            objectName: "joint_225"
                                                            position: Qt.vector3d(-0.0164203, -0.0362238, -0.00292437)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_168
                                                        objectName: "joint_168"
                                                        position: Qt.vector3d(-0.00264537, -0.068343, 0.00485839)
                                                        Node {
                                                            id: joint_224
                                                            objectName: "joint_224"
                                                            position: Qt.vector3d(-0.00830451, -0.0341721, -0.0024292)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_169
                                                        objectName: "joint_169"
                                                        position: Qt.vector3d(-0.0225031, -0.072391, -0.0349294)
                                                        Node {
                                                            id: joint_231
                                                            objectName: "joint_231"
                                                            position: Qt.vector3d(-0.00868024, -0.0315633, -0.00110266)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_232
                                                        objectName: "joint_232"
                                                        position: Qt.vector3d(0.0076227, -0.265271, -0.0139993)
                                                    }
                                                }
                                                Node {
                                                    id: joint_170
                                                    objectName: "joint_170"
                                                    position: Qt.vector3d(-0.0383873, -0.0242053, -0.061246)
                                                    Node {
                                                        id: joint_171
                                                        objectName: "joint_171"
                                                        position: Qt.vector3d(-0.0290149, -0.0804155, -0.0202906)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_172
                                                objectName: "joint_172"
                                                position: Qt.vector3d(0.0656955, 0.26885, 0.152309)
                                                Node {
                                                    id: joint_173
                                                    objectName: "joint_173"
                                                    position: Qt.vector3d(0.0199253, -0.0736465, 0.0105699)
                                                    Node {
                                                        id: joint_174
                                                        objectName: "joint_174"
                                                        position: Qt.vector3d(0.00415791, -0.0414249, 0.000291492)
                                                        Node {
                                                            id: joint_222
                                                            objectName: "joint_222"
                                                            position: Qt.vector3d(0.000111095, -0.018177, -0.000145742)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_223
                                                        objectName: "joint_223"
                                                        position: Qt.vector3d(-0.00762283, -0.117371, -0.000534381)
                                                    }
                                                }
                                                Node {
                                                    id: joint_175
                                                    objectName: "joint_175"
                                                    position: Qt.vector3d(0.0443653, -0.0768574, -0.0146711)
                                                    Node {
                                                        id: joint_176
                                                        objectName: "joint_176"
                                                        position: Qt.vector3d(-0.000536851, -0.0494619, 0.00119973)
                                                        Node {
                                                            id: joint_220
                                                            objectName: "joint_220"
                                                            position: Qt.vector3d(0.00251608, -0.0247312, -0.000599857)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_221
                                                        objectName: "joint_221"
                                                        position: Qt.vector3d(0.000984226, -0.140142, -0.0021995)
                                                    }
                                                }
                                                Node {
                                                    id: joint_177
                                                    objectName: "joint_177"
                                                    position: Qt.vector3d(0.00851196, -0.072646, 0.0254596)
                                                    Node {
                                                        id: joint_178
                                                        objectName: "joint_178"
                                                        position: Qt.vector3d(0.00403557, -0.0386135, 0.0014376)
                                                        Node {
                                                            id: joint_218
                                                            objectName: "joint_218"
                                                            position: Qt.vector3d(0.00297229, -0.0193067, -0.000718789)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_219
                                                        objectName: "joint_219"
                                                        position: Qt.vector3d(-0.00739853, -0.109404, -0.00263559)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_179
                                                objectName: "joint_179"
                                                position: Qt.vector3d(-0.0112153, 0.286125, 0.157638)
                                                Node {
                                                    id: joint_180
                                                    objectName: "joint_180"
                                                    position: Qt.vector3d(-0.0391624, -0.0998279, 0.0191322)
                                                    Node {
                                                        id: joint_181
                                                        objectName: "joint_181"
                                                        position: Qt.vector3d(0.0224938, -0.0595997, -0.00228608)
                                                        Node {
                                                            id: joint_216
                                                            objectName: "joint_216"
                                                            position: Qt.vector3d(-0.0181834, -0.0264233, 0.00766607)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_217
                                                        objectName: "joint_217"
                                                        position: Qt.vector3d(-0.0412386, -0.168865, 0.00419114)
                                                    }
                                                }
                                                Node {
                                                    id: joint_182
                                                    objectName: "joint_182"
                                                    position: Qt.vector3d(-0.00787957, -0.0967407, 0.0349652)
                                                    Node {
                                                        id: joint_183
                                                        objectName: "joint_183"
                                                        position: Qt.vector3d(0.0159095, -0.0325214, -0.000744726)
                                                        Node {
                                                            id: joint_214
                                                            objectName: "joint_214"
                                                            position: Qt.vector3d(-0.00795477, -0.0162604, 0.000372367)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_215
                                                        objectName: "joint_215"
                                                        position: Qt.vector3d(-0.0291675, -0.0921424, 0.0013653)
                                                    }
                                                }
                                                Node {
                                                    id: joint_184
                                                    objectName: "joint_184"
                                                    position: Qt.vector3d(0.049208, -0.0926857, 0.0299423)
                                                    Node {
                                                        id: joint_185
                                                        objectName: "joint_185"
                                                        position: Qt.vector3d(0.00762122, -0.0344598, 0.000697451)
                                                        Node {
                                                            id: joint_212
                                                            objectName: "joint_212"
                                                            position: Qt.vector3d(-0.00381061, -0.0172304, -0.000348738)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_213
                                                        objectName: "joint_213"
                                                        position: Qt.vector3d(-0.0139722, -0.0976377, -0.00127866)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_186
                                                objectName: "joint_186"
                                                position: Qt.vector3d(0.128113, 0.134756, 0.068311)
                                                Node {
                                                    id: joint_187
                                                    objectName: "joint_187"
                                                    position: Qt.vector3d(-0.00961368, -0.0800307, -0.00210191)
                                                    Node {
                                                        id: joint_188
                                                        objectName: "joint_188"
                                                        position: Qt.vector3d(-0.0195381, -0.0732809, 0.0151051)
                                                        Node {
                                                            id: joint_238
                                                            objectName: "joint_238"
                                                            position: Qt.vector3d(0.017112, -0.0273356, -0.0235589)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_189
                                                        objectName: "joint_189"
                                                        position: Qt.vector3d(-0.0255336, -0.0339426, 0.0406312)
                                                        Node {
                                                            id: joint_242
                                                            objectName: "joint_242"
                                                            position: Qt.vector3d(0.018199, -0.0354462, -0.00883506)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_243
                                                        objectName: "joint_243"
                                                        position: Qt.vector3d(0.0347835, -0.203743, -0.0268916)
                                                    }
                                                }
                                                Node {
                                                    id: joint_244
                                                    objectName: "joint_244"
                                                    position: Qt.vector3d(0.0304433, -0.333462, 0.00665605)
                                                }
                                            }
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(-0.130798, 0.134319, 0.0689731)
                                                Node {
                                                    id: joint_191
                                                    objectName: "joint_191"
                                                    position: Qt.vector3d(0.0122978, -0.0795947, -0.00276402)
                                                    Node {
                                                        id: joint_192
                                                        objectName: "joint_192"
                                                        position: Qt.vector3d(0.0229065, -0.0756171, 0.0122351)
                                                        Node {
                                                            id: joint_237
                                                            objectName: "joint_237"
                                                            position: Qt.vector3d(-0.0114533, -0.0378086, -0.00611753)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_193
                                                        objectName: "joint_193"
                                                        position: Qt.vector3d(0.0067117, -0.0382026, 0.0313646)
                                                        Node {
                                                            id: joint_236
                                                            objectName: "joint_236"
                                                            position: Qt.vector3d(-0.0230751, -0.0253045, -0.0180039)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_194
                                                        objectName: "joint_194"
                                                        position: Qt.vector3d(0.002979, -0.0478494, -0.0348192)
                                                        Node {
                                                            id: joint_239
                                                            objectName: "joint_239"
                                                            position: Qt.vector3d(-0.0141623, -0.0256315, -0.00378005)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_240
                                                        objectName: "joint_240"
                                                        position: Qt.vector3d(-0.035702, -0.193473, -0.0190695)
                                                    }
                                                }
                                                Node {
                                                    id: joint_241
                                                    objectName: "joint_241"
                                                    position: Qt.vector3d(-0.0371212, -0.319851, 0.00834324)
                                                }
                                            }
                                            Node {
                                                id: joint_248
                                                objectName: "joint_248"
                                                position: Qt.vector3d(-0.0612679, 0.0602913, -0.125922)
                                                Node {
                                                    id: joint_249
                                                    objectName: "joint_249"
                                                    position: Qt.vector3d(-0.0230405, -0.0879244, -0.0459773)
                                                    Node {
                                                        id: joint_250
                                                        objectName: "joint_250"
                                                        position: Qt.vector3d(-0.0144934, -0.0763512, -0.0490249)
                                                        Node {
                                                            id: joint_251
                                                            objectName: "joint_251"
                                                            position: Qt.vector3d(-0.00746317, -0.0391666, -0.0262534)
                                                            Node {
                                                                id: joint_252
                                                                objectName: "joint_252"
                                                                position: Qt.vector3d(-0.0088043, -0.0379595, -0.0283635)
                                                                Node {
                                                                    id: joint_253
                                                                    objectName: "joint_253"
                                                                    position: Qt.vector3d(-0.0106505, -0.0368102, -0.0305313)
                                                                    Node {
                                                                        id: joint_254
                                                                        objectName: "joint_254"
                                                                        position: Qt.vector3d(-0.0126879, -0.0358789, -0.0324726)
                                                                        Node {
                                                                            id: joint_255
                                                                            objectName: "joint_255"
                                                                            position: Qt.vector3d(-0.0146022, -0.0353268, -0.0339038)
                                                                            Node {
                                                                                id: joint_256
                                                                                objectName: "joint_256"
                                                                                position: Qt.vector3d(-0.0160797, -0.0353143, -0.0345406)
                                                                                Node {
                                                                                    id: joint_257
                                                                                    objectName: "joint_257"
                                                                                    position: Qt.vector3d(-0.0168062, -0.0360031, -0.0340991)
                                                                                    Node {
                                                                                        id: joint_258
                                                                                        objectName: "joint_258"
                                                                                        position: Qt.vector3d(-0.0164677, -0.0375524, -0.0322955)
                                                                                        Node {
                                                                                            id: joint_259
                                                                                            objectName: "joint_259"
                                                                                            position: Qt.vector3d(-0.0147503, -0.0401241, -0.0288457)
                                                                                            Node {
                                                                                                id: joint_260
                                                                                                objectName: "joint_260"
                                                                                                position: Qt.vector3d(-0.0113398, -0.0438772, -0.0234658)
                                                                                                Node {
                                                                                                    id: joint_261
                                                                                                    objectName: "joint_261"
                                                                                                    position: Qt.vector3d(-0.00592247, -0.0489746, -0.0158719)
                                                                                                    Node {
                                                                                                        id: joint_262
                                                                                                        objectName: "joint_262"
                                                                                                        position: Qt.vector3d(0.00181605, -0.055575, -0.00577974)
                                                                                                        Node {
                                                                                                            id: joint_263
                                                                                                            objectName: "joint_263"
                                                                                                            position: Qt.vector3d(0.0121895, -0.0638402, 0.00709418)
                                                                                                            Node {
                                                                                                                id: joint_264
                                                                                                                objectName: "joint_264"
                                                                                                                position: Qt.vector3d(0.0255121, -0.0739303, 0.0230342)
                                                                                                                Node {
                                                                                                                    id: joint_265
                                                                                                                    objectName: "joint_265"
                                                                                                                    position: Qt.vector3d(0.0420977, -0.0860066, 0.042324)
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_266
                                                objectName: "joint_266"
                                                position: Qt.vector3d(0.0612677, 0.0602913, -0.125922)
                                                Node {
                                                    id: joint_267
                                                    objectName: "joint_267"
                                                    position: Qt.vector3d(0.0230405, -0.0879244, -0.0459773)
                                                    Node {
                                                        id: joint_268
                                                        objectName: "joint_268"
                                                        position: Qt.vector3d(0.0144934, -0.0763512, -0.0490249)
                                                        Node {
                                                            id: joint_269
                                                            objectName: "joint_269"
                                                            position: Qt.vector3d(0.00746317, -0.0391666, -0.0262534)
                                                            Node {
                                                                id: joint_270
                                                                objectName: "joint_270"
                                                                position: Qt.vector3d(0.0088043, -0.0379595, -0.0283635)
                                                                Node {
                                                                    id: joint_271
                                                                    objectName: "joint_271"
                                                                    position: Qt.vector3d(0.0106505, -0.0368102, -0.0305313)
                                                                    Node {
                                                                        id: joint_272
                                                                        objectName: "joint_272"
                                                                        position: Qt.vector3d(0.0126879, -0.0358789, -0.0324726)
                                                                        Node {
                                                                            id: joint_273
                                                                            objectName: "joint_273"
                                                                            position: Qt.vector3d(0.0146022, -0.0353268, -0.0339038)
                                                                            Node {
                                                                                id: joint_274
                                                                                objectName: "joint_274"
                                                                                position: Qt.vector3d(0.0160797, -0.0353143, -0.0345406)
                                                                                Node {
                                                                                    id: joint_275
                                                                                    objectName: "joint_275"
                                                                                    position: Qt.vector3d(0.0168062, -0.0360031, -0.0340991)
                                                                                    Node {
                                                                                        id: joint_276
                                                                                        objectName: "joint_276"
                                                                                        position: Qt.vector3d(0.0164677, -0.0375524, -0.0322955)
                                                                                        Node {
                                                                                            id: joint_277
                                                                                            objectName: "joint_277"
                                                                                            position: Qt.vector3d(0.0147503, -0.0401241, -0.0288457)
                                                                                            Node {
                                                                                                id: joint_278
                                                                                                objectName: "joint_278"
                                                                                                position: Qt.vector3d(0.0113398, -0.0438772, -0.0234658)
                                                                                                Node {
                                                                                                    id: joint_279
                                                                                                    objectName: "joint_279"
                                                                                                    position: Qt.vector3d(0.00592247, -0.0489746, -0.0158719)
                                                                                                    Node {
                                                                                                        id: joint_280
                                                                                                        objectName: "joint_280"
                                                                                                        position: Qt.vector3d(-0.00181605, -0.055575, -0.00577974)
                                                                                                        Node {
                                                                                                            id: joint_281
                                                                                                            objectName: "joint_281"
                                                                                                            position: Qt.vector3d(-0.0121895, -0.0638402, 0.00709418)
                                                                                                            Node {
                                                                                                                id: joint_282
                                                                                                                objectName: "joint_282"
                                                                                                                position: Qt.vector3d(-0.0255121, -0.0739303, 0.0230342)
                                                                                                                Node {
                                                                                                                    id: joint_283
                                                                                                                    objectName: "joint_283"
                                                                                                                    position: Qt.vector3d(-0.0420977, -0.0860066, 0.042324)
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_041
                                        objectName: "joint_041"
                                        position: Qt.vector3d(0.0336931, 0.325156, -0.120703)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_043
                                                objectName: "joint_043"
                                                position: Qt.vector3d(0.154536, -0.0401802, 0.00354591)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_045
                                                        objectName: "joint_045"
                                                        position: Qt.vector3d(0.196575, -0.160909, -0.00925273)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.13105, -0.107273, -0.0087002)
                                                            Node {
                                                                id: joint_050
                                                                objectName: "joint_050"
                                                                position: Qt.vector3d(0.179365, -0.146843, 0.00400262)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.119577, -0.0978949, 0.00266841)
                                                                    Node {
                                                                        id: joint_055
                                                                        objectName: "joint_055"
                                                                        position: Qt.vector3d(0.0375583, -0.0662889, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00979008, -0.0186962, 0.0262936)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0355206, -0.0497763, 0.0408275)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0224472, -0.0298164, 0.0163469)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.109892, -0.0729738, 0.0357312)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0416403, -0.0387615, -0.00228239)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.028488, -0.0213109, -0.0015982)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.113507, -0.0723433, 0.00789673)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0405864, -0.0388756, -0.00216246)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.037159, -0.0239868, -0.00141843)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.103648, -0.071367, -0.0206837)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0402498, -0.0395449, 0.000630506)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0349149, -0.0210759, 0.000462736)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0862004, -0.0760479, -0.0442126)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0342988, -0.0338238, 0.00155528)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0198721, -0.0146085, 0.000590963)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_071
                                                                    objectName: "joint_071"
                                                                    position: Qt.vector3d(0.119577, -0.0978945, 0.00266814)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_051
                                                                objectName: "joint_051"
                                                                position: Qt.vector3d(0.0956615, -0.078316, 0.00213473)
                                                            }
                                                            Node {
                                                                id: joint_052
                                                                objectName: "joint_052"
                                                                position: Qt.vector3d(0.15545, -0.127263, 0.00346894)
                                                            }
                                                            Node {
                                                                id: joint_053
                                                                objectName: "joint_053"
                                                                position: Qt.vector3d(0.215238, -0.176211, 0.00480315)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_072
                                                            objectName: "joint_072"
                                                            position: Qt.vector3d(0.131047, -0.107274, -0.00869892)
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.13105, -0.107273, -0.00870023)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_046
                                                        objectName: "joint_046"
                                                        position: Qt.vector3d(0.0941226, -0.0770454, -0.00443034)
                                                    }
                                                    Node {
                                                        id: joint_047
                                                        objectName: "joint_047"
                                                        position: Qt.vector3d(0.16322, -0.133607, -0.00768273)
                                                    }
                                                    Node {
                                                        id: joint_048
                                                        objectName: "joint_048"
                                                        position: Qt.vector3d(0.232317, -0.190167, -0.0109351)
                                                    }
                                                    Node {
                                                        id: joint_284
                                                        objectName: "joint_284"
                                                        position: Qt.vector3d(0.0992582, -0.112656, -0.106664)
                                                        Node {
                                                            id: joint_285
                                                            objectName: "joint_285"
                                                            position: Qt.vector3d(0.0293755, -0.0771266, -0.022092)
                                                            Node {
                                                                id: joint_286
                                                                objectName: "joint_286"
                                                                position: Qt.vector3d(0.0203903, -0.0463987, -0.0191363)
                                                                Node {
                                                                    id: joint_287
                                                                    objectName: "joint_287"
                                                                    position: Qt.vector3d(0.0235034, -0.0418264, -0.0177385)
                                                                    Node {
                                                                        id: joint_288
                                                                        objectName: "joint_288"
                                                                        position: Qt.vector3d(0.0253333, -0.0391358, -0.0176856)
                                                                        Node {
                                                                            id: joint_289
                                                                            objectName: "joint_289"
                                                                            position: Qt.vector3d(0.0260477, -0.0380778, -0.0187642)
                                                                            Node {
                                                                                id: joint_290
                                                                                objectName: "joint_290"
                                                                                position: Qt.vector3d(0.0258141, -0.0384046, -0.020761)
                                                                                Node {
                                                                                    id: joint_291
                                                                                    objectName: "joint_291"
                                                                                    position: Qt.vector3d(0.0248002, -0.0398689, -0.023463)
                                                                                    Node {
                                                                                        id: joint_292
                                                                                        objectName: "joint_292"
                                                                                        position: Qt.vector3d(0.0231736, -0.0422226, -0.0266569)
                                                                                        Node {
                                                                                            id: joint_293
                                                                                            objectName: "joint_293"
                                                                                            position: Qt.vector3d(0.0211018, -0.0452181, -0.0301294)
                                                                                            Node {
                                                                                                id: joint_294
                                                                                                objectName: "joint_294"
                                                                                                position: Qt.vector3d(0.0187524, -0.0486071, -0.0336673)
                                                                                                Node {
                                                                                                    id: joint_295
                                                                                                    objectName: "joint_295"
                                                                                                    position: Qt.vector3d(0.016293, -0.0521421, -0.0370574)
                                                                                                    Node {
                                                                                                        id: joint_296
                                                                                                        objectName: "joint_296"
                                                                                                        position: Qt.vector3d(0.0138913, -0.0555752, -0.0400864)
                                                                                                        Node {
                                                                                                            id: joint_297
                                                                                                            objectName: "joint_297"
                                                                                                            position: Qt.vector3d(0.0117146, -0.0586587, -0.0425413)
                                                                                                            Node {
                                                                                                                id: joint_298
                                                                                                                objectName: "joint_298"
                                                                                                                position: Qt.vector3d(0.00993081, -0.0611447, -0.0442087)
                                                                                                                Node {
                                                                                                                    id: joint_299
                                                                                                                    objectName: "joint_299"
                                                                                                                    position: Qt.vector3d(0.00870725, -0.0627853, -0.0448753)
                                                                                                                    Node {
                                                                                                                        id: joint_300
                                                                                                                        objectName: "joint_300"
                                                                                                                        position: Qt.vector3d(0.00821175, -0.0633324, -0.0443279)
                                                                                                                        Node {
                                                                                                                            id: joint_301
                                                                                                                            objectName: "joint_301"
                                                                                                                            position: Qt.vector3d(0.00861168, -0.0625388, -0.0423535)
                                                                                                                            Node {
                                                                                                                                id: joint_302
                                                                                                                                objectName: "joint_302"
                                                                                                                                position: Qt.vector3d(0.0100748, -0.0601559, -0.0387387)
                                                                                                                                Node {
                                                                                                                                    id: joint_303
                                                                                                                                    objectName: "joint_303"
                                                                                                                                    position: Qt.vector3d(0.0127686, -0.0559367, -0.0332702)
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                        Node {
                                                                                                                            id: joint_304
                                                                                                                            objectName: "joint_304"
                                                                                                                            position: Qt.vector3d(0.0742369, -0.0103614, -0.0930245)
                                                                                                                            Node {
                                                                                                                                id: joint_305
                                                                                                                                objectName: "joint_305"
                                                                                                                                position: Qt.vector3d(0.02698, -0.0902628, -0.0848789)
                                                                                                                                Node {
                                                                                                                                    id: joint_306
                                                                                                                                    objectName: "joint_306"
                                                                                                                                    position: Qt.vector3d(0.0283993, -0.09203, -0.0825383)
                                                                                                                                    Node {
                                                                                                                                        id: joint_307
                                                                                                                                        objectName: "joint_307"
                                                                                                                                        position: Qt.vector3d(0.0296907, -0.0942877, -0.0794333)
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_368
                                                            objectName: "joint_368"
                                                            position: Qt.vector3d(0.0136113, 0.0981249, 0.0433783)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_074
                                        objectName: "joint_074"
                                        position: Qt.vector3d(-0.0336935, 0.325156, -0.120703)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_076
                                                objectName: "joint_076"
                                                position: Qt.vector3d(-0.154536, -0.0401802, 0.00354632)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_078
                                                        objectName: "joint_078"
                                                        position: Qt.vector3d(-0.196575, -0.160909, -0.00611563)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.13105, -0.107273, -0.0118365)
                                                            Node {
                                                                id: joint_083
                                                                objectName: "joint_083"
                                                                position: Qt.vector3d(-0.179365, -0.146843, 0.00400307)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.119577, -0.0978949, 0.00266871)
                                                                    Node {
                                                                        id: joint_088
                                                                        objectName: "joint_088"
                                                                        position: Qt.vector3d(-0.0375583, -0.0662891, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00979001, -0.0186965, 0.0262936)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0355205, -0.0497761, 0.0408276)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0224472, -0.0298165, 0.0163469)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.109892, -0.0729739, 0.0357315)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0416402, -0.0387618, -0.0022823)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.028488, -0.0213108, -0.00159814)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.113507, -0.0723434, 0.00789699)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0405865, -0.0388757, -0.00216235)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0371589, -0.0239865, -0.00141834)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.103648, -0.071367, -0.0206834)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0402498, -0.0395449, 0.0006306)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0349149, -0.0210758, 0.000462839)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0862005, -0.076048, -0.0442124)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0342988, -0.033824, 0.00155532)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0198723, -0.0146082, 0.000591031)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_104
                                                                    objectName: "joint_104"
                                                                    position: Qt.vector3d(-0.119577, -0.0978945, 0.00266885)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_084
                                                                objectName: "joint_084"
                                                                position: Qt.vector3d(-0.0956615, -0.078316, 0.00213497)
                                                            }
                                                            Node {
                                                                id: joint_085
                                                                objectName: "joint_085"
                                                                position: Qt.vector3d(-0.15545, -0.127263, 0.00346933)
                                                            }
                                                            Node {
                                                                id: joint_086
                                                                objectName: "joint_086"
                                                                position: Qt.vector3d(-0.215238, -0.176211, 0.00480369)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_105
                                                            objectName: "joint_105"
                                                            position: Qt.vector3d(-0.13105, -0.107274, -0.0118366)
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.13105, -0.107273, -0.0118365)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_079
                                                        objectName: "joint_079"
                                                        position: Qt.vector3d(-0.09386, -0.0768307, -0.00292008)
                                                    }
                                                    Node {
                                                        id: joint_080
                                                        objectName: "joint_080"
                                                        position: Qt.vector3d(-0.163045, -0.133463, -0.00507248)
                                                    }
                                                    Node {
                                                        id: joint_081
                                                        objectName: "joint_081"
                                                        position: Qt.vector3d(-0.23223, -0.190096, -0.00722489)
                                                    }
                                                    Node {
                                                        id: joint_308
                                                        objectName: "joint_308"
                                                        position: Qt.vector3d(-0.0992579, -0.112657, -0.106665)
                                                        Node {
                                                            id: joint_309
                                                            objectName: "joint_309"
                                                            position: Qt.vector3d(-0.0293755, -0.0771261, -0.0220919)
                                                            Node {
                                                                id: joint_310
                                                                objectName: "joint_310"
                                                                position: Qt.vector3d(-0.0203903, -0.0463987, -0.0191363)
                                                                Node {
                                                                    id: joint_311
                                                                    objectName: "joint_311"
                                                                    position: Qt.vector3d(-0.0235034, -0.0418264, -0.0177385)
                                                                    Node {
                                                                        id: joint_312
                                                                        objectName: "joint_312"
                                                                        position: Qt.vector3d(-0.0253333, -0.0391358, -0.0176856)
                                                                        Node {
                                                                            id: joint_313
                                                                            objectName: "joint_313"
                                                                            position: Qt.vector3d(-0.0260477, -0.0380778, -0.0187642)
                                                                            Node {
                                                                                id: joint_314
                                                                                objectName: "joint_314"
                                                                                position: Qt.vector3d(-0.0258141, -0.0384046, -0.020761)
                                                                                Node {
                                                                                    id: joint_315
                                                                                    objectName: "joint_315"
                                                                                    position: Qt.vector3d(-0.0248002, -0.0398689, -0.023463)
                                                                                    Node {
                                                                                        id: joint_316
                                                                                        objectName: "joint_316"
                                                                                        position: Qt.vector3d(-0.0231736, -0.0422226, -0.0266569)
                                                                                        Node {
                                                                                            id: joint_317
                                                                                            objectName: "joint_317"
                                                                                            position: Qt.vector3d(-0.0211018, -0.0452181, -0.0301294)
                                                                                            Node {
                                                                                                id: joint_318
                                                                                                objectName: "joint_318"
                                                                                                position: Qt.vector3d(-0.0187524, -0.0486071, -0.0336673)
                                                                                                Node {
                                                                                                    id: joint_319
                                                                                                    objectName: "joint_319"
                                                                                                    position: Qt.vector3d(-0.016293, -0.0521421, -0.0370574)
                                                                                                    Node {
                                                                                                        id: joint_320
                                                                                                        objectName: "joint_320"
                                                                                                        position: Qt.vector3d(-0.0138913, -0.0555752, -0.0400864)
                                                                                                        Node {
                                                                                                            id: joint_321
                                                                                                            objectName: "joint_321"
                                                                                                            position: Qt.vector3d(-0.0117146, -0.0586587, -0.0425413)
                                                                                                            Node {
                                                                                                                id: joint_322
                                                                                                                objectName: "joint_322"
                                                                                                                position: Qt.vector3d(-0.00993081, -0.0611447, -0.0442087)
                                                                                                                Node {
                                                                                                                    id: joint_323
                                                                                                                    objectName: "joint_323"
                                                                                                                    position: Qt.vector3d(-0.00870725, -0.0627853, -0.0448753)
                                                                                                                    Node {
                                                                                                                        id: joint_324
                                                                                                                        objectName: "joint_324"
                                                                                                                        position: Qt.vector3d(-0.00821175, -0.0633324, -0.0443279)
                                                                                                                        Node {
                                                                                                                            id: joint_325
                                                                                                                            objectName: "joint_325"
                                                                                                                            position: Qt.vector3d(-0.00861168, -0.0625388, -0.0423535)
                                                                                                                            Node {
                                                                                                                                id: joint_326
                                                                                                                                objectName: "joint_326"
                                                                                                                                position: Qt.vector3d(-0.0100748, -0.0601559, -0.0387387)
                                                                                                                                Node {
                                                                                                                                    id: joint_327
                                                                                                                                    objectName: "joint_327"
                                                                                                                                    position: Qt.vector3d(-0.0127686, -0.0559367, -0.0332702)
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                        Node {
                                                                                                                            id: joint_328
                                                                                                                            objectName: "joint_328"
                                                                                                                            position: Qt.vector3d(-0.0742372, -0.0103629, -0.0930249)
                                                                                                                            Node {
                                                                                                                                id: joint_329
                                                                                                                                objectName: "joint_329"
                                                                                                                                position: Qt.vector3d(-0.0269801, -0.0902617, -0.0848787)
                                                                                                                                Node {
                                                                                                                                    id: joint_330
                                                                                                                                    objectName: "joint_330"
                                                                                                                                    position: Qt.vector3d(-0.0283991, -0.09203, -0.0825385)
                                                                                                                                    Node {
                                                                                                                                        id: joint_331
                                                                                                                                        objectName: "joint_331"
                                                                                                                                        position: Qt.vector3d(-0.0296911, -0.0942881, -0.0794333)
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_367
                                                            objectName: "joint_367"
                                                            position: Qt.vector3d(-0.0136113, 0.0981255, 0.0433783)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_107
                                        objectName: "joint_107"
                                        position: Qt.vector3d(-5.35714e-08, 0.076181, 0.114342)
                                        Node {
                                            id: joint_108
                                            objectName: "joint_108"
                                            position: Qt.vector3d(1.78571e-08, -0.0343137, -0.00113148)
                                        }
                                    }
                                    Node {
                                        id: joint_109
                                        objectName: "joint_109"
                                        position: Qt.vector3d(0.0802966, 0.343553, -0.0217239)
                                    }
                                    Node {
                                        id: joint_110
                                        objectName: "joint_110"
                                        position: Qt.vector3d(0.108056, 0.39112, -0.125115)
                                    }
                                    Node {
                                        id: joint_111
                                        objectName: "joint_111"
                                        position: Qt.vector3d(-0.0802966, 0.343553, -0.0217237)
                                    }
                                    Node {
                                        id: joint_112
                                        objectName: "joint_112"
                                        position: Qt.vector3d(-0.108057, 0.391122, -0.125115)
                                    }
                                    Node {
                                        id: joint_113
                                        objectName: "joint_113"
                                        position: Qt.vector3d(-1.42857e-07, 0.391031, -0.192588)
                                    }
                                    Node {
                                        id: joint_114
                                        objectName: "joint_114"
                                        position: Qt.vector3d(0.156651, 0.30742, -0.0302861)
                                        Node {
                                            id: joint_115
                                            objectName: "joint_115"
                                            position: Qt.vector3d(0.0181827, -0.0704689, 0.0114199)
                                            Node {
                                                id: joint_116
                                                objectName: "joint_116"
                                                position: Qt.vector3d(0.0181827, -0.0704694, 0.0114199)
                                                Node {
                                                    id: joint_117
                                                    objectName: "joint_117"
                                                    position: Qt.vector3d(0.00876623, -0.0607992, 0.00150207)
                                                    Node {
                                                        id: joint_118
                                                        objectName: "joint_118"
                                                        position: Qt.vector3d(0.00876624, -0.0607997, 0.00150207)
                                                        Node {
                                                            id: joint_119
                                                            objectName: "joint_119"
                                                            position: Qt.vector3d(0.0055651, -0.0550676, 0.000319523)
                                                            Node {
                                                                id: joint_120
                                                                objectName: "joint_120"
                                                                position: Qt.vector3d(0.0055651, -0.0550672, 0.00031953)
                                                                Node {
                                                                    id: joint_121
                                                                    objectName: "joint_121"
                                                                    position: Qt.vector3d(0.0036766, -0.0507657, -4.07249e-05)
                                                                    Node {
                                                                        id: joint_122
                                                                        objectName: "joint_122"
                                                                        position: Qt.vector3d(0.00367665, -0.0507657, -4.07185e-05)
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_123
                                        objectName: "joint_123"
                                        position: Qt.vector3d(-0.156651, 0.30742, -0.0302865)
                                        Node {
                                            id: joint_124
                                            objectName: "joint_124"
                                            position: Qt.vector3d(-0.0181827, -0.0704689, 0.0114197)
                                            Node {
                                                id: joint_125
                                                objectName: "joint_125"
                                                position: Qt.vector3d(-0.0181827, -0.0704694, 0.0114197)
                                                Node {
                                                    id: joint_126
                                                    objectName: "joint_126"
                                                    position: Qt.vector3d(-0.0087665, -0.0607992, 0.00150234)
                                                    Node {
                                                        id: joint_127
                                                        objectName: "joint_127"
                                                        position: Qt.vector3d(-0.0087665, -0.0607997, 0.00150234)
                                                        Node {
                                                            id: joint_128
                                                            objectName: "joint_128"
                                                            position: Qt.vector3d(-0.00556513, -0.0550672, 0.000319417)
                                                            Node {
                                                                id: joint_129
                                                                objectName: "joint_129"
                                                                position: Qt.vector3d(-0.00556513, -0.0550671, 0.000319419)
                                                                Node {
                                                                    id: joint_130
                                                                    objectName: "joint_130"
                                                                    position: Qt.vector3d(-0.00367658, -0.0507657, -4.0644e-05)
                                                                    Node {
                                                                        id: joint_131
                                                                        objectName: "joint_131"
                                                                        position: Qt.vector3d(-0.0036766, -0.0507656, -4.06397e-05)
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_201
                                        objectName: "joint_201"
                                        position: Qt.vector3d(-3.57143e-08, 0.106116, -0.0723919)
                                        Node {
                                            id: joint_202
                                            objectName: "joint_202"
                                            position: Qt.vector3d(0.0853276, 0.0793201, 0.080529)
                                        }
                                        Node {
                                            id: joint_205
                                            objectName: "joint_205"
                                            position: Qt.vector3d(0.0888048, -0.0650014, 0.0673942)
                                            Node {
                                                id: joint_206
                                                objectName: "joint_206"
                                                position: Qt.vector3d(0.012444, 0.0100403, 0.12843)
                                            }
                                        }
                                        Node {
                                            id: joint_207
                                            objectName: "joint_207"
                                            position: Qt.vector3d(-0.0853276, 0.0793201, 0.080529)
                                        }
                                        Node {
                                            id: joint_210
                                            objectName: "joint_210"
                                            position: Qt.vector3d(-0.0888048, -0.0650014, 0.0673942)
                                            Node {
                                                id: joint_211
                                                objectName: "joint_211"
                                                position: Qt.vector3d(-0.012444, 0.0100403, 0.12843)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_203
                                        objectName: "joint_203"
                                        position: Qt.vector3d(0.107136, 0.184824, 0.11578)
                                        Node {
                                            id: joint_204
                                            objectName: "joint_204"
                                            position: Qt.vector3d(-0.00625541, -0.133657, 0.00854164)
                                        }
                                    }
                                    Node {
                                        id: joint_208
                                        objectName: "joint_208"
                                        position: Qt.vector3d(-0.107136, 0.184824, 0.11578)
                                        Node {
                                            id: joint_209
                                            objectName: "joint_209"
                                            position: Qt.vector3d(0.00625537, -0.133657, 0.00854164)
                                        }
                                    }
                                    Node {
                                        id: joint_332
                                        objectName: "joint_332"
                                        position: Qt.vector3d(-0.195389, 0.164425, -0.0611009)
                                        Node {
                                            id: joint_339
                                            objectName: "joint_339"
                                            position: Qt.vector3d(-0.00642189, -0.0570221, -0.00321977)
                                            Node {
                                                id: joint_346
                                                objectName: "joint_346"
                                                position: Qt.vector3d(-0.00642187, -0.0570216, -0.00321974)
                                                Node {
                                                    id: joint_353
                                                    objectName: "joint_353"
                                                    position: Qt.vector3d(-0.00642186, -0.0570218, -0.00321976)
                                                    Node {
                                                        id: joint_360
                                                        objectName: "joint_360"
                                                        position: Qt.vector3d(-0.00642186, -0.0570216, -0.00321975)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_333
                                        objectName: "joint_333"
                                        position: Qt.vector3d(-0.172854, 0.159097, -0.183385)
                                        Node {
                                            id: joint_340
                                            objectName: "joint_340"
                                            position: Qt.vector3d(-0.00332856, -0.0523943, -0.00654272)
                                            Node {
                                                id: joint_347
                                                objectName: "joint_347"
                                                position: Qt.vector3d(-0.00332856, -0.0523938, -0.00654267)
                                                Node {
                                                    id: joint_354
                                                    objectName: "joint_354"
                                                    position: Qt.vector3d(-0.00332856, -0.0523935, -0.00654265)
                                                    Node {
                                                        id: joint_361
                                                        objectName: "joint_361"
                                                        position: Qt.vector3d(-0.00332854, -0.0523941, -0.0065427)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_334
                                        objectName: "joint_334"
                                        position: Qt.vector3d(-0.105219, 0.165478, -0.229509)
                                        Node {
                                            id: joint_341
                                            objectName: "joint_341"
                                            position: Qt.vector3d(-0.00124397, -0.0534981, -0.004866)
                                            Node {
                                                id: joint_348
                                                objectName: "joint_348"
                                                position: Qt.vector3d(-0.00124397, -0.0534979, -0.00486599)
                                                Node {
                                                    id: joint_355
                                                    objectName: "joint_355"
                                                    position: Qt.vector3d(-0.00124399, -0.053498, -0.00486599)
                                                    Node {
                                                        id: joint_362
                                                        objectName: "joint_362"
                                                        position: Qt.vector3d(-0.00124397, -0.053498, -0.004866)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_335
                                        objectName: "joint_335"
                                        position: Qt.vector3d(-3.57143e-08, 0.171956, -0.232376)
                                        Node {
                                            id: joint_342
                                            objectName: "joint_342"
                                            position: Qt.vector3d(0, -0.0560739, -0.00240903)
                                            Node {
                                                id: joint_349
                                                objectName: "joint_349"
                                                position: Qt.vector3d(0, -0.0560733, -0.00240902)
                                                Node {
                                                    id: joint_356
                                                    objectName: "joint_356"
                                                    position: Qt.vector3d(0, -0.0560737, -0.00240903)
                                                    Node {
                                                        id: joint_363
                                                        objectName: "joint_363"
                                                        position: Qt.vector3d(0, -0.0560731, -0.002409)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_336
                                        objectName: "joint_336"
                                        position: Qt.vector3d(0.105219, 0.165478, -0.229509)
                                        Node {
                                            id: joint_343
                                            objectName: "joint_343"
                                            position: Qt.vector3d(0.00124396, -0.0534981, -0.004866)
                                            Node {
                                                id: joint_350
                                                objectName: "joint_350"
                                                position: Qt.vector3d(0.001244, -0.0534979, -0.00486599)
                                                Node {
                                                    id: joint_357
                                                    objectName: "joint_357"
                                                    position: Qt.vector3d(0.00124398, -0.053498, -0.00486599)
                                                    Node {
                                                        id: joint_364
                                                        objectName: "joint_364"
                                                        position: Qt.vector3d(0.00124397, -0.053498, -0.004866)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_337
                                        objectName: "joint_337"
                                        position: Qt.vector3d(0.172854, 0.159097, -0.183385)
                                        Node {
                                            id: joint_344
                                            objectName: "joint_344"
                                            position: Qt.vector3d(0.00332854, -0.0523943, -0.0065427)
                                            Node {
                                                id: joint_351
                                                objectName: "joint_351"
                                                position: Qt.vector3d(0.00332858, -0.0523938, -0.00654267)
                                                Node {
                                                    id: joint_358
                                                    objectName: "joint_358"
                                                    position: Qt.vector3d(0.00332854, -0.0523935, -0.00654265)
                                                    Node {
                                                        id: joint_365
                                                        objectName: "joint_365"
                                                        position: Qt.vector3d(0.00332856, -0.0523941, -0.0065427)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_338
                                        objectName: "joint_338"
                                        position: Qt.vector3d(0.195389, 0.164425, -0.0611009)
                                        Node {
                                            id: joint_345
                                            objectName: "joint_345"
                                            position: Qt.vector3d(0.00642189, -0.0570221, -0.00321977)
                                            Node {
                                                id: joint_352
                                                objectName: "joint_352"
                                                position: Qt.vector3d(0.00642187, -0.0570216, -0.00321974)
                                                Node {
                                                    id: joint_359
                                                    objectName: "joint_359"
                                                    position: Qt.vector3d(0.00642186, -0.0570218, -0.00321976)
                                                    Node {
                                                        id: joint_366
                                                        objectName: "joint_366"
                                                        position: Qt.vector3d(0.00642186, -0.0570216, -0.00321975)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_035
                                    objectName: "joint_035"
                                    position: Qt.vector3d(0.0801578, 0.102821, 0.111306)
                                    Node {
                                        id: joint_036
                                        objectName: "joint_036"
                                        position: Qt.vector3d(0.00146657, -0.0954937, 0.0031356)
                                    }
                                }
                                Node {
                                    id: joint_037
                                    objectName: "joint_037"
                                    position: Qt.vector3d(-0.0801579, 0.102822, 0.111306)
                                    Node {
                                        id: joint_038
                                        objectName: "joint_038"
                                        position: Qt.vector3d(-0.0014669, -0.0954939, 0.00313555)
                                    }
                                }
                                Node {
                                    id: joint_039
                                    objectName: "joint_039"
                                    position: Qt.vector3d(-0.0057817, 0.0574574, -0.160413)
                                    Node {
                                        id: joint_040
                                        objectName: "joint_040"
                                        position: Qt.vector3d(0.128676, -0.0124829, -0.00306626)
                                    }
                                }
                            }
                            Node {
                                id: joint_031
                                objectName: "joint_031"
                                position: Qt.vector3d(-5.35714e-08, 0.135889, -0.132563)
                                Node {
                                    id: joint_032
                                    objectName: "joint_032"
                                    position: Qt.vector3d(1.42857e-07, -0.105703, -0.0714396)
                                    Node {
                                        id: joint_033
                                        objectName: "joint_033"
                                        position: Qt.vector3d(-1.60714e-07, -0.109182, -0.0612487)
                                        Node {
                                            id: joint_034
                                            objectName: "joint_034"
                                            position: Qt.vector3d(5.35714e-08, -0.126037, -0.0169756)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: joint_195
                objectName: "joint_195"
                position: Qt.vector3d(-0.226353, 0, -0.056513)
                Node {
                    id: joint_196
                    objectName: "joint_196"
                    position: Qt.vector3d(0, 0.270487, 0)
                    Node {
                        id: joint_197
                        objectName: "joint_197"
                        position: Qt.vector3d(0.065577, -0.174719, 0.15931)
                    }
                }
            }
            Node {
                id: joint_198
                objectName: "joint_198"
                position: Qt.vector3d(0.226353, 0, -0.056513)
                Node {
                    id: joint_199
                    objectName: "joint_199"
                    position: Qt.vector3d(0, 0.270487, 0)
                    Node {
                        id: joint_200
                        objectName: "joint_200"
                        position: Qt.vector3d(-0.065577, -0.174719, 0.15931)
                    }
                }
            }
        }
        Node {
            id: joint_001
            objectName: "joint_001"
        }
        Model {
            id: part_0
            objectName: "part_0"
            source: "meshes/part_0_mesh.mesh"
            skin: skin533
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget394,
                happy_eyes_morphtarget395,
                focus_eyes_morphtarget396,
                talk_open_morphtarget397,
                laugh_morphtarget398,
                smile_morphtarget,
                talk_wide_morphtarget,
                talk_round_morphtarget
            ]
        }
        Model {
            id: part_1
            objectName: "part_1"
            source: "meshes/part_1_mesh.mesh"
            skin: skin533
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget,
                laugh_morphtarget,
                smile_morphtarget411,
                talk_wide_morphtarget412,
                talk_round_morphtarget413
            ]
        }
        Model {
            id: cutout_2
            objectName: "cutout_2"
            source: "meshes/cutout_2_mesh.mesh"
            skin: skin533
            materials: [
                cutout_2_material
            ]
            morphTargets: [
                blink_morphtarget418,
                happy_eyes_morphtarget419,
                focus_eyes_morphtarget420,
                talk_open_morphtarget421,
                laugh_morphtarget422,
                smile_morphtarget423,
                talk_wide_morphtarget424,
                talk_round_morphtarget425
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin533
            materials: [
                part_3_material
            ]
            morphTargets: [
                blink_morphtarget430,
                happy_eyes_morphtarget431,
                focus_eyes_morphtarget432,
                talk_open_morphtarget433,
                laugh_morphtarget434,
                smile_morphtarget435,
                talk_wide_morphtarget436,
                talk_round_morphtarget437
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin533
            materials: [
                part_4_material
            ]
            morphTargets: [
                blink_morphtarget442,
                happy_eyes_morphtarget443,
                focus_eyes_morphtarget444,
                talk_open_morphtarget445,
                laugh_morphtarget446,
                smile_morphtarget447,
                talk_wide_morphtarget448,
                talk_round_morphtarget449
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin533
            materials: [
                part_5_material
            ]
        }
        Model {
            id: blend_6
            objectName: "blend_6"
            source: "meshes/blend_6_mesh.mesh"
            skin: skin533
            materials: [
                blend_6_material
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin533
            materials: [
                part_7_material
            ]
            morphTargets: [
                blink_morphtarget462,
                happy_eyes_morphtarget463,
                focus_eyes_morphtarget464,
                talk_open_morphtarget465,
                laugh_morphtarget466,
                smile_morphtarget467,
                talk_wide_morphtarget468,
                talk_round_morphtarget469
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin533
            materials: [
                part_8_material
            ]
            morphTargets: [
                blink_morphtarget474,
                happy_eyes_morphtarget475,
                focus_eyes_morphtarget476,
                talk_open_morphtarget477,
                laugh_morphtarget478,
                smile_morphtarget479,
                talk_wide_morphtarget480,
                talk_round_morphtarget481
            ]
        }
        Model {
            id: blend_9
            objectName: "blend_9"
            source: "meshes/blend_9_mesh.mesh"
            skin: skin533
            materials: [
                blend_9_material
            ]
            morphTargets: [
                blink_morphtarget486,
                happy_eyes_morphtarget487,
                focus_eyes_morphtarget488,
                talk_open_morphtarget489,
                laugh_morphtarget490,
                smile_morphtarget491,
                talk_wide_morphtarget492,
                talk_round_morphtarget493
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin533
            materials: [
                part_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin533
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin533
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin533
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin533
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin533
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin533
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin533
            materials: [
                part_17_material
            ]
        }
    }

    // Animations:
}
