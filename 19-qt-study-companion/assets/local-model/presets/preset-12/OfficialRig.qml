// Generated locally from the supplied PMX. See the source model's notices.
import QtQuick
import QtQuick3D

Node {
    id: node

    Texture { id: skinRamp; source: "ramps/skin.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hairRamp; source: "ramps/hair.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: clothRamp; source: "ramps/cloth.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hair2Ramp; source: "ramps/hair2.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere0Texture; source: "layers/sphere_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere1Texture; source: "layers/sphere_01.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere2Texture; source: "layers/sphere_02.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere3Texture; source: "layers/sphere_03.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail0Texture; source: "layers/detail_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

    readonly property var rigHairChains: [[joint_090, joint_091], [joint_080, joint_081]]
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
    property alias rig_shoulder_helper_l: shoulder_helper_l
    property alias rig_shoulder_helper_r: shoulder_helper_r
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
    property alias rig_ankle_helper_l: ankle_helper_l
    property alias rig_ankle_helper_r: ankle_helper_r
    property real morph_blink: 0
    property real morph_happy_eyes: 0
    property real morph_focus_eyes: 0
    property real morph_talk_open: 0
    property real morph_laugh: 0
    property real morph_smile: 0
    property real morph_talk_wide: 0
    property real morph_talk_round: 0
    property real avatarCenter: 1.399633
    property real avatarHeight: 3.113556
    property real avatarWidth: 1.550000

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData479: "maps/textureData479.png"
    property url textureData489: "maps/textureData489.png"
    property url textureData511: "maps/textureData511.png"
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData479
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData489
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData511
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
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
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
        id: talk_open_morphtarget390
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget391
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget392
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget393
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget394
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
        id: blink_morphtarget399
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget400
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget401
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget402
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget403
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget404
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget405
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget406
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget411
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget412
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget413
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget414
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget415
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget416
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget417
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget418
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_4_material
        objectName: "part_4"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: blend_5_material
        objectName: "blend_5"
        baseColor: "#59ffffff"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_6_material
        objectName: "blend_6"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget431
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget432
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget433
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget434
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget435
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget436
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget437
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget438
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_7_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget443
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget444
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget445
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget446
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget447
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget448
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget449
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget450
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_8_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget455
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget456
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget457
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget458
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget459
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget460
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget461
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget462
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_9_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget467
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget468
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget469
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget470
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget471
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget472
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget473
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget474
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_10_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.105, 1.085, 1.120)
        shadowFloor: 0.780
        specularAmount: 0.099
        rimAmount: 0.068
        colorContrast: 1.092
        colorSaturation: 1.175
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.919, 0.950, 1.000)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.950, 0.948)
        shadowFloor: 0.775
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.024
        colorSaturation: 1.056
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.946, 0.966, 1.000)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: hair2Ramp
        grade: Qt.vector3d(1.105, 1.085, 1.120)
        shadowFloor: 0.780
        specularAmount: 0.099
        rimAmount: 0.068
        colorContrast: 1.092
        colorSaturation: 1.175
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.919, 0.950, 1.000)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        sphereTexture: sphere2Texture
        sphereMode: 2.0
        sphereStrength: 1.000
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget375
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.000
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.950, 0.948)
        shadowFloor: 0.775
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.024
        colorSaturation: 1.056
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.946, 0.966, 1.000)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        sphereTexture: sphere3Texture
        sphereMode: 1.0
        sphereStrength: 0.600
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_18_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: happy_eyes_morphtarget376
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget377
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_19_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.055)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.155
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.550, 0.720, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.968, 0.980, 1.000)
        roughnessValue: 0.600
    }
    Skin {
        id: skin516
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
            eye_l,
            joint_014,
            eye_r,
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
            clavicle_r,
            joint_033,
            upper_arm_r,
            joint_035,
            joint_036,
            joint_037,
            joint_038,
            forearm_r,
            joint_040,
            joint_041,
            joint_042,
            joint_043,
            wrist_r,
            joint_045,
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
            shoulder_helper_r,
            elbow_helper_r,
            joint_063,
            joint_064,
            joint_065,
            joint_066,
            joint_067,
            joint_068,
            joint_069,
            joint_070,
            joint_071,
            joint_072,
            joint_073,
            joint_074,
            joint_075,
            joint_076,
            joint_077,
            joint_078,
            joint_079,
            joint_080,
            joint_081,
            joint_082,
            joint_083,
            joint_084,
            joint_085,
            joint_086,
            joint_087,
            joint_088,
            joint_089,
            joint_090,
            joint_091,
            joint_092,
            joint_093,
            joint_094,
            joint_095,
            joint_096,
            joint_097,
            joint_098,
            joint_099,
            joint_100,
            joint_101,
            joint_102,
            joint_103,
            joint_104,
            joint_105,
            joint_106,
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
            clavicle_l,
            joint_128,
            upper_arm_l,
            joint_130,
            joint_131,
            joint_132,
            joint_133,
            forearm_l,
            joint_135,
            joint_136,
            joint_137,
            joint_138,
            wrist_l,
            joint_140,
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
            shoulder_helper_l,
            elbow_helper_l,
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
            thigh_l,
            knee_l,
            ankle_l,
            joint_179,
            knee_helper_l,
            ankle_helper_l,
            joint_182,
            joint_183,
            thigh_r,
            knee_r,
            ankle_r,
            joint_187,
            knee_helper_r,
            ankle_helper_r,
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
            joint_366
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.33375, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.3591, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.54328, 0, 0, 1, 0.0605891, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.58785, 0, 0, 1, -0.0190286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.59708, 0, 0, 1, -0.0190286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.72458, 0, 0, 1, -0.0257482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.87156, 0, 0, 1, -0.0262375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.12319, 0, 0, 1, 0.0354018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.2344, 0, 0, 1, 0.0247518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.65209, 0, 0, 1, -0.0247851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.76692e-07, 0, 1, 0, -2.65194, 0, 0, 1, -0.126408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0503422, 0, 1, 0, -2.33492, 0, 0, 1, -0.0231265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0597018, 0, 1, 0, -2.34097, 0, 0, 1, -0.08925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0503422, 0, 1, 0, -2.33492, 0, 0, 1, -0.0231265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0597018, 0, 1, 0, -2.34097, 0, 0, 1, -0.08925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132068, 0, 1, 0, -1.50353, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132068, 0, 1, 0, -1.50353, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157423, 0, 1, 0, -0.911213, 0, 0, 1, -0.0424696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183286, 0, 1, 0, -0.282912, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154551, 0, 1, 0, -0.10296, 0, 0, 1, -0.148729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132068, 0, 1, 0, -1.50353, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132068, 0, 1, 0, -1.50353, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157423, 0, 1, 0, -0.911213, 0, 0, 1, -0.0424696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183286, 0, 1, 0, -0.282912, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154551, 0, 1, 0, -0.10296, 0, 0, 1, -0.148729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116846, 0, 1, 0, -1.54559, 0, 0, 1, 0.0916411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127627, 0, 1, 0, -1.44435, 0, 0, 1, 0.0955232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116845, 0, 1, 0, -1.54559, 0, 0, 1, 0.0916411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127636, 0, 1, 0, -1.44435, 0, 0, 1, 0.0955232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0176393, 0, 1, 0, -2.09643, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0176393, 0, 1, 0, -2.09643, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138338, 0, 1, 0, -2.07138, 0, 0, 1, 0.0476982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138338, 0, 1, 0, -2.07138, 0, 0, 1, 0.0476982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.305471, 0, 1, 0, -1.93725, 0, 0, 1, 0.0476539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.227475, 0, 1, 0, -1.99985, 0, 0, 1, 0.0476746, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.283186, 0, 1, 0, -1.95514, 0, 0, 1, 0.0476598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.338897, 0, 1, 0, -1.91043, 0, 0, 1, 0.0476451, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.84783, 0, 0, 1, 0.0515857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.554409, 0, 1, 0, -1.73755, 0, 0, 1, 0.0486093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.479594, 0, 1, 0, -1.79755, 0, 0, 1, 0.0502286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.52898, 0, 1, 0, -1.75795, 0, 0, 1, 0.0491597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.578366, 0, 1, 0, -1.71834, 0, 0, 1, 0.0480908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.646087, 0, 1, 0, -1.66403, 0, 0, 1, 0.046625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.662868, 0, 1, 0, -1.61142, 0, 0, 1, 0.046625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.650182, 0, 1, 0, -1.65188, 0, 0, 1, 0.0251857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.675969, 0, 1, 0, -1.6145, 0, 0, 1, -0.00474821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.701032, 0, 1, 0, -1.58532, 0, 0, 1, -0.0223278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.713931, 0, 1, 0, -1.61815, 0, 0, 1, 0.0133482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753985, 0, 1, 0, -1.57898, 0, 0, 1, 0.0155159, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.77944, 0, 1, 0, -1.56028, 0, 0, 1, 0.0172402, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.717516, 0, 1, 0, -1.61938, 0, 0, 1, 0.0372929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.756957, 0, 1, 0, -1.58056, 0, 0, 1, 0.0384643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.786158, 0, 1, 0, -1.55991, 0, 0, 1, 0.0392714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.711808, 0, 1, 0, -1.61775, 0, 0, 1, 0.0581036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.748311, 0, 1, 0, -1.57912, 0, 0, 1, 0.0609006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.774037, 0, 1, 0, -1.5623, 0, 0, 1, 0.0620783, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.696165, 0, 1, 0, -1.61317, 0, 0, 1, 0.0773554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.722986, 0, 1, 0, -1.58337, 0, 0, 1, 0.0798171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.742129, 0, 1, 0, -1.56914, 0, 0, 1, 0.0806669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138338, 0, 1, 0, -2.07138, 0, 0, 1, 0.0476982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.84783, 0, 0, 1, 0.0515857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.646087, 0, 1, 0, -1.66403, 0, 0, 1, 0.046625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.114086, 0, 1, 0, -2.50468, 0, 0, 1, 0.126093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152766, 0, 1, 0, -2.54502, 0, 0, 1, 0.167411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186996, 0, 1, 0, -2.44711, 0, 0, 1, 0.193411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21405, 0, 1, 0, -2.36019, 0, 0, 1, 0.210739, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.309854, 0, 1, 0, -2.28751, 0, 0, 1, 0.169096, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.257973, 0, 1, 0, -2.26373, 0, 0, 1, 0.138371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193096, 0, 1, 0, -2.23737, 0, 0, 1, 0.156229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.321673, 0, 1, 0, -2.30018, 0, 0, 1, 0.230159, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.301564, 0, 1, 0, -2.30157, 0, 0, 1, 0.289336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.235537, 0, 1, 0, -2.28019, 0, 0, 1, 0.31833, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147555, 0, 1, 0, -2.24524, 0, 0, 1, 0.213413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168589, 0, 1, 0, -2.25809, 0, 0, 1, 0.286554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204286, 0, 1, 0, -2.37982, 0, 0, 1, 0.148943, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.190373, 0, 1, 0, -2.39486, 0, 0, 1, 0.252232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254539, 0, 1, 0, -2.4154, 0, 0, 1, 0.223146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206638, 0, 1, 0, -2.5005, 0, 0, 1, 0.195837, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111109, 0, 1, 0, -2.49611, 0, 0, 1, -0.0596857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131191, 0, 1, 0, -2.39272, 0, 0, 1, -0.0565768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127879, 0, 1, 0, -2.31188, 0, 0, 1, -0.0489607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11138, 0, 1, 0, -2.23547, 0, 0, 1, -0.0587464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106437, 0, 1, 0, -2.28888, 0, 0, 1, -0.0833464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120955, 0, 1, 0, -2.31166, 0, 0, 1, -0.0213625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0645286, 0, 1, 0, -2.52454, 0, 0, 1, -0.0958911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0882643, 0, 1, 0, -2.44258, 0, 0, 1, -0.12068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0645286, 0, 1, 0, -2.52454, 0, 0, 1, -0.0958911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0882643, 0, 1, 0, -2.44258, 0, 0, 1, -0.12068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111109, 0, 1, 0, -2.49611, 0, 0, 1, -0.0596857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131189, 0, 1, 0, -2.39272, 0, 0, 1, -0.0565768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127879, 0, 1, 0, -2.31188, 0, 0, 1, -0.0489607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11138, 0, 1, 0, -2.23547, 0, 0, 1, -0.0587464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106437, 0, 1, 0, -2.28888, 0, 0, 1, -0.0833464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120955, 0, 1, 0, -2.31166, 0, 0, 1, -0.0213625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-06, 0, 1, 0, -2.52606, 0, 0, 1, -0.116905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-06, 0, 1, 0, -2.44622, 0, 0, 1, -0.146695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.55437, 0, 0, 1, -0.000598214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.58715, 0, 0, 1, -0.000598214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.61993, 0, 0, 1, -0.000598214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.65086, 0, 0, 1, -0.000598214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.68179, 0, 0, 1, -0.000598214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.71272, 0, 0, 1, -0.000598214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000621429, 0, 1, 0, -2.5646, 0, 0, 1, -0.0532357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0114643, 0, 1, 0, -2.23883, 0, 0, 1, -0.105448, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0114643, 0, 1, 0, -2.23883, 0, 0, 1, -0.105448, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-06, 0, 1, 0, -2.23896, 0, 0, 1, -0.107371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.23608, 0, 0, 1, -0.0881661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.24611, 0, 0, 1, -0.0894464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.114086, 0, 1, 0, -2.50468, 0, 0, 1, 0.126093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152766, 0, 1, 0, -2.54502, 0, 0, 1, 0.167411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186996, 0, 1, 0, -2.44711, 0, 0, 1, 0.193411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214048, 0, 1, 0, -2.36019, 0, 0, 1, 0.210739, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.257973, 0, 1, 0, -2.26373, 0, 0, 1, 0.138371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193096, 0, 1, 0, -2.23737, 0, 0, 1, 0.156229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.321673, 0, 1, 0, -2.30018, 0, 0, 1, 0.230159, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168589, 0, 1, 0, -2.25809, 0, 0, 1, 0.286554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235537, 0, 1, 0, -2.28019, 0, 0, 1, 0.31833, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301564, 0, 1, 0, -2.30158, 0, 0, 1, 0.289336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.309854, 0, 1, 0, -2.28751, 0, 0, 1, 0.169098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147555, 0, 1, 0, -2.24524, 0, 0, 1, 0.213413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.190373, 0, 1, 0, -2.39486, 0, 0, 1, 0.252232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204286, 0, 1, 0, -2.37982, 0, 0, 1, 0.148943, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254539, 0, 1, 0, -2.4154, 0, 0, 1, 0.223146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206638, 0, 1, 0, -2.5005, 0, 0, 1, 0.195837, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176393, 0, 1, 0, -2.09643, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176393, 0, 1, 0, -2.09643, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138338, 0, 1, 0, -2.07138, 0, 0, 1, 0.0477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138338, 0, 1, 0, -2.07138, 0, 0, 1, 0.0477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.305471, 0, 1, 0, -1.93725, 0, 0, 1, 0.0476547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.227475, 0, 1, 0, -1.99985, 0, 0, 1, 0.0476758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.283186, 0, 1, 0, -1.95514, 0, 0, 1, 0.0476607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.338897, 0, 1, 0, -1.91043, 0, 0, 1, 0.0476456, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416893, 0, 1, 0, -1.84783, 0, 0, 1, 0.0515857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.554409, 0, 1, 0, -1.73755, 0, 0, 1, 0.0486104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.479594, 0, 1, 0, -1.79755, 0, 0, 1, 0.0502291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.52898, 0, 1, 0, -1.75795, 0, 0, 1, 0.0491605, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.578366, 0, 1, 0, -1.71834, 0, 0, 1, 0.048092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.646087, 0, 1, 0, -1.66403, 0, 0, 1, 0.0466268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.662868, 0, 1, 0, -1.61142, 0, 0, 1, 0.0466268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.650182, 0, 1, 0, -1.65188, 0, 0, 1, 0.0251875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.675969, 0, 1, 0, -1.6145, 0, 0, 1, -0.00474642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.701032, 0, 1, 0, -1.58532, 0, 0, 1, -0.022326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.713931, 0, 1, 0, -1.61815, 0, 0, 1, 0.01335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753985, 0, 1, 0, -1.57898, 0, 0, 1, 0.0155177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.77944, 0, 1, 0, -1.56028, 0, 0, 1, 0.017242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.717516, 0, 1, 0, -1.61938, 0, 0, 1, 0.0372946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.756957, 0, 1, 0, -1.58056, 0, 0, 1, 0.0384661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.786158, 0, 1, 0, -1.55991, 0, 0, 1, 0.0392732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.711808, 0, 1, 0, -1.61775, 0, 0, 1, 0.0581054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.748311, 0, 1, 0, -1.57912, 0, 0, 1, 0.0609024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.774037, 0, 1, 0, -1.5623, 0, 0, 1, 0.0620801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.696165, 0, 1, 0, -1.61317, 0, 0, 1, 0.0773571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.722985, 0, 1, 0, -1.58337, 0, 0, 1, 0.0798193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.742129, 0, 1, 0, -1.56914, 0, 0, 1, 0.0806686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138338, 0, 1, 0, -2.07138, 0, 0, 1, 0.0476982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416893, 0, 1, 0, -1.84783, 0, 0, 1, 0.0515857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.646087, 0, 1, 0, -1.66403, 0, 0, 1, 0.0466268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183286, 0, 1, 0, 0, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183286, 0, 1, 0, -0.282912, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154551, 0, 1, 0, -0.10296, 0, 0, 1, -0.148729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183286, 0, 1, 0, 0, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183286, 0, 1, 0, -0.282912, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154551, 0, 1, 0, -0.10296, 0, 0, 1, -0.148729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.91757, 0, 0, 1, 0.0578759, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0698135, 0, 1, 0, -1.98247, 0, 0, 1, -0.00801142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0805438, 0, 1, 0, -1.97498, 0, 0, 1, -0.119575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0825388, 0, 1, 0, -1.8779, 0, 0, 1, -0.120462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0726585, 0, 1, 0, -1.86439, 0, 0, 1, 0.0027352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0828399, 0, 1, 0, -1.87789, 0, 0, 1, -0.119734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0698135, 0, 1, 0, -1.98247, 0, 0, 1, -0.00801142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0805438, 0, 1, 0, -1.97498, 0, 0, 1, -0.119575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0825388, 0, 1, 0, -1.8779, 0, 0, 1, -0.120462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0726585, 0, 1, 0, -1.86439, 0, 0, 1, 0.0027352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0828399, 0, 1, 0, -1.87789, 0, 0, 1, -0.119734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132068, 0, 1, 0, -1.50353, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157423, 0, 1, 0, -0.911213, 0, 0, 1, -0.0424696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183286, 0, 1, 0, -0.282912, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172554, 0, 1, 0, -0.128735, 0, 0, 1, -0.0812566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157423, 0, 1, 0, -0.911213, 0, 0, 1, -0.0424696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183286, 0, 1, 0, -0.282912, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195443, 0, 1, 0, -0.729645, 0, 0, 1, 0.0047941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152979, 0, 1, 0, -1.12851, 0, 0, 1, -0.0521821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132068, 0, 1, 0, -1.50353, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157423, 0, 1, 0, -0.911213, 0, 0, 1, -0.0424696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183286, 0, 1, 0, -0.282912, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172554, 0, 1, 0, -0.128735, 0, 0, 1, -0.0812584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157423, 0, 1, 0, -0.911213, 0, 0, 1, -0.0424696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183286, 0, 1, 0, -0.282912, 0, 0, 1, 0.0170554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195443, 0, 1, 0, -0.729643, 0, 0, 1, 0.00479418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152975, 0, 1, 0, -1.12852, 0, 0, 1, -0.0521821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253934, 0, 1, 0, -1.25352, 0, 0, 1, -0.0361125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252484, 0, 1, 0, -1.25338, 0, 0, 1, -0.0410304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246807, 0, 1, 0, -1.19636, 0, 0, 1, -0.0431911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.247859, 0, 1, 0, -1.19606, 0, 0, 1, -0.0384268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26957, 0, 1, 0, -0.62893, 0, 0, 1, 0.0425169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252484, 0, 1, 0, -1.25338, 0, 0, 1, -0.0410304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.253934, 0, 1, 0, -1.25352, 0, 0, 1, -0.0361125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247859, 0, 1, 0, -1.19606, 0, 0, 1, -0.0384268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246807, 0, 1, 0, -1.19636, 0, 0, 1, -0.0431911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0405839, 0, 1, 0, -1.93014, 0, 0, 1, 0.100546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0636279, 0, 1, 0, -1.89996, 0, 0, 1, 0.150904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0846173, 0, 1, 0, -1.87377, 0, 0, 1, 0.179175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106524, 0, 1, 0, -1.85375, 0, 0, 1, 0.206334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129025, 0, 1, 0, -1.83906, 0, 0, 1, 0.232581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151849, 0, 1, 0, -1.82894, 0, 0, 1, 0.258099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174778, 0, 1, 0, -1.82271, 0, 0, 1, 0.283054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197648, 0, 1, 0, -1.81976, 0, 0, 1, 0.307592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220346, 0, 1, 0, -1.81956, 0, 0, 1, 0.331843, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.242814, 0, 1, 0, -1.82164, 0, 0, 1, 0.35592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265046, 0, 1, 0, -1.82561, 0, 0, 1, 0.379916, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287089, 0, 1, 0, -1.83117, 0, 0, 1, 0.403908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.309044, 0, 1, 0, -1.83808, 0, 0, 1, 0.427956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.331062, 0, 1, 0, -1.84617, 0, 0, 1, 0.4521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.353352, 0, 1, 0, -1.85536, 0, 0, 1, 0.476365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.37617, 0, 1, 0, -1.86562, 0, 0, 1, 0.500755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.399831, 0, 1, 0, -1.87701, 0, 0, 1, 0.52526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.424697, 0, 1, 0, -1.88968, 0, 0, 1, 0.549849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.451189, 0, 1, 0, -1.90382, 0, 0, 1, 0.574476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.479775, 0, 1, 0, -1.91971, 0, 0, 1, 0.599076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.510982, 0, 1, 0, -1.93773, 0, 0, 1, 0.623565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0405839, 0, 1, 0, -1.93014, 0, 0, 1, 0.100546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0636279, 0, 1, 0, -1.89996, 0, 0, 1, 0.150904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0846173, 0, 1, 0, -1.87377, 0, 0, 1, 0.179175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106524, 0, 1, 0, -1.85375, 0, 0, 1, 0.206334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129025, 0, 1, 0, -1.83906, 0, 0, 1, 0.232581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151849, 0, 1, 0, -1.82894, 0, 0, 1, 0.258099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174778, 0, 1, 0, -1.82271, 0, 0, 1, 0.283054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197648, 0, 1, 0, -1.81976, 0, 0, 1, 0.307592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220346, 0, 1, 0, -1.81956, 0, 0, 1, 0.331843, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.242814, 0, 1, 0, -1.82164, 0, 0, 1, 0.35592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265046, 0, 1, 0, -1.82561, 0, 0, 1, 0.379916, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287089, 0, 1, 0, -1.83117, 0, 0, 1, 0.403908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.309044, 0, 1, 0, -1.83808, 0, 0, 1, 0.427956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.331062, 0, 1, 0, -1.84617, 0, 0, 1, 0.4521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.353352, 0, 1, 0, -1.85536, 0, 0, 1, 0.476365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.37617, 0, 1, 0, -1.86562, 0, 0, 1, 0.500755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.399831, 0, 1, 0, -1.87701, 0, 0, 1, 0.52526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.424697, 0, 1, 0, -1.88968, 0, 0, 1, 0.549849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.451189, 0, 1, 0, -1.90382, 0, 0, 1, 0.574476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.479775, 0, 1, 0, -1.91971, 0, 0, 1, 0.599076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.510982, 0, 1, 0, -1.93773, 0, 0, 1, 0.623565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152975, 0, 1, 0, -1.10709, 0, 0, 1, -0.0628964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195443, 0, 1, 0, -0.708618, 0, 0, 1, -0.00346037, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152979, 0, 1, 0, -1.10709, 0, 0, 1, -0.0628964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195443, 0, 1, 0, -0.70862, 0, 0, 1, -0.00346045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127636, 0, 1, 0, -1.42292, 0, 0, 1, 0.0848089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127627, 0, 1, 0, -1.42292, 0, 0, 1, 0.0848089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0970286, 0, 1, 0, -1.5064, 0, 0, 1, -0.115555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147261, 0, 1, 0, -1.53826, 0, 0, 1, -0.108009, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183221, 0, 1, 0, -1.61376, 0, 0, 1, -0.0516696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.272034, 0, 1, 0, -1.57953, 0, 0, 1, -0.0593357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197, 0, 1, 0, -1.58819, 0, 0, 1, 0.0176804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145059, 0, 1, 0, -1.61468, 0, 0, 1, 0.0753429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.237339, 0, 1, 0, -1.61059, 0, 0, 1, 0.151609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0957679, 0, 1, 0, -1.57568, 0, 0, 1, 0.126414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0538393, 0, 1, 0, -1.42647, 0, 0, 1, -0.0946607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0970286, 0, 1, 0, -1.5064, 0, 0, 1, -0.115555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147262, 0, 1, 0, -1.53826, 0, 0, 1, -0.108007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183221, 0, 1, 0, -1.61376, 0, 0, 1, -0.0516696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.272034, 0, 1, 0, -1.57953, 0, 0, 1, -0.0593357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197, 0, 1, 0, -1.5882, 0, 0, 1, 0.0176804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145061, 0, 1, 0, -1.61468, 0, 0, 1, 0.0753429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.237339, 0, 1, 0, -1.61059, 0, 0, 1, 0.151609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0957679, 0, 1, 0, -1.57568, 0, 0, 1, 0.126414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0538393, 0, 1, 0, -1.42647, 0, 0, 1, -0.0946607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.61248, 0, 0, 1, 0.107534, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.57515, 0, 0, 1, 0.243511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0478839, 0, 1, 0, -1.51366, 0, 0, 1, 0.0602596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1912, 0, 1, 0, -1.60854, 0, 0, 1, 0.113476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0241167, 0, 1, 0, -1.60309, 0, 0, 1, -0.0644781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124479, 0, 1, 0, -1.54104, 0, 0, 1, 0.00197947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.227628, 0, 1, 0, -1.56241, 0, 0, 1, -0.0555027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0203985, 0, 1, 0, -1.51677, 0, 0, 1, -0.0376152, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0736311, 0, 1, 0, -1.51998, 0, 0, 1, -0.0851888, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0453311, 0, 1, 0, -1.47741, 0, 0, 1, -0.0843399, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0478839, 0, 1, 0, -1.51366, 0, 0, 1, 0.0602596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.191199, 0, 1, 0, -1.60854, 0, 0, 1, 0.113476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0241217, 0, 1, 0, -1.60309, 0, 0, 1, -0.0644781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12448, 0, 1, 0, -1.54104, 0, 0, 1, 0.00197947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.227628, 0, 1, 0, -1.56241, 0, 0, 1, -0.0555027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0203977, 0, 1, 0, -1.51677, 0, 0, 1, -0.0376152, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0736289, 0, 1, 0, -1.51998, 0, 0, 1, -0.0851897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0453311, 0, 1, 0, -1.47741, 0, 0, 1, -0.0843399, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.55649, 0, 0, 1, 0.175522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.50672, 0, 0, 1, -0.141757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0831232, 0, 1, 0, -1.73926, 0, 0, 1, -0.128411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0932125, 0, 1, 0, -1.66897, 0, 0, 1, -0.138034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0831232, 0, 1, 0, -1.73926, 0, 0, 1, -0.128411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0932125, 0, 1, 0, -1.66897, 0, 0, 1, -0.138034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1304, 0, 1, 0, -2.09804, 0, 0, 1, 0.102091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326019, 0, 1, 0, -2.00088, 0, 0, 1, 0.0472304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.620865, 0, 1, 0, -1.71269, 0, 0, 1, 0.0495161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.661077, 0, 1, 0, -1.75908, 0, 0, 1, 0.050475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.616746, 0, 1, 0, -1.71015, 0, 0, 1, 0.12325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.621202, 0, 1, 0, -1.711, 0, 0, 1, -0.0204732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.579355, 0, 1, 0, -1.66481, 0, 0, 1, 0.0485268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.477331, 0, 1, 0, -1.80089, 0, 0, 1, -0.0200482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0919089, 0, 1, 0, -1.98288, 0, 0, 1, -0.137461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0919089, 0, 1, 0, -1.98288, 0, 0, 1, -0.137461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.12947, 0, 0, 1, 0.0976714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00721786, 0, 1, 0, -2.05133, 0, 0, 1, 0.126829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00721429, 0, 1, 0, -2.05133, 0, 0, 1, 0.126821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.1398, 0, 0, 1, -0.0140661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.97427, 0, 0, 1, -0.153754, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0182232, 0, 1, 0, -1.97332, 0, 0, 1, -0.152045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.018225, 0, 1, 0, -1.97332, 0, 0, 1, -0.152045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.95775, 0, 0, 1, -0.158677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.90567, 0, 0, 1, -0.184709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.85046, 0, 0, 1, -0.190529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104196, 0, 1, 0, -2.51131, 0, 0, 1, 0.159761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0790929, 0, 1, 0, -2.57176, 0, 0, 1, 0.171175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.141238, 0, 1, 0, -2.52276, 0, 0, 1, 0.111298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152814, 0, 1, 0, -2.59126, 0, 0, 1, 0.111268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.141238, 0, 1, 0, -2.52276, 0, 0, 1, 0.111298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152814, 0, 1, 0, -2.59126, 0, 0, 1, 0.111268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104196, 0, 1, 0, -2.51131, 0, 0, 1, 0.159761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0790929, 0, 1, 0, -2.57176, 0, 0, 1, 0.171175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1304, 0, 1, 0, -2.09804, 0, 0, 1, 0.102091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.326019, 0, 1, 0, -2.00088, 0, 0, 1, 0.0472304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.59941, 0, 1, 0, -1.72337, 0, 0, 1, 0.0495161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.661077, 0, 1, 0, -1.75908, 0, 0, 1, 0.050475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.616746, 0, 1, 0, -1.71015, 0, 0, 1, 0.12325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.621202, 0, 1, 0, -1.711, 0, 0, 1, -0.0204732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.579355, 0, 1, 0, -1.66481, 0, 0, 1, 0.0485268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.477331, 0, 1, 0, -1.80089, 0, 0, 1, -0.0200482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0947457, 0, 1, 0, -2.48451, 0, 0, 1, 0.105434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0947457, 0, 1, 0, -2.48451, 0, 0, 1, 0.105434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200082, 0, 1, 0, -2.31596, 0, 0, 1, 0.203516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.137401, 0, 1, 0, -2.20084, 0, 0, 1, 0.161642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0595832, 0, 1, 0, -2.18059, 0, 0, 1, 0.0966329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200085, 0, 1, 0, -2.31596, 0, 0, 1, 0.203516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.137398, 0, 1, 0, -2.20084, 0, 0, 1, 0.161642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0595832, 0, 1, 0, -2.18059, 0, 0, 1, 0.0966329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18723, 0, 1, 0, -2.48279, 0, 0, 1, 0.181624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240731, 0, 1, 0, -2.4013, 0, 0, 1, 0.208279, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182703, 0, 1, 0, -2.36727, 0, 0, 1, 0.171177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188685, 0, 1, 0, -2.37997, 0, 0, 1, 0.220243, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18723, 0, 1, 0, -2.48279, 0, 0, 1, 0.181624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240731, 0, 1, 0, -2.4013, 0, 0, 1, 0.208279, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188685, 0, 1, 0, -2.37997, 0, 0, 1, 0.220243, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182703, 0, 1, 0, -2.36727, 0, 0, 1, 0.171177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116748, 0, 1, 0, -2.48109, 0, 0, 1, 0.154054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135449, 0, 1, 0, -2.48851, 0, 0, 1, 0.111313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135449, 0, 1, 0, -2.48851, 0, 0, 1, 0.111313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116748, 0, 1, 0, -2.48109, 0, 0, 1, 0.154054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.553689, 0, 1, 0, -1.61747, 0, 0, 1, 0.0490214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.587881, 0, 1, 0, -1.68883, 0, 0, 1, -0.00677468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.582313, 0, 1, 0, -1.68853, 0, 0, 1, 0.108128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.626776, 0, 1, 0, -1.74793, 0, 0, 1, 0.0499955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.553689, 0, 1, 0, -1.61747, 0, 0, 1, 0.0490214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.587881, 0, 1, 0, -1.68883, 0, 0, 1, -0.00677468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.582313, 0, 1, 0, -1.68853, 0, 0, 1, 0.108128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.626776, 0, 1, 0, -1.74793, 0, 0, 1, 0.0499955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.93147, 0, 0, 1, -0.171323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0125183, 0, 1, 0, -1.96683, 0, 0, 1, -0.177513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0125192, 0, 1, 0, -1.96683, 0, 0, 1, -0.177513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.248339, 0, 1, 0, -1.18522, 0, 0, 1, -0.0311391, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247859, 0, 1, 0, -1.18308, 0, 0, 1, -0.0497188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.253934, 0, 1, 0, -1.24282, 0, 0, 1, -0.0486303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.253769, 0, 1, 0, -1.24238, 0, 0, 1, -0.0280294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258855, 0, 1, 0, -0.600378, 0, 0, 1, 0.0414699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.247859, 0, 1, 0, -1.18308, 0, 0, 1, -0.0497188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.248339, 0, 1, 0, -1.18522, 0, 0, 1, -0.0311391, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253769, 0, 1, 0, -1.24238, 0, 0, 1, -0.0280294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253934, 0, 1, 0, -1.24282, 0, 0, 1, -0.0486303, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 1.33375, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0253542, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.184177, -0.0605891)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(0, 0.0445753, 0.0796177)
                            Node {
                                id: joint_017
                                objectName: "joint_017"
                                position: Qt.vector3d(0.132068, -0.0843225, -0.00530715)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0253553, -0.592318, 0.0287482)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0258626, -0.628301, -0.059525)
                                            Node {
                                                id: joint_021
                                                objectName: "joint_021"
                                                position: Qt.vector3d(-0.0287349, -0.179951, 0.165784)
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
                                        position: Qt.vector3d(0.0253553, -0.592318, 0.0287482)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0258626, -0.628301, -0.059525)
                                            Node {
                                                id: joint_179
                                                objectName: "joint_179"
                                                position: Qt.vector3d(-0.0107321, -0.154177, 0.098312)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0258626, -0.628301, -0.059525)
                                        }
                                        Node {
                                            id: joint_182
                                            objectName: "joint_182"
                                            position: Qt.vector3d(0.0380197, -0.181568, -0.0472637)
                                            Node {
                                                id: joint_246
                                                objectName: "joint_246"
                                                position: Qt.vector3d(0, -0.0210254, 0.00825455)
                                            }
                                        }
                                        Node {
                                            id: joint_196
                                            objectName: "joint_196"
                                            position: Qt.vector3d(0.112146, -0.282283, -0.0849865)
                                            Node {
                                                id: joint_362
                                                objectName: "joint_362"
                                                position: Qt.vector3d(-0.0107143, -0.0285523, 0.00104696)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0253553, -0.592318, 0.0287482)
                                    }
                                    Node {
                                        id: joint_183
                                        objectName: "joint_183"
                                        position: Qt.vector3d(0.0209107, -0.375016, 0.0384607)
                                        Node {
                                            id: joint_245
                                            objectName: "joint_245"
                                            position: Qt.vector3d(0, -0.0214286, 0.0107143)
                                        }
                                    }
                                    Node {
                                        id: joint_192
                                        objectName: "joint_192"
                                        position: Qt.vector3d(0.121866, -0.250012, 0.0223911)
                                        Node {
                                            id: joint_366
                                            objectName: "joint_366"
                                            position: Qt.vector3d(0, -0.0106982, 0.0125178)
                                        }
                                    }
                                    Node {
                                        id: joint_193
                                        objectName: "joint_193"
                                        position: Qt.vector3d(0.120416, -0.250154, 0.0273089)
                                        Node {
                                            id: joint_365
                                            objectName: "joint_365"
                                            position: Qt.vector3d(0.00128537, -0.0110013, -0.013001)
                                        }
                                    }
                                    Node {
                                        id: joint_194
                                        objectName: "joint_194"
                                        position: Qt.vector3d(0.114739, -0.307172, 0.0294696)
                                        Node {
                                            id: joint_364
                                            objectName: "joint_364"
                                            position: Qt.vector3d(0.00153208, -0.0111434, -0.012052)
                                        }
                                    }
                                    Node {
                                        id: joint_195
                                        objectName: "joint_195"
                                        position: Qt.vector3d(0.115791, -0.30747, 0.0247054)
                                        Node {
                                            id: joint_363
                                            objectName: "joint_363"
                                            position: Qt.vector3d(-8.51495e-08, -0.0129775, 0.011292)
                                        }
                                    }
                                    Node {
                                        id: joint_258
                                        objectName: "joint_258"
                                        position: Qt.vector3d(-0.0350393, 0.00286783, 0.101834)
                                        Node {
                                            id: joint_276
                                            objectName: "joint_276"
                                            position: Qt.vector3d(-0.0516974, -0.0289922, -0.0312155)
                                        }
                                    }
                                    Node {
                                        id: joint_259
                                        objectName: "joint_259"
                                        position: Qt.vector3d(0.0151946, 0.0347321, 0.0942857)
                                        Node {
                                            id: joint_275
                                            objectName: "joint_275"
                                            position: Qt.vector3d(-0.0736313, -0.0182825, -0.0228183)
                                        }
                                    }
                                    Node {
                                        id: joint_260
                                        objectName: "joint_260"
                                        position: Qt.vector3d(0.0511536, 0.110228, 0.0379482)
                                        Node {
                                            id: joint_261
                                            objectName: "joint_261"
                                            position: Qt.vector3d(0.0888126, -0.0342315, 0.00766607)
                                            Node {
                                                id: joint_273
                                                objectName: "joint_273"
                                                position: Qt.vector3d(-0.0444064, -0.0171161, -0.00383303)
                                            }
                                        }
                                        Node {
                                            id: joint_274
                                            objectName: "joint_274"
                                            position: Qt.vector3d(-0.162823, -0.0969895, -0.0140545)
                                        }
                                    }
                                    Node {
                                        id: joint_266
                                        objectName: "joint_266"
                                        position: Qt.vector3d(-0.0782286, -0.0770644, 0.0809393)
                                    }
                                }
                            }
                            Node {
                                id: joint_022
                                objectName: "joint_022"
                                position: Qt.vector3d(-0.132068, -0.0843225, -0.00530715)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0253553, -0.592318, 0.0287482)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0258626, -0.628301, -0.059525)
                                            Node {
                                                id: joint_026
                                                objectName: "joint_026"
                                                position: Qt.vector3d(0.0287349, -0.179951, 0.165784)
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
                                        position: Qt.vector3d(-0.0253553, -0.592318, 0.0287482)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0258626, -0.628301, -0.059525)
                                            Node {
                                                id: joint_187
                                                objectName: "joint_187"
                                                position: Qt.vector3d(0.0107321, -0.154177, 0.0983138)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0258626, -0.628301, -0.059525)
                                        }
                                        Node {
                                            id: joint_190
                                            objectName: "joint_190"
                                            position: Qt.vector3d(-0.0380197, -0.18157, -0.0472638)
                                            Node {
                                                id: joint_244
                                                objectName: "joint_244"
                                                position: Qt.vector3d(0, -0.0210254, 0.00825455)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0253553, -0.592318, 0.0287482)
                                    }
                                    Node {
                                        id: joint_191
                                        objectName: "joint_191"
                                        position: Qt.vector3d(-0.0209071, -0.375015, 0.0384607)
                                        Node {
                                            id: joint_243
                                            objectName: "joint_243"
                                            position: Qt.vector3d(0, -0.0214286, 0.0107143)
                                        }
                                    }
                                    Node {
                                        id: joint_197
                                        objectName: "joint_197"
                                        position: Qt.vector3d(-0.120416, -0.250154, 0.0273089)
                                        Node {
                                            id: joint_361
                                            objectName: "joint_361"
                                            position: Qt.vector3d(-0.00128537, -0.0110013, -0.013001)
                                        }
                                    }
                                    Node {
                                        id: joint_198
                                        objectName: "joint_198"
                                        position: Qt.vector3d(-0.121866, -0.250012, 0.0223911)
                                        Node {
                                            id: joint_360
                                            objectName: "joint_360"
                                            position: Qt.vector3d(0, -0.0106982, 0.0125178)
                                        }
                                    }
                                    Node {
                                        id: joint_199
                                        objectName: "joint_199"
                                        position: Qt.vector3d(-0.115791, -0.30747, 0.0247054)
                                        Node {
                                            id: joint_359
                                            objectName: "joint_359"
                                            position: Qt.vector3d(0, -0.0129775, 0.011292)
                                        }
                                    }
                                    Node {
                                        id: joint_200
                                        objectName: "joint_200"
                                        position: Qt.vector3d(-0.114739, -0.307172, 0.0294696)
                                        Node {
                                            id: joint_358
                                            objectName: "joint_358"
                                            position: Qt.vector3d(-0.00153213, -0.0111434, -0.0120519)
                                        }
                                    }
                                    Node {
                                        id: joint_249
                                        objectName: "joint_249"
                                        position: Qt.vector3d(0.0350393, 0.00286783, 0.101834)
                                        Node {
                                            id: joint_284
                                            objectName: "joint_284"
                                            position: Qt.vector3d(0.0516974, -0.0289922, -0.0312155)
                                        }
                                    }
                                    Node {
                                        id: joint_250
                                        objectName: "joint_250"
                                        position: Qt.vector3d(-0.0151929, 0.0347339, 0.0942875)
                                        Node {
                                            id: joint_283
                                            objectName: "joint_283"
                                            position: Qt.vector3d(0.0736318, -0.0182817, -0.0228192)
                                        }
                                    }
                                    Node {
                                        id: joint_251
                                        objectName: "joint_251"
                                        position: Qt.vector3d(-0.0511536, 0.110229, 0.0379482)
                                        Node {
                                            id: joint_252
                                            objectName: "joint_252"
                                            position: Qt.vector3d(-0.0888126, -0.0342319, 0.00766607)
                                            Node {
                                                id: joint_281
                                                objectName: "joint_281"
                                                position: Qt.vector3d(0.0444064, -0.0171161, -0.00383303)
                                            }
                                        }
                                        Node {
                                            id: joint_282
                                            objectName: "joint_282"
                                            position: Qt.vector3d(0.162824, -0.0969899, -0.0140545)
                                        }
                                    }
                                    Node {
                                        id: joint_257
                                        objectName: "joint_257"
                                        position: Qt.vector3d(0.0782286, -0.0770644, 0.0809393)
                                    }
                                }
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(0.116846, -0.0422637, -0.11067)
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(0.127627, -0.143505, -0.114552)
                                Node {
                                    id: joint_248
                                    objectName: "joint_248"
                                    position: Qt.vector3d(0, -0.0214285, 0.0107143)
                                }
                            }
                            Node {
                                id: joint_029
                                objectName: "joint_029"
                                position: Qt.vector3d(-0.116845, -0.0422637, -0.11067)
                            }
                            Node {
                                id: joint_030
                                objectName: "joint_030"
                                position: Qt.vector3d(-0.127636, -0.143505, -0.114552)
                                Node {
                                    id: joint_247
                                    objectName: "joint_247"
                                    position: Qt.vector3d(-1.70299e-08, -0.0214285, 0.0107143)
                                }
                            }
                            Node {
                                id: joint_253
                                objectName: "joint_253"
                                position: Qt.vector3d(-0.197, 0.000341415, -0.0367089)
                                Node {
                                    id: joint_280
                                    objectName: "joint_280"
                                    position: Qt.vector3d(0.0725203, -0.0471597, 0.0157009)
                                }
                            }
                            Node {
                                id: joint_254
                                objectName: "joint_254"
                                position: Qt.vector3d(-0.145059, 0.0268273, -0.0943714)
                                Node {
                                    id: joint_255
                                    objectName: "joint_255"
                                    position: Qt.vector3d(-0.0922803, -0.00409167, -0.076266)
                                    Node {
                                        id: joint_278
                                        objectName: "joint_278"
                                        position: Qt.vector3d(0.0461402, -0.00204563, 0.038133)
                                    }
                                }
                                Node {
                                    id: joint_279
                                    objectName: "joint_279"
                                    position: Qt.vector3d(0.169181, -0.011593, 0.139821)
                                }
                            }
                            Node {
                                id: joint_256
                                objectName: "joint_256"
                                position: Qt.vector3d(-0.0957679, -0.0121758, -0.145443)
                                Node {
                                    id: joint_277
                                    objectName: "joint_277"
                                    position: Qt.vector3d(0.0478839, -0.0620183, 0.0661546)
                                }
                            }
                            Node {
                                id: joint_262
                                objectName: "joint_262"
                                position: Qt.vector3d(0.197, 0.000341688, -0.0367089)
                                Node {
                                    id: joint_272
                                    objectName: "joint_272"
                                    position: Qt.vector3d(-0.0725209, -0.0471597, 0.0157009)
                                }
                            }
                            Node {
                                id: joint_263
                                objectName: "joint_263"
                                position: Qt.vector3d(0.145061, 0.0268256, -0.0943714)
                                Node {
                                    id: joint_264
                                    objectName: "joint_264"
                                    position: Qt.vector3d(0.0922786, -0.00409004, -0.076266)
                                    Node {
                                        id: joint_270
                                        objectName: "joint_270"
                                        position: Qt.vector3d(-0.0461393, -0.00204468, 0.038133)
                                    }
                                }
                                Node {
                                    id: joint_271
                                    objectName: "joint_271"
                                    position: Qt.vector3d(-0.169177, -0.0115881, 0.139821)
                                }
                            }
                            Node {
                                id: joint_265
                                objectName: "joint_265"
                                position: Qt.vector3d(0.0957679, -0.012178, -0.145443)
                                Node {
                                    id: joint_269
                                    objectName: "joint_269"
                                    position: Qt.vector3d(-0.0478839, -0.0620189, 0.0661546)
                                }
                            }
                            Node {
                                id: joint_267
                                objectName: "joint_267"
                                position: Qt.vector3d(0, 0.0246221, -0.126563)
                                Node {
                                    id: joint_268
                                    objectName: "joint_268"
                                    position: Qt.vector3d(0, -0.0373252, -0.135977)
                                    Node {
                                        id: joint_285
                                        objectName: "joint_285"
                                        position: Qt.vector3d(0, -0.0186625, 0.0679884)
                                    }
                                }
                                Node {
                                    id: joint_286
                                    objectName: "joint_286"
                                    position: Qt.vector3d(0, -0.105756, 0.249291)
                                }
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0538009, 0.0796177)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(0, 0.127501, 0.00671964)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(0, 0.146978, 0.000489286)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(0, 0.251631, -0.0616393)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(0, 0.11121, 0.01065)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(0, 0.417691, 0.0495369)
                                                Node {
                                                    id: joint_012
                                                    objectName: "joint_012"
                                                    position: Qt.vector3d(-8.76692e-07, -0.000150408, 0.101623)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0503422, 0.10052, 0.0478782)
                                                Node {
                                                    id: joint_014
                                                    objectName: "joint_014"
                                                    position: Qt.vector3d(0.00935963, 0.00605365, 0.0661236)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0503422, 0.100524, 0.0478782)
                                                Node {
                                                    id: joint_016
                                                    objectName: "joint_016"
                                                    position: Qt.vector3d(-0.00935963, 0.00605011, 0.0661236)
                                                }
                                            }
                                            Node {
                                                id: joint_064
                                                objectName: "joint_064"
                                                position: Qt.vector3d(0.114086, 0.270279, -0.101341)
                                                Node {
                                                    id: joint_065
                                                    objectName: "joint_065"
                                                    position: Qt.vector3d(0.0386803, 0.0403374, -0.0413179)
                                                    Node {
                                                        id: joint_066
                                                        objectName: "joint_066"
                                                        position: Qt.vector3d(0.0342304, -0.0979045, -0.026)
                                                        Node {
                                                            id: joint_067
                                                            objectName: "joint_067"
                                                            position: Qt.vector3d(0.0270536, -0.0869203, -0.0173286)
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(0.0958036, -0.0726784, 0.0416429)
                                                            }
                                                            Node {
                                                                id: joint_069
                                                                objectName: "joint_069"
                                                                position: Qt.vector3d(0.0439232, -0.0964643, 0.0723679)
                                                            }
                                                            Node {
                                                                id: joint_070
                                                                objectName: "joint_070"
                                                                position: Qt.vector3d(-0.0209536, -0.122825, 0.0545107)
                                                            }
                                                            Node {
                                                                id: joint_071
                                                                objectName: "joint_071"
                                                                position: Qt.vector3d(0.107623, -0.0600158, -0.0194196)
                                                            }
                                                            Node {
                                                                id: joint_072
                                                                objectName: "joint_072"
                                                                position: Qt.vector3d(0.0875143, -0.058618, -0.0785964)
                                                            }
                                                            Node {
                                                                id: joint_073
                                                                objectName: "joint_073"
                                                                position: Qt.vector3d(0.0214875, -0.0799998, -0.107591)
                                                            }
                                                            Node {
                                                                id: joint_074
                                                                objectName: "joint_074"
                                                                position: Qt.vector3d(-0.0664947, -0.114955, -0.00267322)
                                                            }
                                                            Node {
                                                                id: joint_075
                                                                objectName: "joint_075"
                                                                position: Qt.vector3d(-0.0454607, -0.102104, -0.0758142)
                                                            }
                                                            Node {
                                                                id: joint_332
                                                                objectName: "joint_332"
                                                                position: Qt.vector3d(-0.0139653, -0.0442287, 0.00722349)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_076
                                                            objectName: "joint_076"
                                                            position: Qt.vector3d(0.0172893, -0.0672899, 0.0444679)
                                                            Node {
                                                                id: joint_342
                                                                objectName: "joint_342"
                                                                position: Qt.vector3d(-0.0215829, -0.0125563, -0.0222339)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_077
                                                            objectName: "joint_077"
                                                            position: Qt.vector3d(0.00337679, -0.0522524, -0.0588214)
                                                            Node {
                                                                id: joint_341
                                                                objectName: "joint_341"
                                                                position: Qt.vector3d(-0.0016884, -0.0148918, 0.0319892)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_078
                                                            objectName: "joint_078"
                                                            position: Qt.vector3d(0.0675428, -0.0317113, -0.0297357)
                                                            Node {
                                                                id: joint_340
                                                                objectName: "joint_340"
                                                                position: Qt.vector3d(-0.0138087, -0.0141024, 0.0148678)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_333
                                                            objectName: "joint_333"
                                                            position: Qt.vector3d(-0.0495981, -0.246273, 0.0317689)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_079
                                                        objectName: "joint_079"
                                                        position: Qt.vector3d(0.0538715, -0.0445159, -0.0284268)
                                                        Node {
                                                            id: joint_339
                                                            objectName: "joint_339"
                                                            position: Qt.vector3d(-0.0194078, -0.0177108, 0.0142134)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_334
                                                        objectName: "joint_334"
                                                        position: Qt.vector3d(-0.0931828, -0.364422, 0.0707778)
                                                    }
                                                }
                                                Node {
                                                    id: joint_311
                                                    objectName: "joint_311"
                                                    position: Qt.vector3d(-0.00988928, 0.00663539, -0.0336679)
                                                    Node {
                                                        id: joint_312
                                                        objectName: "joint_312"
                                                        position: Qt.vector3d(-0.0251036, 0.0604463, -0.0114143)
                                                    }
                                                    Node {
                                                        id: joint_346
                                                        objectName: "joint_346"
                                                        position: Qt.vector3d(0.0125518, -0.0302233, 0.00570714)
                                                    }
                                                }
                                                Node {
                                                    id: joint_313
                                                    objectName: "joint_313"
                                                    position: Qt.vector3d(0.0271518, 0.0180765, 0.0147946)
                                                    Node {
                                                        id: joint_314
                                                        objectName: "joint_314"
                                                        position: Qt.vector3d(0.0115768, 0.0684997, 3.03728e-05)
                                                    }
                                                    Node {
                                                        id: joint_345
                                                        objectName: "joint_345"
                                                        position: Qt.vector3d(-0.00578841, -0.0342494, -1.51822e-05)
                                                    }
                                                }
                                                Node {
                                                    id: joint_328
                                                    objectName: "joint_328"
                                                    position: Qt.vector3d(-0.0193401, -0.0201694, 0.0206589)
                                                }
                                            }
                                            Node {
                                                id: joint_080
                                                objectName: "joint_080"
                                                position: Qt.vector3d(-0.111109, 0.261705, 0.0844375)
                                                Node {
                                                    id: joint_081
                                                    objectName: "joint_081"
                                                    position: Qt.vector3d(-0.0200821, -0.103385, -0.00310894)
                                                    Node {
                                                        id: joint_082
                                                        objectName: "joint_082"
                                                        position: Qt.vector3d(0.0033125, -0.08084, -0.00761606)
                                                        Node {
                                                            id: joint_083
                                                            objectName: "joint_083"
                                                            position: Qt.vector3d(0.0164982, -0.076414, 0.00978572)
                                                        }
                                                        Node {
                                                            id: joint_084
                                                            objectName: "joint_084"
                                                            position: Qt.vector3d(0.0214411, -0.0229964, 0.0343857)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_085
                                                        objectName: "joint_085"
                                                        position: Qt.vector3d(0.0102357, -0.0810577, -0.0352143)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_086
                                                objectName: "joint_086"
                                                position: Qt.vector3d(0.0645286, 0.290141, 0.120643)
                                                Node {
                                                    id: joint_087
                                                    objectName: "joint_087"
                                                    position: Qt.vector3d(0.0237357, -0.0819569, 0.0247893)
                                                }
                                            }
                                            Node {
                                                id: joint_088
                                                objectName: "joint_088"
                                                position: Qt.vector3d(-0.0645286, 0.29014, 0.120643)
                                                Node {
                                                    id: joint_089
                                                    objectName: "joint_089"
                                                    position: Qt.vector3d(-0.0237357, -0.0819552, 0.0247893)
                                                }
                                            }
                                            Node {
                                                id: joint_090
                                                objectName: "joint_090"
                                                position: Qt.vector3d(0.111109, 0.261705, 0.0844375)
                                                Node {
                                                    id: joint_091
                                                    objectName: "joint_091"
                                                    position: Qt.vector3d(0.0200804, -0.103385, -0.00310894)
                                                    Node {
                                                        id: joint_092
                                                        objectName: "joint_092"
                                                        position: Qt.vector3d(-0.00331073, -0.08084, -0.00761606)
                                                        Node {
                                                            id: joint_093
                                                            objectName: "joint_093"
                                                            position: Qt.vector3d(-0.0164982, -0.076414, 0.00978572)
                                                        }
                                                        Node {
                                                            id: joint_094
                                                            objectName: "joint_094"
                                                            position: Qt.vector3d(-0.0214411, -0.022998, 0.0343857)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_095
                                                        objectName: "joint_095"
                                                        position: Qt.vector3d(-0.0102339, -0.0810593, -0.0352143)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_096
                                                objectName: "joint_096"
                                                position: Qt.vector3d(3.57143e-06, 0.291662, 0.141657)
                                                Node {
                                                    id: joint_097
                                                    objectName: "joint_097"
                                                    position: Qt.vector3d(0, -0.0798411, 0.0297893)
                                                }
                                            }
                                            Node {
                                                id: joint_098
                                                objectName: "joint_098"
                                                position: Qt.vector3d(0, 0.319968, 0.02535)
                                                Node {
                                                    id: joint_099
                                                    objectName: "joint_099"
                                                    position: Qt.vector3d(0, 0.0327791, 0)
                                                    Node {
                                                        id: joint_100
                                                        objectName: "joint_100"
                                                        position: Qt.vector3d(0, 0.0327797, 0)
                                                        Node {
                                                            id: joint_101
                                                            objectName: "joint_101"
                                                            position: Qt.vector3d(0, 0.030932, 0)
                                                            Node {
                                                                id: joint_102
                                                                objectName: "joint_102"
                                                                position: Qt.vector3d(0, 0.0309323, 0)
                                                                Node {
                                                                    id: joint_103
                                                                    objectName: "joint_103"
                                                                    position: Qt.vector3d(0, 0.030932, 0)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_104
                                                objectName: "joint_104"
                                                position: Qt.vector3d(0.000621429, 0.330205, 0.0779875)
                                            }
                                            Node {
                                                id: joint_105
                                                objectName: "joint_105"
                                                position: Qt.vector3d(0.0114643, 0.00443418, 0.1302)
                                            }
                                            Node {
                                                id: joint_106
                                                objectName: "joint_106"
                                                position: Qt.vector3d(-0.0114643, 0.00443418, 0.1302)
                                            }
                                            Node {
                                                id: joint_107
                                                objectName: "joint_107"
                                                position: Qt.vector3d(1.78571e-06, 0.00456251, 0.132123)
                                            }
                                            Node {
                                                id: joint_108
                                                objectName: "joint_108"
                                                position: Qt.vector3d(0, 0.00168065, 0.112918)
                                            }
                                            Node {
                                                id: joint_109
                                                objectName: "joint_109"
                                                position: Qt.vector3d(0, 0.0117093, 0.114198)
                                            }
                                            Node {
                                                id: joint_110
                                                objectName: "joint_110"
                                                position: Qt.vector3d(-0.114086, 0.270279, -0.101341)
                                                Node {
                                                    id: joint_111
                                                    objectName: "joint_111"
                                                    position: Qt.vector3d(-0.0386803, 0.0403374, -0.0413179)
                                                    Node {
                                                        id: joint_112
                                                        objectName: "joint_112"
                                                        position: Qt.vector3d(-0.0342304, -0.0979045, -0.026)
                                                        Node {
                                                            id: joint_113
                                                            objectName: "joint_113"
                                                            position: Qt.vector3d(-0.0270518, -0.0869203, -0.0173286)
                                                            Node {
                                                                id: joint_114
                                                                objectName: "joint_114"
                                                                position: Qt.vector3d(-0.043925, -0.0964643, 0.0723679)
                                                            }
                                                            Node {
                                                                id: joint_115
                                                                objectName: "joint_115"
                                                                position: Qt.vector3d(0.0209518, -0.122825, 0.0545107)
                                                            }
                                                            Node {
                                                                id: joint_116
                                                                objectName: "joint_116"
                                                                position: Qt.vector3d(-0.107625, -0.0600158, -0.0194196)
                                                            }
                                                            Node {
                                                                id: joint_117
                                                                objectName: "joint_117"
                                                                position: Qt.vector3d(0.0454589, -0.102104, -0.0758142)
                                                            }
                                                            Node {
                                                                id: joint_118
                                                                objectName: "joint_118"
                                                                position: Qt.vector3d(-0.0214893, -0.0799998, -0.107591)
                                                            }
                                                            Node {
                                                                id: joint_119
                                                                objectName: "joint_119"
                                                                position: Qt.vector3d(-0.0875161, -0.0586164, -0.0785964)
                                                            }
                                                            Node {
                                                                id: joint_120
                                                                objectName: "joint_120"
                                                                position: Qt.vector3d(-0.0958054, -0.0726784, 0.0416411)
                                                            }
                                                            Node {
                                                                id: joint_121
                                                                objectName: "joint_121"
                                                                position: Qt.vector3d(0.0664929, -0.114955, -0.00267322)
                                                            }
                                                            Node {
                                                                id: joint_329
                                                                objectName: "joint_329"
                                                                position: Qt.vector3d(0.013966, -0.0442287, 0.00722345)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_122
                                                            objectName: "joint_122"
                                                            position: Qt.vector3d(-0.00337679, -0.0522505, -0.0588214)
                                                            Node {
                                                                id: joint_338
                                                                objectName: "joint_338"
                                                                position: Qt.vector3d(0.0016884, -0.0148912, 0.0319892)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_123
                                                            objectName: "joint_123"
                                                            position: Qt.vector3d(-0.0172893, -0.0672899, 0.0444679)
                                                            Node {
                                                                id: joint_337
                                                                objectName: "joint_337"
                                                                position: Qt.vector3d(0.0215829, -0.0125563, -0.0222339)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_124
                                                            objectName: "joint_124"
                                                            position: Qt.vector3d(-0.0675428, -0.0317113, -0.0297357)
                                                            Node {
                                                                id: joint_336
                                                                objectName: "joint_336"
                                                                position: Qt.vector3d(0.0138087, -0.0141024, 0.0148678)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_330
                                                            objectName: "joint_330"
                                                            position: Qt.vector3d(0.049595, -0.246275, 0.031769)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_125
                                                        objectName: "joint_125"
                                                        position: Qt.vector3d(-0.0538715, -0.0445159, -0.0284268)
                                                        Node {
                                                            id: joint_335
                                                            objectName: "joint_335"
                                                            position: Qt.vector3d(0.0194078, -0.0177108, 0.0142134)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_331
                                                        objectName: "joint_331"
                                                        position: Qt.vector3d(0.0931828, -0.364422, 0.0707778)
                                                    }
                                                }
                                                Node {
                                                    id: joint_315
                                                    objectName: "joint_315"
                                                    position: Qt.vector3d(-0.0271518, 0.0180765, 0.0147946)
                                                    Node {
                                                        id: joint_316
                                                        objectName: "joint_316"
                                                        position: Qt.vector3d(-0.0115768, 0.0684997, 3.03728e-05)
                                                    }
                                                    Node {
                                                        id: joint_344
                                                        objectName: "joint_344"
                                                        position: Qt.vector3d(0.00578839, -0.03425, -1.51822e-05)
                                                    }
                                                }
                                                Node {
                                                    id: joint_317
                                                    objectName: "joint_317"
                                                    position: Qt.vector3d(0.00988928, 0.00663539, -0.0336679)
                                                    Node {
                                                        id: joint_318
                                                        objectName: "joint_318"
                                                        position: Qt.vector3d(0.0251036, 0.0604463, -0.0114143)
                                                    }
                                                    Node {
                                                        id: joint_343
                                                        objectName: "joint_343"
                                                        position: Qt.vector3d(-0.0125518, -0.0302233, 0.00570714)
                                                    }
                                                }
                                                Node {
                                                    id: joint_327
                                                    objectName: "joint_327"
                                                    position: Qt.vector3d(0.0193401, -0.0201694, 0.0206589)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_031
                                        objectName: "joint_031"
                                        position: Qt.vector3d(-0.0176393, 0.22487, -0.0716696)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_033
                                                objectName: "joint_033"
                                                position: Qt.vector3d(-0.120698, -0.0250438, -0.00226607)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_035
                                                        objectName: "joint_035"
                                                        position: Qt.vector3d(-0.167133, -0.134133, 4.4265e-05)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.111422, -0.0894217, -0.00393176)
                                                            Node {
                                                                id: joint_040
                                                                objectName: "joint_040"
                                                                position: Qt.vector3d(-0.137516, -0.110278, 0.00297643)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.0916777, -0.0735183, 0.00198428)
                                                                    Node {
                                                                        id: joint_045
                                                                        objectName: "joint_045"
                                                                        position: Qt.vector3d(-0.0167816, -0.0526119, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00409467, -0.0121569, 0.0214393)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0257877, -0.0373772, 0.0299339)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0250625, -0.0291837, 0.0175796)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.0678439, -0.0458888, 0.0332768)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0400545, -0.0391681, -0.00216765)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0254543, -0.0186942, -0.00172438)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.0714293, -0.044658, 0.00933215)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.039441, -0.0388141, -0.00117142)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0292012, -0.0206518, -0.000807141)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.0657215, -0.0462847, -0.0114786)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.036503, -0.0386284, -0.00279704)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0257255, -0.0168259, -0.00117772)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0500778, -0.0508674, -0.0307304)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0268217, -0.0298007, -0.00246172)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0191422, -0.0142221, -0.000849783)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_063
                                                                    objectName: "joint_063"
                                                                    position: Qt.vector3d(-0.0916776, -0.0735188, 0.00198428)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_041
                                                                objectName: "joint_041"
                                                                position: Qt.vector3d(-0.0627015, -0.0502818, 0.00135712)
                                                            }
                                                            Node {
                                                                id: joint_042
                                                                objectName: "joint_042"
                                                                position: Qt.vector3d(-0.112087, -0.0898853, 0.00242603)
                                                            }
                                                            Node {
                                                                id: joint_043
                                                                objectName: "joint_043"
                                                                position: Qt.vector3d(-0.161473, -0.129489, 0.00349494)
                                                            }
                                                            Node {
                                                                id: joint_293
                                                                objectName: "joint_293"
                                                                position: Qt.vector3d(-0.203972, -0.135138, 0.00206964)
                                                                Node {
                                                                    id: joint_294
                                                                    objectName: "joint_294"
                                                                    position: Qt.vector3d(-0.0402122, 0.0463903, -0.000958928)
                                                                }
                                                                Node {
                                                                    id: joint_295
                                                                    objectName: "joint_295"
                                                                    position: Qt.vector3d(0.00411885, -0.00254508, -0.0737339)
                                                                }
                                                                Node {
                                                                    id: joint_296
                                                                    objectName: "joint_296"
                                                                    position: Qt.vector3d(-0.000336783, -0.00169441, 0.0699893)
                                                                }
                                                                Node {
                                                                    id: joint_297
                                                                    objectName: "joint_297"
                                                                    position: Qt.vector3d(0.0415098, -0.0478859, 0.000989288)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_298
                                                                objectName: "joint_298"
                                                                position: Qt.vector3d(-0.0604384, -0.0469366, 0.0716339)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.111422, -0.0894224, -0.00393176)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_036
                                                        objectName: "joint_036"
                                                        position: Qt.vector3d(-0.0891377, -0.0715373, 2.3612e-05)
                                                    }
                                                    Node {
                                                        id: joint_037
                                                        objectName: "joint_037"
                                                        position: Qt.vector3d(-0.144849, -0.116248, 3.83641e-05)
                                                        Node {
                                                            id: joint_292
                                                            objectName: "joint_292"
                                                            position: Qt.vector3d(-0.0428328, 0.0457448, 0.00042949)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_038
                                                        objectName: "joint_038"
                                                        position: Qt.vector3d(-0.20056, -0.160959, 5.31163e-05)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.120698, -0.0250438, -0.00226607)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_126
                                        objectName: "joint_126"
                                        position: Qt.vector3d(0.0176393, 0.22487, -0.0716696)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_128
                                                objectName: "joint_128"
                                                position: Qt.vector3d(0.120698, -0.0250438, -0.00226786)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_130
                                                        objectName: "joint_130"
                                                        position: Qt.vector3d(0.167133, -0.134133, 4.53464e-05)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.111422, -0.0894217, -0.00393105)
                                                            Node {
                                                                id: joint_135
                                                                objectName: "joint_135"
                                                                position: Qt.vector3d(0.137516, -0.110278, 0.00297535)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.0916777, -0.0735183, 0.00198357)
                                                                    Node {
                                                                        id: joint_140
                                                                        objectName: "joint_140"
                                                                        position: Qt.vector3d(0.0167816, -0.0526119, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00409467, -0.0121569, 0.0214393)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0257877, -0.0373772, 0.0299339)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0250625, -0.0291837, 0.0175796)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.0678439, -0.0458888, 0.0332768)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0400545, -0.0391681, -0.00216765)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0254543, -0.0186942, -0.00172438)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.0714293, -0.044658, 0.00933214)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.039441, -0.0388141, -0.00117143)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0292012, -0.0206518, -0.000807145)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0657215, -0.0462847, -0.0114786)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.036503, -0.0386284, -0.00279705)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0257255, -0.0168259, -0.00117772)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0500778, -0.0508674, -0.0307303)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.02682, -0.0298008, -0.00246217)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0191439, -0.0142219, -0.000849324)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_158
                                                                    objectName: "joint_158"
                                                                    position: Qt.vector3d(0.0916776, -0.0735188, 0.00198357)
                                                                }
                                                                Node {
                                                                    id: joint_321
                                                                    objectName: "joint_321"
                                                                    position: Qt.vector3d(0.0450005, -0.0141802, -0.000905714)
                                                                    Node {
                                                                        id: joint_322
                                                                        objectName: "joint_322"
                                                                        position: Qt.vector3d(0.0616676, 0.0357103, -0.000958932)
                                                                        Node {
                                                                            id: joint_350
                                                                            objectName: "joint_350"
                                                                            position: Qt.vector3d(-0.0343018, -0.0111489, 0.00047946)
                                                                        }
                                                                        Node {
                                                                            id: joint_354
                                                                            objectName: "joint_354"
                                                                            position: Qt.vector3d(-1.28785, -0.0111489, 0.00047946)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_323
                                                                        objectName: "joint_323"
                                                                        position: Qt.vector3d(0.0173366, -0.013225, -0.0737339)
                                                                        Node {
                                                                            id: joint_349
                                                                            objectName: "joint_349"
                                                                            position: Qt.vector3d(-0.0344332, -0.0216138, 0.0151222)
                                                                        }
                                                                        Node {
                                                                            id: joint_353
                                                                            objectName: "joint_353"
                                                                            position: Qt.vector3d(-1.19906, -0.0216138, 0.0151222)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_324
                                                                        objectName: "joint_324"
                                                                        position: Qt.vector3d(0.0217922, -0.0123743, 0.0699893)
                                                                        Node {
                                                                            id: joint_348
                                                                            objectName: "joint_348"
                                                                            position: Qt.vector3d(-0.0333206, -0.0221721, -0.0136985)
                                                                        }
                                                                        Node {
                                                                            id: joint_352
                                                                            objectName: "joint_352"
                                                                            position: Qt.vector3d(-1.20908, -0.0221721, -0.0136985)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_325
                                                                        objectName: "joint_325"
                                                                        position: Qt.vector3d(-0.0200544, -0.0585658, 0.000989284)
                                                                        Node {
                                                                            id: joint_347
                                                                            objectName: "joint_347"
                                                                            position: Qt.vector3d(-0.0256666, -0.0473411, -0.000494642)
                                                                        }
                                                                        Node {
                                                                            id: joint_351
                                                                            objectName: "joint_351"
                                                                            position: Qt.vector3d(-1.13304, -0.0473411, -0.000494642)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_136
                                                                objectName: "joint_136"
                                                                position: Qt.vector3d(0.0627017, -0.0502821, 0.00135664)
                                                                Node {
                                                                    id: joint_326
                                                                    objectName: "joint_326"
                                                                    position: Qt.vector3d(-0.00226351, 0.00334576, 0.0702773)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_137
                                                                objectName: "joint_137"
                                                                position: Qt.vector3d(0.112087, -0.0898856, 0.00242516)
                                                            }
                                                            Node {
                                                                id: joint_138
                                                                objectName: "joint_138"
                                                                position: Qt.vector3d(0.161473, -0.129489, 0.00349368)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.111422, -0.0894224, -0.00393105)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_131
                                                        objectName: "joint_131"
                                                        position: Qt.vector3d(0.0891377, -0.0715373, 2.41867e-05)
                                                    }
                                                    Node {
                                                        id: joint_132
                                                        objectName: "joint_132"
                                                        position: Qt.vector3d(0.144849, -0.116248, 3.93007e-05)
                                                        Node {
                                                            id: joint_320
                                                            objectName: "joint_320"
                                                            position: Qt.vector3d(0.0428326, 0.0457448, 0.000430346)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_133
                                                        objectName: "joint_133"
                                                        position: Qt.vector3d(0.20056, -0.160959, 5.44148e-05)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.120698, -0.0250438, -0.00226607)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_165
                                        objectName: "joint_165"
                                        position: Qt.vector3d(0, 0.0460152, -0.0841134)
                                        Node {
                                            id: joint_166
                                            objectName: "joint_166"
                                            position: Qt.vector3d(0.0698135, 0.0648979, 0.0658874)
                                        }
                                        Node {
                                            id: joint_169
                                            objectName: "joint_169"
                                            position: Qt.vector3d(0.0726585, -0.053183, 0.0551407)
                                            Node {
                                                id: joint_170
                                                objectName: "joint_170"
                                                position: Qt.vector3d(0.0101814, 0.0134995, 0.122469)
                                            }
                                        }
                                        Node {
                                            id: joint_171
                                            objectName: "joint_171"
                                            position: Qt.vector3d(-0.0698135, 0.0648979, 0.0658874)
                                        }
                                        Node {
                                            id: joint_174
                                            objectName: "joint_174"
                                            position: Qt.vector3d(-0.0726585, -0.053183, 0.0551407)
                                            Node {
                                                id: joint_175
                                                objectName: "joint_175"
                                                position: Qt.vector3d(-0.0101814, 0.0134995, 0.122469)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_167
                                        objectName: "joint_167"
                                        position: Qt.vector3d(0.0805438, 0.103417, 0.0933373)
                                        Node {
                                            id: joint_168
                                            objectName: "joint_168"
                                            position: Qt.vector3d(0.00199496, -0.0970764, 0.000887104)
                                        }
                                        Node {
                                            id: joint_299
                                            objectName: "joint_299"
                                            position: Qt.vector3d(0.0113651, 0.00790078, 0.0178859)
                                        }
                                    }
                                    Node {
                                        id: joint_172
                                        objectName: "joint_172"
                                        position: Qt.vector3d(-0.0805438, 0.103417, 0.0933373)
                                        Node {
                                            id: joint_173
                                            objectName: "joint_173"
                                            position: Qt.vector3d(-0.00199499, -0.0970764, 0.000887104)
                                        }
                                        Node {
                                            id: joint_300
                                            objectName: "joint_300"
                                            position: Qt.vector3d(-0.0113651, 0.00790078, 0.0178859)
                                        }
                                    }
                                    Node {
                                        id: joint_201
                                        objectName: "joint_201"
                                        position: Qt.vector3d(0.0405839, 0.0585844, -0.126784)
                                        Node {
                                            id: joint_202
                                            objectName: "joint_202"
                                            position: Qt.vector3d(0.023044, -0.0301792, -0.050358)
                                            Node {
                                                id: joint_203
                                                objectName: "joint_203"
                                                position: Qt.vector3d(0.0209894, -0.0261895, -0.028271)
                                                Node {
                                                    id: joint_204
                                                    objectName: "joint_204"
                                                    position: Qt.vector3d(0.021907, -0.0200251, -0.0271588)
                                                    Node {
                                                        id: joint_205
                                                        objectName: "joint_205"
                                                        position: Qt.vector3d(0.0225008, -0.014693, -0.0262471)
                                                        Node {
                                                            id: joint_206
                                                            objectName: "joint_206"
                                                            position: Qt.vector3d(0.0228238, -0.0101192, -0.0255182)
                                                            Node {
                                                                id: joint_207
                                                                objectName: "joint_207"
                                                                position: Qt.vector3d(0.0229291, -0.00622899, -0.0249544)
                                                                Node {
                                                                    id: joint_208
                                                                    objectName: "joint_208"
                                                                    position: Qt.vector3d(0.0228696, -0.00294876, -0.0245379)
                                                                    Node {
                                                                        id: joint_209
                                                                        objectName: "joint_209"
                                                                        position: Qt.vector3d(0.0226982, -0.000203814, -0.0242512)
                                                                        Node {
                                                                            id: joint_210
                                                                            objectName: "joint_210"
                                                                            position: Qt.vector3d(0.0224681, 0.00208024, -0.0240765)
                                                                            Node {
                                                                                id: joint_211
                                                                                objectName: "joint_211"
                                                                                position: Qt.vector3d(0.0222321, 0.00397709, -0.0239962)
                                                                                Node {
                                                                                    id: joint_212
                                                                                    objectName: "joint_212"
                                                                                    position: Qt.vector3d(0.0220432, 0.00556183, -0.0239925)
                                                                                    Node {
                                                                                        id: joint_213
                                                                                        objectName: "joint_213"
                                                                                        position: Qt.vector3d(0.0219544, 0.00690801, -0.0240478)
                                                                                        Node {
                                                                                            id: joint_214
                                                                                            objectName: "joint_214"
                                                                                            position: Qt.vector3d(0.0220188, 0.00809016, -0.0241443)
                                                                                            Node {
                                                                                                id: joint_215
                                                                                                objectName: "joint_215"
                                                                                                position: Qt.vector3d(0.0222892, 0.00918252, -0.0242645)
                                                                                                Node {
                                                                                                    id: joint_216
                                                                                                    objectName: "joint_216"
                                                                                                    position: Qt.vector3d(0.0228187, 0.0102598, -0.0243904)
                                                                                                    Node {
                                                                                                        id: joint_217
                                                                                                        objectName: "joint_217"
                                                                                                        position: Qt.vector3d(0.0236602, 0.0113953, -0.0245047)
                                                                                                        Node {
                                                                                                            id: joint_218
                                                                                                            objectName: "joint_218"
                                                                                                            position: Qt.vector3d(0.0248667, 0.0126643, -0.0245894)
                                                                                                            Node {
                                                                                                                id: joint_219
                                                                                                                objectName: "joint_219"
                                                                                                                position: Qt.vector3d(0.0264913, 0.0141404, -0.0246268)
                                                                                                                Node {
                                                                                                                    id: joint_220
                                                                                                                    objectName: "joint_220"
                                                                                                                    position: Qt.vector3d(0.0285869, 0.0158982, -0.0245996)
                                                                                                                    Node {
                                                                                                                        id: joint_221
                                                                                                                        objectName: "joint_221"
                                                                                                                        position: Qt.vector3d(0.0312064, 0.0180119, -0.0244896)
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
                                    }
                                    Node {
                                        id: joint_222
                                        objectName: "joint_222"
                                        position: Qt.vector3d(-0.0405839, 0.0585844, -0.126784)
                                        Node {
                                            id: joint_223
                                            objectName: "joint_223"
                                            position: Qt.vector3d(-0.023044, -0.0301792, -0.050358)
                                            Node {
                                                id: joint_224
                                                objectName: "joint_224"
                                                position: Qt.vector3d(-0.0209894, -0.0261895, -0.028271)
                                                Node {
                                                    id: joint_225
                                                    objectName: "joint_225"
                                                    position: Qt.vector3d(-0.021907, -0.0200251, -0.0271588)
                                                    Node {
                                                        id: joint_226
                                                        objectName: "joint_226"
                                                        position: Qt.vector3d(-0.0225008, -0.014693, -0.0262471)
                                                        Node {
                                                            id: joint_227
                                                            objectName: "joint_227"
                                                            position: Qt.vector3d(-0.0228238, -0.0101192, -0.0255182)
                                                            Node {
                                                                id: joint_228
                                                                objectName: "joint_228"
                                                                position: Qt.vector3d(-0.0229291, -0.00622899, -0.0249544)
                                                                Node {
                                                                    id: joint_229
                                                                    objectName: "joint_229"
                                                                    position: Qt.vector3d(-0.0228696, -0.00294876, -0.0245379)
                                                                    Node {
                                                                        id: joint_230
                                                                        objectName: "joint_230"
                                                                        position: Qt.vector3d(-0.0226982, -0.000203814, -0.0242512)
                                                                        Node {
                                                                            id: joint_231
                                                                            objectName: "joint_231"
                                                                            position: Qt.vector3d(-0.0224681, 0.00208024, -0.0240765)
                                                                            Node {
                                                                                id: joint_232
                                                                                objectName: "joint_232"
                                                                                position: Qt.vector3d(-0.0222321, 0.00397709, -0.0239962)
                                                                                Node {
                                                                                    id: joint_233
                                                                                    objectName: "joint_233"
                                                                                    position: Qt.vector3d(-0.0220432, 0.00556183, -0.0239925)
                                                                                    Node {
                                                                                        id: joint_234
                                                                                        objectName: "joint_234"
                                                                                        position: Qt.vector3d(-0.0219544, 0.00690801, -0.0240478)
                                                                                        Node {
                                                                                            id: joint_235
                                                                                            objectName: "joint_235"
                                                                                            position: Qt.vector3d(-0.0220188, 0.00809016, -0.0241443)
                                                                                            Node {
                                                                                                id: joint_236
                                                                                                objectName: "joint_236"
                                                                                                position: Qt.vector3d(-0.0222892, 0.00918252, -0.0242645)
                                                                                                Node {
                                                                                                    id: joint_237
                                                                                                    objectName: "joint_237"
                                                                                                    position: Qt.vector3d(-0.0228187, 0.0102598, -0.0243904)
                                                                                                    Node {
                                                                                                        id: joint_238
                                                                                                        objectName: "joint_238"
                                                                                                        position: Qt.vector3d(-0.0236602, 0.0113953, -0.0245047)
                                                                                                        Node {
                                                                                                            id: joint_239
                                                                                                            objectName: "joint_239"
                                                                                                            position: Qt.vector3d(-0.0248667, 0.0126643, -0.0245894)
                                                                                                            Node {
                                                                                                                id: joint_240
                                                                                                                objectName: "joint_240"
                                                                                                                position: Qt.vector3d(-0.0264913, 0.0141404, -0.0246268)
                                                                                                                Node {
                                                                                                                    id: joint_241
                                                                                                                    objectName: "joint_241"
                                                                                                                    position: Qt.vector3d(-0.0285869, 0.0158982, -0.0245996)
                                                                                                                    Node {
                                                                                                                        id: joint_242
                                                                                                                        objectName: "joint_242"
                                                                                                                        position: Qt.vector3d(-0.0312064, 0.0180119, -0.0244896)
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
                                    }
                                    Node {
                                        id: joint_291
                                        objectName: "joint_291"
                                        position: Qt.vector3d(-0.1304, 0.226484, -0.128329)
                                    }
                                    Node {
                                        id: joint_301
                                        objectName: "joint_301"
                                        position: Qt.vector3d(0, 0.257912, -0.123909)
                                        Node {
                                            id: joint_302
                                            objectName: "joint_302"
                                            position: Qt.vector3d(-0.00721786, -0.0781375, -0.0291571)
                                        }
                                        Node {
                                            id: joint_303
                                            objectName: "joint_303"
                                            position: Qt.vector3d(0.00721429, -0.0781394, -0.02915)
                                        }
                                    }
                                    Node {
                                        id: joint_304
                                        objectName: "joint_304"
                                        position: Qt.vector3d(0, 0.268244, -0.0121714)
                                    }
                                    Node {
                                        id: joint_305
                                        objectName: "joint_305"
                                        position: Qt.vector3d(0, 0.102707, 0.127516)
                                        Node {
                                            id: joint_306
                                            objectName: "joint_306"
                                            position: Qt.vector3d(0.0182232, -0.000942503, -0.00170892)
                                            Node {
                                                id: joint_357
                                                objectName: "joint_357"
                                                position: Qt.vector3d(-0.0307424, -0.00649289, 0.0254685)
                                            }
                                        }
                                        Node {
                                            id: joint_307
                                            objectName: "joint_307"
                                            position: Qt.vector3d(-0.018225, -0.000942503, -0.00170892)
                                            Node {
                                                id: joint_356
                                                objectName: "joint_356"
                                                position: Qt.vector3d(0.0307433, -0.00649289, 0.0254685)
                                            }
                                        }
                                        Node {
                                            id: joint_308
                                            objectName: "joint_308"
                                            position: Qt.vector3d(0, -0.0165198, 0.00492322)
                                            Node {
                                                id: joint_309
                                                objectName: "joint_309"
                                                position: Qt.vector3d(0, -0.052071, 0.0260321)
                                                Node {
                                                    id: joint_310
                                                    objectName: "joint_310"
                                                    position: Qt.vector3d(0, -0.0552177, 0.00581966)
                                                }
                                            }
                                            Node {
                                                id: joint_355
                                                objectName: "joint_355"
                                                position: Qt.vector3d(0, -0.0262775, 0.0126464)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_319
                                        objectName: "joint_319"
                                        position: Qt.vector3d(0.1304, 0.226484, -0.128329)
                                    }
                                }
                            }
                            Node {
                                id: joint_287
                                objectName: "joint_287"
                                position: Qt.vector3d(-0.0831232, 0.142182, 0.109382)
                                Node {
                                    id: joint_288
                                    objectName: "joint_288"
                                    position: Qt.vector3d(-0.0100893, -0.0702895, 0.00962321)
                                }
                            }
                            Node {
                                id: joint_289
                                objectName: "joint_289"
                                position: Qt.vector3d(0.0831232, 0.142182, 0.109382)
                                Node {
                                    id: joint_290
                                    objectName: "joint_290"
                                    position: Qt.vector3d(0.0100893, -0.0702895, 0.00962321)
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: joint_159
                objectName: "joint_159"
                position: Qt.vector3d(-0.183286, 0, -0.0170554)
                Node {
                    id: joint_160
                    objectName: "joint_160"
                    position: Qt.vector3d(0, 0.282912, 0)
                    Node {
                        id: joint_161
                        objectName: "joint_161"
                        position: Qt.vector3d(0.0287349, -0.179951, 0.165784)
                    }
                }
            }
            Node {
                id: joint_162
                objectName: "joint_162"
                position: Qt.vector3d(0.183286, 0, -0.0170554)
                Node {
                    id: joint_163
                    objectName: "joint_163"
                    position: Qt.vector3d(0, 0.282912, 0)
                    Node {
                        id: joint_164
                        objectName: "joint_164"
                        position: Qt.vector3d(-0.0287349, -0.179951, 0.165784)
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
            skin: skin516
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget375,
                happy_eyes_morphtarget376,
                focus_eyes_morphtarget377,
                talk_open_morphtarget,
                laugh_morphtarget,
                smile_morphtarget,
                talk_wide_morphtarget,
                talk_round_morphtarget
            ]
        }
        Model {
            id: part_1
            objectName: "part_1"
            source: "meshes/part_1_mesh.mesh"
            skin: skin516
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget390,
                laugh_morphtarget391,
                smile_morphtarget392,
                talk_wide_morphtarget393,
                talk_round_morphtarget394
            ]
        }
        Model {
            id: cutout_2
            objectName: "cutout_2"
            source: "meshes/cutout_2_mesh.mesh"
            skin: skin516
            materials: [
                cutout_2_material
            ]
            morphTargets: [
                blink_morphtarget399,
                happy_eyes_morphtarget400,
                focus_eyes_morphtarget401,
                talk_open_morphtarget402,
                laugh_morphtarget403,
                smile_morphtarget404,
                talk_wide_morphtarget405,
                talk_round_morphtarget406
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin516
            materials: [
                part_3_material
            ]
            morphTargets: [
                blink_morphtarget411,
                happy_eyes_morphtarget412,
                focus_eyes_morphtarget413,
                talk_open_morphtarget414,
                laugh_morphtarget415,
                smile_morphtarget416,
                talk_wide_morphtarget417,
                talk_round_morphtarget418
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin516
            materials: [
                part_4_material
            ]
        }
        Model {
            id: blend_5
            objectName: "blend_5"
            source: "meshes/blend_5_mesh.mesh"
            skin: skin516
            materials: [
                blend_5_material
            ]
        }
        Model {
            id: blend_6
            objectName: "blend_6"
            source: "meshes/blend_6_mesh.mesh"
            skin: skin516
            materials: [
                blend_6_material
            ]
            morphTargets: [
                blink_morphtarget431,
                happy_eyes_morphtarget432,
                focus_eyes_morphtarget433,
                talk_open_morphtarget434,
                laugh_morphtarget435,
                smile_morphtarget436,
                talk_wide_morphtarget437,
                talk_round_morphtarget438
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin516
            materials: [
                part_7_material
            ]
            morphTargets: [
                blink_morphtarget443,
                happy_eyes_morphtarget444,
                focus_eyes_morphtarget445,
                talk_open_morphtarget446,
                laugh_morphtarget447,
                smile_morphtarget448,
                talk_wide_morphtarget449,
                talk_round_morphtarget450
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin516
            materials: [
                part_8_material
            ]
            morphTargets: [
                blink_morphtarget455,
                happy_eyes_morphtarget456,
                focus_eyes_morphtarget457,
                talk_open_morphtarget458,
                laugh_morphtarget459,
                smile_morphtarget460,
                talk_wide_morphtarget461,
                talk_round_morphtarget462
            ]
        }
        Model {
            id: part_9
            objectName: "part_9"
            source: "meshes/part_9_mesh.mesh"
            skin: skin516
            materials: [
                part_9_material
            ]
            morphTargets: [
                blink_morphtarget467,
                happy_eyes_morphtarget468,
                focus_eyes_morphtarget469,
                talk_open_morphtarget470,
                laugh_morphtarget471,
                smile_morphtarget472,
                talk_wide_morphtarget473,
                talk_round_morphtarget474
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin516
            materials: [
                part_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin516
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin516
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin516
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin516
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin516
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin516
            materials: [
                part_17_material
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin516
            materials: [
                part_18_material
            ]
        }
        Model {
            id: part_19
            objectName: "part_19"
            source: "meshes/part_19_mesh.mesh"
            skin: skin516
            materials: [
                part_19_material
            ]
        }
    }

    // Animations:
}
