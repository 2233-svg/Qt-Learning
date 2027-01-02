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

    readonly property var rigHairChains: [[joint_129, joint_145], [joint_167, joint_168], [joint_170, joint_171]]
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
    property real avatarCenter: 1.269789
    property real avatarHeight: 2.845590
    property real avatarWidth: 1.550000

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData501: "maps/textureData501.png"
    property url textureData519: "maps/textureData519.png"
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
        source: node.textureData501
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData519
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
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget410
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget411
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget412
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget413
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget414
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget415
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget416
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_2_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget421
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget422
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget423
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget424
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget425
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget426
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget427
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget428
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_3_material
        objectName: "cutout_3"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: morphTarget
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget434
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget435
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget436
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget437
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget438
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget439
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget440
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_4_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: morphTarget445
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget446
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget447
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget448
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget449
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget450
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget451
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget452
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_5_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget457
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget458
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget459
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget460
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget461
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget462
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget463
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget464
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_6_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget469
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget470
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget471
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget472
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget473
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget474
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget475
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget476
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_7_material
        objectName: "part_7"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: blend_8_material
        objectName: "blend_8"
        baseColor: "#80ffffff"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_9_material
        objectName: "blend_9"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget489
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget490
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget491
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget492
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget493
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget494
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget495
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget496
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_10_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.992, 0.948, 0.915)
        shadowFloor: 0.785
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.048
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.950, 0.909)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.992, 0.948, 0.915)
        shadowFloor: 0.785
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.048
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.950, 0.909)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget397
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.125, 1.095, 1.045)
        shadowFloor: 0.780
        specularAmount: 0.097
        rimAmount: 0.068
        colorContrast: 1.087
        colorSaturation: 1.155
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.924, 0.863)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.050, 1.025, 1.005)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.580, 0.240)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.947)
        roughnessValue: 0.600
    }
    Skin {
        id: skin528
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
            joint_015,
            eye_r,
            joint_017,
            joint_018,
            joint_019,
            clavicle_l,
            joint_021,
            upper_arm_l,
            joint_023,
            joint_024,
            joint_025,
            joint_026,
            forearm_l,
            joint_028,
            joint_029,
            joint_030,
            joint_031,
            wrist_l,
            joint_033,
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
            joint_049,
            elbow_helper_l,
            joint_051,
            joint_052,
            joint_053,
            joint_054,
            joint_055,
            joint_056,
            joint_057,
            joint_058,
            joint_059,
            joint_060,
            joint_061,
            joint_062,
            joint_063,
            shoulder_helper_l,
            joint_065,
            clavicle_r,
            joint_067,
            upper_arm_r,
            joint_069,
            joint_070,
            joint_071,
            joint_072,
            forearm_r,
            joint_074,
            joint_075,
            joint_076,
            joint_077,
            wrist_r,
            joint_079,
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
            joint_095,
            elbow_helper_r,
            joint_097,
            joint_098,
            joint_099,
            joint_100,
            joint_101,
            joint_102,
            joint_103,
            joint_104,
            shoulder_helper_r,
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
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_207,
            joint_208,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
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
            joint_369,
            joint_370,
            joint_371,
            joint_372,
            joint_373,
            thigh_r,
            knee_r,
            ankle_r,
            joint_377,
            thigh_l,
            knee_l,
            ankle_l,
            joint_381,
            knee_helper_l,
            ankle_helper_l,
            joint_384,
            joint_385,
            knee_helper_r,
            ankle_helper_r,
            joint_388
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.22881, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.2536, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.43368, 0, 0, 1, 0.0592427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.47302, 0, 0, 1, -0.0166762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.47909, 0, 0, 1, -0.0190292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.60659, 0, 0, 1, -0.0257486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.75357, 0, 0, 1, -0.0262374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.0052, 0, 0, 1, 0.0354016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.11641, 0, 0, 1, 0.0247527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.51785, 0, 0, 1, -0.0242343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.5721e-07, 0, 1, 0, -2.51771, 0, 0, 1, -0.123599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0444555, 0, 1, 0, -2.229, 0, 0, 1, -0.00358875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.063705, 0, 1, 0, -2.23079, 0, 0, 1, -0.0889225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0633172, 0, 1, 0, -2.213, 0, 0, 1, -0.0506931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0444554, 0, 1, 0, -2.229, 0, 0, 1, -0.00358873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.063705, 0, 1, 0, -2.23079, 0, 0, 1, -0.0889224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0633174, 0, 1, 0, -2.213, 0, 0, 1, -0.0506931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176398, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176398, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.30547, 0, 1, 0, -1.81926, 0, 0, 1, 0.0446261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.227475, 0, 1, 0, -1.88185, 0, 0, 1, 0.0460603, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.283186, 0, 1, 0, -1.83714, 0, 0, 1, 0.0450359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.338897, 0, 1, 0, -1.79243, 0, 0, 1, 0.0440115, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416893, 0, 1, 0, -1.72984, 0, 0, 1, 0.0515864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.554409, 0, 1, 0, -1.61956, 0, 0, 1, 0.0486109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.490235, 0, 1, 0, -1.67102, 0, 0, 1, 0.0499995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.536073, 0, 1, 0, -1.63426, 0, 0, 1, 0.0490076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.581912, 0, 1, 0, -1.5975, 0, 0, 1, 0.0480158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.646086, 0, 1, 0, -1.54604, 0, 0, 1, 0.0466272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.662868, 0, 1, 0, -1.49343, 0, 0, 1, 0.0466272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.650182, 0, 1, 0, -1.53388, 0, 0, 1, 0.0251874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.675968, 0, 1, 0, -1.49651, 0, 0, 1, -0.00474712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.698392, 0, 1, 0, -1.46525, 0, 0, 1, -0.0223266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.71393, 0, 1, 0, -1.50015, 0, 0, 1, 0.0133506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753986, 0, 1, 0, -1.46098, 0, 0, 1, 0.0155185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.77944, 0, 1, 0, -1.44229, 0, 0, 1, 0.0172429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.717515, 0, 1, 0, -1.50138, 0, 0, 1, 0.0372945, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.756958, 0, 1, 0, -1.46257, 0, 0, 1, 0.0384654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.786158, 0, 1, 0, -1.44192, 0, 0, 1, 0.0392731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.711808, 0, 1, 0, -1.49976, 0, 0, 1, 0.058105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.748417, 0, 1, 0, -1.46115, 0, 0, 1, 0.0593682, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.774172, 0, 1, 0, -1.44433, 0, 0, 1, 0.0593713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.696165, 0, 1, 0, -1.49517, 0, 0, 1, 0.0773572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.723117, 0, 1, 0, -1.4654, 0, 0, 1, 0.0779593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.742272, 0, 1, 0, -1.45118, 0, 0, 1, 0.0773773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.646086, 0, 1, 0, -1.54604, 0, 0, 1, 0.0466271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416893, 0, 1, 0, -1.72984, 0, 0, 1, 0.0515864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219209, 0, 1, 0, -1.96863, 0, 0, 1, 0.0459884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.348018, 0, 1, 0, -1.8986, 0, 0, 1, 0.0555587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192924, 0, 1, 0, -1.90849, 0, 0, 1, -0.014312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290992, 0, 1, 0, -1.83035, 0, 0, 1, -0.0182334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169979, 0, 1, 0, -1.84195, 0, 0, 1, 0.0497285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262504, 0, 1, 0, -1.75211, 0, 0, 1, 0.0607026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192242, 0, 1, 0, -1.90485, 0, 0, 1, 0.112635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.300471, 0, 1, 0, -1.82277, 0, 0, 1, 0.13968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.472386, 0, 1, 0, -1.84403, 0, 0, 1, 0.0878914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.499785, 0, 1, 0, -1.86494, 0, 0, 1, 0.0906969, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.566369, 0, 1, 0, -1.85006, 0, 0, 1, 0.0595028, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.49056, 0, 1, 0, -1.87233, 0, 0, 1, 0.101969, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.526773, 0, 1, 0, -1.92419, 0, 0, 1, 0.142677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01764, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01764, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.305471, 0, 1, 0, -1.81926, 0, 0, 1, 0.0446262, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.227475, 0, 1, 0, -1.88185, 0, 0, 1, 0.0460601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.283186, 0, 1, 0, -1.83714, 0, 0, 1, 0.0450359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.338897, 0, 1, 0, -1.79243, 0, 0, 1, 0.0440117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.72984, 0, 0, 1, 0.0515854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.554409, 0, 1, 0, -1.61956, 0, 0, 1, 0.0486095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.490235, 0, 1, 0, -1.67102, 0, 0, 1, 0.0499982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.536074, 0, 1, 0, -1.63426, 0, 0, 1, 0.0490063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.581912, 0, 1, 0, -1.5975, 0, 0, 1, 0.0480143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.646087, 0, 1, 0, -1.54604, 0, 0, 1, 0.0466256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.662868, 0, 1, 0, -1.49343, 0, 0, 1, 0.0466256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.650182, 0, 1, 0, -1.53388, 0, 0, 1, 0.0251858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.675969, 0, 1, 0, -1.49651, 0, 0, 1, -0.00474883, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.698392, 0, 1, 0, -1.46525, 0, 0, 1, -0.0223283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.71393, 0, 1, 0, -1.50015, 0, 0, 1, 0.0133488, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753986, 0, 1, 0, -1.46098, 0, 0, 1, 0.0155166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.77944, 0, 1, 0, -1.44229, 0, 0, 1, 0.0172409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.717515, 0, 1, 0, -1.50138, 0, 0, 1, 0.0372927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.756958, 0, 1, 0, -1.46257, 0, 0, 1, 0.0384635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.786158, 0, 1, 0, -1.44192, 0, 0, 1, 0.0392711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.711808, 0, 1, 0, -1.49976, 0, 0, 1, 0.0581032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.748417, 0, 1, 0, -1.46115, 0, 0, 1, 0.0593663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.774172, 0, 1, 0, -1.44433, 0, 0, 1, 0.0593694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.696165, 0, 1, 0, -1.49517, 0, 0, 1, 0.0773555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.723118, 0, 1, 0, -1.4654, 0, 0, 1, 0.0779575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.742273, 0, 1, 0, -1.45118, 0, 0, 1, 0.0773754, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.646087, 0, 1, 0, -1.54604, 0, 0, 1, 0.0466256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.72984, 0, 0, 1, 0.0515854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219209, 0, 1, 0, -1.96863, 0, 0, 1, 0.0459884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.348018, 0, 1, 0, -1.8986, 0, 0, 1, 0.0555585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192924, 0, 1, 0, -1.90849, 0, 0, 1, -0.0143121, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.290993, 0, 1, 0, -1.83035, 0, 0, 1, -0.0182335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169979, 0, 1, 0, -1.84195, 0, 0, 1, 0.0497285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.262504, 0, 1, 0, -1.75211, 0, 0, 1, 0.0607027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192242, 0, 1, 0, -1.90485, 0, 0, 1, 0.112634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.300471, 0, 1, 0, -1.82277, 0, 0, 1, 0.13968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -1.9786, 0, 0, 1, -0.0492449, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -1.9139, 0, 0, 1, -0.106276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0977952, 0, 1, 0, -2.32517, 0, 0, 1, -0.106584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.60714e-07, 0, 1, 0, -2.12243, 0, 0, 1, -0.0859351, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.60714e-07, 0, 1, 0, -2.13264, 0, 0, 1, -0.0882742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115775, 0, 1, 0, -2.38483, 0, 0, 1, -0.0495528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145517, 0, 1, 0, -2.26711, 0, 0, 1, -0.0473592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14919, 0, 1, 0, -2.15063, 0, 0, 1, -0.0417229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128451, 0, 1, 0, -2.0429, 0, 0, 1, -0.0393493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116078, 0, 1, 0, -2.11441, 0, 0, 1, -0.0754536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.146695, 0, 1, 0, -2.36279, 0, 0, 1, 0.00267848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18256, 0, 1, 0, -2.27159, 0, 0, 1, 0.0177365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195527, 0, 1, 0, -2.17423, 0, 0, 1, 0.0186421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121708, 0, 1, 0, -2.42996, 0, 0, 1, 0.0603558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.141525, 0, 1, 0, -2.45485, 0, 0, 1, 0.0690155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161342, 0, 1, 0, -2.47974, 0, 0, 1, 0.0776753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177658, 0, 1, 0, -2.50771, 0, 0, 1, 0.0950686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193975, 0, 1, 0, -2.53568, 0, 0, 1, 0.112462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.121708, 0, 1, 0, -2.42996, 0, 0, 1, 0.0603558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.141525, 0, 1, 0, -2.45485, 0, 0, 1, 0.0690155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161342, 0, 1, 0, -2.47974, 0, 0, 1, 0.0776753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177659, 0, 1, 0, -2.50217, 0, 0, 1, 0.0950686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193976, 0, 1, 0, -2.5246, 0, 0, 1, 0.112462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -2.2024, 0, 0, 1, 0.237961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.06829, 0, 0, 1, 0.311458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -1.94591, 0, 0, 1, 0.395363, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.84281, 0, 0, 1, 0.501901, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -1.77419, 0, 0, 1, 0.641897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.21429e-07, 0, 1, 0, -1.68355, 0, 0, 1, 0.596387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0939458, 0, 1, 0, -1.89063, 0, 0, 1, 0.453005, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120685, 0, 1, 0, -1.98492, 0, 0, 1, 0.310831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1522, 0, 1, 0, -1.85779, 0, 0, 1, 0.411475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206201, 0, 1, 0, -1.76399, 0, 0, 1, 0.535755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174905, 0, 1, 0, -1.69024, 0, 0, 1, 0.512957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120686, 0, 1, 0, -1.98493, 0, 0, 1, 0.310831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152201, 0, 1, 0, -1.85779, 0, 0, 1, 0.411475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206202, 0, 1, 0, -1.76399, 0, 0, 1, 0.535755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174906, 0, 1, 0, -1.69024, 0, 0, 1, 0.512957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16961, 0, 1, 0, -2.11944, 0, 0, 1, 0.194709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189825, 0, 1, 0, -1.97886, 0, 0, 1, 0.244926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228958, 0, 1, 0, -1.85666, 0, 0, 1, 0.317481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.300031, 0, 1, 0, -1.75957, 0, 0, 1, 0.410844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.269467, 0, 1, 0, -1.69269, 0, 0, 1, 0.406733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169609, 0, 1, 0, -2.11944, 0, 0, 1, 0.194709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189824, 0, 1, 0, -1.97886, 0, 0, 1, 0.244926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228957, 0, 1, 0, -1.85665, 0, 0, 1, 0.317481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.300031, 0, 1, 0, -1.75957, 0, 0, 1, 0.410844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.269466, 0, 1, 0, -1.69269, 0, 0, 1, 0.406733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211713, 0, 1, 0, -1.91671, 0, 0, 1, 0.321692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171929, 0, 1, 0, -2.22962, 0, 0, 1, 0.0754806, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201833, 0, 1, 0, -2.10093, 0, 0, 1, 0.118813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231208, 0, 1, 0, -1.97066, 0, 0, 1, 0.162947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.294862, 0, 1, 0, -1.84799, 0, 0, 1, 0.206043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.398865, 0, 1, 0, -1.76062, 0, 0, 1, 0.24966, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.353399, 0, 1, 0, -1.70657, 0, 0, 1, 0.254019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17193, 0, 1, 0, -2.22962, 0, 0, 1, 0.0754806, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201833, 0, 1, 0, -2.10093, 0, 0, 1, 0.118813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231208, 0, 1, 0, -1.97066, 0, 0, 1, 0.162947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.294862, 0, 1, 0, -1.84799, 0, 0, 1, 0.206043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.398865, 0, 1, 0, -1.76062, 0, 0, 1, 0.249661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.3534, 0, 1, 0, -1.70657, 0, 0, 1, 0.254019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174486, 0, 1, 0, -2.35155, 0, 0, 1, 0.0738246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212315, 0, 1, 0, -2.21309, 0, 0, 1, 0.131114, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262366, 0, 1, 0, -2.10514, 0, 0, 1, 0.222877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174486, 0, 1, 0, -2.35155, 0, 0, 1, 0.0738246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212315, 0, 1, 0, -2.21308, 0, 0, 1, 0.131114, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.262366, 0, 1, 0, -2.10514, 0, 0, 1, 0.222876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -2.25674, 0, 0, 1, 0.264424, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -2.21863, 0, 0, 1, 0.343105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115775, 0, 1, 0, -2.38483, 0, 0, 1, -0.0495528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146695, 0, 1, 0, -2.36279, 0, 0, 1, 0.00267868, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18256, 0, 1, 0, -2.27159, 0, 0, 1, 0.0177367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195527, 0, 1, 0, -2.17423, 0, 0, 1, 0.0186423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145517, 0, 1, 0, -2.26711, 0, 0, 1, -0.0473591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14919, 0, 1, 0, -2.15063, 0, 0, 1, -0.041723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12845, 0, 1, 0, -2.0429, 0, 0, 1, -0.0393492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116078, 0, 1, 0, -2.11441, 0, 0, 1, -0.0754535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0172262, 0, 1, 0, -2.12817, 0, 0, 1, -0.102187, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0172263, 0, 1, 0, -2.12817, 0, 0, 1, -0.102187, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.03571e-06, 0, 1, 0, -2.12615, 0, 0, 1, -0.106819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0746679, 0, 1, 0, -2.2941, 0, 0, 1, -0.112441, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0282723, 0, 1, 0, -2.28835, 0, 0, 1, -0.12277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115383, 0, 1, 0, -2.27674, 0, 0, 1, -0.0922143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0746678, 0, 1, 0, -2.2941, 0, 0, 1, -0.112441, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0282723, 0, 1, 0, -2.28835, 0, 0, 1, -0.12277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115383, 0, 1, 0, -2.27674, 0, 0, 1, -0.0922143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00445075, 0, 1, 0, -2.4272, 0, 0, 1, -0.0939331, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0530243, 0, 1, 0, -2.37478, 0, 0, 1, -0.118019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0603217, 0, 1, 0, -2.31705, 0, 0, 1, -0.139802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0974225, 0, 1, 0, -2.31294, 0, 0, 1, -0.110671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0220194, 0, 1, 0, -2.37875, 0, 0, 1, -0.143961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0318053, 0, 1, 0, -2.3149, 0, 0, 1, -0.163109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0230813, 0, 1, 0, -2.37533, 0, 0, 1, -0.134889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0195877, 0, 1, 0, -2.31194, 0, 0, 1, -0.151397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0146619, 0, 1, 0, -2.29312, 0, 0, 1, -0.158352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.064813, 0, 1, 0, -2.33794, 0, 0, 1, -0.126663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0643899, 0, 1, 0, -2.29134, 0, 0, 1, -0.131343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123952, 0, 1, 0, -1.36974, 0, 0, 1, -0.0120727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157424, 0, 1, 0, -0.793219, 0, 0, 1, -0.0424695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.164919, 0, 0, 1, 0.0170556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15684, 0, 1, 0, -0.025371, 0, 0, 1, -0.196051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123952, 0, 1, 0, -1.35033, 0, 0, 1, 0.0515059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.793219, 0, 0, 1, -0.0424699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.164919, 0, 0, 1, 0.0170556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15684, 0, 1, 0, -0.025371, 0, 0, 1, -0.196051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116847, 0, 1, 0, -1.4276, 0, 0, 1, 0.0916405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127626, 0, 1, 0, -1.32635, 0, 0, 1, 0.0955228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116844, 0, 1, 0, -1.4276, 0, 0, 1, 0.0916405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127636, 0, 1, 0, -1.32635, 0, 0, 1, 0.0955229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174041, 0, 1, 0, -1.51879, 0, 0, 1, 0.0281545, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238458, 0, 1, 0, -1.3402, 0, 0, 1, 0.0227333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.263213, 0, 1, 0, -1.27375, 0, 0, 1, 0.0318847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.276234, 0, 1, 0, -1.17773, 0, 0, 1, 0.030191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.281914, 0, 1, 0, -1.07879, 0, 0, 1, 0.0247568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174041, 0, 1, 0, -1.51879, 0, 0, 1, 0.0281545, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.241661, 0, 1, 0, -1.38099, 0, 0, 1, 0.0710598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0813438, 0, 1, 0, -1.54975, 0, 0, 1, 0.0758158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0893209, 0, 1, 0, -1.52716, 0, 0, 1, 0.0885346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, 0, 0, 0, 1, 0.0170556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.164919, 0, 0, 1, 0.0170556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15684, 0, 1, 0, -0.025371, 0, 0, 1, -0.196051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, 0, 0, 0, 1, 0.0170556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.164919, 0, 0, 1, 0.0170556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15684, 0, 1, 0, -0.025371, 0, 0, 1, -0.196051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.79966, 0, 0, 1, 0.077908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0682621, 0, 1, 0, -1.86311, 0, 0, 1, 0.0134849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0751675, 0, 1, 0, -1.86508, 0, 0, 1, -0.0842941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0807046, 0, 1, 0, -1.76086, 0, 0, 1, -0.0964667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0710439, 0, 1, 0, -1.74765, 0, 0, 1, 0.0239927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.080999, 0, 1, 0, -1.76085, 0, 0, 1, -0.0957552, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0682621, 0, 1, 0, -1.86311, 0, 0, 1, 0.0134849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0751674, 0, 1, 0, -1.86508, 0, 0, 1, -0.0842941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0807046, 0, 1, 0, -1.76086, 0, 0, 1, -0.0964667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0710439, 0, 1, 0, -1.74765, 0, 0, 1, 0.0239927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0809991, 0, 1, 0, -1.76085, 0, 0, 1, -0.0957552, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0291755, 0, 1, 0, -2.28177, 0, 0, 1, -0.167966, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00407864, 0, 1, 0, -2.19784, 0, 0, 1, -0.108856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0572765, 0, 1, 0, -2.28245, 0, 0, 1, -0.145465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10039, 0, 1, 0, -2.27739, 0, 0, 1, -0.109182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0954141, 0, 1, 0, -2.28201, 0, 0, 1, -0.114345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0297236, 0, 1, 0, -2.13272, 0, 0, 1, -0.0484633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0248281, 0, 1, 0, -2.34364, 0, 0, 1, -0.126635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0672218, 0, 1, 0, -2.26804, 0, 0, 1, -0.134149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0655888, 0, 1, 0, -2.20589, 0, 0, 1, -0.118083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0231591, 0, 1, 0, -2.27837, 0, 0, 1, -0.15854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0116132, 0, 1, 0, -2.26952, 0, 0, 1, -0.163747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135652, 0, 1, 0, -2.07819, 0, 0, 1, -0.0825292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216082, 0, 1, 0, -2.01226, 0, 0, 1, 0.0381684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135519, 0, 1, 0, -1.83353, 0, 0, 1, -0.0627018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202027, 0, 1, 0, -2.12883, 0, 0, 1, 0.0243583, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158786, 0, 1, 0, -1.99574, 0, 0, 1, 0.0160766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0490622, 0, 1, 0, -2.02333, 0, 0, 1, -0.0383126, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202027, 0, 1, 0, -2.12883, 0, 0, 1, 0.0326396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158787, 0, 1, 0, -1.99574, 0, 0, 1, 0.0160763, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0490615, 0, 1, 0, -2.02333, 0, 0, 1, -0.0383128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.137882, 0, 1, 0, -2.0767, 0, 0, 1, -0.0808358, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216081, 0, 1, 0, -2.01226, 0, 0, 1, 0.0381689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13552, 0, 1, 0, -1.83353, 0, 0, 1, -0.0627025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1695, 0, 1, 0, -2.49095, 0, 0, 1, 0.0863719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131428, 0, 1, 0, -2.43862, 0, 0, 1, 0.0457875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0875796, 0, 1, 0, -2.3871, 0, 0, 1, 0.0454418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0560196, 0, 1, 0, -2.34746, 0, 0, 1, 0.0316503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1695, 0, 1, 0, -2.49372, 0, 0, 1, 0.0863719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131427, 0, 1, 0, -2.42846, 0, 0, 1, 0.0457875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0875798, 0, 1, 0, -2.3871, 0, 0, 1, 0.0454418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0560201, 0, 1, 0, -2.34747, 0, 0, 1, 0.0316503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18729, 0, 1, 0, -2.15911, 0, 0, 1, 0.0852321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105133, 0, 1, 0, -1.95922, 0, 0, 1, -0.0312052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18729, 0, 1, 0, -2.15911, 0, 0, 1, 0.0852322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105133, 0, 1, 0, -1.95923, 0, 0, 1, -0.0312053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.67857e-08, 0, 1, 0, -2.19957, 0, 0, 1, 0.303765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.84524e-08, 0, 1, 0, -2.14875, 0, 0, 1, 0.120176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254227, 0, 1, 0, -1.79079, 0, 0, 1, 0.183145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.114508, 0, 1, 0, -1.6231, 0, 0, 1, 0.0839373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.121868, 0, 1, 0, -1.61604, 0, 0, 1, -0.00132804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0728051, 0, 1, 0, -1.67434, 0, 0, 1, -0.0681597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254227, 0, 1, 0, -1.79079, 0, 0, 1, 0.183145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.114508, 0, 1, 0, -1.6231, 0, 0, 1, 0.0839371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121867, 0, 1, 0, -1.61604, 0, 0, 1, -0.00132832, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.072805, 0, 1, 0, -1.67434, 0, 0, 1, -0.0681595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201061, 0, 1, 0, -1.79139, 0, 0, 1, 0.271828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201062, 0, 1, 0, -1.79139, 0, 0, 1, 0.271827, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11808, 0, 1, 0, -1.63262, 0, 0, 1, 0.111907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.114581, 0, 1, 0, -1.59615, 0, 0, 1, 0.0580085, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133024, 0, 1, 0, -1.79245, 0, 0, 1, 0.355035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0629084, 0, 1, 0, -1.62471, 0, 0, 1, 0.126317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-07, 0, 1, 0, -1.78584, 0, 0, 1, 0.443281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200769, 0, 1, 0, -1.88563, 0, 0, 1, 0.283309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143221, 0, 1, 0, -1.74589, 0, 0, 1, 0.130889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112946, 0, 1, 0, -1.58479, 0, 0, 1, 0.0539502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.85967e-07, 0, 1, 0, -1.2768, 0, 0, 1, -0.285064, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133025, 0, 1, 0, -1.79245, 0, 0, 1, 0.355035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0629085, 0, 1, 0, -1.62471, 0, 0, 1, 0.126318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -5.40521e-07, 0, 1, 0, -1.48286, 0, 0, 1, -0.0060104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.046973, 0, 1, 0, -1.86299, 0, 0, 1, 0.424184, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.54755e-07, 0, 1, 0, -1.68988, 0, 0, 1, 0.237338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.237341, 0, 1, 0, -2.05117, 0, 0, 1, 0.176995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.237341, 0, 1, 0, -2.05117, 0, 0, 1, 0.176995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.27927e-07, 0, 1, 0, -1.44798, 0, 0, 1, 0.17965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.27927e-07, 0, 1, 0, -1.44798, 0, 0, 1, 0.17965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.39127e-07, 0, 1, 0, -1.42055, 0, 0, 1, 0.248874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.02593e-07, 0, 1, 0, -1.3864, 0, 0, 1, 0.308095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.08244e-07, 0, 1, 0, -1.34612, 0, 0, 1, 0.359432, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 4.70209e-08, 0, 1, 0, -1.30032, 0, 0, 1, 0.404824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.08884e-08, 0, 1, 0, -1.24962, 0, 0, 1, 0.446029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.1651e-09, 0, 1, 0, -1.19463, 0, 0, 1, 0.484622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.31275e-08, 0, 1, 0, -1.13599, 0, 0, 1, 0.522001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.19632e-08, 0, 1, 0, -1.07434, 0, 0, 1, 0.55938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.61292e-09, 0, 1, 0, -1.01034, 0, 0, 1, 0.597793, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.99399e-09, 0, 1, 0, -0.944642, 0, 0, 1, 0.638093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -0.877918, 0, 0, 1, 0.680953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 4.98998e-10, 0, 1, 0, -0.810847, 0, 0, 1, 0.726864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.34345e-09, 0, 1, 0, -0.744119, 0, 0, 1, 0.776136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.35024e-09, 0, 1, 0, -0.678433, 0, 0, 1, 0.828898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.32064e-09, 0, 1, 0, -0.614497, 0, 0, 1, 0.8851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.03036e-09, 0, 1, 0, -0.553029, 0, 0, 1, 0.944509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76845e-09, 0, 1, 0, -0.494755, 0, 0, 1, 1.00671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.13473e-08, 0, 1, 0, -0.440413, 0, 0, 1, 1.07111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.60012e-08, 0, 1, 0, -0.390747, 0, 0, 1, 1.13694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48049e-07, 0, 1, 0, -0.346513, 0, 0, 1, 1.20324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.55832e-07, 0, 1, 0, -0.308476, 0, 0, 1, 1.26886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 4.08718e-07, 0, 1, 0, -0.27741, 0, 0, 1, 1.33251, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102152, 0, 1, 0, -1.81542, 0, 0, 1, -0.146494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.146986, 0, 1, 0, -1.81446, 0, 0, 1, -0.106018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159163, 0, 1, 0, -1.81289, 0, 0, 1, -0.0407682, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130794, 0, 1, 0, -1.81555, 0, 0, 1, 0.0390514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0789824, 0, 1, 0, -1.82127, 0, 0, 1, 0.0994288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.82392, 0, 0, 1, 0.117626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0789818, 0, 1, 0, -1.82127, 0, 0, 1, 0.0994286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130793, 0, 1, 0, -1.81555, 0, 0, 1, 0.039051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159161, 0, 1, 0, -1.81289, 0, 0, 1, -0.0407686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146986, 0, 1, 0, -1.81446, 0, 0, 1, -0.106018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102152, 0, 1, 0, -1.81542, 0, 0, 1, -0.146494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103983, 0, 1, 0, -1.78048, 0, 0, 1, -0.146494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149152, 0, 1, 0, -1.77892, 0, 0, 1, -0.105535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161247, 0, 1, 0, -1.77642, 0, 0, 1, -0.0400312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132368, 0, 1, 0, -1.77317, 0, 0, 1, 0.0397401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0799229, 0, 1, 0, -1.77055, 0, 0, 1, 0.0996922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.76973, 0, 0, 1, 0.117626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0799224, 0, 1, 0, -1.77055, 0, 0, 1, 0.0996919, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132367, 0, 1, 0, -1.77317, 0, 0, 1, 0.0397398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161246, 0, 1, 0, -1.77642, 0, 0, 1, -0.0400316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149151, 0, 1, 0, -1.77892, 0, 0, 1, -0.105535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103983, 0, 1, 0, -1.78048, 0, 0, 1, -0.146494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105814, 0, 1, 0, -1.74554, 0, 0, 1, -0.146494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151231, 0, 1, 0, -1.74335, 0, 0, 1, -0.105079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163274, 0, 1, 0, -1.73993, 0, 0, 1, -0.0391993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133898, 0, 1, 0, -1.73077, 0, 0, 1, 0.0405411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.080829, 0, 1, 0, -1.71983, 0, 0, 1, 0.100024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.71553, 0, 0, 1, 0.117626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0808284, 0, 1, 0, -1.71983, 0, 0, 1, 0.100023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133897, 0, 1, 0, -1.73077, 0, 0, 1, 0.0405407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163273, 0, 1, 0, -1.73993, 0, 0, 1, -0.0391996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15123, 0, 1, 0, -1.74335, 0, 0, 1, -0.105079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105814, 0, 1, 0, -1.74554, 0, 0, 1, -0.146494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107646, 0, 1, 0, -1.71059, 0, 0, 1, -0.146494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153226, 0, 1, 0, -1.70776, 0, 0, 1, -0.104656, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165247, 0, 1, 0, -1.70341, 0, 0, 1, -0.03828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135382, 0, 1, 0, -1.68834, 0, 0, 1, 0.0414465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.081701, 0, 1, 0, -1.66908, 0, 0, 1, 0.100417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.66134, 0, 0, 1, 0.117626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0817005, 0, 1, 0, -1.66908, 0, 0, 1, 0.100416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135381, 0, 1, 0, -1.68834, 0, 0, 1, 0.0414461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165245, 0, 1, 0, -1.70341, 0, 0, 1, -0.0382804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153225, 0, 1, 0, -1.70776, 0, 0, 1, -0.104656, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107646, 0, 1, 0, -1.71059, 0, 0, 1, -0.146494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.793219, 0, 0, 1, -0.0424699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.164919, 0, 0, 1, 0.0170556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165655, 0, 1, 0, -0.0718868, 0, 0, 1, -0.125015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157424, 0, 1, 0, -0.793219, 0, 0, 1, -0.0424695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.164919, 0, 0, 1, 0.0170556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165655, 0, 1, 0, -0.0718868, 0, 0, 1, -0.125015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157387, 0, 1, 0, -0.794111, 0, 0, 1, -0.0424667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183146, 0, 1, 0, -0.164979, 0, 0, 1, 0.0165586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152979, 0, 1, 0, -1.01052, 0, 0, 1, -0.0521821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143609, 0, 1, 0, -1.07861, 0, 0, 1, -0.14744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157387, 0, 1, 0, -0.794111, 0, 0, 1, -0.0424671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183146, 0, 1, 0, -0.164979, 0, 0, 1, 0.0165586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152975, 0, 1, 0, -1.01052, 0, 0, 1, -0.052182, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 1.22881, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0247909, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.180084, -0.0592427)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(0, 0.0393399, 0.0759189)
                            Node {
                                id: joint_203
                                objectName: "joint_203"
                                position: Qt.vector3d(0.123952, -0.103284, -0.00460348)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    position: Qt.vector3d(0.0081147, 0.0157993, 0.00164825)
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0253571, -0.592318, 0.0287485)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0258608, -0.6283, -0.0595251)
                                            Node {
                                                id: joint_207
                                                objectName: "joint_207"
                                                position: Qt.vector3d(-0.0264453, -0.139548, 0.213106)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_l
                                    objectName: "thigh_l"
                                    position: Qt.vector3d(0.0081147, 0.0157993, 0.00164825)
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.0253571, -0.592318, 0.0287485)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0258608, -0.6283, -0.0595251)
                                            Node {
                                                id: joint_381
                                                objectName: "joint_381"
                                                position: Qt.vector3d(-0.0176302, -0.0930317, 0.142071)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.025722, -0.62824, -0.0590281)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0253197, -0.591426, 0.0287457)
                                    }
                                    Node {
                                        id: joint_384
                                        objectName: "joint_384"
                                        position: Qt.vector3d(0.0209117, -0.375014, 0.0384611)
                                    }
                                    Node {
                                        id: joint_385
                                        objectName: "joint_385"
                                        position: Qt.vector3d(0.0115424, -0.30693, 0.133719)
                                    }
                                }
                            }
                            Node {
                                id: joint_208
                                objectName: "joint_208"
                                position: Qt.vector3d(-0.123952, -0.12269, -0.0681821)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    position: Qt.vector3d(-0.0081147, 0.0352053, 0.0652272)
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0253571, -0.592318, 0.0287486)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0258608, -0.6283, -0.0595255)
                                            Node {
                                                id: joint_212
                                                objectName: "joint_212"
                                                position: Qt.vector3d(0.0264453, -0.139548, 0.213106)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_r
                                    objectName: "thigh_r"
                                    position: Qt.vector3d(-0.0081147, 0.0352053, 0.0652272)
                                    Node {
                                        id: knee_r
                                        objectName: "knee_r"
                                        position: Qt.vector3d(-0.0253571, -0.592318, 0.0287486)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0258608, -0.6283, -0.0595255)
                                            Node {
                                                id: joint_377
                                                objectName: "joint_377"
                                                position: Qt.vector3d(0.0176302, -0.0930317, 0.142071)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.025722, -0.62824, -0.0590285)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0253197, -0.591426, 0.0287458)
                                    }
                                    Node {
                                        id: joint_388
                                        objectName: "joint_388"
                                        position: Qt.vector3d(-0.0209078, -0.375014, 0.0384607)
                                    }
                                }
                            }
                            Node {
                                id: joint_213
                                objectName: "joint_213"
                                position: Qt.vector3d(0.116847, -0.0454256, -0.108317)
                            }
                            Node {
                                id: joint_214
                                objectName: "joint_214"
                                position: Qt.vector3d(0.127626, -0.146667, -0.112199)
                            }
                            Node {
                                id: joint_215
                                objectName: "joint_215"
                                position: Qt.vector3d(-0.116844, -0.0454257, -0.108317)
                            }
                            Node {
                                id: joint_216
                                objectName: "joint_216"
                                position: Qt.vector3d(-0.127636, -0.146667, -0.112199)
                            }
                            Node {
                                id: joint_217
                                objectName: "joint_217"
                                position: Qt.vector3d(-0.174041, 0.0457645, -0.0448307)
                                Node {
                                    id: joint_218
                                    objectName: "joint_218"
                                    position: Qt.vector3d(-0.0644165, -0.178589, 0.00542121)
                                    Node {
                                        id: joint_219
                                        objectName: "joint_219"
                                        position: Qt.vector3d(-0.0247557, -0.066443, -0.00915135)
                                        Node {
                                            id: joint_220
                                            objectName: "joint_220"
                                            position: Qt.vector3d(-0.0130209, -0.0960229, 0.00169362)
                                            Node {
                                                id: joint_221
                                                objectName: "joint_221"
                                                position: Qt.vector3d(-0.0056799, -0.0989391, 0.00543425)
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_222
                                objectName: "joint_222"
                                position: Qt.vector3d(0.174041, 0.0457647, -0.0448307)
                                Node {
                                    id: joint_223
                                    objectName: "joint_223"
                                    position: Qt.vector3d(0.0676196, -0.137794, -0.0429053)
                                }
                            }
                            Node {
                                id: joint_306
                                objectName: "joint_306"
                                position: Qt.vector3d(-5.27927e-07, -0.0250389, -0.196327)
                                Node {
                                    id: joint_307
                                    objectName: "joint_307"
                                    Node {
                                        id: joint_308
                                        objectName: "joint_308"
                                        position: Qt.vector3d(1.888e-07, -0.0274338, -0.0692239)
                                        Node {
                                            id: joint_309
                                            objectName: "joint_309"
                                            position: Qt.vector3d(1.36533e-07, -0.0341535, -0.0592207)
                                            Node {
                                                id: joint_310
                                                objectName: "joint_310"
                                                position: Qt.vector3d(9.4349e-08, -0.0402778, -0.0513371)
                                                Node {
                                                    id: joint_311
                                                    objectName: "joint_311"
                                                    position: Qt.vector3d(6.12232e-08, -0.0457978, -0.0453919)
                                                    Node {
                                                        id: joint_312
                                                        objectName: "joint_312"
                                                        position: Qt.vector3d(3.61326e-08, -0.050704, -0.0412044)
                                                        Node {
                                                            id: joint_313
                                                            objectName: "joint_313"
                                                            position: Qt.vector3d(1.80535e-08, -0.0549872, -0.0385937)
                                                            Node {
                                                                id: joint_314
                                                                objectName: "joint_314"
                                                                position: Qt.vector3d(5.96238e-09, -0.0586378, -0.0373788)
                                                                Node {
                                                                    id: joint_315
                                                                    objectName: "joint_315"
                                                                    position: Qt.vector3d(-1.16433e-09, -0.0616461, -0.0373789)
                                                                    Node {
                                                                        id: joint_316
                                                                        objectName: "joint_316"
                                                                        position: Qt.vector3d(-4.35024e-09, -0.0640031, -0.0384131)
                                                                        Node {
                                                                            id: joint_317
                                                                            objectName: "joint_317"
                                                                            position: Qt.vector3d(-4.61893e-09, -0.0656994, -0.0403004)
                                                                            Node {
                                                                                id: joint_318
                                                                                objectName: "joint_318"
                                                                                position: Qt.vector3d(-2.99399e-09, -0.0667249, -0.0428598)
                                                                                Node {
                                                                                    id: joint_319
                                                                                    objectName: "joint_319"
                                                                                    position: Qt.vector3d(-4.98998e-10, -0.067071, -0.0459106)
                                                                                    Node {
                                                                                        id: joint_320
                                                                                        objectName: "joint_320"
                                                                                        position: Qt.vector3d(1.84245e-09, -0.0667277, -0.0492719)
                                                                                        Node {
                                                                                            id: joint_321
                                                                                            objectName: "joint_321"
                                                                                            position: Qt.vector3d(3.00678e-09, -0.0656857, -0.0527627)
                                                                                            Node {
                                                                                                id: joint_322
                                                                                                objectName: "joint_322"
                                                                                                position: Qt.vector3d(1.9704e-09, -0.0639358, -0.0562019)
                                                                                                Node {
                                                                                                    id: joint_323
                                                                                                    objectName: "joint_323"
                                                                                                    position: Qt.vector3d(-2.29027e-09, -0.0614682, -0.0594091)
                                                                                                    Node {
                                                                                                        id: joint_324
                                                                                                        objectName: "joint_324"
                                                                                                        position: Qt.vector3d(-1.07988e-08, -0.0582736, -0.0622027)
                                                                                                        Node {
                                                                                                            id: joint_325
                                                                                                            objectName: "joint_325"
                                                                                                            position: Qt.vector3d(-2.45788e-08, -0.0543427, -0.0644024)
                                                                                                            Node {
                                                                                                                id: joint_326
                                                                                                                objectName: "joint_326"
                                                                                                                position: Qt.vector3d(-4.46539e-08, -0.0496659, -0.065827)
                                                                                                                Node {
                                                                                                                    id: joint_327
                                                                                                                    objectName: "joint_327"
                                                                                                                    position: Qt.vector3d(-7.20476e-08, -0.0442339, -0.0662957)
                                                                                                                    Node {
                                                                                                                        id: joint_328
                                                                                                                        objectName: "joint_328"
                                                                                                                        position: Qt.vector3d(-1.07783e-07, -0.0380369, -0.0656275)
                                                                                                                        Node {
                                                                                                                            id: joint_329
                                                                                                                            objectName: "joint_329"
                                                                                                                            position: Qt.vector3d(-1.52885e-07, -0.031066, -0.0636415)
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
                                    }
                                }
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0454053, 0.0782719)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.127501, 0.00671939)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(0, 0.146977, 0.000488871)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(-3.57143e-08, 0.251632, -0.061639)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(0, 0.11121, 0.0106489)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(1.78571e-08, 0.401448, 0.048987)
                                                Node {
                                                    id: joint_012
                                                    objectName: "joint_012"
                                                    position: Qt.vector3d(-8.5721e-07, -0.000147683, 0.0993647)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0444555, 0.112594, 0.0283415)
                                                Node {
                                                    id: joint_014
                                                    objectName: "joint_014"
                                                    position: Qt.vector3d(0.0192495, 0.00178719, 0.0853338)
                                                }
                                                Node {
                                                    id: joint_015
                                                    objectName: "joint_015"
                                                    position: Qt.vector3d(0.0188617, -0.0160057, 0.0471044)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0444553, 0.112597, 0.0283414)
                                                Node {
                                                    id: joint_017
                                                    objectName: "joint_017"
                                                    position: Qt.vector3d(-0.0192497, 0.00178446, 0.0853336)
                                                }
                                                Node {
                                                    id: joint_018
                                                    objectName: "joint_018"
                                                    position: Qt.vector3d(-0.018862, -0.0160084, 0.0471044)
                                                }
                                            }
                                            Node {
                                                id: joint_108
                                                objectName: "joint_108"
                                                position: Qt.vector3d(-0.0977952, 0.20876, 0.131337)
                                                Node {
                                                    id: joint_246
                                                    objectName: "joint_246"
                                                    position: Qt.vector3d(-0.00259445, -0.0477745, 0.00259737)
                                                }
                                            }
                                            Node {
                                                id: joint_109
                                                objectName: "joint_109"
                                                position: Qt.vector3d(-1.42857e-07, 0.00602518, 0.110688)
                                            }
                                            Node {
                                                id: joint_110
                                                objectName: "joint_110"
                                                position: Qt.vector3d(-1.42857e-07, 0.0162351, 0.113027)
                                            }
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                                position: Qt.vector3d(-0.115775, 0.268427, 0.0743055)
                                                Node {
                                                    id: joint_112
                                                    objectName: "joint_112"
                                                    position: Qt.vector3d(-0.0297426, -0.117723, -0.0021936)
                                                    Node {
                                                        id: joint_113
                                                        objectName: "joint_113"
                                                        position: Qt.vector3d(-0.00367253, -0.116484, -0.00563631)
                                                        Node {
                                                            id: joint_114
                                                            objectName: "joint_114"
                                                            position: Qt.vector3d(0.0207395, -0.107723, -0.00237362)
                                                        }
                                                        Node {
                                                            id: joint_115
                                                            objectName: "joint_115"
                                                            position: Qt.vector3d(0.0331116, -0.0362181, 0.0337307)
                                                            Node {
                                                                id: joint_263
                                                                objectName: "joint_263"
                                                                position: Qt.vector3d(-0.0218035, -0.037711, 0.00538224)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_264
                                                            objectName: "joint_264"
                                                            position: Qt.vector3d(-0.0668906, -0.13837, -0.0798918)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_265
                                                        objectName: "joint_265"
                                                        position: Qt.vector3d(0.00999744, -0.433578, 0.0153433)
                                                    }
                                                }
                                                Node {
                                                    id: joint_116
                                                    objectName: "joint_116"
                                                    position: Qt.vector3d(-0.0309202, -0.022044, -0.0522313)
                                                    Node {
                                                        id: joint_117
                                                        objectName: "joint_117"
                                                        position: Qt.vector3d(-0.0358653, -0.0911991, -0.015058)
                                                        Node {
                                                            id: joint_118
                                                            objectName: "joint_118"
                                                            position: Qt.vector3d(-0.0129671, -0.0973591, -0.000905588)
                                                            Node {
                                                                id: joint_260
                                                                objectName: "joint_260"
                                                                position: Qt.vector3d(-0.00649946, -0.045402, -0.0139975)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_261
                                                            objectName: "joint_261"
                                                            position: Qt.vector3d(0.023773, -0.275851, 0.00166025)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_262
                                                        objectName: "joint_262"
                                                        position: Qt.vector3d(0.0976335, -0.339462, 0.0409913)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_119
                                                objectName: "joint_119"
                                                position: Qt.vector3d(-0.121708, 0.313557, -0.0356031)
                                                Node {
                                                    id: joint_120
                                                    objectName: "joint_120"
                                                    position: Qt.vector3d(-0.0198166, 0.0248874, -0.00865975)
                                                    Node {
                                                        id: joint_121
                                                        objectName: "joint_121"
                                                        position: Qt.vector3d(-0.0198166, 0.0248876, -0.00865975)
                                                        Node {
                                                            id: joint_122
                                                            objectName: "joint_122"
                                                            position: Qt.vector3d(-0.0163168, 0.0279721, -0.0173933)
                                                            Node {
                                                                id: joint_123
                                                                objectName: "joint_123"
                                                                position: Qt.vector3d(-0.0163168, 0.0279724, -0.0173933)
                                                            }
                                                            Node {
                                                                id: joint_270
                                                                objectName: "joint_270"
                                                                position: Qt.vector3d(0.00815841, -0.0139863, 0.00869667)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_271
                                                            objectName: "joint_271"
                                                            position: Qt.vector3d(0.0299142, -0.0512823, 0.0318878)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_272
                                                        objectName: "joint_272"
                                                        position: Qt.vector3d(0.0539452, -0.0677496, 0.0235737)
                                                    }
                                                }
                                                Node {
                                                    id: joint_273
                                                    objectName: "joint_273"
                                                    position: Qt.vector3d(0.0656884, -0.0824969, 0.0287055)
                                                }
                                            }
                                            Node {
                                                id: joint_124
                                                objectName: "joint_124"
                                                position: Qt.vector3d(0.121708, 0.313557, -0.0356031)
                                                Node {
                                                    id: joint_125
                                                    objectName: "joint_125"
                                                    position: Qt.vector3d(0.0198167, 0.0248874, -0.00865975)
                                                    Node {
                                                        id: joint_126
                                                        objectName: "joint_126"
                                                        position: Qt.vector3d(0.0198167, 0.0248874, -0.00865975)
                                                        Node {
                                                            id: joint_127
                                                            objectName: "joint_127"
                                                            position: Qt.vector3d(0.0163169, 0.0224301, -0.0173933)
                                                            Node {
                                                                id: joint_128
                                                                objectName: "joint_128"
                                                                position: Qt.vector3d(0.0163169, 0.0224299, -0.0173933)
                                                            }
                                                            Node {
                                                                id: joint_266
                                                                objectName: "joint_266"
                                                                position: Qt.vector3d(-0.00815846, -0.0112149, 0.00869667)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_267
                                                            objectName: "joint_267"
                                                            position: Qt.vector3d(-0.0299143, -0.0411222, 0.0318878)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_268
                                                        objectName: "joint_268"
                                                        position: Qt.vector3d(-0.0539456, -0.067749, 0.0235737)
                                                    }
                                                }
                                                Node {
                                                    id: joint_269
                                                    objectName: "joint_269"
                                                    position: Qt.vector3d(-0.0656889, -0.0824988, 0.0287054)
                                                }
                                            }
                                            Node {
                                                id: joint_129
                                                objectName: "joint_129"
                                                position: Qt.vector3d(-1.25e-07, 0.0859972, -0.213208)
                                                Node {
                                                    id: joint_130
                                                    objectName: "joint_130"
                                                    position: Qt.vector3d(1.42857e-07, -0.134111, -0.0734973)
                                                    Node {
                                                        id: joint_131
                                                        objectName: "joint_131"
                                                        position: Qt.vector3d(-1.42857e-07, -0.122383, -0.0839054)
                                                        Node {
                                                            id: joint_132
                                                            objectName: "joint_132"
                                                            position: Qt.vector3d(1.42857e-07, -0.103103, -0.106538)
                                                            Node {
                                                                id: joint_133
                                                                objectName: "joint_133"
                                                                position: Qt.vector3d(-1.07143e-07, -0.0686215, -0.139996)
                                                            }
                                                            Node {
                                                                id: joint_134
                                                                objectName: "joint_134"
                                                                position: Qt.vector3d(8.21429e-07, -0.159262, -0.0944853)
                                                            }
                                                            Node {
                                                                id: joint_294
                                                                objectName: "joint_294"
                                                                position: Qt.vector3d(-1.78571e-07, -0.0569703, 0.0586204)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_135
                                                            objectName: "joint_135"
                                                            position: Qt.vector3d(-0.0939456, -0.055282, -0.0576418)
                                                            Node {
                                                                id: joint_302
                                                                objectName: "joint_302"
                                                                position: Qt.vector3d(0.0469728, -0.027641, 0.0288209)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_303
                                                            objectName: "joint_303"
                                                            position: Qt.vector3d(-2.11898e-07, -0.256034, 0.158026)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_136
                                                        objectName: "joint_136"
                                                        position: Qt.vector3d(0.120685, -0.0833682, 0.000626768)
                                                        Node {
                                                            id: joint_137
                                                            objectName: "joint_137"
                                                            position: Qt.vector3d(0.0315147, -0.127135, -0.100644)
                                                            Node {
                                                                id: joint_138
                                                                objectName: "joint_138"
                                                                position: Qt.vector3d(0.0540011, -0.0938037, -0.12428)
                                                            }
                                                            Node {
                                                                id: joint_139
                                                                objectName: "joint_139"
                                                                position: Qt.vector3d(0.0227052, -0.167551, -0.101482)
                                                            }
                                                            Node {
                                                                id: joint_292
                                                                objectName: "joint_292"
                                                                position: Qt.vector3d(-0.0191766, -0.0653387, 0.0564403)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_293
                                                            objectName: "joint_293"
                                                            position: Qt.vector3d(-0.057777, -0.360215, 0.184514)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_140
                                                        objectName: "joint_140"
                                                        position: Qt.vector3d(-0.120686, -0.0833675, 0.000626564)
                                                        Node {
                                                            id: joint_141
                                                            objectName: "joint_141"
                                                            position: Qt.vector3d(-0.031515, -0.127135, -0.100644)
                                                            Node {
                                                                id: joint_142
                                                                objectName: "joint_142"
                                                                position: Qt.vector3d(-0.0540012, -0.0938038, -0.12428)
                                                            }
                                                            Node {
                                                                id: joint_143
                                                                objectName: "joint_143"
                                                                position: Qt.vector3d(-0.0227048, -0.167552, -0.101482)
                                                            }
                                                            Node {
                                                                id: joint_299
                                                                objectName: "joint_299"
                                                                position: Qt.vector3d(0.0191765, -0.0653391, 0.0564404)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_300
                                                            objectName: "joint_300"
                                                            position: Qt.vector3d(0.0577775, -0.360215, 0.184514)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_301
                                                        objectName: "joint_301"
                                                        position: Qt.vector3d(5.40521e-07, -0.585436, 0.317468)
                                                    }
                                                }
                                                Node {
                                                    id: joint_144
                                                    objectName: "joint_144"
                                                    position: Qt.vector3d(-0.16961, -0.0829629, 0.0432516)
                                                    Node {
                                                        id: joint_145
                                                        objectName: "joint_145"
                                                        position: Qt.vector3d(-0.0202148, -0.140584, -0.0502165)
                                                        Node {
                                                            id: joint_146
                                                            objectName: "joint_146"
                                                            position: Qt.vector3d(-0.0391332, -0.122202, -0.0725554)
                                                            Node {
                                                                id: joint_147
                                                                objectName: "joint_147"
                                                                position: Qt.vector3d(-0.0710734, -0.0970876, -0.093363)
                                                            }
                                                            Node {
                                                                id: joint_148
                                                                objectName: "joint_148"
                                                                position: Qt.vector3d(-0.0405091, -0.163962, -0.0892516)
                                                            }
                                                            Node {
                                                                id: joint_289
                                                                objectName: "joint_289"
                                                                position: Qt.vector3d(0.0278956, -0.0652624, 0.0456537)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_290
                                                            objectName: "joint_290"
                                                            position: Qt.vector3d(0.0717443, -0.346238, 0.133018)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_291
                                                        objectName: "joint_291"
                                                        position: Qt.vector3d(0.0550292, -0.523286, 0.136701)
                                                    }
                                                }
                                                Node {
                                                    id: joint_149
                                                    objectName: "joint_149"
                                                    position: Qt.vector3d(0.169609, -0.0829626, 0.0432516)
                                                    Node {
                                                        id: joint_150
                                                        objectName: "joint_150"
                                                        position: Qt.vector3d(0.0202148, -0.140585, -0.0502167)
                                                        Node {
                                                            id: joint_151
                                                            objectName: "joint_151"
                                                            position: Qt.vector3d(0.0391332, -0.122202, -0.0725556)
                                                            Node {
                                                                id: joint_152
                                                                objectName: "joint_152"
                                                                position: Qt.vector3d(0.0710737, -0.0970877, -0.093363)
                                                            }
                                                            Node {
                                                                id: joint_153
                                                                objectName: "joint_153"
                                                                position: Qt.vector3d(0.0405089, -0.163961, -0.0892517)
                                                            }
                                                            Node {
                                                                id: joint_288
                                                                objectName: "joint_288"
                                                                position: Qt.vector3d(-0.0278956, -0.0652624, 0.0456537)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_154
                                                            objectName: "joint_154"
                                                            position: Qt.vector3d(0.0218894, -0.0621481, -0.0767663)
                                                            Node {
                                                                id: joint_295
                                                                objectName: "joint_295"
                                                                position: Qt.vector3d(-0.0109446, -0.0310744, 0.038383)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_296
                                                            objectName: "joint_296"
                                                            position: Qt.vector3d(-0.0466031, -0.232964, 0.114037)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_297
                                                        objectName: "joint_297"
                                                        position: Qt.vector3d(-0.0566628, -0.534648, 0.140759)
                                                    }
                                                }
                                                Node {
                                                    id: joint_298
                                                    objectName: "joint_298"
                                                    position: Qt.vector3d(-8.43109e-07, -0.925605, 0.523025)
                                                }
                                            }
                                            Node {
                                                id: joint_155
                                                objectName: "joint_155"
                                                position: Qt.vector3d(-0.171929, 0.113218, -0.0507279)
                                                Node {
                                                    id: joint_156
                                                    objectName: "joint_156"
                                                    position: Qt.vector3d(-0.0299035, -0.128692, -0.0433327)
                                                    Node {
                                                        id: joint_157
                                                        objectName: "joint_157"
                                                        position: Qt.vector3d(-0.0293751, -0.13027, -0.0441337)
                                                        Node {
                                                            id: joint_158
                                                            objectName: "joint_158"
                                                            position: Qt.vector3d(-0.0636544, -0.12267, -0.0430963)
                                                            Node {
                                                                id: joint_159
                                                                objectName: "joint_159"
                                                                position: Qt.vector3d(-0.104003, -0.087374, -0.0436169)
                                                            }
                                                            Node {
                                                                id: joint_160
                                                                objectName: "joint_160"
                                                                position: Qt.vector3d(-0.058537, -0.141425, -0.0479758)
                                                            }
                                                            Node {
                                                                id: joint_284
                                                                objectName: "joint_284"
                                                                position: Qt.vector3d(0.0406349, -0.0571999, 0.0228982)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_285
                                                            objectName: "joint_285"
                                                            position: Qt.vector3d(0.1167, -0.347565, 0.0790099)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_286
                                                        objectName: "joint_286"
                                                        position: Qt.vector3d(0.0799655, -0.484896, 0.120142)
                                                    }
                                                }
                                                Node {
                                                    id: joint_287
                                                    objectName: "joint_287"
                                                    position: Qt.vector3d(0.0991245, -0.555284, 0.14364)
                                                }
                                            }
                                            Node {
                                                id: joint_161
                                                objectName: "joint_161"
                                                position: Qt.vector3d(0.17193, 0.113218, -0.0507279)
                                                Node {
                                                    id: joint_162
                                                    objectName: "joint_162"
                                                    position: Qt.vector3d(0.0299035, -0.128692, -0.0433328)
                                                    Node {
                                                        id: joint_163
                                                        objectName: "joint_163"
                                                        position: Qt.vector3d(0.0293749, -0.13027, -0.0441336)
                                                        Node {
                                                            id: joint_164
                                                            objectName: "joint_164"
                                                            position: Qt.vector3d(0.0636544, -0.12267, -0.0430962)
                                                            Node {
                                                                id: joint_165
                                                                objectName: "joint_165"
                                                                position: Qt.vector3d(0.104003, -0.0873737, -0.0436176)
                                                            }
                                                            Node {
                                                                id: joint_166
                                                                objectName: "joint_166"
                                                                position: Qt.vector3d(0.0585372, -0.141425, -0.0479759)
                                                            }
                                                            Node {
                                                                id: joint_280
                                                                objectName: "joint_280"
                                                                position: Qt.vector3d(-0.040635, -0.0571998, 0.0228984)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_281
                                                            objectName: "joint_281"
                                                            position: Qt.vector3d(-0.1167, -0.347565, 0.0790097)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_282
                                                        objectName: "joint_282"
                                                        position: Qt.vector3d(-0.0799651, -0.484894, 0.120141)
                                                    }
                                                }
                                                Node {
                                                    id: joint_283
                                                    objectName: "joint_283"
                                                    position: Qt.vector3d(-0.0991245, -0.555284, 0.14364)
                                                }
                                            }
                                            Node {
                                                id: joint_167
                                                objectName: "joint_167"
                                                position: Qt.vector3d(0.174486, 0.235148, -0.0490719)
                                                Node {
                                                    id: joint_168
                                                    objectName: "joint_168"
                                                    position: Qt.vector3d(0.0378292, -0.138469, -0.057289)
                                                    Node {
                                                        id: joint_169
                                                        objectName: "joint_169"
                                                        position: Qt.vector3d(0.0500508, -0.107944, -0.091763)
                                                        Node {
                                                            id: joint_305
                                                            objectName: "joint_305"
                                                            position: Qt.vector3d(-0.0250255, -0.053972, 0.0458816)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_276
                                                        objectName: "joint_276"
                                                        position: Qt.vector3d(-0.0250254, -0.0539718, 0.0458815)
                                                    }
                                                }
                                                Node {
                                                    id: joint_277
                                                    objectName: "joint_277"
                                                    position: Qt.vector3d(-0.0693535, -0.39233, 0.10503)
                                                }
                                            }
                                            Node {
                                                id: joint_170
                                                objectName: "joint_170"
                                                position: Qt.vector3d(-0.174486, 0.235148, -0.0490719)
                                                Node {
                                                    id: joint_171
                                                    objectName: "joint_171"
                                                    position: Qt.vector3d(-0.0378292, -0.13847, -0.057289)
                                                    Node {
                                                        id: joint_172
                                                        objectName: "joint_172"
                                                        position: Qt.vector3d(-0.0500509, -0.107943, -0.0917629)
                                                        Node {
                                                            id: joint_304
                                                            objectName: "joint_304"
                                                            position: Qt.vector3d(0.0250254, -0.0539716, 0.0458815)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_274
                                                        objectName: "joint_274"
                                                        position: Qt.vector3d(0.0250255, -0.0539716, 0.0458815)
                                                    }
                                                }
                                                Node {
                                                    id: joint_275
                                                    objectName: "joint_275"
                                                    position: Qt.vector3d(0.0693536, -0.392333, 0.10503)
                                                }
                                            }
                                            Node {
                                                id: joint_173
                                                objectName: "joint_173"
                                                position: Qt.vector3d(5.35714e-08, 0.140333, -0.239672)
                                                Node {
                                                    id: joint_174
                                                    objectName: "joint_174"
                                                    position: Qt.vector3d(-1.78571e-08, -0.038115, -0.0786811)
                                                    Node {
                                                        id: joint_278
                                                        objectName: "joint_278"
                                                        position: Qt.vector3d(8.92857e-09, -0.0190575, 0.0393405)
                                                    }
                                                }
                                                Node {
                                                    id: joint_279
                                                    objectName: "joint_279"
                                                    position: Qt.vector3d(3.27381e-08, -0.107992, 0.144249)
                                                }
                                            }
                                            Node {
                                                id: joint_175
                                                objectName: "joint_175"
                                                position: Qt.vector3d(0.115775, 0.268427, 0.0743055)
                                                Node {
                                                    id: joint_176
                                                    objectName: "joint_176"
                                                    position: Qt.vector3d(0.03092, -0.022044, -0.0522315)
                                                    Node {
                                                        id: joint_177
                                                        objectName: "joint_177"
                                                        position: Qt.vector3d(0.0358651, -0.0911991, -0.015058)
                                                        Node {
                                                            id: joint_178
                                                            objectName: "joint_178"
                                                            position: Qt.vector3d(0.0129673, -0.0973591, -0.000905537)
                                                            Node {
                                                                id: joint_257
                                                                objectName: "joint_257"
                                                                position: Qt.vector3d(0.00649934, -0.045402, -0.00571606)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_258
                                                            objectName: "joint_258"
                                                            position: Qt.vector3d(-0.0237735, -0.275851, 0.00166015)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_259
                                                        objectName: "joint_259"
                                                        position: Qt.vector3d(-0.0976327, -0.339462, 0.0409913)
                                                    }
                                                }
                                                Node {
                                                    id: joint_179
                                                    objectName: "joint_179"
                                                    position: Qt.vector3d(0.0297425, -0.117723, -0.00219368)
                                                    Node {
                                                        id: joint_180
                                                        objectName: "joint_180"
                                                        position: Qt.vector3d(0.00367297, -0.116484, -0.0056361)
                                                        Node {
                                                            id: joint_181
                                                            objectName: "joint_181"
                                                            position: Qt.vector3d(-0.0207398, -0.107723, -0.00237375)
                                                        }
                                                        Node {
                                                            id: joint_182
                                                            objectName: "joint_182"
                                                            position: Qt.vector3d(-0.0331121, -0.0362181, 0.0337305)
                                                            Node {
                                                                id: joint_254
                                                                objectName: "joint_254"
                                                                position: Qt.vector3d(0.019574, -0.0362173, 0.00707568)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_255
                                                            objectName: "joint_255"
                                                            position: Qt.vector3d(0.0668916, -0.13837, -0.0798914)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_256
                                                        objectName: "joint_256"
                                                        position: Qt.vector3d(-0.00999877, -0.43358, 0.0153427)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_183
                                                objectName: "joint_183"
                                                position: Qt.vector3d(0.0172262, 0.0117596, 0.12694)
                                            }
                                            Node {
                                                id: joint_184
                                                objectName: "joint_184"
                                                position: Qt.vector3d(-0.0172263, 0.0117596, 0.12694)
                                            }
                                            Node {
                                                id: joint_185
                                                objectName: "joint_185"
                                                position: Qt.vector3d(1.05357e-06, 0.00974478, 0.131571)
                                            }
                                            Node {
                                                id: joint_186
                                                objectName: "joint_186"
                                                position: Qt.vector3d(0.0746679, 0.177688, 0.137194)
                                            }
                                            Node {
                                                id: joint_187
                                                objectName: "joint_187"
                                                position: Qt.vector3d(0.0282724, 0.171943, 0.147523)
                                            }
                                            Node {
                                                id: joint_188
                                                objectName: "joint_188"
                                                position: Qt.vector3d(0.115383, 0.160332, 0.116967)
                                            }
                                            Node {
                                                id: joint_189
                                                objectName: "joint_189"
                                                position: Qt.vector3d(-0.0746677, 0.177688, 0.137194)
                                            }
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(-0.0282723, 0.171943, 0.147523)
                                            }
                                            Node {
                                                id: joint_191
                                                objectName: "joint_191"
                                                position: Qt.vector3d(-0.115383, 0.160333, 0.116967)
                                            }
                                            Node {
                                                id: joint_192
                                                objectName: "joint_192"
                                                position: Qt.vector3d(0.00445077, 0.310792, 0.118686)
                                                Node {
                                                    id: joint_193
                                                    objectName: "joint_193"
                                                    position: Qt.vector3d(0.0485735, -0.0524194, 0.0240856)
                                                    Node {
                                                        id: joint_194
                                                        objectName: "joint_194"
                                                        position: Qt.vector3d(0.0072974, -0.0577286, 0.0217836)
                                                        Node {
                                                            id: joint_245
                                                            objectName: "joint_245"
                                                            position: Qt.vector3d(-0.00304518, -0.0345975, 0.00566236)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_195
                                                        objectName: "joint_195"
                                                        position: Qt.vector3d(0.0443982, -0.0618444, -0.00734756)
                                                        Node {
                                                            id: joint_247
                                                            objectName: "joint_247"
                                                            position: Qt.vector3d(-0.00200835, -0.0309219, 0.00367378)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_248
                                                        objectName: "joint_248"
                                                        position: Qt.vector3d(-0.0233007, -0.242058, -0.0695554)
                                                    }
                                                }
                                                Node {
                                                    id: joint_196
                                                    objectName: "joint_196"
                                                    position: Qt.vector3d(0.0175686, -0.048448, 0.0500278)
                                                    Node {
                                                        id: joint_197
                                                        objectName: "joint_197"
                                                        position: Qt.vector3d(0.00978586, -0.0638507, 0.0191481)
                                                        Node {
                                                            id: joint_243
                                                            objectName: "joint_243"
                                                            position: Qt.vector3d(-0.00262972, -0.0331326, 0.00485732)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_244
                                                        objectName: "joint_244"
                                                        position: Qt.vector3d(-0.0179408, -0.180911, -0.0351047)
                                                    }
                                                }
                                                Node {
                                                    id: joint_198
                                                    objectName: "joint_198"
                                                    position: Qt.vector3d(-0.0275321, -0.0518679, 0.0409559)
                                                    Node {
                                                        id: joint_199
                                                        objectName: "joint_199"
                                                        position: Qt.vector3d(0.00349359, -0.0633885, 0.0165082)
                                                        Node {
                                                            id: joint_200
                                                            objectName: "joint_200"
                                                            position: Qt.vector3d(0.0342496, -0.0188228, 0.00695441)
                                                            Node {
                                                                id: joint_253
                                                                objectName: "joint_253"
                                                                position: Qt.vector3d(-0.00304872, -0.0236029, 0.00539543)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_252
                                                            objectName: "joint_252"
                                                            position: Qt.vector3d(-0.00357143, -0.0335714, 0.00714287)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_201
                                                        objectName: "joint_201"
                                                        position: Qt.vector3d(-0.0417317, -0.0373878, -0.00822634)
                                                        Node {
                                                            id: joint_202
                                                            objectName: "joint_202"
                                                            position: Qt.vector3d(0.000423142, -0.0466055, 0.00467994)
                                                            Node {
                                                                id: joint_250
                                                                objectName: "joint_250"
                                                                position: Qt.vector3d(-0.00283191, -0.0233022, 0.00280667)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_251
                                                            objectName: "joint_251"
                                                            position: Qt.vector3d(-0.00077575, -0.13205, -0.00857985)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_249
                                                        objectName: "joint_249"
                                                        position: Qt.vector3d(-0.00174679, -0.0316941, -0.00825415)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_019
                                        objectName: "joint_019"
                                        position: Qt.vector3d(0.0176398, 0.224871, -0.0716697)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_021
                                                objectName: "joint_021"
                                                position: Qt.vector3d(0.120697, -0.0250451, -0.00226706)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_023
                                                        objectName: "joint_023"
                                                        position: Qt.vector3d(0.167134, -0.134133, 0.00307317)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.111422, -0.0894217, -0.00696031)
                                                            Node {
                                                                id: joint_028
                                                                objectName: "joint_028"
                                                                position: Qt.vector3d(0.137516, -0.110278, 0.00297552)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.0916775, -0.0735186, 0.00198368)
                                                                    Node {
                                                                        id: joint_033
                                                                        objectName: "joint_033"
                                                                        position: Qt.vector3d(0.0167816, -0.0526116, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00409569, -0.0121569, 0.0214398)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0257864, -0.0373775, 0.0299346)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0224239, -0.0312569, 0.0175795)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.0678437, -0.0458893, 0.0332766)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0400557, -0.0391673, -0.00216793)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0254541, -0.018695, -0.0017244)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.0714291, -0.0446573, 0.00933275)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0394423, -0.0388145, -0.00117091)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0292001, -0.0206529, -0.000807732)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0657217, -0.0462854, -0.0114777)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0366086, -0.0386084, -0.00126322)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0257551, -0.0168215, -3.10796e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0500783, -0.0508676, -0.03073)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0269527, -0.0297768, -0.000602032)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.019155, -0.0142201, 0.000582014)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_049
                                                                    objectName: "joint_049"
                                                                    position: Qt.vector3d(0.0916775, -0.0735182, 0.00198385)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_029
                                                                objectName: "joint_029"
                                                                position: Qt.vector3d(0.073342, -0.0588147, 0.00158694)
                                                            }
                                                            Node {
                                                                id: joint_030
                                                                objectName: "joint_030"
                                                                position: Qt.vector3d(0.119181, -0.095574, 0.00257878)
                                                            }
                                                            Node {
                                                                id: joint_031
                                                                objectName: "joint_031"
                                                                position: Qt.vector3d(0.16502, -0.132333, 0.00357062)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.111423, -0.089422, -0.00696031)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_024
                                                        objectName: "joint_024"
                                                        position: Qt.vector3d(0.0891379, -0.0715373, 0.00163903)
                                                    }
                                                    Node {
                                                        id: joint_025
                                                        objectName: "joint_025"
                                                        position: Qt.vector3d(0.144849, -0.116248, 0.00266342)
                                                    }
                                                    Node {
                                                        id: joint_026
                                                        objectName: "joint_026"
                                                        position: Qt.vector3d(0.20056, -0.160959, 0.00368781)
                                                    }
                                                    Node {
                                                        id: joint_051
                                                        objectName: "joint_051"
                                                        position: Qt.vector3d(0.0808717, 0.0152363, 0.00171092)
                                                        Node {
                                                            id: joint_052
                                                            objectName: "joint_052"
                                                            position: Qt.vector3d(0.128809, -0.0700241, -0.00957035)
                                                            Node {
                                                                id: joint_059
                                                                objectName: "joint_059"
                                                                position: Qt.vector3d(0.124368, -0.0545722, -0.0323327)
                                                                Node {
                                                                    id: joint_060
                                                                    objectName: "joint_060"
                                                                    position: Qt.vector3d(0.0273995, 0.0209111, -0.00280552)
                                                                    Node {
                                                                        id: joint_061
                                                                        objectName: "joint_061"
                                                                        position: Qt.vector3d(0.0665841, -0.0148798, 0.0311942)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_062
                                                                    objectName: "joint_062"
                                                                    position: Qt.vector3d(0.0181744, 0.0283007, -0.0140775)
                                                                    Node {
                                                                        id: joint_063
                                                                        objectName: "joint_063"
                                                                        position: Qt.vector3d(0.0362126, 0.0518535, -0.0407085)
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_053
                                                        objectName: "joint_053"
                                                        position: Qt.vector3d(0.0545868, -0.0449055, 0.0620113)
                                                        Node {
                                                            id: joint_054
                                                            objectName: "joint_054"
                                                            position: Qt.vector3d(0.0980686, -0.0781378, 0.00392141)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_055
                                                        objectName: "joint_055"
                                                        position: Qt.vector3d(0.0316419, -0.111445, -0.0020292)
                                                        Node {
                                                            id: joint_056
                                                            objectName: "joint_056"
                                                            position: Qt.vector3d(0.092525, -0.0898315, -0.0109741)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_057
                                                        objectName: "joint_057"
                                                        position: Qt.vector3d(0.0539051, -0.0485405, -0.0649352)
                                                        Node {
                                                            id: joint_058
                                                            objectName: "joint_058"
                                                            position: Qt.vector3d(0.108229, -0.0820849, -0.027045)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.120697, -0.0250451, -0.00226669)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_065
                                        objectName: "joint_065"
                                        position: Qt.vector3d(-0.01764, 0.224871, -0.0716696)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_067
                                                objectName: "joint_067"
                                                position: Qt.vector3d(-0.120697, -0.0250451, -0.00226674)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_069
                                                        objectName: "joint_069"
                                                        position: Qt.vector3d(-0.167134, -0.134133, 0.00307269)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.111422, -0.0894217, -0.00695914)
                                                            Node {
                                                                id: joint_074
                                                                objectName: "joint_074"
                                                                position: Qt.vector3d(-0.137516, -0.110278, 0.00297585)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.0916774, -0.0735185, 0.0019839)
                                                                    Node {
                                                                        id: joint_079
                                                                        objectName: "joint_079"
                                                                        position: Qt.vector3d(-0.0167817, -0.0526116, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00409569, -0.0121569, 0.0214398)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0257864, -0.0373775, 0.0299346)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0224239, -0.0312569, 0.0175795)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.0678436, -0.0458893, 0.0332768)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0400558, -0.0391673, -0.00216784)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.025454, -0.0186951, -0.00172432)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.071429, -0.0446573, 0.00933293)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0394424, -0.0388145, -0.00117082)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0292001, -0.0206529, -0.000807643)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.0657218, -0.0462851, -0.0114776)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0366084, -0.0386086, -0.00126316)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0257553, -0.0168216, -3.06112e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0500783, -0.0508676, -0.0307299)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0269527, -0.0297768, -0.000601973)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.019155, -0.0142201, 0.000582116)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_095
                                                                    objectName: "joint_095"
                                                                    position: Qt.vector3d(-0.0916774, -0.0735181, 0.00198388)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_075
                                                                objectName: "joint_075"
                                                                position: Qt.vector3d(-0.073342, -0.0588147, 0.00158712)
                                                            }
                                                            Node {
                                                                id: joint_076
                                                                objectName: "joint_076"
                                                                position: Qt.vector3d(-0.119181, -0.095574, 0.00257907)
                                                            }
                                                            Node {
                                                                id: joint_077
                                                                objectName: "joint_077"
                                                                position: Qt.vector3d(-0.165019, -0.132333, 0.00357102)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.111422, -0.089422, -0.00695918)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_070
                                                        objectName: "joint_070"
                                                        position: Qt.vector3d(-0.0891379, -0.0715373, 0.00163877)
                                                    }
                                                    Node {
                                                        id: joint_071
                                                        objectName: "joint_071"
                                                        position: Qt.vector3d(-0.144849, -0.116248, 0.002663)
                                                    }
                                                    Node {
                                                        id: joint_072
                                                        objectName: "joint_072"
                                                        position: Qt.vector3d(-0.20056, -0.160959, 0.00368723)
                                                    }
                                                    Node {
                                                        id: joint_097
                                                        objectName: "joint_097"
                                                        position: Qt.vector3d(-0.080872, 0.0152363, 0.00171054)
                                                        Node {
                                                            id: joint_098
                                                            objectName: "joint_098"
                                                            position: Qt.vector3d(-0.128809, -0.0700238, -0.00957008)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_099
                                                        objectName: "joint_099"
                                                        position: Qt.vector3d(-0.0545871, -0.0449055, 0.062011)
                                                        Node {
                                                            id: joint_100
                                                            objectName: "joint_100"
                                                            position: Qt.vector3d(-0.0980684, -0.0781374, 0.00392139)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_101
                                                        objectName: "joint_101"
                                                        position: Qt.vector3d(-0.0316419, -0.111445, -0.00202955)
                                                        Node {
                                                            id: joint_102
                                                            objectName: "joint_102"
                                                            position: Qt.vector3d(-0.0925249, -0.089832, -0.0109742)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_103
                                                        objectName: "joint_103"
                                                        position: Qt.vector3d(-0.053905, -0.0485405, -0.0649356)
                                                        Node {
                                                            id: joint_104
                                                            objectName: "joint_104"
                                                            position: Qt.vector3d(-0.108229, -0.0820842, -0.0270451)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.120697, -0.0250451, -0.00226676)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_106
                                        objectName: "joint_106"
                                        position: Qt.vector3d(1.78571e-08, 0.22503, 0.0230074)
                                        Node {
                                            id: joint_107
                                            objectName: "joint_107"
                                            position: Qt.vector3d(0, -0.0646985, 0.0570306)
                                        }
                                    }
                                    Node {
                                        id: joint_232
                                        objectName: "joint_232"
                                        position: Qt.vector3d(-1.78571e-08, 0.0460903, -0.104145)
                                        Node {
                                            id: joint_233
                                            objectName: "joint_233"
                                            position: Qt.vector3d(0.0682621, 0.0634557, 0.0644232)
                                        }
                                        Node {
                                            id: joint_236
                                            objectName: "joint_236"
                                            position: Qt.vector3d(0.0710439, -0.0520013, 0.0539154)
                                            Node {
                                                id: joint_237
                                                objectName: "joint_237"
                                                position: Qt.vector3d(0.00995517, 0.0131997, 0.119748)
                                            }
                                        }
                                        Node {
                                            id: joint_238
                                            objectName: "joint_238"
                                            position: Qt.vector3d(-0.0682621, 0.0634557, 0.0644232)
                                        }
                                        Node {
                                            id: joint_241
                                            objectName: "joint_241"
                                            position: Qt.vector3d(-0.0710439, -0.0520013, 0.0539154)
                                            Node {
                                                id: joint_242
                                                objectName: "joint_242"
                                                position: Qt.vector3d(-0.00995518, 0.0131997, 0.119748)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_234
                                        objectName: "joint_234"
                                        position: Qt.vector3d(0.0751675, 0.111511, 0.0580567)
                                        Node {
                                            id: joint_235
                                            objectName: "joint_235"
                                            position: Qt.vector3d(0.00553704, -0.104214, 0.0121726)
                                        }
                                        Node {
                                            id: joint_340
                                            objectName: "joint_340"
                                            position: Qt.vector3d(0.0269842, -0.0496525, 0.0622003)
                                            Node {
                                                id: joint_351
                                                objectName: "joint_351"
                                                position: Qt.vector3d(0.00183131, -0.0349434, -5.10897e-08)
                                                Node {
                                                    id: joint_362
                                                    objectName: "joint_362"
                                                    position: Qt.vector3d(0.00183131, -0.0349434, 0)
                                                    Node {
                                                        id: joint_373
                                                        objectName: "joint_373"
                                                        position: Qt.vector3d(0.00183131, -0.0349434, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_239
                                        objectName: "joint_239"
                                        position: Qt.vector3d(-0.0751674, 0.111511, 0.0580567)
                                        Node {
                                            id: joint_240
                                            objectName: "joint_240"
                                            position: Qt.vector3d(-0.0055372, -0.104214, 0.0121726)
                                        }
                                        Node {
                                            id: joint_330
                                            objectName: "joint_330"
                                            position: Qt.vector3d(-0.0269843, -0.0496525, 0.0622003)
                                            Node {
                                                id: joint_341
                                                objectName: "joint_341"
                                                position: Qt.vector3d(-0.00183131, -0.0349434, -5.10897e-08)
                                                Node {
                                                    id: joint_352
                                                    objectName: "joint_352"
                                                    position: Qt.vector3d(-0.00183131, -0.0349434, 0)
                                                    Node {
                                                        id: joint_363
                                                        objectName: "joint_363"
                                                        position: Qt.vector3d(-0.00183131, -0.0349434, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_331
                                        objectName: "joint_331"
                                        position: Qt.vector3d(-0.146986, 0.0608944, 0.0797805)
                                        Node {
                                            id: joint_342
                                            objectName: "joint_342"
                                            position: Qt.vector3d(-0.00216561, -0.0355428, -0.000482934)
                                            Node {
                                                id: joint_353
                                                objectName: "joint_353"
                                                position: Qt.vector3d(-0.00207935, -0.0355704, -0.000456154)
                                                Node {
                                                    id: joint_364
                                                    objectName: "joint_364"
                                                    position: Qt.vector3d(-0.00199444, -0.0355917, -0.000423278)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_332
                                        objectName: "joint_332"
                                        position: Qt.vector3d(-0.159163, 0.0593263, 0.0145308)
                                        Node {
                                            id: joint_343
                                            objectName: "joint_343"
                                            position: Qt.vector3d(-0.00208424, -0.036473, -0.000736973)
                                            Node {
                                                id: joint_354
                                                objectName: "joint_354"
                                                position: Qt.vector3d(-0.00202768, -0.036488, -0.00083197)
                                                Node {
                                                    id: joint_365
                                                    objectName: "joint_365"
                                                    position: Qt.vector3d(-0.00197206, -0.0365223, -0.000919248)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_333
                                        objectName: "joint_333"
                                        position: Qt.vector3d(-0.130794, 0.0619849, -0.0652888)
                                        Node {
                                            id: joint_344
                                            objectName: "joint_344"
                                            position: Qt.vector3d(-0.00157437, -0.0423832, -0.000688757)
                                            Node {
                                                id: joint_355
                                                objectName: "joint_355"
                                                position: Qt.vector3d(-0.00152911, -0.0423938, -0.000800963)
                                                Node {
                                                    id: joint_366
                                                    objectName: "joint_366"
                                                    position: Qt.vector3d(-0.00148462, -0.0424301, -0.000905365)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_334
                                        objectName: "joint_334"
                                        position: Qt.vector3d(-0.0789824, 0.0677004, -0.125666)
                                        Node {
                                            id: joint_345
                                            objectName: "joint_345"
                                            position: Qt.vector3d(-0.000940553, -0.0507123, -0.000263384)
                                            Node {
                                                id: joint_356
                                                objectName: "joint_356"
                                                position: Qt.vector3d(-0.000906042, -0.0507216, -0.000331291)
                                                Node {
                                                    id: joint_367
                                                    objectName: "joint_367"
                                                    position: Qt.vector3d(-0.000872076, -0.0507486, -0.000393212)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_335
                                        objectName: "joint_335"
                                        position: Qt.vector3d(-1.78571e-08, 0.0703579, -0.143863)
                                        Node {
                                            id: joint_346
                                            objectName: "joint_346"
                                            position: Qt.vector3d(0, -0.0541951, 0)
                                            Node {
                                                id: joint_357
                                                objectName: "joint_357"
                                                position: Qt.vector3d(0, -0.054195, 0)
                                                Node {
                                                    id: joint_368
                                                    objectName: "joint_368"
                                                    position: Qt.vector3d(0, -0.0541954, 0)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_336
                                        objectName: "joint_336"
                                        position: Qt.vector3d(0.0789818, 0.0677004, -0.125666)
                                        Node {
                                            id: joint_347
                                            objectName: "joint_347"
                                            position: Qt.vector3d(0.000940544, -0.0507122, -0.000263359)
                                            Node {
                                                id: joint_358
                                                objectName: "joint_358"
                                                position: Qt.vector3d(0.000906042, -0.0507217, -0.000331291)
                                                Node {
                                                    id: joint_369
                                                    objectName: "joint_369"
                                                    position: Qt.vector3d(0.000872067, -0.0507486, -0.000393212)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_337
                                        objectName: "joint_337"
                                        position: Qt.vector3d(0.130793, 0.0619845, -0.0652885)
                                        Node {
                                            id: joint_348
                                            objectName: "joint_348"
                                            position: Qt.vector3d(0.00157435, -0.0423827, -0.000688757)
                                            Node {
                                                id: joint_359
                                                objectName: "joint_359"
                                                position: Qt.vector3d(0.00152913, -0.042394, -0.00080095)
                                                Node {
                                                    id: joint_370
                                                    objectName: "joint_370"
                                                    position: Qt.vector3d(0.00148461, -0.0424305, -0.000905356)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_338
                                        objectName: "joint_338"
                                        position: Qt.vector3d(0.159161, 0.0593263, 0.0145311)
                                        Node {
                                            id: joint_349
                                            objectName: "joint_349"
                                            position: Qt.vector3d(0.0020842, -0.0364727, -0.00073699)
                                            Node {
                                                id: joint_360
                                                objectName: "joint_360"
                                                position: Qt.vector3d(0.0020277, -0.0364883, -0.000831945)
                                                Node {
                                                    id: joint_371
                                                    objectName: "joint_371"
                                                    position: Qt.vector3d(0.00197203, -0.0365225, -0.000919227)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_339
                                        objectName: "joint_339"
                                        position: Qt.vector3d(0.146985, 0.0608942, 0.0797808)
                                        Node {
                                            id: joint_350
                                            objectName: "joint_350"
                                            position: Qt.vector3d(0.00216561, -0.0355425, -0.000482934)
                                            Node {
                                                id: joint_361
                                                objectName: "joint_361"
                                                position: Qt.vector3d(0.00207937, -0.0355704, -0.000456146)
                                                Node {
                                                    id: joint_372
                                                    objectName: "joint_372"
                                                    position: Qt.vector3d(0.00199441, -0.0355917, -0.000423278)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_224
                                objectName: "joint_224"
                                position: Qt.vector3d(-0.0813438, 0.070666, -0.094845)
                                Node {
                                    id: joint_225
                                    objectName: "joint_225"
                                    position: Qt.vector3d(-0.00797703, -0.0225961, -0.0127189)
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: joint_226
                objectName: "joint_226"
                position: Qt.vector3d(-0.183285, 0, -0.0170556)
                Node {
                    id: joint_227
                    objectName: "joint_227"
                    position: Qt.vector3d(0, 0.164919, 0)
                    Node {
                        id: joint_228
                        objectName: "joint_228"
                        position: Qt.vector3d(0.0264453, -0.139548, 0.213106)
                    }
                }
            }
            Node {
                id: joint_229
                objectName: "joint_229"
                position: Qt.vector3d(0.183285, 0, -0.0170556)
                Node {
                    id: joint_230
                    objectName: "joint_230"
                    position: Qt.vector3d(0, 0.164919, 0)
                    Node {
                        id: joint_231
                        objectName: "joint_231"
                        position: Qt.vector3d(-0.0264453, -0.139548, 0.213106)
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
            skin: skin528
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget397,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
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
            skin: skin528
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget410,
                focus_eyes_morphtarget411,
                talk_open_morphtarget412,
                laugh_morphtarget413,
                smile_morphtarget414,
                talk_wide_morphtarget415,
                talk_round_morphtarget416
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin528
            materials: [
                part_2_material
            ]
            morphTargets: [
                blink_morphtarget421,
                happy_eyes_morphtarget422,
                focus_eyes_morphtarget423,
                talk_open_morphtarget424,
                laugh_morphtarget425,
                smile_morphtarget426,
                talk_wide_morphtarget427,
                talk_round_morphtarget428
            ]
        }
        Model {
            id: cutout_3
            objectName: "cutout_3"
            source: "meshes/cutout_3_mesh.mesh"
            skin: skin528
            materials: [
                cutout_3_material
            ]
            morphTargets: [
                morphTarget,
                morphTarget434,
                morphTarget435,
                morphTarget436,
                morphTarget437,
                morphTarget438,
                morphTarget439,
                morphTarget440
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin528
            materials: [
                part_4_material
            ]
            morphTargets: [
                morphTarget445,
                morphTarget446,
                morphTarget447,
                morphTarget448,
                morphTarget449,
                morphTarget450,
                morphTarget451,
                morphTarget452
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin528
            materials: [
                part_5_material
            ]
            morphTargets: [
                blink_morphtarget457,
                happy_eyes_morphtarget458,
                focus_eyes_morphtarget459,
                talk_open_morphtarget460,
                laugh_morphtarget461,
                smile_morphtarget462,
                talk_wide_morphtarget463,
                talk_round_morphtarget464
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin528
            materials: [
                part_6_material
            ]
            morphTargets: [
                blink_morphtarget469,
                happy_eyes_morphtarget470,
                focus_eyes_morphtarget471,
                talk_open_morphtarget472,
                laugh_morphtarget473,
                smile_morphtarget474,
                talk_wide_morphtarget475,
                talk_round_morphtarget476
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin528
            materials: [
                part_7_material
            ]
        }
        Model {
            id: blend_8
            objectName: "blend_8"
            source: "meshes/blend_8_mesh.mesh"
            skin: skin528
            materials: [
                blend_8_material
            ]
        }
        Model {
            id: blend_9
            objectName: "blend_9"
            source: "meshes/blend_9_mesh.mesh"
            skin: skin528
            materials: [
                blend_9_material
            ]
            morphTargets: [
                blink_morphtarget489,
                happy_eyes_morphtarget490,
                focus_eyes_morphtarget491,
                talk_open_morphtarget492,
                laugh_morphtarget493,
                smile_morphtarget494,
                talk_wide_morphtarget495,
                talk_round_morphtarget496
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin528
            materials: [
                part_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin528
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin528
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin528
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin528
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin528
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin528
            materials: [
                part_16_material
            ]
        }
    }

    // Animations:
}
