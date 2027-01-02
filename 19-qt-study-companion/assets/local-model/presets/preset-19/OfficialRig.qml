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
    Texture { id: detail1Texture; source: "layers/detail_01.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

    readonly property var rigHairChains: [[joint_094, joint_095], [joint_102, joint_103], [joint_089, joint_090]]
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
    property real avatarCenter: 1.444319
    property real avatarHeight: 3.213470
    property real avatarWidth: 1.832703

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData510: "maps/textureData510.png"
    property url textureData520: "maps/textureData520.png"
    property url textureData530: "maps/textureData530.png"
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
        source: node.textureData510
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData520
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData530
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
        grade: Qt.vector3d(1.055, 1.025, 1.010)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.165
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.959, 0.940)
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
        id: talk_open_morphtarget389
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget390
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget391
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget392
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget393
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
        id: blink_morphtarget398
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget399
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget400
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget401
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget402
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget403
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget404
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget405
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
        id: blink_morphtarget410
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget411
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget412
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget413
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget414
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget415
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget416
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget417
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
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
    PrincipledMaterial {
        id: cutout_5_material
        objectName: "cutout_5"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget426
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget427
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget428
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget429
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget430
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget431
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget432
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget433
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
        grade: Qt.vector3d(1.055, 1.025, 1.010)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.165
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.959, 0.940)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget438
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget439
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget440
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget441
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget442
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget443
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget444
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget445
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: blend_7_material
        objectName: "blend_7"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget450
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget451
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget452
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget453
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget454
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget455
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget456
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget457
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_8_material
        objectName: "part_8"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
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
        id: part_9_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.055, 1.025, 1.010)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.165
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.959, 0.940)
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
    OfficialRampMaterial {
        id: part_10_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.025, 1.010)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.165
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.959, 0.940)
        roughnessValue: 0.600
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
    MorphTarget {
        id: talk_round_morphtarget493
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: blend_11_material
        objectName: "blend_11"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget498
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget499
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget500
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
        id: smile_morphtarget503
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget504
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget505
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        detailGrade: Qt.vector3d(1.450, 1.200, 1.050)
        grade: Qt.vector3d(1.055, 1.025, 1.010)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.165
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.959, 0.940)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.005, 0.945, 0.900)
        shadowFloor: 0.780
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.024
        colorSaturation: 1.060
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.930, 0.898)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.025, 1.010)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.165
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.959, 0.940)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.025, 1.010)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.165
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.959, 0.940)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget374
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.005, 0.945, 0.900)
        shadowFloor: 0.780
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.024
        colorSaturation: 1.060
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.930, 0.898)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_18_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.120, 1.095, 1.050)
        shadowFloor: 0.780
        specularAmount: 0.098
        rimAmount: 0.068
        colorContrast: 1.092
        colorSaturation: 1.185
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.896, 0.847)
        roughnessValue: 0.420
    }
    MorphTarget {
        id: happy_eyes_morphtarget375
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget376
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_19_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.120, 1.095, 1.050)
        shadowFloor: 0.780
        specularAmount: 0.098
        rimAmount: 0.068
        colorContrast: 1.092
        colorSaturation: 1.185
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.896, 0.847)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_21_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.025, 1.010)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.080
        colorSaturation: 1.165
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.420, 0.150)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.959, 0.940)
        roughnessValue: 0.600
    }
    Skin {
        id: skin539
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
            eye_r,
            joint_013,
            eye_l,
            joint_015,
            joint_016,
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_020,
            joint_021,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
            joint_025,
            joint_026,
            joint_027,
            joint_028,
            joint_029,
            joint_030,
            joint_031,
            joint_032,
            clavicle_r,
            joint_034,
            upper_arm_r,
            joint_036,
            joint_037,
            joint_038,
            joint_039,
            forearm_r,
            joint_041,
            joint_042,
            joint_043,
            joint_044,
            wrist_r,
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
            thigh_r,
            knee_r,
            ankle_r,
            joint_263,
            thigh_l,
            knee_l,
            ankle_l,
            joint_267,
            knee_helper_l,
            knee_helper_r,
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
            joint_365
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.19411, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.22228, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.69644, 0, 0, 1, 0.0673212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.69248, 0, 0, 1, -0.0320114, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.70846, 0, 0, 1, -0.0337459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.86545, 0, 0, 1, -0.0491198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -2.03231, 0, 0, 1, -0.0540989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -2.37034, 0, 0, 1, 0.0414367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.96429e-07, 0, 1, 0, -2.48026, 0, 0, 1, 0.0354568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.92845, 0, 0, 1, -0.027539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0529086, 0, 1, 0, -2.59327, 0, 0, 1, -0.0105434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0644595, 0, 1, 0, -2.58123, 0, 0, 1, -0.0704382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0529086, 0, 1, 0, -2.59327, 0, 0, 1, -0.00732507, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0644595, 0, 1, 0, -2.58123, 0, 0, 1, -0.0704385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.61113, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.61113, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -0.950398, 0, 0, 1, -0.0449568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.268275, 0, 0, 1, 0.0394541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211266, 0, 1, 0, 0, 0, 0, 1, -0.0778124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.61113, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.61113, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -0.950398, 0, 0, 1, -0.0449573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.268275, 0, 0, 1, 0.0394541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211266, 0, 1, 0, 0, 0, 0, 1, -0.0778124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132674, 0, 1, 0, -1.66241, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132679, 0, 1, 0, -1.66241, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13851, 0, 1, 0, -1.52628, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13851, 0, 1, 0, -1.52628, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155519, 0, 1, 0, -1.90087, 0, 0, 1, 0.00438503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156947, 0, 1, 0, -1.90103, 0, 0, 1, -0.075145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.31913, 0, 0, 1, 0.0494105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.31913, 0, 0, 1, 0.0494105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.27611, 0, 0, 1, 0.0514376, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.27611, 0, 0, 1, 0.0514376, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.361287, 0, 1, 0, -2.13882, 0, 0, 1, 0.0542239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.273788, 0, 1, 0, -2.20289, 0, 0, 1, 0.0529236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.336288, 0, 1, 0, -2.15712, 0, 0, 1, 0.0538524, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.398787, 0, 1, 0, -2.11136, 0, 0, 1, 0.0547811, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.486287, 0, 1, 0, -2.04729, 0, 0, 1, 0.0550511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.660982, 0, 1, 0, -1.91936, 0, 0, 1, 0.0518168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.570467, 0, 1, 0, -1.98564, 0, 0, 1, 0.0534926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.631695, 0, 1, 0, -1.9408, 0, 0, 1, 0.052359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.692924, 0, 1, 0, -1.89597, 0, 0, 1, 0.0512254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.777445, 0, 1, 0, -1.83407, 0, 0, 1, 0.0496606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.783791, 0, 1, 0, -1.8172, 0, 0, 1, 0.0319349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.817888, 0, 1, 0, -1.77389, 0, 0, 1, -0.00445384, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.844496, 0, 1, 0, -1.74273, 0, 0, 1, -0.0246142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.884345, 0, 1, 0, -1.7715, 0, 0, 1, 0.0177232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.924436, 0, 1, 0, -1.73575, 0, 0, 1, 0.0198095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.95258, 0, 1, 0, -1.71801, 0, 0, 1, 0.0209393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.885889, 0, 1, 0, -1.77601, 0, 0, 1, 0.0456223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.927443, 0, 1, 0, -1.73681, 0, 0, 1, 0.0466484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.961626, 0, 1, 0, -1.71726, 0, 0, 1, 0.0473045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.877628, 0, 1, 0, -1.77423, 0, 0, 1, 0.0716266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.917255, 0, 1, 0, -1.7377, 0, 0, 1, 0.0725403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.95018, 0, 1, 0, -1.71889, 0, 0, 1, 0.0733396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.859431, 0, 1, 0, -1.76888, 0, 0, 1, 0.0936664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.889114, 0, 1, 0, -1.74014, 0, 0, 1, 0.0966611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.910882, 0, 1, 0, -1.72604, 0, 0, 1, 0.0973505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.897997, 0, 1, 0, -1.70873, 0, 0, 1, 0.0719447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.948574, 0, 1, 0, -1.66298, 0, 0, 1, 0.152954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.10989, 0, 1, 0, -1.516, 0, 0, 1, 0.209819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.9165, 0, 1, 0, -1.69228, 0, 0, 1, 0.031812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695587, 0, 1, 0, -1.88277, 0, 0, 1, 0.113223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.694987, 0, 1, 0, -1.84465, 0, 0, 1, 0.169928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.728234, 0, 1, 0, -1.79681, 0, 0, 1, 0.196334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.779013, 0, 1, 0, -1.77387, 0, 0, 1, 0.172179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0206496, 0, 1, 0, -2.48556, 0, 0, 1, -0.0699483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0206494, 0, 1, 0, -2.48556, 0, 0, 1, -0.0699483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.71429e-06, 0, 1, 0, -2.48511, 0, 0, 1, -0.0699483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0291644, 0, 1, 0, -2.62995, 0, 0, 1, -0.123529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0720378, 0, 1, 0, -2.63996, 0, 0, 1, -0.110508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106322, 0, 1, 0, -2.6385, 0, 0, 1, -0.0885076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0291643, 0, 1, 0, -2.62995, 0, 0, 1, -0.123529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0720379, 0, 1, 0, -2.63996, 0, 0, 1, -0.110508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106322, 0, 1, 0, -2.6385, 0, 0, 1, -0.0885075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0547903, 0, 1, 0, -2.76984, 0, 0, 1, -0.0999077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.096377, 0, 1, 0, -2.6939, 0, 0, 1, -0.114937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.110143, 0, 1, 0, -2.61355, 0, 0, 1, -0.102368, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00296711, 0, 1, 0, -2.77779, 0, 0, 1, -0.105763, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0140488, 0, 1, 0, -2.67948, 0, 0, 1, -0.149486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134978, 0, 1, 0, -2.64432, 0, 0, 1, -0.030578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.142307, 0, 1, 0, -2.56659, 0, 0, 1, -0.0286152, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124513, 0, 1, 0, -2.4914, 0, 0, 1, -0.0287242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139215, 0, 1, 0, -2.66342, 0, 0, 1, -0.0491459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151955, 0, 1, 0, -2.5814, 0, 0, 1, -0.0420722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155673, 0, 1, 0, -2.67584, 0, 0, 1, 0.00155883, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203723, 0, 1, 0, -2.75836, 0, 0, 1, 0.069953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.22206, 0, 1, 0, -2.65423, 0, 0, 1, 0.101602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.257831, 0, 1, 0, -2.53187, 0, 0, 1, 0.13813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215874, 0, 1, 0, -2.57825, 0, 0, 1, 0.0636267, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214822, 0, 1, 0, -2.65385, 0, 0, 1, 0.14831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0704851, 0, 1, 0, -2.74134, 0, 0, 1, 0.149673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0829377, 0, 1, 0, -2.63607, 0, 0, 1, 0.189037, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0717878, 0, 1, 0, -2.53047, 0, 0, 1, 0.193628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150116, 0, 1, 0, -2.66448, 0, 0, 1, 0.0792789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155136, 0, 1, 0, -2.53765, 0, 0, 1, 0.0814336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0745727, 0, 1, 0, -2.74307, 0, 0, 1, 0.155353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0816293, 0, 1, 0, -2.61978, 0, 0, 1, 0.197528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.14286e-07, 0, 1, 0, -2.64719, 0, 0, 1, 0.183836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203723, 0, 1, 0, -2.75836, 0, 0, 1, 0.069953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.22206, 0, 1, 0, -2.65423, 0, 0, 1, 0.101601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.257831, 0, 1, 0, -2.53187, 0, 0, 1, 0.13813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214822, 0, 1, 0, -2.65385, 0, 0, 1, 0.148311, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215873, 0, 1, 0, -2.57825, 0, 0, 1, 0.0636272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135797, 0, 1, 0, -2.64434, 0, 0, 1, -0.0309226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1347, 0, 1, 0, -2.56398, 0, 0, 1, -0.0255362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123374, 0, 1, 0, -2.49114, 0, 0, 1, -0.0304944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129673, 0, 1, 0, -2.66871, 0, 0, 1, -0.0672229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15932, 0, 1, 0, -2.67852, 0, 0, 1, 0.0023249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175938, 0, 1, 0, -2.57684, 0, 0, 1, 0.0176493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150116, 0, 1, 0, -2.66448, 0, 0, 1, 0.0792788, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155136, 0, 1, 0, -2.53765, 0, 0, 1, 0.081434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.48156, 0, 0, 1, -0.0785316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.49254, 0, 0, 1, -0.0748343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.85714e-07, 0, 1, 0, -2.63053, 0, 0, 1, 0.0539005, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.14286e-08, 0, 1, 0, -2.14367, 0, 0, 1, 0.239473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-08, 0, 1, 0, -2.06035, 0, 0, 1, 0.275472, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252839, 0, 1, 0, -2.51438, 0, 0, 1, 0.302968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252837, 0, 1, 0, -2.51438, 0, 0, 1, 0.302968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118748, 0, 1, 0, -2.34357, 0, 0, 1, -0.0299777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132853, 0, 1, 0, -2.25655, 0, 0, 1, -0.126576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118748, 0, 1, 0, -2.34357, 0, 0, 1, -0.0299776, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132853, 0, 1, 0, -2.25655, 0, 0, 1, -0.126576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277336, 0, 1, 0, -2.31913, 0, 0, 1, 0.0494104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277336, 0, 1, 0, -2.31913, 0, 0, 1, 0.0494104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173788, 0, 1, 0, -2.27611, 0, 0, 1, 0.051437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173788, 0, 1, 0, -2.27611, 0, 0, 1, 0.051437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.361287, 0, 1, 0, -2.13882, 0, 0, 1, 0.0542561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.273788, 0, 1, 0, -2.20289, 0, 0, 1, 0.0529405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.336287, 0, 1, 0, -2.15712, 0, 0, 1, 0.0538802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.398787, 0, 1, 0, -2.11136, 0, 0, 1, 0.0548199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.486286, 0, 1, 0, -2.04729, 0, 0, 1, 0.0550513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.660981, 0, 1, 0, -1.91936, 0, 0, 1, 0.0518174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.570467, 0, 1, 0, -1.98564, 0, 0, 1, 0.053493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.631695, 0, 1, 0, -1.9408, 0, 0, 1, 0.0523595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.692924, 0, 1, 0, -1.89597, 0, 0, 1, 0.051226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.777445, 0, 1, 0, -1.83407, 0, 0, 1, 0.0496614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.78379, 0, 1, 0, -1.8172, 0, 0, 1, 0.0319357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.817887, 0, 1, 0, -1.77389, 0, 0, 1, -0.00445291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.844496, 0, 1, 0, -1.74273, 0, 0, 1, -0.0246132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.884345, 0, 1, 0, -1.7715, 0, 0, 1, 0.0177244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.924436, 0, 1, 0, -1.73575, 0, 0, 1, 0.0198107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.95258, 0, 1, 0, -1.71801, 0, 0, 1, 0.0209406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.885889, 0, 1, 0, -1.77601, 0, 0, 1, 0.0456234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.927443, 0, 1, 0, -1.73681, 0, 0, 1, 0.0466496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.961625, 0, 1, 0, -1.71726, 0, 0, 1, 0.0473058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.877628, 0, 1, 0, -1.77423, 0, 0, 1, 0.0716277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.917255, 0, 1, 0, -1.7377, 0, 0, 1, 0.0725415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.95018, 0, 1, 0, -1.71889, 0, 0, 1, 0.0733408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.85943, 0, 1, 0, -1.76888, 0, 0, 1, 0.0936674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.889114, 0, 1, 0, -1.74014, 0, 0, 1, 0.0966622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.910882, 0, 1, 0, -1.72604, 0, 0, 1, 0.0973516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.898002, 0, 1, 0, -1.70874, 0, 0, 1, 0.0719447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.948627, 0, 1, 0, -1.66299, 0, 0, 1, 0.152953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.10989, 0, 1, 0, -1.516, 0, 0, 1, 0.209819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.916554, 0, 1, 0, -1.69229, 0, 0, 1, 0.0318119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.695587, 0, 1, 0, -1.88277, 0, 0, 1, 0.113223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.694987, 0, 1, 0, -1.84465, 0, 0, 1, 0.169928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.728234, 0, 1, 0, -1.79681, 0, 0, 1, 0.196334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.779013, 0, 1, 0, -1.77387, 0, 0, 1, 0.172179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, 0, 0, 0, 1, 0.0394541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.268275, 0, 0, 1, 0.0394541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211266, 0, 1, 0, 0, 0, 0, 1, -0.0778123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, 0, 0, 0, 1, 0.0394541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.268275, 0, 0, 1, 0.0394541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211266, 0, 1, 0, 0, 0, 0, 1, -0.0778123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.13437, 0, 0, 1, 0.0162791, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0775706, 0, 1, 0, -2.20648, 0, 0, 1, -0.0569291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0940745, 0, 1, 0, -2.20086, 0, 0, 1, -0.162343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0917097, 0, 1, 0, -2.09029, 0, 0, 1, -0.181874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0807317, 0, 1, 0, -2.07528, 0, 0, 1, -0.0449884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0920444, 0, 1, 0, -2.09028, 0, 0, 1, -0.181065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0775706, 0, 1, 0, -2.20648, 0, 0, 1, -0.0569291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0940745, 0, 1, 0, -2.20086, 0, 0, 1, -0.162343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0917098, 0, 1, 0, -2.09029, 0, 0, 1, -0.181874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0807317, 0, 1, 0, -2.07528, 0, 0, 1, -0.0449884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0920444, 0, 1, 0, -2.09028, 0, 0, 1, -0.181065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177417, 0, 1, 0, -2.4813, 0, 0, 1, 0.10959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140913, 0, 1, 0, -2.30511, 0, 0, 1, 0.0753278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.184247, 0, 1, 0, -2.526, 0, 0, 1, 0.0253115, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128854, 0, 1, 0, -2.39043, 0, 0, 1, -0.0257699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.121076, 0, 1, 0, -2.6194, 0, 0, 1, -0.0969783, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140364, 0, 1, 0, -2.52756, 0, 0, 1, -0.0230571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105627, 0, 1, 0, -2.54616, 0, 0, 1, 0.205641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177417, 0, 1, 0, -2.4813, 0, 0, 1, 0.10959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140913, 0, 1, 0, -2.30511, 0, 0, 1, 0.0753285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100241, 0, 1, 0, -2.48506, 0, 0, 1, 0.207611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103379, 0, 1, 0, -2.33687, 0, 0, 1, 0.180621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.141567, 0, 1, 0, -2.61143, 0, 0, 1, -0.00586236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163809, 0, 1, 0, -2.54134, 0, 0, 1, -0.0456091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115857, 0, 1, 0, -2.43102, 0, 0, 1, -0.0621144, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151204, 0, 1, 0, -2.52899, 0, 0, 1, -0.0285607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00554083, 0, 1, 0, -2.62657, 0, 0, 1, -0.158366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118005, 0, 1, 0, -2.56917, 0, 0, 1, -0.11157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.071139, 0, 1, 0, -2.46623, 0, 0, 1, -0.13798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147256, 0, 1, 0, -2.46013, 0, 0, 1, -0.0280153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150968, 0, 1, 0, -2.46331, 0, 0, 1, -0.0286697, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.218441, 0, 1, 0, -2.58008, 0, 0, 1, 0.123118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232631, 0, 1, 0, -2.48206, 0, 0, 1, 0.119866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212004, 0, 1, 0, -2.52225, 0, 0, 1, 0.0607475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232631, 0, 1, 0, -2.48206, 0, 0, 1, 0.119866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212004, 0, 1, 0, -2.52225, 0, 0, 1, 0.0607476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199999, 0, 1, 0, -2.39181, 0, 0, 1, 0.0569178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.218441, 0, 1, 0, -2.58008, 0, 0, 1, 0.123117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211473, 0, 1, 0, -2.49385, 0, 0, 1, 0.0801605, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186582, 0, 1, 0, -2.08809, 0, 0, 1, -0.206415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225024, 0, 1, 0, -2.09128, 0, 0, 1, -0.158969, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230957, 0, 1, 0, -2.09529, 0, 0, 1, -0.0840595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20279, 0, 1, 0, -2.10255, 0, 0, 1, -0.00217228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150318, 0, 1, 0, -2.11451, 0, 0, 1, 0.0765352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0887432, 0, 1, 0, -2.12418, 0, 0, 1, 0.117419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.12765, 0, 0, 1, 0.128105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0887431, 0, 1, 0, -2.12418, 0, 0, 1, 0.117419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150318, 0, 1, 0, -2.11451, 0, 0, 1, 0.0765352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20279, 0, 1, 0, -2.10255, 0, 0, 1, -0.00217228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230957, 0, 1, 0, -2.09529, 0, 0, 1, -0.0840595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225024, 0, 1, 0, -2.09128, 0, 0, 1, -0.158969, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186582, 0, 1, 0, -2.08809, 0, 0, 1, -0.206415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.190029, 0, 1, 0, -2.03403, 0, 0, 1, -0.206415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232296, 0, 1, 0, -2.03889, 0, 0, 1, -0.157864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241649, 0, 1, 0, -2.04571, 0, 0, 1, -0.0830022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215583, 0, 1, 0, -2.05481, 0, 0, 1, -0.00217232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15999, 0, 1, 0, -2.06748, 0, 0, 1, 0.0819262, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0944362, 0, 1, 0, -2.07624, 0, 0, 1, 0.125928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.07913, 0, 0, 1, 0.137536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0944361, 0, 1, 0, -2.07624, 0, 0, 1, 0.125928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15999, 0, 1, 0, -2.06748, 0, 0, 1, 0.0819262, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215583, 0, 1, 0, -2.05481, 0, 0, 1, -0.00217232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.241649, 0, 1, 0, -2.04571, 0, 0, 1, -0.0830022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232296, 0, 1, 0, -2.03889, 0, 0, 1, -0.157864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.190029, 0, 1, 0, -2.03403, 0, 0, 1, -0.206415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193477, 0, 1, 0, -1.97997, 0, 0, 1, -0.206415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239616, 0, 1, 0, -1.98654, 0, 0, 1, -0.156772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25239, 0, 1, 0, -1.99617, 0, 0, 1, -0.0819727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228375, 0, 1, 0, -2.00706, 0, 0, 1, -0.00217231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169694, 0, 1, 0, -2.02048, 0, 0, 1, 0.0872964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100145, 0, 1, 0, -2.02832, 0, 0, 1, 0.13443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.03061, 0, 0, 1, 0.146967, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100145, 0, 1, 0, -2.02832, 0, 0, 1, 0.13443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169694, 0, 1, 0, -2.02048, 0, 0, 1, 0.0872964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228375, 0, 1, 0, -2.00706, 0, 0, 1, -0.00217231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.25239, 0, 1, 0, -1.99617, 0, 0, 1, -0.0819727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239616, 0, 1, 0, -1.98654, 0, 0, 1, -0.156772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193477, 0, 1, 0, -1.97997, 0, 0, 1, -0.206415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196925, 0, 1, 0, -1.9259, 0, 0, 1, -0.206415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246981, 0, 1, 0, -1.93421, 0, 0, 1, -0.155692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.263175, 0, 1, 0, -1.94667, 0, 0, 1, -0.0809704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241168, 0, 1, 0, -1.95932, 0, 0, 1, -0.00217228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179427, 0, 1, 0, -1.97352, 0, 0, 1, 0.0926464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105869, 0, 1, 0, -1.98041, 0, 0, 1, 0.142926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.9821, 0, 0, 1, 0.156398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105869, 0, 1, 0, -1.98041, 0, 0, 1, 0.142926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179427, 0, 1, 0, -1.97352, 0, 0, 1, 0.0926464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.241168, 0, 1, 0, -1.95932, 0, 0, 1, -0.00217228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.263175, 0, 1, 0, -1.94667, 0, 0, 1, -0.0809704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246981, 0, 1, 0, -1.93421, 0, 0, 1, -0.155692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196925, 0, 1, 0, -1.9259, 0, 0, 1, -0.206415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.61113, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -0.950398, 0, 0, 1, -0.0449573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.268275, 0, 0, 1, 0.0394541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211011, 0, 1, 0, -0.0520069, 0, 0, 1, -0.0251291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.61113, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -0.950398, 0, 0, 1, -0.0449568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.268275, 0, 0, 1, 0.0394541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211011, 0, 1, 0, -0.0520069, 0, 0, 1, -0.0251291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -0.950398, 0, 0, 1, -0.0449568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -0.950398, 0, 0, 1, -0.0449573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.09612e-09, 0, 1, 0, -1.80877, 0, 0, 1, -0.173782, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.067267, 0, 1, 0, -1.80877, 0, 0, 1, -0.163586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124293, 0, 1, 0, -1.80877, 0, 0, 1, -0.134548, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162397, 0, 1, 0, -1.80877, 0, 0, 1, -0.0910893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175777, 0, 1, 0, -1.80877, 0, 0, 1, -0.0398266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162397, 0, 1, 0, -1.80877, 0, 0, 1, 0.011436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124293, 0, 1, 0, -1.80877, 0, 0, 1, 0.0548944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.067267, 0, 1, 0, -1.80877, 0, 0, 1, 0.0839323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.68346e-09, 0, 1, 0, -1.80877, 0, 0, 1, 0.0941291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.067267, 0, 1, 0, -1.80877, 0, 0, 1, 0.0839323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124293, 0, 1, 0, -1.80877, 0, 0, 1, 0.0548944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162397, 0, 1, 0, -1.80877, 0, 0, 1, 0.011436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175777, 0, 1, 0, -1.80877, 0, 0, 1, -0.0398267, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162397, 0, 1, 0, -1.80877, 0, 0, 1, -0.0910893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124293, 0, 1, 0, -1.80877, 0, 0, 1, -0.134548, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.067267, 0, 1, 0, -1.80877, 0, 0, 1, -0.163586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.36075e-09, 0, 1, 0, -1.75811, 0, 0, 1, -0.183403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0758007, 0, 1, 0, -1.75811, 0, 0, 1, -0.171177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140061, 0, 1, 0, -1.75811, 0, 0, 1, -0.136361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182999, 0, 1, 0, -1.75811, 0, 0, 1, -0.0842556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198077, 0, 1, 0, -1.75811, 0, 0, 1, -0.0227928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182999, 0, 1, 0, -1.75811, 0, 0, 1, 0.0386701, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140061, 0, 1, 0, -1.75811, 0, 0, 1, 0.0907758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0758007, 0, 1, 0, -1.75811, 0, 0, 1, 0.125592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.65348e-09, 0, 1, 0, -1.75811, 0, 0, 1, 0.137817, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0758007, 0, 1, 0, -1.75811, 0, 0, 1, 0.125592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140061, 0, 1, 0, -1.75811, 0, 0, 1, 0.0907758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182999, 0, 1, 0, -1.75811, 0, 0, 1, 0.0386701, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198077, 0, 1, 0, -1.75811, 0, 0, 1, -0.0227928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182999, 0, 1, 0, -1.75811, 0, 0, 1, -0.0842556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140061, 0, 1, 0, -1.75811, 0, 0, 1, -0.136361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0758007, 0, 1, 0, -1.75811, 0, 0, 1, -0.171177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.65765e-09, 0, 1, 0, -1.69744, 0, 0, 1, -0.205659, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0856187, 0, 1, 0, -1.69744, 0, 0, 1, -0.191042, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158203, 0, 1, 0, -1.69744, 0, 0, 1, -0.149414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206702, 0, 1, 0, -1.69744, 0, 0, 1, -0.0871131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.223733, 0, 1, 0, -1.69744, 0, 0, 1, -0.0136245, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206702, 0, 1, 0, -1.69744, 0, 0, 1, 0.059864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158203, 0, 1, 0, -1.69744, 0, 0, 1, 0.122165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0856187, 0, 1, 0, -1.69744, 0, 0, 1, 0.163792, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.74179e-09, 0, 1, 0, -1.69744, 0, 0, 1, 0.17841, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0856187, 0, 1, 0, -1.69744, 0, 0, 1, 0.163792, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158203, 0, 1, 0, -1.69744, 0, 0, 1, 0.122165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206702, 0, 1, 0, -1.69744, 0, 0, 1, 0.059864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.223733, 0, 1, 0, -1.69744, 0, 0, 1, -0.0136246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206702, 0, 1, 0, -1.69744, 0, 0, 1, -0.0871131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158203, 0, 1, 0, -1.69744, 0, 0, 1, -0.149414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0856187, 0, 1, 0, -1.69744, 0, 0, 1, -0.191042, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.99406e-09, 0, 1, 0, -1.62464, 0, 0, 1, -0.234228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0972017, 0, 1, 0, -1.62464, 0, 0, 1, -0.217052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179605, 0, 1, 0, -1.62464, 0, 0, 1, -0.168139, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234666, 0, 1, 0, -1.62464, 0, 0, 1, -0.0949361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254, 0, 1, 0, -1.62464, 0, 0, 1, -0.00858707, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234666, 0, 1, 0, -1.62464, 0, 0, 1, 0.077762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179605, 0, 1, 0, -1.62464, 0, 0, 1, 0.150965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0972017, 0, 1, 0, -1.62464, 0, 0, 1, 0.199878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.09749e-08, 0, 1, 0, -1.62464, 0, 0, 1, 0.217054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0972017, 0, 1, 0, -1.62464, 0, 0, 1, 0.199878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179605, 0, 1, 0, -1.62464, 0, 0, 1, 0.150965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234666, 0, 1, 0, -1.62464, 0, 0, 1, 0.0777619, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254, 0, 1, 0, -1.62464, 0, 0, 1, -0.0085871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234666, 0, 1, 0, -1.62464, 0, 0, 1, -0.0949361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179605, 0, 1, 0, -1.62464, 0, 0, 1, -0.168139, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0972017, 0, 1, 0, -1.62464, 0, 0, 1, -0.217052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.3772e-09, 0, 1, 0, -1.53757, 0, 0, 1, -0.262785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11103, 0, 1, 0, -1.53757, 0, 0, 1, -0.243082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205158, 0, 1, 0, -1.53757, 0, 0, 1, -0.186973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268051, 0, 1, 0, -1.53757, 0, 0, 1, -0.102999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290137, 0, 1, 0, -1.53757, 0, 0, 1, -0.0039454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268051, 0, 1, 0, -1.53757, 0, 0, 1, 0.0951082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205158, 0, 1, 0, -1.53757, 0, 0, 1, 0.179082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11103, 0, 1, 0, -1.53757, 0, 0, 1, 0.235191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.23793e-08, 0, 1, 0, -1.53757, 0, 0, 1, 0.254894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11103, 0, 1, 0, -1.53757, 0, 0, 1, 0.235191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205158, 0, 1, 0, -1.53757, 0, 0, 1, 0.179082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268051, 0, 1, 0, -1.53757, 0, 0, 1, 0.0951082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.290137, 0, 1, 0, -1.53757, 0, 0, 1, -0.00394545, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268051, 0, 1, 0, -1.53757, 0, 0, 1, -0.102999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205158, 0, 1, 0, -1.53757, 0, 0, 1, -0.186973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11103, 0, 1, 0, -1.53757, 0, 0, 1, -0.243082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.81431e-09, 0, 1, 0, -1.43411, 0, 0, 1, -0.285007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127586, 0, 1, 0, -1.43411, 0, 0, 1, -0.263005, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.235748, 0, 1, 0, -1.43411, 0, 0, 1, -0.200348, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.308019, 0, 1, 0, -1.43411, 0, 0, 1, -0.106576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.333398, 0, 1, 0, -1.43411, 0, 0, 1, 0.00403538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.308019, 0, 1, 0, -1.43411, 0, 0, 1, 0.114647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.235748, 0, 1, 0, -1.43411, 0, 0, 1, 0.208419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127586, 0, 1, 0, -1.43411, 0, 0, 1, 0.271076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.39816e-08, 0, 1, 0, -1.43411, 0, 0, 1, 0.293078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127586, 0, 1, 0, -1.43411, 0, 0, 1, 0.271076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235748, 0, 1, 0, -1.43411, 0, 0, 1, 0.208419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.308019, 0, 1, 0, -1.43411, 0, 0, 1, 0.114647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.333398, 0, 1, 0, -1.43411, 0, 0, 1, 0.00403533, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.308019, 0, 1, 0, -1.43411, 0, 0, 1, -0.106576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235748, 0, 1, 0, -1.43411, 0, 0, 1, -0.200348, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127586, 0, 1, 0, -1.43411, 0, 0, 1, -0.263005, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 1.19411, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0281715, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.474155, -0.0673212)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(0, -0.00395843, 0.0993326)
                            Node {
                                id: joint_016
                                objectName: "joint_016"
                                position: Qt.vector3d(0.136731, -0.081348, -0.0182904)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    position: Qt.vector3d(0, -4.08718e-07, 0)
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0367201, -0.660732, 0.0312358)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0370501, -0.682123, -0.0844109)
                                            Node {
                                                id: joint_020
                                                objectName: "joint_020"
                                                position: Qt.vector3d(0.000764796, -0.268275, 0.117266)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_l
                                    objectName: "thigh_l"
                                    position: Qt.vector3d(0, -4.08718e-07, 0)
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.0367201, -0.660732, 0.0312358)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0370501, -0.682123, -0.0844109)
                                            Node {
                                                id: joint_267
                                                objectName: "joint_267"
                                                position: Qt.vector3d(0.000509875, -0.216268, 0.0645832)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0367201, -0.660732, 0.0312358)
                                    }
                                }
                            }
                            Node {
                                id: joint_021
                                objectName: "joint_021"
                                position: Qt.vector3d(-0.136731, -0.081348, -0.0182904)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    position: Qt.vector3d(0, -4.08718e-07, 0)
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0312363)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0370501, -0.682123, -0.0844113)
                                            Node {
                                                id: joint_025
                                                objectName: "joint_025"
                                                position: Qt.vector3d(-0.000764796, -0.268275, 0.117266)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_r
                                    objectName: "thigh_r"
                                    position: Qt.vector3d(0, -4.08718e-07, 0)
                                    Node {
                                        id: knee_r
                                        objectName: "knee_r"
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0312363)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0370501, -0.682123, -0.0844113)
                                            Node {
                                                id: joint_263
                                                objectName: "joint_263"
                                                position: Qt.vector3d(-0.000509875, -0.216268, 0.0645832)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0312363)
                                    }
                                }
                            }
                            Node {
                                id: joint_026
                                objectName: "joint_026"
                                position: Qt.vector3d(-0.132674, -0.0300702, -0.153284)
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(0.132679, -0.0300702, -0.153284)
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(0.13851, -0.166198, -0.156633)
                            }
                            Node {
                                id: joint_029
                                objectName: "joint_029"
                                position: Qt.vector3d(-0.13851, -0.166198, -0.156633)
                            }
                            Node {
                                id: joint_270
                                objectName: "joint_270"
                                position: Qt.vector3d(2.09612e-09, 0.11629, 0.141771)
                                Node {
                                    id: joint_286
                                    objectName: "joint_286"
                                    position: Qt.vector3d(2.6463e-10, -0.0506612, 0.00962048)
                                    Node {
                                        id: joint_302
                                        objectName: "joint_302"
                                        position: Qt.vector3d(2.96902e-10, -0.0606655, 0.0222564)
                                        Node {
                                            id: joint_318
                                            objectName: "joint_318"
                                            position: Qt.vector3d(3.36406e-10, -0.0728012, 0.0285686)
                                            Node {
                                                id: joint_334
                                                objectName: "joint_334"
                                                position: Qt.vector3d(3.83143e-10, -0.0870675, 0.0285571)
                                                Node {
                                                    id: joint_350
                                                    objectName: "joint_350"
                                                    position: Qt.vector3d(4.37112e-10, -0.103464, 0.0222219)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_271
                                objectName: "joint_271"
                                position: Qt.vector3d(0.067267, 0.11629, 0.131574)
                                Node {
                                    id: joint_287
                                    objectName: "joint_287"
                                    position: Qt.vector3d(0.00853373, -0.0506612, 0.00759152)
                                    Node {
                                        id: joint_303
                                        objectName: "joint_303"
                                        position: Qt.vector3d(0.009818, -0.0606655, 0.0198644)
                                        Node {
                                            id: joint_319
                                            objectName: "joint_319"
                                            position: Qt.vector3d(0.011583, -0.0728012, 0.0260105)
                                            Node {
                                                id: joint_335
                                                objectName: "joint_335"
                                                position: Qt.vector3d(0.0138287, -0.0870675, 0.02603)
                                                Node {
                                                    id: joint_351
                                                    objectName: "joint_351"
                                                    position: Qt.vector3d(0.0165552, -0.103464, 0.0199229)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_272
                                objectName: "joint_272"
                                position: Qt.vector3d(0.124293, 0.11629, 0.102536)
                                Node {
                                    id: joint_288
                                    objectName: "joint_288"
                                    position: Qt.vector3d(0.0157683, -0.0506612, 0.00181359)
                                    Node {
                                        id: joint_304
                                        objectName: "joint_304"
                                        position: Qt.vector3d(0.0181413, -0.0606655, 0.0130524)
                                        Node {
                                            id: joint_320
                                            objectName: "joint_320"
                                            position: Qt.vector3d(0.0214026, -0.0728012, 0.0187256)
                                            Node {
                                                id: joint_336
                                                objectName: "joint_336"
                                                position: Qt.vector3d(0.0255522, -0.0870675, 0.0188334)
                                                Node {
                                                    id: joint_352
                                                    objectName: "joint_352"
                                                    position: Qt.vector3d(0.0305901, -0.103464, 0.0133758)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_273
                                objectName: "joint_273"
                                position: Qt.vector3d(0.162397, 0.11629, 0.0590779)
                                Node {
                                    id: joint_289
                                    objectName: "joint_289"
                                    position: Qt.vector3d(0.0206022, -0.0506612, -0.00683371)
                                    Node {
                                        id: joint_305
                                        objectName: "joint_305"
                                        position: Qt.vector3d(0.0237028, -0.0606655, 0.00285747)
                                        Node {
                                            id: joint_321
                                            objectName: "joint_321"
                                            position: Qt.vector3d(0.0279638, -0.0728012, 0.00782302)
                                            Node {
                                                id: joint_337
                                                objectName: "joint_337"
                                                position: Qt.vector3d(0.0333855, -0.0870675, 0.00806298)
                                                Node {
                                                    id: joint_353
                                                    objectName: "joint_353"
                                                    position: Qt.vector3d(0.0399678, -0.103464, 0.00357728)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_274
                                objectName: "joint_274"
                                position: Qt.vector3d(0.175777, 0.11629, 0.00781524)
                                Node {
                                    id: joint_290
                                    objectName: "joint_290"
                                    position: Qt.vector3d(0.0222997, -0.0506612, -0.0170339)
                                    Node {
                                        id: joint_306
                                        objectName: "joint_306"
                                        position: Qt.vector3d(0.0256556, -0.0606655, -0.00916822)
                                        Node {
                                            id: joint_322
                                            objectName: "joint_322"
                                            position: Qt.vector3d(0.0302679, -0.0728012, -0.00503747)
                                            Node {
                                                id: joint_338
                                                objectName: "joint_338"
                                                position: Qt.vector3d(0.0361362, -0.0870675, -0.00464166)
                                                Node {
                                                    id: joint_354
                                                    objectName: "joint_354"
                                                    position: Qt.vector3d(0.0432609, -0.103464, -0.00798079)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_275
                                objectName: "joint_275"
                                position: Qt.vector3d(0.162397, 0.11629, -0.0434474)
                                Node {
                                    id: joint_291
                                    objectName: "joint_291"
                                    position: Qt.vector3d(0.0206022, -0.0506612, -0.0272341)
                                    Node {
                                        id: joint_307
                                        objectName: "joint_307"
                                        position: Qt.vector3d(0.0237028, -0.0606655, -0.0211939)
                                        Node {
                                            id: joint_323
                                            objectName: "joint_323"
                                            position: Qt.vector3d(0.0279638, -0.0728012, -0.017898)
                                            Node {
                                                id: joint_339
                                                objectName: "joint_339"
                                                position: Qt.vector3d(0.0333855, -0.0870675, -0.0173463)
                                                Node {
                                                    id: joint_355
                                                    objectName: "joint_355"
                                                    position: Qt.vector3d(0.0399678, -0.103464, -0.0195388)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_276
                                objectName: "joint_276"
                                position: Qt.vector3d(0.124293, 0.11629, -0.0869058)
                                Node {
                                    id: joint_292
                                    objectName: "joint_292"
                                    position: Qt.vector3d(0.0157683, -0.0506612, -0.0358814)
                                    Node {
                                        id: joint_308
                                        objectName: "joint_308"
                                        position: Qt.vector3d(0.0181413, -0.0606655, -0.0313888)
                                        Node {
                                            id: joint_324
                                            objectName: "joint_324"
                                            position: Qt.vector3d(0.0214026, -0.0728012, -0.0288005)
                                            Node {
                                                id: joint_340
                                                objectName: "joint_340"
                                                position: Qt.vector3d(0.0255522, -0.0870675, -0.0281168)
                                                Node {
                                                    id: joint_356
                                                    objectName: "joint_356"
                                                    position: Qt.vector3d(0.0305901, -0.103464, -0.0293373)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_277
                                objectName: "joint_277"
                                position: Qt.vector3d(0.067267, 0.11629, -0.115944)
                                Node {
                                    id: joint_293
                                    objectName: "joint_293"
                                    position: Qt.vector3d(0.00853374, -0.0506612, -0.0416593)
                                    Node {
                                        id: joint_309
                                        objectName: "joint_309"
                                        position: Qt.vector3d(0.009818, -0.0606655, -0.0382008)
                                        Node {
                                            id: joint_325
                                            objectName: "joint_325"
                                            position: Qt.vector3d(0.011583, -0.0728012, -0.0360855)
                                            Node {
                                                id: joint_341
                                                objectName: "joint_341"
                                                position: Qt.vector3d(0.0138287, -0.0870675, -0.0353133)
                                                Node {
                                                    id: joint_357
                                                    objectName: "joint_357"
                                                    position: Qt.vector3d(0.0165552, -0.103464, -0.0358844)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_278
                                objectName: "joint_278"
                                position: Qt.vector3d(-7.68346e-09, 0.11629, -0.126141)
                                Node {
                                    id: joint_294
                                    objectName: "joint_294"
                                    position: Qt.vector3d(-9.70017e-10, -0.0506612, -0.0436883)
                                    Node {
                                        id: joint_310
                                        objectName: "joint_310"
                                        position: Qt.vector3d(-1.08831e-09, -0.0606655, -0.0405928)
                                        Node {
                                            id: joint_326
                                            objectName: "joint_326"
                                            position: Qt.vector3d(-1.23312e-09, -0.0728012, -0.0386436)
                                            Node {
                                                id: joint_342
                                                objectName: "joint_342"
                                                position: Qt.vector3d(-1.40443e-09, -0.0870675, -0.0378404)
                                                Node {
                                                    id: joint_358
                                                    objectName: "joint_358"
                                                    position: Qt.vector3d(-1.60226e-09, -0.103464, -0.0381834)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_279
                                objectName: "joint_279"
                                position: Qt.vector3d(-0.067267, 0.11629, -0.115944)
                                Node {
                                    id: joint_295
                                    objectName: "joint_295"
                                    position: Qt.vector3d(-0.00853372, -0.0506612, -0.0416593)
                                    Node {
                                        id: joint_311
                                        objectName: "joint_311"
                                        position: Qt.vector3d(-0.009818, -0.0606655, -0.0382008)
                                        Node {
                                            id: joint_327
                                            objectName: "joint_327"
                                            position: Qt.vector3d(-0.011583, -0.0728012, -0.0360855)
                                            Node {
                                                id: joint_343
                                                objectName: "joint_343"
                                                position: Qt.vector3d(-0.0138287, -0.0870675, -0.0353133)
                                                Node {
                                                    id: joint_359
                                                    objectName: "joint_359"
                                                    position: Qt.vector3d(-0.0165552, -0.103464, -0.0358844)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_280
                                objectName: "joint_280"
                                position: Qt.vector3d(-0.124293, 0.11629, -0.0869058)
                                Node {
                                    id: joint_296
                                    objectName: "joint_296"
                                    position: Qt.vector3d(-0.0157683, -0.0506612, -0.0358814)
                                    Node {
                                        id: joint_312
                                        objectName: "joint_312"
                                        position: Qt.vector3d(-0.0181413, -0.0606655, -0.0313888)
                                        Node {
                                            id: joint_328
                                            objectName: "joint_328"
                                            position: Qt.vector3d(-0.0214026, -0.0728012, -0.0288006)
                                            Node {
                                                id: joint_344
                                                objectName: "joint_344"
                                                position: Qt.vector3d(-0.0255522, -0.0870675, -0.0281167)
                                                Node {
                                                    id: joint_360
                                                    objectName: "joint_360"
                                                    position: Qt.vector3d(-0.0305901, -0.103464, -0.0293373)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_281
                                objectName: "joint_281"
                                position: Qt.vector3d(-0.162397, 0.11629, -0.0434474)
                                Node {
                                    id: joint_297
                                    objectName: "joint_297"
                                    position: Qt.vector3d(-0.0206022, -0.0506612, -0.0272341)
                                    Node {
                                        id: joint_313
                                        objectName: "joint_313"
                                        position: Qt.vector3d(-0.0237028, -0.0606655, -0.0211939)
                                        Node {
                                            id: joint_329
                                            objectName: "joint_329"
                                            position: Qt.vector3d(-0.0279638, -0.0728012, -0.017898)
                                            Node {
                                                id: joint_345
                                                objectName: "joint_345"
                                                position: Qt.vector3d(-0.0333855, -0.0870675, -0.0173463)
                                                Node {
                                                    id: joint_361
                                                    objectName: "joint_361"
                                                    position: Qt.vector3d(-0.0399678, -0.103464, -0.0195388)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_282
                                objectName: "joint_282"
                                position: Qt.vector3d(-0.175777, 0.11629, 0.00781525)
                                Node {
                                    id: joint_298
                                    objectName: "joint_298"
                                    position: Qt.vector3d(-0.0222997, -0.0506612, -0.0170339)
                                    Node {
                                        id: joint_314
                                        objectName: "joint_314"
                                        position: Qt.vector3d(-0.0256557, -0.0606655, -0.00916821)
                                        Node {
                                            id: joint_330
                                            objectName: "joint_330"
                                            position: Qt.vector3d(-0.0302679, -0.0728012, -0.00503746)
                                            Node {
                                                id: joint_346
                                                objectName: "joint_346"
                                                position: Qt.vector3d(-0.0361362, -0.0870675, -0.00464165)
                                                Node {
                                                    id: joint_362
                                                    objectName: "joint_362"
                                                    position: Qt.vector3d(-0.0432609, -0.103464, -0.00798077)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_283
                                objectName: "joint_283"
                                position: Qt.vector3d(-0.162397, 0.11629, 0.0590779)
                                Node {
                                    id: joint_299
                                    objectName: "joint_299"
                                    position: Qt.vector3d(-0.0206022, -0.0506612, -0.00683369)
                                    Node {
                                        id: joint_315
                                        objectName: "joint_315"
                                        position: Qt.vector3d(-0.0237028, -0.0606655, 0.00285748)
                                        Node {
                                            id: joint_331
                                            objectName: "joint_331"
                                            position: Qt.vector3d(-0.0279638, -0.0728012, 0.00782305)
                                            Node {
                                                id: joint_347
                                                objectName: "joint_347"
                                                position: Qt.vector3d(-0.0333855, -0.0870675, 0.00806296)
                                                Node {
                                                    id: joint_363
                                                    objectName: "joint_363"
                                                    position: Qt.vector3d(-0.0399678, -0.103464, 0.00357728)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_284
                                objectName: "joint_284"
                                position: Qt.vector3d(-0.124293, 0.11629, 0.102536)
                                Node {
                                    id: joint_300
                                    objectName: "joint_300"
                                    position: Qt.vector3d(-0.0157682, -0.0506612, 0.00181361)
                                    Node {
                                        id: joint_316
                                        objectName: "joint_316"
                                        position: Qt.vector3d(-0.0181413, -0.0606655, 0.0130524)
                                        Node {
                                            id: joint_332
                                            objectName: "joint_332"
                                            position: Qt.vector3d(-0.0214026, -0.0728012, 0.0187257)
                                            Node {
                                                id: joint_348
                                                objectName: "joint_348"
                                                position: Qt.vector3d(-0.0255522, -0.0870675, 0.0188334)
                                                Node {
                                                    id: joint_364
                                                    objectName: "joint_364"
                                                    position: Qt.vector3d(-0.0305901, -0.103464, 0.0133757)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_285
                                objectName: "joint_285"
                                position: Qt.vector3d(-0.067267, 0.11629, 0.131574)
                                Node {
                                    id: joint_301
                                    objectName: "joint_301"
                                    position: Qt.vector3d(-0.00853372, -0.0506612, 0.00759154)
                                    Node {
                                        id: joint_317
                                        objectName: "joint_317"
                                        position: Qt.vector3d(-0.00981799, -0.0606655, 0.0198644)
                                        Node {
                                            id: joint_333
                                            objectName: "joint_333"
                                            position: Qt.vector3d(-0.011583, -0.0728012, 0.0260105)
                                            Node {
                                                id: joint_349
                                                objectName: "joint_349"
                                                position: Qt.vector3d(-0.0138288, -0.0870675, 0.02603)
                                                Node {
                                                    id: joint_365
                                                    objectName: "joint_365"
                                                    position: Qt.vector3d(-0.0165552, -0.103464, 0.0199229)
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
                            position: Qt.vector3d(0, 0.0120249, 0.101067)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.156985, 0.0153739)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(-1.25e-07, 0.166861, 0.0049791)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(0, 0.338036, -0.0955356)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(-8.92857e-08, 0.109911, 0.00597983)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(1.96429e-07, 0.448196, 0.0629958)
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0529084, 0.113014, 0.0460003)
                                                Node {
                                                    id: joint_013
                                                    objectName: "joint_013"
                                                    position: Qt.vector3d(-0.0115509, -0.0120354, 0.0598948)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0529088, 0.113012, 0.0427819)
                                                Node {
                                                    id: joint_015
                                                    objectName: "joint_015"
                                                    position: Qt.vector3d(0.0115509, -0.0120324, 0.0631134)
                                                }
                                            }
                                            Node {
                                                id: joint_069
                                                objectName: "joint_069"
                                                position: Qt.vector3d(0.0206498, 0.00530134, 0.105405)
                                            }
                                            Node {
                                                id: joint_070
                                                objectName: "joint_070"
                                                position: Qt.vector3d(-0.0206492, 0.00530079, 0.105405)
                                            }
                                            Node {
                                                id: joint_071
                                                objectName: "joint_071"
                                                position: Qt.vector3d(1.91071e-06, 0.00485393, 0.105405)
                                            }
                                            Node {
                                                id: joint_072
                                                objectName: "joint_072"
                                                position: Qt.vector3d(0.0291646, 0.149693, 0.158985)
                                            }
                                            Node {
                                                id: joint_073
                                                objectName: "joint_073"
                                                position: Qt.vector3d(0.072038, 0.159701, 0.145965)
                                            }
                                            Node {
                                                id: joint_074
                                                objectName: "joint_074"
                                                position: Qt.vector3d(0.106322, 0.158245, 0.123964)
                                            }
                                            Node {
                                                id: joint_075
                                                objectName: "joint_075"
                                                position: Qt.vector3d(-0.0291641, 0.149693, 0.158985)
                                            }
                                            Node {
                                                id: joint_076
                                                objectName: "joint_076"
                                                position: Qt.vector3d(-0.0720377, 0.159701, 0.145965)
                                            }
                                            Node {
                                                id: joint_077
                                                objectName: "joint_077"
                                                position: Qt.vector3d(-0.106322, 0.158245, 0.123964)
                                            }
                                            Node {
                                                id: joint_078
                                                objectName: "joint_078"
                                                position: Qt.vector3d(-0.0547901, 0.289589, 0.135365)
                                                Node {
                                                    id: joint_079
                                                    objectName: "joint_079"
                                                    position: Qt.vector3d(-0.0415867, -0.0759408, 0.0150296)
                                                    Node {
                                                        id: joint_080
                                                        objectName: "joint_080"
                                                        position: Qt.vector3d(-0.0137662, -0.0803544, -0.0125688)
                                                        Node {
                                                            id: joint_196
                                                            objectName: "joint_196"
                                                            position: Qt.vector3d(-0.00786204, -0.0443799, 0.009202)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_197
                                                        objectName: "joint_197"
                                                        position: Qt.vector3d(0.025238, -0.227671, 0.0230428)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_081
                                                objectName: "joint_081"
                                                position: Qt.vector3d(0.0029673, 0.297534, 0.14122)
                                                Node {
                                                    id: joint_082
                                                    objectName: "joint_082"
                                                    position: Qt.vector3d(-0.0170159, -0.0983129, 0.043723)
                                                    Node {
                                                        id: joint_195
                                                        objectName: "joint_195"
                                                        position: Qt.vector3d(0.00850794, -0.0529044, 0.00887949)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_083
                                                objectName: "joint_083"
                                                position: Qt.vector3d(-0.134978, 0.164068, 0.0660348)
                                                Node {
                                                    id: joint_084
                                                    objectName: "joint_084"
                                                    position: Qt.vector3d(-0.00732832, -0.0777354, -0.00196275)
                                                    Node {
                                                        id: joint_085
                                                        objectName: "joint_085"
                                                        position: Qt.vector3d(0.017794, -0.0751893, 0.000109019)
                                                        Node {
                                                            id: joint_199
                                                            objectName: "joint_199"
                                                            position: Qt.vector3d(-0.0264555, -0.0280893, -5.45127e-05)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_194
                                                        objectName: "joint_194"
                                                        position: Qt.vector3d(-0.00889695, -0.0375957, -5.45191e-05)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_086
                                                objectName: "joint_086"
                                                position: Qt.vector3d(-0.139214, 0.183164, 0.0846028)
                                                Node {
                                                    id: joint_087
                                                    objectName: "joint_087"
                                                    position: Qt.vector3d(-0.0127407, -0.0820231, -0.0070737)
                                                    Node {
                                                        id: joint_192
                                                        objectName: "joint_192"
                                                        position: Qt.vector3d(-0.0118535, -0.0400538, 0.00353685)
                                                    }
                                                }
                                                Node {
                                                    id: joint_193
                                                    objectName: "joint_193"
                                                    position: Qt.vector3d(0.023358, -0.232401, 0.0129684)
                                                }
                                            }
                                            Node {
                                                id: joint_088
                                                objectName: "joint_088"
                                                position: Qt.vector3d(-0.155673, 0.195582, 0.033898)
                                                Node {
                                                    id: joint_191
                                                    objectName: "joint_191"
                                                    position: Qt.vector3d(0.0141067, -0.0644079, 0.0074212)
                                                }
                                            }
                                            Node {
                                                id: joint_089
                                                objectName: "joint_089"
                                                position: Qt.vector3d(-0.203723, 0.278106, -0.0344962)
                                                Node {
                                                    id: joint_090
                                                    objectName: "joint_090"
                                                    position: Qt.vector3d(-0.0183366, -0.104132, -0.0316486)
                                                    Node {
                                                        id: joint_091
                                                        objectName: "joint_091"
                                                        position: Qt.vector3d(-0.0357716, -0.122364, -0.0365287)
                                                        Node {
                                                            id: joint_203
                                                            objectName: "joint_203"
                                                            position: Qt.vector3d(0.0252, -0.0498096, 0.0182643)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_092
                                                        objectName: "joint_092"
                                                        position: Qt.vector3d(0.00618606, -0.0759811, 0.0379749)
                                                        Node {
                                                            id: joint_202
                                                            objectName: "joint_202"
                                                            position: Qt.vector3d(0.00386948, -0.0559981, 0.00287926)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_093
                                                        objectName: "joint_093"
                                                        position: Qt.vector3d(0.00723789, -0.0003782, -0.0467084)
                                                        Node {
                                                            id: joint_206
                                                            objectName: "joint_206"
                                                            position: Qt.vector3d(-0.00361894, -0.0737719, 0.0251926)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_207
                                                        objectName: "joint_207"
                                                        position: Qt.vector3d(0.0105863, -0.160378, 0.0214412)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_094
                                                objectName: "joint_094"
                                                position: Qt.vector3d(-0.0704849, 0.261089, -0.114216)
                                                Node {
                                                    id: joint_095
                                                    objectName: "joint_095"
                                                    position: Qt.vector3d(-0.0124526, -0.105278, -0.0393647)
                                                    Node {
                                                        id: joint_096
                                                        objectName: "joint_096"
                                                        position: Qt.vector3d(0.0111499, -0.105597, -0.00459048)
                                                        Node {
                                                            id: joint_189
                                                            objectName: "joint_189"
                                                            position: Qt.vector3d(-0.0284528, -0.0454055, -0.0139834)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_190
                                                        objectName: "joint_190"
                                                        position: Qt.vector3d(-0.0204414, -0.299192, 0.0084158)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_097
                                                objectName: "joint_097"
                                                position: Qt.vector3d(-0.150116, 0.184228, -0.043822)
                                                Node {
                                                    id: joint_098
                                                    objectName: "joint_098"
                                                    position: Qt.vector3d(-0.00502009, -0.126837, -0.00215474)
                                                    Node {
                                                        id: joint_187
                                                        objectName: "joint_187"
                                                        position: Qt.vector3d(-0.0222812, -0.0563496, -0.0281562)
                                                    }
                                                }
                                                Node {
                                                    id: joint_188
                                                    objectName: "joint_188"
                                                    position: Qt.vector3d(0.00920343, -0.35937, 0.00395036)
                                                }
                                            }
                                            Node {
                                                id: joint_099
                                                objectName: "joint_099"
                                                position: Qt.vector3d(0.0745729, 0.262814, -0.119896)
                                                Node {
                                                    id: joint_100
                                                    objectName: "joint_100"
                                                    position: Qt.vector3d(0.00705665, -0.123285, -0.0421754)
                                                    Node {
                                                        id: joint_186
                                                        objectName: "joint_186"
                                                        position: Qt.vector3d(0.0239976, -0.0736242, -0.00811275)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_101
                                                objectName: "joint_101"
                                                position: Qt.vector3d(-1.78571e-08, 0.166931, -0.148379)
                                            }
                                            Node {
                                                id: joint_102
                                                objectName: "joint_102"
                                                position: Qt.vector3d(0.203723, 0.278106, -0.0344962)
                                                Node {
                                                    id: joint_103
                                                    objectName: "joint_103"
                                                    position: Qt.vector3d(0.0183366, -0.104133, -0.0316484)
                                                    Node {
                                                        id: joint_104
                                                        objectName: "joint_104"
                                                        position: Qt.vector3d(0.0357717, -0.122363, -0.0365288)
                                                        Node {
                                                            id: joint_201
                                                            objectName: "joint_201"
                                                            position: Qt.vector3d(-0.0252, -0.0498096, 0.0182644)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_105
                                                        objectName: "joint_105"
                                                        position: Qt.vector3d(-0.00723774, -0.000377655, -0.0467094)
                                                        Node {
                                                            id: joint_200
                                                            objectName: "joint_200"
                                                            position: Qt.vector3d(0.00361887, -0.0737719, 0.0251931)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_106
                                                        objectName: "joint_106"
                                                        position: Qt.vector3d(-0.00618623, -0.0759817, 0.0379742)
                                                        Node {
                                                            id: joint_204
                                                            objectName: "joint_204"
                                                            position: Qt.vector3d(-0.00386941, -0.0559976, 0.0028796)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_205
                                                        objectName: "joint_205"
                                                        position: Qt.vector3d(-0.0220611, -0.262414, 0.0446836)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_107
                                                objectName: "joint_107"
                                                position: Qt.vector3d(0.135797, 0.164088, 0.0663795)
                                                Node {
                                                    id: joint_108
                                                    objectName: "joint_108"
                                                    position: Qt.vector3d(-0.00109661, -0.0803626, -0.00538645)
                                                    Node {
                                                        id: joint_109
                                                        objectName: "joint_109"
                                                        position: Qt.vector3d(-0.0113266, -0.0728411, 0.00495825)
                                                        Node {
                                                            id: joint_198
                                                            objectName: "joint_198"
                                                            position: Qt.vector3d(0.0238819, -0.0310078, -0.00247913)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_185
                                                        objectName: "joint_185"
                                                        position: Qt.vector3d(0.0056633, -0.0364211, -0.00247913)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_110
                                                objectName: "joint_110"
                                                position: Qt.vector3d(0.129673, 0.188453, 0.10268)
                                                Node {
                                                    id: joint_184
                                                    objectName: "joint_184"
                                                    position: Qt.vector3d(-0.00859652, -0.0493039, 0.0297554)
                                                }
                                            }
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                                position: Qt.vector3d(0.159321, 0.198262, 0.0331319)
                                                Node {
                                                    id: joint_112
                                                    objectName: "joint_112"
                                                    position: Qt.vector3d(0.016618, -0.101678, -0.0153244)
                                                    Node {
                                                        id: joint_182
                                                        objectName: "joint_182"
                                                        position: Qt.vector3d(0.00830901, -0.0508382, -0.0076622)
                                                    }
                                                }
                                                Node {
                                                    id: joint_183
                                                    objectName: "joint_183"
                                                    position: Qt.vector3d(-0.0304663, -0.288085, 0.0280948)
                                                }
                                            }
                                            Node {
                                                id: joint_113
                                                objectName: "joint_113"
                                                position: Qt.vector3d(0.150116, 0.184228, -0.043822)
                                                Node {
                                                    id: joint_114
                                                    objectName: "joint_114"
                                                    position: Qt.vector3d(0.0050199, -0.126837, -0.00215511)
                                                    Node {
                                                        id: joint_180
                                                        objectName: "joint_180"
                                                        position: Qt.vector3d(0.0222813, -0.0563502, -0.028156)
                                                    }
                                                }
                                                Node {
                                                    id: joint_181
                                                    objectName: "joint_181"
                                                    position: Qt.vector3d(-0.00920332, -0.359373, 0.00395104)
                                                }
                                            }
                                            Node {
                                                id: joint_115
                                                objectName: "joint_115"
                                                position: Qt.vector3d(1.96429e-07, 0.00130572, 0.113988)
                                            }
                                            Node {
                                                id: joint_116
                                                objectName: "joint_116"
                                                position: Qt.vector3d(1.96429e-07, 0.0122801, 0.110291)
                                            }
                                            Node {
                                                id: joint_117
                                                objectName: "joint_117"
                                                position: Qt.vector3d(-8.92857e-08, 0.15028, -0.0184437)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_032
                                        objectName: "joint_032"
                                        position: Qt.vector3d(-0.0277338, 0.286819, -0.103509)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_034
                                                objectName: "joint_034"
                                                position: Qt.vector3d(-0.146055, -0.0430158, -0.00202712)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_036
                                                        objectName: "joint_036"
                                                        position: Qt.vector3d(-0.187499, -0.137295, -0.00278627)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.124999, -0.0915298, -0.000827287)
                                                            Node {
                                                                id: joint_041
                                                                objectName: "joint_041"
                                                                position: Qt.vector3d(-0.174695, -0.127928, 0.00323436)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.116463, -0.0852857, 0.00215623)
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00634575, -0.0168758, 0.0177257)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0340971, -0.0433043, 0.0363887)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0266083, -0.0311673, 0.0201604)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.106901, -0.0625744, 0.0319373)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.040091, -0.035744, -0.00208626)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0281438, -0.0177461, -0.0011298)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.108444, -0.0580586, 0.00403829)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0415539, -0.0392064, -0.00102615)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0341826, -0.0195502, -0.000656136)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.100183, -0.0598428, -0.0219661)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.039627, -0.0365323, -0.000913654)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0329253, -0.0188122, -0.000799341)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0819857, -0.0651902, -0.0440058)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0296837, -0.0287466, -0.00299472)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.021768, -0.0140954, -0.000689379)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_061
                                                                        objectName: "joint_061"
                                                                        position: Qt.vector3d(-0.120552, -0.125338, -0.0222841)
                                                                        Node {
                                                                            id: joint_062
                                                                            objectName: "joint_062"
                                                                            position: Qt.vector3d(-0.0505774, -0.045758, -0.0810096)
                                                                            Node {
                                                                                id: joint_063
                                                                                objectName: "joint_063"
                                                                                position: Qt.vector3d(-0.161314, -0.146976, -0.0568649)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_064
                                                                            objectName: "joint_064"
                                                                            position: Qt.vector3d(-0.0185026, -0.0164563, 0.0401327)
                                                                            Node {
                                                                                id: joint_065
                                                                                objectName: "joint_065"
                                                                                position: Qt.vector3d(0.220912, 0.190487, -0.0814112)
                                                                            }
                                                                            Node {
                                                                                id: joint_066
                                                                                objectName: "joint_066"
                                                                                position: Qt.vector3d(0.221513, 0.152373, -0.138116)
                                                                            }
                                                                            Node {
                                                                                id: joint_067
                                                                                objectName: "joint_067"
                                                                                position: Qt.vector3d(0.188266, 0.104531, -0.164522)
                                                                            }
                                                                            Node {
                                                                                id: joint_068
                                                                                objectName: "joint_068"
                                                                                position: Qt.vector3d(0.137486, 0.0815889, -0.140367)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_042
                                                                objectName: "joint_042"
                                                                position: Qt.vector3d(-0.0841803, -0.0616448, 0.00155854)
                                                            }
                                                            Node {
                                                                id: joint_043
                                                                objectName: "joint_043"
                                                                position: Qt.vector3d(-0.145409, -0.106482, 0.00269214)
                                                            }
                                                            Node {
                                                                id: joint_044
                                                                objectName: "joint_044"
                                                                position: Qt.vector3d(-0.206637, -0.15132, 0.00382574)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_037
                                                        objectName: "joint_037"
                                                        position: Qt.vector3d(-0.0999994, -0.0732239, -0.00148601)
                                                    }
                                                    Node {
                                                        id: joint_038
                                                        objectName: "joint_038"
                                                        position: Qt.vector3d(-0.162499, -0.118989, -0.00241477)
                                                    }
                                                    Node {
                                                        id: joint_039
                                                        objectName: "joint_039"
                                                        position: Qt.vector3d(-0.224999, -0.164754, -0.00334353)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_118
                                        objectName: "joint_118"
                                        position: Qt.vector3d(1.78571e-07, 0.111359, -0.293572)
                                        Node {
                                            id: joint_119
                                            objectName: "joint_119"
                                            position: Qt.vector3d(-1.07143e-07, -0.0833214, -0.0359989)
                                        }
                                        Node {
                                            id: joint_120
                                            objectName: "joint_120"
                                            position: Qt.vector3d(0.252839, 0.370712, -0.063495)
                                        }
                                        Node {
                                            id: joint_121
                                            objectName: "joint_121"
                                            position: Qt.vector3d(-0.252837, 0.370713, -0.063495)
                                        }
                                    }
                                    Node {
                                        id: joint_122
                                        objectName: "joint_122"
                                        position: Qt.vector3d(0.118748, 0.31126, -0.0241212)
                                    }
                                    Node {
                                        id: joint_123
                                        objectName: "joint_123"
                                        position: Qt.vector3d(0.132853, 0.224243, 0.0724775)
                                    }
                                    Node {
                                        id: joint_124
                                        objectName: "joint_124"
                                        position: Qt.vector3d(-0.118748, 0.31126, -0.0241213)
                                    }
                                    Node {
                                        id: joint_125
                                        objectName: "joint_125"
                                        position: Qt.vector3d(-0.132853, 0.224243, 0.0724774)
                                    }
                                    Node {
                                        id: joint_126
                                        objectName: "joint_126"
                                        position: Qt.vector3d(0.0277337, 0.286819, -0.103509)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_128
                                                objectName: "joint_128"
                                                position: Qt.vector3d(0.146055, -0.0430143, -0.00202666)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_130
                                                        objectName: "joint_130"
                                                        position: Qt.vector3d(0.187499, -0.137296, -0.00281906)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.124999, -0.0915304, -0.000795228)
                                                            Node {
                                                                id: joint_135
                                                                objectName: "joint_135"
                                                                position: Qt.vector3d(0.174695, -0.127928, 0.00323396)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.116463, -0.0852857, 0.00215597)
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00634575, -0.0168755, 0.0177257)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0340971, -0.0433044, 0.0363886)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0266084, -0.0311673, 0.0201603)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.106901, -0.062574, 0.031937)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0400909, -0.0357443, -0.00208634)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0281438, -0.0177461, -0.00112988)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.108444, -0.0580582, 0.00403802)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0415538, -0.0392066, -0.00102623)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0341826, -0.0195501, -0.000656213)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.100183, -0.0598424, -0.0219663)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0396269, -0.0365325, -0.000913782)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0329254, -0.0188122, -0.000799383)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0819856, -0.0651898, -0.044006)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0296838, -0.0287466, -0.00299474)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.021768, -0.0140957, -0.000689447)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_155
                                                                        objectName: "joint_155"
                                                                        position: Qt.vector3d(0.120558, -0.125337, -0.0222833)
                                                                        Node {
                                                                            id: joint_156
                                                                            objectName: "joint_156"
                                                                            position: Qt.vector3d(0.0506249, -0.0457472, -0.0810085)
                                                                            Node {
                                                                                id: joint_157
                                                                                objectName: "joint_157"
                                                                                position: Qt.vector3d(0.161264, -0.146987, -0.056866)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_158
                                                                            objectName: "joint_158"
                                                                            position: Qt.vector3d(0.0185516, -0.0164445, 0.0401328)
                                                                            Node {
                                                                                id: joint_159
                                                                                objectName: "joint_159"
                                                                                position: Qt.vector3d(-0.220966, 0.190474, -0.0814113)
                                                                            }
                                                                            Node {
                                                                                id: joint_160
                                                                                objectName: "joint_160"
                                                                                position: Qt.vector3d(-0.221567, 0.152361, -0.138116)
                                                                            }
                                                                            Node {
                                                                                id: joint_161
                                                                                objectName: "joint_161"
                                                                                position: Qt.vector3d(-0.188319, 0.104518, -0.164522)
                                                                            }
                                                                            Node {
                                                                                id: joint_162
                                                                                objectName: "joint_162"
                                                                                position: Qt.vector3d(-0.137541, 0.0815757, -0.140367)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_136
                                                                objectName: "joint_136"
                                                                position: Qt.vector3d(0.0841803, -0.0616448, 0.00155835)
                                                            }
                                                            Node {
                                                                id: joint_137
                                                                objectName: "joint_137"
                                                                position: Qt.vector3d(0.145409, -0.106482, 0.00269181)
                                                            }
                                                            Node {
                                                                id: joint_138
                                                                objectName: "joint_138"
                                                                position: Qt.vector3d(0.206637, -0.15132, 0.00382527)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_131
                                                        objectName: "joint_131"
                                                        position: Qt.vector3d(0.0999994, -0.0732242, -0.0015035)
                                                    }
                                                    Node {
                                                        id: joint_132
                                                        objectName: "joint_132"
                                                        position: Qt.vector3d(0.162499, -0.118989, -0.00244318)
                                                    }
                                                    Node {
                                                        id: joint_133
                                                        objectName: "joint_133"
                                                        position: Qt.vector3d(0.224999, -0.164755, -0.00338287)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_169
                                        objectName: "joint_169"
                                        position: Qt.vector3d(1.07143e-07, 0.10206, -0.070378)
                                        Node {
                                            id: joint_170
                                            objectName: "joint_170"
                                            position: Qt.vector3d(0.0775706, 0.0721088, 0.0732082)
                                        }
                                        Node {
                                            id: joint_173
                                            objectName: "joint_173"
                                            position: Qt.vector3d(0.0807317, -0.0590922, 0.0612675)
                                            Node {
                                                id: joint_174
                                                objectName: "joint_174"
                                                position: Qt.vector3d(0.0113127, 0.0149997, 0.136077)
                                            }
                                        }
                                        Node {
                                            id: joint_175
                                            objectName: "joint_175"
                                            position: Qt.vector3d(-0.0775706, 0.0721088, 0.0732082)
                                        }
                                        Node {
                                            id: joint_178
                                            objectName: "joint_178"
                                            position: Qt.vector3d(-0.0807317, -0.0590922, 0.0612675)
                                            Node {
                                                id: joint_179
                                                objectName: "joint_179"
                                                position: Qt.vector3d(-0.0113127, 0.0149997, 0.136077)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_171
                                        objectName: "joint_171"
                                        position: Qt.vector3d(0.0940746, 0.168549, 0.108244)
                                        Node {
                                            id: joint_172
                                            objectName: "joint_172"
                                            position: Qt.vector3d(-0.00236478, -0.110572, 0.019531)
                                        }
                                    }
                                    Node {
                                        id: joint_176
                                        objectName: "joint_176"
                                        position: Qt.vector3d(-0.0940744, 0.168549, 0.108244)
                                        Node {
                                            id: joint_177
                                            objectName: "joint_177"
                                            position: Qt.vector3d(0.00236474, -0.110572, 0.019531)
                                        }
                                    }
                                    Node {
                                        id: joint_208
                                        objectName: "joint_208"
                                        position: Qt.vector3d(-0.186582, 0.0557845, 0.152316)
                                        Node {
                                            id: joint_221
                                            objectName: "joint_221"
                                            position: Qt.vector3d(-0.00344782, -0.0540634, 3.40598e-08)
                                            Node {
                                                id: joint_234
                                                objectName: "joint_234"
                                                position: Qt.vector3d(-0.00344784, -0.0540631, -3.40598e-08)
                                                Node {
                                                    id: joint_247
                                                    objectName: "joint_247"
                                                    position: Qt.vector3d(-0.00344782, -0.0540633, 3.40598e-08)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_209
                                        objectName: "joint_209"
                                        position: Qt.vector3d(-0.225024, 0.0589711, 0.10487)
                                        Node {
                                            id: joint_222
                                            objectName: "joint_222"
                                            position: Qt.vector3d(-0.00727233, -0.0523848, -0.001105)
                                            Node {
                                                id: joint_235
                                                objectName: "joint_235"
                                                position: Qt.vector3d(-0.00732003, -0.052357, -0.00109231)
                                                Node {
                                                    id: joint_248
                                                    objectName: "joint_248"
                                                    position: Qt.vector3d(-0.00736461, -0.0523322, -0.00107941)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_210
                                        objectName: "joint_210"
                                        position: Qt.vector3d(-0.230956, 0.0629815, 0.0299606)
                                        Node {
                                            id: joint_223
                                            objectName: "joint_223"
                                            position: Qt.vector3d(-0.0106927, -0.0495808, -0.00105722)
                                            Node {
                                                id: joint_236
                                                objectName: "joint_236"
                                                position: Qt.vector3d(-0.0107405, -0.0495381, -0.00102952)
                                                Node {
                                                    id: joint_249
                                                    objectName: "joint_249"
                                                    position: Qt.vector3d(-0.010785, -0.0494995, -0.00100229)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_211
                                        objectName: "joint_211"
                                        position: Qt.vector3d(-0.20279, 0.0702411, -0.0519266)
                                        Node {
                                            id: joint_224
                                            objectName: "joint_224"
                                            position: Qt.vector3d(-0.0127926, -0.0477427, 3.7652e-08)
                                            Node {
                                                id: joint_237
                                                objectName: "joint_237"
                                                position: Qt.vector3d(-0.0127926, -0.0477422, -9.71236e-09)
                                                Node {
                                                    id: joint_250
                                                    objectName: "joint_250"
                                                    position: Qt.vector3d(-0.0127925, -0.0477426, -3.23302e-08)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_212
                                        objectName: "joint_212"
                                        position: Qt.vector3d(-0.150318, 0.0822006, -0.130634)
                                        Node {
                                            id: joint_225
                                            objectName: "joint_225"
                                            position: Qt.vector3d(-0.0096721, -0.0470275, -0.00539103)
                                            Node {
                                                id: joint_238
                                                objectName: "joint_238"
                                                position: Qt.vector3d(-0.00970393, -0.0469965, -0.00537022)
                                                Node {
                                                    id: joint_251
                                                    objectName: "joint_251"
                                                    position: Qt.vector3d(-0.00973361, -0.0469689, -0.00534999)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_213
                                        objectName: "joint_213"
                                        position: Qt.vector3d(-0.0887431, 0.0918672, -0.171518)
                                        Node {
                                            id: joint_226
                                            objectName: "joint_226"
                                            position: Qt.vector3d(-0.00569298, -0.0479315, -0.00850866)
                                            Node {
                                                id: joint_239
                                                objectName: "joint_239"
                                                position: Qt.vector3d(-0.00570892, -0.04792, -0.00850224)
                                                Node {
                                                    id: joint_252
                                                    objectName: "joint_252"
                                                    position: Qt.vector3d(-0.00572373, -0.0479104, -0.00849602)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_214
                                        objectName: "joint_214"
                                        position: Qt.vector3d(1.07143e-07, 0.0953432, -0.182204)
                                        Node {
                                            id: joint_227
                                            objectName: "joint_227"
                                            position: Qt.vector3d(0, -0.0485186, -0.00943106)
                                            Node {
                                                id: joint_240
                                                objectName: "joint_240"
                                                position: Qt.vector3d(0, -0.0485185, -0.00943102)
                                                Node {
                                                    id: joint_253
                                                    objectName: "joint_253"
                                                    position: Qt.vector3d(0, -0.0485186, -0.00943107)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_215
                                        objectName: "joint_215"
                                        position: Qt.vector3d(0.0887432, 0.0918672, -0.171518)
                                        Node {
                                            id: joint_228
                                            objectName: "joint_228"
                                            position: Qt.vector3d(0.00569299, -0.0479315, -0.00850866)
                                            Node {
                                                id: joint_241
                                                objectName: "joint_241"
                                                position: Qt.vector3d(0.0057089, -0.04792, -0.00850224)
                                                Node {
                                                    id: joint_254
                                                    objectName: "joint_254"
                                                    position: Qt.vector3d(0.00572375, -0.0479103, -0.00849602)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_216
                                        objectName: "joint_216"
                                        position: Qt.vector3d(0.150318, 0.0822006, -0.130634)
                                        Node {
                                            id: joint_229
                                            objectName: "joint_229"
                                            position: Qt.vector3d(0.0096721, -0.0470275, -0.00539103)
                                            Node {
                                                id: joint_242
                                                objectName: "joint_242"
                                                position: Qt.vector3d(0.00970393, -0.0469964, -0.00537022)
                                                Node {
                                                    id: joint_255
                                                    objectName: "joint_255"
                                                    position: Qt.vector3d(0.00973361, -0.0469693, -0.00534999)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_217
                                        objectName: "joint_217"
                                        position: Qt.vector3d(0.20279, 0.0702411, -0.0519266)
                                        Node {
                                            id: joint_230
                                            objectName: "joint_230"
                                            position: Qt.vector3d(0.0127926, -0.0477427, 3.7652e-08)
                                            Node {
                                                id: joint_243
                                                objectName: "joint_243"
                                                position: Qt.vector3d(0.0127926, -0.0477422, -9.71236e-09)
                                                Node {
                                                    id: joint_256
                                                    objectName: "joint_256"
                                                    position: Qt.vector3d(0.0127925, -0.0477426, -3.23302e-08)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_218
                                        objectName: "joint_218"
                                        position: Qt.vector3d(0.230957, 0.0629815, 0.0299606)
                                        Node {
                                            id: joint_231
                                            objectName: "joint_231"
                                            position: Qt.vector3d(0.0106927, -0.0495808, -0.00105723)
                                            Node {
                                                id: joint_244
                                                objectName: "joint_244"
                                                position: Qt.vector3d(0.0107405, -0.0495381, -0.00102952)
                                                Node {
                                                    id: joint_257
                                                    objectName: "joint_257"
                                                    position: Qt.vector3d(0.010785, -0.0494995, -0.00100229)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_219
                                        objectName: "joint_219"
                                        position: Qt.vector3d(0.225024, 0.0589711, 0.10487)
                                        Node {
                                            id: joint_232
                                            objectName: "joint_232"
                                            position: Qt.vector3d(0.00727233, -0.0523848, -0.001105)
                                            Node {
                                                id: joint_245
                                                objectName: "joint_245"
                                                position: Qt.vector3d(0.00732006, -0.052357, -0.00109233)
                                                Node {
                                                    id: joint_258
                                                    objectName: "joint_258"
                                                    position: Qt.vector3d(0.00736461, -0.0523322, -0.00107937)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_220
                                        objectName: "joint_220"
                                        position: Qt.vector3d(0.186582, 0.0557845, 0.152316)
                                        Node {
                                            id: joint_233
                                            objectName: "joint_233"
                                            position: Qt.vector3d(0.00344782, -0.0540634, 3.40598e-08)
                                            Node {
                                                id: joint_246
                                                objectName: "joint_246"
                                                position: Qt.vector3d(0.00344784, -0.0540631, -3.40598e-08)
                                                Node {
                                                    id: joint_259
                                                    objectName: "joint_259"
                                                    position: Qt.vector3d(0.00344782, -0.0540633, 3.40598e-08)
                                                }
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_030
                                    objectName: "joint_030"
                                    position: Qt.vector3d(0.155519, 0.035423, -0.0535048)
                                }
                                Node {
                                    id: joint_031
                                    objectName: "joint_031"
                                    position: Qt.vector3d(0.156947, 0.0355849, 0.0260252)
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: joint_163
                objectName: "joint_163"
                position: Qt.vector3d(-0.210501, 0, -0.0394541)
                Node {
                    id: joint_164
                    objectName: "joint_164"
                    position: Qt.vector3d(0, 0.268275, 0)
                    Node {
                        id: joint_165
                        objectName: "joint_165"
                        position: Qt.vector3d(-0.000764796, -0.268275, 0.117266)
                    }
                }
            }
            Node {
                id: joint_166
                objectName: "joint_166"
                position: Qt.vector3d(0.210501, 0, -0.0394541)
                Node {
                    id: joint_167
                    objectName: "joint_167"
                    position: Qt.vector3d(0, 0.268275, 0)
                    Node {
                        id: joint_168
                        objectName: "joint_168"
                        position: Qt.vector3d(0.000764796, -0.268275, 0.117266)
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
            skin: skin539
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget374,
                happy_eyes_morphtarget375,
                focus_eyes_morphtarget376,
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
            skin: skin539
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget389,
                laugh_morphtarget390,
                smile_morphtarget391,
                talk_wide_morphtarget392,
                talk_round_morphtarget393
            ]
        }
        Model {
            id: cutout_2
            objectName: "cutout_2"
            source: "meshes/cutout_2_mesh.mesh"
            skin: skin539
            materials: [
                cutout_2_material
            ]
            morphTargets: [
                blink_morphtarget398,
                happy_eyes_morphtarget399,
                focus_eyes_morphtarget400,
                talk_open_morphtarget401,
                laugh_morphtarget402,
                smile_morphtarget403,
                talk_wide_morphtarget404,
                talk_round_morphtarget405
            ]
        }
        Model {
            id: cutout_3
            objectName: "cutout_3"
            source: "meshes/cutout_3_mesh.mesh"
            skin: skin539
            materials: [
                cutout_3_material
            ]
            morphTargets: [
                blink_morphtarget410,
                happy_eyes_morphtarget411,
                focus_eyes_morphtarget412,
                talk_open_morphtarget413,
                laugh_morphtarget414,
                smile_morphtarget415,
                talk_wide_morphtarget416,
                talk_round_morphtarget417
            ]
        }
        Model {
            id: cutout_4
            objectName: "cutout_4"
            source: "meshes/cutout_4_mesh.mesh"
            skin: skin539
            materials: [
                cutout_4_material
            ]
        }
        Model {
            id: cutout_5
            objectName: "cutout_5"
            source: "meshes/cutout_5_mesh.mesh"
            skin: skin539
            materials: [
                cutout_5_material
            ]
            morphTargets: [
                blink_morphtarget426,
                happy_eyes_morphtarget427,
                focus_eyes_morphtarget428,
                talk_open_morphtarget429,
                laugh_morphtarget430,
                smile_morphtarget431,
                talk_wide_morphtarget432,
                talk_round_morphtarget433
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin539
            materials: [
                part_6_material
            ]
            morphTargets: [
                blink_morphtarget438,
                happy_eyes_morphtarget439,
                focus_eyes_morphtarget440,
                talk_open_morphtarget441,
                laugh_morphtarget442,
                smile_morphtarget443,
                talk_wide_morphtarget444,
                talk_round_morphtarget445
            ]
        }
        Model {
            id: blend_7
            objectName: "blend_7"
            source: "meshes/blend_7_mesh.mesh"
            skin: skin539
            materials: [
                blend_7_material
            ]
            morphTargets: [
                blink_morphtarget450,
                happy_eyes_morphtarget451,
                focus_eyes_morphtarget452,
                talk_open_morphtarget453,
                laugh_morphtarget454,
                smile_morphtarget455,
                talk_wide_morphtarget456,
                talk_round_morphtarget457
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin539
            materials: [
                part_8_material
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
            id: part_9
            objectName: "part_9"
            source: "meshes/part_9_mesh.mesh"
            skin: skin539
            materials: [
                part_9_material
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
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin539
            materials: [
                part_10_material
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
            id: blend_11
            objectName: "blend_11"
            source: "meshes/blend_11_mesh.mesh"
            skin: skin539
            materials: [
                blend_11_material
            ]
            morphTargets: [
                blink_morphtarget498,
                happy_eyes_morphtarget499,
                focus_eyes_morphtarget500,
                talk_open_morphtarget501,
                laugh_morphtarget502,
                smile_morphtarget503,
                talk_wide_morphtarget504,
                talk_round_morphtarget505
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin539
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin539
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin539
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin539
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin539
            materials: [
                part_18_material
            ]
        }
        Model {
            id: part_19
            objectName: "part_19"
            source: "meshes/part_19_mesh.mesh"
            skin: skin539
            materials: [
                part_19_material
            ]
        }
        Model {
            id: part_21
            objectName: "part_21"
            source: "meshes/part_21_mesh.mesh"
            skin: skin539
            materials: [
                part_21_material
            ]
        }
    }

    // Animations:
}
