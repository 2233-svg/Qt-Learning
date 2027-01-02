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

    readonly property var rigHairChains: [[joint_028, joint_029], [joint_044, joint_045], [joint_015, joint_016]]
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
    property real morph_blink: 0
    property real morph_happy_eyes: 0
    property real morph_focus_eyes: 0
    property real morph_talk_open: 0
    property real morph_laugh: 0
    property real morph_smile: 0
    property real morph_talk_wide: 0
    property real morph_talk_round: 0
    property real avatarCenter: 1.361949
    property real avatarHeight: 3.104230
    property real avatarWidth: 1.713264

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData619: "maps/textureData619.png"
    property url textureData637: "maps/textureData637.png"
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
        source: node.textureData619
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData637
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
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget508
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget509
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget510
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget511
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget512
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget513
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget514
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
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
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
    OfficialRampMaterial {
        id: part_4_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget535
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget536
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget537
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget538
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget539
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget540
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget541
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget542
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
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget547
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget548
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget549
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget550
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget551
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget552
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget553
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget554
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
    MorphTarget {
        id: blink_morphtarget559
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget560
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget561
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget562
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget563
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget564
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget565
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget566
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_7_material
        objectName: "cutout_7"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget571
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget572
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget573
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget574
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget575
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget576
        objectName: "smile"
        weight: node.morph_smile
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
    PrincipledMaterial {
        id: cutout_8_material
        objectName: "cutout_8"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget583
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget584
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget585
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget586
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget587
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget588
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget589
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget590
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_9_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget595
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget596
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget597
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget598
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget599
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget600
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget601
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget602
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_10_material
        objectName: "cutout_10"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget607
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget608
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget609
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget610
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget611
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget612
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget613
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget614
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.983, 0.947, 0.940)
        shadowFloor: 0.775
        specularAmount: 0.020
        rimAmount: 0.023
        colorContrast: 1.032
        colorSaturation: 1.024
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.928, 0.974, 0.995)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.983, 0.947, 0.940)
        shadowFloor: 0.775
        specularAmount: 0.020
        rimAmount: 0.023
        colorContrast: 1.032
        colorSaturation: 1.024
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.928, 0.974, 0.995)
        roughnessValue: 0.560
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
        grade: Qt.vector3d(1.095, 1.100, 1.115)
        shadowFloor: 0.778
        specularAmount: 0.105
        rimAmount: 0.067
        colorContrast: 1.117
        colorSaturation: 1.095
        brightnessLift: 0.002
        emissiveFloor: 0.059
        rimPower: 2.550
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.892, 0.960, 0.993)
        roughnessValue: 0.420
    }
    MorphTarget {
        id: blink_morphtarget495
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.067
        rimAmount: 0.042
        colorContrast: 1.105
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.400, 0.780, 0.960)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.958, 0.985, 0.997)
        roughnessValue: 0.599
    }
    Skin {
        id: skin646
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
            joint_013,
            joint_014,
            joint_015,
            joint_016,
            joint_017,
            joint_018,
            joint_019,
            joint_020,
            joint_021,
            joint_022,
            joint_023,
            joint_024,
            joint_025,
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
            joint_044,
            joint_045,
            joint_046,
            joint_047,
            eye_r,
            joint_049,
            eye_l,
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
            clavicle_l,
            joint_117,
            upper_arm_l,
            joint_119,
            joint_120,
            joint_121,
            joint_122,
            forearm_l,
            joint_124,
            joint_125,
            joint_126,
            joint_127,
            wrist_l,
            joint_129,
            thumb_base_l,
            thumb_middle_l,
            thumb_tip_l,
            joint_133,
            index_base_l,
            index_middle_l,
            index_tip_l,
            joint_137,
            middle_base_l,
            middle_middle_l,
            middle_tip_l,
            joint_141,
            ring_base_l,
            ring_middle_l,
            ring_tip_l,
            joint_145,
            pinky_base_l,
            pinky_middle_l,
            pinky_tip_l,
            joint_149,
            joint_150,
            joint_151,
            joint_152,
            joint_153,
            clavicle_r,
            joint_155,
            upper_arm_r,
            joint_157,
            joint_158,
            joint_159,
            joint_160,
            forearm_r,
            joint_162,
            joint_163,
            joint_164,
            joint_165,
            wrist_r,
            joint_167,
            thumb_base_r,
            thumb_middle_r,
            thumb_tip_r,
            joint_171,
            index_base_r,
            index_middle_r,
            index_tip_r,
            joint_175,
            middle_base_r,
            middle_middle_r,
            middle_tip_r,
            joint_179,
            ring_base_r,
            ring_middle_r,
            ring_tip_r,
            joint_183,
            pinky_base_r,
            pinky_middle_r,
            pinky_tip_r,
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
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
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
            joint_466,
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
            joint_478,
            thigh_r,
            knee_r,
            ankle_r,
            joint_482,
            thigh_l,
            knee_l,
            ankle_l,
            joint_486
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.24695, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.24695, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.58624, 0, 0, 1, 0.0360919, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.38975e-23, 0, 1, 0, -1.57103, 0, 0, 1, -0.0305981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.12842e-07, 0, 1, 0, -1.58088, 0, 0, 1, -0.0320305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.32569e-07, 0, 1, 0, -1.7321, 0, 0, 1, -0.0400112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -5.53605e-07, 0, 1, 0, -1.89236, 0, 0, 1, -0.0405184, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -9.45235e-07, 0, 1, 0, -2.21621, 0, 0, 1, 0.0413133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.10691e-06, 0, 1, 0, -2.32743, 0, 0, 1, 0.0354074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.88828, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126691, 0, 1, 0, -2.54519, 0, 0, 1, -0.0553323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.142135, 0, 1, 0, -2.45933, 0, 0, 1, -0.0532428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111451, 0, 1, 0, -2.36592, 0, 0, 1, -0.0532428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.110523, 0, 1, 0, -2.6191, 0, 0, 1, 0.0912091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15272, 0, 1, 0, -2.51095, 0, 0, 1, 0.137801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136635, 0, 1, 0, -2.39309, 0, 0, 1, 0.144339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11147, 0, 1, 0, -2.27375, 0, 0, 1, 0.138798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0232662, 0, 1, 0, -2.57866, 0, 0, 1, -0.118572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0299791, 0, 1, 0, -2.50418, 0, 0, 1, -0.140489, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0299791, 0, 1, 0, -2.42611, 0, 0, 1, -0.134986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.079729, 0, 1, 0, -2.56119, 0, 0, 1, -0.102823, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101089, 0, 1, 0, -2.49806, 0, 0, 1, -0.103537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0987723, 0, 1, 0, -2.42638, 0, 0, 1, -0.0897296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14023, 0, 1, 0, -2.40542, 0, 0, 1, 0.0588539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192955, 0, 1, 0, -2.38861, 0, 0, 1, 0.0919321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.23763, 0, 1, 0, -2.37257, 0, 0, 1, 0.140276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.31965e-06, 0, 1, 0, -2.58302, 0, 0, 1, 0.200492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.04642e-06, 0, 1, 0, -2.40175, 0, 0, 1, 0.200192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.77038e-07, 0, 1, 0, -2.27056, 0, 0, 1, 0.146777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.13498e-06, 0, 1, 0, -2.52698, 0, 0, 1, 0.217283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.71054e-07, 0, 1, 0, -2.40771, 0, 0, 1, 0.210096, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.71054e-07, 0, 1, 0, -2.31804, 0, 0, 1, 0.210096, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0292462, 0, 1, 0, -2.62941, 0, 0, 1, 0.142905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0323513, 0, 1, 0, -2.52584, 0, 0, 1, 0.220358, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0184703, 0, 1, 0, -2.43128, 0, 0, 1, 0.229486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133996, 0, 1, 0, -2.51239, 0, 0, 1, -0.0190441, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139954, 0, 1, 0, -2.43399, 0, 0, 1, -0.0199503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.125969, 0, 1, 0, -2.34959, 0, 0, 1, -0.0170774, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110426, 0, 1, 0, -2.28538, 0, 0, 1, -0.010235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0978273, 0, 1, 0, -2.63686, 0, 0, 1, -0.0683837, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.097836, 0, 1, 0, -2.63686, 0, 0, 1, -0.0683836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.76437e-06, 0, 1, 0, -2.66281, 0, 0, 1, -0.086626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110522, 0, 1, 0, -2.6191, 0, 0, 1, 0.0912091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152719, 0, 1, 0, -2.51095, 0, 0, 1, 0.137801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136633, 0, 1, 0, -2.3931, 0, 0, 1, 0.144339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136633, 0, 1, 0, -2.2807, 0, 0, 1, 0.144339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0489917, 0, 1, 0, -2.3988, 0, 0, 1, -0.00956225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0617575, 0, 1, 0, -2.40093, 0, 0, 1, -0.0735215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0489883, 0, 1, 0, -2.3988, 0, 0, 1, -0.00956231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0617672, 0, 1, 0, -2.40093, 0, 0, 1, -0.0735214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0137989, 0, 1, 0, -2.31892, 0, 0, 1, -0.0671515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.39691e-06, 0, 1, 0, -2.32007, 0, 0, 1, -0.0671515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0137944, 0, 1, 0, -2.31892, 0, 0, 1, -0.0671516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.013599, 0, 1, 0, -2.31853, 0, 0, 1, -0.100855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0108168, 0, 1, 0, -2.31927, 0, 0, 1, -0.103707, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00758738, 0, 1, 0, -2.31981, 0, 0, 1, -0.106074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00396072, 0, 1, 0, -2.32016, 0, 0, 1, -0.107879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00209e-08, 0, 1, 0, -2.3203, 0, 0, 1, -0.108644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0039607, 0, 1, 0, -2.32016, 0, 0, 1, -0.107879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00758736, 0, 1, 0, -2.31981, 0, 0, 1, -0.106074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0108168, 0, 1, 0, -2.31927, 0, 0, 1, -0.103707, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.013599, 0, 1, 0, -2.31853, 0, 0, 1, -0.100855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.013599, 0, 1, 0, -2.3185, 0, 0, 1, -0.100855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0107131, 0, 1, 0, -2.3182, 0, 0, 1, -0.103581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00745921, 0, 1, 0, -2.31824, 0, 0, 1, -0.105879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00389129, 0, 1, 0, -2.31844, 0, 0, 1, -0.107632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.99976e-09, 0, 1, 0, -2.31856, 0, 0, 1, -0.108383, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00389127, 0, 1, 0, -2.31844, 0, 0, 1, -0.107632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00745919, 0, 1, 0, -2.31824, 0, 0, 1, -0.105879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0107131, 0, 1, 0, -2.3182, 0, 0, 1, -0.103581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.013599, 0, 1, 0, -2.3185, 0, 0, 1, -0.100855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.01727e-08, 0, 1, 0, -2.33477, 0, 0, 1, 0.00429882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0258235, 0, 1, 0, -2.44971, 0, 0, 1, -0.113935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0684706, 0, 1, 0, -2.45794, 0, 0, 1, -0.104202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106395, 0, 1, 0, -2.45437, 0, 0, 1, -0.0819032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0258234, 0, 1, 0, -2.44971, 0, 0, 1, -0.113935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0684706, 0, 1, 0, -2.45794, 0, 0, 1, -0.104202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106395, 0, 1, 0, -2.45437, 0, 0, 1, -0.0819032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.15897e-08, 0, 1, 0, -2.44971, 0, 0, 1, -0.118138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.32222e-06, 0, 1, 0, -2.32675, 0, 0, 1, -0.0170091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.32222e-06, 0, 1, 0, -2.32675, 0, 0, 1, -0.0331146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.32222e-06, 0, 1, 0, -2.32647, 0, 0, 1, -0.0492175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.32222e-06, 0, 1, 0, -2.3259, 0, 0, 1, -0.065313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.32223e-06, 0, 1, 0, -2.32505, 0, 0, 1, -0.0813961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0651267, 0, 1, 0, -2.42116, 0, 0, 1, 0.0362593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0392032, 0, 1, 0, -2.40009, 0, 0, 1, -0.0834174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0498889, 0, 1, 0, -2.41299, 0, 0, 1, -0.0859518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0679205, 0, 1, 0, -2.41836, 0, 0, 1, -0.0849607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.085917, 0, 1, 0, -2.42064, 0, 0, 1, -0.0798413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101932, 0, 1, 0, -2.41979, 0, 0, 1, -0.0702134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0944437, 0, 1, 0, -2.39694, 0, 0, 1, -0.0686963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0766407, 0, 1, 0, -2.38337, 0, 0, 1, -0.0733364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0530043, 0, 1, 0, -2.38434, 0, 0, 1, -0.0788478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0651267, 0, 1, 0, -2.42116, 0, 0, 1, 0.0362593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0392032, 0, 1, 0, -2.40009, 0, 0, 1, -0.0834174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0498889, 0, 1, 0, -2.41299, 0, 0, 1, -0.0859518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0679204, 0, 1, 0, -2.41836, 0, 0, 1, -0.0849607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.085917, 0, 1, 0, -2.42064, 0, 0, 1, -0.0798413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101932, 0, 1, 0, -2.41979, 0, 0, 1, -0.0702134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0944436, 0, 1, 0, -2.39694, 0, 0, 1, -0.0686963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0766407, 0, 1, 0, -2.38337, 0, 0, 1, -0.0733364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0530043, 0, 1, 0, -2.38434, 0, 0, 1, -0.0788478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0656566, 0, 1, 0, -2.43537, 0, 0, 1, -0.0967174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0296933, 0, 1, 0, -2.42232, 0, 0, 1, -0.100265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.18012e-06, 0, 1, 0, -2.30997, 0, 0, 1, -0.0841566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0695212, 0, 1, 0, -2.36115, 0, 0, 1, -0.0840833, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0768803, 0, 1, 0, -2.31918, 0, 0, 1, -0.0697711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0695212, 0, 1, 0, -2.36115, 0, 0, 1, -0.0840833, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0656566, 0, 1, 0, -2.43537, 0, 0, 1, -0.0967174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0296933, 0, 1, 0, -2.42232, 0, 0, 1, -0.100265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.22569e-06, 0, 1, 0, -2.36883, 0, 0, 1, -0.133759, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.34076e-06, 0, 1, 0, -2.33411, 0, 0, 1, -0.0879337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0768803, 0, 1, 0, -2.31918, 0, 0, 1, -0.0697711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0266252, 0, 1, 0, -2.17171, 0, 0, 1, 0.0474333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0266252, 0, 1, 0, -2.17171, 0, 0, 1, 0.0474333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162831, 0, 1, 0, -2.13158, 0, 0, 1, 0.0493344, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162831, 0, 1, 0, -2.13158, 0, 0, 1, 0.0493344, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.339917, 0, 1, 0, -1.98512, 0, 0, 1, 0.0538683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.257277, 0, 1, 0, -2.05347, 0, 0, 1, 0.0517525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316305, 0, 1, 0, -2.00465, 0, 0, 1, 0.0532637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.375334, 0, 1, 0, -1.95583, 0, 0, 1, 0.054775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.457974, 0, 1, 0, -1.88748, 0, 0, 1, 0.0624707, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.618051, 0, 1, 0, -1.75506, 0, 0, 1, 0.0547824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.531182, 0, 1, 0, -1.82692, 0, 0, 1, 0.0589546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.596231, 0, 1, 0, -1.77311, 0, 0, 1, 0.0558304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.66128, 0, 1, 0, -1.7193, 0, 0, 1, 0.0527061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.724769, 0, 1, 0, -1.66678, 0, 0, 1, 0.0496568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.754492, 0, 1, 0, -1.60542, 0, 0, 1, 0.0496568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.730442, 0, 1, 0, -1.65076, 0, 0, 1, 0.0306065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.760955, 0, 1, 0, -1.60754, 0, 0, 1, -0.00432638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.784222, 0, 1, 0, -1.57321, 0, 0, 1, -0.0185654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.801028, 0, 1, 0, -1.54873, 0, 0, 1, -0.0334999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.821742, 0, 1, 0, -1.59818, 0, 0, 1, 0.0185281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.862198, 0, 1, 0, -1.56589, 0, 0, 1, 0.0209841, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.888552, 0, 1, 0, -1.54713, 0, 0, 1, 0.0224191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.909264, 0, 1, 0, -1.53598, 0, 0, 1, 0.023736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.822663, 0, 1, 0, -1.60426, 0, 0, 1, 0.0444567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.864397, 0, 1, 0, -1.56849, 0, 0, 1, 0.0451042, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.894754, 0, 1, 0, -1.54609, 0, 0, 1, 0.0455259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.923054, 0, 1, 0, -1.53629, 0, 0, 1, 0.0455257, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.81587, 0, 1, 0, -1.60222, 0, 0, 1, 0.0693662, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.854104, 0, 1, 0, -1.56955, 0, 0, 1, 0.0683918, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.883786, 0, 1, 0, -1.54901, 0, 0, 1, 0.0678349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.909928, 0, 1, 0, -1.53879, 0, 0, 1, 0.0669372, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.795828, 0, 1, 0, -1.5997, 0, 0, 1, 0.0880468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.828036, 0, 1, 0, -1.57296, 0, 0, 1, 0.0879774, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.847516, 0, 1, 0, -1.55793, 0, 0, 1, 0.0879697, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.875031, 0, 1, 0, -1.54515, 0, 0, 1, 0.0864567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140058, 0, 1, 0, -2.20013, 0, 0, 1, 0.0686608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145341, 0, 1, 0, -2.15372, 0, 0, 1, 0.124016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.148386, 0, 1, 0, -2.17836, 0, 0, 1, 0.0136035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0266236, 0, 1, 0, -2.17171, 0, 0, 1, 0.0474333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0266236, 0, 1, 0, -2.17171, 0, 0, 1, 0.0474333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162829, 0, 1, 0, -2.13158, 0, 0, 1, 0.0493339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162829, 0, 1, 0, -2.13158, 0, 0, 1, 0.0493339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.339916, 0, 1, 0, -1.98512, 0, 0, 1, 0.0535534, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.257275, 0, 1, 0, -2.05347, 0, 0, 1, 0.0515843, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.316304, 0, 1, 0, -2.00465, 0, 0, 1, 0.0529908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.375333, 0, 1, 0, -1.95583, 0, 0, 1, 0.0543973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.457973, 0, 1, 0, -1.88748, 0, 0, 1, 0.0624695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.61805, 0, 1, 0, -1.75506, 0, 0, 1, 0.0547807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.53118, 0, 1, 0, -1.82692, 0, 0, 1, 0.0589532, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.596229, 0, 1, 0, -1.77311, 0, 0, 1, 0.0558288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.661279, 0, 1, 0, -1.7193, 0, 0, 1, 0.0527044, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.724768, 0, 1, 0, -1.66679, 0, 0, 1, 0.0496549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.754491, 0, 1, 0, -1.60542, 0, 0, 1, 0.0496549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.730442, 0, 1, 0, -1.65077, 0, 0, 1, 0.0306046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.760955, 0, 1, 0, -1.60754, 0, 0, 1, -0.00432844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.784222, 0, 1, 0, -1.57321, 0, 0, 1, -0.0185676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.801027, 0, 1, 0, -1.54874, 0, 0, 1, -0.0335021, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.821742, 0, 1, 0, -1.59818, 0, 0, 1, 0.0185259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.862198, 0, 1, 0, -1.56589, 0, 0, 1, 0.0209818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.888552, 0, 1, 0, -1.54713, 0, 0, 1, 0.0224167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.909264, 0, 1, 0, -1.53598, 0, 0, 1, 0.0237336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.822663, 0, 1, 0, -1.60426, 0, 0, 1, 0.0444545, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.864397, 0, 1, 0, -1.56849, 0, 0, 1, 0.0451019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.894754, 0, 1, 0, -1.54609, 0, 0, 1, 0.0455235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.923053, 0, 1, 0, -1.5363, 0, 0, 1, 0.0455233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.815869, 0, 1, 0, -1.60222, 0, 0, 1, 0.069364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.854104, 0, 1, 0, -1.56955, 0, 0, 1, 0.0683895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.883786, 0, 1, 0, -1.54902, 0, 0, 1, 0.0678325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.909928, 0, 1, 0, -1.5388, 0, 0, 1, 0.0669349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.795828, 0, 1, 0, -1.5997, 0, 0, 1, 0.0880446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.828036, 0, 1, 0, -1.57296, 0, 0, 1, 0.0879751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.847516, 0, 1, 0, -1.55793, 0, 0, 1, 0.0879674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.875031, 0, 1, 0, -1.54515, 0, 0, 1, 0.0864544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140056, 0, 1, 0, -2.20013, 0, 0, 1, 0.0686607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145336, 0, 1, 0, -2.15372, 0, 0, 1, 0.124016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.148388, 0, 1, 0, -2.17836, 0, 0, 1, 0.0136035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144049, 0, 1, 0, -1.81169, 0, 0, 1, -0.0774199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178922, 0, 1, 0, -1.76584, 0, 0, 1, -0.0709504, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20354, 0, 1, 0, -1.73482, 0, 0, 1, -0.0340739, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0991597, 0, 1, 0, -1.86899, 0, 0, 1, 0.0736553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123264, 0, 1, 0, -1.81844, 0, 0, 1, 0.0636925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156999, 0, 1, 0, -1.77655, 0, 0, 1, 0.055109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203186, 0, 1, 0, -1.73387, 0, 0, 1, 0.0214828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144051, 0, 1, 0, -1.81169, 0, 0, 1, -0.0774199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178924, 0, 1, 0, -1.76584, 0, 0, 1, -0.0709503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203542, 0, 1, 0, -1.73482, 0, 0, 1, -0.0340736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0991538, 0, 1, 0, -1.86899, 0, 0, 1, 0.0736553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123258, 0, 1, 0, -1.81844, 0, 0, 1, 0.0636928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156993, 0, 1, 0, -1.77656, 0, 0, 1, 0.0551093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20318, 0, 1, 0, -1.73387, 0, 0, 1, 0.0214831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135221, 0, 1, 0, -1.49426, 0, 0, 1, -0.0131721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169117, 0, 1, 0, -0.851325, 0, 0, 1, -0.0319879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204812, 0, 1, 0, -0.159713, 0, 0, 1, -0.013641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135221, 0, 1, 0, -1.49426, 0, 0, 1, -0.0131725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173252, 0, 1, 0, -0.851282, 0, 0, 1, -0.0138588, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204812, 0, 1, 0, -0.159713, 0, 0, 1, -0.013641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.00254, 0, 0, 1, -0.0260125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0751473, 0, 1, 0, -2.0724, 0, 0, 1, -0.0551506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0917154, 0, 1, 0, -2.06877, 0, 0, 1, -0.16317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0888447, 0, 1, 0, -1.95983, 0, 0, 1, -0.16767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0782096, 0, 1, 0, -1.94529, 0, 0, 1, -0.0435829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0891689, 0, 1, 0, -1.95982, 0, 0, 1, -0.166887, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0751473, 0, 1, 0, -2.0724, 0, 0, 1, -0.0551506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0917042, 0, 1, 0, -2.06877, 0, 0, 1, -0.16317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0888448, 0, 1, 0, -1.95983, 0, 0, 1, -0.16767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0782096, 0, 1, 0, -1.94529, 0, 0, 1, -0.0435829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0891689, 0, 1, 0, -1.95982, 0, 0, 1, -0.166887, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177967, 0, 1, 0, -0.0191613, 0, 0, 1, -0.210687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177955, 0, 1, 0, -0.0193297, 0, 0, 1, -0.210395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204812, 0, 1, 0, 0.0182812, 0, 0, 1, -0.013641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204812, 0, 1, 0, -0.159713, 0, 0, 1, -0.013641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177968, 0, 1, 0, -0.0191614, 0, 0, 1, -0.210687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204812, 0, 1, 0, 0.0182812, 0, 0, 1, -0.013641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204812, 0, 1, 0, -0.159713, 0, 0, 1, -0.013641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177955, 0, 1, 0, -0.0193297, 0, 0, 1, -0.210395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136633, 0, 1, 0, -2.3369, 0, 0, 1, 0.144339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182209, 0, 1, 0, -2.17702, 0, 0, 1, 0.125815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00434852, 0, 1, 0, -2.21655, 0, 0, 1, -0.0356247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.76437e-06, 0, 1, 0, -2.61996, 0, 0, 1, -0.0723403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0835503, 0, 1, 0, -2.60115, 0, 0, 1, -0.0540979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0835416, 0, 1, 0, -2.60115, 0, 0, 1, -0.054098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13374, 0, 1, 0, -2.31748, 0, 0, 1, -0.0204986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165593, 0, 1, 0, -2.19485, 0, 0, 1, -0.0252172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117776, 0, 1, 0, -2.22057, 0, 0, 1, -0.0165773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0577621, 0, 1, 0, -2.47856, 0, 0, 1, 0.215794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0235536, 0, 1, 0, -2.33597, 0, 0, 1, 0.000908392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.18112e-06, 0, 1, 0, -2.33615, 0, 0, 1, 0.226899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170617, 0, 1, 0, -2.38059, 0, 0, 1, 0.0677602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0435688, 0, 1, 0, -2.35781, 0, 0, 1, -0.00178948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102247, 0, 1, 0, -2.46222, 0, 0, 1, -0.110441, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0405698, 0, 1, 0, -2.38232, 0, 0, 1, -0.101512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0299791, 0, 1, 0, -2.46515, 0, 0, 1, -0.143241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0109592, 0, 1, 0, -2.36762, 0, 0, 1, -0.0783894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149217, 0, 1, 0, -2.33342, 0, 0, 1, 0.147109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182209, 0, 1, 0, -2.17702, 0, 0, 1, 0.125815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00434818, 0, 1, 0, -2.21655, 0, 0, 1, -0.035624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157477, 0, 1, 0, -2.41263, 0, 0, 1, -0.0532428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0983773, 0, 1, 0, -2.30193, 0, 0, 1, -0.059163, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.71054e-07, 0, 1, 0, -2.36287, 0, 0, 1, 0.210096, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.61884e-06, 0, 1, 0, -2.18904, 0, 0, 1, 0.230459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.00294e-06, 0, 1, 0, -2.31963, 0, 0, 1, 0.138365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.75678, 0, 0, 1, 0.215759, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.75342, 0, 0, 1, 0.311713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.75007, 0, 0, 1, 0.407667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.74672, 0, 0, 1, 0.503622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.74337, 0, 0, 1, 0.599576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.74002, 0, 0, 1, 0.69553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.73667, 0, 0, 1, 0.791484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.73332, 0, 0, 1, 0.887438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.72997, 0, 0, 1, 0.983392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.72662, 0, 0, 1, 1.07935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.72327, 0, 0, 1, 1.1753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.71992, 0, 0, 1, 1.27125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.71657, 0, 0, 1, 1.36721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.71322, 0, 0, 1, 1.46316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.70986, 0, 0, 1, 1.55912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.70651, 0, 0, 1, 1.65507, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.70316, 0, 0, 1, 1.75103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.69981, 0, 0, 1, 1.84698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.69646, 0, 0, 1, 1.94293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.76938e-07, 0, 1, 0, -1.69311, 0, 0, 1, 2.03889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.78649, 0, 0, 1, -0.182423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0623109, 0, 1, 0, -1.78777, 0, 0, 1, -0.167864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113848, 0, 1, 0, -1.79112, 0, 0, 1, -0.126688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145699, 0, 1, 0, -1.79533, 0, 0, 1, -0.0659861, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152358, 0, 1, 0, -1.799, 0, 0, 1, 0.00162282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132673, 0, 1, 0, -1.80114, 0, 0, 1, 0.0602422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.090047, 0, 1, 0, -1.80209, 0, 0, 1, 0.106083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0318514, 0, 1, 0, -1.80234, 0, 0, 1, 0.131186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0318515, 0, 1, 0, -1.80234, 0, 0, 1, 0.131186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.090047, 0, 1, 0, -1.80209, 0, 0, 1, 0.106083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132673, 0, 1, 0, -1.80114, 0, 0, 1, 0.0602422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152358, 0, 1, 0, -1.799, 0, 0, 1, 0.00162275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145699, 0, 1, 0, -1.79533, 0, 0, 1, -0.0659861, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113848, 0, 1, 0, -1.79112, 0, 0, 1, -0.126689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0623109, 0, 1, 0, -1.78777, 0, 0, 1, -0.167864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.7323, 0, 0, 1, -0.197962, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0716351, 0, 1, 0, -1.73391, 0, 0, 1, -0.181826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130884, 0, 1, 0, -1.73812, 0, 0, 1, -0.136186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167502, 0, 1, 0, -1.74332, 0, 0, 1, -0.0688886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175157, 0, 1, 0, -1.74772, 0, 0, 1, 0.00658866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152526, 0, 1, 0, -1.75019, 0, 0, 1, 0.0735216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103522, 0, 1, 0, -1.75112, 0, 0, 1, 0.125875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0366177, 0, 1, 0, -1.75127, 0, 0, 1, 0.154549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0366178, 0, 1, 0, -1.75127, 0, 0, 1, 0.154549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103522, 0, 1, 0, -1.75112, 0, 0, 1, 0.125875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152526, 0, 1, 0, -1.75019, 0, 0, 1, 0.0735215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175157, 0, 1, 0, -1.74772, 0, 0, 1, 0.00658858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167502, 0, 1, 0, -1.74332, 0, 0, 1, -0.0688887, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130884, 0, 1, 0, -1.73812, 0, 0, 1, -0.136186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0716351, 0, 1, 0, -1.73391, 0, 0, 1, -0.181826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.67811, 0, 0, 1, -0.213501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0809593, 0, 1, 0, -1.68006, 0, 0, 1, -0.195788, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14792, 0, 1, 0, -1.68512, 0, 0, 1, -0.145684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189304, 0, 1, 0, -1.6913, 0, 0, 1, -0.0717921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197956, 0, 1, 0, -1.69645, 0, 0, 1, 0.011554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172379, 0, 1, 0, -1.69925, 0, 0, 1, 0.0867998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116996, 0, 1, 0, -1.70016, 0, 0, 1, 0.145667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.041384, 0, 1, 0, -1.70019, 0, 0, 1, 0.177912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0413841, 0, 1, 0, -1.70019, 0, 0, 1, 0.177912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116996, 0, 1, 0, -1.70016, 0, 0, 1, 0.145667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172379, 0, 1, 0, -1.69925, 0, 0, 1, 0.0867997, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197956, 0, 1, 0, -1.69645, 0, 0, 1, 0.011554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189304, 0, 1, 0, -1.6913, 0, 0, 1, -0.0717922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14792, 0, 1, 0, -1.68512, 0, 0, 1, -0.145684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0809593, 0, 1, 0, -1.68006, 0, 0, 1, -0.195788, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.62392, 0, 0, 1, -0.22904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0902836, 0, 1, 0, -1.62621, 0, 0, 1, -0.20975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164956, 0, 1, 0, -1.63213, 0, 0, 1, -0.155183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211106, 0, 1, 0, -1.63929, 0, 0, 1, -0.0746965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220755, 0, 1, 0, -1.64517, 0, 0, 1, 0.0165191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192232, 0, 1, 0, -1.6483, 0, 0, 1, 0.100077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130471, 0, 1, 0, -1.6492, 0, 0, 1, 0.165458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0461502, 0, 1, 0, -1.64912, 0, 0, 1, 0.201275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0461503, 0, 1, 0, -1.64912, 0, 0, 1, 0.201275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130471, 0, 1, 0, -1.6492, 0, 0, 1, 0.165458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192232, 0, 1, 0, -1.6483, 0, 0, 1, 0.100077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220755, 0, 1, 0, -1.64517, 0, 0, 1, 0.016519, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211107, 0, 1, 0, -1.63929, 0, 0, 1, -0.0746965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164956, 0, 1, 0, -1.63213, 0, 0, 1, -0.155183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0902835, 0, 1, 0, -1.62621, 0, 0, 1, -0.20975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.56973, 0, 0, 1, -0.244579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0996078, 0, 1, 0, -1.57236, 0, 0, 1, -0.223713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181992, 0, 1, 0, -1.57913, 0, 0, 1, -0.164683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232909, 0, 1, 0, -1.58728, 0, 0, 1, -0.0776014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243553, 0, 1, 0, -1.5939, 0, 0, 1, 0.0214838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212085, 0, 1, 0, -1.59736, 0, 0, 1, 0.113354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143946, 0, 1, 0, -1.59824, 0, 0, 1, 0.185248, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0509165, 0, 1, 0, -1.59805, 0, 0, 1, 0.224638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0509166, 0, 1, 0, -1.59805, 0, 0, 1, 0.224638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143946, 0, 1, 0, -1.59824, 0, 0, 1, 0.185248, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212085, 0, 1, 0, -1.59736, 0, 0, 1, 0.113354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243553, 0, 1, 0, -1.5939, 0, 0, 1, 0.0214838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232909, 0, 1, 0, -1.58728, 0, 0, 1, -0.0776015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181992, 0, 1, 0, -1.57913, 0, 0, 1, -0.164683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0996077, 0, 1, 0, -1.57236, 0, 0, 1, -0.223713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.51554, 0, 0, 1, -0.260118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108932, 0, 1, 0, -1.51851, 0, 0, 1, -0.237676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199029, 0, 1, 0, -1.52614, 0, 0, 1, -0.174183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254711, 0, 1, 0, -1.53528, 0, 0, 1, -0.0805068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.266352, 0, 1, 0, -1.54263, 0, 0, 1, 0.0264484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231938, 0, 1, 0, -1.54642, 0, 0, 1, 0.12663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15742, 0, 1, 0, -1.54729, 0, 0, 1, 0.205039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0556828, 0, 1, 0, -1.54698, 0, 0, 1, 0.248001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0556829, 0, 1, 0, -1.54698, 0, 0, 1, 0.248001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15742, 0, 1, 0, -1.54729, 0, 0, 1, 0.205038, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231938, 0, 1, 0, -1.54642, 0, 0, 1, 0.12663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.266352, 0, 1, 0, -1.54263, 0, 0, 1, 0.0264483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254711, 0, 1, 0, -1.53528, 0, 0, 1, -0.0805069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199029, 0, 1, 0, -1.52614, 0, 0, 1, -0.174183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108932, 0, 1, 0, -1.51851, 0, 0, 1, -0.237676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.46134, 0, 0, 1, -0.275657, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118256, 0, 1, 0, -1.46466, 0, 0, 1, -0.251639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216065, 0, 1, 0, -1.47315, 0, 0, 1, -0.183684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.276514, 0, 1, 0, -1.48327, 0, 0, 1, -0.0834126, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.289151, 0, 1, 0, -1.49135, 0, 0, 1, 0.0314128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251792, 0, 1, 0, -1.49548, 0, 0, 1, 0.139905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170895, 0, 1, 0, -1.49633, 0, 0, 1, 0.224828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.060449, 0, 1, 0, -1.4959, 0, 0, 1, 0.271364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0604491, 0, 1, 0, -1.4959, 0, 0, 1, 0.271364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170895, 0, 1, 0, -1.49633, 0, 0, 1, 0.224828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251792, 0, 1, 0, -1.49548, 0, 0, 1, 0.139905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.289151, 0, 1, 0, -1.49135, 0, 0, 1, 0.0314127, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.276514, 0, 1, 0, -1.48327, 0, 0, 1, -0.0834127, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216065, 0, 1, 0, -1.47315, 0, 0, 1, -0.183684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118256, 0, 1, 0, -1.46466, 0, 0, 1, -0.251639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.40715, 0, 0, 1, -0.291196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12758, 0, 1, 0, -1.41081, 0, 0, 1, -0.265602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.233101, 0, 1, 0, -1.42016, 0, 0, 1, -0.193185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.298316, 0, 1, 0, -1.43126, 0, 0, 1, -0.0863187, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31195, 0, 1, 0, -1.44008, 0, 0, 1, 0.0363771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.271645, 0, 1, 0, -1.44455, 0, 0, 1, 0.15318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18437, 0, 1, 0, -1.44537, 0, 0, 1, 0.244618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0652153, 0, 1, 0, -1.44483, 0, 0, 1, 0.294727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0652154, 0, 1, 0, -1.44483, 0, 0, 1, 0.294726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18437, 0, 1, 0, -1.44537, 0, 0, 1, 0.244618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.271645, 0, 1, 0, -1.44455, 0, 0, 1, 0.15318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31195, 0, 1, 0, -1.44008, 0, 0, 1, 0.036377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.298316, 0, 1, 0, -1.43126, 0, 0, 1, -0.0863188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.233101, 0, 1, 0, -1.42016, 0, 0, 1, -0.193185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12758, 0, 1, 0, -1.41081, 0, 0, 1, -0.265602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.35296, 0, 0, 1, -0.306735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136905, 0, 1, 0, -1.35696, 0, 0, 1, -0.279566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.250137, 0, 1, 0, -1.36717, 0, 0, 1, -0.202686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.320119, 0, 1, 0, -1.37926, 0, 0, 1, -0.089225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.334749, 0, 1, 0, -1.38881, 0, 0, 1, 0.0413413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.291498, 0, 1, 0, -1.39361, 0, 0, 1, 0.166455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197844, 0, 1, 0, -1.39441, 0, 0, 1, 0.264408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0699816, 0, 1, 0, -1.39376, 0, 0, 1, 0.318089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0699817, 0, 1, 0, -1.39376, 0, 0, 1, 0.318089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197844, 0, 1, 0, -1.39441, 0, 0, 1, 0.264408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291498, 0, 1, 0, -1.39361, 0, 0, 1, 0.166455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.334749, 0, 1, 0, -1.38881, 0, 0, 1, 0.0413412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.320119, 0, 1, 0, -1.37926, 0, 0, 1, -0.0892251, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.250137, 0, 1, 0, -1.36717, 0, 0, 1, -0.202686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136905, 0, 1, 0, -1.35696, 0, 0, 1, -0.279566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.29877, 0, 0, 1, -0.322273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146229, 0, 1, 0, -1.30311, 0, 0, 1, -0.293529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.267173, 0, 1, 0, -1.31418, 0, 0, 1, -0.212188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.341921, 0, 1, 0, -1.32725, 0, 0, 1, -0.0921315, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.357548, 0, 1, 0, -1.33754, 0, 0, 1, 0.0463054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.311351, 0, 1, 0, -1.34267, 0, 0, 1, 0.17973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211319, 0, 1, 0, -1.34346, 0, 0, 1, 0.284197, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0747478, 0, 1, 0, -1.34269, 0, 0, 1, 0.341452, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0747479, 0, 1, 0, -1.34269, 0, 0, 1, 0.341452, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211319, 0, 1, 0, -1.34346, 0, 0, 1, 0.284197, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.311351, 0, 1, 0, -1.34267, 0, 0, 1, 0.17973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.357548, 0, 1, 0, -1.33754, 0, 0, 1, 0.0463052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.341921, 0, 1, 0, -1.32725, 0, 0, 1, -0.0921316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.267173, 0, 1, 0, -1.31418, 0, 0, 1, -0.212188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.146229, 0, 1, 0, -1.30311, 0, 0, 1, -0.293529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.24458, 0, 0, 1, -0.337812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155553, 0, 1, 0, -1.24926, 0, 0, 1, -0.307492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.28421, 0, 1, 0, -1.26119, 0, 0, 1, -0.221689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.363724, 0, 1, 0, -1.27525, 0, 0, 1, -0.0950382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.380347, 0, 1, 0, -1.28627, 0, 0, 1, 0.0512693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.331204, 0, 1, 0, -1.29174, 0, 0, 1, 0.193004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.224794, 0, 1, 0, -1.2925, 0, 0, 1, 0.303986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0795141, 0, 1, 0, -1.29161, 0, 0, 1, 0.364815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0795142, 0, 1, 0, -1.29161, 0, 0, 1, 0.364815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.224794, 0, 1, 0, -1.2925, 0, 0, 1, 0.303986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.331204, 0, 1, 0, -1.29174, 0, 0, 1, 0.193004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.380347, 0, 1, 0, -1.28627, 0, 0, 1, 0.0512692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.363724, 0, 1, 0, -1.27525, 0, 0, 1, -0.0950383, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.28421, 0, 1, 0, -1.26119, 0, 0, 1, -0.221689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155553, 0, 1, 0, -1.24926, 0, 0, 1, -0.307492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0444446, 0, 1, 0, -2.1538, 0, 0, 1, 0.133697, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0678286, 0, 1, 0, -2.11222, 0, 0, 1, 0.139589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0920676, 0, 1, 0, -2.06988, 0, 0, 1, 0.147129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117203, 0, 1, 0, -2.02715, 0, 0, 1, 0.155944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143217, 0, 1, 0, -1.98429, 0, 0, 1, 0.165689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17003, 0, 1, 0, -1.94152, 0, 0, 1, 0.17604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197504, 0, 1, 0, -1.89901, 0, 0, 1, 0.186701, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225441, 0, 1, 0, -1.85684, 0, 0, 1, 0.197398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.25358, 0, 1, 0, -1.81506, 0, 0, 1, 0.207882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.281605, 0, 1, 0, -1.77364, 0, 0, 1, 0.217929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.309135, 0, 1, 0, -1.73248, 0, 0, 1, 0.227338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.335732, 0, 1, 0, -1.69143, 0, 0, 1, 0.235934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.360897, 0, 1, 0, -1.65029, 0, 0, 1, 0.243567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.38407, 0, 1, 0, -1.60877, 0, 0, 1, 0.250109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.404634, 0, 1, 0, -1.56655, 0, 0, 1, 0.255458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421909, 0, 1, 0, -1.52321, 0, 0, 1, 0.259537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.435155, 0, 1, 0, -1.47831, 0, 0, 1, 0.262292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.443573, 0, 1, 0, -1.43133, 0, 0, 1, 0.263694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.446305, 0, 1, 0, -1.38166, 0, 0, 1, 0.26374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0444446, 0, 1, 0, -2.1538, 0, 0, 1, 0.133697, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0678286, 0, 1, 0, -2.11222, 0, 0, 1, 0.139589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0920676, 0, 1, 0, -2.06988, 0, 0, 1, 0.147129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117203, 0, 1, 0, -2.02715, 0, 0, 1, 0.155944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143217, 0, 1, 0, -1.98429, 0, 0, 1, 0.165689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17003, 0, 1, 0, -1.94152, 0, 0, 1, 0.17604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197504, 0, 1, 0, -1.89901, 0, 0, 1, 0.186701, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225441, 0, 1, 0, -1.85684, 0, 0, 1, 0.197398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25358, 0, 1, 0, -1.81506, 0, 0, 1, 0.207882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.281605, 0, 1, 0, -1.77364, 0, 0, 1, 0.217929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.309135, 0, 1, 0, -1.73248, 0, 0, 1, 0.227338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.335732, 0, 1, 0, -1.69143, 0, 0, 1, 0.235934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.360897, 0, 1, 0, -1.65029, 0, 0, 1, 0.243567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.38407, 0, 1, 0, -1.60877, 0, 0, 1, 0.250109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.404634, 0, 1, 0, -1.56655, 0, 0, 1, 0.255458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421909, 0, 1, 0, -1.52321, 0, 0, 1, 0.259537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.435155, 0, 1, 0, -1.47831, 0, 0, 1, 0.262292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.443573, 0, 1, 0, -1.43133, 0, 0, 1, 0.263694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.446305, 0, 1, 0, -1.38166, 0, 0, 1, 0.26374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135221, 0, 1, 0, -1.49426, 0, 0, 1, -0.0131725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173252, 0, 1, 0, -0.851282, 0, 0, 1, 0.0213153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204812, 0, 1, 0, -0.159713, 0, 0, 1, -0.013641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186907, 0, 1, 0, -0.0213478, 0, 0, 1, -0.14481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135221, 0, 1, 0, -1.49426, 0, 0, 1, -0.0131721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169117, 0, 1, 0, -0.851325, 0, 0, 1, 0.00318619, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204812, 0, 1, 0, -0.159713, 0, 0, 1, -0.013641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186916, 0, 1, 0, -0.0212356, 0, 0, 1, -0.145005, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: root
        objectName: "ROOT"
        Node {
            id: joint_000
            objectName: "joint_000"
        }
        Node {
            id: joint_001
            objectName: "joint_001"
            Node {
                id: joint_002
                objectName: "joint_002"
                position: Qt.vector3d(0, 1.24695, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.339284, -0.0360919)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(1.38975e-23, -0.0152112, 0.06669)
                            Node {
                                id: thigh_fk_l
                                objectName: "thigh_fk_l"
                                position: Qt.vector3d(0.135221, -0.0767685, -0.017426)
                                Node {
                                    id: knee_fk_l
                                    objectName: "knee_fk_l"
                                    position: Qt.vector3d(0.0338958, -0.642933, 0.0188158)
                                    Node {
                                        id: ankle_fk_l
                                        objectName: "ankle_fk_l"
                                        position: Qt.vector3d(0.0356958, -0.691612, -0.0183469)
                                        Node {
                                            id: joint_222
                                            objectName: "joint_222"
                                            position: Qt.vector3d(-0.0268454, -0.140552, 0.197046)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: thigh_fk_r
                                objectName: "thigh_fk_r"
                                position: Qt.vector3d(-0.135221, -0.0767681, -0.0174256)
                                Node {
                                    id: knee_fk_r
                                    objectName: "knee_fk_r"
                                    position: Qt.vector3d(-0.0380309, -0.642977, 0.00068628)
                                    Node {
                                        id: ankle_fk_r
                                        objectName: "ankle_fk_r"
                                        position: Qt.vector3d(-0.0315606, -0.691569, -0.000217824)
                                        Node {
                                            id: joint_223
                                            objectName: "joint_223"
                                            position: Qt.vector3d(0.0268575, -0.140384, 0.196754)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: thigh_r
                                objectName: "thigh_r"
                                position: Qt.vector3d(-0.135221, -0.0767681, -0.0174256)
                                Node {
                                    id: knee_r
                                    objectName: "knee_r"
                                    position: Qt.vector3d(-0.0380309, -0.642977, -0.0344878)
                                    Node {
                                        id: ankle_r
                                        objectName: "ankle_r"
                                        position: Qt.vector3d(-0.0315606, -0.691569, 0.0349562)
                                        Node {
                                            id: joint_482
                                            objectName: "joint_482"
                                            position: Qt.vector3d(0.0179048, -0.138365, 0.131169)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: thigh_l
                                objectName: "thigh_l"
                                position: Qt.vector3d(0.135221, -0.0767685, -0.017426)
                                Node {
                                    id: knee_l
                                    objectName: "knee_l"
                                    position: Qt.vector3d(0.0338958, -0.642933, -0.0163583)
                                    Node {
                                        id: ankle_l
                                        objectName: "ankle_l"
                                        position: Qt.vector3d(0.0356958, -0.691612, 0.0168272)
                                        Node {
                                            id: joint_486
                                            objectName: "joint_486"
                                            position: Qt.vector3d(-0.0178965, -0.138478, 0.131364)
                                        }
                                    }
                                }
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(1.12842e-07, -0.0053572, 0.0681225)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(2.19726e-07, 0.151219, 0.0079807)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(2.21036e-07, 0.160264, 0.000507184)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(3.91631e-07, 0.323848, -0.0818317)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(1.61672e-07, 0.111215, 0.00590584)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(-1.10691e-06, 0.560854, 0.0354074)
                                            }
                                            Node {
                                                id: joint_012
                                                objectName: "joint_012"
                                                position: Qt.vector3d(-0.126692, 0.21776, 0.0907397)
                                                Node {
                                                    id: joint_013
                                                    objectName: "joint_013"
                                                    position: Qt.vector3d(-0.0154439, -0.0858552, -0.0020895)
                                                    Node {
                                                        id: joint_014
                                                        objectName: "joint_014"
                                                        position: Qt.vector3d(0.0306842, -0.0934121, 0)
                                                    }
                                                    Node {
                                                        id: joint_251
                                                        objectName: "joint_251"
                                                        position: Qt.vector3d(-0.0153421, -0.0467058, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_252
                                                    objectName: "joint_252"
                                                    position: Qt.vector3d(0.0283139, -0.243256, 0.00383075)
                                                }
                                            }
                                            Node {
                                                id: joint_015
                                                objectName: "joint_015"
                                                position: Qt.vector3d(-0.110524, 0.291676, -0.0558017)
                                                Node {
                                                    id: joint_016
                                                    objectName: "joint_016"
                                                    position: Qt.vector3d(-0.0421975, -0.108148, -0.0465918)
                                                    Node {
                                                        id: joint_017
                                                        objectName: "joint_017"
                                                        position: Qt.vector3d(0.0160851, -0.11786, -0.00653784)
                                                        Node {
                                                            id: joint_018
                                                            objectName: "joint_018"
                                                            position: Qt.vector3d(0.0251646, -0.119345, 0.0055405)
                                                        }
                                                        Node {
                                                            id: joint_248
                                                            objectName: "joint_248"
                                                            position: Qt.vector3d(-0.0125823, -0.0596725, -0.00277025)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_249
                                                        objectName: "joint_249"
                                                        position: Qt.vector3d(-0.0294893, -0.333938, 0.011986)
                                                    }
                                                }
                                                Node {
                                                    id: joint_250
                                                    objectName: "joint_250"
                                                    position: Qt.vector3d(0.114871, -0.402551, 0.126833)
                                                }
                                            }
                                            Node {
                                                id: joint_019
                                                objectName: "joint_019"
                                                position: Qt.vector3d(0.0232651, 0.251236, 0.153979)
                                                Node {
                                                    id: joint_020
                                                    objectName: "joint_020"
                                                    position: Qt.vector3d(0.00671292, -0.0744869, 0.0219177)
                                                    Node {
                                                        id: joint_021
                                                        objectName: "joint_021"
                                                        position: Qt.vector3d(0, -0.0780621, -0.00550388)
                                                    }
                                                    Node {
                                                        id: joint_246
                                                        objectName: "joint_246"
                                                        position: Qt.vector3d(0, -0.0390309, 0.00275194)
                                                    }
                                                }
                                                Node {
                                                    id: joint_247
                                                    objectName: "joint_247"
                                                    position: Qt.vector3d(-0.012307, -0.211045, -0.0401824)
                                                }
                                            }
                                            Node {
                                                id: joint_022
                                                objectName: "joint_022"
                                                position: Qt.vector3d(-0.0797302, 0.233764, 0.13823)
                                                Node {
                                                    id: joint_023
                                                    objectName: "joint_023"
                                                    position: Qt.vector3d(-0.0213596, -0.0631308, 0.000714898)
                                                    Node {
                                                        id: joint_024
                                                        objectName: "joint_024"
                                                        position: Qt.vector3d(0.00231632, -0.0716765, -0.0138078)
                                                    }
                                                    Node {
                                                        id: joint_244
                                                        objectName: "joint_244"
                                                        position: Qt.vector3d(-0.00115816, -0.0358383, 0.0069039)
                                                    }
                                                }
                                                Node {
                                                    id: joint_245
                                                    objectName: "joint_245"
                                                    position: Qt.vector3d(0.0391592, -0.178871, -0.00131065)
                                                }
                                            }
                                            Node {
                                                id: joint_025
                                                objectName: "joint_025"
                                                position: Qt.vector3d(-0.140232, 0.077989, -0.0234464)
                                                Node {
                                                    id: joint_026
                                                    objectName: "joint_026"
                                                    position: Qt.vector3d(-0.0527245, -0.0168024, -0.0330782)
                                                    Node {
                                                        id: joint_027
                                                        objectName: "joint_027"
                                                        position: Qt.vector3d(-0.044675, -0.0160438, -0.0483436)
                                                    }
                                                    Node {
                                                        id: joint_242
                                                        objectName: "joint_242"
                                                        position: Qt.vector3d(0.0223375, -0.00802204, 0.0241718)
                                                    }
                                                }
                                                Node {
                                                    id: joint_243
                                                    objectName: "joint_243"
                                                    position: Qt.vector3d(0.0966616, -0.0476047, 0.0606433)
                                                }
                                            }
                                            Node {
                                                id: joint_028
                                                objectName: "joint_028"
                                                position: Qt.vector3d(2.12743e-07, 0.255589, -0.165084)
                                                Node {
                                                    id: joint_029
                                                    objectName: "joint_029"
                                                    position: Qt.vector3d(-2.73227e-07, -0.181266, 0.00029976)
                                                    Node {
                                                        id: joint_030
                                                        objectName: "joint_030"
                                                        position: Qt.vector3d(-2.69385e-07, -0.131195, 0.0534146)
                                                    }
                                                    Node {
                                                        id: joint_241
                                                        objectName: "joint_241"
                                                        position: Qt.vector3d(1.34693e-07, -0.0655973, -0.0267073)
                                                    }
                                                }
                                                Node {
                                                    id: joint_031
                                                    objectName: "joint_031"
                                                    position: Qt.vector3d(-1.84674e-07, -0.0560409, -0.0167912)
                                                    Node {
                                                        id: joint_032
                                                        objectName: "joint_032"
                                                        position: Qt.vector3d(-2.63923e-07, -0.11927, 0.00718697)
                                                        Node {
                                                            id: joint_033
                                                            objectName: "joint_033"
                                                            position: Qt.vector3d(0, -0.0896612, 0)
                                                        }
                                                        Node {
                                                            id: joint_253
                                                            objectName: "joint_253"
                                                            position: Qt.vector3d(0, -0.0448309, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_254
                                                        objectName: "joint_254"
                                                        position: Qt.vector3d(4.83858e-07, -0.337932, -0.0131761)
                                                    }
                                                }
                                                Node {
                                                    id: joint_255
                                                    objectName: "joint_255"
                                                    position: Qt.vector3d(6.83293e-07, -0.263388, 0.0621272)
                                                }
                                            }
                                            Node {
                                                id: joint_034
                                                objectName: "joint_034"
                                                position: Qt.vector3d(-0.0292473, 0.301986, -0.107498)
                                                Node {
                                                    id: joint_035
                                                    objectName: "joint_035"
                                                    position: Qt.vector3d(-0.00310508, -0.103569, -0.0774527)
                                                    Node {
                                                        id: joint_036
                                                        objectName: "joint_036"
                                                        position: Qt.vector3d(0.0508216, -0.0945642, -0.00912814)
                                                    }
                                                    Node {
                                                        id: joint_239
                                                        objectName: "joint_239"
                                                        position: Qt.vector3d(-0.0254108, -0.0472818, 0.00456406)
                                                    }
                                                }
                                                Node {
                                                    id: joint_240
                                                    objectName: "joint_240"
                                                    position: Qt.vector3d(0.00569266, -0.293444, 0.141997)
                                                }
                                            }
                                            Node {
                                                id: joint_037
                                                objectName: "joint_037"
                                                position: Qt.vector3d(0.133994, 0.184963, 0.0544515)
                                                Node {
                                                    id: joint_038
                                                    objectName: "joint_038"
                                                    position: Qt.vector3d(0.00595838, -0.0783999, 0.000906159)
                                                    Node {
                                                        id: joint_039
                                                        objectName: "joint_039"
                                                        position: Qt.vector3d(-0.0139852, -0.0844029, -0.00287288)
                                                        Node {
                                                            id: joint_040
                                                            objectName: "joint_040"
                                                            position: Qt.vector3d(-0.0155426, -0.0642095, -0.00684239)
                                                        }
                                                        Node {
                                                            id: joint_236
                                                            objectName: "joint_236"
                                                            position: Qt.vector3d(0.0077713, -0.0321048, 0.00342119)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_237
                                                        objectName: "joint_237"
                                                        position: Qt.vector3d(0.0256395, -0.239142, 0.00526695)
                                                    }
                                                }
                                                Node {
                                                    id: joint_238
                                                    objectName: "joint_238"
                                                    position: Qt.vector3d(-0.01622, -0.29182, -0.00246679)
                                                }
                                            }
                                            Node {
                                                id: joint_041
                                                objectName: "joint_041"
                                                position: Qt.vector3d(-0.0978284, 0.309437, 0.103791)
                                                Node {
                                                    id: joint_235
                                                    objectName: "joint_235"
                                                    position: Qt.vector3d(0.0142857, -0.0357143, -0.0142857)
                                                }
                                            }
                                            Node {
                                                id: joint_042
                                                objectName: "joint_042"
                                                position: Qt.vector3d(0.0978349, 0.309437, 0.103791)
                                                Node {
                                                    id: joint_234
                                                    objectName: "joint_234"
                                                    position: Qt.vector3d(-0.0142857, -0.0357143, -0.0142857)
                                                }
                                            }
                                            Node {
                                                id: joint_043
                                                objectName: "joint_043"
                                                position: Qt.vector3d(6.57464e-07, 0.335386, 0.122033)
                                                Node {
                                                    id: joint_233
                                                    objectName: "joint_233"
                                                    position: Qt.vector3d(-7.79567e-13, -0.0428581, -0.0142857)
                                                }
                                            }
                                            Node {
                                                id: joint_044
                                                objectName: "joint_044"
                                                position: Qt.vector3d(0.11052, 0.291675, -0.0558017)
                                                Node {
                                                    id: joint_045
                                                    objectName: "joint_045"
                                                    position: Qt.vector3d(0.0421972, -0.108148, -0.046592)
                                                    Node {
                                                        id: joint_046
                                                        objectName: "joint_046"
                                                        position: Qt.vector3d(-0.0160854, -0.117859, -0.00653778)
                                                        Node {
                                                            id: joint_047
                                                            objectName: "joint_047"
                                                            position: Qt.vector3d(0, -0.112397, 0)
                                                        }
                                                        Node {
                                                            id: joint_230
                                                            objectName: "joint_230"
                                                            position: Qt.vector3d(0, -0.0561987, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_231
                                                        objectName: "joint_231"
                                                        position: Qt.vector3d(0.0294899, -0.333933, 0.0119859)
                                                    }
                                                }
                                                Node {
                                                    id: joint_232
                                                    objectName: "joint_232"
                                                    position: Qt.vector3d(-0.11487, -0.402551, 0.126834)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0489928, 0.0713757, 0.0449697)
                                                Node {
                                                    id: joint_049
                                                    objectName: "joint_049"
                                                    position: Qt.vector3d(-0.0127657, 0.00212288, 0.0639593)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0489872, 0.0713735, 0.0449697)
                                                Node {
                                                    id: joint_051
                                                    objectName: "joint_051"
                                                    position: Qt.vector3d(0.0127789, 0.00212506, 0.0639591)
                                                }
                                            }
                                            Node {
                                                id: joint_052
                                                objectName: "joint_052"
                                                position: Qt.vector3d(-0.0138, -0.00850677, 0.102559)
                                            }
                                            Node {
                                                id: joint_053
                                                objectName: "joint_053"
                                                position: Qt.vector3d(1.29e-06, -0.00736073, 0.102559)
                                            }
                                            Node {
                                                id: joint_054
                                                objectName: "joint_054"
                                                position: Qt.vector3d(0.0137932, -0.00850677, 0.102559)
                                            }
                                            Node {
                                                id: joint_055
                                                objectName: "joint_055"
                                                position: Qt.vector3d(-0.0136002, -0.00889778, 0.136263)
                                            }
                                            Node {
                                                id: joint_056
                                                objectName: "joint_056"
                                                position: Qt.vector3d(-0.010818, -0.00815364, 0.139114)
                                            }
                                            Node {
                                                id: joint_057
                                                objectName: "joint_057"
                                                position: Qt.vector3d(-0.00758849, -0.00762177, 0.141481)
                                            }
                                            Node {
                                                id: joint_058
                                                objectName: "joint_058"
                                                position: Qt.vector3d(-0.00396183, -0.00726564, 0.143287)
                                            }
                                            Node {
                                                id: joint_059
                                                objectName: "joint_059"
                                                position: Qt.vector3d(-1.11693e-06, -0.00712749, 0.144051)
                                            }
                                            Node {
                                                id: joint_060
                                                objectName: "joint_060"
                                                position: Qt.vector3d(0.00395959, -0.00726564, 0.143287)
                                            }
                                            Node {
                                                id: joint_061
                                                objectName: "joint_061"
                                                position: Qt.vector3d(0.00758626, -0.00762177, 0.141481)
                                            }
                                            Node {
                                                id: joint_062
                                                objectName: "joint_062"
                                                position: Qt.vector3d(0.0108157, -0.00815364, 0.139114)
                                            }
                                            Node {
                                                id: joint_063
                                                objectName: "joint_063"
                                                position: Qt.vector3d(0.0135979, -0.00889778, 0.136263)
                                            }
                                            Node {
                                                id: joint_064
                                                objectName: "joint_064"
                                                position: Qt.vector3d(-0.0136002, -0.00893211, 0.136263)
                                            }
                                            Node {
                                                id: joint_065
                                                objectName: "joint_065"
                                                position: Qt.vector3d(-0.0107142, -0.00922884, 0.138989)
                                            }
                                            Node {
                                                id: joint_066
                                                objectName: "joint_066"
                                                position: Qt.vector3d(-0.00746031, -0.00918797, 0.141286)
                                            }
                                            Node {
                                                id: joint_067
                                                objectName: "joint_067"
                                                position: Qt.vector3d(-0.0038924, -0.00898988, 0.143039)
                                            }
                                            Node {
                                                id: joint_068
                                                objectName: "joint_068"
                                                position: Qt.vector3d(-1.11691e-06, -0.00886318, 0.14379)
                                            }
                                            Node {
                                                id: joint_069
                                                objectName: "joint_069"
                                                position: Qt.vector3d(0.00389017, -0.00898988, 0.143039)
                                            }
                                            Node {
                                                id: joint_070
                                                objectName: "joint_070"
                                                position: Qt.vector3d(0.00745808, -0.00918797, 0.141286)
                                            }
                                            Node {
                                                id: joint_071
                                                objectName: "joint_071"
                                                position: Qt.vector3d(0.010712, -0.00922884, 0.138989)
                                            }
                                            Node {
                                                id: joint_072
                                                objectName: "joint_072"
                                                position: Qt.vector3d(0.0135979, -0.00893211, 0.136263)
                                            }
                                            Node {
                                                id: joint_073
                                                objectName: "joint_073"
                                                position: Qt.vector3d(-1.11708e-06, 0.0073422, 0.0311086)
                                            }
                                            Node {
                                                id: joint_074
                                                objectName: "joint_074"
                                                position: Qt.vector3d(-0.0258246, 0.122282, 0.149342)
                                            }
                                            Node {
                                                id: joint_075
                                                objectName: "joint_075"
                                                position: Qt.vector3d(-0.0684718, 0.130517, 0.13961)
                                            }
                                            Node {
                                                id: joint_076
                                                objectName: "joint_076"
                                                position: Qt.vector3d(-0.106396, 0.12694, 0.117311)
                                            }
                                            Node {
                                                id: joint_077
                                                objectName: "joint_077"
                                                position: Qt.vector3d(0.0258223, 0.122282, 0.149342)
                                            }
                                            Node {
                                                id: joint_078
                                                objectName: "joint_078"
                                                position: Qt.vector3d(0.0684695, 0.130517, 0.13961)
                                            }
                                            Node {
                                                id: joint_079
                                                objectName: "joint_079"
                                                position: Qt.vector3d(0.106394, 0.12694, 0.117311)
                                            }
                                            Node {
                                                id: joint_080
                                                objectName: "joint_080"
                                                position: Qt.vector3d(-1.1185e-06, 0.122282, 0.153545)
                                            }
                                            Node {
                                                id: joint_081
                                                objectName: "joint_081"
                                                position: Qt.vector3d(2.15313e-07, -0.000677926, 0.0524166)
                                            }
                                            Node {
                                                id: joint_082
                                                objectName: "joint_082"
                                                position: Qt.vector3d(2.15309e-07, -0.000677926, 0.068522)
                                            }
                                            Node {
                                                id: joint_083
                                                objectName: "joint_083"
                                                position: Qt.vector3d(2.1531e-07, -0.000961304, 0.084625)
                                            }
                                            Node {
                                                id: joint_084
                                                objectName: "joint_084"
                                                position: Qt.vector3d(2.15313e-07, -0.00152779, 0.10072)
                                            }
                                            Node {
                                                id: joint_085
                                                objectName: "joint_085"
                                                position: Qt.vector3d(2.1532e-07, -0.00237683, 0.116803)
                                            }
                                            Node {
                                                id: joint_086
                                                objectName: "joint_086"
                                                position: Qt.vector3d(-0.0651278, 0.0937375, -0.000851836)
                                            }
                                            Node {
                                                id: joint_087
                                                objectName: "joint_087"
                                                position: Qt.vector3d(-0.0392043, 0.0726591, 0.118825)
                                            }
                                            Node {
                                                id: joint_088
                                                objectName: "joint_088"
                                                position: Qt.vector3d(-0.04989, 0.0855664, 0.121359)
                                            }
                                            Node {
                                                id: joint_089
                                                objectName: "joint_089"
                                                position: Qt.vector3d(-0.0679216, 0.0909372, 0.120368)
                                            }
                                            Node {
                                                id: joint_090
                                                objectName: "joint_090"
                                                position: Qt.vector3d(-0.0859181, 0.0932159, 0.115249)
                                            }
                                            Node {
                                                id: joint_091
                                                objectName: "joint_091"
                                                position: Qt.vector3d(-0.101933, 0.0923587, 0.105621)
                                            }
                                            Node {
                                                id: joint_092
                                                objectName: "joint_092"
                                                position: Qt.vector3d(-0.0944448, 0.069509, 0.104104)
                                            }
                                            Node {
                                                id: joint_093
                                                objectName: "joint_093"
                                                position: Qt.vector3d(-0.0766418, 0.0559447, 0.108744)
                                            }
                                            Node {
                                                id: joint_094
                                                objectName: "joint_094"
                                                position: Qt.vector3d(-0.0530054, 0.0569158, 0.114255)
                                            }
                                            Node {
                                                id: joint_095
                                                objectName: "joint_095"
                                                position: Qt.vector3d(0.0651256, 0.0937375, -0.000851836)
                                            }
                                            Node {
                                                id: joint_096
                                                objectName: "joint_096"
                                                position: Qt.vector3d(0.0392021, 0.0726591, 0.118825)
                                            }
                                            Node {
                                                id: joint_097
                                                objectName: "joint_097"
                                                position: Qt.vector3d(0.0498878, 0.0855664, 0.121359)
                                            }
                                            Node {
                                                id: joint_098
                                                objectName: "joint_098"
                                                position: Qt.vector3d(0.0679193, 0.0909372, 0.120368)
                                            }
                                            Node {
                                                id: joint_099
                                                objectName: "joint_099"
                                                position: Qt.vector3d(0.0859159, 0.0932159, 0.115249)
                                            }
                                            Node {
                                                id: joint_100
                                                objectName: "joint_100"
                                                position: Qt.vector3d(0.101931, 0.0923587, 0.105621)
                                            }
                                            Node {
                                                id: joint_101
                                                objectName: "joint_101"
                                                position: Qt.vector3d(0.0944425, 0.069509, 0.104104)
                                            }
                                            Node {
                                                id: joint_102
                                                objectName: "joint_102"
                                                position: Qt.vector3d(0.0766396, 0.0559447, 0.108744)
                                            }
                                            Node {
                                                id: joint_103
                                                objectName: "joint_103"
                                                position: Qt.vector3d(0.0530032, 0.0569158, 0.114255)
                                            }
                                            Node {
                                                id: joint_104
                                                objectName: "joint_104"
                                                position: Qt.vector3d(-0.0656577, 0.107941, 0.132125)
                                            }
                                            Node {
                                                id: joint_105
                                                objectName: "joint_105"
                                                position: Qt.vector3d(-0.0296944, 0.0948903, 0.135672)
                                            }
                                            Node {
                                                id: joint_106
                                                objectName: "joint_106"
                                                position: Qt.vector3d(7.32081e-08, -0.0174593, 0.119564)
                                            }
                                            Node {
                                                id: joint_107
                                                objectName: "joint_107"
                                                position: Qt.vector3d(-0.0695223, 0.0337187, 0.119491)
                                            }
                                            Node {
                                                id: joint_108
                                                objectName: "joint_108"
                                                position: Qt.vector3d(0.0768792, -0.00824847, 0.105179)
                                            }
                                            Node {
                                                id: joint_109
                                                objectName: "joint_109"
                                                position: Qt.vector3d(0.0695201, 0.0337187, 0.119491)
                                            }
                                            Node {
                                                id: joint_110
                                                objectName: "joint_110"
                                                position: Qt.vector3d(0.0656555, 0.107941, 0.132125)
                                            }
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                                position: Qt.vector3d(0.0296922, 0.0948903, 0.135672)
                                            }
                                            Node {
                                                id: joint_112
                                                objectName: "joint_112"
                                                position: Qt.vector3d(1.18785e-07, 0.0414001, 0.169166)
                                            }
                                            Node {
                                                id: joint_113
                                                objectName: "joint_113"
                                                position: Qt.vector3d(2.33848e-07, 0.00668689, 0.123341)
                                            }
                                            Node {
                                                id: joint_114
                                                objectName: "joint_114"
                                                position: Qt.vector3d(-0.0768814, -0.00824847, 0.105179)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_115
                                        objectName: "joint_115"
                                        position: Qt.vector3d(0.0266246, 0.279344, -0.0879518)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_117
                                                objectName: "joint_117"
                                                position: Qt.vector3d(0.136206, -0.0401286, -0.00190109)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_119
                                                        objectName: "joint_119"
                                                        position: Qt.vector3d(0.177086, -0.14646, -0.00453384)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.118057, -0.09764, -0.00860247)
                                                            Node {
                                                                id: joint_124
                                                                objectName: "joint_124"
                                                                position: Qt.vector3d(0.160077, -0.132417, 0.00768834)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.106718, -0.0882782, 0.00512556)
                                                                    Node {
                                                                        id: joint_129
                                                                        objectName: "joint_129"
                                                                        position: Qt.vector3d(0.029723, -0.0613619, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00567375, -0.0160208, 0.0190503)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0305128, -0.0432284, 0.0349329)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0232673, -0.0343248, 0.014239)
                                                                                Node {
                                                                                    id: joint_133
                                                                                    objectName: "joint_133"
                                                                                    position: Qt.vector3d(0.0168052, -0.0244761, 0.0149345)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.0969732, -0.0686047, 0.0311287)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0404565, -0.0322872, -0.00245598)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0263542, -0.0187663, -0.001435)
                                                                                Node {
                                                                                    id: joint_137
                                                                                    objectName: "joint_137"
                                                                                    position: Qt.vector3d(0.0207116, -0.0111508, -0.00131692)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.0978946, -0.062526, 0.00520013)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0417342, -0.0357688, -0.000647477)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0303563, -0.0223985, -0.000421677)
                                                                                Node {
                                                                                    id: joint_141
                                                                                    objectName: "joint_141"
                                                                                    position: Qt.vector3d(0.0282999, -0.00979791, 1.66042e-07)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.091101, -0.0645638, -0.0197094)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0382343, -0.0326697, 0.000974438)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0296826, -0.0205364, 0.000556886)
                                                                                Node {
                                                                                    id: joint_145
                                                                                    objectName: "joint_145"
                                                                                    position: Qt.vector3d(0.0261412, -0.0102211, 0.000897637)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0710594, -0.0670835, -0.0383899)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0322078, -0.0267402, 6.93713e-05)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0194801, -0.0150322, 7.63791e-06)
                                                                                Node {
                                                                                    id: joint_149
                                                                                    objectName: "joint_149"
                                                                                    position: Qt.vector3d(0.0275152, -0.0127768, 0.00151301)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_125
                                                                objectName: "joint_125"
                                                                position: Qt.vector3d(0.0732077, -0.0605583, 0.0035161)
                                                            }
                                                            Node {
                                                                id: joint_126
                                                                objectName: "joint_126"
                                                                position: Qt.vector3d(0.138257, -0.114368, 0.00664035)
                                                            }
                                                            Node {
                                                                id: joint_127
                                                                objectName: "joint_127"
                                                                position: Qt.vector3d(0.203306, -0.168177, 0.0097646)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_120
                                                        objectName: "joint_120"
                                                        position: Qt.vector3d(0.0944458, -0.0781121, -0.00241805)
                                                    }
                                                    Node {
                                                        id: joint_121
                                                        objectName: "joint_121"
                                                        position: Qt.vector3d(0.153474, -0.126932, -0.00392933)
                                                    }
                                                    Node {
                                                        id: joint_122
                                                        objectName: "joint_122"
                                                        position: Qt.vector3d(0.212503, -0.175752, -0.00544061)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_150
                                                objectName: "joint_150"
                                                position: Qt.vector3d(0.113433, 0.02842, -0.0212274)
                                            }
                                            Node {
                                                id: joint_151
                                                objectName: "joint_151"
                                                position: Qt.vector3d(0.118715, -0.0179885, -0.0765829)
                                            }
                                            Node {
                                                id: joint_152
                                                objectName: "joint_152"
                                                position: Qt.vector3d(0.121761, 0.00665147, 0.0338298)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_153
                                        objectName: "joint_153"
                                        position: Qt.vector3d(-0.0266242, 0.279344, -0.0879517)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_155
                                                objectName: "joint_155"
                                                position: Qt.vector3d(-0.136206, -0.0401286, -0.00190064)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_157
                                                        objectName: "joint_157"
                                                        position: Qt.vector3d(-0.177086, -0.14646, -0.0042195)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.118057, -0.09764, -0.00891605)
                                                            Node {
                                                                id: joint_162
                                                                objectName: "joint_162"
                                                                position: Qt.vector3d(-0.160077, -0.132417, 0.00768874)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.106718, -0.0882777, 0.00512583)
                                                                    Node {
                                                                        id: joint_167
                                                                        objectName: "joint_167"
                                                                        position: Qt.vector3d(-0.0297232, -0.0613615, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00567354, -0.0160202, 0.0190503)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0305129, -0.0432284, 0.034933)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0232673, -0.0343249, 0.0142392)
                                                                                Node {
                                                                                    id: joint_171
                                                                                    objectName: "joint_171"
                                                                                    position: Qt.vector3d(-0.0168052, -0.0244761, 0.0149345)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.0969732, -0.0686038, 0.031129)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0404567, -0.0322872, -0.00245591)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.026354, -0.0187661, -0.0014349)
                                                                                Node {
                                                                                    id: joint_175
                                                                                    objectName: "joint_175"
                                                                                    position: Qt.vector3d(-0.0207116, -0.0111508, -0.00131692)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.0978946, -0.0625249, 0.00520037)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0417342, -0.0357686, -0.000647375)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0303565, -0.0223985, -0.000421601)
                                                                                Node {
                                                                                    id: joint_179
                                                                                    objectName: "joint_179"
                                                                                    position: Qt.vector3d(-0.0282999, -0.00979791, 1.66042e-07)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.091101, -0.0645629, -0.0197092)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0382344, -0.0326695, 0.000974561)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0296828, -0.0205362, 0.000556967)
                                                                                Node {
                                                                                    id: joint_183
                                                                                    objectName: "joint_183"
                                                                                    position: Qt.vector3d(-0.0261412, -0.0102211, 0.000897629)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0710594, -0.0670824, -0.0383897)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.032208, -0.0267403, 6.94905e-05)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0194802, -0.0150321, 7.689e-06)
                                                                                Node {
                                                                                    id: joint_187
                                                                                    objectName: "joint_187"
                                                                                    position: Qt.vector3d(-0.0275152, -0.0127768, 0.001513)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_163
                                                                objectName: "joint_163"
                                                                position: Qt.vector3d(-0.0732069, -0.0605571, 0.00351624)
                                                            }
                                                            Node {
                                                                id: joint_164
                                                                objectName: "joint_164"
                                                                position: Qt.vector3d(-0.138256, -0.114366, 0.00664066)
                                                            }
                                                            Node {
                                                                id: joint_165
                                                                objectName: "joint_165"
                                                                position: Qt.vector3d(-0.203306, -0.168176, 0.00976508)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_158
                                                        objectName: "joint_158"
                                                        position: Qt.vector3d(-0.094446, -0.0781119, -0.0022504)
                                                    }
                                                    Node {
                                                        id: joint_159
                                                        objectName: "joint_159"
                                                        position: Qt.vector3d(-0.153475, -0.126932, -0.0036569)
                                                    }
                                                    Node {
                                                        id: joint_160
                                                        objectName: "joint_160"
                                                        position: Qt.vector3d(-0.212503, -0.175752, -0.0050634)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_188
                                                objectName: "joint_188"
                                                position: Qt.vector3d(-0.113433, 0.0284209, -0.0212275)
                                            }
                                            Node {
                                                id: joint_189
                                                objectName: "joint_189"
                                                position: Qt.vector3d(-0.118713, -0.0179871, -0.076583)
                                            }
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(-0.121764, 0.00665297, 0.0338298)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_211
                                        objectName: "joint_211"
                                        position: Qt.vector3d(-5.53605e-07, 0.110175, -0.0145059)
                                        Node {
                                            id: joint_212
                                            objectName: "joint_212"
                                            position: Qt.vector3d(0.0751473, 0.0698562, 0.0291381)
                                        }
                                        Node {
                                            id: joint_215
                                            objectName: "joint_215"
                                            position: Qt.vector3d(0.0782096, -0.0572462, 0.0175704)
                                            Node {
                                                id: joint_216
                                                objectName: "joint_216"
                                                position: Qt.vector3d(0.0109593, 0.0145311, 0.123304)
                                            }
                                        }
                                        Node {
                                            id: joint_217
                                            objectName: "joint_217"
                                            position: Qt.vector3d(-0.0751473, 0.0698562, 0.0291381)
                                        }
                                        Node {
                                            id: joint_220
                                            objectName: "joint_220"
                                            position: Qt.vector3d(-0.0782096, -0.0572462, 0.0175704)
                                            Node {
                                                id: joint_221
                                                objectName: "joint_221"
                                                position: Qt.vector3d(-0.0109593, 0.0145311, 0.123304)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_213
                                        objectName: "joint_213"
                                        position: Qt.vector3d(0.0917148, 0.176405, 0.122651)
                                        Node {
                                            id: joint_214
                                            objectName: "joint_214"
                                            position: Qt.vector3d(-0.00287067, -0.108935, 0.00450039)
                                        }
                                    }
                                    Node {
                                        id: joint_218
                                        objectName: "joint_218"
                                        position: Qt.vector3d(-0.0917047, 0.176406, 0.122652)
                                        Node {
                                            id: joint_219
                                            objectName: "joint_219"
                                            position: Qt.vector3d(0.0028594, -0.108937, 0.00450025)
                                        }
                                    }
                                    Node {
                                        id: joint_441
                                        objectName: "joint_441"
                                        position: Qt.vector3d(0.0444441, 0.261434, -0.174215)
                                        Node {
                                            id: joint_442
                                            objectName: "joint_442"
                                            position: Qt.vector3d(0.0233839, -0.0415832, -0.00589236)
                                            Node {
                                                id: joint_443
                                                objectName: "joint_443"
                                                position: Qt.vector3d(0.024239, -0.0423316, -0.00753943)
                                                Node {
                                                    id: joint_444
                                                    objectName: "joint_444"
                                                    position: Qt.vector3d(0.0251357, -0.0427371, -0.00881539)
                                                    Node {
                                                        id: joint_445
                                                        objectName: "joint_445"
                                                        position: Qt.vector3d(0.0260137, -0.0428613, -0.00974464)
                                                        Node {
                                                            id: joint_446
                                                            objectName: "joint_446"
                                                            position: Qt.vector3d(0.0268132, -0.042766, -0.0103517)
                                                            Node {
                                                                id: joint_447
                                                                objectName: "joint_447"
                                                                position: Qt.vector3d(0.0274741, -0.042513, -0.010661)
                                                                Node {
                                                                    id: joint_448
                                                                    objectName: "joint_448"
                                                                    position: Qt.vector3d(0.0279363, -0.0421641, -0.0106969)
                                                                    Node {
                                                                        id: joint_449
                                                                        objectName: "joint_449"
                                                                        position: Qt.vector3d(0.0281397, -0.0417812, -0.010484)
                                                                        Node {
                                                                            id: joint_450
                                                                            objectName: "joint_450"
                                                                            position: Qt.vector3d(0.0280243, -0.0414257, -0.0100466)
                                                                            Node {
                                                                                id: joint_451
                                                                                objectName: "joint_451"
                                                                                position: Qt.vector3d(0.0275301, -0.0411598, -0.00940927)
                                                                                Node {
                                                                                    id: joint_452
                                                                                    objectName: "joint_452"
                                                                                    position: Qt.vector3d(0.026597, -0.0410448, -0.0085964)
                                                                                    Node {
                                                                                        id: joint_453
                                                                                        objectName: "joint_453"
                                                                                        position: Qt.vector3d(0.0251649, -0.041143, -0.00763248)
                                                                                        Node {
                                                                                            id: joint_454
                                                                                            objectName: "joint_454"
                                                                                            position: Qt.vector3d(0.0231738, -0.0415156, -0.00654192)
                                                                                            Node {
                                                                                                id: joint_455
                                                                                                objectName: "joint_455"
                                                                                                position: Qt.vector3d(0.0205637, -0.042225, -0.00534918)
                                                                                                Node {
                                                                                                    id: joint_456
                                                                                                    objectName: "joint_456"
                                                                                                    position: Qt.vector3d(0.0172745, -0.0433325, -0.00407871)
                                                                                                    Node {
                                                                                                        id: joint_457
                                                                                                        objectName: "joint_457"
                                                                                                        position: Qt.vector3d(0.0132461, -0.0449001, -0.00275499)
                                                                                                        Node {
                                                                                                            id: joint_458
                                                                                                            objectName: "joint_458"
                                                                                                            position: Qt.vector3d(0.00841846, -0.0469893, -0.00140243)
                                                                                                            Node {
                                                                                                                id: joint_459
                                                                                                                objectName: "joint_459"
                                                                                                                position: Qt.vector3d(0.00273163, -0.0496622, -4.55039e-05)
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
                                        id: joint_460
                                        objectName: "joint_460"
                                        position: Qt.vector3d(-0.0444452, 0.261434, -0.174215)
                                        Node {
                                            id: joint_461
                                            objectName: "joint_461"
                                            position: Qt.vector3d(-0.0233839, -0.0415832, -0.00589236)
                                            Node {
                                                id: joint_462
                                                objectName: "joint_462"
                                                position: Qt.vector3d(-0.024239, -0.0423316, -0.00753943)
                                                Node {
                                                    id: joint_463
                                                    objectName: "joint_463"
                                                    position: Qt.vector3d(-0.0251357, -0.0427371, -0.00881539)
                                                    Node {
                                                        id: joint_464
                                                        objectName: "joint_464"
                                                        position: Qt.vector3d(-0.0260137, -0.0428613, -0.00974464)
                                                        Node {
                                                            id: joint_465
                                                            objectName: "joint_465"
                                                            position: Qt.vector3d(-0.0268132, -0.042766, -0.0103517)
                                                            Node {
                                                                id: joint_466
                                                                objectName: "joint_466"
                                                                position: Qt.vector3d(-0.0274741, -0.042513, -0.010661)
                                                                Node {
                                                                    id: joint_467
                                                                    objectName: "joint_467"
                                                                    position: Qt.vector3d(-0.0279363, -0.0421641, -0.0106969)
                                                                    Node {
                                                                        id: joint_468
                                                                        objectName: "joint_468"
                                                                        position: Qt.vector3d(-0.0281397, -0.0417812, -0.010484)
                                                                        Node {
                                                                            id: joint_469
                                                                            objectName: "joint_469"
                                                                            position: Qt.vector3d(-0.0280243, -0.0414257, -0.0100466)
                                                                            Node {
                                                                                id: joint_470
                                                                                objectName: "joint_470"
                                                                                position: Qt.vector3d(-0.0275301, -0.0411598, -0.00940927)
                                                                                Node {
                                                                                    id: joint_471
                                                                                    objectName: "joint_471"
                                                                                    position: Qt.vector3d(-0.026597, -0.0410448, -0.0085964)
                                                                                    Node {
                                                                                        id: joint_472
                                                                                        objectName: "joint_472"
                                                                                        position: Qt.vector3d(-0.0251649, -0.041143, -0.00763248)
                                                                                        Node {
                                                                                            id: joint_473
                                                                                            objectName: "joint_473"
                                                                                            position: Qt.vector3d(-0.0231738, -0.0415156, -0.00654192)
                                                                                            Node {
                                                                                                id: joint_474
                                                                                                objectName: "joint_474"
                                                                                                position: Qt.vector3d(-0.0205637, -0.042225, -0.00534918)
                                                                                                Node {
                                                                                                    id: joint_475
                                                                                                    objectName: "joint_475"
                                                                                                    position: Qt.vector3d(-0.0172745, -0.0433325, -0.00407871)
                                                                                                    Node {
                                                                                                        id: joint_476
                                                                                                        objectName: "joint_476"
                                                                                                        position: Qt.vector3d(-0.0132461, -0.0449001, -0.00275499)
                                                                                                        Node {
                                                                                                            id: joint_477
                                                                                                            objectName: "joint_477"
                                                                                                            position: Qt.vector3d(-0.00841846, -0.0469893, -0.00140243)
                                                                                                            Node {
                                                                                                                id: joint_478
                                                                                                                objectName: "joint_478"
                                                                                                                position: Qt.vector3d(-0.00273163, -0.0496622, -4.55039e-05)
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
                                    id: joint_191
                                    objectName: "joint_191"
                                    position: Qt.vector3d(0.144049, 0.0795862, 0.0374086)
                                    Node {
                                        id: joint_192
                                        objectName: "joint_192"
                                        position: Qt.vector3d(0.0348725, -0.0458456, -0.00646953)
                                        Node {
                                            id: joint_193
                                            objectName: "joint_193"
                                            position: Qt.vector3d(0.024618, -0.0310248, -0.0368765)
                                        }
                                    }
                                }
                                Node {
                                    id: joint_194
                                    objectName: "joint_194"
                                    position: Qt.vector3d(0.0991594, 0.136895, -0.113667)
                                    Node {
                                        id: joint_195
                                        objectName: "joint_195"
                                        position: Qt.vector3d(0.0241045, -0.0505574, 0.00996281)
                                        Node {
                                            id: joint_196
                                            objectName: "joint_196"
                                            position: Qt.vector3d(0.0337344, -0.0418825, 0.00858348)
                                            Node {
                                                id: joint_197
                                                objectName: "joint_197"
                                                position: Qt.vector3d(0.0461875, -0.0426893, 0.0336263)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_198
                                    objectName: "joint_198"
                                    position: Qt.vector3d(-0.144051, 0.0795867, 0.0374086)
                                    Node {
                                        id: joint_199
                                        objectName: "joint_199"
                                        position: Qt.vector3d(-0.0348726, -0.0458456, -0.00646951)
                                        Node {
                                            id: joint_200
                                            objectName: "joint_200"
                                            position: Qt.vector3d(-0.0246183, -0.0310253, -0.0368768)
                                        }
                                    }
                                }
                                Node {
                                    id: joint_201
                                    objectName: "joint_201"
                                    position: Qt.vector3d(-0.0991541, 0.136895, -0.113667)
                                    Node {
                                        id: joint_202
                                        objectName: "joint_202"
                                        position: Qt.vector3d(-0.0241045, -0.0505575, 0.00996255)
                                        Node {
                                            id: joint_203
                                            objectName: "joint_203"
                                            position: Qt.vector3d(-0.0337346, -0.0418822, 0.00858343)
                                            Node {
                                                id: joint_204
                                                objectName: "joint_204"
                                                position: Qt.vector3d(-0.0461875, -0.0426893, 0.0336263)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_256
                                    objectName: "joint_256"
                                    position: Qt.vector3d(-1.00951e-06, 0.0246755, -0.25577)
                                    Node {
                                        id: joint_257
                                        objectName: "joint_257"
                                        position: Qt.vector3d(0, -0.0033508, -0.0959542)
                                        Node {
                                            id: joint_258
                                            objectName: "joint_258"
                                            position: Qt.vector3d(0, -0.0033508, -0.0959542)
                                            Node {
                                                id: joint_259
                                                objectName: "joint_259"
                                                position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                Node {
                                                    id: joint_260
                                                    objectName: "joint_260"
                                                    position: Qt.vector3d(0, -0.0033508, -0.0959542)
                                                    Node {
                                                        id: joint_261
                                                        objectName: "joint_261"
                                                        position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                        Node {
                                                            id: joint_262
                                                            objectName: "joint_262"
                                                            position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                            Node {
                                                                id: joint_263
                                                                objectName: "joint_263"
                                                                position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                                Node {
                                                                    id: joint_264
                                                                    objectName: "joint_264"
                                                                    position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                                    Node {
                                                                        id: joint_265
                                                                        objectName: "joint_265"
                                                                        position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                                        Node {
                                                                            id: joint_266
                                                                            objectName: "joint_266"
                                                                            position: Qt.vector3d(0, -0.00335067, -0.0959541)
                                                                            Node {
                                                                                id: joint_267
                                                                                objectName: "joint_267"
                                                                                position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                                                Node {
                                                                                    id: joint_268
                                                                                    objectName: "joint_268"
                                                                                    position: Qt.vector3d(0, -0.0033508, -0.0959539)
                                                                                    Node {
                                                                                        id: joint_269
                                                                                        objectName: "joint_269"
                                                                                        position: Qt.vector3d(0, -0.0033508, -0.0959542)
                                                                                        Node {
                                                                                            id: joint_270
                                                                                            objectName: "joint_270"
                                                                                            position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                                                            Node {
                                                                                                id: joint_271
                                                                                                objectName: "joint_271"
                                                                                                position: Qt.vector3d(0, -0.0033508, -0.0959544)
                                                                                                Node {
                                                                                                    id: joint_272
                                                                                                    objectName: "joint_272"
                                                                                                    position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                                                                    Node {
                                                                                                        id: joint_273
                                                                                                        objectName: "joint_273"
                                                                                                        position: Qt.vector3d(0, -0.0033508, -0.0959541)
                                                                                                        Node {
                                                                                                            id: joint_274
                                                                                                            objectName: "joint_274"
                                                                                                            position: Qt.vector3d(0, -0.0033508, -0.0959544)
                                                                                                            Node {
                                                                                                                id: joint_275
                                                                                                                objectName: "joint_275"
                                                                                                                position: Qt.vector3d(0, -0.0033508, -0.0959541)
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
                                    id: joint_276
                                    objectName: "joint_276"
                                    position: Qt.vector3d(-3.25755e-07, 0.054388, 0.142412)
                                    Node {
                                        id: joint_291
                                        objectName: "joint_291"
                                        position: Qt.vector3d(0, -0.0541906, 0.0155389)
                                        Node {
                                            id: joint_306
                                            objectName: "joint_306"
                                            position: Qt.vector3d(0, -0.0541905, 0.0155389)
                                            Node {
                                                id: joint_321
                                                objectName: "joint_321"
                                                position: Qt.vector3d(0, -0.0541905, 0.0155389)
                                                Node {
                                                    id: joint_336
                                                    objectName: "joint_336"
                                                    position: Qt.vector3d(0, -0.0541905, 0.0155389)
                                                    Node {
                                                        id: joint_351
                                                        objectName: "joint_351"
                                                        position: Qt.vector3d(0, -0.0541906, 0.0155389)
                                                        Node {
                                                            id: joint_366
                                                            objectName: "joint_366"
                                                            position: Qt.vector3d(0, -0.0541906, 0.0155389)
                                                            Node {
                                                                id: joint_381
                                                                objectName: "joint_381"
                                                                position: Qt.vector3d(0, -0.0541906, 0.0155389)
                                                                Node {
                                                                    id: joint_396
                                                                    objectName: "joint_396"
                                                                    position: Qt.vector3d(0, -0.0541905, 0.0155389)
                                                                    Node {
                                                                        id: joint_411
                                                                        objectName: "joint_411"
                                                                        position: Qt.vector3d(0, -0.0541906, 0.0155389)
                                                                        Node {
                                                                            id: joint_426
                                                                            objectName: "joint_426"
                                                                            position: Qt.vector3d(0, -0.0541905, 0.0155389)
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
                                    id: joint_277
                                    objectName: "joint_277"
                                    position: Qt.vector3d(0.0623106, 0.0556679, 0.127852)
                                    Node {
                                        id: joint_292
                                        objectName: "joint_292"
                                        position: Qt.vector3d(0.00932423, -0.053853, 0.0139619)
                                        Node {
                                            id: joint_307
                                            objectName: "joint_307"
                                            position: Qt.vector3d(0.00932423, -0.0538519, 0.0139623)
                                            Node {
                                                id: joint_322
                                                objectName: "joint_322"
                                                position: Qt.vector3d(0.00932422, -0.0538514, 0.0139625)
                                                Node {
                                                    id: joint_337
                                                    objectName: "joint_337"
                                                    position: Qt.vector3d(0.00932422, -0.0538507, 0.0139628)
                                                    Node {
                                                        id: joint_352
                                                        objectName: "joint_352"
                                                        position: Qt.vector3d(0.00932423, -0.0538503, 0.0139629)
                                                        Node {
                                                            id: joint_367
                                                            objectName: "joint_367"
                                                            position: Qt.vector3d(0.00932424, -0.05385, 0.0139631)
                                                            Node {
                                                                id: joint_382
                                                                objectName: "joint_382"
                                                                position: Qt.vector3d(0.00932423, -0.0538498, 0.0139632)
                                                                Node {
                                                                    id: joint_397
                                                                    objectName: "joint_397"
                                                                    position: Qt.vector3d(0.00932424, -0.0538496, 0.0139633)
                                                                    Node {
                                                                        id: joint_412
                                                                        objectName: "joint_412"
                                                                        position: Qt.vector3d(0.00932423, -0.0538494, 0.0139634)
                                                                        Node {
                                                                            id: joint_427
                                                                            objectName: "joint_427"
                                                                            position: Qt.vector3d(0.00932421, -0.0538491, 0.0139635)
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
                                    id: joint_278
                                    objectName: "joint_278"
                                    position: Qt.vector3d(0.113847, 0.0590176, 0.0866772)
                                    Node {
                                        id: joint_293
                                        objectName: "joint_293"
                                        position: Qt.vector3d(0.0170362, -0.0529998, 0.00949731)
                                        Node {
                                            id: joint_308
                                            objectName: "joint_308"
                                            position: Qt.vector3d(0.0170362, -0.052997, 0.00949834)
                                            Node {
                                                id: joint_323
                                                objectName: "joint_323"
                                                position: Qt.vector3d(0.0170362, -0.0529951, 0.00949918)
                                                Node {
                                                    id: joint_338
                                                    objectName: "joint_338"
                                                    position: Qt.vector3d(0.0170362, -0.0529935, 0.00949982)
                                                    Node {
                                                        id: joint_353
                                                        objectName: "joint_353"
                                                        position: Qt.vector3d(0.0170362, -0.0529923, 0.0095003)
                                                        Node {
                                                            id: joint_368
                                                            objectName: "joint_368"
                                                            position: Qt.vector3d(0.0170362, -0.0529913, 0.00950067)
                                                            Node {
                                                                id: joint_383
                                                                objectName: "joint_383"
                                                                position: Qt.vector3d(0.0170362, -0.0529906, 0.00950098)
                                                                Node {
                                                                    id: joint_398
                                                                    objectName: "joint_398"
                                                                    position: Qt.vector3d(0.0170362, -0.0529901, 0.00950122)
                                                                    Node {
                                                                        id: joint_413
                                                                        objectName: "joint_413"
                                                                        position: Qt.vector3d(0.0170362, -0.0529897, 0.00950142)
                                                                        Node {
                                                                            id: joint_428
                                                                            objectName: "joint_428"
                                                                            position: Qt.vector3d(0.0170362, -0.0529891, 0.0095017)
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
                                    id: joint_279
                                    objectName: "joint_279"
                                    position: Qt.vector3d(0.145699, 0.0632302, 0.0259749)
                                    Node {
                                        id: joint_294
                                        objectName: "joint_294"
                                        position: Qt.vector3d(0.0218025, -0.0520148, 0.00290252)
                                        Node {
                                            id: joint_309
                                            objectName: "joint_309"
                                            position: Qt.vector3d(0.0218025, -0.0520123, 0.00290353)
                                            Node {
                                                id: joint_324
                                                objectName: "joint_324"
                                                position: Qt.vector3d(0.0218025, -0.0520103, 0.00290432)
                                                Node {
                                                    id: joint_339
                                                    objectName: "joint_339"
                                                    position: Qt.vector3d(0.0218025, -0.0520089, 0.00290494)
                                                    Node {
                                                        id: joint_354
                                                        objectName: "joint_354"
                                                        position: Qt.vector3d(0.0218025, -0.0520075, 0.00290542)
                                                        Node {
                                                            id: joint_369
                                                            objectName: "joint_369"
                                                            position: Qt.vector3d(0.0218025, -0.0520067, 0.00290578)
                                                            Node {
                                                                id: joint_384
                                                                objectName: "joint_384"
                                                                position: Qt.vector3d(0.0218025, -0.052006, 0.00290607)
                                                                Node {
                                                                    id: joint_399
                                                                    objectName: "joint_399"
                                                                    position: Qt.vector3d(0.0218025, -0.0520055, 0.0029063)
                                                                    Node {
                                                                        id: joint_414
                                                                        objectName: "joint_414"
                                                                        position: Qt.vector3d(0.0218025, -0.052005, 0.00290651)
                                                                        Node {
                                                                            id: joint_429
                                                                            objectName: "joint_429"
                                                                            position: Qt.vector3d(0.0218024, -0.0520047, 0.00290676)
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
                                    id: joint_280
                                    objectName: "joint_280"
                                    position: Qt.vector3d(0.152358, 0.0668979, -0.0416341)
                                    Node {
                                        id: joint_295
                                        objectName: "joint_295"
                                        position: Qt.vector3d(0.0227989, -0.0512759, -0.00496584)
                                        Node {
                                            id: joint_310
                                            objectName: "joint_310"
                                            position: Qt.vector3d(0.0227989, -0.051275, -0.00496539)
                                            Node {
                                                id: joint_325
                                                objectName: "joint_325"
                                                position: Qt.vector3d(0.0227989, -0.051274, -0.00496503)
                                                Node {
                                                    id: joint_340
                                                    objectName: "joint_340"
                                                    position: Qt.vector3d(0.0227989, -0.0512733, -0.00496476)
                                                    Node {
                                                        id: joint_355
                                                        objectName: "joint_355"
                                                        position: Qt.vector3d(0.0227989, -0.0512729, -0.00496456)
                                                        Node {
                                                            id: joint_370
                                                            objectName: "joint_370"
                                                            position: Qt.vector3d(0.0227989, -0.0512725, -0.00496441)
                                                            Node {
                                                                id: joint_385
                                                                objectName: "joint_385"
                                                                position: Qt.vector3d(0.0227989, -0.0512723, -0.00496429)
                                                                Node {
                                                                    id: joint_400
                                                                    objectName: "joint_400"
                                                                    position: Qt.vector3d(0.0227989, -0.051272, -0.00496418)
                                                                    Node {
                                                                        id: joint_415
                                                                        objectName: "joint_415"
                                                                        position: Qt.vector3d(0.0227989, -0.0512718, -0.00496408)
                                                                        Node {
                                                                            id: joint_430
                                                                            objectName: "joint_430"
                                                                            position: Qt.vector3d(0.0227988, -0.0512716, -0.00496396)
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
                                    id: joint_281
                                    objectName: "joint_281"
                                    position: Qt.vector3d(0.132672, 0.0690383, -0.100253)
                                    Node {
                                        id: joint_296
                                        objectName: "joint_296"
                                        position: Qt.vector3d(0.0198532, -0.0509477, -0.0132794)
                                        Node {
                                            id: joint_311
                                            objectName: "joint_311"
                                            position: Qt.vector3d(0.0198532, -0.0509449, -0.0132782)
                                            Node {
                                                id: joint_326
                                                objectName: "joint_326"
                                                position: Qt.vector3d(0.0198532, -0.0509424, -0.0132773)
                                                Node {
                                                    id: joint_341
                                                    objectName: "joint_341"
                                                    position: Qt.vector3d(0.0198532, -0.0509407, -0.0132766)
                                                    Node {
                                                        id: joint_356
                                                        objectName: "joint_356"
                                                        position: Qt.vector3d(0.0198532, -0.0509393, -0.013276)
                                                        Node {
                                                            id: joint_371
                                                            objectName: "joint_371"
                                                            position: Qt.vector3d(0.0198532, -0.0509383, -0.0132756)
                                                            Node {
                                                                id: joint_386
                                                                objectName: "joint_386"
                                                                position: Qt.vector3d(0.0198532, -0.0509375, -0.0132752)
                                                                Node {
                                                                    id: joint_401
                                                                    objectName: "joint_401"
                                                                    position: Qt.vector3d(0.0198532, -0.050937, -0.0132749)
                                                                    Node {
                                                                        id: joint_416
                                                                        objectName: "joint_416"
                                                                        position: Qt.vector3d(0.0198532, -0.0509363, -0.0132747)
                                                                        Node {
                                                                            id: joint_431
                                                                            objectName: "joint_431"
                                                                            position: Qt.vector3d(0.0198531, -0.0509357, -0.0132745)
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
                                    id: joint_282
                                    objectName: "joint_282"
                                    position: Qt.vector3d(0.0900466, 0.0699881, -0.146094)
                                    Node {
                                        id: joint_297
                                        objectName: "joint_297"
                                        position: Qt.vector3d(0.0134747, -0.0509635, -0.0197923)
                                        Node {
                                            id: joint_312
                                            objectName: "joint_312"
                                            position: Qt.vector3d(0.0134747, -0.0509616, -0.0197916)
                                            Node {
                                                id: joint_327
                                                objectName: "joint_327"
                                                position: Qt.vector3d(0.0134747, -0.0509603, -0.019791)
                                                Node {
                                                    id: joint_342
                                                    objectName: "joint_342"
                                                    position: Qt.vector3d(0.0134747, -0.050959, -0.0197905)
                                                    Node {
                                                        id: joint_357
                                                        objectName: "joint_357"
                                                        position: Qt.vector3d(0.0134747, -0.0509582, -0.0197902)
                                                        Node {
                                                            id: joint_372
                                                            objectName: "joint_372"
                                                            position: Qt.vector3d(0.0134747, -0.0509575, -0.0197899)
                                                            Node {
                                                                id: joint_387
                                                                objectName: "joint_387"
                                                                position: Qt.vector3d(0.0134747, -0.0509571, -0.0197897)
                                                                Node {
                                                                    id: joint_402
                                                                    objectName: "joint_402"
                                                                    position: Qt.vector3d(0.0134747, -0.0509567, -0.0197895)
                                                                    Node {
                                                                        id: joint_417
                                                                        objectName: "joint_417"
                                                                        position: Qt.vector3d(0.0134747, -0.0509563, -0.0197894)
                                                                        Node {
                                                                            id: joint_432
                                                                            objectName: "joint_432"
                                                                            position: Qt.vector3d(0.0134747, -0.0509562, -0.0197893)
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
                                    id: joint_283
                                    objectName: "joint_283"
                                    position: Qt.vector3d(0.0318511, 0.0702393, -0.171197)
                                    Node {
                                        id: joint_298
                                        objectName: "joint_298"
                                        position: Qt.vector3d(0.00476627, -0.0510729, -0.0233632)
                                        Node {
                                            id: joint_313
                                            objectName: "joint_313"
                                            position: Qt.vector3d(0.00476626, -0.0510729, -0.0233631)
                                            Node {
                                                id: joint_328
                                                objectName: "joint_328"
                                                position: Qt.vector3d(0.00476626, -0.0510728, -0.023363)
                                                Node {
                                                    id: joint_343
                                                    objectName: "joint_343"
                                                    position: Qt.vector3d(0.00476626, -0.0510725, -0.0233629)
                                                    Node {
                                                        id: joint_358
                                                        objectName: "joint_358"
                                                        position: Qt.vector3d(0.00476627, -0.0510725, -0.0233629)
                                                        Node {
                                                            id: joint_373
                                                            objectName: "joint_373"
                                                            position: Qt.vector3d(0.00476627, -0.0510724, -0.0233628)
                                                            Node {
                                                                id: joint_388
                                                                objectName: "joint_388"
                                                                position: Qt.vector3d(0.00476627, -0.0510721, -0.0233628)
                                                                Node {
                                                                    id: joint_403
                                                                    objectName: "joint_403"
                                                                    position: Qt.vector3d(0.00476627, -0.0510723, -0.0233628)
                                                                    Node {
                                                                        id: joint_418
                                                                        objectName: "joint_418"
                                                                        position: Qt.vector3d(0.00476626, -0.0510723, -0.0233628)
                                                                        Node {
                                                                            id: joint_433
                                                                            objectName: "joint_433"
                                                                            position: Qt.vector3d(0.00476626, -0.0510724, -0.0233627)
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
                                    id: joint_284
                                    objectName: "joint_284"
                                    position: Qt.vector3d(-0.0318519, 0.0702393, -0.171197)
                                    Node {
                                        id: joint_299
                                        objectName: "joint_299"
                                        position: Qt.vector3d(-0.00476627, -0.0510729, -0.0233632)
                                        Node {
                                            id: joint_314
                                            objectName: "joint_314"
                                            position: Qt.vector3d(-0.00476627, -0.0510729, -0.0233631)
                                            Node {
                                                id: joint_329
                                                objectName: "joint_329"
                                                position: Qt.vector3d(-0.00476627, -0.0510728, -0.023363)
                                                Node {
                                                    id: joint_344
                                                    objectName: "joint_344"
                                                    position: Qt.vector3d(-0.00476627, -0.0510725, -0.0233629)
                                                    Node {
                                                        id: joint_359
                                                        objectName: "joint_359"
                                                        position: Qt.vector3d(-0.00476627, -0.0510725, -0.0233629)
                                                        Node {
                                                            id: joint_374
                                                            objectName: "joint_374"
                                                            position: Qt.vector3d(-0.00476627, -0.0510724, -0.0233628)
                                                            Node {
                                                                id: joint_389
                                                                objectName: "joint_389"
                                                                position: Qt.vector3d(-0.00476627, -0.0510721, -0.0233628)
                                                                Node {
                                                                    id: joint_404
                                                                    objectName: "joint_404"
                                                                    position: Qt.vector3d(-0.00476627, -0.0510723, -0.0233628)
                                                                    Node {
                                                                        id: joint_419
                                                                        objectName: "joint_419"
                                                                        position: Qt.vector3d(-0.00476626, -0.0510723, -0.0233628)
                                                                        Node {
                                                                            id: joint_434
                                                                            objectName: "joint_434"
                                                                            position: Qt.vector3d(-0.00476627, -0.0510724, -0.0233628)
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
                                    id: joint_285
                                    objectName: "joint_285"
                                    position: Qt.vector3d(-0.0900474, 0.0699881, -0.146094)
                                    Node {
                                        id: joint_300
                                        objectName: "joint_300"
                                        position: Qt.vector3d(-0.0134747, -0.0509635, -0.0197922)
                                        Node {
                                            id: joint_315
                                            objectName: "joint_315"
                                            position: Qt.vector3d(-0.0134747, -0.0509616, -0.0197916)
                                            Node {
                                                id: joint_330
                                                objectName: "joint_330"
                                                position: Qt.vector3d(-0.0134747, -0.0509603, -0.019791)
                                                Node {
                                                    id: joint_345
                                                    objectName: "joint_345"
                                                    position: Qt.vector3d(-0.0134747, -0.050959, -0.0197905)
                                                    Node {
                                                        id: joint_360
                                                        objectName: "joint_360"
                                                        position: Qt.vector3d(-0.0134747, -0.0509582, -0.0197902)
                                                        Node {
                                                            id: joint_375
                                                            objectName: "joint_375"
                                                            position: Qt.vector3d(-0.0134747, -0.0509575, -0.0197899)
                                                            Node {
                                                                id: joint_390
                                                                objectName: "joint_390"
                                                                position: Qt.vector3d(-0.0134747, -0.0509571, -0.0197897)
                                                                Node {
                                                                    id: joint_405
                                                                    objectName: "joint_405"
                                                                    position: Qt.vector3d(-0.0134747, -0.0509567, -0.0197895)
                                                                    Node {
                                                                        id: joint_420
                                                                        objectName: "joint_420"
                                                                        position: Qt.vector3d(-0.0134747, -0.0509563, -0.0197894)
                                                                        Node {
                                                                            id: joint_435
                                                                            objectName: "joint_435"
                                                                            position: Qt.vector3d(-0.0134747, -0.0509562, -0.0197893)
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
                                    id: joint_286
                                    objectName: "joint_286"
                                    position: Qt.vector3d(-0.132673, 0.0690383, -0.100253)
                                    Node {
                                        id: joint_301
                                        objectName: "joint_301"
                                        position: Qt.vector3d(-0.0198532, -0.0509477, -0.0132794)
                                        Node {
                                            id: joint_316
                                            objectName: "joint_316"
                                            position: Qt.vector3d(-0.0198532, -0.0509449, -0.0132782)
                                            Node {
                                                id: joint_331
                                                objectName: "joint_331"
                                                position: Qt.vector3d(-0.0198532, -0.0509424, -0.0132773)
                                                Node {
                                                    id: joint_346
                                                    objectName: "joint_346"
                                                    position: Qt.vector3d(-0.0198532, -0.0509407, -0.0132765)
                                                    Node {
                                                        id: joint_361
                                                        objectName: "joint_361"
                                                        position: Qt.vector3d(-0.0198532, -0.0509393, -0.013276)
                                                        Node {
                                                            id: joint_376
                                                            objectName: "joint_376"
                                                            position: Qt.vector3d(-0.0198532, -0.0509383, -0.0132756)
                                                            Node {
                                                                id: joint_391
                                                                objectName: "joint_391"
                                                                position: Qt.vector3d(-0.0198532, -0.0509375, -0.0132752)
                                                                Node {
                                                                    id: joint_406
                                                                    objectName: "joint_406"
                                                                    position: Qt.vector3d(-0.0198532, -0.050937, -0.0132749)
                                                                    Node {
                                                                        id: joint_421
                                                                        objectName: "joint_421"
                                                                        position: Qt.vector3d(-0.0198531, -0.0509364, -0.0132747)
                                                                        Node {
                                                                            id: joint_436
                                                                            objectName: "joint_436"
                                                                            position: Qt.vector3d(-0.0198531, -0.0509357, -0.0132745)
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
                                    id: joint_287
                                    objectName: "joint_287"
                                    position: Qt.vector3d(-0.152358, 0.0668979, -0.041634)
                                    Node {
                                        id: joint_302
                                        objectName: "joint_302"
                                        position: Qt.vector3d(-0.0227989, -0.0512761, -0.00496583)
                                        Node {
                                            id: joint_317
                                            objectName: "joint_317"
                                            position: Qt.vector3d(-0.0227989, -0.051275, -0.00496538)
                                            Node {
                                                id: joint_332
                                                objectName: "joint_332"
                                                position: Qt.vector3d(-0.0227989, -0.051274, -0.00496503)
                                                Node {
                                                    id: joint_347
                                                    objectName: "joint_347"
                                                    position: Qt.vector3d(-0.0227989, -0.0512733, -0.00496476)
                                                    Node {
                                                        id: joint_362
                                                        objectName: "joint_362"
                                                        position: Qt.vector3d(-0.0227989, -0.0512728, -0.00496455)
                                                        Node {
                                                            id: joint_377
                                                            objectName: "joint_377"
                                                            position: Qt.vector3d(-0.0227989, -0.0512725, -0.0049644)
                                                            Node {
                                                                id: joint_392
                                                                objectName: "joint_392"
                                                                position: Qt.vector3d(-0.0227989, -0.0512723, -0.00496427)
                                                                Node {
                                                                    id: joint_407
                                                                    objectName: "joint_407"
                                                                    position: Qt.vector3d(-0.0227989, -0.051272, -0.00496417)
                                                                    Node {
                                                                        id: joint_422
                                                                        objectName: "joint_422"
                                                                        position: Qt.vector3d(-0.0227989, -0.0512718, -0.00496408)
                                                                        Node {
                                                                            id: joint_437
                                                                            objectName: "joint_437"
                                                                            position: Qt.vector3d(-0.0227989, -0.0512716, -0.00496399)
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
                                    id: joint_288
                                    objectName: "joint_288"
                                    position: Qt.vector3d(-0.145699, 0.0632302, 0.0259749)
                                    Node {
                                        id: joint_303
                                        objectName: "joint_303"
                                        position: Qt.vector3d(-0.0218024, -0.0520148, 0.00290252)
                                        Node {
                                            id: joint_318
                                            objectName: "joint_318"
                                            position: Qt.vector3d(-0.0218025, -0.0520123, 0.00290353)
                                            Node {
                                                id: joint_333
                                                objectName: "joint_333"
                                                position: Qt.vector3d(-0.0218025, -0.0520103, 0.00290432)
                                                Node {
                                                    id: joint_348
                                                    objectName: "joint_348"
                                                    position: Qt.vector3d(-0.0218025, -0.0520089, 0.00290495)
                                                    Node {
                                                        id: joint_363
                                                        objectName: "joint_363"
                                                        position: Qt.vector3d(-0.0218025, -0.0520075, 0.00290542)
                                                        Node {
                                                            id: joint_378
                                                            objectName: "joint_378"
                                                            position: Qt.vector3d(-0.0218025, -0.0520067, 0.00290579)
                                                            Node {
                                                                id: joint_393
                                                                objectName: "joint_393"
                                                                position: Qt.vector3d(-0.0218024, -0.052006, 0.00290607)
                                                                Node {
                                                                    id: joint_408
                                                                    objectName: "joint_408"
                                                                    position: Qt.vector3d(-0.0218025, -0.0520055, 0.00290631)
                                                                    Node {
                                                                        id: joint_423
                                                                        objectName: "joint_423"
                                                                        position: Qt.vector3d(-0.0218024, -0.052005, 0.00290651)
                                                                        Node {
                                                                            id: joint_438
                                                                            objectName: "joint_438"
                                                                            position: Qt.vector3d(-0.0218025, -0.0520047, 0.00290674)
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
                                    id: joint_289
                                    objectName: "joint_289"
                                    position: Qt.vector3d(-0.113848, 0.0590176, 0.0866773)
                                    Node {
                                        id: joint_304
                                        objectName: "joint_304"
                                        position: Qt.vector3d(-0.0170362, -0.0529998, 0.00949733)
                                        Node {
                                            id: joint_319
                                            objectName: "joint_319"
                                            position: Qt.vector3d(-0.0170362, -0.052997, 0.00949834)
                                            Node {
                                                id: joint_334
                                                objectName: "joint_334"
                                                position: Qt.vector3d(-0.0170362, -0.0529951, 0.00949918)
                                                Node {
                                                    id: joint_349
                                                    objectName: "joint_349"
                                                    position: Qt.vector3d(-0.0170362, -0.0529935, 0.00949982)
                                                    Node {
                                                        id: joint_364
                                                        objectName: "joint_364"
                                                        position: Qt.vector3d(-0.0170362, -0.0529923, 0.0095003)
                                                        Node {
                                                            id: joint_379
                                                            objectName: "joint_379"
                                                            position: Qt.vector3d(-0.0170362, -0.0529913, 0.00950069)
                                                            Node {
                                                                id: joint_394
                                                                objectName: "joint_394"
                                                                position: Qt.vector3d(-0.0170362, -0.0529906, 0.00950096)
                                                                Node {
                                                                    id: joint_409
                                                                    objectName: "joint_409"
                                                                    position: Qt.vector3d(-0.0170362, -0.0529901, 0.00950124)
                                                                    Node {
                                                                        id: joint_424
                                                                        objectName: "joint_424"
                                                                        position: Qt.vector3d(-0.0170362, -0.0529897, 0.00950144)
                                                                        Node {
                                                                            id: joint_439
                                                                            objectName: "joint_439"
                                                                            position: Qt.vector3d(-0.0170362, -0.0529891, 0.00950168)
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
                                    id: joint_290
                                    objectName: "joint_290"
                                    position: Qt.vector3d(-0.0623112, 0.0556679, 0.127852)
                                    Node {
                                        id: joint_305
                                        objectName: "joint_305"
                                        position: Qt.vector3d(-0.00932421, -0.053853, 0.0139619)
                                        Node {
                                            id: joint_320
                                            objectName: "joint_320"
                                            position: Qt.vector3d(-0.00932422, -0.0538519, 0.0139623)
                                            Node {
                                                id: joint_335
                                                objectName: "joint_335"
                                                position: Qt.vector3d(-0.00932423, -0.0538514, 0.0139625)
                                                Node {
                                                    id: joint_350
                                                    objectName: "joint_350"
                                                    position: Qt.vector3d(-0.00932422, -0.0538507, 0.0139628)
                                                    Node {
                                                        id: joint_365
                                                        objectName: "joint_365"
                                                        position: Qt.vector3d(-0.00932423, -0.0538503, 0.0139629)
                                                        Node {
                                                            id: joint_380
                                                            objectName: "joint_380"
                                                            position: Qt.vector3d(-0.00932423, -0.05385, 0.0139631)
                                                            Node {
                                                                id: joint_395
                                                                objectName: "joint_395"
                                                                position: Qt.vector3d(-0.00932422, -0.0538498, 0.0139632)
                                                                Node {
                                                                    id: joint_410
                                                                    objectName: "joint_410"
                                                                    position: Qt.vector3d(-0.00932423, -0.0538496, 0.0139633)
                                                                    Node {
                                                                        id: joint_425
                                                                        objectName: "joint_425"
                                                                        position: Qt.vector3d(-0.00932422, -0.0538494, 0.0139634)
                                                                        Node {
                                                                            id: joint_440
                                                                            objectName: "joint_440"
                                                                            position: Qt.vector3d(-0.00932423, -0.0538491, 0.0139635)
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
                id: joint_224
                objectName: "joint_224"
                position: Qt.vector3d(0.204812, -0.0182812, 0.013641)
                Node {
                    id: joint_225
                    objectName: "joint_225"
                    position: Qt.vector3d(0, 0.177994, 0)
                    Node {
                        id: joint_226
                        objectName: "joint_226"
                        position: Qt.vector3d(-0.0268448, -0.140552, 0.197046)
                    }
                }
            }
            Node {
                id: joint_227
                objectName: "joint_227"
                position: Qt.vector3d(-0.204812, -0.0182812, 0.013641)
                Node {
                    id: joint_228
                    objectName: "joint_228"
                    position: Qt.vector3d(0, 0.177994, 0)
                    Node {
                        id: joint_229
                        objectName: "joint_229"
                        position: Qt.vector3d(0.0268572, -0.140384, 0.196754)
                    }
                }
            }
        }
        Model {
            id: part_0
            objectName: "part_0"
            source: "meshes/part_0_mesh.mesh"
            skin: skin646
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget495,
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
            skin: skin646
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget508,
                focus_eyes_morphtarget509,
                talk_open_morphtarget510,
                laugh_morphtarget511,
                smile_morphtarget512,
                talk_wide_morphtarget513,
                talk_round_morphtarget514
            ]
        }
        Model {
            id: cutout_2
            objectName: "cutout_2"
            source: "meshes/cutout_2_mesh.mesh"
            skin: skin646
            materials: [
                cutout_2_material
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin646
            materials: [
                part_3_material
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
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin646
            materials: [
                part_4_material
            ]
            morphTargets: [
                blink_morphtarget535,
                happy_eyes_morphtarget536,
                focus_eyes_morphtarget537,
                talk_open_morphtarget538,
                laugh_morphtarget539,
                smile_morphtarget540,
                talk_wide_morphtarget541,
                talk_round_morphtarget542
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin646
            materials: [
                part_5_material
            ]
            morphTargets: [
                blink_morphtarget547,
                happy_eyes_morphtarget548,
                focus_eyes_morphtarget549,
                talk_open_morphtarget550,
                laugh_morphtarget551,
                smile_morphtarget552,
                talk_wide_morphtarget553,
                talk_round_morphtarget554
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin646
            materials: [
                part_6_material
            ]
            morphTargets: [
                blink_morphtarget559,
                happy_eyes_morphtarget560,
                focus_eyes_morphtarget561,
                talk_open_morphtarget562,
                laugh_morphtarget563,
                smile_morphtarget564,
                talk_wide_morphtarget565,
                talk_round_morphtarget566
            ]
        }
        Model {
            id: cutout_7
            objectName: "cutout_7"
            source: "meshes/cutout_7_mesh.mesh"
            skin: skin646
            materials: [
                cutout_7_material
            ]
            morphTargets: [
                blink_morphtarget571,
                happy_eyes_morphtarget572,
                focus_eyes_morphtarget573,
                talk_open_morphtarget574,
                laugh_morphtarget575,
                smile_morphtarget576,
                talk_wide_morphtarget577,
                talk_round_morphtarget578
            ]
        }
        Model {
            id: cutout_8
            objectName: "cutout_8"
            source: "meshes/cutout_8_mesh.mesh"
            skin: skin646
            materials: [
                cutout_8_material
            ]
            morphTargets: [
                blink_morphtarget583,
                happy_eyes_morphtarget584,
                focus_eyes_morphtarget585,
                talk_open_morphtarget586,
                laugh_morphtarget587,
                smile_morphtarget588,
                talk_wide_morphtarget589,
                talk_round_morphtarget590
            ]
        }
        Model {
            id: part_9
            objectName: "part_9"
            source: "meshes/part_9_mesh.mesh"
            skin: skin646
            materials: [
                part_9_material
            ]
            morphTargets: [
                blink_morphtarget595,
                happy_eyes_morphtarget596,
                focus_eyes_morphtarget597,
                talk_open_morphtarget598,
                laugh_morphtarget599,
                smile_morphtarget600,
                talk_wide_morphtarget601,
                talk_round_morphtarget602
            ]
        }
        Model {
            id: cutout_10
            objectName: "cutout_10"
            source: "meshes/cutout_10_mesh.mesh"
            skin: skin646
            materials: [
                cutout_10_material
            ]
            morphTargets: [
                blink_morphtarget607,
                happy_eyes_morphtarget608,
                focus_eyes_morphtarget609,
                talk_open_morphtarget610,
                laugh_morphtarget611,
                smile_morphtarget612,
                talk_wide_morphtarget613,
                talk_round_morphtarget614
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin646
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin646
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin646
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin646
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin646
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin646
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin646
            materials: [
                part_17_material
            ]
        }
    }

    // Animations:
}
