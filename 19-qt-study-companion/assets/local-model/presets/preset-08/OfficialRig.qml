// Generated locally from the supplied PMX. See the source model's notices.
import QtQuick
import QtQuick3D

Node {
    id: node

    Texture { id: skinRamp; source: "ramps/skin.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hairRamp; source: "ramps/hair.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: clothRamp; source: "ramps/cloth.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere0Texture; source: "layers/sphere_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere1Texture; source: "layers/sphere_01.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere2Texture; source: "layers/sphere_02.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail0Texture; source: "layers/detail_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

    readonly property var rigHairChains: [[joint_129, joint_132], [joint_084, joint_086], [joint_088, joint_090]]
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
    property real morph_talk_wide: 0
    property real morph_talk_round: 0
    property real avatarCenter: 1.459935
    property real avatarHeight: 3.243515
    property real avatarWidth: 1.782240

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData583: "maps/textureData583.png"
    property url textureData593: "maps/textureData593.png"
    property url textureData607: "maps/textureData607.png"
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
        source: node.textureData583
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData593
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData607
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
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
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
        id: talk_open_morphtarget501
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget502
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget503
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget504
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
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: morphTarget
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget510
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget511
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget512
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget513
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget514
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget515
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_3_material
        objectName: "part_3"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: blend_4_material
        objectName: "blend_4"
        baseColor: "#ccffffff"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_5_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget528
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget529
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget530
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget531
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget532
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget533
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget534
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_6_material
        objectName: "cutout_6"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget539
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget540
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget541
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget542
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget543
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget544
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget545
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_7_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget550
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget551
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget552
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget553
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget554
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget555
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget556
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
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget561
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget562
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget563
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget564
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget565
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget566
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget567
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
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
        id: blink_morphtarget572
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget573
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget574
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget575
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget576
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget577
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget578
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
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.982, 0.950, 0.970)
        shadowFloor: 0.775
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.030
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.960, 0.948, 1.000)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.982, 0.950, 0.970)
        shadowFloor: 0.775
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.030
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.960, 0.948, 1.000)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget487
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        sphereTexture: sphere2Texture
        sphereMode: 1.0
        sphereStrength: 0.600
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.090, 1.080, 1.125)
        shadowFloor: 0.778
        specularAmount: 0.103
        rimAmount: 0.067
        colorContrast: 1.112
        colorSaturation: 1.110
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.941, 0.923, 1.000)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.000
        grade: Qt.vector3d(1.035, 1.025, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.064
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.670, 0.570, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.977, 0.970, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: happy_eyes_morphtarget488
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget489
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    Skin {
        id: skin608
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
            eye_r,
            joint_015,
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_019,
            joint_020,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
            joint_024,
            joint_025,
            joint_026,
            joint_027,
            joint_028,
            joint_029,
            clavicle_r,
            joint_031,
            upper_arm_r,
            joint_033,
            joint_034,
            joint_035,
            joint_036,
            forearm_r,
            joint_038,
            joint_039,
            joint_040,
            joint_041,
            wrist_r,
            joint_043,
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
            joint_059,
            joint_060,
            elbow_helper_r,
            shoulder_helper_r,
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
            clavicle_l,
            joint_140,
            upper_arm_l,
            joint_142,
            joint_143,
            joint_144,
            joint_145,
            forearm_l,
            joint_147,
            joint_148,
            joint_149,
            joint_150,
            wrist_l,
            joint_152,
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
            joint_169,
            elbow_helper_l,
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
            joint_369,
            joint_370,
            joint_371,
            joint_372,
            joint_373,
            joint_374,
            joint_375,
            joint_376,
            joint_377,
            joint_378,
            joint_379,
            joint_380,
            joint_381,
            joint_382,
            joint_383,
            joint_384,
            joint_385,
            joint_386,
            joint_387,
            joint_388,
            joint_389,
            joint_390,
            joint_391,
            joint_392,
            joint_393,
            joint_394,
            joint_395,
            joint_396,
            joint_397,
            joint_398,
            joint_399,
            joint_400,
            joint_401,
            joint_402,
            joint_403,
            joint_404,
            joint_405,
            joint_406,
            joint_407,
            joint_408,
            joint_409,
            joint_410,
            joint_411,
            joint_412,
            joint_413,
            joint_414,
            joint_415,
            joint_416,
            joint_417,
            joint_418,
            joint_419,
            joint_420,
            joint_421,
            joint_422,
            joint_423,
            joint_424,
            joint_425,
            joint_426,
            joint_427,
            joint_428,
            joint_429,
            joint_430,
            joint_431,
            joint_432,
            joint_433,
            joint_434,
            joint_435,
            joint_436,
            joint_437,
            joint_438,
            joint_439,
            joint_440,
            joint_441,
            joint_442,
            thigh_r,
            knee_r,
            ankle_r,
            joint_446,
            thigh_l,
            knee_l,
            ankle_l,
            joint_450,
            joint_451,
            joint_452,
            joint_453,
            joint_454,
            joint_455,
            joint_456,
            joint_457,
            joint_458,
            joint_459,
            joint_460,
            joint_461,
            joint_462,
            ankle_helper_l,
            knee_helper_l,
            ankle_helper_r,
            knee_helper_r,
            joint_467,
            joint_468,
            joint_469,
            joint_470,
            joint_471,
            joint_472,
            joint_473,
            joint_474,
            joint_475,
            joint_476,
            joint_477,
            joint_478
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.50066, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.52884, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.73348, 0, 0, 1, 0.0673212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.72924, 0, 0, 1, -0.0313707, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.7455, 0, 0, 1, -0.0337459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -1.90249, 0, 0, 1, -0.0491198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.35714e-08, 0, 1, 0, -2.06935, 0, 0, 1, -0.0540989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.14286e-08, 0, 1, 0, -2.40738, 0, 0, 1, 0.0414367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -2.5173, 0, 0, 1, 0.0354569, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.96549, 0, 0, 1, -0.027539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.74103e-07, 0, 1, 0, -2.96532, 0, 0, 1, -0.140453, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0567985, 0, 1, 0, -2.61946, 0, 0, 1, -0.018337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0567984, 0, 1, 0, -2.61946, 0, 0, 1, -0.0183369, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.64817, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.64817, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -0.987438, 0, 0, 1, -0.0449562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.302785, 0, 0, 1, 0.0155979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189694, 0, 1, 0, -0.0926173, 0, 0, 1, -0.123778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.64817, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.64817, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -0.987438, 0, 0, 1, -0.0449567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.302785, 0, 0, 1, 0.0155979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189694, 0, 1, 0, -0.0926173, 0, 0, 1, -0.123778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132679, 0, 1, 0, -1.69945, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132673, 0, 1, 0, -1.69945, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13925, 0, 1, 0, -1.56868, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13925, 0, 1, 0, -1.56868, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.35617, 0, 0, 1, 0.0494105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.35617, 0, 0, 1, 0.0494105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.31315, 0, 0, 1, 0.0514374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.31315, 0, 0, 1, 0.0514374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.354514, 0, 1, 0, -2.16708, 0, 0, 1, 0.0528832, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268146, 0, 1, 0, -2.23267, 0, 0, 1, 0.0522085, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.329838, 0, 1, 0, -2.18582, 0, 0, 1, 0.0526904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.391529, 0, 1, 0, -2.13897, 0, 0, 1, 0.0531724, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473883, 0, 1, 0, -2.06828, 0, 0, 1, 0.0550513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.641643, 0, 1, 0, -1.93139, 0, 0, 1, 0.0518172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.563355, 0, 1, 0, -1.99527, 0, 0, 1, 0.0533264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.619275, 0, 1, 0, -1.94964, 0, 0, 1, 0.0522484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.675195, 0, 1, 0, -1.90401, 0, 0, 1, 0.0511704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753483, 0, 1, 0, -1.84013, 0, 0, 1, 0.0496611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.787631, 0, 1, 0, -1.77774, 0, 0, 1, 0.0496611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.758937, 0, 1, 0, -1.82294, 0, 0, 1, 0.0319355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.790721, 0, 1, 0, -1.77791, 0, 0, 1, -0.00445314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814958, 0, 1, 0, -1.74216, 0, 0, 1, -0.0192856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.856962, 0, 1, 0, -1.77204, 0, 0, 1, 0.0177239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.895107, 0, 1, 0, -1.73465, 0, 0, 1, 0.023703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.922041, 0, 1, 0, -1.71543, 0, 0, 1, 0.0273726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.858743, 0, 1, 0, -1.77647, 0, 0, 1, 0.0453122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.897798, 0, 1, 0, -1.73555, 0, 0, 1, 0.0463282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.932756, 0, 1, 0, -1.71305, 0, 0, 1, 0.0470209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.850436, 0, 1, 0, -1.77513, 0, 0, 1, 0.0714322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.887146, 0, 1, 0, -1.73722, 0, 0, 1, 0.0685214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.919238, 0, 1, 0, -1.71641, 0, 0, 1, 0.0663738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.832061, 0, 1, 0, -1.77075, 0, 0, 1, 0.0932669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.860991, 0, 1, 0, -1.74038, 0, 0, 1, 0.0893132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.881124, 0, 1, 0, -1.7247, 0, 0, 1, 0.0867491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753483, 0, 1, 0, -1.84013, 0, 0, 1, 0.0496611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473883, 0, 1, 0, -2.06828, 0, 0, 1, 0.0550512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473882, 0, 1, 0, -2.06829, 0, 0, 1, 0.0550513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.31315, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0847749, 0, 1, 0, -2.29669, 0, 0, 1, 0.13202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103035, 0, 1, 0, -2.14286, 0, 0, 1, 0.130696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0177769, 0, 1, 0, -2.36654, 0, 0, 1, -0.0586495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0640431, 0, 1, 0, -2.31083, 0, 0, 1, -0.112641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0187218, 0, 1, 0, -2.39287, 0, 0, 1, -0.0450643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0187213, 0, 1, 0, -2.39287, 0, 0, 1, -0.0450643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.017777, 0, 1, 0, -2.36654, 0, 0, 1, -0.0586495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.064043, 0, 1, 0, -2.31083, 0, 0, 1, -0.112641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0847747, 0, 1, 0, -2.29669, 0, 0, 1, 0.13202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103035, 0, 1, 0, -2.14286, 0, 0, 1, 0.130696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -2.26605, 0, 0, 1, 0.129014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -2.16288, 0, 0, 1, 0.12901, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0858667, 0, 1, 0, -2.56553, 0, 0, 1, 0.137196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115194, 0, 1, 0, -2.42296, 0, 0, 1, 0.194167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.176047, 0, 1, 0, -2.29828, 0, 0, 1, 0.254145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.245502, 0, 1, 0, -2.17686, 0, 0, 1, 0.30628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243696, 0, 1, 0, -2.09999, 0, 0, 1, 0.34501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235968, 0, 1, 0, -2.0204, 0, 0, 1, 0.375493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220802, 0, 1, 0, -1.93821, 0, 0, 1, 0.39596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201433, 0, 1, 0, -1.85523, 0, 0, 1, 0.40854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181909, 0, 1, 0, -1.77218, 0, 0, 1, 0.415639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12746, 0, 1, 0, -2.71761, 0, 0, 1, -0.074905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130194, 0, 1, 0, -2.63583, 0, 0, 1, -0.0649526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12826, 0, 1, 0, -2.55447, 0, 0, 1, -0.0533164, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120324, 0, 1, 0, -2.47379, 0, 0, 1, -0.0395351, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12746, 0, 1, 0, -2.71761, 0, 0, 1, -0.074905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130194, 0, 1, 0, -2.63583, 0, 0, 1, -0.0649527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12826, 0, 1, 0, -2.55447, 0, 0, 1, -0.0533166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120324, 0, 1, 0, -2.47379, 0, 0, 1, -0.0395353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143104, 0, 1, 0, -2.59616, 0, 0, 1, -0.0194168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103365, 0, 1, 0, -2.57837, 0, 0, 1, -0.080206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0060403, 0, 1, 0, -2.80392, 0, 0, 1, -0.115327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00659305, 0, 1, 0, -2.73882, 0, 0, 1, -0.155846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0621679, 0, 1, 0, -2.68208, 0, 0, 1, -0.147654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0845835, 0, 1, 0, -2.64049, 0, 0, 1, -0.126819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.018048, 0, 1, 0, -2.6713, 0, 0, 1, -0.157993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00709586, 0, 1, 0, -2.66248, 0, 0, 1, -0.153749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0673923, 0, 1, 0, -2.78641, 0, 0, 1, -0.114696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.077275, 0, 1, 0, -2.70535, 0, 0, 1, -0.133898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0114605, 0, 1, 0, -2.85075, 0, 0, 1, -0.047671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0305279, 0, 1, 0, -2.86221, 0, 0, 1, -0.128412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0488797, 0, 1, 0, -2.80002, 0, 0, 1, -0.194377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0913123, 0, 1, 0, -2.83284, 0, 0, 1, -0.0215664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133721, 0, 1, 0, -2.78877, 0, 0, 1, -0.023274, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156373, 0, 1, 0, -2.71848, 0, 0, 1, -0.0143053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0294215, 0, 1, 0, -2.86115, 0, 0, 1, -0.0223311, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139964, 0, 1, 0, -2.78916, 0, 0, 1, 0.0132477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17765, 0, 1, 0, -2.67917, 0, 0, 1, 0.0732952, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140634, 0, 1, 0, -2.81588, 0, 0, 1, -0.0281187, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149688, 0, 1, 0, -2.78342, 0, 0, 1, -0.0203911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0153303, 0, 1, 0, -2.61501, 0, 0, 1, 0.230643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0265543, 0, 1, 0, -2.59341, 0, 0, 1, 0.230212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0543104, 0, 1, 0, -2.52352, 0, 0, 1, 0.263797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0153303, 0, 1, 0, -2.61501, 0, 0, 1, 0.230643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0265542, 0, 1, 0, -2.59341, 0, 0, 1, 0.230212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0543104, 0, 1, 0, -2.52352, 0, 0, 1, 0.263797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00702682, 0, 1, 0, -2.57932, 0, 0, 1, 0.24771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0251152, 0, 1, 0, -2.44867, 0, 0, 1, 0.300745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00702679, 0, 1, 0, -2.57932, 0, 0, 1, 0.24771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0251149, 0, 1, 0, -2.44867, 0, 0, 1, 0.300745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112811, 0, 1, 0, -2.65107, 0, 0, 1, -0.0751985, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0707989, 0, 1, 0, -2.65432, 0, 0, 1, -0.106463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0308576, 0, 1, 0, -2.64489, 0, 0, 1, -0.11599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0707986, 0, 1, 0, -2.65432, 0, 0, 1, -0.106462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0308573, 0, 1, 0, -2.64489, 0, 0, 1, -0.11599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112811, 0, 1, 0, -2.65107, 0, 0, 1, -0.0751987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0858664, 0, 1, 0, -2.56553, 0, 0, 1, 0.137196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115193, 0, 1, 0, -2.42296, 0, 0, 1, 0.194168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.176047, 0, 1, 0, -2.29828, 0, 0, 1, 0.254145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.245502, 0, 1, 0, -2.17686, 0, 0, 1, 0.30628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243696, 0, 1, 0, -2.09999, 0, 0, 1, 0.34501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.235967, 0, 1, 0, -2.0204, 0, 0, 1, 0.375493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220802, 0, 1, 0, -1.93821, 0, 0, 1, 0.39596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201432, 0, 1, 0, -1.85523, 0, 0, 1, 0.40854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181908, 0, 1, 0, -1.77218, 0, 0, 1, 0.41564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277337, 0, 1, 0, -2.35617, 0, 0, 1, 0.0494104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277337, 0, 1, 0, -2.35617, 0, 0, 1, 0.0494104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173788, 0, 1, 0, -2.31315, 0, 0, 1, 0.0514371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173788, 0, 1, 0, -2.31315, 0, 0, 1, 0.0514371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.354514, 0, 1, 0, -2.16708, 0, 0, 1, 0.0528831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268146, 0, 1, 0, -2.23267, 0, 0, 1, 0.0522083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.329837, 0, 1, 0, -2.18582, 0, 0, 1, 0.0526903, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.391528, 0, 1, 0, -2.13897, 0, 0, 1, 0.0531723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473882, 0, 1, 0, -2.06829, 0, 0, 1, 0.0550517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.641643, 0, 1, 0, -1.93139, 0, 0, 1, 0.051818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.563354, 0, 1, 0, -1.99527, 0, 0, 1, 0.053327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.619274, 0, 1, 0, -1.94964, 0, 0, 1, 0.0522491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.675195, 0, 1, 0, -1.90401, 0, 0, 1, 0.0511712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753483, 0, 1, 0, -1.84013, 0, 0, 1, 0.0496622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.787631, 0, 1, 0, -1.77774, 0, 0, 1, 0.0496622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.758937, 0, 1, 0, -1.82294, 0, 0, 1, 0.0319365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.790721, 0, 1, 0, -1.77791, 0, 0, 1, -0.00445205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814958, 0, 1, 0, -1.74216, 0, 0, 1, -0.0192844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.856962, 0, 1, 0, -1.77204, 0, 0, 1, 0.0177252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.895107, 0, 1, 0, -1.73465, 0, 0, 1, 0.0237044, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.922041, 0, 1, 0, -1.71543, 0, 0, 1, 0.027374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.858743, 0, 1, 0, -1.77647, 0, 0, 1, 0.0453135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.897798, 0, 1, 0, -1.73555, 0, 0, 1, 0.0463296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.932756, 0, 1, 0, -1.71305, 0, 0, 1, 0.0470224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.850436, 0, 1, 0, -1.77513, 0, 0, 1, 0.0714335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.887145, 0, 1, 0, -1.73722, 0, 0, 1, 0.0685228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.919238, 0, 1, 0, -1.71641, 0, 0, 1, 0.0663752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.832061, 0, 1, 0, -1.77075, 0, 0, 1, 0.0932681, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.860991, 0, 1, 0, -1.74038, 0, 0, 1, 0.0893145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.881124, 0, 1, 0, -1.7247, 0, 0, 1, 0.0867504, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173789, 0, 1, 0, -2.31315, 0, 0, 1, 0.0514374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473883, 0, 1, 0, -2.06828, 0, 0, 1, 0.0550512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473882, 0, 1, 0, -2.06829, 0, 0, 1, 0.0550517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753483, 0, 1, 0, -1.84013, 0, 0, 1, 0.0496622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, 0, 0, 0, 1, 0.0155979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.302785, 0, 0, 1, 0.0155979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189694, 0, 1, 0, -0.0926173, 0, 0, 1, -0.123778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, 0, 0, 0, 1, 0.0155979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.302785, 0, 0, 1, 0.0155979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189694, 0, 1, 0, -0.0926173, 0, 0, 1, -0.123778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.16083, 0, 0, 1, 0.0582461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0775706, 0, 1, 0, -2.23294, 0, 0, 1, -0.0149621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0928598, 0, 1, 0, -2.22611, 0, 0, 1, -0.127318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0917098, 0, 1, 0, -2.11675, 0, 0, 1, -0.139907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0807317, 0, 1, 0, -2.10174, 0, 0, 1, -0.00302138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0920444, 0, 1, 0, -2.11674, 0, 0, 1, -0.139098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0775706, 0, 1, 0, -2.23294, 0, 0, 1, -0.0149621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.092855, 0, 1, 0, -2.22611, 0, 0, 1, -0.127318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0917098, 0, 1, 0, -2.11675, 0, 0, 1, -0.139907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0807317, 0, 1, 0, -2.10174, 0, 0, 1, -0.00302138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0920444, 0, 1, 0, -2.11674, 0, 0, 1, -0.139098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.121518, 0, 1, 0, -2.17231, 0, 0, 1, -0.210218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122872, 0, 1, 0, -2.09114, 0, 0, 1, -0.205664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121519, 0, 1, 0, -2.17231, 0, 0, 1, -0.210218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.122872, 0, 1, 0, -2.09114, 0, 0, 1, -0.205663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0855514, 0, 1, 0, -2.66045, 0, 0, 1, -0.142013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00769274, 0, 1, 0, -2.70538, 0, 0, 1, -0.157203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.022123, 0, 1, 0, -2.63695, 0, 0, 1, -0.176315, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00588679, 0, 1, 0, -2.64477, 0, 0, 1, -0.17305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0733755, 0, 1, 0, -2.62877, 0, 0, 1, -0.140699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0210731, 0, 1, 0, -2.56422, 0, 0, 1, -0.18585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0589818, 0, 1, 0, -2.75289, 0, 0, 1, -0.190766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00311711, 0, 1, 0, -2.68599, 0, 0, 1, -0.00747526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133809, 0, 1, 0, -2.73334, 0, 0, 1, 0.172122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136649, 0, 1, 0, -2.53057, 0, 0, 1, -0.0421848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131162, 0, 1, 0, -2.59515, 0, 0, 1, -0.0707707, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122448, 0, 1, 0, -2.4859, 0, 0, 1, -0.0931511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117825, 0, 1, 0, -2.52536, 0, 0, 1, -0.066326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133831, 0, 1, 0, -2.4015, 0, 0, 1, -0.0868305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118802, 0, 1, 0, -2.37686, 0, 0, 1, -0.106421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.125319, 0, 1, 0, -2.72289, 0, 0, 1, -0.02459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162406, 0, 1, 0, -2.77987, 0, 0, 1, -0.030505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174198, 0, 1, 0, -2.6187, 0, 0, 1, 0.0432715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.070872, 0, 1, 0, -2.47752, 0, 0, 1, -0.0968397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0147108, 0, 1, 0, -2.83652, 0, 0, 1, -0.0584497, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13972, 0, 1, 0, -2.71381, 0, 0, 1, -0.0476778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120484, 0, 1, 0, -2.77667, 0, 0, 1, -0.0647193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103132, 0, 1, 0, -2.80734, 0, 0, 1, -0.0580674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0404323, 0, 1, 0, -2.48486, 0, 0, 1, 0.251249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.024332, 0, 1, 0, -2.39541, 0, 0, 1, 0.168639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0215858, 0, 1, 0, -2.59895, 0, 0, 1, 0.215954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0404325, 0, 1, 0, -2.48486, 0, 0, 1, 0.251249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0243322, 0, 1, 0, -2.39541, 0, 0, 1, 0.168639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0215869, 0, 1, 0, -2.59895, 0, 0, 1, 0.215953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14132, 0, 1, 0, -2.23757, 0, 0, 1, 0.228077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0036267, 0, 1, 0, -2.06504, 0, 0, 1, 0.0716665, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14132, 0, 1, 0, -2.23757, 0, 0, 1, 0.228077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00362827, 0, 1, 0, -2.06504, 0, 0, 1, 0.0716663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00535598, 0, 1, 0, -2.33869, 0, 0, 1, -0.0316538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0180065, 0, 1, 0, -2.38685, 0, 0, 1, -0.0459907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0180082, 0, 1, 0, -2.38685, 0, 0, 1, -0.0459908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00535615, 0, 1, 0, -2.33869, 0, 0, 1, -0.0316538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.92723, 0, 0, 1, -0.190526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0733814, 0, 1, 0, -1.92579, 0, 0, 1, -0.175937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134074, 0, 1, 0, -1.9231, 0, 0, 1, -0.134824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171584, 0, 1, 0, -1.9228, 0, 0, 1, -0.0746, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179426, 0, 1, 0, -1.92762, 0, 0, 1, -0.00863023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156243, 0, 1, 0, -1.93693, 0, 0, 1, 0.0463773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106044, 0, 1, 0, -1.94788, 0, 0, 1, 0.0890096, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0375085, 0, 1, 0, -1.95525, 0, 0, 1, 0.112213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.037512, 0, 1, 0, -1.95525, 0, 0, 1, 0.112212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106046, 0, 1, 0, -1.94788, 0, 0, 1, 0.0890087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156244, 0, 1, 0, -1.93693, 0, 0, 1, 0.0463764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179426, 0, 1, 0, -1.92762, 0, 0, 1, -0.00863053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171584, 0, 1, 0, -1.9228, 0, 0, 1, -0.0746007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134073, 0, 1, 0, -1.9231, 0, 0, 1, -0.134825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0733807, 0, 1, 0, -1.92579, 0, 0, 1, -0.175938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.84254, 0, 0, 1, -0.200924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.09699, 0, 1, 0, -1.84332, 0, 0, 1, -0.184026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177209, 0, 1, 0, -1.84602, 0, 0, 1, -0.136308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226787, 0, 1, 0, -1.85133, 0, 0, 1, -0.0661465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.237152, 0, 1, 0, -1.85924, 0, 0, 1, 0.0126829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20651, 0, 1, 0, -1.86831, 0, 0, 1, 0.0835297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140161, 0, 1, 0, -1.87674, 0, 0, 1, 0.138744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0495765, 0, 1, 0, -1.88186, 0, 0, 1, 0.16891, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.04958, 0, 1, 0, -1.88186, 0, 0, 1, 0.168909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140163, 0, 1, 0, -1.87674, 0, 0, 1, 0.138743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206511, 0, 1, 0, -1.86831, 0, 0, 1, 0.0835287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.237152, 0, 1, 0, -1.85924, 0, 0, 1, 0.0126826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226787, 0, 1, 0, -1.85133, 0, 0, 1, -0.0661472, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177208, 0, 1, 0, -1.84602, 0, 0, 1, -0.136309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0969893, 0, 1, 0, -1.84332, 0, 0, 1, -0.184027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.75785, 0, 0, 1, -0.211323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119192, 0, 1, 0, -1.76129, 0, 0, 1, -0.192217, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217775, 0, 1, 0, -1.77042, 0, 0, 1, -0.138135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.278702, 0, 1, 0, -1.78226, 0, 0, 1, -0.0582676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.291439, 0, 1, 0, -1.79346, 0, 0, 1, 0.0333555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253783, 0, 1, 0, -1.8017, 0, 0, 1, 0.120212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172246, 0, 1, 0, -1.80654, 0, 0, 1, 0.188265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0609256, 0, 1, 0, -1.80859, 0, 0, 1, 0.22558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0609292, 0, 1, 0, -1.80859, 0, 0, 1, 0.225579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172248, 0, 1, 0, -1.80654, 0, 0, 1, 0.188264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.253785, 0, 1, 0, -1.8017, 0, 0, 1, 0.120211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291439, 0, 1, 0, -1.79346, 0, 0, 1, 0.0333551, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.278702, 0, 1, 0, -1.78226, 0, 0, 1, -0.0582684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.217774, 0, 1, 0, -1.77042, 0, 0, 1, -0.138136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119192, 0, 1, 0, -1.76129, 0, 0, 1, -0.192218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.67316, 0, 0, 1, -0.221722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140445, 0, 1, 0, -1.6795, 0, 0, 1, -0.200466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256605, 0, 1, 0, -1.6956, 0, 0, 1, -0.140155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.328396, 0, 1, 0, -1.71446, 0, 0, 1, -0.0507029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.343404, 0, 1, 0, -1.72906, 0, 0, 1, 0.0536863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.299034, 0, 1, 0, -1.73615, 0, 0, 1, 0.156633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202958, 0, 1, 0, -1.73682, 0, 0, 1, 0.237665, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0717892, 0, 1, 0, -1.73537, 0, 0, 1, 0.282235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0717928, 0, 1, 0, -1.73537, 0, 0, 1, 0.282234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202961, 0, 1, 0, -1.73682, 0, 0, 1, 0.237664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.299035, 0, 1, 0, -1.73615, 0, 0, 1, 0.156631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.343404, 0, 1, 0, -1.72906, 0, 0, 1, 0.0536859, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.328395, 0, 1, 0, -1.71446, 0, 0, 1, -0.0507036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256604, 0, 1, 0, -1.6956, 0, 0, 1, -0.140156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140444, 0, 1, 0, -1.6795, 0, 0, 1, -0.200466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.58847, 0, 0, 1, -0.23212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161033, 0, 1, 0, -1.59776, 0, 0, 1, -0.208735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.294221, 0, 1, 0, -1.62097, 0, 0, 1, -0.142239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.376536, 0, 1, 0, -1.64696, 0, 0, 1, -0.0432306, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.393744, 0, 1, 0, -1.66499, 0, 0, 1, 0.0739291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.34287, 0, 1, 0, -1.67085, 0, 0, 1, 0.19297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232711, 0, 1, 0, -1.66722, 0, 0, 1, 0.287023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0823132, 0, 1, 0, -1.66218, 0, 0, 1, 0.338884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0823168, 0, 1, 0, -1.66218, 0, 0, 1, 0.338884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232713, 0, 1, 0, -1.66721, 0, 0, 1, 0.287022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.342871, 0, 1, 0, -1.67085, 0, 0, 1, 0.192969, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.393744, 0, 1, 0, -1.66499, 0, 0, 1, 0.0739287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.376535, 0, 1, 0, -1.64696, 0, 0, 1, -0.0432313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.29422, 0, 1, 0, -1.62097, 0, 0, 1, -0.14224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161032, 0, 1, 0, -1.59776, 0, 0, 1, -0.208736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.50378, 0, 0, 1, -0.242519, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181072, 0, 1, 0, -1.51594, 0, 0, 1, -0.216994, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330835, 0, 1, 0, -1.54605, 0, 0, 1, -0.144283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.423393, 0, 1, 0, -1.57897, 0, 0, 1, -0.0356683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.442743, 0, 1, 0, -1.60037, 0, 0, 1, 0.0942925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.385538, 0, 1, 0, -1.60514, 0, 0, 1, 0.22937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26167, 0, 1, 0, -1.59743, 0, 0, 1, 0.336403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0925567, 0, 1, 0, -1.58896, 0, 0, 1, 0.395536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0925604, 0, 1, 0, -1.58896, 0, 0, 1, 0.395536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261673, 0, 1, 0, -1.59743, 0, 0, 1, 0.336402, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.385539, 0, 1, 0, -1.60514, 0, 0, 1, 0.229369, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.442743, 0, 1, 0, -1.60037, 0, 0, 1, 0.0942921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.423393, 0, 1, 0, -1.57897, 0, 0, 1, -0.035669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330834, 0, 1, 0, -1.54605, 0, 0, 1, -0.144285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181071, 0, 1, 0, -1.51594, 0, 0, 1, -0.216995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.41909, 0, 0, 1, -0.252917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200508, 0, 1, 0, -1.43391, 0, 0, 1, -0.225219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366346, 0, 1, 0, -1.47044, 0, 0, 1, -0.146204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46884, 0, 1, 0, -1.50987, 0, 0, 1, -0.0278724, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.490266, 0, 1, 0, -1.53453, 0, 0, 1, 0.11494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.426921, 0, 1, 0, -1.53851, 0, 0, 1, 0.265949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.289757, 0, 1, 0, -1.52721, 0, 0, 1, 0.385859, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102492, 0, 1, 0, -1.51569, 0, 0, 1, 0.452197, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102495, 0, 1, 0, -1.51569, 0, 0, 1, 0.452197, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.28976, 0, 1, 0, -1.52721, 0, 0, 1, 0.385857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.426923, 0, 1, 0, -1.53851, 0, 0, 1, 0.265948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.490267, 0, 1, 0, -1.53453, 0, 0, 1, 0.11494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.468839, 0, 1, 0, -1.50987, 0, 0, 1, -0.0278732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.366345, 0, 1, 0, -1.47044, 0, 0, 1, -0.146205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200507, 0, 1, 0, -1.43391, 0, 0, 1, -0.22522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.3344, 0, 0, 1, -0.263316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219115, 0, 1, 0, -1.35159, 0, 0, 1, -0.233391, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.400344, 0, 1, 0, -1.39388, 0, 0, 1, -0.147939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.512349, 0, 1, 0, -1.4392, 0, 0, 1, -0.0197385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.535764, 0, 1, 0, -1.467, 0, 0, 1, 0.13599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46654, 0, 1, 0, -1.47058, 0, 0, 1, 0.302791, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316647, 0, 1, 0, -1.4564, 0, 0, 1, 0.435425, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112003, 0, 1, 0, -1.44234, 0, 0, 1, 0.508872, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112007, 0, 1, 0, -1.44234, 0, 0, 1, 0.508871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31665, 0, 1, 0, -1.4564, 0, 0, 1, 0.435424, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.466541, 0, 1, 0, -1.47058, 0, 0, 1, 0.30279, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.535764, 0, 1, 0, -1.467, 0, 0, 1, 0.13599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.512348, 0, 1, 0, -1.4392, 0, 0, 1, -0.0197392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.400343, 0, 1, 0, -1.39388, 0, 0, 1, -0.14794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219115, 0, 1, 0, -1.35159, 0, 0, 1, -0.233392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.24971, 0, 0, 1, -0.273715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236499, 0, 1, 0, -1.26894, 0, 0, 1, -0.2415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.432105, 0, 1, 0, -1.31619, 0, 0, 1, -0.14945, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.552995, 0, 1, 0, -1.3667, 0, 0, 1, -0.0112009, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.578268, 0, 1, 0, -1.39745, 0, 0, 1, 0.157516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.503553, 0, 1, 0, -1.40113, 0, 0, 1, 0.33995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.341769, 0, 1, 0, -1.38489, 0, 0, 1, 0.485129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120889, 0, 1, 0, -1.3689, 0, 0, 1, 0.565563, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120893, 0, 1, 0, -1.3689, 0, 0, 1, 0.565562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.341771, 0, 1, 0, -1.38489, 0, 0, 1, 0.485127, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.503554, 0, 1, 0, -1.40113, 0, 0, 1, 0.339949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.578268, 0, 1, 0, -1.39745, 0, 0, 1, 0.157516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.552995, 0, 1, 0, -1.3667, 0, 0, 1, -0.0112017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.432104, 0, 1, 0, -1.31619, 0, 0, 1, -0.149451, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236498, 0, 1, 0, -1.26894, 0, 0, 1, -0.241501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.16502, 0, 0, 1, -0.284113, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252092, 0, 1, 0, -1.18593, 0, 0, 1, -0.249539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460595, 0, 1, 0, -1.23732, 0, 0, 1, -0.150721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.589457, 0, 1, 0, -1.29227, 0, 0, 1, -0.00223343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.616396, 0, 1, 0, -1.32579, 0, 0, 1, 0.179546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.536755, 0, 1, 0, -1.33007, 0, 0, 1, 0.377448, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.364303, 0, 1, 0, -1.31264, 0, 0, 1, 0.534978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12886, 0, 1, 0, -1.29537, 0, 0, 1, 0.622272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128864, 0, 1, 0, -1.29537, 0, 0, 1, 0.622271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.364306, 0, 1, 0, -1.31264, 0, 0, 1, 0.534977, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.536756, 0, 1, 0, -1.33007, 0, 0, 1, 0.377447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.616397, 0, 1, 0, -1.32579, 0, 0, 1, 0.179546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.589457, 0, 1, 0, -1.29227, 0, 0, 1, -0.00223418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.460595, 0, 1, 0, -1.23732, 0, 0, 1, -0.150722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252092, 0, 1, 0, -1.18593, 0, 0, 1, -0.24954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81419e-09, 0, 1, 0, -1.08033, 0, 0, 1, -0.294512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26516, 0, 1, 0, -1.10258, 0, 0, 1, -0.257511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.484471, 0, 1, 0, -1.15731, 0, 0, 1, -0.151757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.620013, 0, 1, 0, -1.21596, 0, 0, 1, 0.00715153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.648349, 0, 1, 0, -1.2521, 0, 0, 1, 0.202063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.564579, 0, 1, 0, -1.25747, 0, 0, 1, 0.415276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.383188, 0, 1, 0, -1.23967, 0, 0, 1, 0.584971, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13554, 0, 1, 0, -1.22176, 0, 0, 1, 0.678998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135544, 0, 1, 0, -1.22176, 0, 0, 1, 0.678997, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.38319, 0, 1, 0, -1.23967, 0, 0, 1, 0.58497, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.56458, 0, 1, 0, -1.25747, 0, 0, 1, 0.415275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.648349, 0, 1, 0, -1.2521, 0, 0, 1, 0.202063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.620013, 0, 1, 0, -1.21596, 0, 0, 1, 0.0071508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.484471, 0, 1, 0, -1.15731, 0, 0, 1, -0.151758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.26516, 0, 1, 0, -1.10258, 0, 0, 1, -0.257512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.593523, 0, 1, 0, -1.9847, 0, 0, 1, -0.011626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.630875, 0, 1, 0, -2.04074, 0, 0, 1, 0.0299527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.631724, 0, 1, 0, -2.04074, 0, 0, 1, 0.111547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.595222, 0, 1, 0, -1.9847, 0, 0, 1, 0.151563, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.546874, 0, 1, 0, -1.92519, 0, 0, 1, 0.11192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.546025, 0, 1, 0, -1.92519, 0, 0, 1, 0.0303259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.649425, 0, 1, 0, -1.93753, 0, 0, 1, -0.0175016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.694124, 0, 1, 0, -2.00364, 0, 0, 1, 0.0271206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.694407, 0, 1, 0, -2.00364, 0, 0, 1, 0.117975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.649992, 0, 1, 0, -1.93753, 0, 0, 1, 0.164207, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.601199, 0, 1, 0, -1.87638, 0, 0, 1, 0.118098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.600915, 0, 1, 0, -1.87638, 0, 0, 1, 0.0272431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.705328, 0, 1, 0, -1.89037, 0, 0, 1, -0.0233771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.757357, 0, 1, 0, -1.96654, 0, 0, 1, 0.0243051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.757074, 0, 1, 0, -1.96654, 0, 0, 1, 0.12442, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.704761, 0, 1, 0, -1.89037, 0, 0, 1, 0.176852, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.655511, 0, 1, 0, -1.82756, 0, 0, 1, 0.124298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.655794, 0, 1, 0, -1.82756, 0, 0, 1, 0.0241835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.76123, 0, 1, 0, -1.8432, 0, 0, 1, -0.0292527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.820579, 0, 1, 0, -1.92944, 0, 0, 1, 0.021502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.81973, 0, 1, 0, -1.92944, 0, 0, 1, 0.130877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.759531, 0, 1, 0, -1.8432, 0, 0, 1, 0.189496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.709815, 0, 1, 0, -1.77875, 0, 0, 1, 0.130515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.710664, 0, 1, 0, -1.77875, 0, 0, 1, 0.0211409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.593523, 0, 1, 0, -1.9847, 0, 0, 1, -0.011626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.630875, 0, 1, 0, -2.04074, 0, 0, 1, 0.0299527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.631724, 0, 1, 0, -2.04074, 0, 0, 1, 0.111547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.595222, 0, 1, 0, -1.9847, 0, 0, 1, 0.151563, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.546874, 0, 1, 0, -1.92519, 0, 0, 1, 0.11192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.546025, 0, 1, 0, -1.92519, 0, 0, 1, 0.0303259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.649425, 0, 1, 0, -1.93753, 0, 0, 1, -0.0175016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.694124, 0, 1, 0, -2.00364, 0, 0, 1, 0.0271206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.694407, 0, 1, 0, -2.00364, 0, 0, 1, 0.117975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.649992, 0, 1, 0, -1.93753, 0, 0, 1, 0.164207, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.601199, 0, 1, 0, -1.87638, 0, 0, 1, 0.118098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.600915, 0, 1, 0, -1.87638, 0, 0, 1, 0.0272431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.705328, 0, 1, 0, -1.89037, 0, 0, 1, -0.0233771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.757357, 0, 1, 0, -1.96654, 0, 0, 1, 0.0243051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.757074, 0, 1, 0, -1.96654, 0, 0, 1, 0.12442, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.704761, 0, 1, 0, -1.89037, 0, 0, 1, 0.176852, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.655511, 0, 1, 0, -1.82756, 0, 0, 1, 0.124298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.655794, 0, 1, 0, -1.82756, 0, 0, 1, 0.0241835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.76123, 0, 1, 0, -1.8432, 0, 0, 1, -0.0292527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.820579, 0, 1, 0, -1.92944, 0, 0, 1, 0.021502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.81973, 0, 1, 0, -1.92944, 0, 0, 1, 0.130877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.759531, 0, 1, 0, -1.8432, 0, 0, 1, 0.189496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.709815, 0, 1, 0, -1.77875, 0, 0, 1, 0.130515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.710664, 0, 1, 0, -1.77875, 0, 0, 1, 0.0211409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.64817, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -0.987438, 0, 0, 1, -0.0449567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.302785, 0, 0, 1, 0.0155979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19663, 0, 1, 0, -0.0877969, 0, 0, 1, -0.0773192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.64817, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -0.987438, 0, 0, 1, -0.0449562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.302785, 0, 0, 1, 0.0155979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19663, 0, 1, 0, -0.0877969, 0, 0, 1, -0.0773192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175307, 0, 1, 0, -1.19829, 0, 0, 1, -0.0347588, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215999, 0, 1, 0, -0.765636, 0, 0, 1, 0.00736218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215594, 0, 1, 0, -0.350887, 0, 0, 1, 0.0715007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240785, 0, 1, 0, -0.338453, 0, 0, 1, 0.0789934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264445, 0, 1, 0, -0.223577, 0, 0, 1, 0.0965255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195614, 0, 1, 0, -0.339343, 0, 0, 1, 0.077038, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175307, 0, 1, 0, -1.19829, 0, 0, 1, -0.0347588, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215999, 0, 1, 0, -0.765636, 0, 0, 1, 0.00736218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215594, 0, 1, 0, -0.350887, 0, 0, 1, 0.0715007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240785, 0, 1, 0, -0.338453, 0, 0, 1, 0.0789934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264445, 0, 1, 0, -0.223577, 0, 0, 1, 0.0965255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195614, 0, 1, 0, -0.339343, 0, 0, 1, 0.077038, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210385, 0, 1, 0, -0.302853, 0, 0, 1, 0.0151757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -0.987438, 0, 0, 1, -0.0449562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210385, 0, 1, 0, -0.302853, 0, 0, 1, 0.0151757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -0.987438, 0, 0, 1, -0.0449567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215999, 0, 1, 0, -0.730905, 0, 0, 1, -0.0123396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175307, 0, 1, 0, -1.16258, 0, 0, 1, -0.0490445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215999, 0, 1, 0, -0.730905, 0, 0, 1, -0.0123396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175307, 0, 1, 0, -1.16258, 0, 0, 1, -0.0490445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252615, 0, 1, 0, -0.166139, 0, 0, 1, 0.113998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19741, 0, 1, 0, -0.0129722, 0, 0, 1, 0.07309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252615, 0, 1, 0, -0.166139, 0, 0, 1, 0.113998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19741, 0, 1, 0, -0.0129722, 0, 0, 1, 0.07309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213954, 0, 1, 0, -0.264326, 0, 0, 1, 0.0812045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215594, 0, 1, 0, -0.275256, 0, 0, 1, 0.0574644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213954, 0, 1, 0, -0.264326, 0, 0, 1, 0.0812046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215594, 0, 1, 0, -0.275256, 0, 0, 1, 0.0574644, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 1.50066, 0)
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
                            position: Qt.vector3d(0, -0.00423363, 0.0986919)
                            Node {
                                id: joint_015
                                objectName: "joint_015"
                                position: Qt.vector3d(0.136731, -0.0810732, -0.0176497)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0367201, -0.660732, 0.0312352)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.03705, -0.684653, -0.0605541)
                                            Node {
                                                id: joint_019
                                                objectName: "joint_019"
                                                position: Qt.vector3d(-0.0208068, -0.210167, 0.139376)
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
                                        position: Qt.vector3d(0.0367201, -0.660732, 0.0312352)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.03705, -0.684653, -0.0605541)
                                            Node {
                                                id: joint_450
                                                objectName: "joint_450"
                                                position: Qt.vector3d(-0.0138712, -0.214988, 0.0929171)
                                            }
                                        }
                                        Node {
                                            id: joint_452
                                            objectName: "joint_452"
                                            position: Qt.vector3d(0.0425481, -0.221802, -0.0523184)
                                            Node {
                                                id: joint_469
                                                objectName: "joint_469"
                                                position: Qt.vector3d(0, -0.0347307, 0.0197018)
                                            }
                                        }
                                        Node {
                                            id: joint_453
                                            objectName: "joint_453"
                                            position: Qt.vector3d(0.0421433, -0.636551, -0.116457)
                                            Node {
                                                id: joint_454
                                                objectName: "joint_454"
                                                position: Qt.vector3d(0.0251914, -0.0124342, -0.00749274)
                                                Node {
                                                    id: joint_455
                                                    objectName: "joint_455"
                                                    position: Qt.vector3d(0.0236594, -0.114875, -0.0175321)
                                                    Node {
                                                        id: joint_473
                                                        objectName: "joint_473"
                                                        position: Qt.vector3d(-0.0118297, -0.0574377, -0.0174729)
                                                    }
                                                }
                                                Node {
                                                    id: joint_474
                                                    objectName: "joint_474"
                                                    position: Qt.vector3d(-0.0433756, -0.32548, 0.00590337)
                                                }
                                            }
                                            Node {
                                                id: joint_456
                                                objectName: "joint_456"
                                                position: Qt.vector3d(-0.0199804, -0.011544, -0.00553737)
                                                Node {
                                                    id: joint_477
                                                    objectName: "joint_477"
                                                    position: Qt.vector3d(0.0183406, -0.0750172, -0.00416653)
                                                }
                                            }
                                            Node {
                                                id: joint_478
                                                objectName: "joint_478"
                                                position: Qt.vector3d(0, -0.0756307, 0.0140362)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.036934, -0.684585, -0.0601319)
                                        }
                                    }
                                    Node {
                                        id: joint_451
                                        objectName: "joint_451"
                                        position: Qt.vector3d(0.0385764, -0.449879, 0.0210378)
                                        Node {
                                            id: joint_470
                                            objectName: "joint_470"
                                            position: Qt.vector3d(0, -0.0357143, 0.0142857)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0367201, -0.660732, 0.0312352)
                                    }
                                }
                            }
                            Node {
                                id: joint_020
                                objectName: "joint_020"
                                position: Qt.vector3d(-0.136731, -0.0810732, -0.0176497)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0312357)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.03705, -0.684653, -0.0605546)
                                            Node {
                                                id: joint_024
                                                objectName: "joint_024"
                                                position: Qt.vector3d(0.0208068, -0.210167, 0.139376)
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
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0312357)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.03705, -0.684653, -0.0605546)
                                            Node {
                                                id: joint_446
                                                objectName: "joint_446"
                                                position: Qt.vector3d(0.0138712, -0.214988, 0.0929171)
                                            }
                                        }
                                        Node {
                                            id: joint_458
                                            objectName: "joint_458"
                                            position: Qt.vector3d(-0.0425481, -0.221802, -0.0523189)
                                        }
                                        Node {
                                            id: joint_459
                                            objectName: "joint_459"
                                            position: Qt.vector3d(-0.0421433, -0.636551, -0.116457)
                                            Node {
                                                id: joint_460
                                                objectName: "joint_460"
                                                position: Qt.vector3d(-0.0251914, -0.0124342, -0.00749274)
                                                Node {
                                                    id: joint_461
                                                    objectName: "joint_461"
                                                    position: Qt.vector3d(-0.0236594, -0.114875, -0.0175321)
                                                    Node {
                                                        id: joint_471
                                                        objectName: "joint_471"
                                                        position: Qt.vector3d(0.0118297, -0.0574377, -0.0174728)
                                                    }
                                                }
                                                Node {
                                                    id: joint_472
                                                    objectName: "joint_472"
                                                    position: Qt.vector3d(0.0433756, -0.32548, 0.00590337)
                                                }
                                            }
                                            Node {
                                                id: joint_462
                                                objectName: "joint_462"
                                                position: Qt.vector3d(0.0199804, -0.011544, -0.00553737)
                                                Node {
                                                    id: joint_475
                                                    objectName: "joint_475"
                                                    position: Qt.vector3d(-0.0183405, -0.0750172, -0.00416649)
                                                }
                                            }
                                            Node {
                                                id: joint_476
                                                objectName: "joint_476"
                                                position: Qt.vector3d(0, -0.0756306, 0.0140363)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.036934, -0.684585, -0.0601324)
                                        }
                                        Node {
                                            id: joint_467
                                            objectName: "joint_467"
                                            position: Qt.vector3d(-0.0425481, -0.256533, -0.0326171)
                                        }
                                    }
                                    Node {
                                        id: joint_457
                                        objectName: "joint_457"
                                        position: Qt.vector3d(-0.0385764, -0.449879, 0.0210378)
                                        Node {
                                            id: joint_468
                                            objectName: "joint_468"
                                            position: Qt.vector3d(0, -0.0357143, 0.0142857)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0312357)
                                    }
                                }
                            }
                            Node {
                                id: joint_025
                                objectName: "joint_025"
                                position: Qt.vector3d(0.132679, -0.0297947, -0.152644)
                            }
                            Node {
                                id: joint_026
                                objectName: "joint_026"
                                position: Qt.vector3d(-0.132673, -0.0297946, -0.152644)
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(0.13925, -0.160558, -0.155992)
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(-0.13925, -0.160559, -0.155992)
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0120245, 0.101067)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(3.57143e-08, 0.156986, 0.0153739)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(-8.92857e-08, 0.166862, 0.00497907)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(-1.78571e-08, 0.338035, -0.0955356)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(-7.14286e-08, 0.109912, 0.00597981)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(1.42857e-07, 0.448196, 0.0629959)
                                                Node {
                                                    id: joint_012
                                                    objectName: "joint_012"
                                                    position: Qt.vector3d(-9.74103e-07, -0.000167847, 0.112914)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0567987, 0.102164, 0.0537939)
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0567983, 0.102166, 0.0537938)
                                            }
                                            Node {
                                                id: joint_075
                                                objectName: "joint_075"
                                                position: Qt.vector3d(-0.0858666, 0.0482336, -0.101739)
                                                Node {
                                                    id: joint_076
                                                    objectName: "joint_076"
                                                    position: Qt.vector3d(-0.0293269, -0.142568, -0.0569714)
                                                    Node {
                                                        id: joint_077
                                                        objectName: "joint_077"
                                                        position: Qt.vector3d(-0.0608538, -0.124681, -0.0599771)
                                                        Node {
                                                            id: joint_078
                                                            objectName: "joint_078"
                                                            position: Qt.vector3d(-0.0694546, -0.121419, -0.0521356)
                                                            Node {
                                                                id: joint_079
                                                                objectName: "joint_079"
                                                                position: Qt.vector3d(0.0018057, -0.0768713, -0.03873)
                                                                Node {
                                                                    id: joint_080
                                                                    objectName: "joint_080"
                                                                    position: Qt.vector3d(0.00772858, -0.0795847, -0.0304829)
                                                                    Node {
                                                                        id: joint_081
                                                                        objectName: "joint_081"
                                                                        position: Qt.vector3d(0.0151654, -0.0821981, -0.0204667)
                                                                        Node {
                                                                            id: joint_082
                                                                            objectName: "joint_082"
                                                                            position: Qt.vector3d(0.0193693, -0.0829806, -0.0125799)
                                                                            Node {
                                                                                id: joint_083
                                                                                objectName: "joint_083"
                                                                                position: Qt.vector3d(0.0195241, -0.0830441, -0.00709976)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_224
                                                            objectName: "joint_224"
                                                            position: Qt.vector3d(0.0347273, -0.0607093, 0.0260678)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_225
                                                        objectName: "joint_225"
                                                        position: Qt.vector3d(0.111565, -0.357918, 0.122501)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_084
                                                objectName: "joint_084"
                                                position: Qt.vector3d(0.12746, 0.200313, 0.110362)
                                                Node {
                                                    id: joint_085
                                                    objectName: "joint_085"
                                                    position: Qt.vector3d(0.0027342, -0.0817778, -0.00995241)
                                                    Node {
                                                        id: joint_086
                                                        objectName: "joint_086"
                                                        position: Qt.vector3d(-0.00193455, -0.081362, -0.0116362)
                                                        Node {
                                                            id: joint_087
                                                            objectName: "joint_087"
                                                            position: Qt.vector3d(-0.00793591, -0.0806765, -0.0137812)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_203
                                                        objectName: "joint_203"
                                                        position: Qt.vector3d(0.000967273, -0.040681, 0.00581812)
                                                    }
                                                }
                                                Node {
                                                    id: joint_204
                                                    objectName: "joint_204"
                                                    position: Qt.vector3d(-0.0050127, -0.231705, 0.0182461)
                                                }
                                            }
                                            Node {
                                                id: joint_088
                                                objectName: "joint_088"
                                                position: Qt.vector3d(-0.12746, 0.200313, 0.110362)
                                                Node {
                                                    id: joint_089
                                                    objectName: "joint_089"
                                                    position: Qt.vector3d(-0.00273421, -0.0817789, -0.00995234)
                                                    Node {
                                                        id: joint_090
                                                        objectName: "joint_090"
                                                        position: Qt.vector3d(0.00193426, -0.0813604, -0.0116361)
                                                        Node {
                                                            id: joint_091
                                                            objectName: "joint_091"
                                                            position: Qt.vector3d(0.00793581, -0.080677, -0.0137813)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_092
                                                        objectName: "joint_092"
                                                        position: Qt.vector3d(-0.0129098, -0.0396679, -0.0455358)
                                                        Node {
                                                            id: joint_202
                                                            objectName: "joint_202"
                                                            position: Qt.vector3d(0.00645488, -0.0655904, 0.0227679)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_093
                                                        objectName: "joint_093"
                                                        position: Qt.vector3d(0.026829, -0.0574624, 0.0152534)
                                                        Node {
                                                            id: joint_205
                                                            objectName: "joint_205"
                                                            position: Qt.vector3d(-0.0144596, -0.0530085, -0.01388)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_206
                                                        objectName: "joint_206"
                                                        position: Qt.vector3d(-0.00363672, -0.234332, 0.0218778)
                                                    }
                                                }
                                                Node {
                                                    id: joint_207
                                                    objectName: "joint_207"
                                                    position: Qt.vector3d(0.00865837, -0.340743, 0.0315157)
                                                }
                                            }
                                            Node {
                                                id: joint_094
                                                objectName: "joint_094"
                                                position: Qt.vector3d(0.00604045, 0.286622, 0.150784)
                                                Node {
                                                    id: joint_095
                                                    objectName: "joint_095"
                                                    position: Qt.vector3d(-0.0126334, -0.0651022, 0.0405188)
                                                    Node {
                                                        id: joint_096
                                                        objectName: "joint_096"
                                                        position: Qt.vector3d(-0.0555749, -0.0567322, -0.00819244)
                                                        Node {
                                                            id: joint_097
                                                            objectName: "joint_097"
                                                            position: Qt.vector3d(-0.0224155, -0.0415982, -0.0208346)
                                                            Node {
                                                                id: joint_197
                                                                objectName: "joint_197"
                                                                position: Qt.vector3d(0.011208, -0.0117182, 0.0138799)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_198
                                                            objectName: "joint_198"
                                                            position: Qt.vector3d(0.0410948, -0.117862, 0.0381966)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_098
                                                        objectName: "joint_098"
                                                        position: Qt.vector3d(-0.0114549, -0.0675109, 0.00214739)
                                                        Node {
                                                            id: joint_196
                                                            objectName: "joint_196"
                                                            position: Qt.vector3d(0.0239348, -0.0265323, 0.0150564)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_099
                                                        objectName: "joint_099"
                                                        position: Qt.vector3d(0.0136889, -0.0763365, -0.00209747)
                                                        Node {
                                                            id: joint_195
                                                            objectName: "joint_195"
                                                            position: Qt.vector3d(0.0150272, -0.0255296, 0.0225663)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_194
                                                        objectName: "joint_194"
                                                        position: Qt.vector3d(0.0142858, -0.0334304, 0.00135699)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_100
                                                objectName: "joint_100"
                                                position: Qt.vector3d(0.0673925, 0.269114, 0.150153)
                                                Node {
                                                    id: joint_101
                                                    objectName: "joint_101"
                                                    position: Qt.vector3d(0.00988268, -0.0810623, 0.0192019)
                                                    Node {
                                                        id: joint_193
                                                        objectName: "joint_193"
                                                        position: Qt.vector3d(0.00827634, -0.0448984, 0.00811504)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_102
                                                objectName: "joint_102"
                                                position: Qt.vector3d(0.0114607, 0.333456, 0.0831279)
                                                Node {
                                                    id: joint_103
                                                    objectName: "joint_103"
                                                    position: Qt.vector3d(-0.0419884, 0.0114632, 0.0807405)
                                                    Node {
                                                        id: joint_104
                                                        objectName: "joint_104"
                                                        position: Qt.vector3d(-0.0183518, -0.0621954, 0.065965)
                                                        Node {
                                                            id: joint_199
                                                            objectName: "joint_199"
                                                            position: Qt.vector3d(-0.0101021, -0.0471268, -0.00361071)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_200
                                                        objectName: "joint_200"
                                                        position: Qt.vector3d(0.033645, -0.17622, -0.120936)
                                                    }
                                                }
                                                Node {
                                                    id: joint_201
                                                    objectName: "joint_201"
                                                    position: Qt.vector3d(0.122348, -0.117409, -0.219793)
                                                }
                                            }
                                            Node {
                                                id: joint_105
                                                objectName: "joint_105"
                                                position: Qt.vector3d(0.0913124, 0.315545, 0.0570233)
                                                Node {
                                                    id: joint_215
                                                    objectName: "joint_215"
                                                    position: Qt.vector3d(0.0118198, -0.0254969, 0.0365009)
                                                }
                                            }
                                            Node {
                                                id: joint_106
                                                objectName: "joint_106"
                                                position: Qt.vector3d(-0.133721, 0.27147, 0.0587309)
                                                Node {
                                                    id: joint_214
                                                    objectName: "joint_214"
                                                    position: Qt.vector3d(0.013237, -0.0121002, 0.0414453)
                                                }
                                            }
                                            Node {
                                                id: joint_107
                                                objectName: "joint_107"
                                                position: Qt.vector3d(-0.156373, 0.201185, 0.0497622)
                                                Node {
                                                    id: joint_213
                                                    objectName: "joint_213"
                                                    position: Qt.vector3d(0.0166537, -0.00467409, 0.0333725)
                                                }
                                            }
                                            Node {
                                                id: joint_108
                                                objectName: "joint_108"
                                                position: Qt.vector3d(-0.0294214, 0.343859, 0.057788)
                                                Node {
                                                    id: joint_212
                                                    objectName: "joint_212"
                                                    position: Qt.vector3d(0.0147107, -0.0246299, 0.0361186)
                                                }
                                            }
                                            Node {
                                                id: joint_109
                                                objectName: "joint_109"
                                                position: Qt.vector3d(0.139964, 0.271862, 0.0222092)
                                                Node {
                                                    id: joint_110
                                                    objectName: "joint_110"
                                                    position: Qt.vector3d(0.0376863, -0.109989, -0.0600476)
                                                    Node {
                                                        id: joint_210
                                                        objectName: "joint_210"
                                                        position: Qt.vector3d(-0.00345189, -0.0604657, 0.0300237)
                                                    }
                                                }
                                                Node {
                                                    id: joint_211
                                                    objectName: "joint_211"
                                                    position: Qt.vector3d(-0.0690915, -0.311634, 0.110087)
                                                }
                                            }
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                                position: Qt.vector3d(0.140635, 0.298582, 0.0635756)
                                                Node {
                                                    id: joint_209
                                                    objectName: "joint_209"
                                                    position: Qt.vector3d(0.0217716, -0.0360058, 0.00238636)
                                                }
                                            }
                                            Node {
                                                id: joint_112
                                                objectName: "joint_112"
                                                position: Qt.vector3d(0.149688, 0.266128, 0.055848)
                                                Node {
                                                    id: joint_208
                                                    objectName: "joint_208"
                                                    position: Qt.vector3d(-0.0243685, -0.0605349, 0.00419897)
                                                }
                                            }
                                            Node {
                                                id: joint_113
                                                objectName: "joint_113"
                                                position: Qt.vector3d(0.0153305, 0.0977151, -0.195186)
                                                Node {
                                                    id: joint_221
                                                    objectName: "joint_221"
                                                    position: Qt.vector3d(-0.0369172, -0.0160593, 0.0146898)
                                                }
                                            }
                                            Node {
                                                id: joint_114
                                                objectName: "joint_114"
                                                position: Qt.vector3d(-0.0265541, 0.0761098, -0.194755)
                                                Node {
                                                    id: joint_115
                                                    objectName: "joint_115"
                                                    position: Qt.vector3d(-0.0277561, -0.069882, -0.0335852)
                                                    Node {
                                                        id: joint_219
                                                        objectName: "joint_219"
                                                        position: Qt.vector3d(0.0138778, -0.0386647, 0.0125476)
                                                    }
                                                }
                                                Node {
                                                    id: joint_220
                                                    objectName: "joint_220"
                                                    position: Qt.vector3d(0.0508865, -0.198, 0.0615729)
                                                }
                                            }
                                            Node {
                                                id: joint_116
                                                objectName: "joint_116"
                                                position: Qt.vector3d(-0.0153302, 0.0977146, -0.195186)
                                                Node {
                                                    id: joint_218
                                                    objectName: "joint_218"
                                                    position: Qt.vector3d(0.0369161, -0.0160599, 0.0146895)
                                                }
                                            }
                                            Node {
                                                id: joint_117
                                                objectName: "joint_117"
                                                position: Qt.vector3d(0.0265544, 0.0761098, -0.194755)
                                                Node {
                                                    id: joint_118
                                                    objectName: "joint_118"
                                                    position: Qt.vector3d(0.0277561, -0.069882, -0.0335852)
                                                    Node {
                                                        id: joint_216
                                                        objectName: "joint_216"
                                                        position: Qt.vector3d(-0.0138781, -0.0386641, 0.0125477)
                                                    }
                                                }
                                                Node {
                                                    id: joint_217
                                                    objectName: "joint_217"
                                                    position: Qt.vector3d(-0.0508862, -0.197999, 0.0615728)
                                                }
                                            }
                                            Node {
                                                id: joint_119
                                                objectName: "joint_119"
                                                position: Qt.vector3d(0.00702696, 0.0620237, -0.212253)
                                                Node {
                                                    id: joint_120
                                                    objectName: "joint_120"
                                                    position: Qt.vector3d(0.0180884, -0.130651, -0.0530347)
                                                }
                                            }
                                            Node {
                                                id: joint_121
                                                objectName: "joint_121"
                                                position: Qt.vector3d(-0.00702664, 0.0620232, -0.212253)
                                                Node {
                                                    id: joint_122
                                                    objectName: "joint_122"
                                                    position: Qt.vector3d(-0.0180881, -0.130651, -0.0530348)
                                                }
                                            }
                                            Node {
                                                id: joint_123
                                                objectName: "joint_123"
                                                position: Qt.vector3d(0.112811, 0.133774, 0.110655)
                                            }
                                            Node {
                                                id: joint_124
                                                objectName: "joint_124"
                                                position: Qt.vector3d(0.070799, 0.137028, 0.141919)
                                            }
                                            Node {
                                                id: joint_125
                                                objectName: "joint_125"
                                                position: Qt.vector3d(0.0308577, 0.127595, 0.151447)
                                            }
                                            Node {
                                                id: joint_126
                                                objectName: "joint_126"
                                                position: Qt.vector3d(-0.0707985, 0.137027, 0.141919)
                                            }
                                            Node {
                                                id: joint_127
                                                objectName: "joint_127"
                                                position: Qt.vector3d(-0.0308571, 0.127594, 0.151447)
                                            }
                                            Node {
                                                id: joint_128
                                                objectName: "joint_128"
                                                position: Qt.vector3d(-0.112811, 0.133774, 0.110656)
                                            }
                                            Node {
                                                id: joint_129
                                                objectName: "joint_129"
                                                position: Qt.vector3d(0.0858665, 0.0482336, -0.101739)
                                                Node {
                                                    id: joint_130
                                                    objectName: "joint_130"
                                                    position: Qt.vector3d(0.0293267, -0.142568, -0.0569716)
                                                    Node {
                                                        id: joint_131
                                                        objectName: "joint_131"
                                                        position: Qt.vector3d(0.0608543, -0.124681, -0.0599771)
                                                        Node {
                                                            id: joint_132
                                                            objectName: "joint_132"
                                                            position: Qt.vector3d(0.0694546, -0.121419, -0.0521355)
                                                            Node {
                                                                id: joint_133
                                                                objectName: "joint_133"
                                                                position: Qt.vector3d(-0.00180583, -0.0768728, -0.0387302)
                                                                Node {
                                                                    id: joint_134
                                                                    objectName: "joint_134"
                                                                    position: Qt.vector3d(-0.00772888, -0.0795832, -0.0304828)
                                                                    Node {
                                                                        id: joint_135
                                                                        objectName: "joint_135"
                                                                        position: Qt.vector3d(-0.0151654, -0.0821996, -0.020467)
                                                                        Node {
                                                                            id: joint_136
                                                                            objectName: "joint_136"
                                                                            position: Qt.vector3d(-0.0193694, -0.0829791, -0.0125798)
                                                                            Node {
                                                                                id: joint_137
                                                                                objectName: "joint_137"
                                                                                position: Qt.vector3d(-0.0195241, -0.0830455, -0.00709997)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_222
                                                            objectName: "joint_222"
                                                            position: Qt.vector3d(-0.0347273, -0.0607093, 0.0260677)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_223
                                                        objectName: "joint_223"
                                                        position: Qt.vector3d(-0.111566, -0.357917, 0.122501)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_029
                                        objectName: "joint_029"
                                        position: Qt.vector3d(-0.0277339, 0.286819, -0.103509)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_031
                                                objectName: "joint_031"
                                                position: Qt.vector3d(-0.146055, -0.0430162, -0.00202698)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_033
                                                        objectName: "joint_033"
                                                        position: Qt.vector3d(-0.180725, -0.14607, -0.00144577)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.119369, -0.0987963, -0.00216809)
                                                            Node {
                                                                id: joint_038
                                                                objectName: "joint_038"
                                                                position: Qt.vector3d(-0.16776, -0.136895, 0.00323411)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.11184, -0.0912634, 0.00215607)
                                                                    Node {
                                                                        id: joint_043
                                                                        objectName: "joint_043"
                                                                        position: Qt.vector3d(-0.0341479, -0.0623899, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00545393, -0.0171855, 0.0177256)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0317841, -0.0450294, 0.0363886)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0242368, -0.035755, 0.0148325)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.103479, -0.0680838, 0.0319372)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0381448, -0.0373966, -0.00597906)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0269342, -0.0192186, -0.00366956)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.10526, -0.0636597, 0.00434888)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0390546, -0.0409185, -0.00101598)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.034958, -0.0225002, -0.000692708)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.0969533, -0.0649978, -0.0217711)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0367094, -0.0379058, 0.00291084)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0320927, -0.0208153, 0.00214765)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0785784, -0.0693776, -0.0436058)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0289299, -0.0303688, 0.00395371)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0201332, -0.0156765, 0.00256415)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_059
                                                                    objectName: "joint_059"
                                                                    position: Qt.vector3d(-0.11184, -0.0912638, 0.00215604)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_039
                                                                objectName: "joint_039"
                                                                position: Qt.vector3d(-0.0894721, -0.0730106, 0.00172486)
                                                            }
                                                            Node {
                                                                id: joint_040
                                                                objectName: "joint_040"
                                                                position: Qt.vector3d(-0.145392, -0.118642, 0.00280289)
                                                            }
                                                            Node {
                                                                id: joint_041
                                                                objectName: "joint_041"
                                                                position: Qt.vector3d(-0.201312, -0.164274, 0.00388093)
                                                            }
                                                            Node {
                                                                id: joint_419
                                                                objectName: "joint_419"
                                                                position: Qt.vector3d(-0.119641, -0.0835841, 0.0666773)
                                                                Node {
                                                                    id: joint_425
                                                                    objectName: "joint_425"
                                                                    position: Qt.vector3d(-0.0559021, -0.0471659, 0.00587555)
                                                                    Node {
                                                                        id: joint_431
                                                                        objectName: "joint_431"
                                                                        position: Qt.vector3d(-0.0559022, -0.0471659, 0.00587557)
                                                                        Node {
                                                                            id: joint_437
                                                                            objectName: "joint_437"
                                                                            position: Qt.vector3d(-0.0559022, -0.047166, 0.00587557)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_420
                                                                objectName: "joint_420"
                                                                position: Qt.vector3d(-0.156992, -0.0275418, 0.0250986)
                                                                Node {
                                                                    id: joint_426
                                                                    objectName: "joint_426"
                                                                    position: Qt.vector3d(-0.063249, -0.0370989, 0.00283217)
                                                                    Node {
                                                                        id: joint_432
                                                                        objectName: "joint_432"
                                                                        position: Qt.vector3d(-0.0632337, -0.0371007, 0.00281545)
                                                                        Node {
                                                                            id: joint_438
                                                                            objectName: "joint_438"
                                                                            position: Qt.vector3d(-0.063222, -0.0371016, 0.00280317)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_421
                                                                objectName: "joint_421"
                                                                position: Qt.vector3d(-0.157842, -0.0275418, -0.0564959)
                                                                Node {
                                                                    id: joint_427
                                                                    objectName: "joint_427"
                                                                    position: Qt.vector3d(-0.0626826, -0.0370989, -0.00642786)
                                                                    Node {
                                                                        id: joint_433
                                                                        objectName: "joint_433"
                                                                        position: Qt.vector3d(-0.0626673, -0.0371007, -0.00644461)
                                                                        Node {
                                                                            id: joint_439
                                                                            objectName: "joint_439"
                                                                            position: Qt.vector3d(-0.0626557, -0.0371016, -0.00645689)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_422
                                                                objectName: "joint_422"
                                                                position: Qt.vector3d(-0.12134, -0.0835841, -0.0965115)
                                                                Node {
                                                                    id: joint_428
                                                                    objectName: "joint_428"
                                                                    position: Qt.vector3d(-0.0547694, -0.0471659, -0.0126445)
                                                                    Node {
                                                                        id: joint_434
                                                                        objectName: "joint_434"
                                                                        position: Qt.vector3d(-0.0547696, -0.0471659, -0.0126445)
                                                                        Node {
                                                                            id: joint_440
                                                                            objectName: "joint_440"
                                                                            position: Qt.vector3d(-0.0547694, -0.047166, -0.0126445)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_423
                                                                objectName: "joint_423"
                                                                position: Qt.vector3d(-0.0729916, -0.143096, -0.056869)
                                                                Node {
                                                                    id: joint_429
                                                                    objectName: "joint_429"
                                                                    position: Qt.vector3d(-0.0543245, -0.0488118, -0.00617728)
                                                                    Node {
                                                                        id: joint_435
                                                                        objectName: "joint_435"
                                                                        position: Qt.vector3d(-0.0543125, -0.0488135, -0.00620041)
                                                                        Node {
                                                                            id: joint_441
                                                                            objectName: "joint_441"
                                                                            position: Qt.vector3d(-0.0543034, -0.0488146, -0.00621746)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_424
                                                                objectName: "joint_424"
                                                                position: Qt.vector3d(-0.0721422, -0.143096, 0.0247254)
                                                                Node {
                                                                    id: joint_430
                                                                    objectName: "joint_430"
                                                                    position: Qt.vector3d(-0.0548908, -0.0488118, 0.00308275)
                                                                    Node {
                                                                        id: joint_436
                                                                        objectName: "joint_436"
                                                                        position: Qt.vector3d(-0.0548788, -0.0488135, 0.00305964)
                                                                        Node {
                                                                            id: joint_442
                                                                            objectName: "joint_442"
                                                                            position: Qt.vector3d(-0.0548697, -0.0488146, 0.00304258)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_060
                                                            objectName: "joint_060"
                                                            position: Qt.vector3d(-0.119369, -0.0987959, -0.00216803)
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.119368, -0.0987955, -0.00216805)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_034
                                                        objectName: "joint_034"
                                                        position: Qt.vector3d(-0.0943576, -0.0804815, -0.00077108)
                                                    }
                                                    Node {
                                                        id: joint_035
                                                        objectName: "joint_035"
                                                        position: Qt.vector3d(-0.156049, -0.12733, -0.001253)
                                                    }
                                                    Node {
                                                        id: joint_036
                                                        objectName: "joint_036"
                                                        position: Qt.vector3d(-0.21774, -0.174179, -0.00173493)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.146055, -0.0430162, -0.00202701)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_063
                                        objectName: "joint_063"
                                        position: Qt.vector3d(-0.0847748, 0.227344, -0.186119)
                                        Node {
                                            id: joint_064
                                            objectName: "joint_064"
                                            position: Qt.vector3d(-0.0182597, -0.153829, 0.00132471)
                                        }
                                    }
                                    Node {
                                        id: joint_065
                                        objectName: "joint_065"
                                        position: Qt.vector3d(0.017777, 0.297195, 0.00455066)
                                        Node {
                                            id: joint_066
                                            objectName: "joint_066"
                                            position: Qt.vector3d(0.0462661, -0.0557115, 0.053991)
                                        }
                                        Node {
                                            id: joint_229
                                            objectName: "joint_229"
                                            position: Qt.vector3d(-0.0231331, -0.027856, -0.0269957)
                                        }
                                    }
                                    Node {
                                        id: joint_067
                                        objectName: "joint_067"
                                        position: Qt.vector3d(-0.0187218, 0.323522, -0.00903455)
                                        Node {
                                            id: joint_228
                                            objectName: "joint_228"
                                            position: Qt.vector3d(0.03673, -0.00601796, 0.000926486)
                                        }
                                    }
                                    Node {
                                        id: joint_068
                                        objectName: "joint_068"
                                        position: Qt.vector3d(0.0187214, 0.323521, -0.00903455)
                                        Node {
                                            id: joint_227
                                            objectName: "joint_227"
                                            position: Qt.vector3d(-0.0367278, -0.00601741, 0.000926337)
                                        }
                                    }
                                    Node {
                                        id: joint_069
                                        objectName: "joint_069"
                                        position: Qt.vector3d(-0.017777, 0.297194, 0.00455066)
                                        Node {
                                            id: joint_070
                                            objectName: "joint_070"
                                            position: Qt.vector3d(-0.0462659, -0.0557109, 0.053991)
                                        }
                                        Node {
                                            id: joint_226
                                            objectName: "joint_226"
                                            position: Qt.vector3d(0.023133, -0.0278555, -0.0269957)
                                        }
                                    }
                                    Node {
                                        id: joint_071
                                        objectName: "joint_071"
                                        position: Qt.vector3d(0.0847748, 0.227344, -0.186119)
                                        Node {
                                            id: joint_072
                                            objectName: "joint_072"
                                            position: Qt.vector3d(0.0182599, -0.153829, 0.00132479)
                                        }
                                    }
                                    Node {
                                        id: joint_073
                                        objectName: "joint_073"
                                        position: Qt.vector3d(7.14286e-08, 0.1967, -0.183113)
                                        Node {
                                            id: joint_074
                                            objectName: "joint_074"
                                            position: Qt.vector3d(0, -0.103171, 4.60659e-06)
                                        }
                                    }
                                    Node {
                                        id: joint_138
                                        objectName: "joint_138"
                                        position: Qt.vector3d(0.0277337, 0.286819, -0.103509)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_140
                                                objectName: "joint_140"
                                                position: Qt.vector3d(0.146055, -0.0430145, -0.0020267)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_142
                                                        objectName: "joint_142"
                                                        position: Qt.vector3d(0.180725, -0.14607, -0.00144603)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.119368, -0.0987963, -0.00216854)
                                                            Node {
                                                                id: joint_147
                                                                objectName: "joint_147"
                                                                position: Qt.vector3d(0.167761, -0.136896, 0.00323369)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.11184, -0.0912639, 0.00215579)
                                                                    Node {
                                                                        id: joint_152
                                                                        objectName: "joint_152"
                                                                        position: Qt.vector3d(0.0341478, -0.0623898, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00545386, -0.0171851, 0.0177257)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0317842, -0.0450295, 0.0363885)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.024237, -0.0357552, 0.0148323)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.103479, -0.0680835, 0.0319369)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0381447, -0.0373966, -0.00597915)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0269343, -0.0192186, -0.00366965)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.10526, -0.0636594, 0.00434864)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0390547, -0.0409184, -0.00101609)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.034958, -0.0225002, -0.000692806)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0969529, -0.0649975, -0.0217714)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0367095, -0.0379058, 0.00291078)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0320926, -0.0208153, 0.00214756)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0785781, -0.0693774, -0.043606)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0289299, -0.0303689, 0.00395362)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0201332, -0.0156764, 0.00256411)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_171
                                                                    objectName: "joint_171"
                                                                    position: Qt.vector3d(0.11184, -0.0912643, 0.00215581)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_148
                                                                objectName: "joint_148"
                                                                position: Qt.vector3d(0.0894723, -0.0730111, 0.00172463)
                                                            }
                                                            Node {
                                                                id: joint_149
                                                                objectName: "joint_149"
                                                                position: Qt.vector3d(0.145392, -0.118643, 0.00280253)
                                                            }
                                                            Node {
                                                                id: joint_150
                                                                objectName: "joint_150"
                                                                position: Qt.vector3d(0.201313, -0.164275, 0.00388043)
                                                            }
                                                            Node {
                                                                id: joint_395
                                                                objectName: "joint_395"
                                                                position: Qt.vector3d(0.119641, -0.0835856, 0.0666777)
                                                                Node {
                                                                    id: joint_401
                                                                    objectName: "joint_401"
                                                                    position: Qt.vector3d(0.0559021, -0.0471659, 0.00587555)
                                                                    Node {
                                                                        id: joint_407
                                                                        objectName: "joint_407"
                                                                        position: Qt.vector3d(0.0559022, -0.0471659, 0.00587557)
                                                                        Node {
                                                                            id: joint_413
                                                                            objectName: "joint_413"
                                                                            position: Qt.vector3d(0.0559022, -0.047166, 0.00587557)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_396
                                                                objectName: "joint_396"
                                                                position: Qt.vector3d(0.156993, -0.0275433, 0.0250989)
                                                                Node {
                                                                    id: joint_402
                                                                    objectName: "joint_402"
                                                                    position: Qt.vector3d(0.063249, -0.0370989, 0.00283217)
                                                                    Node {
                                                                        id: joint_408
                                                                        objectName: "joint_408"
                                                                        position: Qt.vector3d(0.0632337, -0.0371007, 0.00281545)
                                                                        Node {
                                                                            id: joint_414
                                                                            objectName: "joint_414"
                                                                            position: Qt.vector3d(0.063222, -0.0371016, 0.00280317)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_397
                                                                objectName: "joint_397"
                                                                position: Qt.vector3d(0.157842, -0.0275433, -0.0564955)
                                                                Node {
                                                                    id: joint_403
                                                                    objectName: "joint_403"
                                                                    position: Qt.vector3d(0.0626826, -0.0370989, -0.00642786)
                                                                    Node {
                                                                        id: joint_409
                                                                        objectName: "joint_409"
                                                                        position: Qt.vector3d(0.0626673, -0.0371007, -0.00644461)
                                                                        Node {
                                                                            id: joint_415
                                                                            objectName: "joint_415"
                                                                            position: Qt.vector3d(0.0626557, -0.0371016, -0.00645689)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_398
                                                                objectName: "joint_398"
                                                                position: Qt.vector3d(0.12134, -0.0835856, -0.0965111)
                                                                Node {
                                                                    id: joint_404
                                                                    objectName: "joint_404"
                                                                    position: Qt.vector3d(0.0547694, -0.0471659, -0.0126445)
                                                                    Node {
                                                                        id: joint_410
                                                                        objectName: "joint_410"
                                                                        position: Qt.vector3d(0.0547696, -0.0471659, -0.0126445)
                                                                        Node {
                                                                            id: joint_416
                                                                            objectName: "joint_416"
                                                                            position: Qt.vector3d(0.0547694, -0.047166, -0.0126445)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_399
                                                                objectName: "joint_399"
                                                                position: Qt.vector3d(0.0729922, -0.143098, -0.0568686)
                                                                Node {
                                                                    id: joint_405
                                                                    objectName: "joint_405"
                                                                    position: Qt.vector3d(0.0543245, -0.0488118, -0.00617728)
                                                                    Node {
                                                                        id: joint_411
                                                                        objectName: "joint_411"
                                                                        position: Qt.vector3d(0.0543125, -0.0488135, -0.00620041)
                                                                        Node {
                                                                            id: joint_417
                                                                            objectName: "joint_417"
                                                                            position: Qt.vector3d(0.0543034, -0.0488146, -0.00621746)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_400
                                                                objectName: "joint_400"
                                                                position: Qt.vector3d(0.0721427, -0.143098, 0.0247258)
                                                                Node {
                                                                    id: joint_406
                                                                    objectName: "joint_406"
                                                                    position: Qt.vector3d(0.0548908, -0.0488118, 0.00308275)
                                                                    Node {
                                                                        id: joint_412
                                                                        objectName: "joint_412"
                                                                        position: Qt.vector3d(0.0548788, -0.0488135, 0.00305964)
                                                                        Node {
                                                                            id: joint_418
                                                                            objectName: "joint_418"
                                                                            position: Qt.vector3d(0.0548697, -0.0488146, 0.00304258)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_169
                                                            objectName: "joint_169"
                                                            position: Qt.vector3d(0.11937, -0.0987974, -0.0021681)
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.119369, -0.098797, -0.00216854)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_143
                                                        objectName: "joint_143"
                                                        position: Qt.vector3d(0.0943574, -0.0804817, -0.00077122)
                                                    }
                                                    Node {
                                                        id: joint_144
                                                        objectName: "joint_144"
                                                        position: Qt.vector3d(0.156049, -0.127331, -0.00125323)
                                                    }
                                                    Node {
                                                        id: joint_145
                                                        objectName: "joint_145"
                                                        position: Qt.vector3d(0.21774, -0.174179, -0.00173524)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.146055, -0.0430145, -0.00202706)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_178
                                        objectName: "joint_178"
                                        position: Qt.vector3d(5.35714e-08, 0.0914834, -0.112345)
                                        Node {
                                            id: joint_179
                                            objectName: "joint_179"
                                            position: Qt.vector3d(0.0775706, 0.0721089, 0.0732082)
                                        }
                                        Node {
                                            id: joint_182
                                            objectName: "joint_182"
                                            position: Qt.vector3d(0.0807317, -0.0590922, 0.0612675)
                                            Node {
                                                id: joint_183
                                                objectName: "joint_183"
                                                position: Qt.vector3d(0.0113127, 0.0149997, 0.136077)
                                            }
                                        }
                                        Node {
                                            id: joint_184
                                            objectName: "joint_184"
                                            position: Qt.vector3d(-0.0775706, 0.0721089, 0.0732082)
                                        }
                                        Node {
                                            id: joint_187
                                            objectName: "joint_187"
                                            position: Qt.vector3d(-0.0807317, -0.0590922, 0.0612675)
                                            Node {
                                                id: joint_188
                                                objectName: "joint_188"
                                                position: Qt.vector3d(-0.0113127, 0.0149997, 0.136077)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_180
                                        objectName: "joint_180"
                                        position: Qt.vector3d(0.0928599, 0.156758, 0.0732194)
                                        Node {
                                            id: joint_181
                                            objectName: "joint_181"
                                            position: Qt.vector3d(-0.00115005, -0.109357, 0.0125887)
                                        }
                                        Node {
                                            id: joint_189
                                            objectName: "joint_189"
                                            position: Qt.vector3d(0.0286587, -0.0537962, 0.0828998)
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(0.00135333, -0.0811731, -0.00455444)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_185
                                        objectName: "joint_185"
                                        position: Qt.vector3d(-0.092855, 0.156758, 0.0732196)
                                        Node {
                                            id: joint_186
                                            objectName: "joint_186"
                                            position: Qt.vector3d(0.00114526, -0.109357, 0.0125886)
                                        }
                                        Node {
                                            id: joint_191
                                            objectName: "joint_191"
                                            position: Qt.vector3d(-0.0286636, -0.0537969, 0.0828996)
                                            Node {
                                                id: joint_192
                                                objectName: "joint_192"
                                                position: Qt.vector3d(-0.00135329, -0.0811728, -0.0045546)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_230
                                    objectName: "joint_230"
                                    position: Qt.vector3d(-2.89001e-08, 0.0247472, 0.141406)
                                    Node {
                                        id: joint_245
                                        objectName: "joint_245"
                                        position: Qt.vector3d(0, -0.0846902, 0.0103986)
                                        Node {
                                            id: joint_260
                                            objectName: "joint_260"
                                            position: Qt.vector3d(0, -0.0846901, 0.0103986)
                                            Node {
                                                id: joint_275
                                                objectName: "joint_275"
                                                position: Qt.vector3d(0, -0.0846901, 0.0103986)
                                                Node {
                                                    id: joint_290
                                                    objectName: "joint_290"
                                                    position: Qt.vector3d(0, -0.08469, 0.0103986)
                                                    Node {
                                                        id: joint_305
                                                        objectName: "joint_305"
                                                        position: Qt.vector3d(0, -0.0846901, 0.0103986)
                                                        Node {
                                                            id: joint_320
                                                            objectName: "joint_320"
                                                            position: Qt.vector3d(0, -0.0846902, 0.0103986)
                                                            Node {
                                                                id: joint_335
                                                                objectName: "joint_335"
                                                                position: Qt.vector3d(0, -0.0846901, 0.0103986)
                                                                Node {
                                                                    id: joint_350
                                                                    objectName: "joint_350"
                                                                    position: Qt.vector3d(0, -0.0846904, 0.0103987)
                                                                    Node {
                                                                        id: joint_365
                                                                        objectName: "joint_365"
                                                                        position: Qt.vector3d(0, -0.0846901, 0.0103986)
                                                                        Node {
                                                                            id: joint_380
                                                                            objectName: "joint_380"
                                                                            position: Qt.vector3d(0, -0.0846899, 0.0103986)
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
                                    id: joint_231
                                    objectName: "joint_231"
                                    position: Qt.vector3d(0.0733814, 0.0233082, 0.126817)
                                    Node {
                                        id: joint_246
                                        objectName: "joint_246"
                                        position: Qt.vector3d(0.0236085, -0.0824742, 0.00808917)
                                        Node {
                                            id: joint_261
                                            objectName: "joint_261"
                                            position: Qt.vector3d(0.0222023, -0.0820285, 0.0081908)
                                            Node {
                                                id: joint_276
                                                objectName: "joint_276"
                                                position: Qt.vector3d(0.0212523, -0.0817932, 0.00824874)
                                                Node {
                                                    id: joint_291
                                                    objectName: "joint_291"
                                                    position: Qt.vector3d(0.0205881, -0.0817363, 0.00826941)
                                                    Node {
                                                        id: joint_306
                                                        objectName: "joint_306"
                                                        position: Qt.vector3d(0.0200394, -0.0818257, 0.00825926)
                                                        Node {
                                                            id: joint_321
                                                            objectName: "joint_321"
                                                            position: Qt.vector3d(0.019436, -0.0820295, 0.00822474)
                                                            Node {
                                                                id: joint_336
                                                                objectName: "joint_336"
                                                                position: Qt.vector3d(0.0186074, -0.0823156, 0.00817231)
                                                                Node {
                                                                    id: joint_351
                                                                    objectName: "joint_351"
                                                                    position: Qt.vector3d(0.0173834, -0.0826525, 0.00810836)
                                                                    Node {
                                                                        id: joint_366
                                                                        objectName: "joint_366"
                                                                        position: Qt.vector3d(0.0155936, -0.0830077, 0.00803937)
                                                                        Node {
                                                                            id: joint_381
                                                                            objectName: "joint_381"
                                                                            position: Qt.vector3d(0.0130678, -0.0833495, 0.00797181)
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
                                    id: joint_232
                                    objectName: "joint_232"
                                    position: Qt.vector3d(0.134074, 0.0206088, 0.0857044)
                                    Node {
                                        id: joint_247
                                        objectName: "joint_247"
                                        position: Qt.vector3d(0.0431349, -0.0770792, 0.00148385)
                                        Node {
                                            id: joint_262
                                            objectName: "joint_262"
                                            position: Qt.vector3d(0.0405657, -0.0755978, 0.00182681)
                                            Node {
                                                id: joint_277
                                                objectName: "joint_277"
                                                position: Qt.vector3d(0.0388299, -0.0748162, 0.00201969)
                                                Node {
                                                    id: joint_292
                                                    objectName: "joint_292"
                                                    position: Qt.vector3d(0.0376163, -0.074628, 0.00208472)
                                                    Node {
                                                        id: joint_307
                                                        objectName: "joint_307"
                                                        position: Qt.vector3d(0.0366138, -0.0749269, 0.00204416)
                                                        Node {
                                                            id: joint_322
                                                            objectName: "joint_322"
                                                            position: Qt.vector3d(0.0355113, -0.0756069, 0.00192024)
                                                            Node {
                                                                id: joint_337
                                                                objectName: "joint_337"
                                                                position: Qt.vector3d(0.0339973, -0.0765617, 0.00173523)
                                                                Node {
                                                                    id: joint_352
                                                                    objectName: "joint_352"
                                                                    position: Qt.vector3d(0.031761, -0.0776845, 0.00151134)
                                                                    Node {
                                                                        id: joint_367
                                                                        objectName: "joint_367"
                                                                        position: Qt.vector3d(0.0284909, -0.0788695, 0.00127086)
                                                                        Node {
                                                                            id: joint_382
                                                                            objectName: "joint_382"
                                                                            position: Qt.vector3d(0.023876, -0.0800108, 0.00103598)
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
                                    id: joint_233
                                    objectName: "joint_233"
                                    position: Qt.vector3d(0.171584, 0.0203145, 0.0254802)
                                    Node {
                                        id: joint_248
                                        objectName: "joint_248"
                                        position: Qt.vector3d(0.0552029, -0.0714734, -0.00845354)
                                        Node {
                                            id: joint_263
                                            objectName: "joint_263"
                                            position: Qt.vector3d(0.0519148, -0.0690667, -0.00787886)
                                            Node {
                                                id: joint_278
                                                objectName: "joint_278"
                                                position: Qt.vector3d(0.0496934, -0.0677993, -0.00756477)
                                                Node {
                                                    id: joint_293
                                                    objectName: "joint_293"
                                                    position: Qt.vector3d(0.0481403, -0.0674982, -0.00747227)
                                                    Node {
                                                        id: joint_308
                                                        objectName: "joint_308"
                                                        position: Qt.vector3d(0.0468574, -0.0679908, -0.00756231)
                                                        Node {
                                                            id: joint_323
                                                            objectName: "joint_323"
                                                            position: Qt.vector3d(0.0454463, -0.0691039, -0.00779588)
                                                            Node {
                                                                id: joint_338
                                                                objectName: "joint_338"
                                                                position: Qt.vector3d(0.0435089, -0.0706648, -0.00813395)
                                                                Node {
                                                                    id: joint_353
                                                                    objectName: "joint_353"
                                                                    position: Qt.vector3d(0.0406468, -0.0725004, -0.00853751)
                                                                    Node {
                                                                        id: joint_368
                                                                        objectName: "joint_368"
                                                                        position: Qt.vector3d(0.0364619, -0.074438, -0.00896751)
                                                                        Node {
                                                                            id: joint_383
                                                                            objectName: "joint_383"
                                                                            position: Qt.vector3d(0.0305559, -0.0763043, -0.00938496)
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
                                    id: joint_234
                                    objectName: "joint_234"
                                    position: Qt.vector3d(0.179426, 0.025136, -0.0404896)
                                    Node {
                                        id: joint_249
                                        objectName: "joint_249"
                                        position: Qt.vector3d(0.0577259, -0.0683868, -0.0213131)
                                        Node {
                                            id: joint_264
                                            objectName: "joint_264"
                                            position: Qt.vector3d(0.0542875, -0.065773, -0.0206726)
                                            Node {
                                                id: joint_279
                                                objectName: "joint_279"
                                                position: Qt.vector3d(0.0519645, -0.0643992, -0.0203308)
                                                Node {
                                                    id: joint_294
                                                    objectName: "joint_294"
                                                    position: Qt.vector3d(0.0503404, -0.0640768, -0.0202428)
                                                    Node {
                                                        id: joint_309
                                                        objectName: "joint_309"
                                                        position: Qt.vector3d(0.0489989, -0.064618, -0.0203634)
                                                        Node {
                                                            id: joint_324
                                                            objectName: "joint_324"
                                                            position: Qt.vector3d(0.0475234, -0.0658349, -0.0206475)
                                                            Node {
                                                                id: joint_339
                                                                objectName: "joint_339"
                                                                position: Qt.vector3d(0.0454974, -0.0675391, -0.0210501)
                                                                Node {
                                                                    id: joint_354
                                                                    objectName: "joint_354"
                                                                    position: Qt.vector3d(0.0425045, -0.069543, -0.0215259)
                                                                    Node {
                                                                        id: joint_369
                                                                        objectName: "joint_369"
                                                                        position: Qt.vector3d(0.0381283, -0.0716581, -0.0220301)
                                                                        Node {
                                                                            id: joint_384
                                                                            objectName: "joint_384"
                                                                            position: Qt.vector3d(0.0319522, -0.0736968, -0.0225173)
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
                                    id: joint_235
                                    objectName: "joint_235"
                                    position: Qt.vector3d(0.156243, 0.0344417, -0.0954971)
                                    Node {
                                        id: joint_250
                                        objectName: "joint_250"
                                        position: Qt.vector3d(0.0502674, -0.068616, -0.0371523)
                                        Node {
                                            id: joint_265
                                            objectName: "joint_265"
                                            position: Qt.vector3d(0.0472733, -0.066611, -0.0366821)
                                            Node {
                                                id: joint_280
                                                objectName: "joint_280"
                                                position: Qt.vector3d(0.0452504, -0.0655539, -0.0364208)
                                                Node {
                                                    id: joint_295
                                                    objectName: "joint_295"
                                                    position: Qt.vector3d(0.0438362, -0.0653008, -0.0363372)
                                                    Node {
                                                        id: joint_310
                                                        objectName: "joint_310"
                                                        position: Qt.vector3d(0.042668, -0.0657078, -0.0364003)
                                                        Node {
                                                            id: joint_325
                                                            objectName: "joint_325"
                                                            position: Qt.vector3d(0.0413831, -0.0666309, -0.0365791)
                                                            Node {
                                                                id: joint_340
                                                                objectName: "joint_340"
                                                                position: Qt.vector3d(0.0396189, -0.0679264, -0.0368422)
                                                                Node {
                                                                    id: joint_355
                                                                    objectName: "joint_355"
                                                                    position: Qt.vector3d(0.0370127, -0.0694502, -0.0371588)
                                                                    Node {
                                                                        id: joint_370
                                                                        objectName: "joint_370"
                                                                        position: Qt.vector3d(0.033202, -0.0710585, -0.0374977)
                                                                        Node {
                                                                            id: joint_385
                                                                            objectName: "joint_385"
                                                                            position: Qt.vector3d(0.0278239, -0.0726076, -0.0378277)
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
                                    id: joint_236
                                    objectName: "joint_236"
                                    position: Qt.vector3d(0.106044, 0.0453961, -0.138129)
                                    Node {
                                        id: joint_251
                                        objectName: "joint_251"
                                        position: Qt.vector3d(0.0341173, -0.0711381, -0.0497342)
                                        Node {
                                            id: joint_266
                                            objectName: "joint_266"
                                            position: Qt.vector3d(0.0320851, -0.0702095, -0.049521)
                                            Node {
                                                id: joint_281
                                                objectName: "joint_281"
                                                position: Qt.vector3d(0.0307122, -0.0697193, -0.0494001)
                                                Node {
                                                    id: joint_296
                                                    objectName: "joint_296"
                                                    position: Qt.vector3d(0.0297523, -0.0696008, -0.0493579)
                                                    Node {
                                                        id: joint_311
                                                        objectName: "joint_311"
                                                        position: Qt.vector3d(0.0289595, -0.0697874, -0.0493807)
                                                        Node {
                                                            id: joint_326
                                                            objectName: "joint_326"
                                                            position: Qt.vector3d(0.0280874, -0.0702128, -0.049455)
                                                            Node {
                                                                id: joint_341
                                                                objectName: "joint_341"
                                                                position: Qt.vector3d(0.02689, -0.0708103, -0.049567)
                                                                Node {
                                                                    id: joint_356
                                                                    objectName: "joint_356"
                                                                    position: Qt.vector3d(0.0251211, -0.0715132, -0.0497032)
                                                                    Node {
                                                                        id: joint_371
                                                                        objectName: "joint_371"
                                                                        position: Qt.vector3d(0.0225347, -0.072255, -0.0498496)
                                                                        Node {
                                                                            id: joint_386
                                                                            objectName: "joint_386"
                                                                            position: Qt.vector3d(0.0188846, -0.0729694, -0.049993)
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
                                    id: joint_237
                                    objectName: "joint_237"
                                    position: Qt.vector3d(0.0375085, 0.0527601, -0.161333)
                                    Node {
                                        id: joint_252
                                        objectName: "joint_252"
                                        position: Qt.vector3d(0.012068, -0.0733892, -0.0566967)
                                        Node {
                                            id: joint_267
                                            objectName: "joint_267"
                                            position: Qt.vector3d(0.0113492, -0.0732726, -0.0566702)
                                            Node {
                                                id: joint_282
                                                objectName: "joint_282"
                                                position: Qt.vector3d(0.0108635, -0.0732111, -0.056655)
                                                Node {
                                                    id: joint_297
                                                    objectName: "joint_297"
                                                    position: Qt.vector3d(0.010524, -0.0731963, -0.0566495)
                                                    Node {
                                                        id: joint_312
                                                        objectName: "joint_312"
                                                        position: Qt.vector3d(0.0102436, -0.0732194, -0.0566521)
                                                        Node {
                                                            id: joint_327
                                                            objectName: "joint_327"
                                                            position: Qt.vector3d(0.00993508, -0.0732727, -0.056661)
                                                            Node {
                                                                id: joint_342
                                                                objectName: "joint_342"
                                                                position: Qt.vector3d(0.00951154, -0.0733476, -0.0566745)
                                                                Node {
                                                                    id: joint_357
                                                                    objectName: "joint_357"
                                                                    position: Qt.vector3d(0.00888587, -0.0734355, -0.056691)
                                                                    Node {
                                                                        id: joint_372
                                                                        objectName: "joint_372"
                                                                        position: Qt.vector3d(0.00797098, -0.0735286, -0.0567088)
                                                                        Node {
                                                                            id: joint_387
                                                                            objectName: "joint_387"
                                                                            position: Qt.vector3d(0.00667983, -0.0736179, -0.0567263)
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
                                    id: joint_238
                                    objectName: "joint_238"
                                    position: Qt.vector3d(-0.037512, 0.0527601, -0.161332)
                                    Node {
                                        id: joint_253
                                        objectName: "joint_253"
                                        position: Qt.vector3d(-0.012068, -0.0733892, -0.0566967)
                                        Node {
                                            id: joint_268
                                            objectName: "joint_268"
                                            position: Qt.vector3d(-0.0113492, -0.0732726, -0.0566702)
                                            Node {
                                                id: joint_283
                                                objectName: "joint_283"
                                                position: Qt.vector3d(-0.0108636, -0.0732111, -0.056655)
                                                Node {
                                                    id: joint_298
                                                    objectName: "joint_298"
                                                    position: Qt.vector3d(-0.010524, -0.0731963, -0.0566495)
                                                    Node {
                                                        id: joint_313
                                                        objectName: "joint_313"
                                                        position: Qt.vector3d(-0.0102436, -0.0732194, -0.0566521)
                                                        Node {
                                                            id: joint_328
                                                            objectName: "joint_328"
                                                            position: Qt.vector3d(-0.00993509, -0.0732727, -0.056661)
                                                            Node {
                                                                id: joint_343
                                                                objectName: "joint_343"
                                                                position: Qt.vector3d(-0.00951153, -0.0733476, -0.0566744)
                                                                Node {
                                                                    id: joint_358
                                                                    objectName: "joint_358"
                                                                    position: Qt.vector3d(-0.00888586, -0.0734355, -0.056691)
                                                                    Node {
                                                                        id: joint_373
                                                                        objectName: "joint_373"
                                                                        position: Qt.vector3d(-0.00797099, -0.0735286, -0.0567088)
                                                                        Node {
                                                                            id: joint_388
                                                                            objectName: "joint_388"
                                                                            position: Qt.vector3d(-0.00667988, -0.0736179, -0.0567264)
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
                                    id: joint_239
                                    objectName: "joint_239"
                                    position: Qt.vector3d(-0.106046, 0.0453961, -0.138128)
                                    Node {
                                        id: joint_254
                                        objectName: "joint_254"
                                        position: Qt.vector3d(-0.0341173, -0.0711382, -0.0497341)
                                        Node {
                                            id: joint_269
                                            objectName: "joint_269"
                                            position: Qt.vector3d(-0.0320852, -0.0702095, -0.0495209)
                                            Node {
                                                id: joint_284
                                                objectName: "joint_284"
                                                position: Qt.vector3d(-0.0307122, -0.0697193, -0.0494001)
                                                Node {
                                                    id: joint_299
                                                    objectName: "joint_299"
                                                    position: Qt.vector3d(-0.0297524, -0.0696008, -0.0493579)
                                                    Node {
                                                        id: joint_314
                                                        objectName: "joint_314"
                                                        position: Qt.vector3d(-0.0289595, -0.0697874, -0.0493807)
                                                        Node {
                                                            id: joint_329
                                                            objectName: "joint_329"
                                                            position: Qt.vector3d(-0.0280874, -0.0702129, -0.049455)
                                                            Node {
                                                                id: joint_344
                                                                objectName: "joint_344"
                                                                position: Qt.vector3d(-0.02689, -0.0708102, -0.049567)
                                                                Node {
                                                                    id: joint_359
                                                                    objectName: "joint_359"
                                                                    position: Qt.vector3d(-0.0251211, -0.0715133, -0.0497031)
                                                                    Node {
                                                                        id: joint_374
                                                                        objectName: "joint_374"
                                                                        position: Qt.vector3d(-0.0225347, -0.0722551, -0.0498496)
                                                                        Node {
                                                                            id: joint_389
                                                                            objectName: "joint_389"
                                                                            position: Qt.vector3d(-0.0188846, -0.0729693, -0.049993)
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
                                    id: joint_240
                                    objectName: "joint_240"
                                    position: Qt.vector3d(-0.156244, 0.0344414, -0.0954962)
                                    Node {
                                        id: joint_255
                                        objectName: "joint_255"
                                        position: Qt.vector3d(-0.0502674, -0.0686158, -0.0371523)
                                        Node {
                                            id: joint_270
                                            objectName: "joint_270"
                                            position: Qt.vector3d(-0.0472733, -0.0666112, -0.0366821)
                                            Node {
                                                id: joint_285
                                                objectName: "joint_285"
                                                position: Qt.vector3d(-0.0452505, -0.0655539, -0.0364207)
                                                Node {
                                                    id: joint_300
                                                    objectName: "joint_300"
                                                    position: Qt.vector3d(-0.0438363, -0.0653009, -0.0363372)
                                                    Node {
                                                        id: joint_315
                                                        objectName: "joint_315"
                                                        position: Qt.vector3d(-0.042668, -0.0657078, -0.0364003)
                                                        Node {
                                                            id: joint_330
                                                            objectName: "joint_330"
                                                            position: Qt.vector3d(-0.0413831, -0.0666309, -0.0365791)
                                                            Node {
                                                                id: joint_345
                                                                objectName: "joint_345"
                                                                position: Qt.vector3d(-0.0396189, -0.0679263, -0.0368422)
                                                                Node {
                                                                    id: joint_360
                                                                    objectName: "joint_360"
                                                                    position: Qt.vector3d(-0.0370127, -0.0694502, -0.0371588)
                                                                    Node {
                                                                        id: joint_375
                                                                        objectName: "joint_375"
                                                                        position: Qt.vector3d(-0.033202, -0.0710585, -0.0374977)
                                                                        Node {
                                                                            id: joint_390
                                                                            objectName: "joint_390"
                                                                            position: Qt.vector3d(-0.027824, -0.0726076, -0.0378277)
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
                                    id: joint_241
                                    objectName: "joint_241"
                                    position: Qt.vector3d(-0.179426, 0.025136, -0.0404893)
                                    Node {
                                        id: joint_256
                                        objectName: "joint_256"
                                        position: Qt.vector3d(-0.0577258, -0.0683865, -0.0213131)
                                        Node {
                                            id: joint_271
                                            objectName: "joint_271"
                                            position: Qt.vector3d(-0.0542875, -0.0657731, -0.0206725)
                                            Node {
                                                id: joint_286
                                                objectName: "joint_286"
                                                position: Qt.vector3d(-0.0519645, -0.0643992, -0.0203308)
                                                Node {
                                                    id: joint_301
                                                    objectName: "joint_301"
                                                    position: Qt.vector3d(-0.0503405, -0.0640768, -0.0202428)
                                                    Node {
                                                        id: joint_316
                                                        objectName: "joint_316"
                                                        position: Qt.vector3d(-0.0489989, -0.0646181, -0.0203634)
                                                        Node {
                                                            id: joint_331
                                                            objectName: "joint_331"
                                                            position: Qt.vector3d(-0.0475233, -0.0658349, -0.0206475)
                                                            Node {
                                                                id: joint_346
                                                                objectName: "joint_346"
                                                                position: Qt.vector3d(-0.0454973, -0.0675389, -0.0210501)
                                                                Node {
                                                                    id: joint_361
                                                                    objectName: "joint_361"
                                                                    position: Qt.vector3d(-0.0425045, -0.069543, -0.021526)
                                                                    Node {
                                                                        id: joint_376
                                                                        objectName: "joint_376"
                                                                        position: Qt.vector3d(-0.0381283, -0.0716581, -0.0220301)
                                                                        Node {
                                                                            id: joint_391
                                                                            objectName: "joint_391"
                                                                            position: Qt.vector3d(-0.0319524, -0.0736971, -0.0225173)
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
                                    id: joint_242
                                    objectName: "joint_242"
                                    position: Qt.vector3d(-0.171584, 0.0203145, 0.0254809)
                                    Node {
                                        id: joint_257
                                        objectName: "joint_257"
                                        position: Qt.vector3d(-0.055203, -0.0714734, -0.00845349)
                                        Node {
                                            id: joint_272
                                            objectName: "joint_272"
                                            position: Qt.vector3d(-0.0519149, -0.0690667, -0.00787883)
                                            Node {
                                                id: joint_287
                                                objectName: "joint_287"
                                                position: Qt.vector3d(-0.0496934, -0.0677993, -0.00756476)
                                                Node {
                                                    id: joint_302
                                                    objectName: "joint_302"
                                                    position: Qt.vector3d(-0.0481403, -0.0674982, -0.00747226)
                                                    Node {
                                                        id: joint_317
                                                        objectName: "joint_317"
                                                        position: Qt.vector3d(-0.0468574, -0.0679908, -0.0075623)
                                                        Node {
                                                            id: joint_332
                                                            objectName: "joint_332"
                                                            position: Qt.vector3d(-0.0454463, -0.0691041, -0.00779588)
                                                            Node {
                                                                id: joint_347
                                                                objectName: "joint_347"
                                                                position: Qt.vector3d(-0.0435089, -0.0706648, -0.00813395)
                                                                Node {
                                                                    id: joint_362
                                                                    objectName: "joint_362"
                                                                    position: Qt.vector3d(-0.0406469, -0.0725005, -0.00853751)
                                                                    Node {
                                                                        id: joint_377
                                                                        objectName: "joint_377"
                                                                        position: Qt.vector3d(-0.0364619, -0.0744378, -0.00896752)
                                                                        Node {
                                                                            id: joint_392
                                                                            objectName: "joint_392"
                                                                            position: Qt.vector3d(-0.0305559, -0.0763043, -0.00938498)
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
                                    id: joint_243
                                    objectName: "joint_243"
                                    position: Qt.vector3d(-0.134074, 0.0206086, 0.0857054)
                                    Node {
                                        id: joint_258
                                        objectName: "joint_258"
                                        position: Qt.vector3d(-0.0431349, -0.0770791, 0.00148391)
                                        Node {
                                            id: joint_273
                                            objectName: "joint_273"
                                            position: Qt.vector3d(-0.0405657, -0.0755979, 0.00182685)
                                            Node {
                                                id: joint_288
                                                objectName: "joint_288"
                                                position: Qt.vector3d(-0.0388299, -0.0748162, 0.00201972)
                                                Node {
                                                    id: joint_303
                                                    objectName: "joint_303"
                                                    position: Qt.vector3d(-0.0376163, -0.074628, 0.00208474)
                                                    Node {
                                                        id: joint_318
                                                        objectName: "joint_318"
                                                        position: Qt.vector3d(-0.0366138, -0.0749271, 0.00204418)
                                                        Node {
                                                            id: joint_333
                                                            objectName: "joint_333"
                                                            position: Qt.vector3d(-0.0355113, -0.0756069, 0.00192024)
                                                            Node {
                                                                id: joint_348
                                                                objectName: "joint_348"
                                                                position: Qt.vector3d(-0.0339973, -0.0765615, 0.00173523)
                                                                Node {
                                                                    id: joint_363
                                                                    objectName: "joint_363"
                                                                    position: Qt.vector3d(-0.031761, -0.0776844, 0.00151134)
                                                                    Node {
                                                                        id: joint_378
                                                                        objectName: "joint_378"
                                                                        position: Qt.vector3d(-0.0284909, -0.0788697, 0.00127082)
                                                                        Node {
                                                                            id: joint_393
                                                                            objectName: "joint_393"
                                                                            position: Qt.vector3d(-0.0238761, -0.0800107, 0.00103596)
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
                                    id: joint_244
                                    objectName: "joint_244"
                                    position: Qt.vector3d(-0.0733808, 0.0233083, 0.126818)
                                    Node {
                                        id: joint_259
                                        objectName: "joint_259"
                                        position: Qt.vector3d(-0.0236086, -0.082474, 0.00808922)
                                        Node {
                                            id: joint_274
                                            objectName: "joint_274"
                                            position: Qt.vector3d(-0.0222023, -0.0820285, 0.00819084)
                                            Node {
                                                id: joint_289
                                                objectName: "joint_289"
                                                position: Qt.vector3d(-0.0212523, -0.0817935, 0.00824875)
                                                Node {
                                                    id: joint_304
                                                    objectName: "joint_304"
                                                    position: Qt.vector3d(-0.0205881, -0.0817364, 0.00826943)
                                                    Node {
                                                        id: joint_319
                                                        objectName: "joint_319"
                                                        position: Qt.vector3d(-0.0200394, -0.0818258, 0.00825926)
                                                        Node {
                                                            id: joint_334
                                                            objectName: "joint_334"
                                                            position: Qt.vector3d(-0.019436, -0.0820295, 0.00822474)
                                                            Node {
                                                                id: joint_349
                                                                objectName: "joint_349"
                                                                position: Qt.vector3d(-0.0186074, -0.0823157, 0.00817231)
                                                                Node {
                                                                    id: joint_364
                                                                    objectName: "joint_364"
                                                                    position: Qt.vector3d(-0.0173834, -0.0826522, 0.00810836)
                                                                    Node {
                                                                        id: joint_379
                                                                        objectName: "joint_379"
                                                                        position: Qt.vector3d(-0.0155936, -0.0830075, 0.00803937)
                                                                        Node {
                                                                            id: joint_394
                                                                            objectName: "joint_394"
                                                                            position: Qt.vector3d(-0.0130678, -0.0833496, 0.00797181)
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
                id: joint_172
                objectName: "joint_172"
                position: Qt.vector3d(-0.210501, 0, -0.0155979)
                Node {
                    id: joint_173
                    objectName: "joint_173"
                    position: Qt.vector3d(0, 0.302785, 0)
                    Node {
                        id: joint_174
                        objectName: "joint_174"
                        position: Qt.vector3d(0.0208068, -0.210167, 0.139376)
                    }
                }
            }
            Node {
                id: joint_175
                objectName: "joint_175"
                position: Qt.vector3d(0.210501, 0, -0.0155979)
                Node {
                    id: joint_176
                    objectName: "joint_176"
                    position: Qt.vector3d(0, 0.302785, 0)
                    Node {
                        id: joint_177
                        objectName: "joint_177"
                        position: Qt.vector3d(-0.0208068, -0.210167, 0.139376)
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
            skin: skin608
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget487,
                happy_eyes_morphtarget488,
                focus_eyes_morphtarget489,
                talk_open_morphtarget,
                laugh_morphtarget,
                talk_wide_morphtarget,
                talk_round_morphtarget
            ]
        }
        Model {
            id: part_1
            objectName: "part_1"
            source: "meshes/part_1_mesh.mesh"
            skin: skin608
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget501,
                laugh_morphtarget502,
                talk_wide_morphtarget503,
                talk_round_morphtarget504
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin608
            materials: [
                part_2_material
            ]
            morphTargets: [
                morphTarget,
                morphTarget510,
                morphTarget511,
                morphTarget512,
                morphTarget513,
                morphTarget514,
                morphTarget515
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin608
            materials: [
                part_3_material
            ]
        }
        Model {
            id: blend_4
            objectName: "blend_4"
            source: "meshes/blend_4_mesh.mesh"
            skin: skin608
            materials: [
                blend_4_material
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin608
            materials: [
                part_5_material
            ]
            morphTargets: [
                blink_morphtarget528,
                happy_eyes_morphtarget529,
                focus_eyes_morphtarget530,
                talk_open_morphtarget531,
                laugh_morphtarget532,
                talk_wide_morphtarget533,
                talk_round_morphtarget534
            ]
        }
        Model {
            id: cutout_6
            objectName: "cutout_6"
            source: "meshes/cutout_6_mesh.mesh"
            skin: skin608
            materials: [
                cutout_6_material
            ]
            morphTargets: [
                blink_morphtarget539,
                happy_eyes_morphtarget540,
                focus_eyes_morphtarget541,
                talk_open_morphtarget542,
                laugh_morphtarget543,
                talk_wide_morphtarget544,
                talk_round_morphtarget545
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin608
            materials: [
                part_7_material
            ]
            morphTargets: [
                blink_morphtarget550,
                happy_eyes_morphtarget551,
                focus_eyes_morphtarget552,
                talk_open_morphtarget553,
                laugh_morphtarget554,
                talk_wide_morphtarget555,
                talk_round_morphtarget556
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin608
            materials: [
                part_8_material
            ]
            morphTargets: [
                blink_morphtarget561,
                happy_eyes_morphtarget562,
                focus_eyes_morphtarget563,
                talk_open_morphtarget564,
                laugh_morphtarget565,
                talk_wide_morphtarget566,
                talk_round_morphtarget567
            ]
        }
        Model {
            id: blend_9
            objectName: "blend_9"
            source: "meshes/blend_9_mesh.mesh"
            skin: skin608
            materials: [
                blend_9_material
            ]
            morphTargets: [
                blink_morphtarget572,
                happy_eyes_morphtarget573,
                focus_eyes_morphtarget574,
                talk_open_morphtarget575,
                laugh_morphtarget576,
                talk_wide_morphtarget577,
                talk_round_morphtarget578
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin608
            materials: [
                part_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin608
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin608
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin608
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin608
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin608
            materials: [
                part_16_material
            ]
        }
    }

    // Animations:
}
