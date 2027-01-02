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

    readonly property var rigHairChains: [[joint_102, joint_103], [joint_085, joint_086]]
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
    property real avatarCenter: 1.264173
    property real avatarHeight: 2.838431
    property real avatarWidth: 1.550000

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData653: "maps/textureData653.png"
    property url textureData663: "maps/textureData663.png"
    property url textureData685: "maps/textureData685.png"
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
        source: node.textureData653
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData663
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData685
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
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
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
        id: talk_open_morphtarget548
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget549
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget550
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget551
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget552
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
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget557
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget558
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget559
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget560
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget561
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget562
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget563
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget564
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget569
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget570
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget571
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget572
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget573
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget574
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget575
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget576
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
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget581
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget582
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget583
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget584
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget585
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget586
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget587
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget588
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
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
        id: blink_morphtarget593
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget594
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget595
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget596
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget597
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget598
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget599
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget600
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
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget605
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget606
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget607
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget608
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget609
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget610
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget611
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget612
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
    MorphTarget {
        id: blink_morphtarget617
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget618
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget619
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget620
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget621
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget622
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget623
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget624
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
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
    MorphTarget {
        id: blink_morphtarget629
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget630
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget631
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget632
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget633
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget634
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget635
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget636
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
        id: blink_morphtarget641
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget642
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget643
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget644
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget645
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget646
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget647
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget648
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
        grade: Qt.vector3d(1.110, 1.075, 1.110)
        shadowFloor: 0.780
        specularAmount: 0.101
        rimAmount: 0.069
        colorContrast: 1.082
        colorSaturation: 1.195
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.932, 0.975)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.995, 0.951, 0.945)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.024
        colorContrast: 1.021
        colorSaturation: 1.064
        brightnessLift: 0.006
        emissiveFloor: 0.068
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.954, 0.983)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.110, 1.075, 1.110)
        shadowFloor: 0.780
        specularAmount: 0.101
        rimAmount: 0.069
        colorContrast: 1.082
        colorSaturation: 1.195
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.932, 0.975)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget533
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
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.060, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.175
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.973, 0.990)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.995, 0.951, 0.945)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.024
        colorContrast: 1.021
        colorSaturation: 1.064
        brightnessLift: 0.006
        emissiveFloor: 0.068
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.954, 0.983)
        roughnessValue: 0.560
    }
    MorphTarget {
        id: happy_eyes_morphtarget534
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget535
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_18_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.995, 0.951, 0.945)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.024
        colorContrast: 1.021
        colorSaturation: 1.064
        brightnessLift: 0.006
        emissiveFloor: 0.068
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.620, 0.860)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.954, 0.983)
        roughnessValue: 0.560
    }
    Skin {
        id: skin690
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
            joint_032,
            joint_033,
            joint_034,
            joint_035,
            joint_036,
            clavicle_r,
            joint_038,
            upper_arm_r,
            joint_040,
            joint_041,
            joint_042,
            joint_043,
            forearm_r,
            joint_045,
            joint_046,
            joint_047,
            joint_048,
            wrist_r,
            joint_050,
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
            joint_066,
            elbow_helper_r,
            shoulder_helper_r,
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
            joint_139,
            joint_140,
            joint_141,
            joint_142,
            clavicle_l,
            joint_144,
            upper_arm_l,
            joint_146,
            joint_147,
            joint_148,
            joint_149,
            forearm_l,
            joint_151,
            joint_152,
            joint_153,
            joint_154,
            wrist_l,
            joint_156,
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
            thigh_r,
            knee_r,
            ankle_r,
            joint_202,
            ankle_helper_r,
            knee_helper_r,
            joint_205,
            joint_206,
            joint_207,
            joint_208,
            joint_209,
            joint_210,
            joint_211,
            thigh_l,
            knee_l,
            ankle_l,
            joint_215,
            ankle_helper_l,
            knee_helper_l,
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
            joint_479,
            joint_480,
            joint_481,
            joint_482,
            joint_483,
            joint_484,
            joint_485,
            joint_486,
            joint_487,
            joint_488,
            joint_489,
            joint_490,
            joint_491,
            joint_492,
            joint_493,
            joint_494,
            joint_495,
            joint_496,
            joint_497,
            joint_498,
            joint_499,
            joint_500,
            joint_501,
            joint_502,
            joint_503,
            joint_504,
            joint_505,
            joint_506,
            joint_507,
            joint_508,
            joint_509,
            joint_510,
            joint_511,
            joint_512,
            joint_513,
            joint_514,
            joint_515,
            joint_516,
            joint_517,
            joint_518,
            joint_519,
            joint_520,
            joint_521,
            joint_522,
            joint_523,
            joint_524
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.22881, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.2536, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.43368, 0, 0, 1, 0.0592427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.46615, 0, 0, 1, -0.0181137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.47909, 0, 0, 1, -0.0190286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.60659, 0, 0, 1, -0.0257482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.75357, 0, 0, 1, -0.0262375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.0052, 0, 0, 1, 0.0354018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.11641, 0, 0, 1, 0.0247536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.51785, 0, 0, 1, -0.0242343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.5721e-07, 0, 1, 0, -2.51771, 0, 0, 1, -0.123599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0458732, 0, 1, 0, -2.22109, 0, 0, 1, -0.0319668, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0548732, 0, 1, 0, -2.2222, 0, 0, 1, -0.0905054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0458732, 0, 1, 0, -2.22109, 0, 0, 1, -0.0319668, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.054875, 0, 1, 0, -2.2222, 0, 0, 1, -0.0905054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132068, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132068, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165493, 0, 1, 0, -0.793611, 0, 0, 1, -0.0423071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198343, 0, 1, 0, -0.192089, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196852, 0, 1, 0, -0.025371, 0, 0, 1, -0.198293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132068, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132068, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165493, 0, 1, 0, -0.793611, 0, 0, 1, -0.0423071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198343, 0, 1, 0, -0.192089, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196852, 0, 1, 0, -0.025371, 0, 0, 1, -0.198293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116788, 0, 1, 0, -1.42758, 0, 0, 1, 0.0916393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127723, 0, 1, 0, -1.32618, 0, 0, 1, 0.0954911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116784, 0, 1, 0, -1.42758, 0, 0, 1, 0.0916393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127732, 0, 1, 0, -1.32618, 0, 0, 1, 0.0954911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.59652, 0, 0, 1, 0.155186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00698929, 0, 1, 0, -1.59699, 0, 0, 1, 0.158977, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00698929, 0, 1, 0, -1.59699, 0, 0, 1, 0.158977, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0973321, 0, 1, 0, -1.62174, 0, 0, 1, 0.10995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0973321, 0, 1, 0, -1.62174, 0, 0, 1, 0.10995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0176393, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0176393, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138338, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138338, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31005, 0, 1, 0, -1.82517, 0, 0, 1, 0.0471855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.229918, 0, 1, 0, -1.88501, 0, 0, 1, 0.0474247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287155, 0, 1, 0, -1.84227, 0, 0, 1, 0.0472538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.344393, 0, 1, 0, -1.79953, 0, 0, 1, 0.0470829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.424525, 0, 1, 0, -1.73969, 0, 0, 1, 0.0515857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.565806, 0, 1, 0, -1.63428, 0, 0, 1, 0.0486093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.499875, 0, 1, 0, -1.68348, 0, 0, 1, 0.0499983, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.546969, 0, 1, 0, -1.64834, 0, 0, 1, 0.0490061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.594063, 0, 1, 0, -1.6132, 0, 0, 1, 0.048014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.659994, 0, 1, 0, -1.56401, 0, 0, 1, 0.046625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.678601, 0, 1, 0, -1.51202, 0, 0, 1, 0.046625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.66451, 0, 1, 0, -1.552, 0, 0, 1, 0.0251857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.691587, 0, 1, 0, -1.51555, 0, 0, 1, -0.00474821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.720019, 0, 1, 0, -1.48964, 0, 0, 1, -0.0223278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.729398, 0, 1, 0, -1.52052, 0, 0, 1, 0.0133482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.770795, 0, 1, 0, -1.48277, 0, 0, 1, 0.0155159, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.796886, 0, 1, 0, -1.46498, 0, 0, 1, 0.0172402, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.732938, 0, 1, 0, -1.52187, 0, 0, 1, 0.0372929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.77371, 0, 1, 0, -1.48446, 0, 0, 1, 0.0384643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.803614, 0, 1, 0, -1.46484, 0, 0, 1, 0.0392714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.727291, 0, 1, 0, -1.52005, 0, 0, 1, 0.0581036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.76512, 0, 1, 0, -1.48272, 0, 0, 1, 0.0609006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.791417, 0, 1, 0, -1.4668, 0, 0, 1, 0.0620783, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.711816, 0, 1, 0, -1.51492, 0, 0, 1, 0.0773554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.739662, 0, 1, 0, -1.48607, 0, 0, 1, 0.0798171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.759289, 0, 1, 0, -1.47253, 0, 0, 1, 0.0806669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.659994, 0, 1, 0, -1.56401, 0, 0, 1, 0.046625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.424525, 0, 1, 0, -1.73969, 0, 0, 1, 0.0515857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138338, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.639966, 0, 1, 0, -1.63247, 0, 0, 1, 0.0473572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.639966, 0, 1, 0, -1.63247, 0, 0, 1, 0.03905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.621964, 0, 1, 0, -1.64125, 0, 0, 1, 0.0436054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.610475, 0, 1, 0, -1.56097, 0, 0, 1, 0.0436054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.614599, 0, 1, 0, -1.59823, 0, 0, 1, 0.00784643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.614599, 0, 1, 0, -1.59823, 0, 0, 1, 0.0794893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.278904, 0, 1, 0, -1.84599, 0, 0, 1, 0.0490018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.016825, 0, 1, 0, -2.12487, 0, 0, 1, -0.103175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.016825, 0, 1, 0, -2.12487, 0, 0, 1, -0.103175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-06, 0, 1, 0, -2.1222, 0, 0, 1, -0.106679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117605, 0, 1, 0, -2.39595, 0, 0, 1, 0.112141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108659, 0, 1, 0, -2.40573, 0, 0, 1, 0.11218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117605, 0, 1, 0, -2.39595, 0, 0, 1, 0.112141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108659, 0, 1, 0, -2.40573, 0, 0, 1, 0.11218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158298, 0, 1, 0, -2.15932, 0, 0, 1, -0.0209214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108666, 0, 1, 0, -2.11698, 0, 0, 1, -0.0658375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15633, 0, 1, 0, -2.30808, 0, 0, 1, -0.0678607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155795, 0, 1, 0, -2.22508, 0, 0, 1, -0.0889554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11817, 0, 1, 0, -2.17443, 0, 0, 1, -0.100255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0860571, 0, 1, 0, -2.37118, 0, 0, 1, -0.107373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100241, 0, 1, 0, -2.29455, 0, 0, 1, -0.114784, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0884366, 0, 1, 0, -2.23019, 0, 0, 1, -0.109975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.42657, 0, 0, 1, -0.0912036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.36231, 0, 0, 1, -0.136189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0385339, 0, 1, 0, -2.31904, 0, 0, 1, -0.148518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0190214, 0, 1, 0, -2.252, 0, 0, 1, -0.147118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0589214, 0, 1, 0, -2.28062, 0, 0, 1, -0.14003, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0120732, 0, 1, 0, -2.29798, 0, 0, 1, -0.149496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.000519643, 0, 1, 0, -2.24172, 0, 0, 1, -0.133541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0494089, 0, 1, 0, -2.29797, 0, 0, 1, -0.136689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0860589, 0, 1, 0, -2.37118, 0, 0, 1, -0.107373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106043, 0, 1, 0, -2.29455, 0, 0, 1, -0.114784, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100446, 0, 1, 0, -2.22654, 0, 0, 1, -0.109975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15633, 0, 1, 0, -2.30808, 0, 0, 1, -0.0678607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155795, 0, 1, 0, -2.22508, 0, 0, 1, -0.0889554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11817, 0, 1, 0, -2.17443, 0, 0, 1, -0.100254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158298, 0, 1, 0, -2.15932, 0, 0, 1, -0.0209214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108668, 0, 1, 0, -2.11698, 0, 0, 1, -0.0658375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0786054, 0, 1, 0, -2.19551, 0, 0, 1, 0.14542, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101407, 0, 1, 0, -2.14549, 0, 0, 1, 0.17807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124209, 0, 1, 0, -2.09547, 0, 0, 1, 0.21072, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126425, 0, 1, 0, -2.0581, 0, 0, 1, 0.241002, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158868, 0, 1, 0, -2.01854, 0, 0, 1, 0.287984, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0786054, 0, 1, 0, -2.19551, 0, 0, 1, 0.14542, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101407, 0, 1, 0, -2.14549, 0, 0, 1, 0.17807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124209, 0, 1, 0, -2.09547, 0, 0, 1, 0.21072, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126425, 0, 1, 0, -2.0581, 0, 0, 1, 0.241002, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158868, 0, 1, 0, -2.01854, 0, 0, 1, 0.287984, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0944268, 0, 1, 0, -2.39258, 0, 0, 1, 0.135714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108418, 0, 1, 0, -2.39443, 0, 0, 1, 0.156968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12241, 0, 1, 0, -2.39628, 0, 0, 1, 0.178222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136401, 0, 1, 0, -2.39814, 0, 0, 1, 0.199476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150393, 0, 1, 0, -2.39999, 0, 0, 1, 0.22073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164938, 0, 1, 0, -2.40662, 0, 0, 1, 0.239142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179483, 0, 1, 0, -2.41325, 0, 0, 1, 0.257554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18939, 0, 1, 0, -2.42293, 0, 0, 1, 0.27995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199296, 0, 1, 0, -2.43261, 0, 0, 1, 0.302346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0944268, 0, 1, 0, -2.39258, 0, 0, 1, 0.135714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108418, 0, 1, 0, -2.39443, 0, 0, 1, 0.156968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.122409, 0, 1, 0, -2.39628, 0, 0, 1, 0.178222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1364, 0, 1, 0, -2.39814, 0, 0, 1, 0.199476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150391, 0, 1, 0, -2.39999, 0, 0, 1, 0.22073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164937, 0, 1, 0, -2.40662, 0, 0, 1, 0.239142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179483, 0, 1, 0, -2.41325, 0, 0, 1, 0.257554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189389, 0, 1, 0, -2.42293, 0, 0, 1, 0.27995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199296, 0, 1, 0, -2.43261, 0, 0, 1, 0.302346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.04845, 0, 1, 0, -2.13528, 0, 0, 1, 0.0999821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.04845, 0, 1, 0, -2.13528, 0, 0, 1, 0.0999821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.000919643, 0, 1, 0, -2.43771, 0, 0, 1, -0.0743714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0348429, 0, 1, 0, -2.39618, 0, 0, 1, -0.145241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0261125, 0, 1, 0, -2.32903, 0, 0, 1, -0.180862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.11837, 0, 0, 1, -0.0854214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.12829, 0, 0, 1, -0.0870125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176393, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176393, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138338, 0, 1, 0, -1.95339, 0, 0, 1, 0.0477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138338, 0, 1, 0, -1.95339, 0, 0, 1, 0.0477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31005, 0, 1, 0, -1.82517, 0, 0, 1, 0.0471862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.229918, 0, 1, 0, -1.88501, 0, 0, 1, 0.047426, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287155, 0, 1, 0, -1.84227, 0, 0, 1, 0.0472547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.344393, 0, 1, 0, -1.79953, 0, 0, 1, 0.0470834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.424525, 0, 1, 0, -1.73969, 0, 0, 1, 0.0515857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.565806, 0, 1, 0, -1.63428, 0, 0, 1, 0.0486104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.499875, 0, 1, 0, -1.68348, 0, 0, 1, 0.0499989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.546969, 0, 1, 0, -1.64834, 0, 0, 1, 0.0490071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.594062, 0, 1, 0, -1.6132, 0, 0, 1, 0.0480153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.659994, 0, 1, 0, -1.56401, 0, 0, 1, 0.0466268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.678601, 0, 1, 0, -1.51202, 0, 0, 1, 0.0466268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.66451, 0, 1, 0, -1.552, 0, 0, 1, 0.0251875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.691587, 0, 1, 0, -1.51555, 0, 0, 1, -0.00474642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.720019, 0, 1, 0, -1.48964, 0, 0, 1, -0.022326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.729398, 0, 1, 0, -1.52052, 0, 0, 1, 0.01335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.770795, 0, 1, 0, -1.48277, 0, 0, 1, 0.0155177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.796886, 0, 1, 0, -1.46498, 0, 0, 1, 0.017242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.732938, 0, 1, 0, -1.52187, 0, 0, 1, 0.0372946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.77371, 0, 1, 0, -1.48446, 0, 0, 1, 0.0384661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.803614, 0, 1, 0, -1.46484, 0, 0, 1, 0.0392732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.727291, 0, 1, 0, -1.52005, 0, 0, 1, 0.0581054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.765119, 0, 1, 0, -1.48272, 0, 0, 1, 0.0609024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.791417, 0, 1, 0, -1.4668, 0, 0, 1, 0.0620801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.711816, 0, 1, 0, -1.51492, 0, 0, 1, 0.0773571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.73966, 0, 1, 0, -1.48607, 0, 0, 1, 0.0798193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.759289, 0, 1, 0, -1.47253, 0, 0, 1, 0.0806686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138338, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.424525, 0, 1, 0, -1.73969, 0, 0, 1, 0.0515857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.659994, 0, 1, 0, -1.56401, 0, 0, 1, 0.0466268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.278903, 0, 1, 0, -1.84599, 0, 0, 1, 0.049, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.614599, 0, 1, 0, -1.59823, 0, 0, 1, 0.00784643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.614599, 0, 1, 0, -1.59823, 0, 0, 1, 0.0794893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.621964, 0, 1, 0, -1.64125, 0, 0, 1, 0.0436054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.610475, 0, 1, 0, -1.56097, 0, 0, 1, 0.0436054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.639966, 0, 1, 0, -1.63247, 0, 0, 1, 0.03905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.639966, 0, 1, 0, -1.63247, 0, 0, 1, 0.0473572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198343, 0, 1, 0, 0, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198343, 0, 1, 0, -0.192089, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196852, 0, 1, 0, -0.025371, 0, 0, 1, -0.198293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198343, 0, 1, 0, 0, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198343, 0, 1, 0, -0.192089, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196852, 0, 1, 0, -0.025371, 0, 0, 1, -0.198293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.81906, 0, 0, 1, 0.0249127, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0682621, 0, 1, 0, -1.8719, 0, 0, 1, -0.00925694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0824199, 0, 1, 0, -1.87105, 0, 0, 1, -0.100606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0807046, 0, 1, 0, -1.76965, 0, 0, 1, -0.107499, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0710439, 0, 1, 0, -1.75644, 0, 0, 1, 0.00125087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.080999, 0, 1, 0, -1.76964, 0, 0, 1, -0.106787, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0682621, 0, 1, 0, -1.8719, 0, 0, 1, -0.00925694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0824199, 0, 1, 0, -1.87105, 0, 0, 1, -0.100606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0807046, 0, 1, 0, -1.76965, 0, 0, 1, -0.107499, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0710439, 0, 1, 0, -1.75644, 0, 0, 1, 0.00125087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0809991, 0, 1, 0, -1.76964, 0, 0, 1, -0.106787, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132068, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165493, 0, 1, 0, -0.793611, 0, 0, 1, -0.0423071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198343, 0, 1, 0, -0.192089, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197462, 0, 1, 0, -0.0499871, 0, 0, 1, -0.131203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198343, 0, 1, 0, -0.192089, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16517, 0, 1, 0, -0.79467, 0, 0, 1, -0.0405821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205993, 0, 1, 0, -0.610379, 0, 0, 1, -0.005125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158096, 0, 1, 0, -1.01083, 0, 0, 1, -0.052075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207532, 0, 1, 0, -0.151582, 0, 0, 1, 0.0744964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199698, 0, 1, 0, -0.151582, 0, 0, 1, 0.0744964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123327, 0, 1, 0, -0.345862, 0, 0, 1, -0.0779161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.266493, 0, 1, 0, -0.347334, 0, 0, 1, -0.0762982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195532, 0, 1, 0, -0.391255, 0, 0, 1, 0.0767214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132068, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165493, 0, 1, 0, -0.793611, 0, 0, 1, -0.0423071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198343, 0, 1, 0, -0.192089, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197462, 0, 1, 0, -0.0499871, 0, 0, 1, -0.131203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198343, 0, 1, 0, -0.192089, 0, 0, 1, -0.0167875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16517, 0, 1, 0, -0.79467, 0, 0, 1, -0.0405821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205993, 0, 1, 0, -0.610379, 0, 0, 1, -0.00512322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1581, 0, 1, 0, -1.01083, 0, 0, 1, -0.052075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207532, 0, 1, 0, -0.151582, 0, 0, 1, 0.0744964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199698, 0, 1, 0, -0.151582, 0, 0, 1, 0.0744964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.266493, 0, 1, 0, -0.347334, 0, 0, 1, -0.0762982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123327, 0, 1, 0, -0.345862, 0, 0, 1, -0.0779161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195532, 0, 1, 0, -0.391255, 0, 0, 1, 0.0767214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0470883, 0, 1, 0, -2.29734, 0, 0, 1, -0.188145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0508487, 0, 1, 0, -2.20593, 0, 0, 1, -0.0799352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0914268, 0, 1, 0, -2.28311, 0, 0, 1, 0.118551, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111671, 0, 1, 0, -2.19853, 0, 0, 1, -0.112379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116303, 0, 1, 0, -2.10185, 0, 0, 1, -0.1236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0316584, 0, 1, 0, -2.08595, 0, 0, 1, -0.0871996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0161794, 0, 1, 0, -2.21769, 0, 0, 1, -0.141519, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.03516, 0, 1, 0, -2.13858, 0, 0, 1, -0.178748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.044104, 0, 1, 0, -2.2231, 0, 0, 1, -0.160515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106143, 0, 1, 0, -2.26237, 0, 0, 1, -0.117188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0600536, 0, 1, 0, -2.15406, 0, 0, 1, -0.0937869, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0641692, 0, 1, 0, -2.25825, 0, 0, 1, -0.151088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0396832, 0, 1, 0, -2.03849, 0, 0, 1, -0.111989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0688166, 0, 1, 0, -2.24299, 0, 0, 1, -0.151561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0703674, 0, 1, 0, -2.14264, 0, 0, 1, -0.150802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13714, 0, 1, 0, -2.11458, 0, 0, 1, -0.046231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.249287, 0, 1, 0, -2.03936, 0, 0, 1, 0.0614247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145043, 0, 1, 0, -2.16499, 0, 0, 1, -0.0946045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.224774, 0, 1, 0, -2.08158, 0, 0, 1, -0.068242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157789, 0, 1, 0, -1.99913, 0, 0, 1, -0.0104364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140444, 0, 1, 0, -2.16065, 0, 0, 1, -0.0946054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.224774, 0, 1, 0, -2.08158, 0, 0, 1, -0.0682387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157789, 0, 1, 0, -1.99914, 0, 0, 1, -0.0104364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133482, 0, 1, 0, -2.10966, 0, 0, 1, -0.0433795, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.24929, 0, 1, 0, -2.03936, 0, 0, 1, 0.0614247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129404, 0, 1, 0, -2.40735, 0, 0, 1, 0.181531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0967586, 0, 1, 0, -2.40191, 0, 0, 1, 0.132669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.070331, 0, 1, 0, -2.40236, 0, 0, 1, 0.0931142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.048049, 0, 1, 0, -2.40402, 0, 0, 1, 0.0597647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129406, 0, 1, 0, -2.40735, 0, 0, 1, 0.181531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0967587, 0, 1, 0, -2.40191, 0, 0, 1, 0.132669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0703303, 0, 1, 0, -2.40236, 0, 0, 1, 0.0931142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0480475, 0, 1, 0, -2.40402, 0, 0, 1, 0.0597643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123101, 0, 1, 0, -2.07679, 0, 0, 1, 0.195579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0596039, 0, 1, 0, -2.00377, 0, 0, 1, 0.118211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0165338, 0, 1, 0, -2.00933, 0, 0, 1, 0.0565393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123101, 0, 1, 0, -2.07679, 0, 0, 1, 0.195579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0596039, 0, 1, 0, -2.00377, 0, 0, 1, 0.118211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0165338, 0, 1, 0, -2.00933, 0, 0, 1, 0.0565391, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.51242, 0, 0, 1, -0.221372, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0932295, 0, 1, 0, -1.51283, 0, 0, 1, -0.208732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173868, 0, 1, 0, -1.51387, 0, 0, 1, -0.172518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231024, 0, 1, 0, -1.51508, 0, 0, 1, -0.11762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.25698, 0, 1, 0, -1.51594, 0, 0, 1, -0.0514491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.248229, 0, 1, 0, -1.51617, 0, 0, 1, 0.0219408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205953, 0, 1, 0, -1.51578, 0, 0, 1, 0.0894013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135862, 0, 1, 0, -1.51512, 0, 0, 1, 0.140174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0474222, 0, 1, 0, -1.51463, 0, 0, 1, 0.167399, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0474223, 0, 1, 0, -1.51463, 0, 0, 1, 0.167399, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135862, 0, 1, 0, -1.51512, 0, 0, 1, 0.140174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205953, 0, 1, 0, -1.51578, 0, 0, 1, 0.0894013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.248229, 0, 1, 0, -1.51617, 0, 0, 1, 0.0219407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25698, 0, 1, 0, -1.51594, 0, 0, 1, -0.0514492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231024, 0, 1, 0, -1.51508, 0, 0, 1, -0.11762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173868, 0, 1, 0, -1.51387, 0, 0, 1, -0.172518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0932295, 0, 1, 0, -1.51283, 0, 0, 1, -0.208732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.46895, 0, 0, 1, -0.238057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100865, 0, 1, 0, -1.46955, 0, 0, 1, -0.224292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188108, 0, 1, 0, -1.47109, 0, 0, 1, -0.184853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.249945, 0, 1, 0, -1.47293, 0, 0, 1, -0.125062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.278027, 0, 1, 0, -1.47435, 0, 0, 1, -0.0529905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268559, 0, 1, 0, -1.47496, 0, 0, 1, 0.0279179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.22282, 0, 1, 0, -1.47473, 0, 0, 1, 0.102568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146989, 0, 1, 0, -1.47406, 0, 0, 1, 0.158755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0513061, 0, 1, 0, -1.47353, 0, 0, 1, 0.188884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0513062, 0, 1, 0, -1.47353, 0, 0, 1, 0.188884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.146989, 0, 1, 0, -1.47406, 0, 0, 1, 0.158755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.22282, 0, 1, 0, -1.47473, 0, 0, 1, 0.102568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268559, 0, 1, 0, -1.47496, 0, 0, 1, 0.0279178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.278026, 0, 1, 0, -1.47435, 0, 0, 1, -0.0529906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.249945, 0, 1, 0, -1.47293, 0, 0, 1, -0.125062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188108, 0, 1, 0, -1.47109, 0, 0, 1, -0.184853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100865, 0, 1, 0, -1.46955, 0, 0, 1, -0.224292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.42549, 0, 0, 1, -0.254742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108501, 0, 1, 0, -1.42628, 0, 0, 1, -0.239851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202347, 0, 1, 0, -1.42832, 0, 0, 1, -0.197188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268866, 0, 1, 0, -1.43079, 0, 0, 1, -0.132506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.299073, 0, 1, 0, -1.43276, 0, 0, 1, -0.0545323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.288889, 0, 1, 0, -1.43376, 0, 0, 1, 0.0338941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239688, 0, 1, 0, -1.43369, 0, 0, 1, 0.115734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158116, 0, 1, 0, -1.43301, 0, 0, 1, 0.177335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0551899, 0, 1, 0, -1.43243, 0, 0, 1, 0.210369, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.05519, 0, 1, 0, -1.43243, 0, 0, 1, 0.210369, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158116, 0, 1, 0, -1.43301, 0, 0, 1, 0.177335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239688, 0, 1, 0, -1.43369, 0, 0, 1, 0.115734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.288888, 0, 1, 0, -1.43376, 0, 0, 1, 0.033894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.299073, 0, 1, 0, -1.43276, 0, 0, 1, -0.0545324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268866, 0, 1, 0, -1.43079, 0, 0, 1, -0.132506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202347, 0, 1, 0, -1.42832, 0, 0, 1, -0.197188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1085, 0, 1, 0, -1.42628, 0, 0, 1, -0.239851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.38202, 0, 0, 1, -0.271427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116136, 0, 1, 0, -1.383, 0, 0, 1, -0.255412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216587, 0, 1, 0, -1.38554, 0, 0, 1, -0.209525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287787, 0, 1, 0, -1.38864, 0, 0, 1, -0.139951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.32012, 0, 1, 0, -1.39117, 0, 0, 1, -0.0560744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.309218, 0, 1, 0, -1.39256, 0, 0, 1, 0.0398693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256555, 0, 1, 0, -1.39265, 0, 0, 1, 0.128898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169243, 0, 1, 0, -1.39196, 0, 0, 1, 0.195914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0590738, 0, 1, 0, -1.39133, 0, 0, 1, 0.231854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0590739, 0, 1, 0, -1.39133, 0, 0, 1, 0.231854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169243, 0, 1, 0, -1.39196, 0, 0, 1, 0.195914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256555, 0, 1, 0, -1.39265, 0, 0, 1, 0.128898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.309218, 0, 1, 0, -1.39256, 0, 0, 1, 0.0398693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.32012, 0, 1, 0, -1.39117, 0, 0, 1, -0.0560745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287787, 0, 1, 0, -1.38864, 0, 0, 1, -0.139951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216587, 0, 1, 0, -1.38554, 0, 0, 1, -0.209525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116136, 0, 1, 0, -1.383, 0, 0, 1, -0.255412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.33856, 0, 0, 1, -0.288111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123771, 0, 1, 0, -1.33973, 0, 0, 1, -0.270972, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230827, 0, 1, 0, -1.34277, 0, 0, 1, -0.221862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306708, 0, 1, 0, -1.3465, 0, 0, 1, -0.147397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.341166, 0, 1, 0, -1.34958, 0, 0, 1, -0.0576168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.329548, 0, 1, 0, -1.35136, 0, 0, 1, 0.045844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.273423, 0, 1, 0, -1.35161, 0, 0, 1, 0.142062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18037, 0, 1, 0, -1.35091, 0, 0, 1, 0.214494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0629577, 0, 1, 0, -1.35023, 0, 0, 1, 0.253339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0629578, 0, 1, 0, -1.35023, 0, 0, 1, 0.253339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18037, 0, 1, 0, -1.35091, 0, 0, 1, 0.214494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.273423, 0, 1, 0, -1.35161, 0, 0, 1, 0.142062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.329548, 0, 1, 0, -1.35136, 0, 0, 1, 0.0458439, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.341166, 0, 1, 0, -1.34958, 0, 0, 1, -0.0576169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306708, 0, 1, 0, -1.3465, 0, 0, 1, -0.147397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230827, 0, 1, 0, -1.34277, 0, 0, 1, -0.221862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123771, 0, 1, 0, -1.33973, 0, 0, 1, -0.270972, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.29509, 0, 0, 1, -0.304796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131407, 0, 1, 0, -1.29645, 0, 0, 1, -0.286532, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.245067, 0, 1, 0, -1.3, 0, 0, 1, -0.234199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.325629, 0, 1, 0, -1.30436, 0, 0, 1, -0.154843, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.362213, 0, 1, 0, -1.30799, 0, 0, 1, -0.0591595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.349878, 0, 1, 0, -1.31016, 0, 0, 1, 0.051818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29029, 0, 1, 0, -1.31057, 0, 0, 1, 0.155225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.191497, 0, 1, 0, -1.30987, 0, 0, 1, 0.233072, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0668416, 0, 1, 0, -1.30913, 0, 0, 1, 0.274824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0668417, 0, 1, 0, -1.30913, 0, 0, 1, 0.274824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.191497, 0, 1, 0, -1.30987, 0, 0, 1, 0.233072, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.290291, 0, 1, 0, -1.31057, 0, 0, 1, 0.155225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.349878, 0, 1, 0, -1.31016, 0, 0, 1, 0.0518179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362213, 0, 1, 0, -1.30799, 0, 0, 1, -0.0591596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.325629, 0, 1, 0, -1.30436, 0, 0, 1, -0.154843, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.245067, 0, 1, 0, -1.3, 0, 0, 1, -0.234199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131407, 0, 1, 0, -1.29645, 0, 0, 1, -0.286532, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.25163, 0, 0, 1, -0.321481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139042, 0, 1, 0, -1.25318, 0, 0, 1, -0.302093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.259306, 0, 1, 0, -1.25723, 0, 0, 1, -0.246537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.34455, 0, 1, 0, -1.26222, 0, 0, 1, -0.16229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.38326, 0, 1, 0, -1.2664, 0, 0, 1, -0.0607023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.370208, 0, 1, 0, -1.26896, 0, 0, 1, 0.0577916, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.307158, 0, 1, 0, -1.26953, 0, 0, 1, 0.168387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202624, 0, 1, 0, -1.26882, 0, 0, 1, 0.251651, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0707254, 0, 1, 0, -1.26803, 0, 0, 1, 0.296308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0707255, 0, 1, 0, -1.26803, 0, 0, 1, 0.296308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202625, 0, 1, 0, -1.26882, 0, 0, 1, 0.251651, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.307158, 0, 1, 0, -1.26953, 0, 0, 1, 0.168387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.370208, 0, 1, 0, -1.26896, 0, 0, 1, 0.0577914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.38326, 0, 1, 0, -1.2664, 0, 0, 1, -0.0607024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.34455, 0, 1, 0, -1.26222, 0, 0, 1, -0.16229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.259306, 0, 1, 0, -1.25723, 0, 0, 1, -0.246537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139042, 0, 1, 0, -1.25318, 0, 0, 1, -0.302093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.20816, 0, 0, 1, -0.338166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146678, 0, 1, 0, -1.20991, 0, 0, 1, -0.317654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.273546, 0, 1, 0, -1.21446, 0, 0, 1, -0.258876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.36347, 0, 1, 0, -1.22008, 0, 0, 1, -0.169738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.404306, 0, 1, 0, -1.22481, 0, 0, 1, -0.0622454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.390538, 0, 1, 0, -1.22776, 0, 0, 1, 0.0637647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.324025, 0, 1, 0, -1.2285, 0, 0, 1, 0.181549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213752, 0, 1, 0, -1.22777, 0, 0, 1, 0.270229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0746093, 0, 1, 0, -1.22693, 0, 0, 1, 0.317793, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0746094, 0, 1, 0, -1.22693, 0, 0, 1, 0.317793, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213752, 0, 1, 0, -1.22777, 0, 0, 1, 0.270229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.324026, 0, 1, 0, -1.2285, 0, 0, 1, 0.181549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.390538, 0, 1, 0, -1.22776, 0, 0, 1, 0.0637646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.404306, 0, 1, 0, -1.22481, 0, 0, 1, -0.0622455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.36347, 0, 1, 0, -1.22008, 0, 0, 1, -0.169738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.273546, 0, 1, 0, -1.21446, 0, 0, 1, -0.258876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.146678, 0, 1, 0, -1.20991, 0, 0, 1, -0.317654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81422e-09, 0, 1, 0, -1.1647, 0, 0, 1, -0.354851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154313, 0, 1, 0, -1.16663, 0, 0, 1, -0.333215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287786, 0, 1, 0, -1.17169, 0, 0, 1, -0.271214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.382391, 0, 1, 0, -1.17794, 0, 0, 1, -0.177186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.425353, 0, 1, 0, -1.18322, 0, 0, 1, -0.0637886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.410868, 0, 1, 0, -1.18657, 0, 0, 1, 0.0697375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.340893, 0, 1, 0, -1.18746, 0, 0, 1, 0.194711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.224879, 0, 1, 0, -1.18673, 0, 0, 1, 0.288807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0784932, 0, 1, 0, -1.18583, 0, 0, 1, 0.339278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0784933, 0, 1, 0, -1.18583, 0, 0, 1, 0.339278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.224879, 0, 1, 0, -1.18673, 0, 0, 1, 0.288807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.340893, 0, 1, 0, -1.18746, 0, 0, 1, 0.194711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.410868, 0, 1, 0, -1.18657, 0, 0, 1, 0.0697374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.425353, 0, 1, 0, -1.18322, 0, 0, 1, -0.0637887, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.382391, 0, 1, 0, -1.17794, 0, 0, 1, -0.177186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287786, 0, 1, 0, -1.17169, 0, 0, 1, -0.271214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154313, 0, 1, 0, -1.16663, 0, 0, 1, -0.333215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.060904, 0, 1, 0, -1.58858, 0, 0, 1, 0.201079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.060904, 0, 1, 0, -1.58858, 0, 0, 1, 0.201079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0637136, 0, 1, 0, -1.53934, 0, 0, 1, 0.233637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0839025, 0, 1, 0, -1.50967, 0, 0, 1, 0.259224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10238, 0, 1, 0, -1.48054, 0, 0, 1, 0.287338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119491, 0, 1, 0, -1.45184, 0, 0, 1, 0.317471, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135545, 0, 1, 0, -1.42346, 0, 0, 1, 0.349165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150816, 0, 1, 0, -1.39533, 0, 0, 1, 0.382016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165543, 0, 1, 0, -1.36737, 0, 0, 1, 0.415671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179929, 0, 1, 0, -1.33951, 0, 0, 1, 0.44983, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194141, 0, 1, 0, -1.31171, 0, 0, 1, 0.484244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.208313, 0, 1, 0, -1.28392, 0, 0, 1, 0.518718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222542, 0, 1, 0, -1.25611, 0, 0, 1, 0.553108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236889, 0, 1, 0, -1.22827, 0, 0, 1, 0.587323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251382, 0, 1, 0, -1.20038, 0, 0, 1, 0.621324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26601, 0, 1, 0, -1.17244, 0, 0, 1, 0.655124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280731, 0, 1, 0, -1.14448, 0, 0, 1, 0.688787, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295464, 0, 1, 0, -1.11652, 0, 0, 1, 0.722432, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310095, 0, 1, 0, -1.08858, 0, 0, 1, 0.756229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.324474, 0, 1, 0, -1.06073, 0, 0, 1, 0.790398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.338414, 0, 1, 0, -1.03301, 0, 0, 1, 0.825215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0637136, 0, 1, 0, -1.53934, 0, 0, 1, 0.233637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0839025, 0, 1, 0, -1.50967, 0, 0, 1, 0.259224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10238, 0, 1, 0, -1.48054, 0, 0, 1, 0.287338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119491, 0, 1, 0, -1.45184, 0, 0, 1, 0.317471, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135545, 0, 1, 0, -1.42346, 0, 0, 1, 0.349165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150816, 0, 1, 0, -1.39533, 0, 0, 1, 0.382016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165543, 0, 1, 0, -1.36737, 0, 0, 1, 0.415671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179929, 0, 1, 0, -1.33951, 0, 0, 1, 0.44983, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194141, 0, 1, 0, -1.31171, 0, 0, 1, 0.484244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.208313, 0, 1, 0, -1.28392, 0, 0, 1, 0.518718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222542, 0, 1, 0, -1.25611, 0, 0, 1, 0.553108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236889, 0, 1, 0, -1.22827, 0, 0, 1, 0.587323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251382, 0, 1, 0, -1.20038, 0, 0, 1, 0.621324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.26601, 0, 1, 0, -1.17244, 0, 0, 1, 0.655124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280731, 0, 1, 0, -1.14448, 0, 0, 1, 0.688787, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295464, 0, 1, 0, -1.11652, 0, 0, 1, 0.722432, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.310095, 0, 1, 0, -1.08858, 0, 0, 1, 0.756229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.324474, 0, 1, 0, -1.06073, 0, 0, 1, 0.790398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.338414, 0, 1, 0, -1.03301, 0, 0, 1, 0.825215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0275577, 0, 1, 0, -1.74142, 0, 0, 1, 0.0906547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105586, 0, 1, 0, -1.72652, 0, 0, 1, 0.108476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136422, 0, 1, 0, -1.72798, 0, 0, 1, 0.121637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168301, 0, 1, 0, -1.73367, 0, 0, 1, 0.136633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200312, 0, 1, 0, -1.74297, 0, 0, 1, 0.152765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231698, 0, 1, 0, -1.75531, 0, 0, 1, 0.169435, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261853, 0, 1, 0, -1.77017, 0, 0, 1, 0.186148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290323, 0, 1, 0, -1.78708, 0, 0, 1, 0.202503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316807, 0, 1, 0, -1.80559, 0, 0, 1, 0.218204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.341153, 0, 1, 0, -1.82533, 0, 0, 1, 0.233052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.363365, 0, 1, 0, -1.84595, 0, 0, 1, 0.246949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.383597, 0, 1, 0, -1.86717, 0, 0, 1, 0.259896, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.402155, 0, 1, 0, -1.88873, 0, 0, 1, 0.271993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.419496, 0, 1, 0, -1.91043, 0, 0, 1, 0.283442, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.436232, 0, 1, 0, -1.93212, 0, 0, 1, 0.294544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.453123, 0, 1, 0, -1.95368, 0, 0, 1, 0.305698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.471085, 0, 1, 0, -1.97506, 0, 0, 1, 0.317404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.491184, 0, 1, 0, -1.99624, 0, 0, 1, 0.330264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.514638, 0, 1, 0, -2.01723, 0, 0, 1, 0.344975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0275577, 0, 1, 0, -1.74142, 0, 0, 1, 0.0906547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105586, 0, 1, 0, -1.72652, 0, 0, 1, 0.108476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136422, 0, 1, 0, -1.72798, 0, 0, 1, 0.121637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168301, 0, 1, 0, -1.73367, 0, 0, 1, 0.136633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200312, 0, 1, 0, -1.74297, 0, 0, 1, 0.152765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231698, 0, 1, 0, -1.75531, 0, 0, 1, 0.169435, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261853, 0, 1, 0, -1.77017, 0, 0, 1, 0.186148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.290323, 0, 1, 0, -1.78708, 0, 0, 1, 0.202503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.316807, 0, 1, 0, -1.80559, 0, 0, 1, 0.218204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.341153, 0, 1, 0, -1.82533, 0, 0, 1, 0.233052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.363365, 0, 1, 0, -1.84595, 0, 0, 1, 0.246949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.383597, 0, 1, 0, -1.86717, 0, 0, 1, 0.259896, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.402155, 0, 1, 0, -1.88873, 0, 0, 1, 0.271993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.419496, 0, 1, 0, -1.91043, 0, 0, 1, 0.283442, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.436232, 0, 1, 0, -1.93212, 0, 0, 1, 0.294544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.453123, 0, 1, 0, -1.95368, 0, 0, 1, 0.305698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.471085, 0, 1, 0, -1.97506, 0, 0, 1, 0.317404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.491184, 0, 1, 0, -1.99624, 0, 0, 1, 0.330264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.514638, 0, 1, 0, -2.01723, 0, 0, 1, 0.344975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253488, 0, 1, 0, -1.82948, 0, 0, 1, 0.049, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.253488, 0, 1, 0, -1.82948, 0, 0, 1, 0.0490018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197729, 0, 1, 0, -0.336573, 0, 0, 1, 0.0643482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126234, 0, 1, 0, -0.262278, 0, 0, 1, -0.0911939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.263945, 0, 1, 0, -0.261796, 0, 0, 1, -0.090385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197729, 0, 1, 0, -0.336573, 0, 0, 1, 0.0643482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.263946, 0, 1, 0, -0.261796, 0, 0, 1, -0.090385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126234, 0, 1, 0, -0.262278, 0, 0, 1, -0.0911939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126625, 0, 1, 0, -2.37867, 0, 0, 1, 0.1194, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0995461, 0, 1, 0, -2.38346, 0, 0, 1, 0.114479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126625, 0, 1, 0, -2.37867, 0, 0, 1, 0.1194, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0995461, 0, 1, 0, -2.38346, 0, 0, 1, 0.114479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.2495, 0, 0, 1, 0.0351075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.2495, 0, 0, 1, 0.104628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.2495, 0, 0, 1, 0.174148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.2495, 0, 0, 1, 0.243669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.2495, 0, 0, 1, 0.313189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.2495, 0, 0, 1, 0.382709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.64012, 0, 1, 0, -1.63174, 0, 0, 1, 0.0240083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.640457, 0, 1, 0, -1.63016, 0, 0, 1, 0.061734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.654119, 0, 1, 0, -1.544, 0, 0, 1, 0.0459536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.653856, 0, 1, 0, -1.59217, 0, 0, 1, 0.0459536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.654422, 0, 1, 0, -1.57062, 0, 0, 1, 0.0638955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.654422, 0, 1, 0, -1.57062, 0, 0, 1, 0.0280741, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.64012, 0, 1, 0, -1.63174, 0, 0, 1, 0.0240083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.640457, 0, 1, 0, -1.63016, 0, 0, 1, 0.061734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.654119, 0, 1, 0, -1.544, 0, 0, 1, 0.0459536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.653856, 0, 1, 0, -1.59217, 0, 0, 1, 0.0459536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.654422, 0, 1, 0, -1.57062, 0, 0, 1, 0.0638955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.654422, 0, 1, 0, -1.57062, 0, 0, 1, 0.0280741, 0, 0, 0, 1)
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
                            position: Qt.vector3d(0, 0.0324657, 0.0773564)
                            Node {
                                id: joint_017
                                objectName: "joint_017"
                                position: Qt.vector3d(0.132068, -0.08061, -0.00439231)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.033425, -0.591927, 0.0285857)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.03285, -0.601521, -0.0255196)
                                            Node {
                                                id: joint_021
                                                objectName: "joint_021"
                                                position: Qt.vector3d(-0.0014908, -0.166718, 0.181505)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.03285, -0.601521, -0.0255196)
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_l
                                    objectName: "thigh_l"
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.033425, -0.591927, 0.0285857)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.03285, -0.601521, -0.0255196)
                                            Node {
                                                id: joint_215
                                                objectName: "joint_215"
                                                position: Qt.vector3d(-0.000880361, -0.142102, 0.114416)
                                            }
                                            Node {
                                                id: joint_220
                                                objectName: "joint_220"
                                                position: Qt.vector3d(0.0091893, -0.0405071, -0.0912839)
                                            }
                                            Node {
                                                id: joint_221
                                                objectName: "joint_221"
                                                position: Qt.vector3d(0.00135536, -0.0405071, -0.0912839)
                                            }
                                        }
                                        Node {
                                            id: joint_218
                                            objectName: "joint_218"
                                            position: Qt.vector3d(0.0405, -0.183232, -0.0371839)
                                        }
                                        Node {
                                            id: joint_222
                                            objectName: "joint_222"
                                            position: Qt.vector3d(0.101, -0.446277, 0.0339911)
                                            Node {
                                                id: joint_499
                                                objectName: "joint_499"
                                                position: Qt.vector3d(-0.00254735, -0.0855378, 0.0140867)
                                            }
                                        }
                                        Node {
                                            id: joint_223
                                            objectName: "joint_223"
                                            position: Qt.vector3d(-0.0421661, -0.447748, 0.0356089)
                                            Node {
                                                id: joint_498
                                                objectName: "joint_498"
                                                position: Qt.vector3d(0.00290759, -0.0835846, 0.0132778)
                                            }
                                        }
                                        Node {
                                            id: joint_224
                                            objectName: "joint_224"
                                            position: Qt.vector3d(0.0300393, -0.402355, -0.119029)
                                            Node {
                                                id: joint_497
                                                objectName: "joint_497"
                                                position: Qt.vector3d(0.00219728, -0.0546826, 0.0123732)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0331019, -0.590868, 0.0268607)
                                    }
                                    Node {
                                        id: joint_219
                                        objectName: "joint_219"
                                        position: Qt.vector3d(0.0260321, -0.374705, 0.0383536)
                                    }
                                }
                            }
                            Node {
                                id: joint_022
                                objectName: "joint_022"
                                position: Qt.vector3d(-0.132068, -0.08061, -0.00439231)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.033425, -0.591927, 0.0285857)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.03285, -0.601521, -0.0255196)
                                            Node {
                                                id: joint_026
                                                objectName: "joint_026"
                                                position: Qt.vector3d(0.0014908, -0.166718, 0.181505)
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
                                        position: Qt.vector3d(-0.033425, -0.591927, 0.0285857)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.03285, -0.601521, -0.0255196)
                                            Node {
                                                id: joint_202
                                                objectName: "joint_202"
                                                position: Qt.vector3d(0.000880361, -0.142102, 0.114416)
                                            }
                                            Node {
                                                id: joint_207
                                                objectName: "joint_207"
                                                position: Qt.vector3d(-0.0091893, -0.0405071, -0.0912839)
                                            }
                                            Node {
                                                id: joint_208
                                                objectName: "joint_208"
                                                position: Qt.vector3d(-0.00135536, -0.0405071, -0.0912839)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.03285, -0.601521, -0.0255196)
                                        }
                                        Node {
                                            id: joint_205
                                            objectName: "joint_205"
                                            position: Qt.vector3d(-0.0405, -0.183232, -0.0371821)
                                        }
                                        Node {
                                            id: joint_209
                                            objectName: "joint_209"
                                            position: Qt.vector3d(0.0421661, -0.447748, 0.0356089)
                                            Node {
                                                id: joint_502
                                                objectName: "joint_502"
                                                position: Qt.vector3d(-0.00290759, -0.0835846, 0.0132778)
                                            }
                                        }
                                        Node {
                                            id: joint_210
                                            objectName: "joint_210"
                                            position: Qt.vector3d(-0.101, -0.446277, 0.0339911)
                                            Node {
                                                id: joint_501
                                                objectName: "joint_501"
                                                position: Qt.vector3d(0.0025473, -0.0855378, 0.0140867)
                                            }
                                        }
                                        Node {
                                            id: joint_211
                                            objectName: "joint_211"
                                            position: Qt.vector3d(-0.0300393, -0.402355, -0.119029)
                                            Node {
                                                id: joint_500
                                                objectName: "joint_500"
                                                position: Qt.vector3d(-0.00219732, -0.0546826, 0.0123732)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0331019, -0.590868, 0.0268607)
                                    }
                                    Node {
                                        id: joint_206
                                        objectName: "joint_206"
                                        position: Qt.vector3d(-0.0260286, -0.374705, 0.0383536)
                                    }
                                }
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(0.116788, -0.0385689, -0.109753)
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(0.127723, -0.139964, -0.113605)
                            }
                            Node {
                                id: joint_029
                                objectName: "joint_029"
                                position: Qt.vector3d(-0.116784, -0.0385689, -0.109753)
                            }
                            Node {
                                id: joint_030
                                objectName: "joint_030"
                                position: Qt.vector3d(-0.127732, -0.139964, -0.113605)
                            }
                            Node {
                                id: joint_031
                                objectName: "joint_031"
                                position: Qt.vector3d(0, 0.130375, -0.173299)
                                Node {
                                    id: joint_032
                                    objectName: "joint_032"
                                    position: Qt.vector3d(0.00698929, 0.000470025, -0.00379114)
                                    Node {
                                        id: joint_418
                                        objectName: "joint_418"
                                        position: Qt.vector3d(-0.0678933, -0.00841277, -0.0421026)
                                    }
                                }
                                Node {
                                    id: joint_033
                                    objectName: "joint_033"
                                    position: Qt.vector3d(-0.00698929, 0.000470025, -0.00379114)
                                    Node {
                                        id: joint_417
                                        objectName: "joint_417"
                                        position: Qt.vector3d(0.0678933, -0.00841277, -0.0421026)
                                    }
                                }
                                Node {
                                    id: joint_419
                                    objectName: "joint_419"
                                    position: Qt.vector3d(0.0637136, -0.0571872, -0.0784514)
                                    Node {
                                        id: joint_420
                                        objectName: "joint_420"
                                        position: Qt.vector3d(0.0201888, -0.0296615, -0.0255869)
                                        Node {
                                            id: joint_421
                                            objectName: "joint_421"
                                            position: Qt.vector3d(0.0184776, -0.0291294, -0.0281145)
                                            Node {
                                                id: joint_422
                                                objectName: "joint_422"
                                                position: Qt.vector3d(0.0171112, -0.0287045, -0.0301328)
                                                Node {
                                                    id: joint_423
                                                    objectName: "joint_423"
                                                    position: Qt.vector3d(0.0160541, -0.0283758, -0.0316941)
                                                    Node {
                                                        id: joint_424
                                                        objectName: "joint_424"
                                                        position: Qt.vector3d(0.015271, -0.0281322, -0.0328507)
                                                        Node {
                                                            id: joint_425
                                                            objectName: "joint_425"
                                                            position: Qt.vector3d(0.0147267, -0.0279631, -0.0336548)
                                                            Node {
                                                                id: joint_426
                                                                objectName: "joint_426"
                                                                position: Qt.vector3d(0.0143856, -0.0278568, -0.0341586)
                                                                Node {
                                                                    id: joint_427
                                                                    objectName: "joint_427"
                                                                    position: Qt.vector3d(0.0142125, -0.0278031, -0.0344143)
                                                                    Node {
                                                                        id: joint_428
                                                                        objectName: "joint_428"
                                                                        position: Qt.vector3d(0.014172, -0.0277905, -0.0344742)
                                                                        Node {
                                                                            id: joint_429
                                                                            objectName: "joint_429"
                                                                            position: Qt.vector3d(0.0142287, -0.0278083, -0.0343904)
                                                                            Node {
                                                                                id: joint_430
                                                                                objectName: "joint_430"
                                                                                position: Qt.vector3d(0.0143473, -0.0278448, -0.0342151)
                                                                                Node {
                                                                                    id: joint_431
                                                                                    objectName: "joint_431"
                                                                                    position: Qt.vector3d(0.0144924, -0.0278901, -0.0340008)
                                                                                    Node {
                                                                                        id: joint_432
                                                                                        objectName: "joint_432"
                                                                                        position: Qt.vector3d(0.0146287, -0.0279326, -0.0337996)
                                                                                        Node {
                                                                                            id: joint_433
                                                                                            objectName: "joint_433"
                                                                                            position: Qt.vector3d(0.0147208, -0.0279612, -0.0336635)
                                                                                            Node {
                                                                                                id: joint_434
                                                                                                objectName: "joint_434"
                                                                                                position: Qt.vector3d(0.0147333, -0.027965, -0.033645)
                                                                                                Node {
                                                                                                    id: joint_435
                                                                                                    objectName: "joint_435"
                                                                                                    position: Qt.vector3d(0.0146309, -0.0279333, -0.0337964)
                                                                                                    Node {
                                                                                                        id: joint_436
                                                                                                        objectName: "joint_436"
                                                                                                        position: Qt.vector3d(0.0143782, -0.0278545, -0.0341695)
                                                                                                        Node {
                                                                                                            id: joint_437
                                                                                                            objectName: "joint_437"
                                                                                                            position: Qt.vector3d(0.01394, -0.0277184, -0.034817)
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
                                    id: joint_438
                                    objectName: "joint_438"
                                    position: Qt.vector3d(-0.0637136, -0.0571872, -0.0784514)
                                    Node {
                                        id: joint_439
                                        objectName: "joint_439"
                                        position: Qt.vector3d(-0.0201888, -0.0296615, -0.0255869)
                                        Node {
                                            id: joint_440
                                            objectName: "joint_440"
                                            position: Qt.vector3d(-0.0184776, -0.0291294, -0.0281145)
                                            Node {
                                                id: joint_441
                                                objectName: "joint_441"
                                                position: Qt.vector3d(-0.0171112, -0.0287045, -0.0301328)
                                                Node {
                                                    id: joint_442
                                                    objectName: "joint_442"
                                                    position: Qt.vector3d(-0.0160541, -0.0283758, -0.0316941)
                                                    Node {
                                                        id: joint_443
                                                        objectName: "joint_443"
                                                        position: Qt.vector3d(-0.015271, -0.0281322, -0.0328507)
                                                        Node {
                                                            id: joint_444
                                                            objectName: "joint_444"
                                                            position: Qt.vector3d(-0.0147267, -0.0279631, -0.0336548)
                                                            Node {
                                                                id: joint_445
                                                                objectName: "joint_445"
                                                                position: Qt.vector3d(-0.0143856, -0.0278568, -0.0341586)
                                                                Node {
                                                                    id: joint_446
                                                                    objectName: "joint_446"
                                                                    position: Qt.vector3d(-0.0142125, -0.0278031, -0.0344143)
                                                                    Node {
                                                                        id: joint_447
                                                                        objectName: "joint_447"
                                                                        position: Qt.vector3d(-0.014172, -0.0277905, -0.0344742)
                                                                        Node {
                                                                            id: joint_448
                                                                            objectName: "joint_448"
                                                                            position: Qt.vector3d(-0.0142287, -0.0278083, -0.0343904)
                                                                            Node {
                                                                                id: joint_449
                                                                                objectName: "joint_449"
                                                                                position: Qt.vector3d(-0.0143473, -0.0278448, -0.0342151)
                                                                                Node {
                                                                                    id: joint_450
                                                                                    objectName: "joint_450"
                                                                                    position: Qt.vector3d(-0.0144924, -0.0278901, -0.0340008)
                                                                                    Node {
                                                                                        id: joint_451
                                                                                        objectName: "joint_451"
                                                                                        position: Qt.vector3d(-0.0146287, -0.0279326, -0.0337996)
                                                                                        Node {
                                                                                            id: joint_452
                                                                                            objectName: "joint_452"
                                                                                            position: Qt.vector3d(-0.0147208, -0.0279612, -0.0336635)
                                                                                            Node {
                                                                                                id: joint_453
                                                                                                objectName: "joint_453"
                                                                                                position: Qt.vector3d(-0.0147333, -0.027965, -0.033645)
                                                                                                Node {
                                                                                                    id: joint_454
                                                                                                    objectName: "joint_454"
                                                                                                    position: Qt.vector3d(-0.0146309, -0.0279333, -0.0337964)
                                                                                                    Node {
                                                                                                        id: joint_455
                                                                                                        objectName: "joint_455"
                                                                                                        position: Qt.vector3d(-0.0143782, -0.0278545, -0.0341695)
                                                                                                        Node {
                                                                                                            id: joint_456
                                                                                                            objectName: "joint_456"
                                                                                                            position: Qt.vector3d(-0.01394, -0.0277184, -0.034817)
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
                                id: joint_034
                                objectName: "joint_034"
                                position: Qt.vector3d(-0.0973321, 0.155588, -0.128064)
                            }
                            Node {
                                id: joint_035
                                objectName: "joint_035"
                                position: Qt.vector3d(0.0973321, 0.155588, -0.128064)
                            }
                            Node {
                                id: joint_264
                                objectName: "joint_264"
                                position: Qt.vector3d(6.81422e-09, 0.0462716, 0.203258)
                                Node {
                                    id: joint_281
                                    objectName: "joint_281"
                                    position: Qt.vector3d(0, -0.0434651, 0.0166848)
                                    Node {
                                        id: joint_298
                                        objectName: "joint_298"
                                        position: Qt.vector3d(0, -0.0434655, 0.0166848)
                                        Node {
                                            id: joint_315
                                            objectName: "joint_315"
                                            position: Qt.vector3d(0, -0.0434655, 0.0166848)
                                            Node {
                                                id: joint_332
                                                objectName: "joint_332"
                                                position: Qt.vector3d(0, -0.0434656, 0.0166848)
                                                Node {
                                                    id: joint_349
                                                    objectName: "joint_349"
                                                    position: Qt.vector3d(0, -0.0434653, 0.0166848)
                                                    Node {
                                                        id: joint_366
                                                        objectName: "joint_366"
                                                        position: Qt.vector3d(0, -0.0434655, 0.0166848)
                                                        Node {
                                                            id: joint_383
                                                            objectName: "joint_383"
                                                            position: Qt.vector3d(0, -0.0434652, 0.0166848)
                                                            Node {
                                                                id: joint_400
                                                                objectName: "joint_400"
                                                                position: Qt.vector3d(0, -0.0434653, 0.0166848)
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
                                id: joint_265
                                objectName: "joint_265"
                                position: Qt.vector3d(0.0932295, 0.0466825, 0.190618)
                                Node {
                                    id: joint_282
                                    objectName: "joint_282"
                                    position: Qt.vector3d(0.00763549, -0.0432762, 0.0155596)
                                    Node {
                                        id: joint_299
                                        objectName: "joint_299"
                                        position: Qt.vector3d(0.00763549, -0.0432757, 0.0155599)
                                        Node {
                                            id: joint_316
                                            objectName: "joint_316"
                                            position: Qt.vector3d(0.00763548, -0.043275, 0.0155601)
                                            Node {
                                                id: joint_333
                                                objectName: "joint_333"
                                                position: Qt.vector3d(0.00763547, -0.0432745, 0.0155603)
                                                Node {
                                                    id: joint_350
                                                    objectName: "joint_350"
                                                    position: Qt.vector3d(0.00763547, -0.0432739, 0.0155605)
                                                    Node {
                                                        id: joint_367
                                                        objectName: "joint_367"
                                                        position: Qt.vector3d(0.00763547, -0.0432737, 0.0155607)
                                                        Node {
                                                            id: joint_384
                                                            objectName: "joint_384"
                                                            position: Qt.vector3d(0.00763549, -0.0432732, 0.0155608)
                                                            Node {
                                                                id: joint_401
                                                                objectName: "joint_401"
                                                                position: Qt.vector3d(0.00763549, -0.0432731, 0.0155609)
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
                                position: Qt.vector3d(0.173868, 0.0477269, 0.154405)
                                Node {
                                    id: joint_283
                                    objectName: "joint_283"
                                    position: Qt.vector3d(0.0142398, -0.0427795, 0.0123345)
                                    Node {
                                        id: joint_300
                                        objectName: "joint_300"
                                        position: Qt.vector3d(0.0142398, -0.0427765, 0.0123355)
                                        Node {
                                            id: joint_317
                                            objectName: "joint_317"
                                            position: Qt.vector3d(0.0142398, -0.0427746, 0.0123363)
                                            Node {
                                                id: joint_334
                                                objectName: "joint_334"
                                                position: Qt.vector3d(0.0142397, -0.0427731, 0.012337)
                                                Node {
                                                    id: joint_351
                                                    objectName: "joint_351"
                                                    position: Qt.vector3d(0.0142397, -0.0427715, 0.0123376)
                                                    Node {
                                                        id: joint_368
                                                        objectName: "joint_368"
                                                        position: Qt.vector3d(0.0142397, -0.0427707, 0.012338)
                                                        Node {
                                                            id: joint_385
                                                            objectName: "joint_385"
                                                            position: Qt.vector3d(0.0142398, -0.0427697, 0.0123384)
                                                            Node {
                                                                id: joint_402
                                                                objectName: "joint_402"
                                                                position: Qt.vector3d(0.0142398, -0.042769, 0.0123388)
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
                                id: joint_267
                                objectName: "joint_267"
                                position: Qt.vector3d(0.231024, 0.0489364, 0.0995061)
                                Node {
                                    id: joint_284
                                    objectName: "joint_284"
                                    position: Qt.vector3d(0.0189209, -0.0421508, 0.00744257)
                                    Node {
                                        id: joint_301
                                        objectName: "joint_301"
                                        position: Qt.vector3d(0.0189209, -0.0421472, 0.00744384)
                                        Node {
                                            id: joint_318
                                            objectName: "joint_318"
                                            position: Qt.vector3d(0.0189209, -0.0421445, 0.00744488)
                                            Node {
                                                id: joint_335
                                                objectName: "joint_335"
                                                position: Qt.vector3d(0.0189209, -0.0421425, 0.00744578)
                                                Node {
                                                    id: joint_352
                                                    objectName: "joint_352"
                                                    position: Qt.vector3d(0.0189208, -0.042141, 0.00744648)
                                                    Node {
                                                        id: joint_369
                                                        objectName: "joint_369"
                                                        position: Qt.vector3d(0.0189209, -0.0421395, 0.00744706)
                                                        Node {
                                                            id: joint_386
                                                            objectName: "joint_386"
                                                            position: Qt.vector3d(0.0189209, -0.0421384, 0.00744753)
                                                            Node {
                                                                id: joint_403
                                                                objectName: "joint_403"
                                                                position: Qt.vector3d(0.0189209, -0.0421373, 0.00744798)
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
                                id: joint_268
                                objectName: "joint_268"
                                position: Qt.vector3d(0.25698, 0.0497953, 0.0333354)
                                Node {
                                    id: joint_285
                                    objectName: "joint_285"
                                    position: Qt.vector3d(0.0210467, -0.041593, 0.00154137)
                                    Node {
                                        id: joint_302
                                        objectName: "joint_302"
                                        position: Qt.vector3d(0.0210466, -0.0415916, 0.00154178)
                                        Node {
                                            id: joint_319
                                            objectName: "joint_319"
                                            position: Qt.vector3d(0.0210466, -0.0415907, 0.00154212)
                                            Node {
                                                id: joint_336
                                                objectName: "joint_336"
                                                position: Qt.vector3d(0.0210466, -0.0415901, 0.00154241)
                                                Node {
                                                    id: joint_353
                                                    objectName: "joint_353"
                                                    position: Qt.vector3d(0.0210466, -0.0415895, 0.00154266)
                                                    Node {
                                                        id: joint_370
                                                        objectName: "joint_370"
                                                        position: Qt.vector3d(0.0210466, -0.0415892, 0.00154287)
                                                        Node {
                                                            id: joint_387
                                                            objectName: "joint_387"
                                                            position: Qt.vector3d(0.0210466, -0.0415888, 0.00154305)
                                                            Node {
                                                                id: joint_404
                                                                objectName: "joint_404"
                                                                position: Qt.vector3d(0.0210466, -0.0415882, 0.00154323)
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
                                id: joint_269
                                objectName: "joint_269"
                                position: Qt.vector3d(0.248229, 0.0500216, -0.0400545)
                                Node {
                                    id: joint_286
                                    objectName: "joint_286"
                                    position: Qt.vector3d(0.0203299, -0.0412066, -0.00597717)
                                    Node {
                                        id: joint_303
                                        objectName: "joint_303"
                                        position: Qt.vector3d(0.0203299, -0.0412039, -0.00597614)
                                        Node {
                                            id: joint_320
                                            objectName: "joint_320"
                                            position: Qt.vector3d(0.0203299, -0.0412017, -0.00597529)
                                            Node {
                                                id: joint_337
                                                objectName: "joint_337"
                                                position: Qt.vector3d(0.0203299, -0.0412001, -0.0059746)
                                                Node {
                                                    id: joint_354
                                                    objectName: "joint_354"
                                                    position: Qt.vector3d(0.0203299, -0.0411987, -0.00597403)
                                                    Node {
                                                        id: joint_371
                                                        objectName: "joint_371"
                                                        position: Qt.vector3d(0.0203298, -0.0411978, -0.00597356)
                                                        Node {
                                                            id: joint_388
                                                            objectName: "joint_388"
                                                            position: Qt.vector3d(0.0203299, -0.0411968, -0.00597317)
                                                            Node {
                                                                id: joint_405
                                                                objectName: "joint_405"
                                                                position: Qt.vector3d(0.0203299, -0.041196, -0.0059728)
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
                                id: joint_270
                                objectName: "joint_270"
                                position: Qt.vector3d(0.205953, 0.0496345, -0.107515)
                                Node {
                                    id: joint_287
                                    objectName: "joint_287"
                                    position: Qt.vector3d(0.0168675, -0.0410478, -0.0131668)
                                    Node {
                                        id: joint_304
                                        objectName: "joint_304"
                                        position: Qt.vector3d(0.0168675, -0.0410444, -0.0131655)
                                        Node {
                                            id: joint_321
                                            objectName: "joint_321"
                                            position: Qt.vector3d(0.0168675, -0.0410415, -0.0131645)
                                            Node {
                                                id: joint_338
                                                objectName: "joint_338"
                                                position: Qt.vector3d(0.0168675, -0.0410397, -0.0131637)
                                                Node {
                                                    id: joint_355
                                                    objectName: "joint_355"
                                                    position: Qt.vector3d(0.0168675, -0.0410382, -0.013163)
                                                    Node {
                                                        id: joint_372
                                                        objectName: "joint_372"
                                                        position: Qt.vector3d(0.0168675, -0.041037, -0.0131624)
                                                        Node {
                                                            id: joint_389
                                                            objectName: "joint_389"
                                                            position: Qt.vector3d(0.0168675, -0.0410358, -0.013162)
                                                            Node {
                                                                id: joint_406
                                                                objectName: "joint_406"
                                                                position: Qt.vector3d(0.0168675, -0.0410346, -0.0131616)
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
                                id: joint_271
                                objectName: "joint_271"
                                position: Qt.vector3d(0.135862, 0.0489694, -0.158288)
                                Node {
                                    id: joint_288
                                    objectName: "joint_288"
                                    position: Qt.vector3d(0.0111271, -0.0410531, -0.0185809)
                                    Node {
                                        id: joint_305
                                        objectName: "joint_305"
                                        position: Qt.vector3d(0.0111271, -0.0410512, -0.0185801)
                                        Node {
                                            id: joint_322
                                            objectName: "joint_322"
                                            position: Qt.vector3d(0.0111271, -0.0410494, -0.0185796)
                                            Node {
                                                id: joint_339
                                                objectName: "joint_339"
                                                position: Qt.vector3d(0.011127, -0.0410486, -0.0185792)
                                                Node {
                                                    id: joint_356
                                                    objectName: "joint_356"
                                                    position: Qt.vector3d(0.0111271, -0.0410478, -0.0185788)
                                                    Node {
                                                        id: joint_373
                                                        objectName: "joint_373"
                                                        position: Qt.vector3d(0.0111271, -0.0410471, -0.0185785)
                                                        Node {
                                                            id: joint_390
                                                            objectName: "joint_390"
                                                            position: Qt.vector3d(0.0111271, -0.0410466, -0.0185783)
                                                            Node {
                                                                id: joint_407
                                                                objectName: "joint_407"
                                                                position: Qt.vector3d(0.0111271, -0.041046, -0.018578)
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
                                id: joint_272
                                objectName: "joint_272"
                                position: Qt.vector3d(0.0474222, 0.0484802, -0.185513)
                                Node {
                                    id: joint_289
                                    objectName: "joint_289"
                                    position: Qt.vector3d(0.00388388, -0.0410997, -0.021485)
                                    Node {
                                        id: joint_306
                                        objectName: "joint_306"
                                        position: Qt.vector3d(0.00388387, -0.0410995, -0.0214849)
                                        Node {
                                            id: joint_323
                                            objectName: "joint_323"
                                            position: Qt.vector3d(0.00388386, -0.0410994, -0.0214848)
                                            Node {
                                                id: joint_340
                                                objectName: "joint_340"
                                                position: Qt.vector3d(0.00388387, -0.0410993, -0.0214847)
                                                Node {
                                                    id: joint_357
                                                    objectName: "joint_357"
                                                    position: Qt.vector3d(0.00388387, -0.041099, -0.0214847)
                                                    Node {
                                                        id: joint_374
                                                        objectName: "joint_374"
                                                        position: Qt.vector3d(0.00388387, -0.041099, -0.0214847)
                                                        Node {
                                                            id: joint_391
                                                            objectName: "joint_391"
                                                            position: Qt.vector3d(0.00388388, -0.041099, -0.0214847)
                                                            Node {
                                                                id: joint_408
                                                                objectName: "joint_408"
                                                                position: Qt.vector3d(0.00388388, -0.0410989, -0.0214847)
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
                                id: joint_273
                                objectName: "joint_273"
                                position: Qt.vector3d(-0.0474223, 0.0484802, -0.185513)
                                Node {
                                    id: joint_290
                                    objectName: "joint_290"
                                    position: Qt.vector3d(-0.00388387, -0.0410997, -0.021485)
                                    Node {
                                        id: joint_307
                                        objectName: "joint_307"
                                        position: Qt.vector3d(-0.00388387, -0.0410995, -0.0214849)
                                        Node {
                                            id: joint_324
                                            objectName: "joint_324"
                                            position: Qt.vector3d(-0.00388387, -0.0410994, -0.0214848)
                                            Node {
                                                id: joint_341
                                                objectName: "joint_341"
                                                position: Qt.vector3d(-0.00388388, -0.0410993, -0.0214848)
                                                Node {
                                                    id: joint_358
                                                    objectName: "joint_358"
                                                    position: Qt.vector3d(-0.00388388, -0.041099, -0.0214847)
                                                    Node {
                                                        id: joint_375
                                                        objectName: "joint_375"
                                                        position: Qt.vector3d(-0.00388388, -0.041099, -0.0214847)
                                                        Node {
                                                            id: joint_392
                                                            objectName: "joint_392"
                                                            position: Qt.vector3d(-0.00388388, -0.041099, -0.0214847)
                                                            Node {
                                                                id: joint_409
                                                                objectName: "joint_409"
                                                                position: Qt.vector3d(-0.00388388, -0.0410989, -0.0214847)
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
                                id: joint_274
                                objectName: "joint_274"
                                position: Qt.vector3d(-0.135862, 0.0489694, -0.158288)
                                Node {
                                    id: joint_291
                                    objectName: "joint_291"
                                    position: Qt.vector3d(-0.0111271, -0.0410531, -0.0185808)
                                    Node {
                                        id: joint_308
                                        objectName: "joint_308"
                                        position: Qt.vector3d(-0.0111271, -0.0410512, -0.0185801)
                                        Node {
                                            id: joint_325
                                            objectName: "joint_325"
                                            position: Qt.vector3d(-0.0111271, -0.0410494, -0.0185796)
                                            Node {
                                                id: joint_342
                                                objectName: "joint_342"
                                                position: Qt.vector3d(-0.0111271, -0.0410486, -0.0185791)
                                                Node {
                                                    id: joint_359
                                                    objectName: "joint_359"
                                                    position: Qt.vector3d(-0.0111271, -0.0410478, -0.0185788)
                                                    Node {
                                                        id: joint_376
                                                        objectName: "joint_376"
                                                        position: Qt.vector3d(-0.0111271, -0.0410471, -0.0185785)
                                                        Node {
                                                            id: joint_393
                                                            objectName: "joint_393"
                                                            position: Qt.vector3d(-0.0111271, -0.0410466, -0.0185783)
                                                            Node {
                                                                id: joint_410
                                                                objectName: "joint_410"
                                                                position: Qt.vector3d(-0.0111271, -0.041046, -0.0185781)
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
                                id: joint_275
                                objectName: "joint_275"
                                position: Qt.vector3d(-0.205953, 0.0496345, -0.107515)
                                Node {
                                    id: joint_292
                                    objectName: "joint_292"
                                    position: Qt.vector3d(-0.0168675, -0.0410476, -0.0131668)
                                    Node {
                                        id: joint_309
                                        objectName: "joint_309"
                                        position: Qt.vector3d(-0.0168675, -0.0410445, -0.0131655)
                                        Node {
                                            id: joint_326
                                            objectName: "joint_326"
                                            position: Qt.vector3d(-0.0168675, -0.0410416, -0.0131645)
                                            Node {
                                                id: joint_343
                                                objectName: "joint_343"
                                                position: Qt.vector3d(-0.0168675, -0.0410397, -0.0131637)
                                                Node {
                                                    id: joint_360
                                                    objectName: "joint_360"
                                                    position: Qt.vector3d(-0.0168675, -0.0410381, -0.013163)
                                                    Node {
                                                        id: joint_377
                                                        objectName: "joint_377"
                                                        position: Qt.vector3d(-0.0168675, -0.041037, -0.0131624)
                                                        Node {
                                                            id: joint_394
                                                            objectName: "joint_394"
                                                            position: Qt.vector3d(-0.0168676, -0.0410358, -0.0131619)
                                                            Node {
                                                                id: joint_411
                                                                objectName: "joint_411"
                                                                position: Qt.vector3d(-0.0168675, -0.0410346, -0.0131616)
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
                                position: Qt.vector3d(-0.248229, 0.0500216, -0.0400544)
                                Node {
                                    id: joint_293
                                    objectName: "joint_293"
                                    position: Qt.vector3d(-0.0203299, -0.0412066, -0.00597717)
                                    Node {
                                        id: joint_310
                                        objectName: "joint_310"
                                        position: Qt.vector3d(-0.0203299, -0.0412039, -0.00597614)
                                        Node {
                                            id: joint_327
                                            objectName: "joint_327"
                                            position: Qt.vector3d(-0.0203299, -0.0412017, -0.0059753)
                                            Node {
                                                id: joint_344
                                                objectName: "joint_344"
                                                position: Qt.vector3d(-0.0203299, -0.0412001, -0.00597459)
                                                Node {
                                                    id: joint_361
                                                    objectName: "joint_361"
                                                    position: Qt.vector3d(-0.0203298, -0.0411987, -0.00597402)
                                                    Node {
                                                        id: joint_378
                                                        objectName: "joint_378"
                                                        position: Qt.vector3d(-0.0203299, -0.0411978, -0.00597355)
                                                        Node {
                                                            id: joint_395
                                                            objectName: "joint_395"
                                                            position: Qt.vector3d(-0.02033, -0.0411968, -0.00597316)
                                                            Node {
                                                                id: joint_412
                                                                objectName: "joint_412"
                                                                position: Qt.vector3d(-0.0203299, -0.041196, -0.0059728)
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
                                position: Qt.vector3d(-0.25698, 0.0497953, 0.0333355)
                                Node {
                                    id: joint_294
                                    objectName: "joint_294"
                                    position: Qt.vector3d(-0.0210466, -0.041593, 0.00154137)
                                    Node {
                                        id: joint_311
                                        objectName: "joint_311"
                                        position: Qt.vector3d(-0.0210466, -0.0415916, 0.00154176)
                                        Node {
                                            id: joint_328
                                            objectName: "joint_328"
                                            position: Qt.vector3d(-0.0210466, -0.0415907, 0.00154211)
                                            Node {
                                                id: joint_345
                                                objectName: "joint_345"
                                                position: Qt.vector3d(-0.0210466, -0.0415901, 0.00154241)
                                                Node {
                                                    id: joint_362
                                                    objectName: "joint_362"
                                                    position: Qt.vector3d(-0.0210466, -0.0415895, 0.00154267)
                                                    Node {
                                                        id: joint_379
                                                        objectName: "joint_379"
                                                        position: Qt.vector3d(-0.0210466, -0.0415892, 0.00154289)
                                                        Node {
                                                            id: joint_396
                                                            objectName: "joint_396"
                                                            position: Qt.vector3d(-0.0210466, -0.0415888, 0.00154307)
                                                            Node {
                                                                id: joint_413
                                                                objectName: "joint_413"
                                                                position: Qt.vector3d(-0.0210466, -0.0415882, 0.00154323)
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
                                position: Qt.vector3d(-0.231024, 0.0489364, 0.0995061)
                                Node {
                                    id: joint_295
                                    objectName: "joint_295"
                                    position: Qt.vector3d(-0.0189209, -0.0421508, 0.00744257)
                                    Node {
                                        id: joint_312
                                        objectName: "joint_312"
                                        position: Qt.vector3d(-0.0189208, -0.0421472, 0.00744384)
                                        Node {
                                            id: joint_329
                                            objectName: "joint_329"
                                            position: Qt.vector3d(-0.0189208, -0.0421445, 0.00744488)
                                            Node {
                                                id: joint_346
                                                objectName: "joint_346"
                                                position: Qt.vector3d(-0.0189208, -0.0421425, 0.00744576)
                                                Node {
                                                    id: joint_363
                                                    objectName: "joint_363"
                                                    position: Qt.vector3d(-0.0189209, -0.042141, 0.00744648)
                                                    Node {
                                                        id: joint_380
                                                        objectName: "joint_380"
                                                        position: Qt.vector3d(-0.0189209, -0.0421395, 0.00744706)
                                                        Node {
                                                            id: joint_397
                                                            objectName: "joint_397"
                                                            position: Qt.vector3d(-0.0189209, -0.0421384, 0.00744755)
                                                            Node {
                                                                id: joint_414
                                                                objectName: "joint_414"
                                                                position: Qt.vector3d(-0.0189209, -0.0421373, 0.00744798)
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
                                position: Qt.vector3d(-0.173868, 0.0477269, 0.154405)
                                Node {
                                    id: joint_296
                                    objectName: "joint_296"
                                    position: Qt.vector3d(-0.0142398, -0.0427795, 0.0123345)
                                    Node {
                                        id: joint_313
                                        objectName: "joint_313"
                                        position: Qt.vector3d(-0.0142397, -0.0427765, 0.0123355)
                                        Node {
                                            id: joint_330
                                            objectName: "joint_330"
                                            position: Qt.vector3d(-0.0142397, -0.0427746, 0.0123363)
                                            Node {
                                                id: joint_347
                                                objectName: "joint_347"
                                                position: Qt.vector3d(-0.0142397, -0.0427731, 0.012337)
                                                Node {
                                                    id: joint_364
                                                    objectName: "joint_364"
                                                    position: Qt.vector3d(-0.0142398, -0.0427715, 0.0123376)
                                                    Node {
                                                        id: joint_381
                                                        objectName: "joint_381"
                                                        position: Qt.vector3d(-0.0142398, -0.0427707, 0.012338)
                                                        Node {
                                                            id: joint_398
                                                            objectName: "joint_398"
                                                            position: Qt.vector3d(-0.0142398, -0.0427697, 0.0123384)
                                                            Node {
                                                                id: joint_415
                                                                objectName: "joint_415"
                                                                position: Qt.vector3d(-0.0142398, -0.042769, 0.0123388)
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
                                position: Qt.vector3d(-0.0932295, 0.0466825, 0.190618)
                                Node {
                                    id: joint_297
                                    objectName: "joint_297"
                                    position: Qt.vector3d(-0.00763548, -0.0432762, 0.0155596)
                                    Node {
                                        id: joint_314
                                        objectName: "joint_314"
                                        position: Qt.vector3d(-0.00763547, -0.0432757, 0.0155599)
                                        Node {
                                            id: joint_331
                                            objectName: "joint_331"
                                            position: Qt.vector3d(-0.00763547, -0.043275, 0.0155601)
                                            Node {
                                                id: joint_348
                                                objectName: "joint_348"
                                                position: Qt.vector3d(-0.00763549, -0.0432745, 0.0155603)
                                                Node {
                                                    id: joint_365
                                                    objectName: "joint_365"
                                                    position: Qt.vector3d(-0.00763548, -0.0432739, 0.0155605)
                                                    Node {
                                                        id: joint_382
                                                        objectName: "joint_382"
                                                        position: Qt.vector3d(-0.00763549, -0.0432737, 0.0155607)
                                                        Node {
                                                            id: joint_399
                                                            objectName: "joint_399"
                                                            position: Qt.vector3d(-0.0076355, -0.0432732, 0.0155608)
                                                            Node {
                                                                id: joint_416
                                                                objectName: "joint_416"
                                                                position: Qt.vector3d(-0.00763547, -0.0432731, 0.0155609)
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
                            position: Qt.vector3d(0, 0.0454038, 0.0782713)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(0, 0.127501, 0.00671964)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(0, 0.146978, 0.000489288)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(0, 0.251632, -0.0616393)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(0, 0.11121, 0.0106482)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(0, 0.401448, 0.0489879)
                                                Node {
                                                    id: joint_012
                                                    objectName: "joint_012"
                                                    position: Qt.vector3d(-8.5721e-07, -0.000147683, 0.0993647)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0458732, 0.104682, 0.0567204)
                                                Node {
                                                    id: joint_014
                                                    objectName: "joint_014"
                                                    position: Qt.vector3d(0.009, 0.00111416, 0.0585385)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0458732, 0.104686, 0.0567204)
                                                Node {
                                                    id: joint_016
                                                    objectName: "joint_016"
                                                    position: Qt.vector3d(-0.00900178, 0.00111076, 0.0585385)
                                                }
                                            }
                                            Node {
                                                id: joint_076
                                                objectName: "joint_076"
                                                position: Qt.vector3d(0.016825, 0.00846454, 0.127929)
                                            }
                                            Node {
                                                id: joint_077
                                                objectName: "joint_077"
                                                position: Qt.vector3d(-0.016825, 0.00846454, 0.127929)
                                            }
                                            Node {
                                                id: joint_078
                                                objectName: "joint_078"
                                                position: Qt.vector3d(1.78571e-06, 0.00579126, 0.131432)
                                            }
                                            Node {
                                                id: joint_079
                                                objectName: "joint_079"
                                                position: Qt.vector3d(-0.117605, 0.279543, -0.0873875)
                                                Node {
                                                    id: joint_506
                                                    objectName: "joint_506"
                                                    position: Qt.vector3d(0.0180592, -0.012489, -0.00233807)
                                                }
                                            }
                                            Node {
                                                id: joint_080
                                                objectName: "joint_080"
                                                position: Qt.vector3d(-0.108659, 0.28932, -0.0874268)
                                                Node {
                                                    id: joint_505
                                                    objectName: "joint_505"
                                                    position: Qt.vector3d(-0.0179664, -0.0270541, -0.00721988)
                                                }
                                            }
                                            Node {
                                                id: joint_081
                                                objectName: "joint_081"
                                                position: Qt.vector3d(0.117605, 0.279543, -0.0873875)
                                                Node {
                                                    id: joint_504
                                                    objectName: "joint_504"
                                                    position: Qt.vector3d(-0.0180592, -0.012489, -0.00233807)
                                                }
                                            }
                                            Node {
                                                id: joint_082
                                                objectName: "joint_082"
                                                position: Qt.vector3d(0.108659, 0.28932, -0.0874268)
                                                Node {
                                                    id: joint_503
                                                    objectName: "joint_503"
                                                    position: Qt.vector3d(0.0179664, -0.027053, -0.00721988)
                                                }
                                            }
                                            Node {
                                                id: joint_083
                                                objectName: "joint_083"
                                                position: Qt.vector3d(-0.158298, 0.0429107, 0.045675)
                                                Node {
                                                    id: joint_084
                                                    objectName: "joint_084"
                                                    position: Qt.vector3d(0.0496322, -0.0423374, 0.0449161)
                                                    Node {
                                                        id: joint_248
                                                        objectName: "joint_248"
                                                        position: Qt.vector3d(-0.0248161, -0.00731768, -0.022458)
                                                    }
                                                }
                                                Node {
                                                    id: joint_249
                                                    objectName: "joint_249"
                                                    position: Qt.vector3d(-0.0909923, -0.119956, -0.0823461)
                                                }
                                            }
                                            Node {
                                                id: joint_085
                                                objectName: "joint_085"
                                                position: Qt.vector3d(-0.15633, 0.191672, 0.0926143)
                                                Node {
                                                    id: joint_086
                                                    objectName: "joint_086"
                                                    position: Qt.vector3d(0.000535709, -0.0829981, 0.0210946)
                                                    Node {
                                                        id: joint_087
                                                        objectName: "joint_087"
                                                        position: Qt.vector3d(0.037625, -0.0506481, 0.0113)
                                                        Node {
                                                            id: joint_245
                                                            objectName: "joint_245"
                                                            position: Qt.vector3d(-0.0222743, -0.0137847, -0.00565)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_246
                                                        objectName: "joint_246"
                                                        position: Qt.vector3d(-0.0689792, -0.143503, -0.0207167)
                                                    }
                                                }
                                                Node {
                                                    id: joint_247
                                                    objectName: "joint_247"
                                                    position: Qt.vector3d(-0.0014583, -0.308937, -0.0574243)
                                                }
                                            }
                                            Node {
                                                id: joint_088
                                                objectName: "joint_088"
                                                position: Qt.vector3d(-0.0860571, 0.254768, 0.132127)
                                                Node {
                                                    id: joint_089
                                                    objectName: "joint_089"
                                                    position: Qt.vector3d(-0.0141839, -0.0766286, 0.00741071)
                                                    Node {
                                                        id: joint_090
                                                        objectName: "joint_090"
                                                        position: Qt.vector3d(0.0118044, -0.0643539, -0.00480893)
                                                    }
                                                    Node {
                                                        id: joint_234
                                                        objectName: "joint_234"
                                                        position: Qt.vector3d(-0.00590221, -0.032177, 0.00240446)
                                                    }
                                                }
                                                Node {
                                                    id: joint_235
                                                    objectName: "joint_235"
                                                    position: Qt.vector3d(0.0260035, -0.217113, -0.0135863)
                                                }
                                            }
                                            Node {
                                                id: joint_091
                                                objectName: "joint_091"
                                                position: Qt.vector3d(0, 0.310164, 0.115957)
                                                Node {
                                                    id: joint_092
                                                    objectName: "joint_092"
                                                    position: Qt.vector3d(0, -0.064264, 0.0449857)
                                                    Node {
                                                        id: joint_093
                                                        objectName: "joint_093"
                                                        position: Qt.vector3d(-0.0385339, -0.0432715, 0.0123286)
                                                        Node {
                                                            id: joint_094
                                                            objectName: "joint_094"
                                                            position: Qt.vector3d(0.0195125, -0.0670321, -0.00140001)
                                                            Node {
                                                                id: joint_233
                                                                objectName: "joint_233"
                                                                position: Qt.vector3d(-0.0250826, -0.0289053, 0.0133969)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_095
                                                            objectName: "joint_095"
                                                            position: Qt.vector3d(-0.0203875, -0.0384143, -0.0084875)
                                                            Node {
                                                                id: joint_238
                                                                objectName: "joint_238"
                                                                position: Qt.vector3d(-0.00989515, -0.0376279, 0.0115304)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_239
                                                            objectName: "joint_239"
                                                            position: Qt.vector3d(-0.0318334, -0.176391, 0.00228407)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_096
                                                        objectName: "joint_096"
                                                        position: Qt.vector3d(0.0120732, -0.0643231, 0.0133072)
                                                        Node {
                                                            id: joint_097
                                                            objectName: "joint_097"
                                                            position: Qt.vector3d(-0.0125929, -0.0562608, -0.0159554)
                                                            Node {
                                                                id: joint_231
                                                                objectName: "joint_231"
                                                                position: Qt.vector3d(0.016699, -0.0240349, 0.00797768)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_232
                                                            objectName: "joint_232"
                                                            position: Qt.vector3d(0.0230868, -0.159405, 0.0292515)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_098
                                                        objectName: "joint_098"
                                                        position: Qt.vector3d(0.0494089, -0.0643376, 0.000499998)
                                                        Node {
                                                            id: joint_236
                                                            objectName: "joint_236"
                                                            position: Qt.vector3d(0.0147602, -0.0397233, 0.0143984)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_237
                                                        objectName: "joint_237"
                                                        position: Qt.vector3d(0.0396832, -0.323813, -0.0242002)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_099
                                                objectName: "joint_099"
                                                position: Qt.vector3d(0.0860589, 0.254768, 0.132127)
                                                Node {
                                                    id: joint_100
                                                    objectName: "joint_100"
                                                    position: Qt.vector3d(0.0199839, -0.0766286, 0.00741071)
                                                    Node {
                                                        id: joint_101
                                                        objectName: "joint_101"
                                                        position: Qt.vector3d(-0.00559642, -0.068009, -0.00480893)
                                                        Node {
                                                            id: joint_228
                                                            objectName: "joint_228"
                                                            position: Qt.vector3d(0.011225, -0.028006, 0.00240447)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_229
                                                        objectName: "joint_229"
                                                        position: Qt.vector3d(0.0102601, -0.192693, 0.00881636)
                                                    }
                                                }
                                                Node {
                                                    id: joint_230
                                                    objectName: "joint_230"
                                                    position: Qt.vector3d(-0.0544005, -0.285228, -0.0201736)
                                                }
                                            }
                                            Node {
                                                id: joint_102
                                                objectName: "joint_102"
                                                position: Qt.vector3d(0.15633, 0.191672, 0.0926143)
                                                Node {
                                                    id: joint_103
                                                    objectName: "joint_103"
                                                    position: Qt.vector3d(-0.000535709, -0.083, 0.0210946)
                                                    Node {
                                                        id: joint_104
                                                        objectName: "joint_104"
                                                        position: Qt.vector3d(-0.037625, -0.0506462, 0.0112982)
                                                        Node {
                                                            id: joint_242
                                                            objectName: "joint_242"
                                                            position: Qt.vector3d(0.0268729, -0.00943865, -0.00564911)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_243
                                                        objectName: "joint_243"
                                                        position: Qt.vector3d(0.0689792, -0.143498, -0.0207134)
                                                    }
                                                }
                                                Node {
                                                    id: joint_244
                                                    objectName: "joint_244"
                                                    position: Qt.vector3d(0.0014583, -0.308945, -0.0574243)
                                                }
                                            }
                                            Node {
                                                id: joint_105
                                                objectName: "joint_105"
                                                position: Qt.vector3d(0.158298, 0.0429107, 0.045675)
                                                Node {
                                                    id: joint_106
                                                    objectName: "joint_106"
                                                    position: Qt.vector3d(-0.0496304, -0.0423374, 0.0449161)
                                                    Node {
                                                        id: joint_240
                                                        objectName: "joint_240"
                                                        position: Qt.vector3d(0.0284726, -0.00240094, -0.0196065)
                                                    }
                                                }
                                                Node {
                                                    id: joint_241
                                                    objectName: "joint_241"
                                                    position: Qt.vector3d(0.0909891, -0.119955, -0.0823461)
                                                }
                                            }
                                            Node {
                                                id: joint_107
                                                objectName: "joint_107"
                                                position: Qt.vector3d(0.0786054, 0.0791073, -0.120666)
                                                Node {
                                                    id: joint_108
                                                    objectName: "joint_108"
                                                    position: Qt.vector3d(0.0228018, -0.0500206, -0.03265)
                                                    Node {
                                                        id: joint_109
                                                        objectName: "joint_109"
                                                        position: Qt.vector3d(0.0228018, -0.0500204, -0.03265)
                                                        Node {
                                                            id: joint_110
                                                            objectName: "joint_110"
                                                            position: Qt.vector3d(0.00221652, -0.0373692, -0.030282)
                                                            Node {
                                                                id: joint_111
                                                                objectName: "joint_111"
                                                                position: Qt.vector3d(0.0324424, -0.0395684, -0.0469822)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_261
                                                            objectName: "joint_261"
                                                            position: Qt.vector3d(-0.00110826, -0.0186847, 0.015141)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_262
                                                        objectName: "joint_262"
                                                        position: Qt.vector3d(-0.0418033, -0.141724, 0.0598583)
                                                    }
                                                }
                                                Node {
                                                    id: joint_263
                                                    objectName: "joint_263"
                                                    position: Qt.vector3d(-0.0620715, -0.186188, 0.0888806)
                                                }
                                            }
                                            Node {
                                                id: joint_112
                                                objectName: "joint_112"
                                                position: Qt.vector3d(-0.0786054, 0.0791073, -0.120666)
                                                Node {
                                                    id: joint_113
                                                    objectName: "joint_113"
                                                    position: Qt.vector3d(-0.0228018, -0.0500206, -0.03265)
                                                    Node {
                                                        id: joint_114
                                                        objectName: "joint_114"
                                                        position: Qt.vector3d(-0.0228018, -0.0500204, -0.03265)
                                                        Node {
                                                            id: joint_115
                                                            objectName: "joint_115"
                                                            position: Qt.vector3d(-0.00221628, -0.0373692, -0.030282)
                                                            Node {
                                                                id: joint_116
                                                                objectName: "joint_116"
                                                                position: Qt.vector3d(-0.0324426, -0.0395684, -0.0469822)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_258
                                                            objectName: "joint_258"
                                                            position: Qt.vector3d(0.00110814, -0.0186847, 0.015141)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_259
                                                        objectName: "joint_259"
                                                        position: Qt.vector3d(0.0418033, -0.141724, 0.0598583)
                                                    }
                                                }
                                                Node {
                                                    id: joint_260
                                                    objectName: "joint_260"
                                                    position: Qt.vector3d(0.0620715, -0.186188, 0.0888804)
                                                }
                                            }
                                            Node {
                                                id: joint_117
                                                objectName: "joint_117"
                                                position: Qt.vector3d(0.0944268, 0.276177, -0.110961)
                                                Node {
                                                    id: joint_118
                                                    objectName: "joint_118"
                                                    position: Qt.vector3d(0.0139915, 0.0018504, -0.021254)
                                                    Node {
                                                        id: joint_119
                                                        objectName: "joint_119"
                                                        position: Qt.vector3d(0.0139915, 0.00185067, -0.021254)
                                                        Node {
                                                            id: joint_120
                                                            objectName: "joint_120"
                                                            position: Qt.vector3d(0.0139915, 0.0018504, -0.021254)
                                                            Node {
                                                                id: joint_121
                                                                objectName: "joint_121"
                                                                position: Qt.vector3d(0.0139915, 0.0018504, -0.021254)
                                                                Node {
                                                                    id: joint_122
                                                                    objectName: "joint_122"
                                                                    position: Qt.vector3d(0.0145453, 0.00663131, -0.0184118)
                                                                    Node {
                                                                        id: joint_123
                                                                        objectName: "joint_123"
                                                                        position: Qt.vector3d(0.0145453, 0.00663158, -0.0184118)
                                                                        Node {
                                                                            id: joint_124
                                                                            objectName: "joint_124"
                                                                            position: Qt.vector3d(0.00990653, 0.00968088, -0.0223962)
                                                                            Node {
                                                                                id: joint_125
                                                                                objectName: "joint_125"
                                                                                position: Qt.vector3d(0.0099065, 0.00968116, -0.0223962)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_254
                                                                objectName: "joint_254"
                                                                position: Qt.vector3d(-0.00699575, 0.00921331, 0.0179456)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_255
                                                            objectName: "joint_255"
                                                            position: Qt.vector3d(-0.0256511, 0.00562477, 0.0455532)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_256
                                                        objectName: "joint_256"
                                                        position: Qt.vector3d(-0.038088, 0.00792858, 0.0638541)
                                                    }
                                                }
                                                Node {
                                                    id: joint_257
                                                    objectName: "joint_257"
                                                    position: Qt.vector3d(-0.0463793, 0.0114408, 0.07595)
                                                }
                                            }
                                            Node {
                                                id: joint_126
                                                objectName: "joint_126"
                                                position: Qt.vector3d(-0.0944268, 0.276177, -0.110961)
                                                Node {
                                                    id: joint_127
                                                    objectName: "joint_127"
                                                    position: Qt.vector3d(-0.0139911, 0.0018504, -0.021254)
                                                    Node {
                                                        id: joint_128
                                                        objectName: "joint_128"
                                                        position: Qt.vector3d(-0.0139911, 0.00185067, -0.021254)
                                                        Node {
                                                            id: joint_129
                                                            objectName: "joint_129"
                                                            position: Qt.vector3d(-0.0139911, 0.0018504, -0.021254)
                                                            Node {
                                                                id: joint_130
                                                                objectName: "joint_130"
                                                                position: Qt.vector3d(-0.0139911, 0.0018504, -0.021254)
                                                                Node {
                                                                    id: joint_131
                                                                    objectName: "joint_131"
                                                                    position: Qt.vector3d(-0.0145457, 0.00663076, -0.0184118)
                                                                    Node {
                                                                        id: joint_132
                                                                        objectName: "joint_132"
                                                                        position: Qt.vector3d(-0.0145457, 0.00663049, -0.0184118)
                                                                        Node {
                                                                            id: joint_133
                                                                            objectName: "joint_133"
                                                                            position: Qt.vector3d(-0.00990694, 0.00968116, -0.0223962)
                                                                            Node {
                                                                                id: joint_134
                                                                                objectName: "joint_134"
                                                                                position: Qt.vector3d(-0.00990694, 0.00968088, -0.0223962)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_250
                                                                objectName: "joint_250"
                                                                position: Qt.vector3d(0.00699552, 0.00921331, 0.0179456)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_251
                                                            objectName: "joint_251"
                                                            position: Qt.vector3d(0.0256503, 0.00562477, 0.0455532)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_252
                                                        objectName: "joint_252"
                                                        position: Qt.vector3d(0.0380868, 0.00792858, 0.0638541)
                                                    }
                                                }
                                                Node {
                                                    id: joint_253
                                                    objectName: "joint_253"
                                                    position: Qt.vector3d(0.0463778, 0.0114386, 0.0759496)
                                                }
                                            }
                                            Node {
                                                id: joint_135
                                                objectName: "joint_135"
                                                position: Qt.vector3d(-0.04845, 0.0188698, -0.0752286)
                                            }
                                            Node {
                                                id: joint_136
                                                objectName: "joint_136"
                                                position: Qt.vector3d(0.04845, 0.0188698, -0.0752286)
                                            }
                                            Node {
                                                id: joint_137
                                                objectName: "joint_137"
                                                position: Qt.vector3d(-0.000919643, 0.321306, 0.099125)
                                                Node {
                                                    id: joint_138
                                                    objectName: "joint_138"
                                                    position: Qt.vector3d(-0.0339232, -0.0415358, 0.0708696)
                                                    Node {
                                                        id: joint_139
                                                        objectName: "joint_139"
                                                        position: Qt.vector3d(0.00873036, -0.0671447, 0.0356214)
                                                        Node {
                                                            id: joint_225
                                                            objectName: "joint_225"
                                                            position: Qt.vector3d(-0.0209758, -0.0316963, 0.00728238)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_226
                                                        objectName: "joint_226"
                                                        position: Qt.vector3d(-0.0160058, -0.190245, -0.0653058)
                                                    }
                                                }
                                                Node {
                                                    id: joint_227
                                                    objectName: "joint_227"
                                                    position: Qt.vector3d(0.0923464, -0.154607, -0.192923)
                                                }
                                            }
                                            Node {
                                                id: joint_140
                                                objectName: "joint_140"
                                                position: Qt.vector3d(0, 0.0019628, 0.110175)
                                            }
                                            Node {
                                                id: joint_141
                                                objectName: "joint_141"
                                                position: Qt.vector3d(0, 0.0118803, 0.111766)
                                            }
                                            Node {
                                                id: joint_507
                                                objectName: "joint_507"
                                                position: Qt.vector3d(0, 0.133095, -0.010354)
                                                Node {
                                                    id: joint_508
                                                    objectName: "joint_508"
                                                    position: Qt.vector3d(0, 0, -0.0695203)
                                                    Node {
                                                        id: joint_509
                                                        objectName: "joint_509"
                                                        position: Qt.vector3d(0, 0, -0.0695204)
                                                        Node {
                                                            id: joint_510
                                                            objectName: "joint_510"
                                                            position: Qt.vector3d(0, 0, -0.0695204)
                                                            Node {
                                                                id: joint_511
                                                                objectName: "joint_511"
                                                                position: Qt.vector3d(0, -2.72478e-07, -0.0695204)
                                                                Node {
                                                                    id: joint_512
                                                                    objectName: "joint_512"
                                                                    position: Qt.vector3d(0, 2.72478e-07, -0.0695204)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_036
                                        objectName: "joint_036"
                                        position: Qt.vector3d(-0.0176393, 0.22487, -0.0716696)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_038
                                                objectName: "joint_038"
                                                position: Qt.vector3d(-0.120698, -0.0250442, -0.00226607)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_040
                                                        objectName: "joint_040"
                                                        position: Qt.vector3d(-0.171713, -0.128218, 0.000512745)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.114475, -0.0854789, -0.00440024)
                                                            Node {
                                                                id: joint_045
                                                                objectName: "joint_045"
                                                                position: Qt.vector3d(-0.141281, -0.105411, 0.00297643)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.0941876, -0.0702738, 0.00198428)
                                                                    Node {
                                                                        id: joint_050
                                                                        objectName: "joint_050"
                                                                        position: Qt.vector3d(-0.0186074, -0.0519943, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00451653, -0.012007, 0.0214393)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0270764, -0.0364546, 0.0299339)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0284324, -0.0259117, 0.0175796)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.0694041, -0.0434937, 0.0332768)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.041397, -0.0377463, -0.00216765)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0260912, -0.0177946, -0.00172438)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.0729444, -0.0421386, 0.00933214)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0407716, -0.0374139, -0.00117142)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0299042, -0.0196202, -0.000807141)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.0672968, -0.0439633, -0.0114786)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0378289, -0.037331, -0.00279704)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0262971, -0.015918, -0.00117772)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0518227, -0.0490893, -0.0307304)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0278453, -0.0288462, -0.00246172)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0196268, -0.0135456, -0.000849783)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_069
                                                                    objectName: "joint_069"
                                                                    position: Qt.vector3d(-0.07416, -0.00181798, 0.00125212)
                                                                }
                                                                Node {
                                                                    id: joint_070
                                                                    objectName: "joint_070"
                                                                    position: Qt.vector3d(-0.07416, -0.00181798, 0.00955928)
                                                                }
                                                                Node {
                                                                    id: joint_071
                                                                    objectName: "joint_071"
                                                                    position: Qt.vector3d(-0.0561578, 0.00696809, 0.00500392)
                                                                }
                                                                Node {
                                                                    id: joint_072
                                                                    objectName: "joint_072"
                                                                    position: Qt.vector3d(-0.0446689, -0.0733104, 0.00500392)
                                                                }
                                                                Node {
                                                                    id: joint_073
                                                                    objectName: "joint_073"
                                                                    position: Qt.vector3d(-0.0487929, -0.0360515, 0.0407628)
                                                                }
                                                                Node {
                                                                    id: joint_074
                                                                    objectName: "joint_074"
                                                                    position: Qt.vector3d(-0.0487929, -0.0360515, -0.03088)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_046
                                                                objectName: "joint_046"
                                                                position: Qt.vector3d(-0.07535, -0.0562191, 0.00158743)
                                                            }
                                                            Node {
                                                                id: joint_047
                                                                objectName: "joint_047"
                                                                position: Qt.vector3d(-0.122444, -0.0913559, 0.00257957)
                                                            }
                                                            Node {
                                                                id: joint_048
                                                                objectName: "joint_048"
                                                                position: Qt.vector3d(-0.169538, -0.126493, 0.00357171)
                                                            }
                                                            Node {
                                                                id: joint_066
                                                                objectName: "joint_066"
                                                                position: Qt.vector3d(-0.235469, -0.175684, 0.00496071)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_041
                                                        objectName: "joint_041"
                                                        position: Qt.vector3d(-0.09158, -0.0683831, 0.000273466)
                                                    }
                                                    Node {
                                                        id: joint_042
                                                        objectName: "joint_042"
                                                        position: Qt.vector3d(-0.148818, -0.111123, 0.000444378)
                                                    }
                                                    Node {
                                                        id: joint_043
                                                        objectName: "joint_043"
                                                        position: Qt.vector3d(-0.206055, -0.153862, 0.000615294)
                                                    }
                                                    Node {
                                                        id: elbow_helper_r
                                                        objectName: "elbow_helper_r"
                                                        position: Qt.vector3d(-0.286187, -0.213697, -0.0038875)
                                                    }
                                                    Node {
                                                        id: joint_075
                                                        objectName: "joint_075"
                                                        position: Qt.vector3d(-0.140566, -0.107404, -0.00130357)
                                                        Node {
                                                            id: joint_496
                                                            objectName: "joint_496"
                                                            position: Qt.vector3d(0.0254155, -0.0165056, -4.25747e-09)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.120698, -0.0250442, -0.00226607)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_142
                                        objectName: "joint_142"
                                        position: Qt.vector3d(0.0176393, 0.22487, -0.0716696)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_144
                                                objectName: "joint_144"
                                                position: Qt.vector3d(0.120698, -0.0250442, -0.00226786)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_146
                                                        objectName: "joint_146"
                                                        position: Qt.vector3d(0.171713, -0.128218, 0.000513813)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.114475, -0.0854789, -0.00439953)
                                                            Node {
                                                                id: joint_151
                                                                objectName: "joint_151"
                                                                position: Qt.vector3d(0.141281, -0.105411, 0.00297536)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.0941875, -0.0702738, 0.00198357)
                                                                    Node {
                                                                        id: joint_156
                                                                        objectName: "joint_156"
                                                                        position: Qt.vector3d(0.0186075, -0.0519943, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.0045166, -0.0120069, 0.0214393)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0270764, -0.0364545, 0.0299339)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0284324, -0.0259117, 0.0175796)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.0694043, -0.0434935, 0.0332768)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.041397, -0.0377463, -0.00216765)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0260912, -0.0177945, -0.00172438)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.0729445, -0.0421384, 0.00933214)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0407716, -0.037414, -0.00117143)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0299042, -0.0196202, -0.000807145)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0672969, -0.0439633, -0.0114786)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0378289, -0.037331, -0.00279705)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0262971, -0.0159178, -0.00117772)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0518227, -0.049089, -0.0307304)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0278437, -0.0288466, -0.00246217)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0196285, -0.0135452, -0.000849324)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_174
                                                                    objectName: "joint_174"
                                                                    position: Qt.vector3d(0.0941875, -0.0702738, 0.00198357)
                                                                }
                                                                Node {
                                                                    id: joint_176
                                                                    objectName: "joint_176"
                                                                    position: Qt.vector3d(0.048793, -0.0360515, 0.0407639)
                                                                    Node {
                                                                        id: joint_518
                                                                        objectName: "joint_518"
                                                                        position: Qt.vector3d(0.039823, -0.02761, -0.0202277)
                                                                    }
                                                                    Node {
                                                                        id: joint_524
                                                                        objectName: "joint_524"
                                                                        position: Qt.vector3d(-1.26902, -0.02761, -0.0202277)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_177
                                                                    objectName: "joint_177"
                                                                    position: Qt.vector3d(0.048793, -0.0360515, -0.0308789)
                                                                    Node {
                                                                        id: joint_517
                                                                        objectName: "joint_517"
                                                                        position: Qt.vector3d(0.039823, -0.02761, 0.0155938)
                                                                    }
                                                                    Node {
                                                                        id: joint_523
                                                                        objectName: "joint_523"
                                                                        position: Qt.vector3d(-1.26902, -0.02761, 0.0155938)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_178
                                                                    objectName: "joint_178"
                                                                    position: Qt.vector3d(0.0561578, 0.00696809, 0.00500499)
                                                                    Node {
                                                                        id: joint_516
                                                                        objectName: "joint_516"
                                                                        position: Qt.vector3d(0.0318924, -0.0490856, -0.00234821)
                                                                    }
                                                                    Node {
                                                                        id: joint_522
                                                                        objectName: "joint_522"
                                                                        position: Qt.vector3d(-1.27582, -0.0490856, -0.00234821)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_179
                                                                    objectName: "joint_179"
                                                                    position: Qt.vector3d(0.044669, -0.0733104, 0.00500499)
                                                                    Node {
                                                                        id: joint_515
                                                                        objectName: "joint_515"
                                                                        position: Qt.vector3d(0.0436435, -0.0169773, -0.00234821)
                                                                    }
                                                                    Node {
                                                                        id: joint_521
                                                                        objectName: "joint_521"
                                                                        position: Qt.vector3d(-1.26459, -0.0169773, -0.00234821)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_180
                                                                    objectName: "joint_180"
                                                                    position: Qt.vector3d(0.0741601, -0.00181798, 0.00956035)
                                                                    Node {
                                                                        id: joint_514
                                                                        objectName: "joint_514"
                                                                        position: Qt.vector3d(0.000490597, -0.00230844, -0.022684)
                                                                    }
                                                                    Node {
                                                                        id: joint_520
                                                                        objectName: "joint_520"
                                                                        position: Qt.vector3d(-1.28042, -0.00230844, -0.022684)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_181
                                                                    objectName: "joint_181"
                                                                    position: Qt.vector3d(0.0741601, -0.00181798, 0.0012532)
                                                                    Node {
                                                                        id: joint_513
                                                                        objectName: "joint_513"
                                                                        position: Qt.vector3d(0.000153405, -0.000721931, 0.0233488)
                                                                    }
                                                                    Node {
                                                                        id: joint_519
                                                                        objectName: "joint_519"
                                                                        position: Qt.vector3d(-1.28009, -0.000721931, 0.0233488)
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_152
                                                                objectName: "joint_152"
                                                                position: Qt.vector3d(0.07535, -0.0562191, 0.00158686)
                                                            }
                                                            Node {
                                                                id: joint_153
                                                                objectName: "joint_153"
                                                                position: Qt.vector3d(0.122444, -0.0913559, 0.00257865)
                                                            }
                                                            Node {
                                                                id: joint_154
                                                                objectName: "joint_154"
                                                                position: Qt.vector3d(0.169537, -0.126493, 0.00357043)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.114475, -0.0854789, -0.00439953)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_147
                                                        objectName: "joint_147"
                                                        position: Qt.vector3d(0.09158, -0.0683831, 0.000274037)
                                                    }
                                                    Node {
                                                        id: joint_148
                                                        objectName: "joint_148"
                                                        position: Qt.vector3d(0.148818, -0.111123, 0.000445311)
                                                    }
                                                    Node {
                                                        id: joint_149
                                                        objectName: "joint_149"
                                                        position: Qt.vector3d(0.206055, -0.153862, 0.000616576)
                                                    }
                                                    Node {
                                                        id: joint_175
                                                        objectName: "joint_175"
                                                        position: Qt.vector3d(0.140566, -0.107402, -0.0013)
                                                        Node {
                                                            id: joint_495
                                                            objectName: "joint_495"
                                                            position: Qt.vector3d(-0.0254156, -0.0165054, 4.25747e-09)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.120698, -0.0250442, -0.00226607)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_188
                                        objectName: "joint_188"
                                        position: Qt.vector3d(0, 0.0654963, -0.0511502)
                                        Node {
                                            id: joint_189
                                            objectName: "joint_189"
                                            position: Qt.vector3d(0.0682621, 0.0528376, 0.0341697)
                                        }
                                        Node {
                                            id: joint_192
                                            objectName: "joint_192"
                                            position: Qt.vector3d(0.0710439, -0.0626195, 0.0236619)
                                            Node {
                                                id: joint_193
                                                objectName: "joint_193"
                                                position: Qt.vector3d(0.00995517, 0.0131997, 0.108038)
                                            }
                                        }
                                        Node {
                                            id: joint_194
                                            objectName: "joint_194"
                                            position: Qt.vector3d(-0.0682621, 0.0528376, 0.0341697)
                                        }
                                        Node {
                                            id: joint_197
                                            objectName: "joint_197"
                                            position: Qt.vector3d(-0.0710439, -0.0626195, 0.0236619)
                                            Node {
                                                id: joint_198
                                                objectName: "joint_198"
                                                position: Qt.vector3d(-0.00995518, 0.0131997, 0.108038)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_190
                                        objectName: "joint_190"
                                        position: Qt.vector3d(0.0824199, 0.11748, 0.0743686)
                                        Node {
                                            id: joint_191
                                            objectName: "joint_191"
                                            position: Qt.vector3d(-0.00171536, -0.101395, 0.00689267)
                                        }
                                    }
                                    Node {
                                        id: joint_195
                                        objectName: "joint_195"
                                        position: Qt.vector3d(-0.0824199, 0.11748, 0.0743686)
                                        Node {
                                            id: joint_196
                                            objectName: "joint_196"
                                            position: Qt.vector3d(0.00171532, -0.101395, 0.00689267)
                                        }
                                    }
                                    Node {
                                        id: joint_457
                                        objectName: "joint_457"
                                        position: Qt.vector3d(0.0275577, -0.0121411, -0.116892)
                                        Node {
                                            id: joint_458
                                            objectName: "joint_458"
                                            position: Qt.vector3d(0.078028, -0.0149082, -0.0178208)
                                            Node {
                                                id: joint_459
                                                objectName: "joint_459"
                                                position: Qt.vector3d(0.0308362, 0.00146157, -0.0131619)
                                                Node {
                                                    id: joint_460
                                                    objectName: "joint_460"
                                                    position: Qt.vector3d(0.0318787, 0.0056888, -0.0149954)
                                                    Node {
                                                        id: joint_461
                                                        objectName: "joint_461"
                                                        position: Qt.vector3d(0.0320114, 0.00930037, -0.0161318)
                                                        Node {
                                                            id: joint_462
                                                            objectName: "joint_462"
                                                            position: Qt.vector3d(0.0313862, 0.0123429, -0.0166708)
                                                            Node {
                                                                id: joint_463
                                                                objectName: "joint_463"
                                                                position: Qt.vector3d(0.0301551, 0.0148618, -0.0167122)
                                                                Node {
                                                                    id: joint_464
                                                                    objectName: "joint_464"
                                                                    position: Qt.vector3d(0.0284701, 0.0169035, -0.0163556)
                                                                    Node {
                                                                        id: joint_465
                                                                        objectName: "joint_465"
                                                                        position: Qt.vector3d(0.0264834, 0.0185135, -0.0157011)
                                                                        Node {
                                                                            id: joint_466
                                                                            objectName: "joint_466"
                                                                            position: Qt.vector3d(0.0243466, 0.0197385, -0.0148482)
                                                                            Node {
                                                                                id: joint_467
                                                                                objectName: "joint_467"
                                                                                position: Qt.vector3d(0.0222121, 0.0206235, -0.0138968)
                                                                                Node {
                                                                                    id: joint_468
                                                                                    objectName: "joint_468"
                                                                                    position: Qt.vector3d(0.0202318, 0.0212152, -0.0129466)
                                                                                    Node {
                                                                                        id: joint_469
                                                                                        objectName: "joint_469"
                                                                                        position: Qt.vector3d(0.0185575, 0.0215594, -0.0120975)
                                                                                        Node {
                                                                                            id: joint_470
                                                                                            objectName: "joint_470"
                                                                                            position: Qt.vector3d(0.0173414, 0.0217018, -0.0114491)
                                                                                            Node {
                                                                                                id: joint_471
                                                                                                objectName: "joint_471"
                                                                                                position: Qt.vector3d(0.0167355, 0.0216885, -0.0111013)
                                                                                                Node {
                                                                                                    id: joint_472
                                                                                                    objectName: "joint_472"
                                                                                                    position: Qt.vector3d(0.0168918, 0.0215658, -0.0111539)
                                                                                                    Node {
                                                                                                        id: joint_473
                                                                                                        objectName: "joint_473"
                                                                                                        position: Qt.vector3d(0.0179621, 0.0213793, -0.0117066)
                                                                                                        Node {
                                                                                                            id: joint_474
                                                                                                            objectName: "joint_474"
                                                                                                            position: Qt.vector3d(0.0200987, 0.0211747, -0.0128593)
                                                                                                            Node {
                                                                                                                id: joint_475
                                                                                                                objectName: "joint_475"
                                                                                                                position: Qt.vector3d(0.0234534, 0.020999, -0.0147115)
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
                                        id: joint_476
                                        objectName: "joint_476"
                                        position: Qt.vector3d(-0.0275577, -0.0121411, -0.116892)
                                        Node {
                                            id: joint_477
                                            objectName: "joint_477"
                                            position: Qt.vector3d(-0.078028, -0.0149082, -0.0178208)
                                            Node {
                                                id: joint_478
                                                objectName: "joint_478"
                                                position: Qt.vector3d(-0.0308362, 0.00146157, -0.0131619)
                                                Node {
                                                    id: joint_479
                                                    objectName: "joint_479"
                                                    position: Qt.vector3d(-0.0318787, 0.0056888, -0.0149954)
                                                    Node {
                                                        id: joint_480
                                                        objectName: "joint_480"
                                                        position: Qt.vector3d(-0.0320114, 0.00930037, -0.0161318)
                                                        Node {
                                                            id: joint_481
                                                            objectName: "joint_481"
                                                            position: Qt.vector3d(-0.0313862, 0.0123429, -0.0166708)
                                                            Node {
                                                                id: joint_482
                                                                objectName: "joint_482"
                                                                position: Qt.vector3d(-0.0301551, 0.0148618, -0.0167122)
                                                                Node {
                                                                    id: joint_483
                                                                    objectName: "joint_483"
                                                                    position: Qt.vector3d(-0.0284701, 0.0169035, -0.0163556)
                                                                    Node {
                                                                        id: joint_484
                                                                        objectName: "joint_484"
                                                                        position: Qt.vector3d(-0.0264834, 0.0185135, -0.0157011)
                                                                        Node {
                                                                            id: joint_485
                                                                            objectName: "joint_485"
                                                                            position: Qt.vector3d(-0.0243466, 0.0197385, -0.0148482)
                                                                            Node {
                                                                                id: joint_486
                                                                                objectName: "joint_486"
                                                                                position: Qt.vector3d(-0.0222121, 0.0206235, -0.0138968)
                                                                                Node {
                                                                                    id: joint_487
                                                                                    objectName: "joint_487"
                                                                                    position: Qt.vector3d(-0.0202318, 0.0212152, -0.0129466)
                                                                                    Node {
                                                                                        id: joint_488
                                                                                        objectName: "joint_488"
                                                                                        position: Qt.vector3d(-0.0185575, 0.0215594, -0.0120975)
                                                                                        Node {
                                                                                            id: joint_489
                                                                                            objectName: "joint_489"
                                                                                            position: Qt.vector3d(-0.0173414, 0.0217018, -0.0114491)
                                                                                            Node {
                                                                                                id: joint_490
                                                                                                objectName: "joint_490"
                                                                                                position: Qt.vector3d(-0.0167355, 0.0216885, -0.0111013)
                                                                                                Node {
                                                                                                    id: joint_491
                                                                                                    objectName: "joint_491"
                                                                                                    position: Qt.vector3d(-0.0168918, 0.0215658, -0.0111539)
                                                                                                    Node {
                                                                                                        id: joint_492
                                                                                                        objectName: "joint_492"
                                                                                                        position: Qt.vector3d(-0.0179621, 0.0213793, -0.0117066)
                                                                                                        Node {
                                                                                                            id: joint_493
                                                                                                            objectName: "joint_493"
                                                                                                            position: Qt.vector3d(-0.0200987, 0.0211747, -0.0128593)
                                                                                                            Node {
                                                                                                                id: joint_494
                                                                                                                objectName: "joint_494"
                                                                                                                position: Qt.vector3d(-0.0234534, 0.020999, -0.0147115)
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
                id: joint_182
                objectName: "joint_182"
                position: Qt.vector3d(-0.198343, 0, 0.0167875)
                Node {
                    id: joint_183
                    objectName: "joint_183"
                    position: Qt.vector3d(0, 0.192089, 0)
                    Node {
                        id: joint_184
                        objectName: "joint_184"
                        position: Qt.vector3d(0.0014908, -0.166718, 0.181505)
                    }
                }
            }
            Node {
                id: joint_185
                objectName: "joint_185"
                position: Qt.vector3d(0.198343, 0, 0.0167875)
                Node {
                    id: joint_186
                    objectName: "joint_186"
                    position: Qt.vector3d(0, 0.192089, 0)
                    Node {
                        id: joint_187
                        objectName: "joint_187"
                        position: Qt.vector3d(-0.0014908, -0.166718, 0.181505)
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
            skin: skin690
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget533,
                happy_eyes_morphtarget534,
                focus_eyes_morphtarget535,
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
            skin: skin690
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget548,
                laugh_morphtarget549,
                smile_morphtarget550,
                talk_wide_morphtarget551,
                talk_round_morphtarget552
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin690
            materials: [
                part_2_material
            ]
            morphTargets: [
                blink_morphtarget557,
                happy_eyes_morphtarget558,
                focus_eyes_morphtarget559,
                talk_open_morphtarget560,
                laugh_morphtarget561,
                smile_morphtarget562,
                talk_wide_morphtarget563,
                talk_round_morphtarget564
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin690
            materials: [
                part_3_material
            ]
            morphTargets: [
                blink_morphtarget569,
                happy_eyes_morphtarget570,
                focus_eyes_morphtarget571,
                talk_open_morphtarget572,
                laugh_morphtarget573,
                smile_morphtarget574,
                talk_wide_morphtarget575,
                talk_round_morphtarget576
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin690
            materials: [
                part_4_material
            ]
            morphTargets: [
                blink_morphtarget581,
                happy_eyes_morphtarget582,
                focus_eyes_morphtarget583,
                talk_open_morphtarget584,
                laugh_morphtarget585,
                smile_morphtarget586,
                talk_wide_morphtarget587,
                talk_round_morphtarget588
            ]
        }
        Model {
            id: cutout_5
            objectName: "cutout_5"
            source: "meshes/cutout_5_mesh.mesh"
            skin: skin690
            materials: [
                cutout_5_material
            ]
            morphTargets: [
                blink_morphtarget593,
                happy_eyes_morphtarget594,
                focus_eyes_morphtarget595,
                talk_open_morphtarget596,
                laugh_morphtarget597,
                smile_morphtarget598,
                talk_wide_morphtarget599,
                talk_round_morphtarget600
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin690
            materials: [
                part_6_material
            ]
            morphTargets: [
                blink_morphtarget605,
                happy_eyes_morphtarget606,
                focus_eyes_morphtarget607,
                talk_open_morphtarget608,
                laugh_morphtarget609,
                smile_morphtarget610,
                talk_wide_morphtarget611,
                talk_round_morphtarget612
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin690
            materials: [
                part_7_material
            ]
            morphTargets: [
                blink_morphtarget617,
                happy_eyes_morphtarget618,
                focus_eyes_morphtarget619,
                talk_open_morphtarget620,
                laugh_morphtarget621,
                smile_morphtarget622,
                talk_wide_morphtarget623,
                talk_round_morphtarget624
            ]
        }
        Model {
            id: blend_8
            objectName: "blend_8"
            source: "meshes/blend_8_mesh.mesh"
            skin: skin690
            materials: [
                blend_8_material
            ]
            morphTargets: [
                blink_morphtarget629,
                happy_eyes_morphtarget630,
                focus_eyes_morphtarget631,
                talk_open_morphtarget632,
                laugh_morphtarget633,
                smile_morphtarget634,
                talk_wide_morphtarget635,
                talk_round_morphtarget636
            ]
        }
        Model {
            id: blend_9
            objectName: "blend_9"
            source: "meshes/blend_9_mesh.mesh"
            skin: skin690
            materials: [
                blend_9_material
            ]
            morphTargets: [
                blink_morphtarget641,
                happy_eyes_morphtarget642,
                focus_eyes_morphtarget643,
                talk_open_morphtarget644,
                laugh_morphtarget645,
                smile_morphtarget646,
                talk_wide_morphtarget647,
                talk_round_morphtarget648
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin690
            materials: [
                part_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin690
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin690
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin690
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin690
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin690
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin690
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin690
            materials: [
                part_17_material
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin690
            materials: [
                part_18_material
            ]
        }
    }

    // Animations:
}
