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
    property real avatarCenter: 1.456808
    property real avatarHeight: 3.247639
    property real avatarWidth: 2.091669

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData435: "maps/textureData435.png"
    property url textureData459: "maps/textureData459.png"
    property url textureData445: "maps/textureData445.png"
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
        source: node.textureData435
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData445
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData459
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
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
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
        id: talk_open_morphtarget370
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget371
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget372
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget373
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget374
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_2_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget379
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget380
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget381
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget382
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget383
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget384
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget385
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget386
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
    PrincipledMaterial {
        id: cutout_4_material
        objectName: "cutout_4"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget395
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget396
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget397
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget398
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget399
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget400
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget401
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget402
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_5_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget407
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget408
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget409
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget410
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget411
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget412
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget413
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget414
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_6_material
        objectName: "part_6"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: blend_7_material
        objectName: "blend_7"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget423
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget424
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget425
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget426
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget427
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget428
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget429
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget430
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_8_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.110, 1.090, 1.065)
        shadowFloor: 0.780
        specularAmount: 0.098
        rimAmount: 0.068
        colorContrast: 1.077
        colorSaturation: 1.145
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.888, 0.982, 0.986)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.996, 0.950, 0.918)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.020
        colorSaturation: 1.044
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.926, 0.988, 0.990)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_9_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.110, 1.090, 1.065)
        shadowFloor: 0.780
        specularAmount: 0.098
        rimAmount: 0.068
        colorContrast: 1.077
        colorSaturation: 1.145
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.888, 0.982, 0.986)
        roughnessValue: 0.420
    }
    MorphTarget {
        id: blink_morphtarget355
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget356
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.996, 0.950, 0.918)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.020
        colorSaturation: 1.044
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.926, 0.988, 0.990)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: focus_eyes_morphtarget357
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
        roughnessValue: 0.600
    }
    PrincipledMaterial {
        id: blend_17_material
        objectName: "blend_17"
        baseColorMap: _2_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_18_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.030)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.065
        colorSaturation: 1.125
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.380, 0.900, 0.920)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.957, 0.993, 0.994)
        roughnessValue: 0.600
    }
    Skin {
        id: skin476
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
            joint_061,
            joint_062,
            elbow_helper_r,
            shoulder_helper_r,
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
            clavicle_l,
            joint_122,
            upper_arm_l,
            joint_124,
            joint_125,
            joint_126,
            joint_127,
            forearm_l,
            joint_129,
            joint_130,
            joint_131,
            joint_132,
            wrist_l,
            joint_134,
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
            joint_150,
            joint_151,
            elbow_helper_l,
            shoulder_helper_l,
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
            thigh_r,
            knee_r,
            ankle_r,
            joint_324,
            thigh_l,
            knee_l,
            ankle_l,
            joint_328,
            ankle_helper_l,
            knee_helper_l,
            joint_331,
            ankle_helper_r,
            joint_333,
            joint_334,
            joint_335,
            knee_helper_r,
            joint_337,
            joint_338,
            joint_339,
            joint_340,
            joint_341,
            joint_342,
            joint_343,
            joint_344,
            joint_345,
            joint_346
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.51272, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.54089, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.74553, 0, 0, 1, 0.0673212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.74555, 0, 0, 1, -0.0337464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.75756, 0, 0, 1, -0.0337464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.91454, 0, 0, 1, -0.0491196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.08141, 0, 0, 1, -0.0540982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.41944, 0, 0, 1, 0.0414375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.52935, 0, 0, 1, 0.0354571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.97755, 0, 0, 1, -0.027539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.74103e-07, 0, 1, 0, -2.97738, 0, 0, 1, -0.140453, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.060307, 0, 1, 0, -2.63955, 0, 0, 1, -0.0367467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0669375, 0, 1, 0, -2.63767, 0, 0, 1, -0.0788589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.060307, 0, 1, 0, -2.63956, 0, 0, 1, -0.0367467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0669375, 0, 1, 0, -2.63767, 0, 0, 1, -0.0788589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13673, 0, 1, 0, -1.66023, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13673, 0, 1, 0, -1.66023, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17345, 0, 1, 0, -0.999496, 0, 0, 1, -0.0449554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2105, 0, 1, 0, -0.317371, 0, 0, 1, 0.0394544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211266, 0, 1, 0, -0.111924, 0, 0, 1, -0.154589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13673, 0, 1, 0, -1.66023, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13673, 0, 1, 0, -1.66023, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17345, 0, 1, 0, -0.999496, 0, 0, 1, -0.0449571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2105, 0, 1, 0, -0.317371, 0, 0, 1, 0.0394544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211266, 0, 1, 0, -0.111924, 0, 0, 1, -0.154589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132679, 0, 1, 0, -1.7115, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132673, 0, 1, 0, -1.7115, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13925, 0, 1, 0, -1.58074, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13925, 0, 1, 0, -1.58074, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.36822, 0, 0, 1, 0.0494107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.36822, 0, 0, 1, 0.0494107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.32521, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.32521, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.353846, 0, 1, 0, -2.17829, 0, 0, 1, 0.0543206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.269819, 0, 1, 0, -2.24685, 0, 0, 1, 0.0529752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.329838, 0, 1, 0, -2.19788, 0, 0, 1, 0.0539362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.389857, 0, 1, 0, -2.1489, 0, 0, 1, 0.0548973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473883, 0, 1, 0, -2.08034, 0, 0, 1, 0.0550518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.641643, 0, 1, 0, -1.94345, 0, 0, 1, 0.0518171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.563355, 0, 1, 0, -2.00733, 0, 0, 1, 0.0533266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.619275, 0, 1, 0, -1.9617, 0, 0, 1, 0.0522484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.675195, 0, 1, 0, -1.91607, 0, 0, 1, 0.0511702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753482, 0, 1, 0, -1.85218, 0, 0, 1, 0.0496607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.78763, 0, 1, 0, -1.78979, 0, 0, 1, 0.0496607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.758937, 0, 1, 0, -1.835, 0, 0, 1, 0.0319357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.790721, 0, 1, 0, -1.78997, 0, 0, 1, -0.00445357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.815661, 0, 1, 0, -1.75745, 0, 0, 1, -0.024613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.856963, 0, 1, 0, -1.7841, 0, 0, 1, 0.0177232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.895241, 0, 1, 0, -1.74667, 0, 0, 1, 0.0225368, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.922235, 0, 1, 0, -1.72745, 0, 0, 1, 0.0257039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.858743, 0, 1, 0, -1.78852, 0, 0, 1, 0.0453125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.897797, 0, 1, 0, -1.7476, 0, 0, 1, 0.0463286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.932755, 0, 1, 0, -1.7251, 0, 0, 1, 0.0470214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.850437, 0, 1, 0, -1.78718, 0, 0, 1, 0.0714322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.887325, 0, 1, 0, -1.74938, 0, 0, 1, 0.0697282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.919506, 0, 1, 0, -1.72865, 0, 0, 1, 0.0680812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.832061, 0, 1, 0, -1.78281, 0, 0, 1, 0.0932661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.861266, 0, 1, 0, -1.75259, 0, 0, 1, 0.0902153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.881511, 0, 1, 0, -1.73703, 0, 0, 1, 0.0878772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753483, 0, 1, 0, -1.85218, 0, 0, 1, 0.0496607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473883, 0, 1, 0, -2.08034, 0, 0, 1, 0.0550518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473883, 0, 1, 0, -2.08034, 0, 0, 1, 0.0550518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.32521, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134287, 0, 1, 0, -2.56041, 0, 0, 1, 0.0316357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134287, 0, 1, 0, -2.56041, 0, 0, 1, 0.0316357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.004875, 0, 1, 0, -2.8309, 0, 0, 1, -0.121695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0615268, 0, 1, 0, -2.80599, 0, 0, 1, -0.194327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0987607, 0, 1, 0, -2.73436, 0, 0, 1, -0.243048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0011625, 0, 1, 0, -2.8187, 0, 0, 1, -0.124912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00501607, 0, 1, 0, -2.75857, 0, 0, 1, -0.142041, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00869464, 0, 1, 0, -2.69614, 0, 0, 1, -0.142362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0426625, 0, 1, 0, -2.71403, 0, 0, 1, -0.142914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00941964, 0, 1, 0, -2.7892, 0, 0, 1, -0.143537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00865, 0, 1, 0, -2.71492, 0, 0, 1, -0.168709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112746, 0, 1, 0, -2.75544, 0, 0, 1, -0.0990214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144655, 0, 1, 0, -2.65644, 0, 0, 1, -0.0612161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133236, 0, 1, 0, -2.55107, 0, 0, 1, -0.0410536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0863, 0, 1, 0, -2.4529, 0, 0, 1, -0.0390821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115309, 0, 1, 0, -2.52686, 0, 0, 1, -0.0764428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0731428, 0, 1, 0, -2.47154, 0, 0, 1, -0.0828554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155738, 0, 1, 0, -2.61283, 0, 0, 1, 0.0176929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144118, 0, 1, 0, -2.51266, 0, 0, 1, 0.0134429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149036, 0, 1, 0, -2.67408, 0, 0, 1, -0.0868982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1579, 0, 1, 0, -2.56962, 0, 0, 1, -0.0684214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130825, 0, 1, 0, -2.46843, 0, 0, 1, -0.0696178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112746, 0, 1, 0, -2.75544, 0, 0, 1, -0.0990214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144655, 0, 1, 0, -2.65644, 0, 0, 1, -0.0612161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133236, 0, 1, 0, -2.55107, 0, 0, 1, -0.0410536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0863, 0, 1, 0, -2.4529, 0, 0, 1, -0.0390821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115309, 0, 1, 0, -2.52686, 0, 0, 1, -0.0764428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0731428, 0, 1, 0, -2.47154, 0, 0, 1, -0.0828536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155738, 0, 1, 0, -2.61283, 0, 0, 1, 0.0176929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144116, 0, 1, 0, -2.51266, 0, 0, 1, 0.0134429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149034, 0, 1, 0, -2.67408, 0, 0, 1, -0.0868982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1579, 0, 1, 0, -2.56962, 0, 0, 1, -0.0684214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130823, 0, 1, 0, -2.46843, 0, 0, 1, -0.0696178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0631911, 0, 1, 0, -2.84794, 0, 0, 1, 0.0106232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0907018, 0, 1, 0, -2.81061, 0, 0, 1, -0.10948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177016, 0, 1, 0, -2.69468, 0, 0, 1, 0.0475875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177018, 0, 1, 0, -2.69468, 0, 0, 1, 0.0475875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.190429, 0, 1, 0, -2.67597, 0, 0, 1, 0.117234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195134, 0, 1, 0, -2.56511, 0, 0, 1, 0.125063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155, 0, 1, 0, -2.47501, 0, 0, 1, 0.0765543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.190429, 0, 1, 0, -2.67597, 0, 0, 1, 0.117234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195134, 0, 1, 0, -2.56512, 0, 0, 1, 0.125063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155, 0, 1, 0, -2.47501, 0, 0, 1, 0.0765543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171704, 0, 1, 0, -2.60453, 0, 0, 1, 0.0944286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.01795, 0, 1, 0, -2.53226, 0, 0, 1, -0.101296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01795, 0, 1, 0, -2.53226, 0, 0, 1, -0.101296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.53254, 0, 0, 1, -0.107996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.52726, 0, 0, 1, -0.0832232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.5384, 0, 0, 1, -0.084825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0661571, 0, 1, 0, -2.67801, 0, 0, 1, -0.111598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0661571, 0, 1, 0, -2.67801, 0, 0, 1, -0.111598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0212821, 0, 1, 0, -2.65995, 0, 0, 1, -0.118809, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0212821, 0, 1, 0, -2.65995, 0, 0, 1, -0.118809, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112084, 0, 1, 0, -2.67391, 0, 0, 1, -0.0867161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112084, 0, 1, 0, -2.67391, 0, 0, 1, -0.0867161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277339, 0, 1, 0, -2.36822, 0, 0, 1, 0.0494107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277339, 0, 1, 0, -2.36822, 0, 0, 1, 0.0494107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173789, 0, 1, 0, -2.32521, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173789, 0, 1, 0, -2.32521, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.353845, 0, 1, 0, -2.17829, 0, 0, 1, 0.0541687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.269819, 0, 1, 0, -2.24685, 0, 0, 1, 0.0528941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.329837, 0, 1, 0, -2.19788, 0, 0, 1, 0.0538046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.389856, 0, 1, 0, -2.1489, 0, 0, 1, 0.054715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473881, 0, 1, 0, -2.08034, 0, 0, 1, 0.0550518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.641642, 0, 1, 0, -1.94345, 0, 0, 1, 0.0518182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.563354, 0, 1, 0, -2.00733, 0, 0, 1, 0.0533272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.619274, 0, 1, 0, -1.9617, 0, 0, 1, 0.0522494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.675194, 0, 1, 0, -1.91607, 0, 0, 1, 0.0511715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753482, 0, 1, 0, -1.85218, 0, 0, 1, 0.0496625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.787631, 0, 1, 0, -1.78979, 0, 0, 1, 0.0496625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.758937, 0, 1, 0, -1.835, 0, 0, 1, 0.0319357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.790721, 0, 1, 0, -1.78997, 0, 0, 1, -0.00445178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.815661, 0, 1, 0, -1.75745, 0, 0, 1, -0.0246129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.856963, 0, 1, 0, -1.7841, 0, 0, 1, 0.017725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.89524, 0, 1, 0, -1.74667, 0, 0, 1, 0.0225364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.922235, 0, 1, 0, -1.72745, 0, 0, 1, 0.0257057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.858743, 0, 1, 0, -1.78852, 0, 0, 1, 0.0453143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.897797, 0, 1, 0, -1.74761, 0, 0, 1, 0.0463304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.932755, 0, 1, 0, -1.7251, 0, 0, 1, 0.0470232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.850435, 0, 1, 0, -1.78718, 0, 0, 1, 0.0714339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.887322, 0, 1, 0, -1.74938, 0, 0, 1, 0.0697282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.919505, 0, 1, 0, -1.72865, 0, 0, 1, 0.0680808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.832061, 0, 1, 0, -1.78281, 0, 0, 1, 0.0932679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.861264, 0, 1, 0, -1.75259, 0, 0, 1, 0.0902162, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.88151, 0, 1, 0, -1.73703, 0, 0, 1, 0.0878774, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753482, 0, 1, 0, -1.85218, 0, 0, 1, 0.0496625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473883, 0, 1, 0, -2.08034, 0, 0, 1, 0.0550518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473882, 0, 1, 0, -2.08034, 0, 0, 1, 0.0550518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173789, 0, 1, 0, -2.32521, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2105, 0, 1, 0, 0, 0, 0, 1, 0.0394544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2105, 0, 1, 0, -0.317371, 0, 0, 1, 0.0394544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211266, 0, 1, 0, -0.111924, 0, 0, 1, -0.154589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2105, 0, 1, 0, 0, 0, 0, 1, 0.0394544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2105, 0, 1, 0, -0.317371, 0, 0, 1, 0.0394544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211266, 0, 1, 0, -0.111924, 0, 0, 1, -0.154589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.17366, 0, 0, 1, 0.0701098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0775706, 0, 1, 0, -2.24576, 0, 0, 1, -0.022871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0964109, 0, 1, 0, -2.24198, 0, 0, 1, -0.135596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0917097, 0, 1, 0, -2.12957, 0, 0, 1, -0.128043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0807317, 0, 1, 0, -2.11456, 0, 0, 1, -0.00716651, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0920444, 0, 1, 0, -2.12956, 0, 0, 1, -0.127235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0775706, 0, 1, 0, -2.24576, 0, 0, 1, -0.022871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0964109, 0, 1, 0, -2.24198, 0, 0, 1, -0.135596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0917098, 0, 1, 0, -2.12957, 0, 0, 1, -0.128043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0807317, 0, 1, 0, -2.11456, 0, 0, 1, -0.00716651, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0920444, 0, 1, 0, -2.12956, 0, 0, 1, -0.127235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00903482, 0, 1, 0, -2.67778, 0, 0, 1, -0.171003, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00685536, 0, 1, 0, -2.66492, 0, 0, 1, -0.142202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0406822, 0, 1, 0, -2.67469, 0, 0, 1, -0.153688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0046595, 0, 1, 0, -2.53193, 0, 0, 1, -0.141196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.045351, 0, 1, 0, -2.77489, 0, 0, 1, -0.120195, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0489055, 0, 1, 0, -2.81937, 0, 0, 1, 0.00348036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107368, 0, 1, 0, -2.69034, 0, 0, 1, -0.241525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00673569, 0, 1, 0, -2.60304, 0, 0, 1, -0.105004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149344, 0, 1, 0, -2.73819, 0, 0, 1, 0.0760259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144601, 0, 1, 0, -2.62185, 0, 0, 1, -0.0961366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150365, 0, 1, 0, -2.60376, 0, 0, 1, -0.0712973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144604, 0, 1, 0, -2.62185, 0, 0, 1, -0.0961366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150365, 0, 1, 0, -2.60376, 0, 0, 1, -0.0712973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171438, 0, 1, 0, -2.51902, 0, 0, 1, -0.0678232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161548, 0, 1, 0, -2.56274, 0, 0, 1, 0.0198179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156704, 0, 1, 0, -2.50199, 0, 0, 1, -0.0420393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171437, 0, 1, 0, -2.51902, 0, 0, 1, -0.0678232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161547, 0, 1, 0, -2.56275, 0, 0, 1, 0.0198179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156704, 0, 1, 0, -2.50199, 0, 0, 1, -0.0420393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169115, 0, 1, 0, -2.47526, 0, 0, 1, 0.0284429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136392, 0, 1, 0, -2.4992, 0, 0, 1, -0.0732375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169118, 0, 1, 0, -2.47526, 0, 0, 1, 0.0284429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136392, 0, 1, 0, -2.4992, 0, 0, 1, -0.0732366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163491, 0, 1, 0, -2.4419, 0, 0, 1, -0.0579017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0964669, 0, 1, 0, -2.45588, 0, 0, 1, -0.0796482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.110191, 0, 1, 0, -2.41283, 0, 0, 1, -0.0286731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163491, 0, 1, 0, -2.4419, 0, 0, 1, -0.0579017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0964669, 0, 1, 0, -2.45588, 0, 0, 1, -0.0796491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110191, 0, 1, 0, -2.41283, 0, 0, 1, -0.0286731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188076, 0, 1, 0, -2.62054, 0, 0, 1, 0.11332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188076, 0, 1, 0, -2.62054, 0, 0, 1, 0.11332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123931, 0, 1, 0, -2.51771, 0, 0, 1, 0.00917636, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123931, 0, 1, 0, -2.51771, 0, 0, 1, 0.00917636, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0991729, 0, 1, 0, -2.67367, 0, 0, 1, 0.167652, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131395, 0, 1, 0, -2.55554, 0, 0, 1, 0.214604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143834, 0, 1, 0, -2.46787, 0, 0, 1, 0.260965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165355, 0, 1, 0, -2.38224, 0, 0, 1, 0.306951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194032, 0, 1, 0, -2.29869, 0, 0, 1, 0.35275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228154, 0, 1, 0, -2.21722, 0, 0, 1, 0.398523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.266227, 0, 1, 0, -2.13778, 0, 0, 1, 0.444408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306969, 0, 1, 0, -2.06032, 0, 0, 1, 0.490514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.349317, 0, 1, 0, -1.98475, 0, 0, 1, 0.536927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.392419, 0, 1, 0, -1.91093, 0, 0, 1, 0.583705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.435641, 0, 1, 0, -1.83872, 0, 0, 1, 0.630881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.478563, 0, 1, 0, -1.76794, 0, 0, 1, 0.678463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.52098, 0, 1, 0, -1.69837, 0, 0, 1, 0.726431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.562903, 0, 1, 0, -1.62977, 0, 0, 1, 0.77474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.604558, 0, 1, 0, -1.56186, 0, 0, 1, 0.82332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.646384, 0, 1, 0, -1.49435, 0, 0, 1, 0.872074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.689038, 0, 1, 0, -1.42689, 0, 0, 1, 0.920881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.73339, 0, 1, 0, -1.35913, 0, 0, 1, 0.96959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.780527, 0, 1, 0, -1.29068, 0, 0, 1, 1.01803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.83175, 0, 1, 0, -1.22111, 0, 0, 1, 1.066, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.888574, 0, 1, 0, -1.14997, 0, 0, 1, 1.11327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0991729, 0, 1, 0, -2.67367, 0, 0, 1, 0.167652, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131395, 0, 1, 0, -2.55554, 0, 0, 1, 0.214604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143834, 0, 1, 0, -2.46787, 0, 0, 1, 0.260965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165355, 0, 1, 0, -2.38224, 0, 0, 1, 0.306951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194032, 0, 1, 0, -2.29869, 0, 0, 1, 0.35275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228154, 0, 1, 0, -2.21722, 0, 0, 1, 0.398523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.266227, 0, 1, 0, -2.13778, 0, 0, 1, 0.444408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306969, 0, 1, 0, -2.06032, 0, 0, 1, 0.490514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.349317, 0, 1, 0, -1.98475, 0, 0, 1, 0.536927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.392419, 0, 1, 0, -1.91093, 0, 0, 1, 0.583705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.435641, 0, 1, 0, -1.83872, 0, 0, 1, 0.630881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.478563, 0, 1, 0, -1.76794, 0, 0, 1, 0.678463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.52098, 0, 1, 0, -1.69837, 0, 0, 1, 0.726431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.562903, 0, 1, 0, -1.62977, 0, 0, 1, 0.77474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.604558, 0, 1, 0, -1.56186, 0, 0, 1, 0.82332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.646384, 0, 1, 0, -1.49435, 0, 0, 1, 0.872074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.689038, 0, 1, 0, -1.42689, 0, 0, 1, 0.920881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.73339, 0, 1, 0, -1.35913, 0, 0, 1, 0.96959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.780527, 0, 1, 0, -1.29068, 0, 0, 1, 1.01803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.83175, 0, 1, 0, -1.22111, 0, 0, 1, 1.066, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.888574, 0, 1, 0, -1.14997, 0, 0, 1, 1.11327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.520296, 0, 1, 0, -1.7198, 0, 0, 1, 0.730845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.490893, 0, 1, 0, -1.70327, 0, 0, 1, 0.741068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.520618, 0, 1, 0, -1.7197, 0, 0, 1, 0.730438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.491195, 0, 1, 0, -1.70356, 0, 0, 1, 0.741232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171704, 0, 1, 0, -2.60453, 0, 0, 1, 0.0944286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.743006, 0, 1, 0, -1.86062, 0, 0, 1, 0.0604679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.723828, 0, 1, 0, -1.81684, 0, 0, 1, 0.0529875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172477, 0, 1, 0, -2.35097, 0, 0, 1, -0.0253036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188832, 0, 1, 0, -2.30476, 0, 0, 1, -0.0546411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172477, 0, 1, 0, -2.35097, 0, 0, 1, -0.0253036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172477, 0, 1, 0, -2.35097, 0, 0, 1, -0.0253054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.321394, 0, 1, 0, -2.2775, 0, 0, 1, 0.0697911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.341235, 0, 1, 0, -2.29296, 0, 0, 1, 0.126054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.314996, 0, 1, 0, -2.27542, 0, 0, 1, 0.0403518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.317402, 0, 1, 0, -2.26952, 0, 0, 1, -0.0145732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.99617, 0, 0, 1, 0.0840554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.8757, 0, 0, 1, 0.340125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.90112, 0, 0, 1, 0.356914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.91637, 0, 0, 1, 0.353016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.0064, 0, 0, 1, 0.349138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.11797, 0, 0, 1, 0.354168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.14257, 0, 0, 1, 0.355091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0672571, 0, 1, 0, -2.2981, 0, 0, 1, 0.33618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0672571, 0, 1, 0, -2.2981, 0, 0, 1, 0.33618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0531411, 0, 1, 0, -2.08814, 0, 0, 1, 0.341523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116977, 0, 1, 0, -2.08221, 0, 0, 1, 0.339882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178824, 0, 1, 0, -2.00322, 0, 0, 1, 0.337579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.237462, 0, 1, 0, -1.89325, 0, 0, 1, 0.337857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240462, 0, 1, 0, -1.88002, 0, 0, 1, 0.347596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.242993, 0, 1, 0, -1.86689, 0, 0, 1, 0.35552, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.244748, 0, 1, 0, -1.85779, 0, 0, 1, 0.361011, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251005, 0, 1, 0, -1.86103, 0, 0, 1, 0.341143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25513, 0, 1, 0, -1.84637, 0, 0, 1, 0.339955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258081, 0, 1, 0, -1.83481, 0, 0, 1, 0.339013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246656, 0, 1, 0, -1.8673, 0, 0, 1, 0.321918, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.249239, 0, 1, 0, -1.85735, 0, 0, 1, 0.318671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.250891, 0, 1, 0, -1.85101, 0, 0, 1, 0.316604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0531411, 0, 1, 0, -2.08814, 0, 0, 1, 0.341523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116977, 0, 1, 0, -2.08221, 0, 0, 1, 0.339882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178824, 0, 1, 0, -2.00322, 0, 0, 1, 0.337579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.237464, 0, 1, 0, -1.89326, 0, 0, 1, 0.337857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240462, 0, 1, 0, -1.88002, 0, 0, 1, 0.347596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.242993, 0, 1, 0, -1.86689, 0, 0, 1, 0.35552, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.244748, 0, 1, 0, -1.85779, 0, 0, 1, 0.361011, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251007, 0, 1, 0, -1.86103, 0, 0, 1, 0.341143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.25513, 0, 1, 0, -1.84637, 0, 0, 1, 0.339955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258081, 0, 1, 0, -1.83481, 0, 0, 1, 0.339013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246656, 0, 1, 0, -1.8673, 0, 0, 1, 0.321918, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.249241, 0, 1, 0, -1.85735, 0, 0, 1, 0.318671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.250891, 0, 1, 0, -1.85101, 0, 0, 1, 0.316604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.08195, 0, 0, 1, 0.451357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108916, 0, 1, 0, -1.8757, 0, 0, 1, 0.340125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113375, 0, 1, 0, -1.85242, 0, 0, 1, 0.476368, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112182, 0, 1, 0, -1.74801, 0, 0, 1, 0.548611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112182, 0, 1, 0, -1.7844, 0, 0, 1, 0.63758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108916, 0, 1, 0, -1.8757, 0, 0, 1, 0.340125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113375, 0, 1, 0, -1.85242, 0, 0, 1, 0.476368, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112182, 0, 1, 0, -1.74801, 0, 0, 1, 0.548611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112182, 0, 1, 0, -1.7844, 0, 0, 1, 0.63758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.84187, 0, 0, 1, 0.215198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.71079, 0, 0, 1, 0.334841, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.61272, 0, 0, 1, 0.471418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.50191, 0, 0, 1, 0.643738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.39089, 0, 0, 1, 0.834246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119009, 0, 1, 0, -2.16753, 0, 0, 1, 0.343891, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119009, 0, 1, 0, -2.16753, 0, 0, 1, 0.343889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.21569, 0, 0, 1, 0.350659, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.27868, 0, 0, 1, 0.327098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0171804, 0, 1, 0, -2.15637, 0, 0, 1, 0.478266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0171804, 0, 1, 0, -2.15637, 0, 0, 1, 0.478266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.17877, 0, 0, 1, 0.39757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101929, 0, 1, 0, -2.12635, 0, 0, 1, 0.364145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101929, 0, 1, 0, -2.12635, 0, 0, 1, 0.364145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.77633, 0, 0, 1, 0.155377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.752595, 0, 1, 0, -1.83873, 0, 0, 1, 0.064208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13673, 0, 1, 0, -1.66023, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17345, 0, 1, 0, -0.999496, 0, 0, 1, -0.0449571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2105, 0, 1, 0, -0.317371, 0, 0, 1, 0.0394544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.21101, 0, 1, 0, -0.0765651, 0, 0, 1, -0.089908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13673, 0, 1, 0, -1.66023, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17345, 0, 1, 0, -0.999496, 0, 0, 1, -0.0449554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2105, 0, 1, 0, -0.317371, 0, 0, 1, 0.0394544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21101, 0, 1, 0, -0.0765651, 0, 0, 1, -0.089908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210414, 0, 1, 0, -0.317462, 0, 0, 1, 0.0390294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17345, 0, 1, 0, -0.999496, 0, 0, 1, -0.0449554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175314, 0, 1, 0, -1.21035, 0, 0, 1, -0.0347571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210414, 0, 1, 0, -0.317462, 0, 0, 1, 0.0390294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268495, 0, 1, 0, -0.29901, 0, 0, 1, 0.0256669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216811, 0, 1, 0, -0.400932, 0, 0, 1, 0.0490473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.281516, 0, 1, 0, -0.379532, 0, 0, 1, 0.0479705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17345, 0, 1, 0, -0.999494, 0, 0, 1, -0.044957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175307, 0, 1, 0, -1.21035, 0, 0, 1, -0.0347589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.260087, 0, 1, 0, -0.368832, 0, 0, 1, 0.0485089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0981845, 0, 1, 0, -0.340298, 0, 0, 1, 0.0510214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268495, 0, 1, 0, -0.29901, 0, 0, 1, 0.0256669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254209, 0, 1, 0, -0.28983, 0, 0, 1, 0.000666938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254209, 0, 1, 0, -0.28983, 0, 0, 1, 0.000666938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316199, 0, 1, 0, -2.26657, 0, 0, 1, 0.0128893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310583, 0, 1, 0, -2.25869, 0, 0, 1, 0.141048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.331314, 0, 1, 0, -2.28523, 0, 0, 1, 0.0979223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.28502, 0, 1, 0, -2.24916, 0, 0, 1, -0.0333568, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 1.51272, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0281715, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.204641, -0.0673212)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(0, 2.19345e-05, 0.101068)
                            Node {
                                id: joint_017
                                objectName: "joint_017"
                                position: Qt.vector3d(0.13673, -0.0853285, -0.020025)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0367196, -0.660731, 0.0312339)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.03705, -0.682125, -0.0844098)
                                            Node {
                                                id: joint_021
                                                objectName: "joint_021"
                                                position: Qt.vector3d(0.000765715, -0.205447, 0.194044)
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
                                        position: Qt.vector3d(0.0367196, -0.660731, 0.0312339)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.03705, -0.682125, -0.0844098)
                                            Node {
                                                id: joint_328
                                                objectName: "joint_328"
                                                position: Qt.vector3d(0.000510437, -0.240806, 0.129362)
                                            }
                                            Node {
                                                id: joint_340
                                                objectName: "joint_340"
                                                position: Qt.vector3d(0.0579946, -0.0183605, 0.0137875)
                                                Node {
                                                    id: joint_341
                                                    objectName: "joint_341"
                                                    position: Qt.vector3d(-0.0142857, -0.00918034, 0.025)
                                                }
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0369643, -0.682034, -0.0839848)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0367196, -0.660731, 0.0312339)
                                    }
                                    Node {
                                        id: joint_331
                                        objectName: "joint_331"
                                        position: Qt.vector3d(0.0385839, -0.449879, 0.0210357)
                                    }
                                }
                            }
                            Node {
                                id: joint_022
                                objectName: "joint_022"
                                position: Qt.vector3d(-0.13673, -0.0853285, -0.020025)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0367196, -0.660731, 0.0312357)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.03705, -0.682125, -0.0844116)
                                            Node {
                                                id: joint_026
                                                objectName: "joint_026"
                                                position: Qt.vector3d(-0.000765715, -0.205447, 0.194044)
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
                                        position: Qt.vector3d(-0.0367196, -0.660731, 0.0312357)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.03705, -0.682125, -0.0844116)
                                            Node {
                                                id: joint_324
                                                objectName: "joint_324"
                                                position: Qt.vector3d(-0.000510437, -0.240806, 0.129362)
                                            }
                                            Node {
                                                id: joint_333
                                                objectName: "joint_333"
                                                position: Qt.vector3d(-0.0579946, -0.0183605, 0.0137875)
                                                Node {
                                                    id: joint_342
                                                    objectName: "joint_342"
                                                    position: Qt.vector3d(0.0142857, -0.00918034, 0.025)
                                                }
                                            }
                                            Node {
                                                id: joint_334
                                                objectName: "joint_334"
                                                position: Qt.vector3d(-0.0063107, 0.0835609, -0.00959284)
                                                Node {
                                                    id: joint_335
                                                    objectName: "joint_335"
                                                    position: Qt.vector3d(-0.0647053, -0.0214, 0.00107679)
                                                    Node {
                                                        id: joint_338
                                                        objectName: "joint_338"
                                                        position: Qt.vector3d(0.0214286, -0.0107, -0.000538387)
                                                    }
                                                }
                                                Node {
                                                    id: joint_339
                                                    objectName: "joint_339"
                                                    position: Qt.vector3d(0.118626, -0.0606333, -0.0019741)
                                                }
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0369643, -0.682034, -0.0839866)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0367196, -0.660732, 0.0312356)
                                    }
                                    Node {
                                        id: joint_337
                                        objectName: "joint_337"
                                        position: Qt.vector3d(-0.0385768, -0.449879, 0.0210375)
                                    }
                                }
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(0.132679, -0.0340505, -0.15502)
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(-0.132673, -0.0340505, -0.15502)
                            }
                            Node {
                                id: joint_029
                                objectName: "joint_029"
                                position: Qt.vector3d(0.13925, -0.164813, -0.158368)
                            }
                            Node {
                                id: joint_030
                                objectName: "joint_030"
                                position: Qt.vector3d(-0.13925, -0.164813, -0.158368)
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0120246, 0.101068)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(0, 0.156986, 0.0153732)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(0, 0.166863, 0.00497857)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(0, 0.338035, -0.0955357)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(0, 0.109913, 0.00598036)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(0, 0.448194, 0.0629961)
                                                Node {
                                                    id: joint_012
                                                    objectName: "joint_012"
                                                    position: Qt.vector3d(-9.74103e-07, -0.000167574, 0.112914)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.060307, 0.110201, 0.0722038)
                                                Node {
                                                    id: joint_014
                                                    objectName: "joint_014"
                                                    position: Qt.vector3d(0.00663047, -0.00188719, 0.0421122)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.060307, 0.110204, 0.0722038)
                                                Node {
                                                    id: joint_016
                                                    objectName: "joint_016"
                                                    position: Qt.vector3d(-0.00663047, -0.00189018, 0.0421122)
                                                }
                                            }
                                            Node {
                                                id: joint_065
                                                objectName: "joint_065"
                                                position: Qt.vector3d(0.134287, 0.0310527, 0.00382143)
                                                Node {
                                                    id: joint_203
                                                    objectName: "joint_203"
                                                    position: Qt.vector3d(-0.0103564, -0.042699, 0.0224594)
                                                }
                                            }
                                            Node {
                                                id: joint_066
                                                objectName: "joint_066"
                                                position: Qt.vector3d(-0.134287, 0.0310527, 0.00382143)
                                                Node {
                                                    id: joint_202
                                                    objectName: "joint_202"
                                                    position: Qt.vector3d(0.0103564, -0.0426979, 0.0224594)
                                                }
                                            }
                                            Node {
                                                id: joint_067
                                                objectName: "joint_067"
                                                position: Qt.vector3d(-0.004875, 0.301542, 0.157152)
                                                Node {
                                                    id: joint_068
                                                    objectName: "joint_068"
                                                    position: Qt.vector3d(-0.0566518, -0.0249067, 0.0726322)
                                                    Node {
                                                        id: joint_069
                                                        objectName: "joint_069"
                                                        position: Qt.vector3d(-0.0372339, -0.0716291, 0.0487214)
                                                        Node {
                                                            id: joint_177
                                                            objectName: "joint_177"
                                                            position: Qt.vector3d(-0.00860695, -0.0440162, -0.00152339)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_178
                                                        objectName: "joint_178"
                                                        position: Qt.vector3d(0.0682625, -0.202948, -0.0893227)
                                                    }
                                                }
                                                Node {
                                                    id: joint_179
                                                    objectName: "joint_179"
                                                    position: Qt.vector3d(0.154219, -0.0927091, -0.197721)
                                                }
                                            }
                                            Node {
                                                id: joint_070
                                                objectName: "joint_070"
                                                position: Qt.vector3d(-0.0011625, 0.289346, 0.16037)
                                                Node {
                                                    id: joint_071
                                                    objectName: "joint_071"
                                                    position: Qt.vector3d(-0.00385357, -0.0601273, 0.0171286)
                                                    Node {
                                                        id: joint_072
                                                        objectName: "joint_072"
                                                        position: Qt.vector3d(-0.00367857, -0.0624324, 0.000321414)
                                                        Node {
                                                            id: joint_172
                                                            objectName: "joint_172"
                                                            position: Qt.vector3d(0.00183929, -0.0312162, -0.00016072)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_073
                                                        objectName: "joint_073"
                                                        position: Qt.vector3d(0.0476786, -0.0445461, 0.0008732)
                                                        Node {
                                                            id: joint_173
                                                            objectName: "joint_173"
                                                            position: Qt.vector3d(-0.00198029, -0.0393372, 0.010774)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_174
                                                        objectName: "joint_174"
                                                        position: Qt.vector3d(0.00967557, -0.226642, -0.000845458)
                                                    }
                                                }
                                                Node {
                                                    id: joint_074
                                                    objectName: "joint_074"
                                                    position: Qt.vector3d(-0.00825714, -0.0294947, 0.018625)
                                                    Node {
                                                        id: joint_075
                                                        objectName: "joint_075"
                                                        position: Qt.vector3d(0.000769641, -0.0742825, 0.0251714)
                                                        Node {
                                                            id: joint_171
                                                            objectName: "joint_171"
                                                            position: Qt.vector3d(-0.000384821, -0.0371415, 0.00229362)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_076
                                                objectName: "joint_076"
                                                position: Qt.vector3d(0.112746, 0.226086, 0.134479)
                                                Node {
                                                    id: joint_077
                                                    objectName: "joint_077"
                                                    position: Qt.vector3d(0.0319089, -0.0989977, -0.0378054)
                                                    Node {
                                                        id: joint_078
                                                        objectName: "joint_078"
                                                        position: Qt.vector3d(-0.0114196, -0.105367, -0.0201625)
                                                        Node {
                                                            id: joint_079
                                                            objectName: "joint_079"
                                                            position: Qt.vector3d(-0.0469357, -0.0981723, -0.00197143)
                                                            Node {
                                                                id: joint_199
                                                                objectName: "joint_199"
                                                                position: Qt.vector3d(0.023891, -0.0400745, -0.010409)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_080
                                                            objectName: "joint_080"
                                                            position: Qt.vector3d(-0.0179268, -0.0242113, 0.0353893)
                                                            Node {
                                                                id: joint_081
                                                                objectName: "joint_081"
                                                                position: Qt.vector3d(-0.0421661, -0.0553218, 0.00641251)
                                                                Node {
                                                                    id: joint_198
                                                                    objectName: "joint_198"
                                                                    position: Qt.vector3d(0.023324, -0.0156582, -0.00320626)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_193
                                                                objectName: "joint_193"
                                                                position: Qt.vector3d(0.021083, -0.0276609, -0.00320625)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_189
                                                            objectName: "joint_189"
                                                            position: Qt.vector3d(0.0234678, -0.0490859, 0.000985712)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_082
                                                        objectName: "joint_082"
                                                        position: Qt.vector3d(0.0110822, -0.0436083, -0.0789089)
                                                        Node {
                                                            id: joint_083
                                                            objectName: "joint_083"
                                                            position: Qt.vector3d(-0.0116197, -0.100174, 0.00425)
                                                            Node {
                                                                id: joint_192
                                                                objectName: "joint_192"
                                                                position: Qt.vector3d(0.0249999, -0.0373987, -0.015)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_188
                                                            objectName: "joint_188"
                                                            position: Qt.vector3d(0.00580978, -0.050087, -0.00212501)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_183
                                                        objectName: "joint_183"
                                                        position: Qt.vector3d(0.00570978, -0.0526837, 0.0100813)
                                                    }
                                                }
                                                Node {
                                                    id: joint_084
                                                    objectName: "joint_084"
                                                    position: Qt.vector3d(0.0362893, -0.0813634, -0.0121232)
                                                    Node {
                                                        id: joint_085
                                                        objectName: "joint_085"
                                                        position: Qt.vector3d(0.00886427, -0.10446, -0.0184768)
                                                        Node {
                                                            id: joint_086
                                                            objectName: "joint_086"
                                                            position: Qt.vector3d(-0.027075, -0.101185, 0.00119642)
                                                            Node {
                                                                id: joint_197
                                                                objectName: "joint_197"
                                                                position: Qt.vector3d(0.032666, -0.0265312, -0.0117162)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_187
                                                            objectName: "joint_187"
                                                            position: Qt.vector3d(0.0135375, -0.0505922, -0.000598222)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_182
                                                        objectName: "joint_182"
                                                        position: Qt.vector3d(-0.00443217, -0.0522303, 0.00923841)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_087
                                                objectName: "joint_087"
                                                position: Qt.vector3d(-0.112746, 0.226086, 0.134479)
                                                Node {
                                                    id: joint_088
                                                    objectName: "joint_088"
                                                    position: Qt.vector3d(-0.0319089, -0.0989977, -0.0378054)
                                                    Node {
                                                        id: joint_089
                                                        objectName: "joint_089"
                                                        position: Qt.vector3d(0.0114196, -0.105369, -0.0201625)
                                                        Node {
                                                            id: joint_090
                                                            objectName: "joint_090"
                                                            position: Qt.vector3d(0.0469357, -0.0981696, -0.00197143)
                                                            Node {
                                                                id: joint_196
                                                                objectName: "joint_196"
                                                                position: Qt.vector3d(-0.023891, -0.0400734, -0.010409)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_091
                                                            objectName: "joint_091"
                                                            position: Qt.vector3d(0.0179268, -0.0242086, 0.0353893)
                                                            Node {
                                                                id: joint_092
                                                                objectName: "joint_092"
                                                                position: Qt.vector3d(0.0421661, -0.0553218, 0.00641072)
                                                                Node {
                                                                    id: joint_195
                                                                    objectName: "joint_195"
                                                                    position: Qt.vector3d(-0.023324, -0.0156582, -0.00320536)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_191
                                                                objectName: "joint_191"
                                                                position: Qt.vector3d(-0.021083, -0.0276609, -0.00320536)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_186
                                                            objectName: "joint_186"
                                                            position: Qt.vector3d(-0.0234678, -0.0490851, 0.000985712)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_093
                                                        objectName: "joint_093"
                                                        position: Qt.vector3d(-0.0110822, -0.0436083, -0.0789089)
                                                        Node {
                                                            id: joint_094
                                                            objectName: "joint_094"
                                                            position: Qt.vector3d(0.0116214, -0.100176, 0.00425)
                                                            Node {
                                                                id: joint_190
                                                                objectName: "joint_190"
                                                                position: Qt.vector3d(-0.024999, -0.0373993, -0.015)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_185
                                                            objectName: "joint_185"
                                                            position: Qt.vector3d(-0.00581064, -0.0500886, -0.00212501)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_181
                                                        objectName: "joint_181"
                                                        position: Qt.vector3d(-0.00570978, -0.0526845, 0.0100812)
                                                    }
                                                }
                                                Node {
                                                    id: joint_095
                                                    objectName: "joint_095"
                                                    position: Qt.vector3d(-0.0362875, -0.0813634, -0.0121232)
                                                    Node {
                                                        id: joint_096
                                                        objectName: "joint_096"
                                                        position: Qt.vector3d(-0.00886607, -0.10446, -0.0184768)
                                                        Node {
                                                            id: joint_097
                                                            objectName: "joint_097"
                                                            position: Qt.vector3d(0.0270768, -0.101184, 0.00119643)
                                                            Node {
                                                                id: joint_194
                                                                objectName: "joint_194"
                                                                position: Qt.vector3d(-0.0326673, -0.0265307, -0.0117162)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_184
                                                            objectName: "joint_184"
                                                            position: Qt.vector3d(-0.0135384, -0.0505922, -0.000598222)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_180
                                                        objectName: "joint_180"
                                                        position: Qt.vector3d(0.00443317, -0.0522303, 0.00923841)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_098
                                                objectName: "joint_098"
                                                position: Qt.vector3d(0.0631911, 0.318583, 0.0248339)
                                                Node {
                                                    id: joint_176
                                                    objectName: "joint_176"
                                                    position: Qt.vector3d(-0.0142855, -0.0285713, 0.00714286)
                                                }
                                            }
                                            Node {
                                                id: joint_099
                                                objectName: "joint_099"
                                                position: Qt.vector3d(0.0907018, 0.281254, 0.144937)
                                                Node {
                                                    id: joint_175
                                                    objectName: "joint_175"
                                                    position: Qt.vector3d(-0.0453508, -0.0357143, 0.0107143)
                                                }
                                            }
                                            Node {
                                                id: joint_100
                                                objectName: "joint_100"
                                                position: Qt.vector3d(0.177016, 0.165331, -0.0121304)
                                            }
                                            Node {
                                                id: joint_101
                                                objectName: "joint_101"
                                                position: Qt.vector3d(-0.177018, 0.165331, -0.0121304)
                                            }
                                            Node {
                                                id: joint_102
                                                objectName: "joint_102"
                                                position: Qt.vector3d(0.190429, 0.146617, -0.0817768)
                                                Node {
                                                    id: joint_103
                                                    objectName: "joint_103"
                                                    position: Qt.vector3d(0.00470534, -0.110857, -0.00782859)
                                                    Node {
                                                        id: joint_104
                                                        objectName: "joint_104"
                                                        position: Qt.vector3d(-0.0401336, -0.0901053, 0.0485082)
                                                    }
                                                }
                                                Node {
                                                    id: joint_201
                                                    objectName: "joint_201"
                                                    position: Qt.vector3d(-0.0023527, -0.0554286, 0.0039143)
                                                }
                                            }
                                            Node {
                                                id: joint_105
                                                objectName: "joint_105"
                                                position: Qt.vector3d(-0.190429, 0.146617, -0.0817768)
                                                Node {
                                                    id: joint_106
                                                    objectName: "joint_106"
                                                    position: Qt.vector3d(-0.00470534, -0.110856, -0.00782859)
                                                    Node {
                                                        id: joint_107
                                                        objectName: "joint_107"
                                                        position: Qt.vector3d(0.0401336, -0.0901053, 0.0485082)
                                                        Node {
                                                            id: joint_108
                                                            objectName: "joint_108"
                                                            position: Qt.vector3d(0.326704, 0.129517, -0.0178743)
                                                        }
                                                        Node {
                                                            id: joint_204
                                                            objectName: "joint_204"
                                                            position: Qt.vector3d(0.254173, 0.198655, -0.0910979)
                                                            Node {
                                                                id: joint_205
                                                                objectName: "joint_205"
                                                                position: Qt.vector3d(0.0322222, -0.118124, -0.0469516)
                                                                Node {
                                                                    id: joint_206
                                                                    objectName: "joint_206"
                                                                    position: Qt.vector3d(0.012439, -0.0876732, -0.0463617)
                                                                    Node {
                                                                        id: joint_207
                                                                        objectName: "joint_207"
                                                                        position: Qt.vector3d(0.0215207, -0.0856247, -0.045986)
                                                                        Node {
                                                                            id: joint_208
                                                                            objectName: "joint_208"
                                                                            position: Qt.vector3d(0.0286768, -0.083549, -0.0457984)
                                                                            Node {
                                                                                id: joint_209
                                                                                objectName: "joint_209"
                                                                                position: Qt.vector3d(0.0341224, -0.0814758, -0.0457732)
                                                                                Node {
                                                                                    id: joint_210
                                                                                    objectName: "joint_210"
                                                                                    position: Qt.vector3d(0.0380726, -0.0794362, -0.0458845)
                                                                                    Node {
                                                                                        id: joint_211
                                                                                        objectName: "joint_211"
                                                                                        position: Qt.vector3d(0.0407426, -0.0774596, -0.0461063)
                                                                                        Node {
                                                                                            id: joint_212
                                                                                            objectName: "joint_212"
                                                                                            position: Qt.vector3d(0.0423474, -0.0755758, -0.0464129)
                                                                                            Node {
                                                                                                id: joint_213
                                                                                                objectName: "joint_213"
                                                                                                position: Qt.vector3d(0.0431022, -0.0738149, -0.0467782)
                                                                                                Node {
                                                                                                    id: joint_214
                                                                                                    objectName: "joint_214"
                                                                                                    position: Qt.vector3d(0.043222, -0.0722079, -0.0471764)
                                                                                                    Node {
                                                                                                        id: joint_215
                                                                                                        objectName: "joint_215"
                                                                                                        position: Qt.vector3d(0.0429221, -0.0707831, -0.0475815)
                                                                                                        Node {
                                                                                                            id: joint_216
                                                                                                            objectName: "joint_216"
                                                                                                            position: Qt.vector3d(0.0424174, -0.0695715, -0.0479678)
                                                                                                            Node {
                                                                                                                id: joint_217
                                                                                                                objectName: "joint_217"
                                                                                                                position: Qt.vector3d(0.0419231, -0.0686026, -0.0483094)
                                                                                                                Node {
                                                                                                                    id: joint_218
                                                                                                                    objectName: "joint_218"
                                                                                                                    position: Qt.vector3d(0.0416544, -0.0679068, -0.0485802)
                                                                                                                    Node {
                                                                                                                        id: joint_219
                                                                                                                        objectName: "joint_219"
                                                                                                                        position: Qt.vector3d(0.0418263, -0.067514, -0.0487543)
                                                                                                                        Node {
                                                                                                                            id: joint_220
                                                                                                                            objectName: "joint_220"
                                                                                                                            position: Qt.vector3d(0.042654, -0.0674542, -0.0488063)
                                                                                                                            Node {
                                                                                                                                id: joint_221
                                                                                                                                objectName: "joint_221"
                                                                                                                                position: Qt.vector3d(0.0443523, -0.0677568, -0.0487096)
                                                                                                                                Node {
                                                                                                                                    id: joint_222
                                                                                                                                    objectName: "joint_222"
                                                                                                                                    position: Qt.vector3d(0.0471369, -0.0684527, -0.0484387)
                                                                                                                                    Node {
                                                                                                                                        id: joint_223
                                                                                                                                        objectName: "joint_223"
                                                                                                                                        position: Qt.vector3d(0.0512225, -0.0695715, -0.0479677)
                                                                                                                                        Node {
                                                                                                                                            id: joint_224
                                                                                                                                            objectName: "joint_224"
                                                                                                                                            position: Qt.vector3d(0.0568242, -0.0711426, -0.0472708)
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
                                                            id: joint_225
                                                            objectName: "joint_225"
                                                            position: Qt.vector3d(0.0558274, 0.198655, -0.0910979)
                                                            Node {
                                                                id: joint_226
                                                                objectName: "joint_226"
                                                                position: Qt.vector3d(-0.0322222, -0.118124, -0.0469516)
                                                                Node {
                                                                    id: joint_227
                                                                    objectName: "joint_227"
                                                                    position: Qt.vector3d(-0.012439, -0.0876732, -0.0463617)
                                                                    Node {
                                                                        id: joint_228
                                                                        objectName: "joint_228"
                                                                        position: Qt.vector3d(-0.0215207, -0.0856247, -0.045986)
                                                                        Node {
                                                                            id: joint_229
                                                                            objectName: "joint_229"
                                                                            position: Qt.vector3d(-0.0286768, -0.083549, -0.0457984)
                                                                            Node {
                                                                                id: joint_230
                                                                                objectName: "joint_230"
                                                                                position: Qt.vector3d(-0.0341224, -0.0814758, -0.0457732)
                                                                                Node {
                                                                                    id: joint_231
                                                                                    objectName: "joint_231"
                                                                                    position: Qt.vector3d(-0.0380726, -0.0794362, -0.0458845)
                                                                                    Node {
                                                                                        id: joint_232
                                                                                        objectName: "joint_232"
                                                                                        position: Qt.vector3d(-0.0407426, -0.0774596, -0.0461063)
                                                                                        Node {
                                                                                            id: joint_233
                                                                                            objectName: "joint_233"
                                                                                            position: Qt.vector3d(-0.0423474, -0.0755758, -0.0464129)
                                                                                            Node {
                                                                                                id: joint_234
                                                                                                objectName: "joint_234"
                                                                                                position: Qt.vector3d(-0.0431022, -0.0738149, -0.0467782)
                                                                                                Node {
                                                                                                    id: joint_235
                                                                                                    objectName: "joint_235"
                                                                                                    position: Qt.vector3d(-0.043222, -0.0722079, -0.0471764)
                                                                                                    Node {
                                                                                                        id: joint_236
                                                                                                        objectName: "joint_236"
                                                                                                        position: Qt.vector3d(-0.0429221, -0.0707831, -0.0475815)
                                                                                                        Node {
                                                                                                            id: joint_237
                                                                                                            objectName: "joint_237"
                                                                                                            position: Qt.vector3d(-0.0424174, -0.0695715, -0.0479678)
                                                                                                            Node {
                                                                                                                id: joint_238
                                                                                                                objectName: "joint_238"
                                                                                                                position: Qt.vector3d(-0.0419231, -0.0686026, -0.0483094)
                                                                                                                Node {
                                                                                                                    id: joint_239
                                                                                                                    objectName: "joint_239"
                                                                                                                    position: Qt.vector3d(-0.0416544, -0.0679068, -0.0485802)
                                                                                                                    Node {
                                                                                                                        id: joint_240
                                                                                                                        objectName: "joint_240"
                                                                                                                        position: Qt.vector3d(-0.0418263, -0.067514, -0.0487543)
                                                                                                                        Node {
                                                                                                                            id: joint_241
                                                                                                                            objectName: "joint_241"
                                                                                                                            position: Qt.vector3d(-0.042654, -0.0674542, -0.0488063)
                                                                                                                            Node {
                                                                                                                                id: joint_242
                                                                                                                                objectName: "joint_242"
                                                                                                                                position: Qt.vector3d(-0.0443523, -0.0677568, -0.0487096)
                                                                                                                                Node {
                                                                                                                                    id: joint_243
                                                                                                                                    objectName: "joint_243"
                                                                                                                                    position: Qt.vector3d(-0.0471369, -0.0684527, -0.0484387)
                                                                                                                                    Node {
                                                                                                                                        id: joint_244
                                                                                                                                        objectName: "joint_244"
                                                                                                                                        position: Qt.vector3d(-0.0512225, -0.0695715, -0.0479677)
                                                                                                                                        Node {
                                                                                                                                            id: joint_245
                                                                                                                                            objectName: "joint_245"
                                                                                                                                            position: Qt.vector3d(-0.0568242, -0.0711426, -0.0472708)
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
                                                                                                            id: joint_246
                                                                                                            objectName: "joint_246"
                                                                                                            position: Qt.vector3d(0.998859, -0.0481377, -0.0523817)
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_247
                                                                                                            objectName: "joint_247"
                                                                                                            position: Qt.vector3d(0.969456, -0.0646703, -0.062605)
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_248
                                                                                                            objectName: "joint_248"
                                                                                                            position: Qt.vector3d(-0.0420551, -0.0482433, -0.0519747)
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_249
                                                                                                            objectName: "joint_249"
                                                                                                            position: Qt.vector3d(-0.0126319, -0.064376, -0.0627692)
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
                                                                    id: joint_250
                                                                    objectName: "joint_250"
                                                                    position: Qt.vector3d(-0.0403084, 0.0489856, 0.120175)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                Node {
                                                    id: joint_200
                                                    objectName: "joint_200"
                                                    position: Qt.vector3d(0.0023527, -0.0554276, 0.0039143)
                                                }
                                            }
                                            Node {
                                                id: joint_109
                                                objectName: "joint_109"
                                                position: Qt.vector3d(0.01795, 0.00290843, 0.136754)
                                            }
                                            Node {
                                                id: joint_110
                                                objectName: "joint_110"
                                                position: Qt.vector3d(-0.01795, 0.00290843, 0.136754)
                                            }
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                                position: Qt.vector3d(0, 0.00318309, 0.143454)
                                            }
                                            Node {
                                                id: joint_112
                                                objectName: "joint_112"
                                                position: Qt.vector3d(0, -0.0020959, 0.11868)
                                            }
                                            Node {
                                                id: joint_113
                                                objectName: "joint_113"
                                                position: Qt.vector3d(0, 0.00905119, 0.120282)
                                            }
                                            Node {
                                                id: joint_114
                                                objectName: "joint_114"
                                                position: Qt.vector3d(0.0661571, 0.148657, 0.147055)
                                            }
                                            Node {
                                                id: joint_115
                                                objectName: "joint_115"
                                                position: Qt.vector3d(-0.0661571, 0.148657, 0.147055)
                                            }
                                            Node {
                                                id: joint_116
                                                objectName: "joint_116"
                                                position: Qt.vector3d(-0.0212821, 0.130592, 0.154266)
                                            }
                                            Node {
                                                id: joint_117
                                                objectName: "joint_117"
                                                position: Qt.vector3d(0.0212821, 0.130592, 0.154266)
                                            }
                                            Node {
                                                id: joint_118
                                                objectName: "joint_118"
                                                position: Qt.vector3d(-0.112084, 0.144558, 0.122173)
                                            }
                                            Node {
                                                id: joint_119
                                                objectName: "joint_119"
                                                position: Qt.vector3d(0.112084, 0.144558, 0.122173)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_031
                                        objectName: "joint_031"
                                        position: Qt.vector3d(-0.0277339, 0.286817, -0.103509)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_033
                                                objectName: "joint_033"
                                                position: Qt.vector3d(-0.146055, -0.0430156, -0.00202679)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_035
                                                        objectName: "joint_035"
                                                        position: Qt.vector3d(-0.180056, -0.14692, -0.00288314)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.120038, -0.0979466, -0.000731149)
                                                            Node {
                                                                id: joint_040
                                                                objectName: "joint_040"
                                                                position: Qt.vector3d(-0.16776, -0.136895, 0.00323465)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.11184, -0.0912634, 0.00215643)
                                                                    Node {
                                                                        id: joint_045
                                                                        objectName: "joint_045"
                                                                        position: Qt.vector3d(-0.0341481, -0.0623901, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00545468, -0.0171852, 0.017725)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0317841, -0.0450292, 0.0363893)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0249399, -0.0325178, 0.0201594)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.10348, -0.0680829, 0.0319375)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0382786, -0.037429, -0.00481354)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0269939, -0.0192243, -0.00316717)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.105261, -0.0636601, 0.00434821)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0390541, -0.0409186, -0.00101607)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0349578, -0.0224999, -0.000692853)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.0969543, -0.0649982, -0.0217714)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0368879, -0.037806, 0.001704)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0321809, -0.0207232, 0.00164691)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0785785, -0.0693768, -0.0436054)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0292055, -0.0302106, 0.0030508)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0202445, -0.0155678, 0.00233804)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_061
                                                                    objectName: "joint_061"
                                                                    position: Qt.vector3d(-0.11184, -0.0912638, 0.00215643)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_041
                                                                objectName: "joint_041"
                                                                position: Qt.vector3d(-0.0894717, -0.0730106, 0.00172515)
                                                            }
                                                            Node {
                                                                id: joint_042
                                                                objectName: "joint_042"
                                                                position: Qt.vector3d(-0.145392, -0.118642, 0.00280336)
                                                            }
                                                            Node {
                                                                id: joint_043
                                                                objectName: "joint_043"
                                                                position: Qt.vector3d(-0.201311, -0.164274, 0.00388158)
                                                            }
                                                            Node {
                                                                id: joint_251
                                                                objectName: "joint_251"
                                                                position: Qt.vector3d(-0.269123, -0.219717, -0.00541606)
                                                                Node {
                                                                    id: joint_252
                                                                    objectName: "joint_252"
                                                                    position: Qt.vector3d(0.0191774, -0.0437843, 0.00748036)
                                                                }
                                                                Node {
                                                                    id: joint_320
                                                                    objectName: "joint_320"
                                                                    position: Qt.vector3d(-0.00958885, -0.0218923, -0.00374017)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_062
                                                            objectName: "joint_062"
                                                            position: Qt.vector3d(-0.120038, -0.0979466, -0.000731145)
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.120038, -0.0979466, -0.000731145)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_036
                                                        objectName: "joint_036"
                                                        position: Qt.vector3d(-0.09603, -0.0783576, -0.00153767)
                                                    }
                                                    Node {
                                                        id: joint_037
                                                        objectName: "joint_037"
                                                        position: Qt.vector3d(-0.156049, -0.127331, -0.00249872)
                                                    }
                                                    Node {
                                                        id: joint_038
                                                        objectName: "joint_038"
                                                        position: Qt.vector3d(-0.216068, -0.176304, -0.00345976)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.146055, -0.0430156, -0.00202679)
                                            }
                                            Node {
                                                id: joint_253
                                                objectName: "joint_253"
                                                position: Qt.vector3d(-0.144743, -0.0172561, 0.0747143)
                                                Node {
                                                    id: joint_254
                                                    objectName: "joint_254"
                                                    position: Qt.vector3d(-0.0163554, -0.046211, 0.0293375)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_120
                                        objectName: "joint_120"
                                        position: Qt.vector3d(0.0277339, 0.286817, -0.103509)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_122
                                                objectName: "joint_122"
                                                position: Qt.vector3d(0.146055, -0.0430156, -0.00202679)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_124
                                                        objectName: "joint_124"
                                                        position: Qt.vector3d(0.180055, -0.14692, -0.00273121)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.120037, -0.0979466, -0.000883077)
                                                            Node {
                                                                id: joint_129
                                                                objectName: "joint_129"
                                                                position: Qt.vector3d(0.167761, -0.136895, 0.00323358)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.11184, -0.0912634, 0.00215571)
                                                                    Node {
                                                                        id: joint_134
                                                                        objectName: "joint_134"
                                                                        position: Qt.vector3d(0.0341484, -0.0623892, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00545468, -0.0171852, 0.0177268)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0317841, -0.0450292, 0.0363875)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.02494, -0.0325181, 0.0201612)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.10348, -0.0680829, 0.0319375)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0382774, -0.037429, -0.00481136)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0269948, -0.0192224, -0.00316935)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.105261, -0.0636583, 0.00434822)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0390541, -0.0409185, -0.00101608)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0349582, -0.0225018, -0.000692857)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0969526, -0.0649982, -0.0217714)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0368872, -0.0378064, 0.00170572)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0321828, -0.0207228, 0.00164738)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0785785, -0.0693768, -0.0436054)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0292031, -0.0302112, 0.00305167)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0202462, -0.0155672, 0.0023388)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_150
                                                                    objectName: "joint_150"
                                                                    position: Qt.vector3d(0.11184, -0.0912638, 0.00215572)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_130
                                                                objectName: "joint_130"
                                                                position: Qt.vector3d(0.0894723, -0.0730106, 0.00172458)
                                                            }
                                                            Node {
                                                                id: joint_131
                                                                objectName: "joint_131"
                                                                position: Qt.vector3d(0.145393, -0.118642, 0.00280243)
                                                            }
                                                            Node {
                                                                id: joint_132
                                                                objectName: "joint_132"
                                                                position: Qt.vector3d(0.201313, -0.164274, 0.00388029)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_151
                                                            objectName: "joint_151"
                                                            position: Qt.vector3d(0.120039, -0.0979455, -0.000883068)
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.120037, -0.0979468, -0.000883068)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_125
                                                        objectName: "joint_125"
                                                        position: Qt.vector3d(0.0960295, -0.0783576, -0.00145664)
                                                    }
                                                    Node {
                                                        id: joint_126
                                                        objectName: "joint_126"
                                                        position: Qt.vector3d(0.156048, -0.127331, -0.00236705)
                                                        Node {
                                                            id: joint_257
                                                            objectName: "joint_257"
                                                            position: Qt.vector3d(-0.00844288, 0.0796251, -0.0159865)
                                                            Node {
                                                                id: joint_258
                                                                objectName: "joint_258"
                                                                position: Qt.vector3d(0.0198403, 0.0154587, -0.0562625)
                                                                Node {
                                                                    id: joint_345
                                                                    objectName: "joint_345"
                                                                    position: Qt.vector3d(-0.00992015, -0.00772939, 0.0281313)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_346
                                                                objectName: "joint_346"
                                                                position: Qt.vector3d(-0.0363739, -0.0283409, 0.103148)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_259
                                                            objectName: "joint_259"
                                                            position: Qt.vector3d(-0.0148416, 0.0775467, 0.0134528)
                                                            Node {
                                                                id: joint_260
                                                                objectName: "joint_260"
                                                                position: Qt.vector3d(0.0024067, -0.00590556, 0.054925)
                                                                Node {
                                                                    id: joint_343
                                                                    objectName: "joint_343"
                                                                    position: Qt.vector3d(-0.00120337, -0.00295285, -0.0274625)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_344
                                                                objectName: "joint_344"
                                                                position: Qt.vector3d(-0.00441231, -0.0167311, -0.100696)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_127
                                                        objectName: "joint_127"
                                                        position: Qt.vector3d(0.216066, -0.176304, -0.00327745)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.146055, -0.043017, -0.00202678)
                                            }
                                            Node {
                                                id: joint_255
                                                objectName: "joint_255"
                                                position: Qt.vector3d(0.144743, -0.0172563, 0.0747143)
                                                Node {
                                                    id: joint_256
                                                    objectName: "joint_256"
                                                    position: Qt.vector3d(0, 0, 1.78814e-06)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_160
                                        objectName: "joint_160"
                                        position: Qt.vector3d(0, 0.0922492, -0.124208)
                                        Node {
                                            id: joint_161
                                            objectName: "joint_161"
                                            position: Qt.vector3d(0.0775706, 0.0721087, 0.0929808)
                                        }
                                        Node {
                                            id: joint_164
                                            objectName: "joint_164"
                                            position: Qt.vector3d(0.0807317, -0.0590927, 0.0772763)
                                            Node {
                                                id: joint_165
                                                objectName: "joint_165"
                                                position: Qt.vector3d(0.0113127, 0.0149997, 0.120068)
                                            }
                                        }
                                        Node {
                                            id: joint_166
                                            objectName: "joint_166"
                                            position: Qt.vector3d(-0.0775706, 0.0721087, 0.0929808)
                                        }
                                        Node {
                                            id: joint_169
                                            objectName: "joint_169"
                                            position: Qt.vector3d(-0.0807317, -0.0590927, 0.0772763)
                                            Node {
                                                id: joint_170
                                                objectName: "joint_170"
                                                position: Qt.vector3d(-0.0113127, 0.0149997, 0.120068)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_162
                                        objectName: "joint_162"
                                        position: Qt.vector3d(0.0964109, 0.160571, 0.0814983)
                                        Node {
                                            id: joint_163
                                            objectName: "joint_163"
                                            position: Qt.vector3d(-0.00470115, -0.112404, -0.00755316)
                                        }
                                    }
                                    Node {
                                        id: joint_167
                                        objectName: "joint_167"
                                        position: Qt.vector3d(-0.0964109, 0.160571, 0.0814983)
                                        Node {
                                            id: joint_168
                                            objectName: "joint_168"
                                            position: Qt.vector3d(0.00470111, -0.112404, -0.00755316)
                                        }
                                    }
                                }
                                Node {
                                    id: joint_261
                                    objectName: "joint_261"
                                    position: Qt.vector3d(0, 0.0816272, -0.133175)
                                    Node {
                                        id: joint_262
                                        objectName: "joint_262"
                                        position: Qt.vector3d(0, -0.120475, -0.25607)
                                        Node {
                                            id: joint_263
                                            objectName: "joint_263"
                                            position: Qt.vector3d(0, 0.0254284, -0.0167894)
                                            Node {
                                                id: joint_264
                                                objectName: "joint_264"
                                                position: Qt.vector3d(0, 0.0152502, 0.00389825)
                                                Node {
                                                    id: joint_265
                                                    objectName: "joint_265"
                                                    position: Qt.vector3d(0, 0.0900236, 0.00387853)
                                                    Node {
                                                        id: joint_266
                                                        objectName: "joint_266"
                                                        position: Qt.vector3d(0, 0.111573, -0.00503026)
                                                        Node {
                                                            id: joint_267
                                                            objectName: "joint_267"
                                                            position: Qt.vector3d(0, 0.0245985, -0.000923327)
                                                            Node {
                                                                id: joint_268
                                                                objectName: "joint_268"
                                                                position: Qt.vector3d(-0.0672571, 0.15553, 0.0189108)
                                                            }
                                                            Node {
                                                                id: joint_269
                                                                objectName: "joint_269"
                                                                position: Qt.vector3d(0.0672571, 0.15553, 0.0189108)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_270
                                                        objectName: "joint_270"
                                                        position: Qt.vector3d(-0.0531411, 0.0817386, 0.00761431)
                                                        Node {
                                                            id: joint_271
                                                            objectName: "joint_271"
                                                            position: Qt.vector3d(-0.0638357, -0.00592463, 0.00164107)
                                                            Node {
                                                                id: joint_272
                                                                objectName: "joint_272"
                                                                position: Qt.vector3d(-0.0618476, -0.0789913, 0.0023036)
                                                                Node {
                                                                    id: joint_273
                                                                    objectName: "joint_273"
                                                                    position: Qt.vector3d(-0.0586377, -0.109966, -0.000278575)
                                                                    Node {
                                                                        id: joint_274
                                                                        objectName: "joint_274"
                                                                        position: Qt.vector3d(-0.003, -0.0132385, -0.0097393)
                                                                        Node {
                                                                            id: joint_275
                                                                            objectName: "joint_275"
                                                                            position: Qt.vector3d(-0.00253074, -0.0131296, -0.00792319)
                                                                            Node {
                                                                                id: joint_276
                                                                                objectName: "joint_276"
                                                                                position: Qt.vector3d(-0.00175531, -0.00909833, -0.00549109)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_277
                                                                        objectName: "joint_277"
                                                                        position: Qt.vector3d(-0.0135429, -0.0322278, -0.00328571)
                                                                        Node {
                                                                            id: joint_278
                                                                            objectName: "joint_278"
                                                                            position: Qt.vector3d(-0.00412478, -0.0146532, 0.00118749)
                                                                            Node {
                                                                                id: joint_279
                                                                                objectName: "joint_279"
                                                                                position: Qt.vector3d(-0.00295077, -0.0115632, 0.000942843)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_280
                                                                        objectName: "joint_280"
                                                                        position: Qt.vector3d(-0.00919415, -0.0259547, 0.0159393)
                                                                        Node {
                                                                            id: joint_281
                                                                            objectName: "joint_281"
                                                                            position: Qt.vector3d(-0.00258287, -0.00995255, 0.00324638)
                                                                            Node {
                                                                                id: joint_282
                                                                                objectName: "joint_282"
                                                                                position: Qt.vector3d(-0.00165139, -0.00633321, 0.00206787)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_283
                                                        objectName: "joint_283"
                                                        position: Qt.vector3d(0.0531411, 0.0817386, 0.00761431)
                                                        Node {
                                                            id: joint_284
                                                            objectName: "joint_284"
                                                            position: Qt.vector3d(0.0638357, -0.00592463, 0.00164107)
                                                            Node {
                                                                id: joint_285
                                                                objectName: "joint_285"
                                                                position: Qt.vector3d(0.0618476, -0.0789913, 0.0023036)
                                                                Node {
                                                                    id: joint_286
                                                                    objectName: "joint_286"
                                                                    position: Qt.vector3d(0.0586396, -0.109965, -0.000278575)
                                                                    Node {
                                                                        id: joint_287
                                                                        objectName: "joint_287"
                                                                        position: Qt.vector3d(0.0029981, -0.013239, -0.0097393)
                                                                        Node {
                                                                            id: joint_288
                                                                            objectName: "joint_288"
                                                                            position: Qt.vector3d(0.00253074, -0.0131296, -0.00792319)
                                                                            Node {
                                                                                id: joint_289
                                                                                objectName: "joint_289"
                                                                                position: Qt.vector3d(0.00175531, -0.00909833, -0.00549109)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_290
                                                                        objectName: "joint_290"
                                                                        position: Qt.vector3d(0.0135428, -0.0322277, -0.00328571)
                                                                        Node {
                                                                            id: joint_291
                                                                            objectName: "joint_291"
                                                                            position: Qt.vector3d(0.00412301, -0.0146539, 0.00118749)
                                                                            Node {
                                                                                id: joint_292
                                                                                objectName: "joint_292"
                                                                                position: Qt.vector3d(0.00295077, -0.0115632, 0.000942843)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_293
                                                                        objectName: "joint_293"
                                                                        position: Qt.vector3d(0.00919225, -0.0259552, 0.0159393)
                                                                        Node {
                                                                            id: joint_294
                                                                            objectName: "joint_294"
                                                                            position: Qt.vector3d(0.00258468, -0.00995186, 0.00324638)
                                                                            Node {
                                                                                id: joint_295
                                                                                objectName: "joint_295"
                                                                                position: Qt.vector3d(0.00164958, -0.0063339, 0.00206787)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_296
                                                        objectName: "joint_296"
                                                        position: Qt.vector3d(0, 0.0755568, -0.10222)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_297
                                                objectName: "joint_297"
                                                position: Qt.vector3d(-0.108916, -0.0254284, 0.0167894)
                                                Node {
                                                    id: joint_298
                                                    objectName: "joint_298"
                                                    position: Qt.vector3d(-0.00445894, -0.0232714, -0.136243)
                                                    Node {
                                                        id: joint_299
                                                        objectName: "joint_299"
                                                        position: Qt.vector3d(0.00119287, -0.104418, -0.0722428)
                                                        Node {
                                                            id: joint_300
                                                            objectName: "joint_300"
                                                            position: Qt.vector3d(0, 0.0363944, -0.0889696)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_301
                                                objectName: "joint_301"
                                                position: Qt.vector3d(0.108916, -0.0254284, 0.0167894)
                                                Node {
                                                    id: joint_302
                                                    objectName: "joint_302"
                                                    position: Qt.vector3d(0.00445894, -0.0232714, -0.136243)
                                                    Node {
                                                        id: joint_303
                                                        objectName: "joint_303"
                                                        position: Qt.vector3d(-0.00119287, -0.104418, -0.0722428)
                                                        Node {
                                                            id: joint_304
                                                            objectName: "joint_304"
                                                            position: Qt.vector3d(0, 0.0363944, -0.0889696)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_305
                                                objectName: "joint_305"
                                                position: Qt.vector3d(0, -0.0592497, 0.141716)
                                                Node {
                                                    id: joint_306
                                                    objectName: "joint_306"
                                                    position: Qt.vector3d(0, -0.131084, -0.119643)
                                                    Node {
                                                        id: joint_307
                                                        objectName: "joint_307"
                                                        position: Qt.vector3d(0, -0.0980729, -0.136577)
                                                        Node {
                                                            id: joint_308
                                                            objectName: "joint_308"
                                                            position: Qt.vector3d(0, -0.110806, -0.17232)
                                                            Node {
                                                                id: joint_309
                                                                objectName: "joint_309"
                                                                position: Qt.vector3d(0, -0.111021, -0.190509)
                                                            }
                                                        }
                                                    }
                                                }
                                                Node {
                                                    id: joint_319
                                                    objectName: "joint_319"
                                                    position: Qt.vector3d(0, -0.0655422, 0.0598214)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_310
                                        objectName: "joint_310"
                                        position: Qt.vector3d(0.119009, 0.171359, -0.259836)
                                    }
                                    Node {
                                        id: joint_311
                                        objectName: "joint_311"
                                        position: Qt.vector3d(-0.119009, 0.171359, -0.259834)
                                    }
                                    Node {
                                        id: joint_312
                                        objectName: "joint_312"
                                        position: Qt.vector3d(0, 0.219516, -0.266604)
                                        Node {
                                            id: joint_313
                                            objectName: "joint_313"
                                            position: Qt.vector3d(0, 0.0629947, 0.0235607)
                                        }
                                    }
                                    Node {
                                        id: joint_314
                                        objectName: "joint_314"
                                        position: Qt.vector3d(0.0171804, 0.160198, -0.394211)
                                    }
                                    Node {
                                        id: joint_315
                                        objectName: "joint_315"
                                        position: Qt.vector3d(-0.0171804, 0.1602, -0.394211)
                                    }
                                    Node {
                                        id: joint_316
                                        objectName: "joint_316"
                                        position: Qt.vector3d(0, 0.182601, -0.313514)
                                        Node {
                                            id: joint_317
                                            objectName: "joint_317"
                                            position: Qt.vector3d(-0.101929, -0.0524209, 0.0334249)
                                            Node {
                                                id: joint_318
                                                objectName: "joint_318"
                                                position: Qt.vector3d(0.203857, 0, 0)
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
                id: joint_154
                objectName: "joint_154"
                position: Qt.vector3d(-0.2105, 0, -0.0394544)
                Node {
                    id: joint_155
                    objectName: "joint_155"
                    position: Qt.vector3d(0, 0.317371, 0)
                    Node {
                        id: joint_156
                        objectName: "joint_156"
                        position: Qt.vector3d(-0.000765647, -0.205447, 0.194044)
                    }
                }
            }
            Node {
                id: joint_157
                objectName: "joint_157"
                position: Qt.vector3d(0.2105, 0, -0.0394544)
                Node {
                    id: joint_158
                    objectName: "joint_158"
                    position: Qt.vector3d(0, 0.317371, 0)
                    Node {
                        id: joint_159
                        objectName: "joint_159"
                        position: Qt.vector3d(0.000765647, -0.205447, 0.194044)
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
            skin: skin476
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget355,
                happy_eyes_morphtarget356,
                focus_eyes_morphtarget357,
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
            skin: skin476
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget370,
                laugh_morphtarget371,
                smile_morphtarget372,
                talk_wide_morphtarget373,
                talk_round_morphtarget374
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin476
            materials: [
                part_2_material
            ]
            morphTargets: [
                blink_morphtarget379,
                happy_eyes_morphtarget380,
                focus_eyes_morphtarget381,
                talk_open_morphtarget382,
                laugh_morphtarget383,
                smile_morphtarget384,
                talk_wide_morphtarget385,
                talk_round_morphtarget386
            ]
        }
        Model {
            id: cutout_3
            objectName: "cutout_3"
            source: "meshes/cutout_3_mesh.mesh"
            skin: skin476
            materials: [
                cutout_3_material
            ]
        }
        Model {
            id: cutout_4
            objectName: "cutout_4"
            source: "meshes/cutout_4_mesh.mesh"
            skin: skin476
            materials: [
                cutout_4_material
            ]
            morphTargets: [
                blink_morphtarget395,
                happy_eyes_morphtarget396,
                focus_eyes_morphtarget397,
                talk_open_morphtarget398,
                laugh_morphtarget399,
                smile_morphtarget400,
                talk_wide_morphtarget401,
                talk_round_morphtarget402
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin476
            materials: [
                part_5_material
            ]
            morphTargets: [
                blink_morphtarget407,
                happy_eyes_morphtarget408,
                focus_eyes_morphtarget409,
                talk_open_morphtarget410,
                laugh_morphtarget411,
                smile_morphtarget412,
                talk_wide_morphtarget413,
                talk_round_morphtarget414
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin476
            materials: [
                part_6_material
            ]
        }
        Model {
            id: blend_7
            objectName: "blend_7"
            source: "meshes/blend_7_mesh.mesh"
            skin: skin476
            materials: [
                blend_7_material
            ]
            morphTargets: [
                blink_morphtarget423,
                happy_eyes_morphtarget424,
                focus_eyes_morphtarget425,
                talk_open_morphtarget426,
                laugh_morphtarget427,
                smile_morphtarget428,
                talk_wide_morphtarget429,
                talk_round_morphtarget430
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin476
            materials: [
                part_8_material
            ]
        }
        Model {
            id: part_9
            objectName: "part_9"
            source: "meshes/part_9_mesh.mesh"
            skin: skin476
            materials: [
                part_9_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin476
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin476
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin476
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin476
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin476
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin476
            materials: [
                part_16_material
            ]
        }
        Model {
            id: blend_17
            objectName: "blend_17"
            source: "meshes/blend_17_mesh.mesh"
            skin: skin476
            materials: [
                blend_17_material
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin476
            materials: [
                part_18_material
            ]
        }
    }

    // Animations:
}
