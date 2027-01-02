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
    Texture { id: detail0Texture; source: "layers/detail_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

    readonly property var rigHairChains: [[joint_133, joint_135], [joint_145, joint_146]]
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
    property real avatarCenter: 1.577274
    property real avatarHeight: 3.514394
    property real avatarWidth: 1.920888

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData579: "maps/textureData579.png"
    property url textureData585: "maps/textureData585.png"
    property url textureData623: "maps/textureData623.png"
    property url textureData629: "maps/textureData629.png"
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
        source: node.textureData579
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData585
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData623
    }
    Texture {
        id: _4_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData629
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
        id: smile_morphtarget492
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget493
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget494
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
        id: blink_morphtarget499
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget500
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget501
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget502
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget503
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget504
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget505
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget506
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
        id: blink_morphtarget511
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget512
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget513
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget514
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget515
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget516
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget517
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget518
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
        id: blink_morphtarget523
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget524
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget525
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget526
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget527
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget528
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget529
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget530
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
        id: blink_morphtarget543
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget544
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget545
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget546
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget547
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget548
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget549
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget550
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
        id: blink_morphtarget555
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget556
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget557
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget558
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget559
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget560
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget561
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget562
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
        id: blink_morphtarget567
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget568
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget569
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget570
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget571
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget572
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget573
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget574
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
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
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
        id: blink_morphtarget475
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_12_material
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
        id: part_13_material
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
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        sphereTexture: sphere1Texture
        sphereMode: 1.0
        sphereStrength: 0.600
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
        id: part_16_material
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
        id: part_17_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        sphereTexture: sphere1Texture
        sphereMode: 1.0
        sphereStrength: 0.600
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
        id: part_18_material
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
    PrincipledMaterial {
        id: blend_19_material
        objectName: "blend_19"
        baseColorMap: _2_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_20_material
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
        id: happy_eyes_morphtarget476
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget477
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_21_material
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
        id: talk_open_morphtarget478
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget479
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_22_material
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
        id: part_23_material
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
        id: skin638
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
            joint_042,
            joint_043,
            clavicle_l,
            joint_045,
            upper_arm_l,
            joint_047,
            joint_048,
            joint_049,
            joint_050,
            forearm_l,
            joint_052,
            joint_053,
            joint_054,
            joint_055,
            wrist_l,
            joint_057,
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
            joint_073,
            joint_074,
            elbow_helper_l,
            shoulder_helper_l,
            joint_077,
            clavicle_r,
            joint_079,
            upper_arm_r,
            joint_081,
            joint_082,
            joint_083,
            joint_084,
            forearm_r,
            joint_086,
            joint_087,
            joint_088,
            joint_089,
            wrist_r,
            joint_091,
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
            joint_107,
            joint_108,
            elbow_helper_r,
            shoulder_helper_r,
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
            thigh_r,
            knee_r,
            ankle_r,
            joint_320,
            thigh_l,
            knee_l,
            ankle_l,
            joint_324,
            ankle_helper_l,
            joint_326,
            knee_helper_l,
            ankle_helper_r,
            joint_329,
            knee_helper_r,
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
            joint_443,
            joint_444,
            joint_445,
            joint_446,
            joint_447,
            joint_448,
            joint_449,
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
            joint_463,
            joint_464,
            joint_465,
            joint_466
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.60843, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.63942, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.86452, 0, 0, 1, 0.0740534, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.88719, 0, 0, 1, -0.00156429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.89687, 0, 0, 1, -0.000905357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.0665, 0, 0, 1, -0.0214607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.24013, 0, 0, 1, -0.0359732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.61847, 0, 0, 1, 0.0840179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.74035, 0, 0, 1, 0.073675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -3.21974, 0, 0, 1, -0.0302929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07151e-06, 0, 1, 0, -3.21955, 0, 0, 1, -0.154499, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0480187, 0, 1, 0, -2.85438, 0, 0, 1, 0.0140856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0619188, 0, 1, 0, -2.85429, 0, 0, 1, -0.0500308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0480187, 0, 1, 0, -2.85438, 0, 0, 1, 0.0140856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0619191, 0, 1, 0, -2.85429, 0, 0, 1, -0.0500309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.78811, 0, 0, 1, 0.0200679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.78811, 0, 0, 1, 0.0200679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192175, 0, 1, 0, -1.04753, 0, 0, 1, -0.013875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226354, 0, 1, 0, -0.257856, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200773, 0, 1, 0, -0.0527075, 0, 0, 1, -0.144029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.78811, 0, 0, 1, 0.0200679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.78811, 0, 0, 1, 0.0200679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192175, 0, 1, 0, -1.04753, 0, 0, 1, -0.0138768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226354, 0, 1, 0, -0.257856, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200773, 0, 1, 0, -0.0527075, 0, 0, 1, -0.144029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159632, 0, 1, 0, -1.84679, 0, 0, 1, 0.174107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167886, 0, 1, 0, -1.71409, 0, 0, 1, 0.185914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159629, 0, 1, 0, -1.84679, 0, 0, 1, 0.174107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167887, 0, 1, 0, -1.71408, 0, 0, 1, 0.185914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101493, 0, 1, 0, -1.9685, 0, 0, 1, 0.178138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0900437, 0, 1, 0, -1.91281, 0, 0, 1, 0.22687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0785946, 0, 1, 0, -1.85711, 0, 0, 1, 0.275602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0671177, 0, 1, 0, -1.80096, 0, 0, 1, 0.322058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0556407, 0, 1, 0, -1.7448, 0, 0, 1, 0.368514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101493, 0, 1, 0, -1.9685, 0, 0, 1, 0.178138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0900437, 0, 1, 0, -1.91281, 0, 0, 1, 0.22687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0785946, 0, 1, 0, -1.85711, 0, 0, 1, 0.275602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0671177, 0, 1, 0, -1.80096, 0, 0, 1, 0.322058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0556408, 0, 1, 0, -1.7448, 0, 0, 1, 0.368514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00578214, 0, 1, 0, -2.12396, 0, 0, 1, 0.138952, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122895, 0, 1, 0, -2.11148, 0, 0, 1, 0.142018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0336929, 0, 1, 0, -2.56529, 0, 0, 1, 0.0847304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0336929, 0, 1, 0, -2.56529, 0, 0, 1, 0.0847304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188229, 0, 1, 0, -2.52511, 0, 0, 1, 0.0811857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188229, 0, 1, 0, -2.52511, 0, 0, 1, 0.0811857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.384804, 0, 1, 0, -2.3642, 0, 0, 1, 0.0981076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.293069, 0, 1, 0, -2.43929, 0, 0, 1, 0.0902107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.358594, 0, 1, 0, -2.38565, 0, 0, 1, 0.0958513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.424119, 0, 1, 0, -2.33202, 0, 0, 1, 0.101492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.515854, 0, 1, 0, -2.25692, 0, 0, 1, 0.0991375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.695219, 0, 1, 0, -2.11008, 0, 0, 1, 0.0951346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.611515, 0, 1, 0, -2.17861, 0, 0, 1, 0.0970026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.671303, 0, 1, 0, -2.12966, 0, 0, 1, 0.0956684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.731092, 0, 1, 0, -2.08071, 0, 0, 1, 0.0943341, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814795, 0, 1, 0, -2.01219, 0, 0, 1, 0.0924661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.852353, 0, 1, 0, -1.9459, 0, 0, 1, 0.0924661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.824585, 0, 1, 0, -1.99349, 0, 0, 1, 0.0661732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.860106, 0, 1, 0, -1.94371, 0, 0, 1, 0.0253464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.881973, 0, 1, 0, -1.9138, 0, 0, 1, 0.00840956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.924688, 0, 1, 0, -1.93921, 0, 0, 1, 0.0567357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.96628, 0, 1, 0, -1.9004, 0, 0, 1, 0.0590992, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.994749, 0, 1, 0, -1.87906, 0, 0, 1, 0.0605652, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.928302, 0, 1, 0, -1.93984, 0, 0, 1, 0.0845696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.968889, 0, 1, 0, -1.90097, 0, 0, 1, 0.0867321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00605, 0, 1, 0, -1.87698, 0, 0, 1, 0.0881518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.918443, 0, 1, 0, -1.94082, 0, 0, 1, 0.11315, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.958578, 0, 1, 0, -1.90115, 0, 0, 1, 0.112936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.993421, 0, 1, 0, -1.87996, 0, 0, 1, 0.113353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.900996, 0, 1, 0, -1.93614, 0, 0, 1, 0.13668, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.935124, 0, 1, 0, -1.90212, 0, 0, 1, 0.135903, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.954896, 0, 1, 0, -1.88736, 0, 0, 1, 0.136061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814796, 0, 1, 0, -2.01219, 0, 0, 1, 0.0924679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.51585, 0, 1, 0, -2.25692, 0, 0, 1, 0.0991375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.515854, 0, 1, 0, -2.25692, 0, 0, 1, 0.0991375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18823, 0, 1, 0, -2.52511, 0, 0, 1, 0.0811839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0336929, 0, 1, 0, -2.56529, 0, 0, 1, 0.0847304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0336929, 0, 1, 0, -2.56529, 0, 0, 1, 0.0847304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188229, 0, 1, 0, -2.52511, 0, 0, 1, 0.0811839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188229, 0, 1, 0, -2.52511, 0, 0, 1, 0.0811839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.384804, 0, 1, 0, -2.3642, 0, 0, 1, 0.0981068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.293069, 0, 1, 0, -2.43929, 0, 0, 1, 0.0902095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.358594, 0, 1, 0, -2.38565, 0, 0, 1, 0.0958505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.424119, 0, 1, 0, -2.33202, 0, 0, 1, 0.101491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.25692, 0, 0, 1, 0.0991375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695219, 0, 1, 0, -2.11008, 0, 0, 1, 0.0951336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.611515, 0, 1, 0, -2.17861, 0, 0, 1, 0.0970021, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.671304, 0, 1, 0, -2.12966, 0, 0, 1, 0.0956674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.731092, 0, 1, 0, -2.08071, 0, 0, 1, 0.0943328, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814796, 0, 1, 0, -2.01219, 0, 0, 1, 0.0924643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.852355, 0, 1, 0, -1.9459, 0, 0, 1, 0.0924643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.824585, 0, 1, 0, -1.99349, 0, 0, 1, 0.0661714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.860106, 0, 1, 0, -1.94371, 0, 0, 1, 0.0253429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.881973, 0, 1, 0, -1.9138, 0, 0, 1, 0.00840775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.924688, 0, 1, 0, -1.93921, 0, 0, 1, 0.0567339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.96628, 0, 1, 0, -1.9004, 0, 0, 1, 0.0590974, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.994749, 0, 1, 0, -1.87906, 0, 0, 1, 0.0605634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.928304, 0, 1, 0, -1.93984, 0, 0, 1, 0.0845678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.968889, 0, 1, 0, -1.90097, 0, 0, 1, 0.0867304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00605, 0, 1, 0, -1.87698, 0, 0, 1, 0.0881482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.918443, 0, 1, 0, -1.94082, 0, 0, 1, 0.113148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.958578, 0, 1, 0, -1.90115, 0, 0, 1, 0.112933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.993423, 0, 1, 0, -1.87996, 0, 0, 1, 0.113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.900996, 0, 1, 0, -1.93614, 0, 0, 1, 0.136677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.935124, 0, 1, 0, -1.90212, 0, 0, 1, 0.1359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.954899, 0, 1, 0, -1.88736, 0, 0, 1, 0.136058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814796, 0, 1, 0, -2.01219, 0, 0, 1, 0.0924643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.25692, 0, 0, 1, 0.0991375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.25692, 0, 0, 1, 0.0991357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188229, 0, 1, 0, -2.52511, 0, 0, 1, 0.0811839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0868857, 0, 1, 0, -2.53004, 0, 0, 1, -0.0270107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108056, 0, 1, 0, -2.63125, 0, 0, 1, 0.0891429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108057, 0, 1, 0, -2.63125, 0, 0, 1, 0.089143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -2.63116, 0, 0, 1, 0.156615, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0185725, 0, 1, 0, -2.74427, 0, 0, 1, -0.0658553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0185721, 0, 1, 0, -2.74427, 0, 0, 1, -0.0658553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.14286e-06, 0, 1, 0, -2.74567, 0, 0, 1, -0.0717322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.125741, 0, 1, 0, -2.88079, 0, 0, 1, -0.030601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.125741, 0, 1, 0, -2.88079, 0, 0, 1, -0.0306009, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0802807, 0, 1, 0, -2.88061, 0, 0, 1, -0.0652839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0802798, 0, 1, 0, -2.88061, 0, 0, 1, -0.0652841, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0337079, 0, 1, 0, -2.86426, 0, 0, 1, -0.0724091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0337071, 0, 1, 0, -2.86426, 0, 0, 1, -0.0724088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.14286e-07, 0, 1, 0, -2.74175, 0, 0, 1, -0.0557582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.14286e-07, 0, 1, 0, -2.75001, 0, 0, 1, -0.056866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.89286e-07, 0, 1, 0, -2.83186, 0, 0, 1, 0.274483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0224639, 0, 1, 0, -2.76972, 0, 0, 1, 0.337392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.027165, 0, 1, 0, -2.67855, 0, 0, 1, 0.428758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0318672, 0, 1, 0, -2.58737, 0, 0, 1, 0.520124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0224648, 0, 1, 0, -2.76972, 0, 0, 1, 0.337392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0271659, 0, 1, 0, -2.67855, 0, 0, 1, 0.428758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0318678, 0, 1, 0, -2.58737, 0, 0, 1, 0.520124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127096, 0, 1, 0, -2.99743, 0, 0, 1, -0.0281363, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151205, 0, 1, 0, -2.87108, 0, 0, 1, 0.0104611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161896, 0, 1, 0, -2.75311, 0, 0, 1, 0.0726021, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194109, 0, 1, 0, -2.69107, 0, 0, 1, 0.180098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15962, 0, 1, 0, -2.86599, 0, 0, 1, 0.0681505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165026, 0, 1, 0, -2.79083, 0, 0, 1, 0.130076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128029, 0, 1, 0, -2.88573, 0, 0, 1, -0.0579423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140909, 0, 1, 0, -2.78911, 0, 0, 1, -0.0283404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139525, 0, 1, 0, -2.71071, 0, 0, 1, 0.0347394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0446362, 0, 1, 0, -3.08368, 0, 0, 1, -0.0257464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0568439, 0, 1, 0, -3.12383, 0, 0, 1, -0.0102044, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0402847, 0, 1, 0, -3.13942, 0, 0, 1, 0.0492289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133528, 0, 1, 0, -3.0187, 0, 0, 1, 0.0376652, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175161, 0, 1, 0, -2.94135, 0, 0, 1, 0.0793155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186944, 0, 1, 0, -2.84824, 0, 0, 1, 0.100246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111606, 0, 1, 0, -3.01326, 0, 0, 1, -0.0204694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147071, 0, 1, 0, -2.93743, 0, 0, 1, -0.016307, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126715, 0, 1, 0, -2.86498, 0, 0, 1, -0.0549055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149716, 0, 1, 0, -2.86908, 0, 0, 1, -0.0211654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169574, 0, 1, 0, -2.86504, 0, 0, 1, 0.0186225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149994, 0, 1, 0, -2.98905, 0, 0, 1, 0.0407766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179009, 0, 1, 0, -2.90863, 0, 0, 1, 0.0610672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0656956, 0, 1, 0, -3.0092, 0, 0, 1, -0.0786336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0856209, 0, 1, 0, -2.93555, 0, 0, 1, -0.0892035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0897788, 0, 1, 0, -2.89413, 0, 0, 1, -0.089495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110061, 0, 1, 0, -2.93234, 0, 0, 1, -0.0639625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109524, 0, 1, 0, -2.88288, 0, 0, 1, -0.0651623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0742075, 0, 1, 0, -2.93655, 0, 0, 1, -0.104093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0782431, 0, 1, 0, -2.89794, 0, 0, 1, -0.105531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0112152, 0, 1, 0, -3.02648, 0, 0, 1, -0.083963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0503776, 0, 1, 0, -2.92665, 0, 0, 1, -0.103095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0278838, 0, 1, 0, -2.86705, 0, 0, 1, -0.100809, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0190948, 0, 1, 0, -2.92973, 0, 0, 1, -0.118928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00318527, 0, 1, 0, -2.89721, 0, 0, 1, -0.118183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0379928, 0, 1, 0, -2.93379, 0, 0, 1, -0.113905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.045614, 0, 1, 0, -2.89933, 0, 0, 1, -0.114603, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128113, 0, 1, 0, -2.87511, 0, 0, 1, 0.0053643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118499, 0, 1, 0, -2.79508, 0, 0, 1, 0.00746621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0989614, 0, 1, 0, -2.72179, 0, 0, 1, -0.00763889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0929658, 0, 1, 0, -2.76113, 0, 0, 1, -0.033165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130797, 0, 1, 0, -2.87467, 0, 0, 1, 0.00470216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1185, 0, 1, 0, -2.79507, 0, 0, 1, 0.00746618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0955932, 0, 1, 0, -2.71946, 0, 0, 1, -0.00476888, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111788, 0, 1, 0, -2.75687, 0, 0, 1, -0.0238985, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115521, 0, 1, 0, -2.74722, 0, 0, 1, 0.0422854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226354, 0, 1, 0, 0, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226354, 0, 1, 0, -0.257856, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200773, 0, 1, 0, -0.0527074, 0, 0, 1, -0.144029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226354, 0, 1, 0, 0, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226354, 0, 1, 0, -0.257856, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200773, 0, 1, 0, -0.0527074, 0, 0, 1, -0.144029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.34625, 0, 0, 1, 0.0364195, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0853276, 0, 1, 0, -2.42557, 0, 0, 1, -0.0441095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112184, 0, 1, 0, -2.42394, 0, 0, 1, -0.158493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115401, 0, 1, 0, -2.2913, 0, 0, 1, -0.160294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0888048, 0, 1, 0, -2.28125, 0, 0, 1, -0.0309747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115822, 0, 1, 0, -2.29129, 0, 0, 1, -0.159405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0853276, 0, 1, 0, -2.42557, 0, 0, 1, -0.0441095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112184, 0, 1, 0, -2.42394, 0, 0, 1, -0.158493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115401, 0, 1, 0, -2.2913, 0, 0, 1, -0.160294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0888048, 0, 1, 0, -2.28125, 0, 0, 1, -0.0309747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115822, 0, 1, 0, -2.29129, 0, 0, 1, -0.159405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0418034, 0, 1, 0, -2.8821, 0, 0, 1, -0.114254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0240206, 0, 1, 0, -2.83615, 0, 0, 1, -0.112627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01114, 0, 1, 0, -2.88095, 0, 0, 1, -0.118556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0482623, 0, 1, 0, -2.83759, 0, 0, 1, -0.120293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0460672, 0, 1, 0, -2.84062, 0, 0, 1, -0.108475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0916163, 0, 1, 0, -2.75778, 0, 0, 1, -0.107286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0812154, 0, 1, 0, -2.87863, 0, 0, 1, -0.104812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.066809, 0, 1, 0, -2.82715, 0, 0, 1, -0.101458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11204, 0, 1, 0, -2.85815, 0, 0, 1, -0.0645624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111045, 0, 1, 0, -2.7922, 0, 0, 1, -0.061763, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0898899, 0, 1, 0, -2.87595, 0, 0, 1, -0.0893493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0779981, 0, 1, 0, -2.81818, 0, 0, 1, -0.0886691, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158021, 0, 1, 0, -2.83491, 0, 0, 1, -0.0187362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143135, 0, 1, 0, -2.82876, 0, 0, 1, -0.0519811, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140217, 0, 1, 0, -2.6964, 0, 0, 1, 0.000136867, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143446, 0, 1, 0, -2.56698, 0, 0, 1, -0.143986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0929651, 0, 1, 0, -2.52608, 0, 0, 1, -0.138525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181884, 0, 1, 0, -2.63649, 0, 0, 1, 0.140428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102838, 0, 1, 0, -2.57734, 0, 0, 1, -0.124474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178254, 0, 1, 0, -2.83347, 0, 0, 1, 0.0197251, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139448, 0, 1, 0, -2.67216, 0, 0, 1, -0.00230767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17074, 0, 1, 0, -2.77654, 0, 0, 1, 0.0907901, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149711, 0, 1, 0, -2.65303, 0, 0, 1, -0.0453791, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136281, 0, 1, 0, -2.58845, 0, 0, 1, -0.0762782, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134863, 0, 1, 0, -2.73157, 0, 0, 1, -0.00589456, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107046, 0, 1, 0, -2.68165, 0, 0, 1, 0.00134865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116073, 0, 1, 0, -2.69446, 0, 0, 1, 0.01592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129683, 0, 1, 0, -2.72159, 0, 0, 1, 0.0460654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154202, 0, 1, 0, -2.6016, 0, 0, 1, 0.0265357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167919, 0, 1, 0, -2.55482, 0, 0, 1, -0.00364108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111165, 0, 1, 0, -2.72569, 0, 0, 1, -0.0243299, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153283, 0, 1, 0, -2.59133, 0, 0, 1, 0.0343578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158556, 0, 1, 0, -2.54164, 0, 0, 1, -0.00129174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0664543, 0, 1, 0, -3.12614, 0, 0, 1, 0.0117412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0872025, 0, 1, 0, -3.09525, 0, 0, 1, -0.119165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0114041, 0, 1, 0, -2.97438, 0, 0, 1, -0.0680555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0612678, 0, 1, 0, -2.80064, 0, 0, 1, 0.199597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0843084, 0, 1, 0, -2.71272, 0, 0, 1, 0.245574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0988018, 0, 1, 0, -2.63637, 0, 0, 1, 0.294599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106265, 0, 1, 0, -2.5972, 0, 0, 1, 0.320853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115069, 0, 1, 0, -2.55924, 0, 0, 1, 0.349216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12572, 0, 1, 0, -2.52243, 0, 0, 1, 0.379747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138408, 0, 1, 0, -2.48655, 0, 0, 1, 0.41222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15301, 0, 1, 0, -2.45122, 0, 0, 1, 0.446124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16909, 0, 1, 0, -2.41591, 0, 0, 1, 0.480664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.185896, 0, 1, 0, -2.37991, 0, 0, 1, 0.514764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202364, 0, 1, 0, -2.34235, 0, 0, 1, 0.547059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.217114, 0, 1, 0, -2.30223, 0, 0, 1, 0.575905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228454, 0, 1, 0, -2.25835, 0, 0, 1, 0.59937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234376, 0, 1, 0, -2.20938, 0, 0, 1, 0.615242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.23256, 0, 1, 0, -2.1538, 0, 0, 1, 0.621022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220371, 0, 1, 0, -2.08996, 0, 0, 1, 0.613928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194858, 0, 1, 0, -2.01603, 0, 0, 1, 0.590894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152761, 0, 1, 0, -1.93003, 0, 0, 1, 0.54857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0612678, 0, 1, 0, -2.80064, 0, 0, 1, 0.199597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0843084, 0, 1, 0, -2.71272, 0, 0, 1, 0.245574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0988018, 0, 1, 0, -2.63637, 0, 0, 1, 0.294599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106265, 0, 1, 0, -2.5972, 0, 0, 1, 0.320853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115069, 0, 1, 0, -2.55924, 0, 0, 1, 0.349216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12572, 0, 1, 0, -2.52243, 0, 0, 1, 0.379747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138408, 0, 1, 0, -2.48655, 0, 0, 1, 0.41222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15301, 0, 1, 0, -2.45122, 0, 0, 1, 0.446124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16909, 0, 1, 0, -2.41591, 0, 0, 1, 0.480664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.185896, 0, 1, 0, -2.37991, 0, 0, 1, 0.514764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202364, 0, 1, 0, -2.34235, 0, 0, 1, 0.547059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217114, 0, 1, 0, -2.30223, 0, 0, 1, 0.575905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228454, 0, 1, 0, -2.25835, 0, 0, 1, 0.59937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234376, 0, 1, 0, -2.20938, 0, 0, 1, 0.615242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.23256, 0, 1, 0, -2.1538, 0, 0, 1, 0.621022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220371, 0, 1, 0, -2.08996, 0, 0, 1, 0.613928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194858, 0, 1, 0, -2.01603, 0, 0, 1, 0.590894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152761, 0, 1, 0, -1.93003, 0, 0, 1, 0.54857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29001, 0, 1, 0, -2.42869, 0, 0, 1, 0.192269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.304859, 0, 1, 0, -2.3829, 0, 0, 1, 0.198975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.32142, 0, 1, 0, -2.33876, 0, 0, 1, 0.210856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.339367, 0, 1, 0, -2.29595, 0, 0, 1, 0.226925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.358405, 0, 1, 0, -2.25418, 0, 0, 1, 0.246294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378273, 0, 1, 0, -2.21321, 0, 0, 1, 0.268167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.398738, 0, 1, 0, -2.17281, 0, 0, 1, 0.291845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.419599, 0, 1, 0, -2.13279, 0, 0, 1, 0.316722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.440689, 0, 1, 0, -2.09299, 0, 0, 1, 0.342289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46187, 0, 1, 0, -2.05328, 0, 0, 1, 0.368131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.483035, 0, 1, 0, -2.01355, 0, 0, 1, 0.393926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.50411, 0, 1, 0, -1.97374, 0, 0, 1, 0.41945, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.525053, 0, 1, 0, -1.9338, 0, 0, 1, 0.444572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.545851, 0, 1, 0, -1.89372, 0, 0, 1, 0.469257, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.566523, 0, 1, 0, -1.85352, 0, 0, 1, 0.493564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.587122, 0, 1, 0, -1.81325, 0, 0, 1, 0.517647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.607729, 0, 1, 0, -1.77298, 0, 0, 1, 0.541755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.628458, 0, 1, 0, -1.73284, 0, 0, 1, 0.566232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.649455, 0, 1, 0, -1.69295, 0, 0, 1, 0.591517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.670895, 0, 1, 0, -1.65349, 0, 0, 1, 0.618144, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.29001, 0, 1, 0, -2.42868, 0, 0, 1, 0.192269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.304859, 0, 1, 0, -2.3829, 0, 0, 1, 0.198975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.32142, 0, 1, 0, -2.33876, 0, 0, 1, 0.210856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.339367, 0, 1, 0, -2.29595, 0, 0, 1, 0.226925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.358405, 0, 1, 0, -2.25418, 0, 0, 1, 0.246294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378273, 0, 1, 0, -2.21321, 0, 0, 1, 0.268167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.398738, 0, 1, 0, -2.17281, 0, 0, 1, 0.291845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.419599, 0, 1, 0, -2.13279, 0, 0, 1, 0.316722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.440689, 0, 1, 0, -2.09299, 0, 0, 1, 0.342289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.46187, 0, 1, 0, -2.05328, 0, 0, 1, 0.368131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.483035, 0, 1, 0, -2.01355, 0, 0, 1, 0.393926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.50411, 0, 1, 0, -1.97374, 0, 0, 1, 0.41945, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.525053, 0, 1, 0, -1.9338, 0, 0, 1, 0.444572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.545851, 0, 1, 0, -1.89372, 0, 0, 1, 0.469257, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.566523, 0, 1, 0, -1.85352, 0, 0, 1, 0.493564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.587122, 0, 1, 0, -1.81325, 0, 0, 1, 0.517647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.607729, 0, 1, 0, -1.77298, 0, 0, 1, 0.541755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.628458, 0, 1, 0, -1.73284, 0, 0, 1, 0.566232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.649455, 0, 1, 0, -1.69295, 0, 0, 1, 0.591517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.670895, 0, 1, 0, -1.65349, 0, 0, 1, 0.618144, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105941, 0, 1, 0, -1.9144, 0, 0, 1, -0.130335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107804, 0, 1, 0, -1.86183, 0, 0, 1, -0.14052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109667, 0, 1, 0, -1.80925, 0, 0, 1, -0.150705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11153, 0, 1, 0, -1.75668, 0, 0, 1, -0.16089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113393, 0, 1, 0, -1.70411, 0, 0, 1, -0.171076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105941, 0, 1, 0, -1.9144, 0, 0, 1, -0.130335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107804, 0, 1, 0, -1.86183, 0, 0, 1, -0.14052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109667, 0, 1, 0, -1.80925, 0, 0, 1, -0.150705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11153, 0, 1, 0, -1.75668, 0, 0, 1, -0.16089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113393, 0, 1, 0, -1.70411, 0, 0, 1, -0.171076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.78811, 0, 0, 1, 0.0200679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192175, 0, 1, 0, -1.04753, 0, 0, 1, -0.0138768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226354, 0, 1, 0, -0.257856, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2093, 0, 1, 0, -0.0507941, 0, 0, 1, -0.0771821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.78811, 0, 0, 1, 0.0200679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192175, 0, 1, 0, -1.04753, 0, 0, 1, -0.013875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226354, 0, 1, 0, -0.257856, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2093, 0, 1, 0, -0.0507941, 0, 0, 1, -0.0771821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226354, 0, 1, 0, -0.257856, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232298, 0, 1, 0, -0.825321, 0, 0, 1, 0.0386301, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192175, 0, 1, 0, -1.04753, 0, 0, 1, -0.013875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226354, 0, 1, 0, -0.257856, 0, 0, 1, 0.0565124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232298, 0, 1, 0, -0.825321, 0, 0, 1, 0.0386283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192175, 0, 1, 0, -1.05013, 0, 0, 1, 0.0275481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192752, 0, 1, 0, -1.33781, 0, 0, 1, -0.000330357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192745, 0, 1, 0, -1.33781, 0, 0, 1, -0.000332143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192745, 0, 1, 0, -1.29781, 0, 0, 1, -0.0146173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192751, 0, 1, 0, -1.29781, 0, 0, 1, -0.0146161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100395, 0, 1, 0, -1.73765, 0, 0, 1, -0.120642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126364, 0, 1, 0, -1.77157, 0, 0, 1, -0.139939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165516, 0, 1, 0, -1.8282, 0, 0, 1, -0.124491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207611, 0, 1, 0, -1.88406, 0, 0, 1, -0.0817062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.233598, 0, 1, 0, -1.91326, 0, 0, 1, -0.037017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240651, 0, 1, 0, -1.9266, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236357, 0, 1, 0, -1.92888, 0, 0, 1, 0.0904403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215679, 0, 1, 0, -1.91326, 0, 0, 1, 0.133297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171562, 0, 1, 0, -1.8836, 0, 0, 1, 0.195797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122933, 0, 1, 0, -1.85192, 0, 0, 1, 0.244151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0938004, 0, 1, 0, -1.83022, 0, 0, 1, 0.251293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10089, 0, 1, 0, -1.72373, 0, 0, 1, -0.123349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130943, 0, 1, 0, -1.7542, 0, 0, 1, -0.143617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175021, 0, 1, 0, -1.80423, 0, 0, 1, -0.129334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221629, 0, 1, 0, -1.85462, 0, 0, 1, -0.0859895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.249181, 0, 1, 0, -1.88146, 0, 0, 1, -0.0397638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.257389, 0, 1, 0, -1.89512, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254245, 0, 1, 0, -1.89977, 0, 0, 1, 0.0946884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.23212, 0, 1, 0, -1.88686, 0, 0, 1, 0.140956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.185129, 0, 1, 0, -1.8587, 0, 0, 1, 0.206484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133499, 0, 1, 0, -1.82663, 0, 0, 1, 0.2559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101179, 0, 1, 0, -1.80351, 0, 0, 1, 0.261836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101386, 0, 1, 0, -1.7098, 0, 0, 1, -0.126055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135527, 0, 1, 0, -1.73643, 0, 0, 1, -0.147494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.184517, 0, 1, 0, -1.77995, 0, 0, 1, -0.134305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.235617, 0, 1, 0, -1.82497, 0, 0, 1, -0.0903667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264661, 0, 1, 0, -1.84958, 0, 0, 1, -0.0425473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.274128, 0, 1, 0, -1.86364, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.272255, 0, 1, 0, -1.87058, 0, 0, 1, 0.0988928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.248604, 0, 1, 0, -1.86043, 0, 0, 1, 0.148581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198723, 0, 1, 0, -1.83377, 0, 0, 1, 0.217137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144099, 0, 1, 0, -1.80123, 0, 0, 1, 0.267601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108557, 0, 1, 0, -1.77679, 0, 0, 1, 0.272379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101881, 0, 1, 0, -1.69588, 0, 0, 1, -0.128762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140028, 0, 1, 0, -1.71831, 0, 0, 1, -0.151621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193933, 0, 1, 0, -1.7554, 0, 0, 1, -0.139437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.249525, 0, 1, 0, -1.79513, 0, 0, 1, -0.0948646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280034, 0, 1, 0, -1.81767, 0, 0, 1, -0.0453941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290867, 0, 1, 0, -1.83216, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290366, 0, 1, 0, -1.84131, 0, 0, 1, 0.103057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265127, 0, 1, 0, -1.83398, 0, 0, 1, 0.156178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21234, 0, 1, 0, -1.80882, 0, 0, 1, 0.227761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154718, 0, 1, 0, -1.77575, 0, 0, 1, 0.27926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115935, 0, 1, 0, -1.75007, 0, 0, 1, 0.282922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102376, 0, 1, 0, -1.68195, 0, 0, 1, -0.131469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14437, 0, 1, 0, -1.69988, 0, 0, 1, -0.156022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203213, 0, 1, 0, -1.73064, 0, 0, 1, -0.144745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.263314, 0, 1, 0, -1.76514, 0, 0, 1, -0.0994976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295299, 0, 1, 0, -1.78575, 0, 0, 1, -0.0483216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.307605, 0, 1, 0, -1.80068, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.308553, 0, 1, 0, -1.81193, 0, 0, 1, 0.107185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.28168, 0, 1, 0, -1.8075, 0, 0, 1, 0.163749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225974, 0, 1, 0, -1.78385, 0, 0, 1, 0.23836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165345, 0, 1, 0, -1.75018, 0, 0, 1, 0.290886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123313, 0, 1, 0, -1.72335, 0, 0, 1, 0.293465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102872, 0, 1, 0, -1.66803, 0, 0, 1, -0.134176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.148491, 0, 1, 0, -1.68123, 0, 0, 1, -0.160696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212311, 0, 1, 0, -1.70572, 0, 0, 1, -0.150229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.276955, 0, 1, 0, -1.73505, 0, 0, 1, -0.104268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310459, 0, 1, 0, -1.75386, 0, 0, 1, -0.0513389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.324344, 0, 1, 0, -1.7692, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.326787, 0, 1, 0, -1.78244, 0, 0, 1, 0.111284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.298256, 0, 1, 0, -1.78098, 0, 0, 1, 0.171299, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239623, 0, 1, 0, -1.75885, 0, 0, 1, 0.248938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175972, 0, 1, 0, -1.72454, 0, 0, 1, 0.302483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130691, 0, 1, 0, -1.69663, 0, 0, 1, 0.304008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100395, 0, 1, 0, -1.73765, 0, 0, 1, -0.120642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126364, 0, 1, 0, -1.77157, 0, 0, 1, -0.139939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165516, 0, 1, 0, -1.8282, 0, 0, 1, -0.124491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207611, 0, 1, 0, -1.88406, 0, 0, 1, -0.0817062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.233598, 0, 1, 0, -1.91326, 0, 0, 1, -0.037017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240651, 0, 1, 0, -1.9266, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236357, 0, 1, 0, -1.92888, 0, 0, 1, 0.0904403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215679, 0, 1, 0, -1.91326, 0, 0, 1, 0.133297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171562, 0, 1, 0, -1.8836, 0, 0, 1, 0.195797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.122933, 0, 1, 0, -1.85192, 0, 0, 1, 0.244151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0938004, 0, 1, 0, -1.83022, 0, 0, 1, 0.251293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10089, 0, 1, 0, -1.72373, 0, 0, 1, -0.123349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130943, 0, 1, 0, -1.7542, 0, 0, 1, -0.143617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175021, 0, 1, 0, -1.80423, 0, 0, 1, -0.129334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221629, 0, 1, 0, -1.85462, 0, 0, 1, -0.0859895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.249181, 0, 1, 0, -1.88146, 0, 0, 1, -0.0397638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.257389, 0, 1, 0, -1.89512, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254245, 0, 1, 0, -1.89977, 0, 0, 1, 0.0946884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.23212, 0, 1, 0, -1.88686, 0, 0, 1, 0.140956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.185129, 0, 1, 0, -1.8587, 0, 0, 1, 0.206484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133499, 0, 1, 0, -1.82663, 0, 0, 1, 0.2559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101179, 0, 1, 0, -1.80351, 0, 0, 1, 0.261836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101386, 0, 1, 0, -1.7098, 0, 0, 1, -0.126055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135527, 0, 1, 0, -1.73643, 0, 0, 1, -0.147494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.184517, 0, 1, 0, -1.77995, 0, 0, 1, -0.134305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235617, 0, 1, 0, -1.82497, 0, 0, 1, -0.0903667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264661, 0, 1, 0, -1.84958, 0, 0, 1, -0.0425473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.274128, 0, 1, 0, -1.86364, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.272255, 0, 1, 0, -1.87058, 0, 0, 1, 0.0988928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.248604, 0, 1, 0, -1.86043, 0, 0, 1, 0.148581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198723, 0, 1, 0, -1.83377, 0, 0, 1, 0.217137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144099, 0, 1, 0, -1.80123, 0, 0, 1, 0.267601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108557, 0, 1, 0, -1.77679, 0, 0, 1, 0.272379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101881, 0, 1, 0, -1.69588, 0, 0, 1, -0.128762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140028, 0, 1, 0, -1.71831, 0, 0, 1, -0.151621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193933, 0, 1, 0, -1.7554, 0, 0, 1, -0.139437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.249525, 0, 1, 0, -1.79513, 0, 0, 1, -0.0948646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280034, 0, 1, 0, -1.81767, 0, 0, 1, -0.0453941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.290867, 0, 1, 0, -1.83216, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.290366, 0, 1, 0, -1.84131, 0, 0, 1, 0.103057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265127, 0, 1, 0, -1.83398, 0, 0, 1, 0.156178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.21234, 0, 1, 0, -1.80882, 0, 0, 1, 0.227761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154718, 0, 1, 0, -1.77575, 0, 0, 1, 0.27926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115935, 0, 1, 0, -1.75007, 0, 0, 1, 0.282922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102376, 0, 1, 0, -1.68195, 0, 0, 1, -0.131469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14437, 0, 1, 0, -1.69988, 0, 0, 1, -0.156022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203213, 0, 1, 0, -1.73064, 0, 0, 1, -0.144745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.263314, 0, 1, 0, -1.76514, 0, 0, 1, -0.0994976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295299, 0, 1, 0, -1.78575, 0, 0, 1, -0.0483216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.307605, 0, 1, 0, -1.80068, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.308553, 0, 1, 0, -1.81193, 0, 0, 1, 0.107185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.28168, 0, 1, 0, -1.8075, 0, 0, 1, 0.163749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225974, 0, 1, 0, -1.78385, 0, 0, 1, 0.23836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165345, 0, 1, 0, -1.75018, 0, 0, 1, 0.290886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123313, 0, 1, 0, -1.72335, 0, 0, 1, 0.293465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102872, 0, 1, 0, -1.66803, 0, 0, 1, -0.134176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.148491, 0, 1, 0, -1.68123, 0, 0, 1, -0.160696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212311, 0, 1, 0, -1.70572, 0, 0, 1, -0.150229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.276955, 0, 1, 0, -1.73505, 0, 0, 1, -0.104268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.310459, 0, 1, 0, -1.75386, 0, 0, 1, -0.0513389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.324344, 0, 1, 0, -1.7692, 0, 0, 1, 0.032753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326787, 0, 1, 0, -1.78244, 0, 0, 1, 0.111284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.298256, 0, 1, 0, -1.78098, 0, 0, 1, 0.171299, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239623, 0, 1, 0, -1.75885, 0, 0, 1, 0.248938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175972, 0, 1, 0, -1.72454, 0, 0, 1, 0.302483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130691, 0, 1, 0, -1.69663, 0, 0, 1, 0.304008, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 1.60843, 0)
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
                            position: Qt.vector3d(0, 0.0226668, 0.0756176)
                            Node {
                                id: joint_017
                                objectName: "joint_017"
                                position: Qt.vector3d(0.159016, -0.0990778, -0.0216321)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.033159, -0.740581, 0.0339429)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0341786, -0.789675, -0.0703874)
                                            Node {
                                                id: joint_021
                                                objectName: "joint_021"
                                                position: Qt.vector3d(-0.025581, -0.205148, 0.200542)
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
                                        position: Qt.vector3d(0.033159, -0.740581, 0.0339429)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0341786, -0.789675, -0.0703874)
                                            Node {
                                                id: joint_324
                                                objectName: "joint_324"
                                                position: Qt.vector3d(-0.017054, -0.207062, 0.133694)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0341786, -0.789675, -0.0703874)
                                        }
                                        Node {
                                            id: joint_326
                                            objectName: "joint_326"
                                            position: Qt.vector3d(0.0401233, -0.22221, -0.0525051)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.033159, -0.740581, 0.0339429)
                                    }
                                    Node {
                                        id: joint_331
                                        objectName: "joint_331"
                                        position: Qt.vector3d(0.0337357, -0.450299, 0.0203982)
                                        Node {
                                            id: joint_334
                                            objectName: "joint_334"
                                            position: Qt.vector3d(-7.15256e-07, -0.0400035, 0.0142858)
                                        }
                                    }
                                    Node {
                                        id: joint_335
                                        objectName: "joint_335"
                                        position: Qt.vector3d(-0.0586212, -0.0504592, 0.14071)
                                        Node {
                                            id: joint_346
                                            objectName: "joint_346"
                                            position: Qt.vector3d(0.000495374, -0.0139251, 0.00270676)
                                            Node {
                                                id: joint_357
                                                objectName: "joint_357"
                                                position: Qt.vector3d(0.000495357, -0.0139247, 0.0027067)
                                                Node {
                                                    id: joint_368
                                                    objectName: "joint_368"
                                                    position: Qt.vector3d(0.000495391, -0.013925, 0.00270674)
                                                    Node {
                                                        id: joint_379
                                                        objectName: "joint_379"
                                                        position: Qt.vector3d(0.000495374, -0.0139254, 0.00270678)
                                                        Node {
                                                            id: joint_390
                                                            objectName: "joint_390"
                                                            position: Qt.vector3d(0.000495357, -0.0139246, 0.00270669)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_336
                                        objectName: "joint_336"
                                        position: Qt.vector3d(-0.0326525, -0.0165445, 0.160007)
                                        Node {
                                            id: joint_347
                                            objectName: "joint_347"
                                            position: Qt.vector3d(0.00457916, -0.0173701, 0.00367762)
                                            Node {
                                                id: joint_358
                                                objectName: "joint_358"
                                                position: Qt.vector3d(0.00458456, -0.0177659, 0.00387759)
                                                Node {
                                                    id: joint_369
                                                    objectName: "joint_369"
                                                    position: Qt.vector3d(0.00450108, -0.0181242, 0.00412701)
                                                    Node {
                                                        id: joint_380
                                                        objectName: "joint_380"
                                                        position: Qt.vector3d(0.00434209, -0.0184251, 0.00440083)
                                                        Node {
                                                            id: joint_391
                                                            objectName: "joint_391"
                                                            position: Qt.vector3d(0.00412086, -0.0186491, 0.00467392)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_337
                                        objectName: "joint_337"
                                        position: Qt.vector3d(0.00650041, 0.0400933, 0.144559)
                                        Node {
                                            id: joint_348
                                            objectName: "joint_348"
                                            position: Qt.vector3d(0.00950474, -0.0239796, 0.00484268)
                                            Node {
                                                id: joint_359
                                                objectName: "joint_359"
                                                position: Qt.vector3d(0.00949592, -0.0242774, 0.00497136)
                                                Node {
                                                    id: joint_370
                                                    objectName: "joint_370"
                                                    position: Qt.vector3d(0.00941634, -0.0245444, 0.00513165)
                                                    Node {
                                                        id: joint_381
                                                        objectName: "joint_381"
                                                        position: Qt.vector3d(0.00927929, -0.0247643, 0.00530785)
                                                        Node {
                                                            id: joint_392
                                                            objectName: "joint_392"
                                                            position: Qt.vector3d(0.00909797, -0.0249206, 0.00548422)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_338
                                        objectName: "joint_338"
                                        position: Qt.vector3d(0.0485946, 0.0959523, 0.101774)
                                        Node {
                                            id: joint_349
                                            objectName: "joint_349"
                                            position: Qt.vector3d(0.0140188, -0.0294398, 0.00428325)
                                            Node {
                                                id: joint_360
                                                objectName: "joint_360"
                                                position: Qt.vector3d(0.0139878, -0.0296552, 0.00437721)
                                                Node {
                                                    id: joint_371
                                                    objectName: "joint_371"
                                                    position: Qt.vector3d(0.0139076, -0.0298421, 0.00449789)
                                                    Node {
                                                        id: joint_382
                                                        objectName: "joint_382"
                                                        position: Qt.vector3d(0.0137887, -0.0299897, 0.00463302)
                                                        Node {
                                                            id: joint_393
                                                            objectName: "joint_393"
                                                            position: Qt.vector3d(0.0136413, -0.0300869, 0.00477029)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_339
                                        objectName: "joint_339"
                                        position: Qt.vector3d(0.0745825, 0.125151, 0.0570849)
                                        Node {
                                            id: joint_350
                                            objectName: "joint_350"
                                            position: Qt.vector3d(0.0155822, -0.0318056, 0.00274678)
                                            Node {
                                                id: joint_361
                                                objectName: "joint_361"
                                                position: Qt.vector3d(0.0154806, -0.0318767, 0.00278353)
                                                Node {
                                                    id: joint_372
                                                    objectName: "joint_372"
                                                    position: Qt.vector3d(0.0153729, -0.0319123, 0.00284671)
                                                    Node {
                                                        id: joint_383
                                                        objectName: "joint_383"
                                                        position: Qt.vector3d(0.0152645, -0.0319158, 0.00292755)
                                                        Node {
                                                            id: joint_394
                                                            objectName: "joint_394"
                                                            position: Qt.vector3d(0.0151608, -0.0318896, 0.00301732)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_340
                                        objectName: "joint_340"
                                        position: Qt.vector3d(0.0816346, 0.138492, -0.0126851)
                                        Node {
                                            id: joint_351
                                            objectName: "joint_351"
                                            position: Qt.vector3d(0.0167387, -0.0314811, 0)
                                            Node {
                                                id: joint_362
                                                objectName: "joint_362"
                                                position: Qt.vector3d(0.0167386, -0.0314807, 0)
                                                Node {
                                                    id: joint_373
                                                    objectName: "joint_373"
                                                    position: Qt.vector3d(0.0167387, -0.0314809, 0)
                                                    Node {
                                                        id: joint_384
                                                        objectName: "joint_384"
                                                        position: Qt.vector3d(0.0167388, -0.0314808, 0)
                                                        Node {
                                                            id: joint_395
                                                            objectName: "joint_395"
                                                            position: Qt.vector3d(0.0167386, -0.0314808, 0)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_341
                                        objectName: "joint_341"
                                        position: Qt.vector3d(0.0773409, 0.140767, -0.0703725)
                                        Node {
                                            id: joint_352
                                            objectName: "joint_352"
                                            position: Qt.vector3d(0.0178877, -0.0291124, -0.00424804)
                                            Node {
                                                id: joint_363
                                                objectName: "joint_363"
                                                position: Qt.vector3d(0.0180108, -0.0291838, -0.00420437)
                                                Node {
                                                    id: joint_374
                                                    objectName: "joint_374"
                                                    position: Qt.vector3d(0.018111, -0.0292759, -0.00416412)
                                                    Node {
                                                        id: joint_385
                                                        objectName: "joint_385"
                                                        position: Qt.vector3d(0.0181862, -0.0293805, -0.00412847)
                                                        Node {
                                                            id: joint_396
                                                            objectName: "joint_396"
                                                            position: Qt.vector3d(0.0182343, -0.0294894, -0.00409869)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_342
                                        objectName: "joint_342"
                                        position: Qt.vector3d(0.0566633, 0.125145, -0.113229)
                                        Node {
                                            id: joint_353
                                            objectName: "joint_353"
                                            position: Qt.vector3d(0.0164404, -0.0263997, -0.00765871)
                                            Node {
                                                id: joint_364
                                                objectName: "joint_364"
                                                position: Qt.vector3d(0.0164848, -0.0264229, -0.00762552)
                                                Node {
                                                    id: joint_375
                                                    objectName: "joint_375"
                                                    position: Qt.vector3d(0.0165226, -0.0264521, -0.00759648)
                                                    Node {
                                                        id: joint_386
                                                        objectName: "joint_386"
                                                        position: Qt.vector3d(0.0165531, -0.0264844, -0.00757146)
                                                        Node {
                                                            id: joint_397
                                                            objectName: "joint_397"
                                                            position: Qt.vector3d(0.0165759, -0.0265175, -0.00755005)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_343
                                        objectName: "joint_343"
                                        position: Qt.vector3d(0.0125463, 0.095486, -0.175729)
                                        Node {
                                            id: joint_354
                                            objectName: "joint_354"
                                            position: Qt.vector3d(0.0135669, -0.0249008, -0.0106872)
                                            Node {
                                                id: joint_365
                                                objectName: "joint_365"
                                                position: Qt.vector3d(0.0135942, -0.0249255, -0.0106528)
                                                Node {
                                                    id: joint_376
                                                    objectName: "joint_376"
                                                    position: Qt.vector3d(0.0136165, -0.0249507, -0.0106237)
                                                    Node {
                                                        id: joint_387
                                                        objectName: "joint_387"
                                                        position: Qt.vector3d(0.0136343, -0.0249752, -0.0105989)
                                                        Node {
                                                            id: joint_398
                                                            objectName: "joint_398"
                                                            position: Qt.vector3d(0.0136484, -0.0249983, -0.0105778)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_344
                                        objectName: "joint_344"
                                        position: Qt.vector3d(-0.0360825, 0.0638101, -0.224083)
                                        Node {
                                            id: joint_355
                                            objectName: "joint_355"
                                            position: Qt.vector3d(0.0105652, -0.0252935, -0.0117493)
                                            Node {
                                                id: joint_366
                                                objectName: "joint_366"
                                                position: Qt.vector3d(0.0105999, -0.0253946, -0.0117005)
                                                Node {
                                                    id: joint_377
                                                    objectName: "joint_377"
                                                    position: Qt.vector3d(0.0106195, -0.0254867, -0.0116597)
                                                    Node {
                                                        id: joint_388
                                                        objectName: "joint_388"
                                                        position: Qt.vector3d(0.0106272, -0.0255696, -0.0116257)
                                                        Node {
                                                            id: joint_399
                                                            objectName: "joint_399"
                                                            position: Qt.vector3d(0.0106265, -0.0256423, -0.0115973)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_345
                                        objectName: "joint_345"
                                        position: Qt.vector3d(-0.0652156, 0.042113, -0.231225)
                                        Node {
                                            id: joint_356
                                            objectName: "joint_356"
                                            position: Qt.vector3d(0.00737822, -0.0267187, -0.0105431)
                                            Node {
                                                id: joint_367
                                                objectName: "joint_367"
                                                position: Qt.vector3d(0.00737816, -0.0267183, -0.010543)
                                                Node {
                                                    id: joint_378
                                                    objectName: "joint_378"
                                                    position: Qt.vector3d(0.00737818, -0.0267185, -0.0105431)
                                                    Node {
                                                        id: joint_389
                                                        objectName: "joint_389"
                                                        position: Qt.vector3d(0.00737822, -0.0267188, -0.0105431)
                                                        Node {
                                                            id: joint_400
                                                            objectName: "joint_400"
                                                            position: Qt.vector3d(0.00737815, -0.0267184, -0.0105431)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_022
                                objectName: "joint_022"
                                position: Qt.vector3d(-0.159016, -0.0990778, -0.0216321)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.033159, -0.740581, 0.0339446)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0341786, -0.789675, -0.0703892)
                                            Node {
                                                id: joint_026
                                                objectName: "joint_026"
                                                position: Qt.vector3d(0.025581, -0.205148, 0.200542)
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
                                        position: Qt.vector3d(-0.033159, -0.740581, 0.0339446)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0341786, -0.789675, -0.0703892)
                                            Node {
                                                id: joint_320
                                                objectName: "joint_320"
                                                position: Qt.vector3d(0.017054, -0.207062, 0.133694)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0341786, -0.789675, -0.0703892)
                                        }
                                        Node {
                                            id: joint_329
                                            objectName: "joint_329"
                                            position: Qt.vector3d(-0.0401233, -0.22221, -0.0525051)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.033159, -0.737979, -0.00748023)
                                    }
                                    Node {
                                        id: joint_332
                                        objectName: "joint_332"
                                        position: Qt.vector3d(-0.0337287, -0.450299, 0.0204)
                                        Node {
                                            id: joint_333
                                            objectName: "joint_333"
                                            position: Qt.vector3d(0, -0.0400045, 0.0142851)
                                        }
                                    }
                                    Node {
                                        id: joint_401
                                        objectName: "joint_401"
                                        position: Qt.vector3d(0.0586212, -0.0504592, 0.14071)
                                        Node {
                                            id: joint_412
                                            objectName: "joint_412"
                                            position: Qt.vector3d(-0.000495374, -0.0139251, 0.00270676)
                                            Node {
                                                id: joint_423
                                                objectName: "joint_423"
                                                position: Qt.vector3d(-0.000495357, -0.0139247, 0.0027067)
                                                Node {
                                                    id: joint_434
                                                    objectName: "joint_434"
                                                    position: Qt.vector3d(-0.000495391, -0.013925, 0.00270674)
                                                    Node {
                                                        id: joint_445
                                                        objectName: "joint_445"
                                                        position: Qt.vector3d(-0.000495374, -0.0139254, 0.00270678)
                                                        Node {
                                                            id: joint_456
                                                            objectName: "joint_456"
                                                            position: Qt.vector3d(-0.000495357, -0.0139246, 0.00270669)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_402
                                        objectName: "joint_402"
                                        position: Qt.vector3d(0.0326525, -0.0165445, 0.160007)
                                        Node {
                                            id: joint_413
                                            objectName: "joint_413"
                                            position: Qt.vector3d(-0.00457916, -0.0173701, 0.00367762)
                                            Node {
                                                id: joint_424
                                                objectName: "joint_424"
                                                position: Qt.vector3d(-0.00458456, -0.0177659, 0.00387759)
                                                Node {
                                                    id: joint_435
                                                    objectName: "joint_435"
                                                    position: Qt.vector3d(-0.00450108, -0.0181242, 0.00412701)
                                                    Node {
                                                        id: joint_446
                                                        objectName: "joint_446"
                                                        position: Qt.vector3d(-0.00434209, -0.0184251, 0.00440083)
                                                        Node {
                                                            id: joint_457
                                                            objectName: "joint_457"
                                                            position: Qt.vector3d(-0.00412086, -0.0186491, 0.00467392)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_403
                                        objectName: "joint_403"
                                        position: Qt.vector3d(-0.00650041, 0.0400933, 0.144559)
                                        Node {
                                            id: joint_414
                                            objectName: "joint_414"
                                            position: Qt.vector3d(-0.00950474, -0.0239796, 0.00484268)
                                            Node {
                                                id: joint_425
                                                objectName: "joint_425"
                                                position: Qt.vector3d(-0.00949592, -0.0242774, 0.00497136)
                                                Node {
                                                    id: joint_436
                                                    objectName: "joint_436"
                                                    position: Qt.vector3d(-0.00941634, -0.0245444, 0.00513165)
                                                    Node {
                                                        id: joint_447
                                                        objectName: "joint_447"
                                                        position: Qt.vector3d(-0.00927929, -0.0247643, 0.00530785)
                                                        Node {
                                                            id: joint_458
                                                            objectName: "joint_458"
                                                            position: Qt.vector3d(-0.00909797, -0.0249206, 0.00548422)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_404
                                        objectName: "joint_404"
                                        position: Qt.vector3d(-0.0485946, 0.0959523, 0.101774)
                                        Node {
                                            id: joint_415
                                            objectName: "joint_415"
                                            position: Qt.vector3d(-0.0140188, -0.0294398, 0.00428325)
                                            Node {
                                                id: joint_426
                                                objectName: "joint_426"
                                                position: Qt.vector3d(-0.0139878, -0.0296552, 0.00437721)
                                                Node {
                                                    id: joint_437
                                                    objectName: "joint_437"
                                                    position: Qt.vector3d(-0.0139076, -0.0298421, 0.00449789)
                                                    Node {
                                                        id: joint_448
                                                        objectName: "joint_448"
                                                        position: Qt.vector3d(-0.0137887, -0.0299897, 0.00463302)
                                                        Node {
                                                            id: joint_459
                                                            objectName: "joint_459"
                                                            position: Qt.vector3d(-0.0136413, -0.0300869, 0.00477029)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_405
                                        objectName: "joint_405"
                                        position: Qt.vector3d(-0.0745825, 0.125151, 0.0570849)
                                        Node {
                                            id: joint_416
                                            objectName: "joint_416"
                                            position: Qt.vector3d(-0.0155822, -0.0318056, 0.00274678)
                                            Node {
                                                id: joint_427
                                                objectName: "joint_427"
                                                position: Qt.vector3d(-0.0154806, -0.0318767, 0.00278353)
                                                Node {
                                                    id: joint_438
                                                    objectName: "joint_438"
                                                    position: Qt.vector3d(-0.0153729, -0.0319123, 0.00284671)
                                                    Node {
                                                        id: joint_449
                                                        objectName: "joint_449"
                                                        position: Qt.vector3d(-0.0152645, -0.0319158, 0.00292755)
                                                        Node {
                                                            id: joint_460
                                                            objectName: "joint_460"
                                                            position: Qt.vector3d(-0.0151608, -0.0318896, 0.00301732)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_406
                                        objectName: "joint_406"
                                        position: Qt.vector3d(-0.0816346, 0.138492, -0.0126851)
                                        Node {
                                            id: joint_417
                                            objectName: "joint_417"
                                            position: Qt.vector3d(-0.0167387, -0.0314811, 0)
                                            Node {
                                                id: joint_428
                                                objectName: "joint_428"
                                                position: Qt.vector3d(-0.0167386, -0.0314807, 0)
                                                Node {
                                                    id: joint_439
                                                    objectName: "joint_439"
                                                    position: Qt.vector3d(-0.0167387, -0.0314809, 0)
                                                    Node {
                                                        id: joint_450
                                                        objectName: "joint_450"
                                                        position: Qt.vector3d(-0.0167388, -0.0314808, 0)
                                                        Node {
                                                            id: joint_461
                                                            objectName: "joint_461"
                                                            position: Qt.vector3d(-0.0167386, -0.0314808, 0)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_407
                                        objectName: "joint_407"
                                        position: Qt.vector3d(-0.0773409, 0.140767, -0.0703725)
                                        Node {
                                            id: joint_418
                                            objectName: "joint_418"
                                            position: Qt.vector3d(-0.0178877, -0.0291124, -0.00424804)
                                            Node {
                                                id: joint_429
                                                objectName: "joint_429"
                                                position: Qt.vector3d(-0.0180108, -0.0291838, -0.00420437)
                                                Node {
                                                    id: joint_440
                                                    objectName: "joint_440"
                                                    position: Qt.vector3d(-0.018111, -0.0292759, -0.00416412)
                                                    Node {
                                                        id: joint_451
                                                        objectName: "joint_451"
                                                        position: Qt.vector3d(-0.0181862, -0.0293805, -0.00412847)
                                                        Node {
                                                            id: joint_462
                                                            objectName: "joint_462"
                                                            position: Qt.vector3d(-0.0182343, -0.0294894, -0.00409869)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_408
                                        objectName: "joint_408"
                                        position: Qt.vector3d(-0.0566633, 0.125145, -0.113229)
                                        Node {
                                            id: joint_419
                                            objectName: "joint_419"
                                            position: Qt.vector3d(-0.0164404, -0.0263997, -0.00765871)
                                            Node {
                                                id: joint_430
                                                objectName: "joint_430"
                                                position: Qt.vector3d(-0.0164848, -0.0264229, -0.00762552)
                                                Node {
                                                    id: joint_441
                                                    objectName: "joint_441"
                                                    position: Qt.vector3d(-0.0165226, -0.0264521, -0.00759648)
                                                    Node {
                                                        id: joint_452
                                                        objectName: "joint_452"
                                                        position: Qt.vector3d(-0.0165531, -0.0264844, -0.00757146)
                                                        Node {
                                                            id: joint_463
                                                            objectName: "joint_463"
                                                            position: Qt.vector3d(-0.0165759, -0.0265175, -0.00755005)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_409
                                        objectName: "joint_409"
                                        position: Qt.vector3d(-0.0125463, 0.095486, -0.175729)
                                        Node {
                                            id: joint_420
                                            objectName: "joint_420"
                                            position: Qt.vector3d(-0.0135669, -0.0249008, -0.0106872)
                                            Node {
                                                id: joint_431
                                                objectName: "joint_431"
                                                position: Qt.vector3d(-0.0135942, -0.0249255, -0.0106528)
                                                Node {
                                                    id: joint_442
                                                    objectName: "joint_442"
                                                    position: Qt.vector3d(-0.0136165, -0.0249507, -0.0106237)
                                                    Node {
                                                        id: joint_453
                                                        objectName: "joint_453"
                                                        position: Qt.vector3d(-0.0136343, -0.0249752, -0.0105989)
                                                        Node {
                                                            id: joint_464
                                                            objectName: "joint_464"
                                                            position: Qt.vector3d(-0.0136484, -0.0249983, -0.0105778)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_410
                                        objectName: "joint_410"
                                        position: Qt.vector3d(0.0360825, 0.0638101, -0.224083)
                                        Node {
                                            id: joint_421
                                            objectName: "joint_421"
                                            position: Qt.vector3d(-0.0105652, -0.0252935, -0.0117493)
                                            Node {
                                                id: joint_432
                                                objectName: "joint_432"
                                                position: Qt.vector3d(-0.0105999, -0.0253946, -0.0117005)
                                                Node {
                                                    id: joint_443
                                                    objectName: "joint_443"
                                                    position: Qt.vector3d(-0.0106195, -0.0254867, -0.0116597)
                                                    Node {
                                                        id: joint_454
                                                        objectName: "joint_454"
                                                        position: Qt.vector3d(-0.0106272, -0.0255696, -0.0116257)
                                                        Node {
                                                            id: joint_465
                                                            objectName: "joint_465"
                                                            position: Qt.vector3d(-0.0106265, -0.0256423, -0.0115973)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_411
                                        objectName: "joint_411"
                                        position: Qt.vector3d(0.0652156, 0.042113, -0.231225)
                                        Node {
                                            id: joint_422
                                            objectName: "joint_422"
                                            position: Qt.vector3d(-0.00737822, -0.0267187, -0.0105431)
                                            Node {
                                                id: joint_433
                                                objectName: "joint_433"
                                                position: Qt.vector3d(-0.00737816, -0.0267183, -0.010543)
                                                Node {
                                                    id: joint_444
                                                    objectName: "joint_444"
                                                    position: Qt.vector3d(-0.00737818, -0.0267185, -0.0105431)
                                                    Node {
                                                        id: joint_455
                                                        objectName: "joint_455"
                                                        position: Qt.vector3d(-0.00737822, -0.0267188, -0.0105431)
                                                        Node {
                                                            id: joint_466
                                                            objectName: "joint_466"
                                                            position: Qt.vector3d(-0.00737815, -0.0267184, -0.0105431)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(0.159632, -0.0403978, -0.175671)
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(0.167886, -0.173103, -0.187479)
                            }
                            Node {
                                id: joint_029
                                objectName: "joint_029"
                                position: Qt.vector3d(-0.159629, -0.0403978, -0.175671)
                            }
                            Node {
                                id: joint_030
                                objectName: "joint_030"
                                position: Qt.vector3d(-0.167887, -0.173105, -0.187479)
                            }
                            Node {
                                id: joint_031
                                objectName: "joint_031"
                                position: Qt.vector3d(-0.101493, 0.0813108, -0.179702)
                                Node {
                                    id: joint_032
                                    objectName: "joint_032"
                                    position: Qt.vector3d(0.0114491, -0.0556944, -0.0487321)
                                    Node {
                                        id: joint_033
                                        objectName: "joint_033"
                                        position: Qt.vector3d(0.0114491, -0.0556943, -0.0487321)
                                        Node {
                                            id: joint_034
                                            objectName: "joint_034"
                                            position: Qt.vector3d(0.011477, -0.0561541, -0.0464558)
                                            Node {
                                                id: joint_035
                                                objectName: "joint_035"
                                                position: Qt.vector3d(0.011477, -0.0561529, -0.0464559)
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_036
                                objectName: "joint_036"
                                position: Qt.vector3d(0.101493, 0.0813108, -0.179702)
                                Node {
                                    id: joint_037
                                    objectName: "joint_037"
                                    position: Qt.vector3d(-0.0114491, -0.0556944, -0.0487321)
                                    Node {
                                        id: joint_038
                                        objectName: "joint_038"
                                        position: Qt.vector3d(-0.0114491, -0.0556943, -0.0487321)
                                        Node {
                                            id: joint_039
                                            objectName: "joint_039"
                                            position: Qt.vector3d(-0.0114769, -0.0561537, -0.0464558)
                                            Node {
                                                id: joint_040
                                                objectName: "joint_040"
                                                position: Qt.vector3d(-0.0114769, -0.0561537, -0.0464559)
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_307
                                objectName: "joint_307"
                                position: Qt.vector3d(0.105941, 0.0272085, 0.128771)
                                Node {
                                    id: joint_308
                                    objectName: "joint_308"
                                    position: Qt.vector3d(0.00186289, -0.0525724, 0.0101851)
                                    Node {
                                        id: joint_309
                                        objectName: "joint_309"
                                        position: Qt.vector3d(0.00186291, -0.0525724, 0.0101851)
                                        Node {
                                            id: joint_310
                                            objectName: "joint_310"
                                            position: Qt.vector3d(0.00186291, -0.0525724, 0.0101851)
                                            Node {
                                                id: joint_311
                                                objectName: "joint_311"
                                                position: Qt.vector3d(0.00186288, -0.0525727, 0.0101851)
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_312
                                objectName: "joint_312"
                                position: Qt.vector3d(-0.105941, 0.0272085, 0.128771)
                                Node {
                                    id: joint_313
                                    objectName: "joint_313"
                                    position: Qt.vector3d(-0.00186289, -0.0525724, 0.0101851)
                                    Node {
                                        id: joint_314
                                        objectName: "joint_314"
                                        position: Qt.vector3d(-0.00186291, -0.0525724, 0.0101851)
                                        Node {
                                            id: joint_315
                                            objectName: "joint_315"
                                            position: Qt.vector3d(-0.00186291, -0.0525724, 0.0101851)
                                            Node {
                                                id: joint_316
                                                objectName: "joint_316"
                                                position: Qt.vector3d(-0.00186288, -0.0525727, 0.0101851)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0323432, 0.0749587)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(0, 0.169634, 0.0205554)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(0, 0.173633, 0.0145125)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(0, 0.378336, -0.119991)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(0, 0.121882, 0.0103429)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(0, 0.479388, 0.103968)
                                                Node {
                                                    id: joint_012
                                                    objectName: "joint_012"
                                                    position: Qt.vector3d(-1.07151e-06, -0.000184195, 0.124206)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0480187, 0.114031, 0.0595894)
                                                Node {
                                                    id: joint_014
                                                    objectName: "joint_014"
                                                    position: Qt.vector3d(-0.0139001, -8.8283e-05, 0.0641164)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0480187, 0.114031, 0.0595894)
                                                Node {
                                                    id: joint_016
                                                    objectName: "joint_016"
                                                    position: Qt.vector3d(0.0139003, -8.7738e-05, 0.0641165)
                                                }
                                            }
                                            Node {
                                                id: joint_115
                                                objectName: "joint_115"
                                                position: Qt.vector3d(0.0185725, 0.00391824, 0.13953)
                                            }
                                            Node {
                                                id: joint_116
                                                objectName: "joint_116"
                                                position: Qt.vector3d(-0.0185721, 0.00391824, 0.13953)
                                            }
                                            Node {
                                                id: joint_117
                                                objectName: "joint_117"
                                                position: Qt.vector3d(1.14286e-06, 0.00531987, 0.145407)
                                            }
                                            Node {
                                                id: joint_118
                                                objectName: "joint_118"
                                                position: Qt.vector3d(0.125741, 0.140438, 0.104276)
                                            }
                                            Node {
                                                id: joint_119
                                                objectName: "joint_119"
                                                position: Qt.vector3d(-0.125741, 0.140438, 0.104276)
                                            }
                                            Node {
                                                id: joint_120
                                                objectName: "joint_120"
                                                position: Qt.vector3d(0.0802807, 0.140262, 0.138959)
                                            }
                                            Node {
                                                id: joint_121
                                                objectName: "joint_121"
                                                position: Qt.vector3d(-0.0802798, 0.140262, 0.138959)
                                            }
                                            Node {
                                                id: joint_122
                                                objectName: "joint_122"
                                                position: Qt.vector3d(0.0337079, 0.123911, 0.146084)
                                            }
                                            Node {
                                                id: joint_123
                                                objectName: "joint_123"
                                                position: Qt.vector3d(-0.0337071, 0.123911, 0.146084)
                                            }
                                            Node {
                                                id: joint_124
                                                objectName: "joint_124"
                                                position: Qt.vector3d(2.14286e-07, 0.00140163, 0.129433)
                                            }
                                            Node {
                                                id: joint_125
                                                objectName: "joint_125"
                                                position: Qt.vector3d(2.14286e-07, 0.009655, 0.130541)
                                            }
                                            Node {
                                                id: joint_126
                                                objectName: "joint_126"
                                                position: Qt.vector3d(-5.89286e-07, 0.0915048, -0.200807)
                                                Node {
                                                    id: joint_127
                                                    objectName: "joint_127"
                                                    position: Qt.vector3d(0.0224645, -0.062136, -0.0629095)
                                                    Node {
                                                        id: joint_128
                                                        objectName: "joint_128"
                                                        position: Qt.vector3d(0.00470107, -0.0911713, -0.0913663)
                                                        Node {
                                                            id: joint_129
                                                            objectName: "joint_129"
                                                            position: Qt.vector3d(0.00470216, -0.091174, -0.0913661)
                                                        }
                                                    }
                                                }
                                                Node {
                                                    id: joint_130
                                                    objectName: "joint_130"
                                                    position: Qt.vector3d(-0.0224642, -0.062136, -0.0629096)
                                                    Node {
                                                        id: joint_131
                                                        objectName: "joint_131"
                                                        position: Qt.vector3d(-0.00470116, -0.0911713, -0.0913663)
                                                        Node {
                                                            id: joint_132
                                                            objectName: "joint_132"
                                                            position: Qt.vector3d(-0.00470193, -0.0911734, -0.0913662)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_133
                                                objectName: "joint_133"
                                                position: Qt.vector3d(0.127096, 0.257078, 0.101811)
                                                Node {
                                                    id: joint_134
                                                    objectName: "joint_134"
                                                    position: Qt.vector3d(0.0241082, -0.126349, -0.0385974)
                                                    Node {
                                                        id: joint_135
                                                        objectName: "joint_135"
                                                        position: Qt.vector3d(0.010691, -0.117969, -0.0621409)
                                                        Node {
                                                            id: joint_136
                                                            objectName: "joint_136"
                                                            position: Qt.vector3d(0.0322131, -0.0620362, -0.107496)
                                                            Node {
                                                                id: joint_212
                                                                objectName: "joint_212"
                                                                position: Qt.vector3d(-0.0122244, -0.0545845, 0.0396697)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_213
                                                            objectName: "joint_213"
                                                            position: Qt.vector3d(-0.0590576, -0.175769, 0.197076)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_137
                                                        objectName: "joint_137"
                                                        position: Qt.vector3d(0.00841585, -0.00508608, -0.0576894)
                                                        Node {
                                                            id: joint_138
                                                            objectName: "joint_138"
                                                            position: Qt.vector3d(0.00540529, -0.0751653, -0.0619252)
                                                            Node {
                                                                id: joint_216
                                                                objectName: "joint_216"
                                                                position: Qt.vector3d(0.00571428, -0.014286, 0.0392856)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_217
                                                            objectName: "joint_217"
                                                            position: Qt.vector3d(-0.00990977, -0.212967, 0.11353)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_218
                                                        objectName: "joint_218"
                                                        position: Qt.vector3d(-0.0149231, -0.282634, 0.0867393)
                                                    }
                                                }
                                                Node {
                                                    id: joint_139
                                                    objectName: "joint_139"
                                                    position: Qt.vector3d(0.000932114, -0.111697, 0.029806)
                                                    Node {
                                                        id: joint_140
                                                        objectName: "joint_140"
                                                        position: Qt.vector3d(0.0128804, -0.096623, -0.0296019)
                                                        Node {
                                                            id: joint_141
                                                            objectName: "joint_141"
                                                            position: Qt.vector3d(-0.00138401, -0.078398, -0.0630798)
                                                            Node {
                                                                id: joint_209
                                                                objectName: "joint_209"
                                                                position: Qt.vector3d(0.000691984, -0.0143106, 0.0346025)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_210
                                                            objectName: "joint_210"
                                                            position: Qt.vector3d(0.00253738, -0.222128, 0.115646)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_211
                                                        objectName: "joint_211"
                                                        position: Qt.vector3d(-0.0350634, -0.359651, 0.080583)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_142
                                                objectName: "joint_142"
                                                position: Qt.vector3d(-0.0446362, 0.343331, 0.0994214)
                                                Node {
                                                    id: joint_143
                                                    objectName: "joint_143"
                                                    position: Qt.vector3d(-0.0122077, 0.0401508, -0.015542)
                                                    Node {
                                                        id: joint_144
                                                        objectName: "joint_144"
                                                        position: Qt.vector3d(0.0165592, 0.0155918, -0.0594332)
                                                        Node {
                                                            id: joint_228
                                                            objectName: "joint_228"
                                                            position: Qt.vector3d(-0.0261696, -0.0132811, 0.0374877)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_229
                                                        objectName: "joint_229"
                                                        position: Qt.vector3d(-0.0303586, -0.0285857, 0.108961)
                                                    }
                                                }
                                                Node {
                                                    id: joint_230
                                                    objectName: "joint_230"
                                                    position: Qt.vector3d(0.0332321, -0.109299, 0.0423091)
                                                }
                                            }
                                            Node {
                                                id: joint_145
                                                objectName: "joint_145"
                                                position: Qt.vector3d(-0.133528, 0.27835, 0.0360098)
                                                Node {
                                                    id: joint_146
                                                    objectName: "joint_146"
                                                    position: Qt.vector3d(-0.0416336, -0.0773452, -0.0416503)
                                                    Node {
                                                        id: joint_147
                                                        objectName: "joint_147"
                                                        position: Qt.vector3d(-0.0117824, -0.0931178, -0.0209303)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_148
                                                objectName: "joint_148"
                                                position: Qt.vector3d(-0.111606, 0.272905, 0.0941444)
                                                Node {
                                                    id: joint_149
                                                    objectName: "joint_149"
                                                    position: Qt.vector3d(-0.0354647, -0.0758286, -0.00416241)
                                                    Node {
                                                        id: joint_150
                                                        objectName: "joint_150"
                                                        position: Qt.vector3d(0.0203559, -0.0724476, 0.0385985)
                                                        Node {
                                                            id: joint_208
                                                            objectName: "joint_208"
                                                            position: Qt.vector3d(-0.0164203, -0.0362238, -0.00292437)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_151
                                                        objectName: "joint_151"
                                                        position: Qt.vector3d(-0.00264537, -0.068343, 0.00485839)
                                                        Node {
                                                            id: joint_207
                                                            objectName: "joint_207"
                                                            position: Qt.vector3d(-0.00830451, -0.0341721, -0.0024292)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_152
                                                        objectName: "joint_152"
                                                        position: Qt.vector3d(-0.0225031, -0.072391, -0.0349294)
                                                        Node {
                                                            id: joint_214
                                                            objectName: "joint_214"
                                                            position: Qt.vector3d(-0.00868024, -0.0315633, -0.00110266)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_215
                                                        objectName: "joint_215"
                                                        position: Qt.vector3d(0.0076227, -0.265271, -0.0139993)
                                                    }
                                                }
                                                Node {
                                                    id: joint_153
                                                    objectName: "joint_153"
                                                    position: Qt.vector3d(-0.0383873, -0.0242053, -0.061246)
                                                    Node {
                                                        id: joint_154
                                                        objectName: "joint_154"
                                                        position: Qt.vector3d(-0.0290149, -0.0804155, -0.0202906)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_155
                                                objectName: "joint_155"
                                                position: Qt.vector3d(0.0656956, 0.26885, 0.152309)
                                                Node {
                                                    id: joint_156
                                                    objectName: "joint_156"
                                                    position: Qt.vector3d(0.0199253, -0.0736465, 0.0105699)
                                                    Node {
                                                        id: joint_157
                                                        objectName: "joint_157"
                                                        position: Qt.vector3d(0.00415791, -0.0414249, 0.000291492)
                                                        Node {
                                                            id: joint_205
                                                            objectName: "joint_205"
                                                            position: Qt.vector3d(0.000111095, -0.018177, -0.000145742)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_206
                                                        objectName: "joint_206"
                                                        position: Qt.vector3d(-0.00762283, -0.117371, -0.000534381)
                                                    }
                                                }
                                                Node {
                                                    id: joint_158
                                                    objectName: "joint_158"
                                                    position: Qt.vector3d(0.0443653, -0.0768574, -0.0146711)
                                                    Node {
                                                        id: joint_159
                                                        objectName: "joint_159"
                                                        position: Qt.vector3d(-0.000536851, -0.0494619, 0.00119973)
                                                        Node {
                                                            id: joint_203
                                                            objectName: "joint_203"
                                                            position: Qt.vector3d(0.00251608, -0.0247312, -0.000599857)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_204
                                                        objectName: "joint_204"
                                                        position: Qt.vector3d(0.000984226, -0.140142, -0.0021995)
                                                    }
                                                }
                                                Node {
                                                    id: joint_160
                                                    objectName: "joint_160"
                                                    position: Qt.vector3d(0.00851196, -0.072646, 0.0254596)
                                                    Node {
                                                        id: joint_161
                                                        objectName: "joint_161"
                                                        position: Qt.vector3d(0.00403557, -0.0386135, 0.0014376)
                                                        Node {
                                                            id: joint_201
                                                            objectName: "joint_201"
                                                            position: Qt.vector3d(0.00297229, -0.0193067, -0.000718789)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_202
                                                        objectName: "joint_202"
                                                        position: Qt.vector3d(-0.00739853, -0.109404, -0.00263559)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_162
                                                objectName: "joint_162"
                                                position: Qt.vector3d(-0.0112152, 0.286125, 0.157638)
                                                Node {
                                                    id: joint_163
                                                    objectName: "joint_163"
                                                    position: Qt.vector3d(-0.0391624, -0.0998279, 0.0191322)
                                                    Node {
                                                        id: joint_164
                                                        objectName: "joint_164"
                                                        position: Qt.vector3d(0.0224938, -0.0595997, -0.00228608)
                                                        Node {
                                                            id: joint_199
                                                            objectName: "joint_199"
                                                            position: Qt.vector3d(-0.0181834, -0.0264233, 0.00766607)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_200
                                                        objectName: "joint_200"
                                                        position: Qt.vector3d(-0.0412386, -0.168865, 0.00419114)
                                                    }
                                                }
                                                Node {
                                                    id: joint_165
                                                    objectName: "joint_165"
                                                    position: Qt.vector3d(-0.00787957, -0.0967407, 0.0349652)
                                                    Node {
                                                        id: joint_166
                                                        objectName: "joint_166"
                                                        position: Qt.vector3d(0.0159095, -0.0325214, -0.000744726)
                                                        Node {
                                                            id: joint_197
                                                            objectName: "joint_197"
                                                            position: Qt.vector3d(-0.00795477, -0.0162604, 0.000372367)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_198
                                                        objectName: "joint_198"
                                                        position: Qt.vector3d(-0.0291675, -0.0921424, 0.0013653)
                                                    }
                                                }
                                                Node {
                                                    id: joint_167
                                                    objectName: "joint_167"
                                                    position: Qt.vector3d(0.049208, -0.0926857, 0.0299423)
                                                    Node {
                                                        id: joint_168
                                                        objectName: "joint_168"
                                                        position: Qt.vector3d(0.00762122, -0.0344598, 0.000697451)
                                                        Node {
                                                            id: joint_195
                                                            objectName: "joint_195"
                                                            position: Qt.vector3d(-0.00381061, -0.0172304, -0.000348738)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_196
                                                        objectName: "joint_196"
                                                        position: Qt.vector3d(-0.0139722, -0.0976377, -0.00127866)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_169
                                                objectName: "joint_169"
                                                position: Qt.vector3d(0.128113, 0.134756, 0.0683107)
                                                Node {
                                                    id: joint_170
                                                    objectName: "joint_170"
                                                    position: Qt.vector3d(-0.00961368, -0.0800307, -0.00210191)
                                                    Node {
                                                        id: joint_171
                                                        objectName: "joint_171"
                                                        position: Qt.vector3d(-0.0195381, -0.0732809, 0.0151051)
                                                        Node {
                                                            id: joint_221
                                                            objectName: "joint_221"
                                                            position: Qt.vector3d(0.017112, -0.0273356, -0.0235589)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_172
                                                        objectName: "joint_172"
                                                        position: Qt.vector3d(-0.0255336, -0.0339426, 0.0406312)
                                                        Node {
                                                            id: joint_225
                                                            objectName: "joint_225"
                                                            position: Qt.vector3d(0.018199, -0.0354462, -0.00883505)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_226
                                                        objectName: "joint_226"
                                                        position: Qt.vector3d(0.0347835, -0.203743, -0.0268916)
                                                    }
                                                }
                                                Node {
                                                    id: joint_227
                                                    objectName: "joint_227"
                                                    position: Qt.vector3d(0.0304433, -0.333462, 0.00665605)
                                                }
                                            }
                                            Node {
                                                id: joint_173
                                                objectName: "joint_173"
                                                position: Qt.vector3d(-0.130797, 0.134318, 0.0689728)
                                                Node {
                                                    id: joint_174
                                                    objectName: "joint_174"
                                                    position: Qt.vector3d(0.0122978, -0.0795947, -0.00276402)
                                                    Node {
                                                        id: joint_175
                                                        objectName: "joint_175"
                                                        position: Qt.vector3d(0.0229065, -0.0756171, 0.0122351)
                                                        Node {
                                                            id: joint_220
                                                            objectName: "joint_220"
                                                            position: Qt.vector3d(-0.0114533, -0.0378086, -0.00611753)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_176
                                                        objectName: "joint_176"
                                                        position: Qt.vector3d(0.0067117, -0.0382026, 0.0313646)
                                                        Node {
                                                            id: joint_219
                                                            objectName: "joint_219"
                                                            position: Qt.vector3d(-0.0230751, -0.0253045, -0.0180039)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_177
                                                        objectName: "joint_177"
                                                        position: Qt.vector3d(0.002979, -0.0478494, -0.0348192)
                                                        Node {
                                                            id: joint_222
                                                            objectName: "joint_222"
                                                            position: Qt.vector3d(-0.0141623, -0.0256315, -0.00378005)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_223
                                                        objectName: "joint_223"
                                                        position: Qt.vector3d(-0.035702, -0.193473, -0.0190695)
                                                    }
                                                }
                                                Node {
                                                    id: joint_224
                                                    objectName: "joint_224"
                                                    position: Qt.vector3d(-0.0371212, -0.319851, 0.00834324)
                                                }
                                            }
                                            Node {
                                                id: joint_231
                                                objectName: "joint_231"
                                                position: Qt.vector3d(-0.0612678, 0.0602907, -0.125922)
                                                Node {
                                                    id: joint_232
                                                    objectName: "joint_232"
                                                    position: Qt.vector3d(-0.0230405, -0.0879244, -0.0459773)
                                                    Node {
                                                        id: joint_233
                                                        objectName: "joint_233"
                                                        position: Qt.vector3d(-0.0144934, -0.0763512, -0.0490249)
                                                        Node {
                                                            id: joint_234
                                                            objectName: "joint_234"
                                                            position: Qt.vector3d(-0.00746317, -0.0391666, -0.0262534)
                                                            Node {
                                                                id: joint_235
                                                                objectName: "joint_235"
                                                                position: Qt.vector3d(-0.0088043, -0.0379595, -0.0283635)
                                                                Node {
                                                                    id: joint_236
                                                                    objectName: "joint_236"
                                                                    position: Qt.vector3d(-0.0106505, -0.0368102, -0.0305313)
                                                                    Node {
                                                                        id: joint_237
                                                                        objectName: "joint_237"
                                                                        position: Qt.vector3d(-0.0126879, -0.0358789, -0.0324726)
                                                                        Node {
                                                                            id: joint_238
                                                                            objectName: "joint_238"
                                                                            position: Qt.vector3d(-0.0146022, -0.0353268, -0.0339038)
                                                                            Node {
                                                                                id: joint_239
                                                                                objectName: "joint_239"
                                                                                position: Qt.vector3d(-0.0160797, -0.0353143, -0.0345406)
                                                                                Node {
                                                                                    id: joint_240
                                                                                    objectName: "joint_240"
                                                                                    position: Qt.vector3d(-0.0168062, -0.0360031, -0.0340991)
                                                                                    Node {
                                                                                        id: joint_241
                                                                                        objectName: "joint_241"
                                                                                        position: Qt.vector3d(-0.0164677, -0.0375519, -0.0322955)
                                                                                        Node {
                                                                                            id: joint_242
                                                                                            objectName: "joint_242"
                                                                                            position: Qt.vector3d(-0.0147503, -0.0401241, -0.0288457)
                                                                                            Node {
                                                                                                id: joint_243
                                                                                                objectName: "joint_243"
                                                                                                position: Qt.vector3d(-0.0113398, -0.0438772, -0.0234658)
                                                                                                Node {
                                                                                                    id: joint_244
                                                                                                    objectName: "joint_244"
                                                                                                    position: Qt.vector3d(-0.00592247, -0.0489746, -0.0158719)
                                                                                                    Node {
                                                                                                        id: joint_245
                                                                                                        objectName: "joint_245"
                                                                                                        position: Qt.vector3d(0.00181605, -0.055575, -0.00577974)
                                                                                                        Node {
                                                                                                            id: joint_246
                                                                                                            objectName: "joint_246"
                                                                                                            position: Qt.vector3d(0.0121895, -0.0638402, 0.00709418)
                                                                                                            Node {
                                                                                                                id: joint_247
                                                                                                                objectName: "joint_247"
                                                                                                                position: Qt.vector3d(0.0255121, -0.0739303, 0.0230342)
                                                                                                                Node {
                                                                                                                    id: joint_248
                                                                                                                    objectName: "joint_248"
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
                                                id: joint_249
                                                objectName: "joint_249"
                                                position: Qt.vector3d(0.0612678, 0.0602907, -0.125922)
                                                Node {
                                                    id: joint_250
                                                    objectName: "joint_250"
                                                    position: Qt.vector3d(0.0230405, -0.0879244, -0.0459773)
                                                    Node {
                                                        id: joint_251
                                                        objectName: "joint_251"
                                                        position: Qt.vector3d(0.0144934, -0.0763512, -0.0490249)
                                                        Node {
                                                            id: joint_252
                                                            objectName: "joint_252"
                                                            position: Qt.vector3d(0.00746317, -0.0391666, -0.0262534)
                                                            Node {
                                                                id: joint_253
                                                                objectName: "joint_253"
                                                                position: Qt.vector3d(0.0088043, -0.0379595, -0.0283635)
                                                                Node {
                                                                    id: joint_254
                                                                    objectName: "joint_254"
                                                                    position: Qt.vector3d(0.0106505, -0.0368102, -0.0305313)
                                                                    Node {
                                                                        id: joint_255
                                                                        objectName: "joint_255"
                                                                        position: Qt.vector3d(0.0126879, -0.0358789, -0.0324726)
                                                                        Node {
                                                                            id: joint_256
                                                                            objectName: "joint_256"
                                                                            position: Qt.vector3d(0.0146022, -0.0353268, -0.0339038)
                                                                            Node {
                                                                                id: joint_257
                                                                                objectName: "joint_257"
                                                                                position: Qt.vector3d(0.0160797, -0.0353143, -0.0345406)
                                                                                Node {
                                                                                    id: joint_258
                                                                                    objectName: "joint_258"
                                                                                    position: Qt.vector3d(0.0168062, -0.0360031, -0.0340991)
                                                                                    Node {
                                                                                        id: joint_259
                                                                                        objectName: "joint_259"
                                                                                        position: Qt.vector3d(0.0164677, -0.0375519, -0.0322955)
                                                                                        Node {
                                                                                            id: joint_260
                                                                                            objectName: "joint_260"
                                                                                            position: Qt.vector3d(0.0147503, -0.0401241, -0.0288457)
                                                                                            Node {
                                                                                                id: joint_261
                                                                                                objectName: "joint_261"
                                                                                                position: Qt.vector3d(0.0113398, -0.0438772, -0.0234658)
                                                                                                Node {
                                                                                                    id: joint_262
                                                                                                    objectName: "joint_262"
                                                                                                    position: Qt.vector3d(0.00592247, -0.0489746, -0.0158719)
                                                                                                    Node {
                                                                                                        id: joint_263
                                                                                                        objectName: "joint_263"
                                                                                                        position: Qt.vector3d(-0.00181605, -0.055575, -0.00577974)
                                                                                                        Node {
                                                                                                            id: joint_264
                                                                                                            objectName: "joint_264"
                                                                                                            position: Qt.vector3d(-0.0121895, -0.0638402, 0.00709418)
                                                                                                            Node {
                                                                                                                id: joint_265
                                                                                                                objectName: "joint_265"
                                                                                                                position: Qt.vector3d(-0.0255121, -0.0739303, 0.0230342)
                                                                                                                Node {
                                                                                                                    id: joint_266
                                                                                                                    objectName: "joint_266"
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
                                        id: joint_043
                                        objectName: "joint_043"
                                        position: Qt.vector3d(0.0336929, 0.325156, -0.120704)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_045
                                                objectName: "joint_045"
                                                position: Qt.vector3d(0.154536, -0.0401818, 0.00354466)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_047
                                                        objectName: "joint_047"
                                                        position: Qt.vector3d(0.196575, -0.16091, -0.0169218)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.13105, -0.107273, -0.00102995)
                                                            Node {
                                                                id: joint_052
                                                                objectName: "joint_052"
                                                                position: Qt.vector3d(0.179365, -0.146843, 0.00400286)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.119577, -0.0978949, 0.00266858)
                                                                    Node {
                                                                        id: joint_057
                                                                        objectName: "joint_057"
                                                                        position: Qt.vector3d(0.0375579, -0.0662892, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00978988, -0.0186965, 0.0262928)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0355207, -0.0497758, 0.0408268)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0218666, -0.0299192, 0.0169369)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.109893, -0.0729742, 0.0357303)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.041591, -0.0388094, -0.00236347)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0284696, -0.0213453, -0.00146598)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.113507, -0.0723441, 0.00789641)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0405867, -0.038875, -0.00216248)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0371601, -0.0239865, -0.00141965)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.103648, -0.0713663, -0.0206839)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0401349, -0.0396667, 0.000213683)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0348433, -0.0211939, -0.000416577)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0862008, -0.0760475, -0.0442143)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0341272, -0.0340238, 0.000777125)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0197728, -0.0147521, -0.00015745)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_073
                                                                    objectName: "joint_073"
                                                                    position: Qt.vector3d(0.119577, -0.0978948, 0.00266679)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_053
                                                                objectName: "joint_053"
                                                                position: Qt.vector3d(0.0956613, -0.078316, 0.00213486)
                                                            }
                                                            Node {
                                                                id: joint_054
                                                                objectName: "joint_054"
                                                                position: Qt.vector3d(0.15545, -0.127263, 0.00346914)
                                                            }
                                                            Node {
                                                                id: joint_055
                                                                objectName: "joint_055"
                                                                position: Qt.vector3d(0.215238, -0.176211, 0.00480344)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_074
                                                            objectName: "joint_074"
                                                            position: Qt.vector3d(0.131047, -0.107273, -0.00102995)
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.13105, -0.107273, -0.00102995)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_048
                                                        objectName: "joint_048"
                                                        position: Qt.vector3d(0.10484, -0.0858184, -0.00902499)
                                                    }
                                                    Node {
                                                        id: joint_049
                                                        objectName: "joint_049"
                                                        position: Qt.vector3d(0.170365, -0.139455, -0.0146656)
                                                    }
                                                    Node {
                                                        id: joint_050
                                                        objectName: "joint_050"
                                                        position: Qt.vector3d(0.23589, -0.193092, -0.0203062)
                                                    }
                                                    Node {
                                                        id: joint_267
                                                        objectName: "joint_267"
                                                        position: Qt.vector3d(0.101781, -0.0964219, -0.111083)
                                                        Node {
                                                            id: joint_268
                                                            objectName: "joint_268"
                                                            position: Qt.vector3d(0.0148489, -0.045784, -0.00670658)
                                                            Node {
                                                                id: joint_269
                                                                objectName: "joint_269"
                                                                position: Qt.vector3d(0.0165609, -0.0441429, -0.0118803)
                                                                Node {
                                                                    id: joint_270
                                                                    objectName: "joint_270"
                                                                    position: Qt.vector3d(0.017947, -0.0428132, -0.0160693)
                                                                    Node {
                                                                        id: joint_271
                                                                        objectName: "joint_271"
                                                                        position: Qt.vector3d(0.0190388, -0.0417664, -0.0193687)
                                                                        Node {
                                                                            id: joint_272
                                                                            objectName: "joint_272"
                                                                            position: Qt.vector3d(0.0198675, -0.0409716, -0.0218733)
                                                                            Node {
                                                                                id: joint_273
                                                                                objectName: "joint_273"
                                                                                position: Qt.vector3d(0.0204647, -0.0403991, -0.0236779)
                                                                                Node {
                                                                                    id: joint_274
                                                                                    objectName: "joint_274"
                                                                                    position: Qt.vector3d(0.0208616, -0.0400184, -0.0248775)
                                                                                    Node {
                                                                                        id: joint_275
                                                                                        objectName: "joint_275"
                                                                                        position: Qt.vector3d(0.0210898, -0.0397996, -0.0255671)
                                                                                        Node {
                                                                                            id: joint_276
                                                                                            objectName: "joint_276"
                                                                                            position: Qt.vector3d(0.0211805, -0.0397126, -0.0258414)
                                                                                            Node {
                                                                                                id: joint_277
                                                                                                objectName: "joint_277"
                                                                                                position: Qt.vector3d(0.0211654, -0.0397271, -0.0257954)
                                                                                                Node {
                                                                                                    id: joint_278
                                                                                                    objectName: "joint_278"
                                                                                                    position: Qt.vector3d(0.0210756, -0.0398133, -0.025524)
                                                                                                    Node {
                                                                                                        id: joint_279
                                                                                                        objectName: "joint_279"
                                                                                                        position: Qt.vector3d(0.0209425, -0.0399407, -0.0251222)
                                                                                                        Node {
                                                                                                            id: joint_280
                                                                                                            objectName: "joint_280"
                                                                                                            position: Qt.vector3d(0.0207979, -0.0400797, -0.0246848)
                                                                                                            Node {
                                                                                                                id: joint_281
                                                                                                                objectName: "joint_281"
                                                                                                                position: Qt.vector3d(0.0206727, -0.0401996, -0.0243066)
                                                                                                                Node {
                                                                                                                    id: joint_282
                                                                                                                    objectName: "joint_282"
                                                                                                                    position: Qt.vector3d(0.0205986, -0.0402707, -0.0240828)
                                                                                                                    Node {
                                                                                                                        id: joint_283
                                                                                                                        objectName: "joint_283"
                                                                                                                        position: Qt.vector3d(0.0206069, -0.0402628, -0.0241079)
                                                                                                                        Node {
                                                                                                                            id: joint_284
                                                                                                                            objectName: "joint_284"
                                                                                                                            position: Qt.vector3d(0.0207291, -0.0401453, -0.0244772)
                                                                                                                            Node {
                                                                                                                                id: joint_285
                                                                                                                                objectName: "joint_285"
                                                                                                                                position: Qt.vector3d(0.0209966, -0.0398889, -0.0252853)
                                                                                                                                Node {
                                                                                                                                    id: joint_286
                                                                                                                                    objectName: "joint_286"
                                                                                                                                    position: Qt.vector3d(0.0214406, -0.039463, -0.0266273)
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
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.154537, -0.0401818, 0.00354643)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_077
                                        objectName: "joint_077"
                                        position: Qt.vector3d(-0.0336929, 0.325156, -0.120704)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_079
                                                objectName: "joint_079"
                                                position: Qt.vector3d(-0.154536, -0.0401818, 0.00354643)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_081
                                                        objectName: "joint_081"
                                                        position: Qt.vector3d(-0.196575, -0.16091, -0.0169229)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.13105, -0.107273, -0.00103066)
                                                            Node {
                                                                id: joint_086
                                                                objectName: "joint_086"
                                                                position: Qt.vector3d(-0.179365, -0.146843, 0.00400392)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.119577, -0.0978949, 0.00266928)
                                                                    Node {
                                                                        id: joint_091
                                                                        objectName: "joint_091"
                                                                        position: Qt.vector3d(-0.037559, -0.0662894, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00978981, -0.0186965, 0.0262929)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0355207, -0.0497758, 0.0408286)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0218666, -0.0299188, 0.0169351)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.109893, -0.0729742, 0.0357304)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.041591, -0.0388094, -0.00236347)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0284696, -0.0213453, -0.00146597)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.113508, -0.0723438, 0.00789645)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0405849, -0.0388753, -0.00216252)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0371603, -0.0239865, -0.00141785)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.103648, -0.0713663, -0.0206839)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0401347, -0.0396667, 0.000215428)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0348449, -0.0211935, -0.000416287)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0862007, -0.0760475, -0.0442125)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0341272, -0.0340238, 0.000777159)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.019775, -0.0147517, -0.00015871)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_107
                                                                    objectName: "joint_107"
                                                                    position: Qt.vector3d(-0.119577, -0.0978948, 0.00266927)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_087
                                                                objectName: "joint_087"
                                                                position: Qt.vector3d(-0.0956613, -0.078316, 0.00213543)
                                                            }
                                                            Node {
                                                                id: joint_088
                                                                objectName: "joint_088"
                                                                position: Qt.vector3d(-0.15545, -0.127263, 0.00347007)
                                                            }
                                                            Node {
                                                                id: joint_089
                                                                objectName: "joint_089"
                                                                position: Qt.vector3d(-0.215238, -0.176211, 0.00480471)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_108
                                                            objectName: "joint_108"
                                                            position: Qt.vector3d(-0.13105, -0.107273, -0.00103066)
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.13105, -0.107273, -0.00102886)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_082
                                                        objectName: "joint_082"
                                                        position: Qt.vector3d(-0.10484, -0.0858184, -0.00902555)
                                                    }
                                                    Node {
                                                        id: joint_083
                                                        objectName: "joint_083"
                                                        position: Qt.vector3d(-0.170365, -0.139455, -0.0146665)
                                                    }
                                                    Node {
                                                        id: joint_084
                                                        objectName: "joint_084"
                                                        position: Qt.vector3d(-0.23589, -0.193092, -0.0203075)
                                                    }
                                                    Node {
                                                        id: joint_287
                                                        objectName: "joint_287"
                                                        position: Qt.vector3d(-0.101781, -0.0964225, -0.111085)
                                                        Node {
                                                            id: joint_288
                                                            objectName: "joint_288"
                                                            position: Qt.vector3d(-0.0148489, -0.0457835, -0.00670663)
                                                            Node {
                                                                id: joint_289
                                                                objectName: "joint_289"
                                                                position: Qt.vector3d(-0.0165609, -0.0441429, -0.0118803)
                                                                Node {
                                                                    id: joint_290
                                                                    objectName: "joint_290"
                                                                    position: Qt.vector3d(-0.017947, -0.0428132, -0.0160693)
                                                                    Node {
                                                                        id: joint_291
                                                                        objectName: "joint_291"
                                                                        position: Qt.vector3d(-0.0190388, -0.0417664, -0.0193687)
                                                                        Node {
                                                                            id: joint_292
                                                                            objectName: "joint_292"
                                                                            position: Qt.vector3d(-0.0198675, -0.0409716, -0.0218733)
                                                                            Node {
                                                                                id: joint_293
                                                                                objectName: "joint_293"
                                                                                position: Qt.vector3d(-0.0204647, -0.0403991, -0.0236779)
                                                                                Node {
                                                                                    id: joint_294
                                                                                    objectName: "joint_294"
                                                                                    position: Qt.vector3d(-0.0208616, -0.0400184, -0.0248775)
                                                                                    Node {
                                                                                        id: joint_295
                                                                                        objectName: "joint_295"
                                                                                        position: Qt.vector3d(-0.0210898, -0.0397996, -0.0255671)
                                                                                        Node {
                                                                                            id: joint_296
                                                                                            objectName: "joint_296"
                                                                                            position: Qt.vector3d(-0.0211805, -0.0397126, -0.0258414)
                                                                                            Node {
                                                                                                id: joint_297
                                                                                                objectName: "joint_297"
                                                                                                position: Qt.vector3d(-0.0211654, -0.0397271, -0.0257954)
                                                                                                Node {
                                                                                                    id: joint_298
                                                                                                    objectName: "joint_298"
                                                                                                    position: Qt.vector3d(-0.0210756, -0.0398133, -0.025524)
                                                                                                    Node {
                                                                                                        id: joint_299
                                                                                                        objectName: "joint_299"
                                                                                                        position: Qt.vector3d(-0.0209425, -0.0399407, -0.0251222)
                                                                                                        Node {
                                                                                                            id: joint_300
                                                                                                            objectName: "joint_300"
                                                                                                            position: Qt.vector3d(-0.0207979, -0.0400797, -0.0246848)
                                                                                                            Node {
                                                                                                                id: joint_301
                                                                                                                objectName: "joint_301"
                                                                                                                position: Qt.vector3d(-0.0206727, -0.0401996, -0.0243066)
                                                                                                                Node {
                                                                                                                    id: joint_302
                                                                                                                    objectName: "joint_302"
                                                                                                                    position: Qt.vector3d(-0.0205986, -0.0402707, -0.0240828)
                                                                                                                    Node {
                                                                                                                        id: joint_303
                                                                                                                        objectName: "joint_303"
                                                                                                                        position: Qt.vector3d(-0.0206069, -0.0402628, -0.0241079)
                                                                                                                        Node {
                                                                                                                            id: joint_304
                                                                                                                            objectName: "joint_304"
                                                                                                                            position: Qt.vector3d(-0.0207291, -0.0401453, -0.0244772)
                                                                                                                            Node {
                                                                                                                                id: joint_305
                                                                                                                                objectName: "joint_305"
                                                                                                                                position: Qt.vector3d(-0.0209966, -0.0398889, -0.0252853)
                                                                                                                                Node {
                                                                                                                                    id: joint_306
                                                                                                                                    objectName: "joint_306"
                                                                                                                                    position: Qt.vector3d(-0.0214406, -0.039463, -0.0266273)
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
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.154536, -0.0401818, 0.00354643)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_111
                                        objectName: "joint_111"
                                        position: Qt.vector3d(0.0868857, 0.289906, -0.0089625)
                                    }
                                    Node {
                                        id: joint_112
                                        objectName: "joint_112"
                                        position: Qt.vector3d(0.108056, 0.391118, -0.125116)
                                    }
                                    Node {
                                        id: joint_113
                                        objectName: "joint_113"
                                        position: Qt.vector3d(-0.108057, 0.39112, -0.125116)
                                    }
                                    Node {
                                        id: joint_114
                                        objectName: "joint_114"
                                        position: Qt.vector3d(-1.07143e-07, 0.391029, -0.192588)
                                    }
                                    Node {
                                        id: joint_184
                                        objectName: "joint_184"
                                        position: Qt.vector3d(0, 0.106115, -0.0723927)
                                        Node {
                                            id: joint_185
                                            objectName: "joint_185"
                                            position: Qt.vector3d(0.0853276, 0.0793195, 0.080529)
                                        }
                                        Node {
                                            id: joint_188
                                            objectName: "joint_188"
                                            position: Qt.vector3d(0.0888048, -0.0650014, 0.0673942)
                                            Node {
                                                id: joint_189
                                                objectName: "joint_189"
                                                position: Qt.vector3d(0.0270168, 0.01004, 0.12843)
                                            }
                                        }
                                        Node {
                                            id: joint_190
                                            objectName: "joint_190"
                                            position: Qt.vector3d(-0.0853276, 0.0793195, 0.080529)
                                        }
                                        Node {
                                            id: joint_193
                                            objectName: "joint_193"
                                            position: Qt.vector3d(-0.0888048, -0.0650014, 0.0673942)
                                            Node {
                                                id: joint_194
                                                objectName: "joint_194"
                                                position: Qt.vector3d(-0.0270169, 0.01004, 0.12843)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_186
                                        objectName: "joint_186"
                                        position: Qt.vector3d(0.112184, 0.183804, 0.12252)
                                        Node {
                                            id: joint_187
                                            objectName: "joint_187"
                                            position: Qt.vector3d(0.0032164, -0.132639, 0.00180158)
                                        }
                                    }
                                    Node {
                                        id: joint_191
                                        objectName: "joint_191"
                                        position: Qt.vector3d(-0.112184, 0.183804, 0.12252)
                                        Node {
                                            id: joint_192
                                            objectName: "joint_192"
                                            position: Qt.vector3d(-0.00321645, -0.132639, 0.00180158)
                                        }
                                    }
                                }
                                Node {
                                    id: joint_041
                                    objectName: "joint_041"
                                    position: Qt.vector3d(-0.00578214, 0.0574593, -0.160413)
                                    Node {
                                        id: joint_042
                                        objectName: "joint_042"
                                        position: Qt.vector3d(0.128677, -0.0124836, -0.00306607)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: joint_178
                objectName: "joint_178"
                position: Qt.vector3d(-0.226354, 0, -0.0565124)
                Node {
                    id: joint_179
                    objectName: "joint_179"
                    position: Qt.vector3d(0, 0.257856, 0)
                    Node {
                        id: joint_180
                        objectName: "joint_180"
                        position: Qt.vector3d(0.025581, -0.205148, 0.200542)
                    }
                }
            }
            Node {
                id: joint_181
                objectName: "joint_181"
                position: Qt.vector3d(0.226354, 0, -0.0565124)
                Node {
                    id: joint_182
                    objectName: "joint_182"
                    position: Qt.vector3d(0, 0.257856, 0)
                    Node {
                        id: joint_183
                        objectName: "joint_183"
                        position: Qt.vector3d(-0.025581, -0.205148, 0.200542)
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
            skin: skin638
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget475,
                happy_eyes_morphtarget476,
                focus_eyes_morphtarget477,
                talk_open_morphtarget478,
                laugh_morphtarget479,
                smile_morphtarget,
                talk_wide_morphtarget,
                talk_round_morphtarget
            ]
        }
        Model {
            id: part_1
            objectName: "part_1"
            source: "meshes/part_1_mesh.mesh"
            skin: skin638
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget,
                laugh_morphtarget,
                smile_morphtarget492,
                talk_wide_morphtarget493,
                talk_round_morphtarget494
            ]
        }
        Model {
            id: cutout_2
            objectName: "cutout_2"
            source: "meshes/cutout_2_mesh.mesh"
            skin: skin638
            materials: [
                cutout_2_material
            ]
            morphTargets: [
                blink_morphtarget499,
                happy_eyes_morphtarget500,
                focus_eyes_morphtarget501,
                talk_open_morphtarget502,
                laugh_morphtarget503,
                smile_morphtarget504,
                talk_wide_morphtarget505,
                talk_round_morphtarget506
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin638
            materials: [
                part_3_material
            ]
            morphTargets: [
                blink_morphtarget511,
                happy_eyes_morphtarget512,
                focus_eyes_morphtarget513,
                talk_open_morphtarget514,
                laugh_morphtarget515,
                smile_morphtarget516,
                talk_wide_morphtarget517,
                talk_round_morphtarget518
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin638
            materials: [
                part_4_material
            ]
            morphTargets: [
                blink_morphtarget523,
                happy_eyes_morphtarget524,
                focus_eyes_morphtarget525,
                talk_open_morphtarget526,
                laugh_morphtarget527,
                smile_morphtarget528,
                talk_wide_morphtarget529,
                talk_round_morphtarget530
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin638
            materials: [
                part_5_material
            ]
        }
        Model {
            id: blend_6
            objectName: "blend_6"
            source: "meshes/blend_6_mesh.mesh"
            skin: skin638
            materials: [
                blend_6_material
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin638
            materials: [
                part_7_material
            ]
            morphTargets: [
                blink_morphtarget543,
                happy_eyes_morphtarget544,
                focus_eyes_morphtarget545,
                talk_open_morphtarget546,
                laugh_morphtarget547,
                smile_morphtarget548,
                talk_wide_morphtarget549,
                talk_round_morphtarget550
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin638
            materials: [
                part_8_material
            ]
            morphTargets: [
                blink_morphtarget555,
                happy_eyes_morphtarget556,
                focus_eyes_morphtarget557,
                talk_open_morphtarget558,
                laugh_morphtarget559,
                smile_morphtarget560,
                talk_wide_morphtarget561,
                talk_round_morphtarget562
            ]
        }
        Model {
            id: blend_9
            objectName: "blend_9"
            source: "meshes/blend_9_mesh.mesh"
            skin: skin638
            materials: [
                blend_9_material
            ]
            morphTargets: [
                blink_morphtarget567,
                happy_eyes_morphtarget568,
                focus_eyes_morphtarget569,
                talk_open_morphtarget570,
                laugh_morphtarget571,
                smile_morphtarget572,
                talk_wide_morphtarget573,
                talk_round_morphtarget574
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin638
            materials: [
                part_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin638
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin638
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin638
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin638
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin638
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin638
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin638
            materials: [
                part_17_material
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin638
            materials: [
                part_18_material
            ]
        }
        Model {
            id: blend_19
            objectName: "blend_19"
            source: "meshes/blend_19_mesh.mesh"
            skin: skin638
            materials: [
                blend_19_material
            ]
        }
        Model {
            id: part_20
            objectName: "part_20"
            source: "meshes/part_20_mesh.mesh"
            skin: skin638
            materials: [
                part_20_material
            ]
        }
        Model {
            id: part_21
            objectName: "part_21"
            source: "meshes/part_21_mesh.mesh"
            skin: skin638
            materials: [
                part_21_material
            ]
        }
        Model {
            id: part_22
            objectName: "part_22"
            source: "meshes/part_22_mesh.mesh"
            skin: skin638
            materials: [
                part_22_material
            ]
        }
        Model {
            id: part_23
            objectName: "part_23"
            source: "meshes/part_23_mesh.mesh"
            skin: skin638
            materials: [
                part_23_material
            ]
        }
    }

    // Animations:
}
