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

    readonly property var rigHairChains: [[joint_139, joint_147], [joint_274, joint_291], [joint_333, joint_349]]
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
    property real avatarCenter: 1.653861
    property real avatarHeight: 3.777273
    property real avatarWidth: 1.996225

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData677: "maps/textureData677.png"
    property url textureData691: "maps/textureData691.png"
    property url textureData835: "maps/textureData835.png"
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData691
    }
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData677
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData835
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
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_2_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        detailGrade: Qt.vector3d(1.450, 1.200, 1.050)
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_4_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_5_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.995, 0.956, 0.928)
        shadowFloor: 0.800
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.021
        colorSaturation: 1.024
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.928)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_6_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.120, 1.110, 1.080)
        shadowFloor: 0.780
        specularAmount: 0.096
        rimAmount: 0.068
        colorContrast: 1.082
        colorSaturation: 1.095
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.957, 0.892)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_7_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.120, 1.110, 1.080)
        shadowFloor: 0.780
        specularAmount: 0.096
        rimAmount: 0.068
        colorContrast: 1.082
        colorSaturation: 1.095
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.957, 0.892)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_10_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    PrincipledMaterial {
        id: cutout_11_material
        objectName: "cutout_11"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    PrincipledMaterial {
        id: cutout_12_material
        objectName: "cutout_12"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget727
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget728
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget729
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget730
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget731
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget732
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget733
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget734
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_13_material
        objectName: "cutout_13"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget739
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget740
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget741
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget742
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget743
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget744
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget745
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget746
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_14_material
        objectName: "part_14"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: blend_15_material
        objectName: "blend_15"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_16_material
        objectName: "blend_16"
        baseColor: "#99ffffff"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget763
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget764
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget765
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget766
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget767
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget768
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget769
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget770
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_18_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget775
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget776
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget777
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget778
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget779
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget780
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget781
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget782
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_19_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget787
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget788
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget789
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget790
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget791
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget792
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget793
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget794
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_20_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget799
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget800
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget801
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget802
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget803
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget804
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget805
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget806
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_21_material
        objectName: "cutout_21"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget811
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget812
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget813
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget814
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget815
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget816
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget817
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget818
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_22_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_23_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_24_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_25_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.995, 0.956, 0.928)
        shadowFloor: 0.800
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.021
        colorSaturation: 1.024
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.928)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_26_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_27_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_28_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_29_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_30_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.055, 1.052, 1.040)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.075
        brightnessLift: 0.003
        emissiveFloor: 0.058
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.760, 0.400)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.958)
        roughnessValue: 0.600
    }
    PrincipledMaterial {
        id: blend_31_material
        objectName: "blend_31"
        baseColor: "#66ffffff"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    Skin {
        id: skin860
        joints: [
            joint_000,
            joint_001,
            joint_002,
            joint_003,
            joint_004,
            joint_005,
            joint_006,
            joint_007,
            joint_008,
            joint_009,
            waist,
            joint_011,
            lower_spine,
            chest,
            joint_014,
            neck,
            head,
            joint_017,
            eye_l,
            joint_019,
            eye_r,
            joint_021,
            joint_022,
            clavicle_l,
            joint_024,
            shoulder_helper_l,
            upper_arm_l,
            joint_027,
            joint_028,
            joint_029,
            joint_030,
            forearm_l,
            joint_032,
            joint_033,
            joint_034,
            joint_035,
            elbow_helper_l,
            wrist_l,
            joint_038,
            joint_039,
            joint_040,
            joint_041,
            joint_042,
            joint_043,
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_047,
            thigh_l,
            joint_049,
            knee_l,
            joint_051,
            knee_helper_l,
            ankle_l,
            ankle_helper_l,
            joint_055,
            joint_056,
            clavicle_r,
            joint_058,
            shoulder_helper_r,
            upper_arm_r,
            joint_061,
            joint_062,
            joint_063,
            joint_064,
            forearm_r,
            joint_066,
            joint_067,
            joint_068,
            joint_069,
            elbow_helper_r,
            wrist_r,
            joint_072,
            joint_073,
            joint_074,
            joint_075,
            joint_076,
            joint_077,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
            joint_081,
            thigh_r,
            joint_083,
            knee_r,
            joint_085,
            knee_helper_r,
            ankle_r,
            ankle_helper_r,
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
            joint_524,
            joint_525,
            joint_526,
            joint_527,
            joint_528,
            joint_529,
            joint_530,
            joint_531,
            joint_532,
            joint_533,
            joint_534,
            joint_535,
            joint_536,
            joint_537,
            joint_538,
            joint_539,
            joint_540,
            joint_541,
            joint_542,
            joint_543,
            joint_544,
            joint_545,
            joint_546,
            joint_547,
            joint_548,
            joint_549,
            joint_550,
            joint_551,
            joint_552,
            joint_553,
            joint_554,
            joint_555,
            joint_556,
            joint_557,
            joint_558,
            joint_559,
            joint_560,
            joint_561,
            joint_562,
            joint_563,
            joint_564,
            joint_565,
            joint_566,
            joint_567,
            joint_568,
            joint_569,
            joint_570,
            joint_571,
            joint_572,
            joint_573,
            joint_574,
            joint_575,
            joint_576,
            joint_577,
            joint_578,
            joint_579,
            joint_580,
            joint_581,
            joint_582,
            joint_583,
            joint_584,
            joint_585,
            joint_586,
            joint_587,
            joint_588,
            joint_589,
            joint_590,
            joint_591,
            joint_592,
            joint_593,
            joint_594,
            joint_595,
            joint_596,
            joint_597,
            joint_598,
            joint_599,
            joint_600,
            joint_601,
            joint_602,
            joint_603,
            joint_604,
            joint_605,
            joint_606,
            joint_607,
            joint_608,
            joint_609,
            joint_610,
            joint_611,
            joint_612,
            joint_613,
            joint_614,
            joint_615,
            joint_616,
            joint_617,
            joint_618,
            joint_619,
            joint_620,
            joint_621,
            joint_622,
            joint_623,
            joint_624,
            joint_625,
            joint_626,
            joint_627,
            joint_628,
            joint_629,
            joint_630,
            joint_631,
            joint_632,
            joint_633,
            joint_634,
            joint_635,
            joint_636,
            joint_637,
            joint_638,
            joint_639,
            joint_640,
            joint_641,
            joint_642,
            joint_643,
            joint_644,
            joint_645,
            joint_646,
            joint_647,
            joint_648,
            joint_649,
            joint_650,
            joint_651,
            joint_652,
            joint_653,
            joint_654,
            joint_655,
            joint_656,
            joint_657,
            joint_658,
            joint_659,
            joint_660,
            joint_661,
            joint_662,
            joint_663,
            joint_664,
            joint_665,
            joint_666,
            joint_667,
            joint_668,
            joint_669,
            joint_670
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.56598, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.59455, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, 0, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193891, 0, 1, 0, 0.0187206, 0, 0, 1, -0.22025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, 0, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193775, 0, 1, 0, 0.0187206, 0, 0, 1, -0.220294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.84069, 0, 0, 1, 0.0381189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.90594, 0, 0, 1, -0.000902946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.90594, 0, 0, 1, -0.000902946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -2.07967, 0, 0, 1, -0.0219527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.14286e-08, 0, 1, 0, -2.25748, 0, 0, 1, -0.036822, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.42857e-07, 0, 1, 0, -2.60791, 0, 0, 1, 0.0858629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -2.72753, 0, 0, 1, 0.0794892, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -3.23566, 0, 0, 1, -0.0219345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0480722, 0, 1, 0, -2.85901, 0, 0, 1, 0.0169319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.060888, 0, 1, 0, -2.86194, 0, 0, 1, -0.0511535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0480721, 0, 1, 0, -2.85901, 0, 0, 1, 0.0169319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.060888, 0, 1, 0, -2.86194, 0, 0, 1, -0.0511535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0319851, 0, 1, 0, -2.55656, 0, 0, 1, 0.0870464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0319851, 0, 1, 0, -2.55656, 0, 0, 1, 0.0870464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173717, 0, 1, 0, -2.51617, 0, 0, 1, 0.0944211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0477007, 0, 1, 0, -2.69511, 0, 0, 1, 0.0858784, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173717, 0, 1, 0, -2.51617, 0, 0, 1, 0.0944211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.384945, 0, 1, 0, -2.35179, 0, 0, 1, 0.0939064, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.286372, 0, 1, 0, -2.4285, 0, 0, 1, 0.0941466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.356781, 0, 1, 0, -2.37371, 0, 0, 1, 0.093975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.427191, 0, 1, 0, -2.31892, 0, 0, 1, 0.0938034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.525763, 0, 1, 0, -2.24221, 0, 0, 1, 0.0935632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.720749, 0, 1, 0, -2.09074, 0, 0, 1, 0.0766997, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.629756, 0, 1, 0, -2.16143, 0, 0, 1, 0.0845693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.694751, 0, 1, 0, -2.11093, 0, 0, 1, 0.0789482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.759746, 0, 1, 0, -2.06044, 0, 0, 1, 0.0733271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.525764, 0, 1, 0, -2.24221, 0, 0, 1, 0.0935632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.85074, 0, 1, 0, -1.98976, 0, 0, 1, 0.0654575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.85074, 0, 1, 0, -1.98976, 0, 0, 1, 0.0654576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.934553, 0, 1, 0, -1.93702, 0, 0, 1, 0.0568936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138079, 0, 1, 0, -2.47991, 0, 0, 1, -0.0807961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.0944209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.0944206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19588, 0, 1, 0, -1.0253, 0, 0, 1, 0.00471752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193891, 0, 1, 0, 0.0187206, 0, 0, 1, -0.22025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178183, 0, 1, 0, -1.39586, 0, 0, 1, 0.012086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19588, 0, 1, 0, -1.0253, 0, 0, 1, 0.00471752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236779, 0, 1, 0, -0.8008, 0, 0, 1, 0.0455798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19588, 0, 1, 0, -1.0253, 0, 0, 1, 0.00471754, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212893, 0, 1, 0, 0.0169483, 0, 0, 1, -0.110117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0319853, 0, 1, 0, -2.55656, 0, 0, 1, 0.0870463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0319853, 0, 1, 0, -2.55656, 0, 0, 1, 0.0870463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.094421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0477004, 0, 1, 0, -2.69511, 0, 0, 1, 0.0858784, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.094421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.384945, 0, 1, 0, -2.35179, 0, 0, 1, 0.0939062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.286372, 0, 1, 0, -2.4285, 0, 0, 1, 0.0941465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.356782, 0, 1, 0, -2.37371, 0, 0, 1, 0.0939749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427191, 0, 1, 0, -2.31892, 0, 0, 1, 0.0938033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.525764, 0, 1, 0, -2.24221, 0, 0, 1, 0.0935631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.720749, 0, 1, 0, -2.09074, 0, 0, 1, 0.0766996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.629756, 0, 1, 0, -2.16143, 0, 0, 1, 0.0845692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.694751, 0, 1, 0, -2.11093, 0, 0, 1, 0.0789481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.759746, 0, 1, 0, -2.06044, 0, 0, 1, 0.0733269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.525764, 0, 1, 0, -2.24221, 0, 0, 1, 0.093563, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.850739, 0, 1, 0, -1.98976, 0, 0, 1, 0.0654573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.85074, 0, 1, 0, -1.98976, 0, 0, 1, 0.0654571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.934553, 0, 1, 0, -1.93702, 0, 0, 1, 0.0568935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138079, 0, 1, 0, -2.47991, 0, 0, 1, -0.080796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.094421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.094421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.020067, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.020067, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19588, 0, 1, 0, -1.0253, 0, 0, 1, 0.0047173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193775, 0, 1, 0, 0.0187206, 0, 0, 1, -0.220294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.020067, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178183, 0, 1, 0, -1.39586, 0, 0, 1, 0.0120861, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19588, 0, 1, 0, -1.0253, 0, 0, 1, 0.0047173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236779, 0, 1, 0, -0.800799, 0, 0, 1, 0.0455795, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195879, 0, 1, 0, -1.0253, 0, 0, 1, 0.0047173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212893, 0, 1, 0, 0.0169483, 0, 0, 1, -0.110117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0871988, 0, 1, 0, -2.39814, 0, 0, 1, -0.0519775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0871985, 0, 1, 0, -2.39814, 0, 0, 1, -0.0519775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.088842, 0, 1, 0, -2.39748, 0, 0, 1, -0.0584606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115781, 0, 1, 0, -2.38669, 0, 0, 1, -0.164674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120406, 0, 1, 0, -2.46884, 0, 0, 1, -0.171852, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203847, 0, 1, 0, -2.36571, 0, 0, 1, -0.140208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.088843, 0, 1, 0, -2.39748, 0, 0, 1, -0.0584602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115773, 0, 1, 0, -2.38668, 0, 0, 1, -0.164674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120406, 0, 1, 0, -2.46884, 0, 0, 1, -0.171852, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203855, 0, 1, 0, -2.36571, 0, 0, 1, -0.140209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.861851, 0, 1, 0, -1.97231, 0, 0, 1, 0.0395474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.892982, 0, 1, 0, -1.92474, 0, 0, 1, -0.00707882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.919133, 0, 1, 0, -1.89769, 0, 0, 1, -0.0200549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.960128, 0, 1, 0, -1.91833, 0, 0, 1, 0.0247268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00429, 0, 1, 0, -1.8852, 0, 0, 1, 0.0229761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.0336, 0, 1, 0, -1.86196, 0, 0, 1, 0.0205894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.964001, 0, 1, 0, -1.91849, 0, 0, 1, 0.0538847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00694, 0, 1, 0, -1.88623, 0, 0, 1, 0.0531408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.04264, 0, 1, 0, -1.85861, 0, 0, 1, 0.0531444, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.954317, 0, 1, 0, -1.91596, 0, 0, 1, 0.0847747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.994536, 0, 1, 0, -1.8812, 0, 0, 1, 0.0848698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.02701, 0, 1, 0, -1.85524, 0, 0, 1, 0.0834385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.934797, 0, 1, 0, -1.91341, 0, 0, 1, 0.108669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.970959, 0, 1, 0, -1.88155, 0, 0, 1, 0.109469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.991968, 0, 1, 0, -1.8645, 0, 0, 1, 0.108867, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.861851, 0, 1, 0, -1.97231, 0, 0, 1, 0.0395473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.892981, 0, 1, 0, -1.92474, 0, 0, 1, -0.00707881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.919133, 0, 1, 0, -1.89769, 0, 0, 1, -0.020055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.960127, 0, 1, 0, -1.91833, 0, 0, 1, 0.0247267, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00429, 0, 1, 0, -1.8852, 0, 0, 1, 0.0229759, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.0336, 0, 1, 0, -1.86196, 0, 0, 1, 0.0205893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.964001, 0, 1, 0, -1.91849, 0, 0, 1, 0.0538846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00694, 0, 1, 0, -1.88623, 0, 0, 1, 0.0531407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.04264, 0, 1, 0, -1.85861, 0, 0, 1, 0.0531443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.954317, 0, 1, 0, -1.91596, 0, 0, 1, 0.0847746, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.994535, 0, 1, 0, -1.8812, 0, 0, 1, 0.0848696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.02701, 0, 1, 0, -1.85524, 0, 0, 1, 0.0834383, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.934797, 0, 1, 0, -1.91341, 0, 0, 1, 0.108669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.970959, 0, 1, 0, -1.88155, 0, 0, 1, 0.109469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.991968, 0, 1, 0, -1.8645, 0, 0, 1, 0.108867, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0175689, 0, 1, 0, -2.75686, 0, 0, 1, -0.0684639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.39286e-06, 0, 1, 0, -2.75758, 0, 0, 1, -0.0758296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0175689, 0, 1, 0, -2.75686, 0, 0, 1, -0.0684639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159605, 0, 1, 0, -1.85627, 0, 0, 1, 0.173954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167959, 0, 1, 0, -1.72598, 0, 0, 1, 0.18714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19558, 0, 1, 0, -1.31584, 0, 0, 1, 0.0107521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159601, 0, 1, 0, -1.85627, 0, 0, 1, 0.173954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167962, 0, 1, 0, -1.72598, 0, 0, 1, 0.18714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195573, 0, 1, 0, -1.31584, 0, 0, 1, 0.0107512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -2.94612, 0, 0, 1, 0.209092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.10316e-08, 0, 1, 0, -2.90727, 0, 0, 1, 0.222513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.20611e-09, 0, 1, 0, -2.86843, 0, 0, 1, 0.235934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.6194e-09, 0, 1, 0, -2.82959, 0, 0, 1, 0.249355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.44492e-09, 0, 1, 0, -2.79074, 0, 0, 1, 0.262776, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.62704e-08, 0, 1, 0, -2.7519, 0, 0, 1, 0.276197, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.30959e-08, 0, 1, 0, -2.71305, 0, 0, 1, 0.289618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.99215e-08, 0, 1, 0, -2.67421, 0, 0, 1, 0.303039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.000692252, 0, 1, 0, -2.63631, 0, 0, 1, 0.318156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00526744, 0, 1, 0, -2.60374, 0, 0, 1, 0.342785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00984262, 0, 1, 0, -2.57116, 0, 0, 1, 0.367415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0144178, 0, 1, 0, -2.53858, 0, 0, 1, 0.392045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.018993, 0, 1, 0, -2.506, 0, 0, 1, 0.416675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0235682, 0, 1, 0, -2.47342, 0, 0, 1, 0.441305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0281434, 0, 1, 0, -2.44084, 0, 0, 1, 0.465935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0327185, 0, 1, 0, -2.40826, 0, 0, 1, 0.490564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0372937, 0, 1, 0, -2.37568, 0, 0, 1, 0.515194, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0946558, 0, 1, 0, -2.36631, 0, 0, 1, 0.489609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0970013, 0, 1, 0, -2.3359, 0, 0, 1, 0.516236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0993469, 0, 1, 0, -2.30549, 0, 0, 1, 0.542864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101693, 0, 1, 0, -2.27508, 0, 0, 1, 0.569491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104038, 0, 1, 0, -2.24467, 0, 0, 1, 0.596118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106384, 0, 1, 0, -2.21426, 0, 0, 1, 0.622746, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108729, 0, 1, 0, -2.18385, 0, 0, 1, 0.649373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111075, 0, 1, 0, -2.15345, 0, 0, 1, 0.676001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11342, 0, 1, 0, -2.12304, 0, 0, 1, 0.702628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115766, 0, 1, 0, -2.09263, 0, 0, 1, 0.729256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118112, 0, 1, 0, -2.06222, 0, 0, 1, 0.755883, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120457, 0, 1, 0, -2.03181, 0, 0, 1, 0.782511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122803, 0, 1, 0, -2.0014, 0, 0, 1, 0.809138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.125148, 0, 1, 0, -1.97099, 0, 0, 1, 0.835765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127494, 0, 1, 0, -1.94058, 0, 0, 1, 0.862393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12984, 0, 1, 0, -1.91017, 0, 0, 1, 0.88902, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132185, 0, 1, 0, -1.87977, 0, 0, 1, 0.915648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0692837, 0, 1, 0, -2.32667, 0, 0, 1, 0.617382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.077785, 0, 1, 0, -2.29849, 0, 0, 1, 0.638354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0862864, 0, 1, 0, -2.27031, 0, 0, 1, 0.659327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0947877, 0, 1, 0, -2.24213, 0, 0, 1, 0.680299, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103289, 0, 1, 0, -2.21395, 0, 0, 1, 0.701271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11179, 0, 1, 0, -2.18577, 0, 0, 1, 0.722243, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120292, 0, 1, 0, -2.15759, 0, 0, 1, 0.743215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128793, 0, 1, 0, -2.12941, 0, 0, 1, 0.764187, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.137294, 0, 1, 0, -2.10123, 0, 0, 1, 0.785159, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145796, 0, 1, 0, -2.07305, 0, 0, 1, 0.806132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154297, 0, 1, 0, -2.04487, 0, 0, 1, 0.827104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162798, 0, 1, 0, -2.01668, 0, 0, 1, 0.848076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1713, 0, 1, 0, -1.9885, 0, 0, 1, 0.869048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179801, 0, 1, 0, -1.96032, 0, 0, 1, 0.89002, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188303, 0, 1, 0, -1.93214, 0, 0, 1, 0.910992, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196804, 0, 1, 0, -1.90396, 0, 0, 1, 0.931964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205305, 0, 1, 0, -1.87578, 0, 0, 1, 0.952937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0946558, 0, 1, 0, -2.36631, 0, 0, 1, 0.489609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0961019, 0, 1, 0, -2.3413, 0, 0, 1, 0.517201, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0975481, 0, 1, 0, -2.3163, 0, 0, 1, 0.544793, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0989942, 0, 1, 0, -2.29129, 0, 0, 1, 0.572385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10044, 0, 1, 0, -2.26629, 0, 0, 1, 0.599977, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101887, 0, 1, 0, -2.24128, 0, 0, 1, 0.627568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103333, 0, 1, 0, -2.21628, 0, 0, 1, 0.65516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104779, 0, 1, 0, -2.19128, 0, 0, 1, 0.682752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106225, 0, 1, 0, -2.16627, 0, 0, 1, 0.710344, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107671, 0, 1, 0, -2.14127, 0, 0, 1, 0.737936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109117, 0, 1, 0, -2.11626, 0, 0, 1, 0.765528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.110563, 0, 1, 0, -2.09126, 0, 0, 1, 0.79312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11201, 0, 1, 0, -2.06625, 0, 0, 1, 0.820711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113456, 0, 1, 0, -2.04125, 0, 0, 1, 0.848303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.114902, 0, 1, 0, -2.01624, 0, 0, 1, 0.875895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116348, 0, 1, 0, -1.99124, 0, 0, 1, 0.903487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117794, 0, 1, 0, -1.96623, 0, 0, 1, 0.931079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111881, 0, 1, 0, -2.39443, 0, 0, 1, 0.566365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123958, 0, 1, 0, -2.36666, 0, 0, 1, 0.588828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136036, 0, 1, 0, -2.3389, 0, 0, 1, 0.61129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.148113, 0, 1, 0, -2.31113, 0, 0, 1, 0.633753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16019, 0, 1, 0, -2.28337, 0, 0, 1, 0.656215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172268, 0, 1, 0, -2.2556, 0, 0, 1, 0.678678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.184345, 0, 1, 0, -2.22783, 0, 0, 1, 0.70114, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196422, 0, 1, 0, -2.20007, 0, 0, 1, 0.723603, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2085, 0, 1, 0, -2.1723, 0, 0, 1, 0.746065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220577, 0, 1, 0, -2.14454, 0, 0, 1, 0.768528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232654, 0, 1, 0, -2.11677, 0, 0, 1, 0.79099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.244732, 0, 1, 0, -2.089, 0, 0, 1, 0.813453, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256809, 0, 1, 0, -2.06124, 0, 0, 1, 0.835916, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268886, 0, 1, 0, -2.03347, 0, 0, 1, 0.858378, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280964, 0, 1, 0, -2.0057, 0, 0, 1, 0.880841, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.293041, 0, 1, 0, -1.97794, 0, 0, 1, 0.903303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.305118, 0, 1, 0, -1.95017, 0, 0, 1, 0.925766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.176065, 0, 1, 0, -2.29705, 0, 0, 1, 0.581545, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182575, 0, 1, 0, -2.27074, 0, 0, 1, 0.598586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189085, 0, 1, 0, -2.24443, 0, 0, 1, 0.615627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195595, 0, 1, 0, -2.21812, 0, 0, 1, 0.632667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202104, 0, 1, 0, -2.19181, 0, 0, 1, 0.649708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.208614, 0, 1, 0, -2.1655, 0, 0, 1, 0.666749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215124, 0, 1, 0, -2.13919, 0, 0, 1, 0.683789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221634, 0, 1, 0, -2.11288, 0, 0, 1, 0.70083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228144, 0, 1, 0, -2.08657, 0, 0, 1, 0.717871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234654, 0, 1, 0, -2.06026, 0, 0, 1, 0.734911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241164, 0, 1, 0, -2.03395, 0, 0, 1, 0.751952, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247674, 0, 1, 0, -2.00764, 0, 0, 1, 0.768993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254184, 0, 1, 0, -1.98133, 0, 0, 1, 0.786033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.260694, 0, 1, 0, -1.95502, 0, 0, 1, 0.803074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.267204, 0, 1, 0, -1.92871, 0, 0, 1, 0.820115, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.273714, 0, 1, 0, -1.9024, 0, 0, 1, 0.837155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280224, 0, 1, 0, -1.87609, 0, 0, 1, 0.854196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000451661, 0, 1, 0, -2.74846, 0, 0, 1, 0.326234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00116443, 0, 1, 0, -2.72779, 0, 0, 1, 0.340684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0018772, 0, 1, 0, -2.70711, 0, 0, 1, 0.355134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00258996, 0, 1, 0, -2.68644, 0, 0, 1, 0.369584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00330273, 0, 1, 0, -2.66576, 0, 0, 1, 0.384034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0040155, 0, 1, 0, -2.64508, 0, 0, 1, 0.398484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00472827, 0, 1, 0, -2.62441, 0, 0, 1, 0.412934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00544103, 0, 1, 0, -2.60373, 0, 0, 1, 0.427384, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0061538, 0, 1, 0, -2.58305, 0, 0, 1, 0.441834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00215504, 0, 1, 0, -2.5654, 0, 0, 1, 0.459407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00188903, 0, 1, 0, -2.54778, 0, 0, 1, 0.47701, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0059331, 0, 1, 0, -2.53015, 0, 0, 1, 0.494612, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00997716, 0, 1, 0, -2.51253, 0, 0, 1, 0.512215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0140212, 0, 1, 0, -2.4949, 0, 0, 1, 0.529818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0180653, 0, 1, 0, -2.47728, 0, 0, 1, 0.54742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0221094, 0, 1, 0, -2.45966, 0, 0, 1, 0.565023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0261534, 0, 1, 0, -2.44203, 0, 0, 1, 0.582626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0315045, 0, 1, 0, -2.42573, 0, 0, 1, 0.601133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0368595, 0, 1, 0, -2.40944, 0, 0, 1, 0.619644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0422147, 0, 1, 0, -2.39315, 0, 0, 1, 0.638155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0475697, 0, 1, 0, -2.37685, 0, 0, 1, 0.656665, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0529248, 0, 1, 0, -2.36056, 0, 0, 1, 0.675176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0582799, 0, 1, 0, -2.34426, 0, 0, 1, 0.693687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.063635, 0, 1, 0, -2.32797, 0, 0, 1, 0.712197, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0689901, 0, 1, 0, -2.31168, 0, 0, 1, 0.730708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0743452, 0, 1, 0, -2.29538, 0, 0, 1, 0.749219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0797003, 0, 1, 0, -2.27909, 0, 0, 1, 0.76773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850554, 0, 1, 0, -2.26279, 0, 0, 1, 0.78624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0904105, 0, 1, 0, -2.2465, 0, 0, 1, 0.804751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0957656, 0, 1, 0, -2.23021, 0, 0, 1, 0.823262, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101121, 0, 1, 0, -2.21391, 0, 0, 1, 0.841772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106476, 0, 1, 0, -2.19762, 0, 0, 1, 0.860283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111831, 0, 1, 0, -2.18133, 0, 0, 1, 0.878794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109057, 0, 1, 0, -2.84543, 0, 0, 1, 0.175496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119414, 0, 1, 0, -2.81298, 0, 0, 1, 0.190186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129772, 0, 1, 0, -2.78052, 0, 0, 1, 0.204875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140129, 0, 1, 0, -2.74806, 0, 0, 1, 0.219565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150486, 0, 1, 0, -2.71561, 0, 0, 1, 0.234255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160844, 0, 1, 0, -2.68315, 0, 0, 1, 0.248944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171201, 0, 1, 0, -2.6507, 0, 0, 1, 0.263634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181558, 0, 1, 0, -2.61824, 0, 0, 1, 0.278323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.191938, 0, 1, 0, -2.58583, 0, 0, 1, 0.293072, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204141, 0, 1, 0, -2.55681, 0, 0, 1, 0.312699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216345, 0, 1, 0, -2.52778, 0, 0, 1, 0.332326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228549, 0, 1, 0, -2.49876, 0, 0, 1, 0.351954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240752, 0, 1, 0, -2.46974, 0, 0, 1, 0.371581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252956, 0, 1, 0, -2.44072, 0, 0, 1, 0.391208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26516, 0, 1, 0, -2.4117, 0, 0, 1, 0.410835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.277364, 0, 1, 0, -2.38267, 0, 0, 1, 0.430462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.289567, 0, 1, 0, -2.35365, 0, 0, 1, 0.450089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.296555, 0, 1, 0, -2.32383, 0, 0, 1, 0.471024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303534, 0, 1, 0, -2.29401, 0, 0, 1, 0.491961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310513, 0, 1, 0, -2.26419, 0, 0, 1, 0.512899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.317492, 0, 1, 0, -2.23437, 0, 0, 1, 0.533836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.324471, 0, 1, 0, -2.20454, 0, 0, 1, 0.554773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.33145, 0, 1, 0, -2.17472, 0, 0, 1, 0.57571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.338429, 0, 1, 0, -2.1449, 0, 0, 1, 0.596647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.345408, 0, 1, 0, -2.11508, 0, 0, 1, 0.617585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.352387, 0, 1, 0, -2.08526, 0, 0, 1, 0.638522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.359366, 0, 1, 0, -2.05543, 0, 0, 1, 0.659459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366345, 0, 1, 0, -2.02561, 0, 0, 1, 0.680396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.373325, 0, 1, 0, -1.99579, 0, 0, 1, 0.701333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.380304, 0, 1, 0, -1.96597, 0, 0, 1, 0.722271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.387283, 0, 1, 0, -1.93615, 0, 0, 1, 0.743208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.394262, 0, 1, 0, -1.90632, 0, 0, 1, 0.764145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.401241, 0, 1, 0, -1.8765, 0, 0, 1, 0.785082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.266487, 0, 1, 0, -2.29108, 0, 0, 1, 0.53847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265408, 0, 1, 0, -2.26818, 0, 0, 1, 0.555027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264328, 0, 1, 0, -2.24529, 0, 0, 1, 0.571584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.263249, 0, 1, 0, -2.22239, 0, 0, 1, 0.588141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262169, 0, 1, 0, -2.1995, 0, 0, 1, 0.604698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26109, 0, 1, 0, -2.1766, 0, 0, 1, 0.621255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26001, 0, 1, 0, -2.15371, 0, 0, 1, 0.637812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258931, 0, 1, 0, -2.13081, 0, 0, 1, 0.654369, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.257852, 0, 1, 0, -2.10792, 0, 0, 1, 0.670926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256772, 0, 1, 0, -2.08502, 0, 0, 1, 0.687483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.255693, 0, 1, 0, -2.06213, 0, 0, 1, 0.70404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254613, 0, 1, 0, -2.03923, 0, 0, 1, 0.720597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253534, 0, 1, 0, -2.01634, 0, 0, 1, 0.737154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252454, 0, 1, 0, -1.99344, 0, 0, 1, 0.753711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251375, 0, 1, 0, -1.97055, 0, 0, 1, 0.770268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.250295, 0, 1, 0, -1.94765, 0, 0, 1, 0.786825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.249216, 0, 1, 0, -1.92476, 0, 0, 1, 0.803382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.38186, 0, 1, 0, -2.23908, 0, 0, 1, 0.498315, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.393394, 0, 1, 0, -2.22476, 0, 0, 1, 0.504339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.404928, 0, 1, 0, -2.21045, 0, 0, 1, 0.510363, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416462, 0, 1, 0, -2.19613, 0, 0, 1, 0.516388, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.427996, 0, 1, 0, -2.18181, 0, 0, 1, 0.522412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.439531, 0, 1, 0, -2.1675, 0, 0, 1, 0.528436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.451065, 0, 1, 0, -2.15318, 0, 0, 1, 0.53446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.462599, 0, 1, 0, -2.13887, 0, 0, 1, 0.540485, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.474133, 0, 1, 0, -2.12455, 0, 0, 1, 0.546509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109057, 0, 1, 0, -2.84543, 0, 0, 1, 0.175496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119414, 0, 1, 0, -2.81298, 0, 0, 1, 0.190186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129772, 0, 1, 0, -2.78052, 0, 0, 1, 0.204876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140129, 0, 1, 0, -2.74806, 0, 0, 1, 0.219565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150486, 0, 1, 0, -2.71561, 0, 0, 1, 0.234255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.160844, 0, 1, 0, -2.68315, 0, 0, 1, 0.248944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171201, 0, 1, 0, -2.6507, 0, 0, 1, 0.263634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181559, 0, 1, 0, -2.61824, 0, 0, 1, 0.278323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19199, 0, 1, 0, -2.58584, 0, 0, 1, 0.293059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.208508, 0, 1, 0, -2.55828, 0, 0, 1, 0.3116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225026, 0, 1, 0, -2.53072, 0, 0, 1, 0.330141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241544, 0, 1, 0, -2.50315, 0, 0, 1, 0.348682, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258062, 0, 1, 0, -2.47559, 0, 0, 1, 0.367224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.27458, 0, 1, 0, -2.44802, 0, 0, 1, 0.385765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291098, 0, 1, 0, -2.42046, 0, 0, 1, 0.404306, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.307616, 0, 1, 0, -2.39289, 0, 0, 1, 0.422847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.324134, 0, 1, 0, -2.36533, 0, 0, 1, 0.441388, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.334237, 0, 1, 0, -2.33746, 0, 0, 1, 0.463693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.344329, 0, 1, 0, -2.30959, 0, 0, 1, 0.486004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.354421, 0, 1, 0, -2.28172, 0, 0, 1, 0.508316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.364513, 0, 1, 0, -2.25385, 0, 0, 1, 0.530627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.374605, 0, 1, 0, -2.22597, 0, 0, 1, 0.552938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.384697, 0, 1, 0, -2.1981, 0, 0, 1, 0.575249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.394789, 0, 1, 0, -2.17023, 0, 0, 1, 0.59756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.404882, 0, 1, 0, -2.14236, 0, 0, 1, 0.619871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.414974, 0, 1, 0, -2.11449, 0, 0, 1, 0.642182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.425066, 0, 1, 0, -2.08662, 0, 0, 1, 0.664494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.435158, 0, 1, 0, -2.05875, 0, 0, 1, 0.686805, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.44525, 0, 1, 0, -2.03088, 0, 0, 1, 0.709116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.455342, 0, 1, 0, -2.00301, 0, 0, 1, 0.731427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.465434, 0, 1, 0, -1.97514, 0, 0, 1, 0.753738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.475527, 0, 1, 0, -1.94727, 0, 0, 1, 0.776049, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.485619, 0, 1, 0, -1.91939, 0, 0, 1, 0.79836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.325538, 0, 1, 0, -2.1486, 0, 0, 1, 0.681942, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.32571, 0, 1, 0, -2.12152, 0, 0, 1, 0.712007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.325882, 0, 1, 0, -2.09443, 0, 0, 1, 0.742073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326054, 0, 1, 0, -2.06735, 0, 0, 1, 0.772138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326227, 0, 1, 0, -2.04026, 0, 0, 1, 0.802204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326399, 0, 1, 0, -2.01318, 0, 0, 1, 0.832269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326571, 0, 1, 0, -1.98609, 0, 0, 1, 0.862334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326743, 0, 1, 0, -1.95901, 0, 0, 1, 0.8924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326915, 0, 1, 0, -1.93192, 0, 0, 1, 0.922465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421073, 0, 1, 0, -2.2796, 0, 0, 1, 0.435678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433187, 0, 1, 0, -2.26889, 0, 0, 1, 0.434961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.445301, 0, 1, 0, -2.25818, 0, 0, 1, 0.434243, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.457415, 0, 1, 0, -2.24747, 0, 0, 1, 0.433526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.469529, 0, 1, 0, -2.23675, 0, 0, 1, 0.432808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.481643, 0, 1, 0, -2.22604, 0, 0, 1, 0.432091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.493757, 0, 1, 0, -2.21533, 0, 0, 1, 0.431373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.505871, 0, 1, 0, -2.20462, 0, 0, 1, 0.430656, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.517985, 0, 1, 0, -2.19391, 0, 0, 1, 0.429938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.14286e-07, 0, 1, 0, -2.64067, 0, 0, 1, 0.0186585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0791889, 0, 1, 0, -2.4833, 0, 0, 1, 0.177487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0791888, 0, 1, 0, -2.4833, 0, 0, 1, 0.177486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.67857e-07, 0, 1, 0, -3.05484, 0, 0, 1, -0.0554778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1e-06, 0, 1, 0, -2.97558, 0, 0, 1, -0.0987566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.64286e-07, 0, 1, 0, -2.887, 0, 0, 1, -0.10298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0533722, 0, 1, 0, -2.9244, 0, 0, 1, -0.0970422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0659242, 0, 1, 0, -2.94204, 0, 0, 1, -0.087913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116091, 0, 1, 0, -2.96129, 0, 0, 1, -0.047218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133094, 0, 1, 0, -2.87213, 0, 0, 1, -0.0449353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13451, 0, 1, 0, -2.96556, 0, 0, 1, -0.00238429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152694, 0, 1, 0, -2.86355, 0, 0, 1, 0.00935111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13867, 0, 1, 0, -2.76099, 0, 0, 1, 0.0100847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112607, 0, 1, 0, -2.80914, 0, 0, 1, 0.084057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104585, 0, 1, 0, -2.68317, 0, 0, 1, 0.0696692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116091, 0, 1, 0, -2.96129, 0, 0, 1, -0.047218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133094, 0, 1, 0, -2.87213, 0, 0, 1, -0.0449355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134509, 0, 1, 0, -2.96556, 0, 0, 1, -0.00238427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152694, 0, 1, 0, -2.86355, 0, 0, 1, 0.00935175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13867, 0, 1, 0, -2.76099, 0, 0, 1, 0.0100851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112607, 0, 1, 0, -2.80914, 0, 0, 1, 0.084057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104585, 0, 1, 0, -2.68317, 0, 0, 1, 0.0696694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.14286e-07, 0, 1, 0, -2.64067, 0, 0, 1, 0.0186585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0791889, 0, 1, 0, -2.4833, 0, 0, 1, 0.177487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0791888, 0, 1, 0, -2.4833, 0, 0, 1, 0.177486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.67857e-07, 0, 1, 0, -3.05484, 0, 0, 1, -0.0554778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1e-06, 0, 1, 0, -2.97558, 0, 0, 1, -0.0987566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.64286e-07, 0, 1, 0, -2.887, 0, 0, 1, -0.10298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0533722, 0, 1, 0, -2.9244, 0, 0, 1, -0.0970422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0659242, 0, 1, 0, -2.94204, 0, 0, 1, -0.087913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116091, 0, 1, 0, -2.96129, 0, 0, 1, -0.047218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133094, 0, 1, 0, -2.87213, 0, 0, 1, -0.0449353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13451, 0, 1, 0, -2.96556, 0, 0, 1, -0.00238429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152694, 0, 1, 0, -2.86355, 0, 0, 1, 0.00935111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13867, 0, 1, 0, -2.76099, 0, 0, 1, 0.0100847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112607, 0, 1, 0, -2.80914, 0, 0, 1, 0.084057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104585, 0, 1, 0, -2.68317, 0, 0, 1, 0.0696692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116091, 0, 1, 0, -2.96129, 0, 0, 1, -0.047218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133094, 0, 1, 0, -2.87213, 0, 0, 1, -0.0449355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134509, 0, 1, 0, -2.96556, 0, 0, 1, -0.00238427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152694, 0, 1, 0, -2.86355, 0, 0, 1, 0.00935175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13867, 0, 1, 0, -2.76099, 0, 0, 1, 0.0100851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112607, 0, 1, 0, -2.80914, 0, 0, 1, 0.084057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104585, 0, 1, 0, -2.68317, 0, 0, 1, 0.0696694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0871988, 0, 1, 0, -2.48831, 0, 0, 1, -0.0519775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0871985, 0, 1, 0, -2.48831, 0, 0, 1, -0.0519775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239001, 0, 1, 0, -0.546777, 0, 0, 1, 0.0811646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239001, 0, 1, 0, -0.546776, 0, 0, 1, 0.0811705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167959, 0, 1, 0, -1.72598, 0, 0, 1, 0.18714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19558, 0, 1, 0, -1.31584, 0, 0, 1, 0.0107521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167962, 0, 1, 0, -1.72598, 0, 0, 1, 0.18714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195573, 0, 1, 0, -1.31584, 0, 0, 1, 0.0107512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239001, 0, 1, 0, -0.546777, 0, 0, 1, 0.0811646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239001, 0, 1, 0, -0.546776, 0, 0, 1, 0.0811705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0588918, 0, 1, 0, -1.82449, 0, 0, 1, -0.141701, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00596682, 0, 1, 0, -1.80325, 0, 0, 1, -0.145417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.35095e-09, 0, 1, 0, -2.03643, 0, 0, 1, -0.154746, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0630192, 0, 1, 0, -2.03715, 0, 0, 1, -0.150549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11987, 0, 1, 0, -2.03881, 0, 0, 1, -0.127498, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164986, 0, 1, 0, -2.04016, 0, 0, 1, -0.0927339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193953, 0, 1, 0, -2.03972, 0, 0, 1, -0.0562908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203934, 0, 1, 0, -2.03643, 0, 0, 1, -0.000421655, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193953, 0, 1, 0, -2.02747, 0, 0, 1, 0.0737871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164986, 0, 1, 0, -2.01685, 0, 0, 1, 0.129039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11987, 0, 1, 0, -2.00673, 0, 0, 1, 0.165264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0630192, 0, 1, 0, -1.99943, 0, 0, 1, 0.188406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.99519e-09, 0, 1, 0, -1.99677, 0, 0, 1, 0.196359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0630192, 0, 1, 0, -1.99943, 0, 0, 1, 0.188406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11987, 0, 1, 0, -2.00673, 0, 0, 1, 0.165264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164986, 0, 1, 0, -2.01685, 0, 0, 1, 0.129039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193953, 0, 1, 0, -2.02747, 0, 0, 1, 0.0737871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203934, 0, 1, 0, -2.03643, 0, 0, 1, -0.000421693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193953, 0, 1, 0, -2.03972, 0, 0, 1, -0.0562909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164986, 0, 1, 0, -2.04016, 0, 0, 1, -0.0927339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11987, 0, 1, 0, -2.03881, 0, 0, 1, -0.127498, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0630192, 0, 1, 0, -2.03715, 0, 0, 1, -0.150549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.29085e-09, 0, 1, 0, -1.99031, 0, 0, 1, -0.168174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0697396, 0, 1, 0, -1.9909, 0, 0, 1, -0.163404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132653, 0, 1, 0, -1.99226, 0, 0, 1, -0.138667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182581, 0, 1, 0, -1.99336, 0, 0, 1, -0.101205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214636, 0, 1, 0, -1.993, 0, 0, 1, -0.0612346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225682, 0, 1, 0, -1.99031, 0, 0, 1, -0.00128913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214636, 0, 1, 0, -1.9832, 0, 0, 1, 0.0777296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182581, 0, 1, 0, -1.97472, 0, 0, 1, 0.13747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132653, 0, 1, 0, -1.96659, 0, 0, 1, 0.177359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0697396, 0, 1, 0, -1.96073, 0, 0, 1, 0.2029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.02653e-08, 0, 1, 0, -1.95859, 0, 0, 1, 0.211689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0697396, 0, 1, 0, -1.96073, 0, 0, 1, 0.2029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132653, 0, 1, 0, -1.96659, 0, 0, 1, 0.177359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182581, 0, 1, 0, -1.97472, 0, 0, 1, 0.13747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214636, 0, 1, 0, -1.9832, 0, 0, 1, 0.0777295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225682, 0, 1, 0, -1.99031, 0, 0, 1, -0.00128917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214636, 0, 1, 0, -1.993, 0, 0, 1, -0.0612347, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182581, 0, 1, 0, -1.99336, 0, 0, 1, -0.101205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132653, 0, 1, 0, -1.99226, 0, 0, 1, -0.138667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0697396, 0, 1, 0, -1.9909, 0, 0, 1, -0.163404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.86257e-09, 0, 1, 0, -1.94673, 0, 0, 1, -0.171257, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0762427, 0, 1, 0, -1.94718, 0, 0, 1, -0.164153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145022, 0, 1, 0, -1.94821, 0, 0, 1, -0.136415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199606, 0, 1, 0, -1.94906, 0, 0, 1, -0.102029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234651, 0, 1, 0, -1.94878, 0, 0, 1, -0.0602509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246727, 0, 1, 0, -1.94673, 0, 0, 1, 0.00370954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234651, 0, 1, 0, -1.94143, 0, 0, 1, 0.0874911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199606, 0, 1, 0, -1.93507, 0, 0, 1, 0.145786, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145022, 0, 1, 0, -1.92897, 0, 0, 1, 0.189236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0762427, 0, 1, 0, -1.92455, 0, 0, 1, 0.217097, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.08644e-08, 0, 1, 0, -1.92294, 0, 0, 1, 0.226691, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0762427, 0, 1, 0, -1.92455, 0, 0, 1, 0.217097, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145022, 0, 1, 0, -1.92897, 0, 0, 1, 0.189236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199606, 0, 1, 0, -1.93507, 0, 0, 1, 0.145786, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234651, 0, 1, 0, -1.94143, 0, 0, 1, 0.087491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246727, 0, 1, 0, -1.94673, 0, 0, 1, 0.00370946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234651, 0, 1, 0, -1.94878, 0, 0, 1, -0.060251, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199606, 0, 1, 0, -1.94906, 0, 0, 1, -0.102029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145022, 0, 1, 0, -1.94821, 0, 0, 1, -0.136415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0762427, 0, 1, 0, -1.94718, 0, 0, 1, -0.164153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.19805e-09, 0, 1, 0, -1.90385, 0, 0, 1, -0.165371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0821155, 0, 1, 0, -1.90415, 0, 0, 1, -0.155763, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156193, 0, 1, 0, -1.90484, 0, 0, 1, -0.127692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214981, 0, 1, 0, -1.9054, 0, 0, 1, -0.0941553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252726, 0, 1, 0, -1.90522, 0, 0, 1, -0.0444559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265731, 0, 1, 0, -1.90385, 0, 0, 1, 0.0229448, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252726, 0, 1, 0, -1.90032, 0, 0, 1, 0.0943458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214981, 0, 1, 0, -1.89608, 0, 0, 1, 0.153024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156193, 0, 1, 0, -1.89201, 0, 0, 1, 0.199559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0821155, 0, 1, 0, -1.88906, 0, 0, 1, 0.229422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.15863e-08, 0, 1, 0, -1.88798, 0, 0, 1, 0.239709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0821155, 0, 1, 0, -1.88906, 0, 0, 1, 0.229422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156193, 0, 1, 0, -1.89201, 0, 0, 1, 0.199559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214981, 0, 1, 0, -1.89608, 0, 0, 1, 0.153024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252726, 0, 1, 0, -1.90032, 0, 0, 1, 0.0943458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265731, 0, 1, 0, -1.90385, 0, 0, 1, 0.0229447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252726, 0, 1, 0, -1.90522, 0, 0, 1, -0.044456, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214981, 0, 1, 0, -1.9054, 0, 0, 1, -0.0941553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156193, 0, 1, 0, -1.90484, 0, 0, 1, -0.127692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0821155, 0, 1, 0, -1.90415, 0, 0, 1, -0.155763, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.40156e-09, 0, 1, 0, -1.86009, 0, 0, 1, -0.154089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0870886, 0, 1, 0, -1.86024, 0, 0, 1, -0.144096, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165652, 0, 1, 0, -1.86058, 0, 0, 1, -0.114899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228001, 0, 1, 0, -1.86087, 0, 0, 1, -0.0841772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268031, 0, 1, 0, -1.86077, 0, 0, 1, -0.0369177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.281825, 0, 1, 0, -1.86009, 0, 0, 1, 0.0286246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268031, 0, 1, 0, -1.85832, 0, 0, 1, 0.0969375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228001, 0, 1, 0, -1.85621, 0, 0, 1, 0.158553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165652, 0, 1, 0, -1.85417, 0, 0, 1, 0.207444, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0870886, 0, 1, 0, -1.85269, 0, 0, 1, 0.23883, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.22781e-08, 0, 1, 0, -1.85215, 0, 0, 1, 0.249645, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0870886, 0, 1, 0, -1.85269, 0, 0, 1, 0.23883, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165652, 0, 1, 0, -1.85417, 0, 0, 1, 0.207444, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228001, 0, 1, 0, -1.85621, 0, 0, 1, 0.158553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268031, 0, 1, 0, -1.85832, 0, 0, 1, 0.0969375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.281825, 0, 1, 0, -1.86009, 0, 0, 1, 0.0286246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268031, 0, 1, 0, -1.86077, 0, 0, 1, -0.0369177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228001, 0, 1, 0, -1.86087, 0, 0, 1, -0.0841772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165652, 0, 1, 0, -1.86058, 0, 0, 1, -0.114899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0870886, 0, 1, 0, -1.86024, 0, 0, 1, -0.144096, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.54967e-09, 0, 1, 0, -1.81419, 0, 0, 1, -0.142204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0910365, 0, 1, 0, -1.81419, 0, 0, 1, -0.131836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173162, 0, 1, 0, -1.81419, 0, 0, 1, -0.12802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.238337, 0, 1, 0, -1.81419, 0, 0, 1, -0.0974531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280182, 0, 1, 0, -1.81419, 0, 0, 1, -0.0469864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2946, 0, 1, 0, -1.81419, 0, 0, 1, 0.0244983, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280182, 0, 1, 0, -1.81419, 0, 0, 1, 0.0985757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.238337, 0, 1, 0, -1.81419, 0, 0, 1, 0.162071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173162, 0, 1, 0, -1.81419, 0, 0, 1, 0.212461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0910365, 0, 1, 0, -1.81419, 0, 0, 1, 0.244814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.28408e-08, 0, 1, 0, -1.81419, 0, 0, 1, 0.255962, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0910365, 0, 1, 0, -1.81419, 0, 0, 1, 0.244814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173162, 0, 1, 0, -1.81419, 0, 0, 1, 0.212461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238337, 0, 1, 0, -1.81419, 0, 0, 1, 0.162071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280182, 0, 1, 0, -1.81419, 0, 0, 1, 0.0985756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2946, 0, 1, 0, -1.81419, 0, 0, 1, 0.0244983, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280182, 0, 1, 0, -1.81419, 0, 0, 1, -0.0469865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238337, 0, 1, 0, -1.81419, 0, 0, 1, -0.0974531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173162, 0, 1, 0, -1.81419, 0, 0, 1, -0.12802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0910365, 0, 1, 0, -1.81419, 0, 0, 1, -0.131836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.69127e-09, 0, 1, 0, -1.76518, 0, 0, 1, -0.131359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0939775, 0, 1, 0, -1.76503, 0, 0, 1, -0.143473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178756, 0, 1, 0, -1.76468, 0, 0, 1, -0.138419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246036, 0, 1, 0, -1.7644, 0, 0, 1, -0.107781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.289233, 0, 1, 0, -1.76449, 0, 0, 1, -0.0578213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.304118, 0, 1, 0, -1.76518, 0, 0, 1, 0.0142621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.289233, 0, 1, 0, -1.76694, 0, 0, 1, 0.0992934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246036, 0, 1, 0, -1.76906, 0, 0, 1, 0.163606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178756, 0, 1, 0, -1.7711, 0, 0, 1, 0.214637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0939775, 0, 1, 0, -1.77258, 0, 0, 1, 0.247398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.32287e-08, 0, 1, 0, -1.77311, 0, 0, 1, 0.258685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0939775, 0, 1, 0, -1.77258, 0, 0, 1, 0.247398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178756, 0, 1, 0, -1.7711, 0, 0, 1, 0.214637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246036, 0, 1, 0, -1.76906, 0, 0, 1, 0.163606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.289233, 0, 1, 0, -1.76694, 0, 0, 1, 0.0992934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.304118, 0, 1, 0, -1.76518, 0, 0, 1, 0.0142621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.289233, 0, 1, 0, -1.76449, 0, 0, 1, -0.0578213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246036, 0, 1, 0, -1.7644, 0, 0, 1, -0.107781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178756, 0, 1, 0, -1.76468, 0, 0, 1, -0.138419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0939775, 0, 1, 0, -1.76503, 0, 0, 1, -0.143473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.84759e-09, 0, 1, 0, -1.71239, 0, 0, 1, -0.135884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0960736, 0, 1, 0, -1.71209, 0, 0, 1, -0.150934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182743, 0, 1, 0, -1.71139, 0, 0, 1, -0.144777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251524, 0, 1, 0, -1.71082, 0, 0, 1, -0.114473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295684, 0, 1, 0, -1.71101, 0, 0, 1, -0.0652857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310901, 0, 1, 0, -1.71239, 0, 0, 1, 0.00673123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295684, 0, 1, 0, -1.71591, 0, 0, 1, 0.0992949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251524, 0, 1, 0, -1.72015, 0, 0, 1, 0.163515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182743, 0, 1, 0, -1.72422, 0, 0, 1, 0.214451, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0960736, 0, 1, 0, -1.72717, 0, 0, 1, 0.24714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.34498e-08, 0, 1, 0, -1.72825, 0, 0, 1, 0.258401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0960737, 0, 1, 0, -1.72717, 0, 0, 1, 0.24714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182743, 0, 1, 0, -1.72422, 0, 0, 1, 0.214451, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251524, 0, 1, 0, -1.72015, 0, 0, 1, 0.163515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295684, 0, 1, 0, -1.71591, 0, 0, 1, 0.0992949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.310901, 0, 1, 0, -1.71239, 0, 0, 1, 0.00673125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295684, 0, 1, 0, -1.71101, 0, 0, 1, -0.0652857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251524, 0, 1, 0, -1.71082, 0, 0, 1, -0.114473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182743, 0, 1, 0, -1.71139, 0, 0, 1, -0.144777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0960736, 0, 1, 0, -1.71209, 0, 0, 1, -0.150934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.01213e-09, 0, 1, 0, -1.65542, 0, 0, 1, -0.137528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0976307, 0, 1, 0, -1.65497, 0, 0, 1, -0.152593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.185705, 0, 1, 0, -1.65392, 0, 0, 1, -0.145296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.255601, 0, 1, 0, -1.65306, 0, 0, 1, -0.114611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.300477, 0, 1, 0, -1.65334, 0, 0, 1, -0.065951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31594, 0, 1, 0, -1.65542, 0, 0, 1, 0.00580256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.300477, 0, 1, 0, -1.66069, 0, 0, 1, 0.0989552, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.255601, 0, 1, 0, -1.66705, 0, 0, 1, 0.162484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.185705, 0, 1, 0, -1.67317, 0, 0, 1, 0.212835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0976308, 0, 1, 0, -1.6776, 0, 0, 1, 0.245132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.35656e-08, 0, 1, 0, -1.67921, 0, 0, 1, 0.256255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0976308, 0, 1, 0, -1.6776, 0, 0, 1, 0.245132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.185705, 0, 1, 0, -1.67317, 0, 0, 1, 0.212835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.255601, 0, 1, 0, -1.66705, 0, 0, 1, 0.162484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.300477, 0, 1, 0, -1.66069, 0, 0, 1, 0.0989552, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31594, 0, 1, 0, -1.65542, 0, 0, 1, 0.00580258, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.300477, 0, 1, 0, -1.65334, 0, 0, 1, -0.065951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.255601, 0, 1, 0, -1.65306, 0, 0, 1, -0.114611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.185705, 0, 1, 0, -1.65392, 0, 0, 1, -0.145296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0976308, 0, 1, 0, -1.65497, 0, 0, 1, -0.152593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.15076e-09, 0, 1, 0, -1.59419, 0, 0, 1, -0.138172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0990985, 0, 1, 0, -1.59358, 0, 0, 1, -0.153167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188497, 0, 1, 0, -1.59216, 0, 0, 1, -0.145633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.259443, 0, 1, 0, -1.59101, 0, 0, 1, -0.115458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.304994, 0, 1, 0, -1.59139, 0, 0, 1, -0.0657324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.32069, 0, 1, 0, -1.59419, 0, 0, 1, 0.00622538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.304994, 0, 1, 0, -1.60119, 0, 0, 1, 0.09879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.259443, 0, 1, 0, -1.60966, 0, 0, 1, 0.16153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188497, 0, 1, 0, -1.61783, 0, 0, 1, 0.21118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0990985, 0, 1, 0, -1.62375, 0, 0, 1, 0.243001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.36912e-08, 0, 1, 0, -1.62591, 0, 0, 1, 0.253957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0990986, 0, 1, 0, -1.62375, 0, 0, 1, 0.243001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188497, 0, 1, 0, -1.61783, 0, 0, 1, 0.211179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.259443, 0, 1, 0, -1.60966, 0, 0, 1, 0.16153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.304994, 0, 1, 0, -1.60119, 0, 0, 1, 0.09879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.32069, 0, 1, 0, -1.59419, 0, 0, 1, 0.00622539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.304994, 0, 1, 0, -1.59139, 0, 0, 1, -0.0657324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.259443, 0, 1, 0, -1.59101, 0, 0, 1, -0.115458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188497, 0, 1, 0, -1.59216, 0, 0, 1, -0.145633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0990985, 0, 1, 0, -1.59358, 0, 0, 1, -0.153167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.20162e-09, 0, 1, 0, -1.5289, 0, 0, 1, -0.142549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10107, 0, 1, 0, -1.52812, 0, 0, 1, -0.157249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192247, 0, 1, 0, -1.52632, 0, 0, 1, -0.148879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264606, 0, 1, 0, -1.52486, 0, 0, 1, -0.117454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.311063, 0, 1, 0, -1.52534, 0, 0, 1, -0.0662408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.327071, 0, 1, 0, -1.5289, 0, 0, 1, 0.0072497, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.311063, 0, 1, 0, -1.53759, 0, 0, 1, 0.0995771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264606, 0, 1, 0, -1.54817, 0, 0, 1, 0.161999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192247, 0, 1, 0, -1.5584, 0, 0, 1, 0.211325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10107, 0, 1, 0, -1.56583, 0, 0, 1, 0.242907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.39954e-08, 0, 1, 0, -1.56855, 0, 0, 1, 0.253773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10107, 0, 1, 0, -1.56583, 0, 0, 1, 0.242907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192247, 0, 1, 0, -1.5584, 0, 0, 1, 0.211325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264606, 0, 1, 0, -1.54817, 0, 0, 1, 0.161999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.311063, 0, 1, 0, -1.53759, 0, 0, 1, 0.0995771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.327071, 0, 1, 0, -1.5289, 0, 0, 1, 0.00724972, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.311063, 0, 1, 0, -1.52534, 0, 0, 1, -0.0662408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264606, 0, 1, 0, -1.52486, 0, 0, 1, -0.117454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192247, 0, 1, 0, -1.52632, 0, 0, 1, -0.148879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10107, 0, 1, 0, -1.52812, 0, 0, 1, -0.157249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.63404e-08, 0, 1, 0, -2.92022, 0, 0, 1, 0.21804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115962, 0, 1, 0, -2.82379, 0, 0, 1, 0.185289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115962, 0, 1, 0, -2.82379, 0, 0, 1, 0.185289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145291, 0, 1, 0, -1.83099, 0, 0, 1, 0.0311838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115607, 0, 1, 0, -1.97303, 0, 0, 1, -0.0814353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0691587, 0, 1, 0, -1.76892, 0, 0, 1, 0.027382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157625, 0, 1, 0, -1.97477, 0, 0, 1, 0.0306844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145291, 0, 1, 0, -1.83099, 0, 0, 1, 0.0311838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115609, 0, 1, 0, -1.97303, 0, 0, 1, -0.0814354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0691587, 0, 1, 0, -1.76892, 0, 0, 1, 0.027382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157625, 0, 1, 0, -1.97477, 0, 0, 1, 0.0306844, 0, 0, 0, 1)
        ]
    }
    MorphTarget {
        id: blink_morphtarget861
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget862
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget863
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget864
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget865
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget866
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget867
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget868
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }

    // Nodes:
    Node {
        id: root
        objectName: "ROOT"
        Node {
            id: joint_000
            objectName: "joint_000"
            Node {
                id: joint_001
                objectName: "joint_001"
            }
            Node {
                id: joint_002
                objectName: "joint_002"
                position: Qt.vector3d(0, 1.56598, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0285714, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.246139, -0.0381189)
                        Node {
                            id: joint_011
                            objectName: "joint_011"
                            position: Qt.vector3d(0, 0.0652537, 0.0390218)
                            Node {
                                id: joint_043
                                objectName: "joint_043"
                                position: Qt.vector3d(0.159016, -0.108756, -0.0209704)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0368635, -0.771886, 0.0153499)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0350945, -0.752683, -0.027704)
                                            Node {
                                                id: joint_047
                                                objectName: "joint_047"
                                                position: Qt.vector3d(-0.0370832, -0.29134, 0.252672)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_l
                                    objectName: "thigh_l"
                                    Node {
                                        id: joint_049
                                        objectName: "joint_049"
                                        position: Qt.vector3d(0.0191669, -0.401332, 0.00798147)
                                        Node {
                                            id: joint_135
                                            objectName: "joint_135"
                                            position: Qt.vector3d(0.0173969, -0.0800179, 0.00133386)
                                            Node {
                                                id: joint_433
                                                objectName: "joint_433"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.0368635, -0.771886, 0.0153499)
                                        Node {
                                            id: joint_051
                                            objectName: "joint_051"
                                            position: Qt.vector3d(0.0408997, -0.224503, -0.0408623)
                                        }
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0350945, -0.752683, -0.027704)
                                            Node {
                                                id: joint_055
                                                objectName: "joint_055"
                                                position: Qt.vector3d(-0.0180813, -0.289568, 0.142538)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0350945, -0.752683, -0.0277037)
                                        }
                                        Node {
                                            id: joint_430
                                            objectName: "joint_430"
                                            position: Qt.vector3d(0.0431215, -0.478525, -0.076447)
                                            Node {
                                                id: joint_436
                                                objectName: "joint_436"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0368636, -0.771886, 0.0153499)
                                    }
                                }
                            }
                            Node {
                                id: joint_077
                                objectName: "joint_077"
                                position: Qt.vector3d(-0.159016, -0.108756, -0.0209699)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0368635, -0.771886, 0.0153497)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0350948, -0.752683, -0.0277042)
                                            Node {
                                                id: joint_081
                                                objectName: "joint_081"
                                                position: Qt.vector3d(0.0371997, -0.29134, 0.252716)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_r
                                    objectName: "thigh_r"
                                    Node {
                                        id: joint_083
                                        objectName: "joint_083"
                                        position: Qt.vector3d(-0.0191668, -0.401332, 0.00798088)
                                        Node {
                                            id: joint_138
                                            objectName: "joint_138"
                                            position: Qt.vector3d(-0.0173902, -0.0800182, 0.00133493)
                                            Node {
                                                id: joint_435
                                                objectName: "joint_435"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_r
                                        objectName: "knee_r"
                                        position: Qt.vector3d(-0.0368635, -0.771886, 0.0153497)
                                        Node {
                                            id: joint_085
                                            objectName: "joint_085"
                                            position: Qt.vector3d(-0.0408997, -0.224503, -0.0408622)
                                        }
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0350948, -0.752683, -0.0277042)
                                            Node {
                                                id: joint_089
                                                objectName: "joint_089"
                                                position: Qt.vector3d(0.0180817, -0.289568, 0.142538)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0350948, -0.752683, -0.0277039)
                                        }
                                        Node {
                                            id: joint_431
                                            objectName: "joint_431"
                                            position: Qt.vector3d(-0.0431216, -0.478526, -0.0764532)
                                            Node {
                                                id: joint_437
                                                objectName: "joint_437"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0368635, -0.771886, 0.0153497)
                                    }
                                }
                            }
                            Node {
                                id: joint_133
                                objectName: "joint_133"
                                position: Qt.vector3d(0.159605, -0.0496762, -0.174857)
                            }
                            Node {
                                id: joint_134
                                objectName: "joint_134"
                                position: Qt.vector3d(0.167959, -0.179962, -0.188043)
                                Node {
                                    id: joint_432
                                    objectName: "joint_432"
                                }
                            }
                            Node {
                                id: joint_136
                                objectName: "joint_136"
                                position: Qt.vector3d(-0.159601, -0.0496764, -0.174857)
                            }
                            Node {
                                id: joint_137
                                objectName: "joint_137"
                                position: Qt.vector3d(-0.167962, -0.179963, -0.188043)
                                Node {
                                    id: joint_434
                                    objectName: "joint_434"
                                }
                            }
                            Node {
                                id: joint_438
                                objectName: "joint_438"
                                position: Qt.vector3d(-0.0588918, -0.0814537, 0.140798)
                                Node {
                                    id: joint_439
                                    objectName: "joint_439"
                                    position: Qt.vector3d(0.0529249, -0.0212385, 0.00371583)
                                }
                            }
                            Node {
                                id: joint_663
                                objectName: "joint_663"
                                position: Qt.vector3d(0.145291, -0.0749544, -0.0320868)
                                Node {
                                    id: joint_664
                                    objectName: "joint_664"
                                    position: Qt.vector3d(-0.0296841, 0.142041, 0.112619)
                                }
                            }
                            Node {
                                id: joint_665
                                objectName: "joint_665"
                                position: Qt.vector3d(0.0691587, -0.137028, -0.028285)
                                Node {
                                    id: joint_666
                                    objectName: "joint_666"
                                    position: Qt.vector3d(0.0884663, 0.205849, -0.00330233)
                                }
                            }
                            Node {
                                id: joint_667
                                objectName: "joint_667"
                                position: Qt.vector3d(-0.145291, -0.0749544, -0.0320868)
                                Node {
                                    id: joint_668
                                    objectName: "joint_668"
                                    position: Qt.vector3d(0.0296819, 0.142041, 0.112619)
                                }
                            }
                            Node {
                                id: joint_669
                                objectName: "joint_669"
                                position: Qt.vector3d(-0.0691587, -0.137028, -0.028285)
                                Node {
                                    id: joint_670
                                    objectName: "joint_670"
                                    position: Qt.vector3d(-0.0884662, 0.205849, -0.00330233)
                                }
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0652537, 0.0390218)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.173722, 0.0210497)
                                Node {
                                    id: joint_014
                                    objectName: "joint_014"
                                    position: Qt.vector3d(5.35714e-08, 0.177816, 0.0148693)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(7.14286e-08, 0.350426, -0.122685)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(-5.35714e-08, 0.119627, 0.00637373)
                                            Node {
                                                id: joint_017
                                                objectName: "joint_017"
                                                position: Qt.vector3d(-8.92857e-08, 0.508129, 0.101424)
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0480721, 0.131473, 0.0625573)
                                                Node {
                                                    id: joint_019
                                                    objectName: "joint_019"
                                                    position: Qt.vector3d(0.0128158, 0.00293486, 0.0680854)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0480722, 0.131476, 0.0625573)
                                                Node {
                                                    id: joint_021
                                                    objectName: "joint_021"
                                                    position: Qt.vector3d(-0.0128159, 0.00293132, 0.0680854)
                                                }
                                            }
                                            Node {
                                                id: joint_130
                                                objectName: "joint_130"
                                                position: Qt.vector3d(0.0175688, 0.029323, 0.147953)
                                            }
                                            Node {
                                                id: joint_131
                                                objectName: "joint_131"
                                                position: Qt.vector3d(1.30357e-06, 0.030041, 0.155319)
                                            }
                                            Node {
                                                id: joint_132
                                                objectName: "joint_132"
                                                position: Qt.vector3d(-0.017569, 0.029323, 0.147953)
                                            }
                                            Node {
                                                id: joint_139
                                                objectName: "joint_139"
                                                position: Qt.vector3d(-7.14286e-08, 0.218582, -0.129603)
                                                Node {
                                                    id: joint_140
                                                    objectName: "joint_140"
                                                    position: Qt.vector3d(-6.82552e-09, -0.0388437, -0.0134209)
                                                    Node {
                                                        id: joint_141
                                                        objectName: "joint_141"
                                                        position: Qt.vector3d(-6.82551e-09, -0.0388437, -0.0134209)
                                                        Node {
                                                            id: joint_142
                                                            objectName: "joint_142"
                                                            position: Qt.vector3d(-6.82551e-09, -0.0388442, -0.0134209)
                                                            Node {
                                                                id: joint_143
                                                                objectName: "joint_143"
                                                                position: Qt.vector3d(-6.82551e-09, -0.0388437, -0.0134209)
                                                                Node {
                                                                    id: joint_144
                                                                    objectName: "joint_144"
                                                                    position: Qt.vector3d(-6.82552e-09, -0.0388434, -0.0134209)
                                                                    Node {
                                                                        id: joint_145
                                                                        objectName: "joint_145"
                                                                        position: Qt.vector3d(-6.82552e-09, -0.0388437, -0.0134209)
                                                                        Node {
                                                                            id: joint_146
                                                                            objectName: "joint_146"
                                                                            position: Qt.vector3d(-6.82551e-09, -0.0388437, -0.0134209)
                                                                            Node {
                                                                                id: joint_147
                                                                                objectName: "joint_147"
                                                                                position: Qt.vector3d(-0.000692222, -0.0378963, -0.0151168)
                                                                                Node {
                                                                                    id: joint_148
                                                                                    objectName: "joint_148"
                                                                                    position: Qt.vector3d(-0.00457519, -0.0325789, -0.0246298)
                                                                                    Node {
                                                                                        id: joint_149
                                                                                        objectName: "joint_149"
                                                                                        position: Qt.vector3d(-0.00457518, -0.0325792, -0.0246299)
                                                                                        Node {
                                                                                            id: joint_150
                                                                                            objectName: "joint_150"
                                                                                            position: Qt.vector3d(-0.00457518, -0.0325789, -0.0246299)
                                                                                            Node {
                                                                                                id: joint_151
                                                                                                objectName: "joint_151"
                                                                                                position: Qt.vector3d(-0.00457519, -0.0325792, -0.0246298)
                                                                                                Node {
                                                                                                    id: joint_152
                                                                                                    objectName: "joint_152"
                                                                                                    position: Qt.vector3d(-0.00457518, -0.0325792, -0.0246299)
                                                                                                    Node {
                                                                                                        id: joint_153
                                                                                                        objectName: "joint_153"
                                                                                                        position: Qt.vector3d(-0.00457519, -0.0325792, -0.0246298)
                                                                                                        Node {
                                                                                                            id: joint_154
                                                                                                            objectName: "joint_154"
                                                                                                            position: Qt.vector3d(-0.00457518, -0.0325789, -0.0246299)
                                                                                                            Node {
                                                                                                                id: joint_155
                                                                                                                objectName: "joint_155"
                                                                                                                position: Qt.vector3d(-0.00457518, -0.0325792, -0.0246299)
                                                                                                            }
                                                                                                            Node {
                                                                                                                id: joint_156
                                                                                                                objectName: "joint_156"
                                                                                                                position: Qt.vector3d(0.127374, -0.0419538, 0.00095582)
                                                                                                                Node {
                                                                                                                    id: joint_157
                                                                                                                    objectName: "joint_157"
                                                                                                                    position: Qt.vector3d(0.00234559, -0.0304089, -0.0266274)
                                                                                                                    Node {
                                                                                                                        id: joint_158
                                                                                                                        objectName: "joint_158"
                                                                                                                        position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                        Node {
                                                                                                                            id: joint_159
                                                                                                                            objectName: "joint_159"
                                                                                                                            position: Qt.vector3d(0.0023456, -0.0304089, -0.0266274)
                                                                                                                            Node {
                                                                                                                                id: joint_160
                                                                                                                                objectName: "joint_160"
                                                                                                                                position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                                Node {
                                                                                                                                    id: joint_161
                                                                                                                                    objectName: "joint_161"
                                                                                                                                    position: Qt.vector3d(0.00234558, -0.030409, -0.0266275)
                                                                                                                                    Node {
                                                                                                                                        id: joint_162
                                                                                                                                        objectName: "joint_162"
                                                                                                                                        position: Qt.vector3d(0.0023456, -0.0304089, -0.0266273)
                                                                                                                                        Node {
                                                                                                                                            id: joint_163
                                                                                                                                            objectName: "joint_163"
                                                                                                                                            position: Qt.vector3d(0.0023456, -0.0304087, -0.0266275)
                                                                                                                                            Node {
                                                                                                                                                id: joint_164
                                                                                                                                                objectName: "joint_164"
                                                                                                                                                position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_165
                                                                                                                                                    objectName: "joint_165"
                                                                                                                                                    position: Qt.vector3d(0.00234559, -0.030409, -0.0266274)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_166
                                                                                                                                                        objectName: "joint_166"
                                                                                                                                                        position: Qt.vector3d(0.00234559, -0.0304087, -0.0266274)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_167
                                                                                                                                                            objectName: "joint_167"
                                                                                                                                                            position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_168
                                                                                                                                                                objectName: "joint_168"
                                                                                                                                                                position: Qt.vector3d(0.00234558, -0.0304089, -0.0266275)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_169
                                                                                                                                                                    objectName: "joint_169"
                                                                                                                                                                    position: Qt.vector3d(0.0023456, -0.0304087, -0.0266275)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_170
                                                                                                                                                                        objectName: "joint_170"
                                                                                                                                                                        position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_171
                                                                                                                                                                            objectName: "joint_171"
                                                                                                                                                                            position: Qt.vector3d(0.00234559, -0.030409, -0.0266275)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_172
                                                                                                                                                                                objectName: "joint_172"
                                                                                                                                                                                position: Qt.vector3d(0.00234559, -0.0304087, -0.0266275)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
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
                                                                                                                    id: joint_173
                                                                                                                    objectName: "joint_173"
                                                                                                                    position: Qt.vector3d(-0.0253721, -0.0396355, -0.127774)
                                                                                                                    Node {
                                                                                                                        id: joint_174
                                                                                                                        objectName: "joint_174"
                                                                                                                        position: Qt.vector3d(0.00850135, -0.0281805, -0.0209721)
                                                                                                                        Node {
                                                                                                                            id: joint_175
                                                                                                                            objectName: "joint_175"
                                                                                                                            position: Qt.vector3d(0.00850135, -0.0281808, -0.0209722)
                                                                                                                            Node {
                                                                                                                                id: joint_176
                                                                                                                                objectName: "joint_176"
                                                                                                                                position: Qt.vector3d(0.00850134, -0.0281805, -0.0209721)
                                                                                                                                Node {
                                                                                                                                    id: joint_177
                                                                                                                                    objectName: "joint_177"
                                                                                                                                    position: Qt.vector3d(0.00850135, -0.0281807, -0.0209722)
                                                                                                                                    Node {
                                                                                                                                        id: joint_178
                                                                                                                                        objectName: "joint_178"
                                                                                                                                        position: Qt.vector3d(0.00850135, -0.0281808, -0.020972)
                                                                                                                                        Node {
                                                                                                                                            id: joint_179
                                                                                                                                            objectName: "joint_179"
                                                                                                                                            position: Qt.vector3d(0.00850133, -0.0281807, -0.0209723)
                                                                                                                                            Node {
                                                                                                                                                id: joint_180
                                                                                                                                                objectName: "joint_180"
                                                                                                                                                position: Qt.vector3d(0.00850136, -0.0281807, -0.0209721)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_181
                                                                                                                                                    objectName: "joint_181"
                                                                                                                                                    position: Qt.vector3d(0.00850135, -0.0281807, -0.0209721)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_182
                                                                                                                                                        objectName: "joint_182"
                                                                                                                                                        position: Qt.vector3d(0.00850134, -0.0281804, -0.0209722)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_183
                                                                                                                                                            objectName: "joint_183"
                                                                                                                                                            position: Qt.vector3d(0.00850134, -0.0281807, -0.0209722)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_184
                                                                                                                                                                objectName: "joint_184"
                                                                                                                                                                position: Qt.vector3d(0.00850134, -0.0281807, -0.0209721)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_185
                                                                                                                                                                    objectName: "joint_185"
                                                                                                                                                                    position: Qt.vector3d(0.00850134, -0.0281807, -0.0209722)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_186
                                                                                                                                                                        objectName: "joint_186"
                                                                                                                                                                        position: Qt.vector3d(0.00850134, -0.0281808, -0.0209721)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_187
                                                                                                                                                                            objectName: "joint_187"
                                                                                                                                                                            position: Qt.vector3d(0.00850134, -0.0281804, -0.0209722)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_188
                                                                                                                                                                                objectName: "joint_188"
                                                                                                                                                                                position: Qt.vector3d(0.00850134, -0.0281807, -0.020972)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_189
                                                                                                                                                                                    objectName: "joint_189"
                                                                                                                                                                                    position: Qt.vector3d(0.00850134, -0.0281807, -0.0209723)
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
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
                                                                                                                id: joint_190
                                                                                                                objectName: "joint_190"
                                                                                                                position: Qt.vector3d(-0.0619373, -0.041954, 0.000955309)
                                                                                                                Node {
                                                                                                                    id: joint_191
                                                                                                                    objectName: "joint_191"
                                                                                                                    position: Qt.vector3d(-0.00144613, -0.0250045, -0.0275918)
                                                                                                                    Node {
                                                                                                                        id: joint_192
                                                                                                                        objectName: "joint_192"
                                                                                                                        position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275919)
                                                                                                                        Node {
                                                                                                                            id: joint_193
                                                                                                                            objectName: "joint_193"
                                                                                                                            position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275919)
                                                                                                                            Node {
                                                                                                                                id: joint_194
                                                                                                                                objectName: "joint_194"
                                                                                                                                position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275918)
                                                                                                                                Node {
                                                                                                                                    id: joint_195
                                                                                                                                    objectName: "joint_195"
                                                                                                                                    position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275918)
                                                                                                                                    Node {
                                                                                                                                        id: joint_196
                                                                                                                                        objectName: "joint_196"
                                                                                                                                        position: Qt.vector3d(-0.00144614, -0.0250048, -0.0275918)
                                                                                                                                        Node {
                                                                                                                                            id: joint_197
                                                                                                                                            objectName: "joint_197"
                                                                                                                                            position: Qt.vector3d(-0.00144614, -0.0250044, -0.0275918)
                                                                                                                                            Node {
                                                                                                                                                id: joint_198
                                                                                                                                                objectName: "joint_198"
                                                                                                                                                position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275919)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_199
                                                                                                                                                    objectName: "joint_199"
                                                                                                                                                    position: Qt.vector3d(-0.00144614, -0.0250047, -0.0275918)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_200
                                                                                                                                                        objectName: "joint_200"
                                                                                                                                                        position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275918)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_201
                                                                                                                                                            objectName: "joint_201"
                                                                                                                                                            position: Qt.vector3d(-0.00144614, -0.0250044, -0.0275918)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_202
                                                                                                                                                                objectName: "joint_202"
                                                                                                                                                                position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275919)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_203
                                                                                                                                                                    objectName: "joint_203"
                                                                                                                                                                    position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275918)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_204
                                                                                                                                                                        objectName: "joint_204"
                                                                                                                                                                        position: Qt.vector3d(-0.00144613, -0.0250047, -0.0275918)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_205
                                                                                                                                                                            objectName: "joint_205"
                                                                                                                                                                            position: Qt.vector3d(-0.00144614, -0.0250044, -0.0275919)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_206
                                                                                                                                                                                objectName: "joint_206"
                                                                                                                                                                                position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275918)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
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
                                                                                                                    position: Qt.vector3d(-0.0814087, -0.069258, -0.0919362)
                                                                                                                    Node {
                                                                                                                        id: joint_225
                                                                                                                        objectName: "joint_225"
                                                                                                                        position: Qt.vector3d(-0.00650999, -0.0263104, -0.0170406)
                                                                                                                        Node {
                                                                                                                            id: joint_226
                                                                                                                            objectName: "joint_226"
                                                                                                                            position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                            Node {
                                                                                                                                id: joint_227
                                                                                                                                objectName: "joint_227"
                                                                                                                                position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                                Node {
                                                                                                                                    id: joint_228
                                                                                                                                    objectName: "joint_228"
                                                                                                                                    position: Qt.vector3d(-0.00650997, -0.0263104, -0.0170407)
                                                                                                                                    Node {
                                                                                                                                        id: joint_229
                                                                                                                                        objectName: "joint_229"
                                                                                                                                        position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                                        Node {
                                                                                                                                            id: joint_230
                                                                                                                                            objectName: "joint_230"
                                                                                                                                            position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                                            Node {
                                                                                                                                                id: joint_231
                                                                                                                                                objectName: "joint_231"
                                                                                                                                                position: Qt.vector3d(-0.00650999, -0.0263104, -0.0170407)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_232
                                                                                                                                                    objectName: "joint_232"
                                                                                                                                                    position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_233
                                                                                                                                                        objectName: "joint_233"
                                                                                                                                                        position: Qt.vector3d(-0.00650999, -0.0263104, -0.0170407)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_234
                                                                                                                                                            objectName: "joint_234"
                                                                                                                                                            position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_235
                                                                                                                                                                objectName: "joint_235"
                                                                                                                                                                position: Qt.vector3d(-0.00650995, -0.0263101, -0.0170407)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_236
                                                                                                                                                                    objectName: "joint_236"
                                                                                                                                                                    position: Qt.vector3d(-0.00651, -0.0263104, -0.0170407)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_237
                                                                                                                                                                        objectName: "joint_237"
                                                                                                                                                                        position: Qt.vector3d(-0.00650997, -0.0263101, -0.0170407)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_238
                                                                                                                                                                            objectName: "joint_238"
                                                                                                                                                                            position: Qt.vector3d(-0.00651, -0.0263101, -0.0170407)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_239
                                                                                                                                                                                objectName: "joint_239"
                                                                                                                                                                                position: Qt.vector3d(-0.00650997, -0.0263102, -0.0170407)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_240
                                                                                                                                                                                    objectName: "joint_240"
                                                                                                                                                                                    position: Qt.vector3d(-0.00651, -0.0263102, -0.0170407)
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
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
                                                                                                                id: joint_207
                                                                                                                objectName: "joint_207"
                                                                                                                position: Qt.vector3d(-0.0791626, -0.0138302, -0.0758009)
                                                                                                                Node {
                                                                                                                    id: joint_208
                                                                                                                    objectName: "joint_208"
                                                                                                                    position: Qt.vector3d(-0.0120773, -0.0277661, -0.0224625)
                                                                                                                    Node {
                                                                                                                        id: joint_209
                                                                                                                        objectName: "joint_209"
                                                                                                                        position: Qt.vector3d(-0.0120773, -0.0277664, -0.0224626)
                                                                                                                        Node {
                                                                                                                            id: joint_210
                                                                                                                            objectName: "joint_210"
                                                                                                                            position: Qt.vector3d(-0.0120773, -0.0277661, -0.0224625)
                                                                                                                            Node {
                                                                                                                                id: joint_211
                                                                                                                                objectName: "joint_211"
                                                                                                                                position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224625)
                                                                                                                                Node {
                                                                                                                                    id: joint_212
                                                                                                                                    objectName: "joint_212"
                                                                                                                                    position: Qt.vector3d(-0.0120773, -0.0277664, -0.0224626)
                                                                                                                                    Node {
                                                                                                                                        id: joint_213
                                                                                                                                        objectName: "joint_213"
                                                                                                                                        position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224625)
                                                                                                                                        Node {
                                                                                                                                            id: joint_214
                                                                                                                                            objectName: "joint_214"
                                                                                                                                            position: Qt.vector3d(-0.0120773, -0.0277661, -0.0224625)
                                                                                                                                            Node {
                                                                                                                                                id: joint_215
                                                                                                                                                objectName: "joint_215"
                                                                                                                                                position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224625)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_216
                                                                                                                                                    objectName: "joint_216"
                                                                                                                                                    position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224626)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_217
                                                                                                                                                        objectName: "joint_217"
                                                                                                                                                        position: Qt.vector3d(-0.0120773, -0.0277661, -0.0224624)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_218
                                                                                                                                                            objectName: "joint_218"
                                                                                                                                                            position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224626)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_219
                                                                                                                                                                objectName: "joint_219"
                                                                                                                                                                position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224626)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_220
                                                                                                                                                                    objectName: "joint_220"
                                                                                                                                                                    position: Qt.vector3d(-0.0120773, -0.0277664, -0.0224625)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_221
                                                                                                                                                                        objectName: "joint_221"
                                                                                                                                                                        position: Qt.vector3d(-0.0120773, -0.027766, -0.0224625)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_222
                                                                                                                                                                            objectName: "joint_222"
                                                                                                                                                                            position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224625)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_223
                                                                                                                                                                                objectName: "joint_223"
                                                                                                                                                                                position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224626)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    position: Qt.vector3d(0.000451643, -0.197653, -0.117141)
                                                    Node {
                                                        id: joint_242
                                                        objectName: "joint_242"
                                                        position: Qt.vector3d(0.000712768, -0.0206762, -0.0144501)
                                                        Node {
                                                            id: joint_243
                                                            objectName: "joint_243"
                                                            position: Qt.vector3d(0.000712768, -0.0206762, -0.0144501)
                                                            Node {
                                                                id: joint_244
                                                                objectName: "joint_244"
                                                                position: Qt.vector3d(0.000712768, -0.0206759, -0.0144501)
                                                                Node {
                                                                    id: joint_245
                                                                    objectName: "joint_245"
                                                                    position: Qt.vector3d(0.000712767, -0.0206762, -0.0144501)
                                                                    Node {
                                                                        id: joint_246
                                                                        objectName: "joint_246"
                                                                        position: Qt.vector3d(0.000712768, -0.0206762, -0.0144501)
                                                                        Node {
                                                                            id: joint_247
                                                                            objectName: "joint_247"
                                                                            position: Qt.vector3d(0.000712768, -0.0206762, -0.0144501)
                                                                            Node {
                                                                                id: joint_248
                                                                                objectName: "joint_248"
                                                                                position: Qt.vector3d(0.000712767, -0.0206759, -0.0144501)
                                                                                Node {
                                                                                    id: joint_249
                                                                                    objectName: "joint_249"
                                                                                    position: Qt.vector3d(0.000712768, -0.0206762, -0.0144501)
                                                                                    Node {
                                                                                        id: joint_250
                                                                                        objectName: "joint_250"
                                                                                        position: Qt.vector3d(-0.00399876, -0.0176536, -0.0175726)
                                                                                        Node {
                                                                                            id: joint_251
                                                                                            objectName: "joint_251"
                                                                                            position: Qt.vector3d(-0.00404407, -0.0176236, -0.0176026)
                                                                                            Node {
                                                                                                id: joint_252
                                                                                                objectName: "joint_252"
                                                                                                position: Qt.vector3d(-0.00404407, -0.0176242, -0.0176027)
                                                                                                Node {
                                                                                                    id: joint_253
                                                                                                    objectName: "joint_253"
                                                                                                    position: Qt.vector3d(-0.00404407, -0.0176239, -0.0176026)
                                                                                                    Node {
                                                                                                        id: joint_254
                                                                                                        objectName: "joint_254"
                                                                                                        position: Qt.vector3d(-0.00404407, -0.0176242, -0.0176027)
                                                                                                        Node {
                                                                                                            id: joint_255
                                                                                                            objectName: "joint_255"
                                                                                                            position: Qt.vector3d(-0.00404407, -0.0176242, -0.0176026)
                                                                                                            Node {
                                                                                                                id: joint_256
                                                                                                                objectName: "joint_256"
                                                                                                                position: Qt.vector3d(-0.00404407, -0.0176239, -0.0176026)
                                                                                                                Node {
                                                                                                                    id: joint_257
                                                                                                                    objectName: "joint_257"
                                                                                                                    position: Qt.vector3d(-0.00404407, -0.0176244, -0.0176026)
                                                                                                                    Node {
                                                                                                                        id: joint_258
                                                                                                                        objectName: "joint_258"
                                                                                                                        position: Qt.vector3d(-0.00535102, -0.0162977, -0.018508)
                                                                                                                        Node {
                                                                                                                            id: joint_259
                                                                                                                            objectName: "joint_259"
                                                                                                                            position: Qt.vector3d(-0.0053551, -0.0162939, -0.0185106)
                                                                                                                            Node {
                                                                                                                                id: joint_260
                                                                                                                                objectName: "joint_260"
                                                                                                                                position: Qt.vector3d(-0.0053551, -0.0162939, -0.0185107)
                                                                                                                                Node {
                                                                                                                                    id: joint_261
                                                                                                                                    objectName: "joint_261"
                                                                                                                                    position: Qt.vector3d(-0.00535509, -0.0162939, -0.0185107)
                                                                                                                                    Node {
                                                                                                                                        id: joint_262
                                                                                                                                        objectName: "joint_262"
                                                                                                                                        position: Qt.vector3d(-0.0053551, -0.0162942, -0.0185107)
                                                                                                                                        Node {
                                                                                                                                            id: joint_263
                                                                                                                                            objectName: "joint_263"
                                                                                                                                            position: Qt.vector3d(-0.00535509, -0.0162939, -0.0185106)
                                                                                                                                            Node {
                                                                                                                                                id: joint_264
                                                                                                                                                objectName: "joint_264"
                                                                                                                                                position: Qt.vector3d(-0.0053551, -0.0162939, -0.0185107)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_265
                                                                                                                                                    objectName: "joint_265"
                                                                                                                                                    position: Qt.vector3d(-0.0053551, -0.0162939, -0.0185107)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_266
                                                                                                                                                        objectName: "joint_266"
                                                                                                                                                        position: Qt.vector3d(-0.0053551, -0.0162939, -0.0185106)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_267
                                                                                                                                                            objectName: "joint_267"
                                                                                                                                                            position: Qt.vector3d(-0.00535509, -0.0162939, -0.0185107)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_268
                                                                                                                                                                objectName: "joint_268"
                                                                                                                                                                position: Qt.vector3d(-0.0053551, -0.0162939, -0.0185107)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_269
                                                                                                                                                                    objectName: "joint_269"
                                                                                                                                                                    position: Qt.vector3d(-0.00535509, -0.0162941, -0.0185107)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_270
                                                                                                                                                                        objectName: "joint_270"
                                                                                                                                                                        position: Qt.vector3d(-0.0053551, -0.0162939, -0.0185107)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_271
                                                                                                                                                                            objectName: "joint_271"
                                                                                                                                                                            position: Qt.vector3d(-0.00535509, -0.0162941, -0.0185107)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_272
                                                                                                                                                                                objectName: "joint_272"
                                                                                                                                                                                position: Qt.vector3d(-0.0053551, -0.0162938, -0.0185106)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_273
                                                                                                                                                                                    objectName: "joint_273"
                                                                                                                                                                                    position: Qt.vector3d(-0.00535509, -0.0162939, -0.0185107)
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_660
                                                    objectName: "joint_660"
                                                    position: Qt.vector3d(-1.51679e-09, -0.0258955, -0.00894724)
                                                }
                                            }
                                            Node {
                                                id: joint_274
                                                objectName: "joint_274"
                                                position: Qt.vector3d(0.109057, 0.117897, -0.096007)
                                                Node {
                                                    id: joint_275
                                                    objectName: "joint_275"
                                                    position: Qt.vector3d(0.0103573, -0.032456, -0.0146896)
                                                    Node {
                                                        id: joint_276
                                                        objectName: "joint_276"
                                                        position: Qt.vector3d(0.0103573, -0.0324552, -0.0146896)
                                                        Node {
                                                            id: joint_277
                                                            objectName: "joint_277"
                                                            position: Qt.vector3d(0.0103573, -0.032456, -0.0146896)
                                                            Node {
                                                                id: joint_278
                                                                objectName: "joint_278"
                                                                position: Qt.vector3d(0.0103573, -0.0324554, -0.0146896)
                                                                Node {
                                                                    id: joint_279
                                                                    objectName: "joint_279"
                                                                    position: Qt.vector3d(0.0103573, -0.0324557, -0.0146896)
                                                                    Node {
                                                                        id: joint_280
                                                                        objectName: "joint_280"
                                                                        position: Qt.vector3d(0.0103573, -0.0324554, -0.0146896)
                                                                        Node {
                                                                            id: joint_281
                                                                            objectName: "joint_281"
                                                                            position: Qt.vector3d(0.0103573, -0.0324557, -0.0146896)
                                                                            Node {
                                                                                id: joint_282
                                                                                objectName: "joint_282"
                                                                                position: Qt.vector3d(0.0103794, -0.0324146, -0.0147487)
                                                                                Node {
                                                                                    id: joint_283
                                                                                    objectName: "joint_283"
                                                                                    position: Qt.vector3d(0.0122037, -0.0290219, -0.0196271)
                                                                                    Node {
                                                                                        id: joint_284
                                                                                        objectName: "joint_284"
                                                                                        position: Qt.vector3d(0.0122037, -0.0290217, -0.0196271)
                                                                                        Node {
                                                                                            id: joint_285
                                                                                            objectName: "joint_285"
                                                                                            position: Qt.vector3d(0.0122037, -0.0290219, -0.0196272)
                                                                                            Node {
                                                                                                id: joint_286
                                                                                                objectName: "joint_286"
                                                                                                position: Qt.vector3d(0.0122037, -0.0290219, -0.0196271)
                                                                                                Node {
                                                                                                    id: joint_287
                                                                                                    objectName: "joint_287"
                                                                                                    position: Qt.vector3d(0.0122037, -0.0290219, -0.0196272)
                                                                                                    Node {
                                                                                                        id: joint_288
                                                                                                        objectName: "joint_288"
                                                                                                        position: Qt.vector3d(0.0122037, -0.0290219, -0.0196271)
                                                                                                        Node {
                                                                                                            id: joint_289
                                                                                                            objectName: "joint_289"
                                                                                                            position: Qt.vector3d(0.0122037, -0.0290219, -0.0196271)
                                                                                                            Node {
                                                                                                                id: joint_290
                                                                                                                objectName: "joint_290"
                                                                                                                position: Qt.vector3d(0.0122037, -0.0290219, -0.0196271)
                                                                                                                Node {
                                                                                                                    id: joint_291
                                                                                                                    objectName: "joint_291"
                                                                                                                    position: Qt.vector3d(0.00698747, -0.0298206, -0.0209351)
                                                                                                                    Node {
                                                                                                                        id: joint_292
                                                                                                                        objectName: "joint_292"
                                                                                                                        position: Qt.vector3d(0.00697906, -0.0298222, -0.0209372)
                                                                                                                        Node {
                                                                                                                            id: joint_293
                                                                                                                            objectName: "joint_293"
                                                                                                                            position: Qt.vector3d(0.00697906, -0.0298221, -0.0209372)
                                                                                                                            Node {
                                                                                                                                id: joint_294
                                                                                                                                objectName: "joint_294"
                                                                                                                                position: Qt.vector3d(0.00697909, -0.0298218, -0.0209372)
                                                                                                                                Node {
                                                                                                                                    id: joint_295
                                                                                                                                    objectName: "joint_295"
                                                                                                                                    position: Qt.vector3d(0.00697909, -0.0298222, -0.0209372)
                                                                                                                                    Node {
                                                                                                                                        id: joint_296
                                                                                                                                        objectName: "joint_296"
                                                                                                                                        position: Qt.vector3d(0.00697906, -0.0298218, -0.0209372)
                                                                                                                                        Node {
                                                                                                                                            id: joint_297
                                                                                                                                            objectName: "joint_297"
                                                                                                                                            position: Qt.vector3d(0.00697902, -0.0298222, -0.0209372)
                                                                                                                                            Node {
                                                                                                                                                id: joint_298
                                                                                                                                                objectName: "joint_298"
                                                                                                                                                position: Qt.vector3d(0.00697909, -0.0298221, -0.0209372)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_299
                                                                                                                                                    objectName: "joint_299"
                                                                                                                                                    position: Qt.vector3d(0.00697909, -0.0298219, -0.0209372)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_300
                                                                                                                                                        objectName: "joint_300"
                                                                                                                                                        position: Qt.vector3d(0.00697909, -0.0298219, -0.0209372)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_301
                                                                                                                                                            objectName: "joint_301"
                                                                                                                                                            position: Qt.vector3d(0.00697906, -0.0298221, -0.0209372)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_302
                                                                                                                                                                objectName: "joint_302"
                                                                                                                                                                position: Qt.vector3d(0.00697909, -0.0298219, -0.0209372)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_303
                                                                                                                                                                    objectName: "joint_303"
                                                                                                                                                                    position: Qt.vector3d(0.00697902, -0.0298221, -0.0209372)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_304
                                                                                                                                                                        objectName: "joint_304"
                                                                                                                                                                        position: Qt.vector3d(0.00697913, -0.0298219, -0.0209372)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_305
                                                                                                                                                                            objectName: "joint_305"
                                                                                                                                                                            position: Qt.vector3d(0.00697906, -0.0298221, -0.0209372)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_306
                                                                                                                                                                                objectName: "joint_306"
                                                                                                                                                                                position: Qt.vector3d(0.00697909, -0.0298219, -0.0209372)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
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
                                                                                                                    id: joint_307
                                                                                                                    objectName: "joint_307"
                                                                                                                    position: Qt.vector3d(-0.0230801, -0.0625736, -0.0883806)
                                                                                                                    Node {
                                                                                                                        id: joint_308
                                                                                                                        objectName: "joint_308"
                                                                                                                        position: Qt.vector3d(-0.00107946, -0.0228951, -0.016557)
                                                                                                                        Node {
                                                                                                                            id: joint_309
                                                                                                                            objectName: "joint_309"
                                                                                                                            position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                            Node {
                                                                                                                                id: joint_310
                                                                                                                                objectName: "joint_310"
                                                                                                                                position: Qt.vector3d(-0.00107946, -0.0228953, -0.016557)
                                                                                                                                Node {
                                                                                                                                    id: joint_311
                                                                                                                                    objectName: "joint_311"
                                                                                                                                    position: Qt.vector3d(-0.00107946, -0.022895, -0.0165571)
                                                                                                                                    Node {
                                                                                                                                        id: joint_312
                                                                                                                                        objectName: "joint_312"
                                                                                                                                        position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                                        Node {
                                                                                                                                            id: joint_313
                                                                                                                                            objectName: "joint_313"
                                                                                                                                            position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                                            Node {
                                                                                                                                                id: joint_314
                                                                                                                                                objectName: "joint_314"
                                                                                                                                                position: Qt.vector3d(-0.00107942, -0.0228951, -0.016557)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_315
                                                                                                                                                    objectName: "joint_315"
                                                                                                                                                    position: Qt.vector3d(-0.00107946, -0.022895, -0.0165571)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_316
                                                                                                                                                        objectName: "joint_316"
                                                                                                                                                        position: Qt.vector3d(-0.00107946, -0.0228953, -0.016557)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_317
                                                                                                                                                            objectName: "joint_317"
                                                                                                                                                            position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_318
                                                                                                                                                                objectName: "joint_318"
                                                                                                                                                                position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_319
                                                                                                                                                                    objectName: "joint_319"
                                                                                                                                                                    position: Qt.vector3d(-0.00107946, -0.0228953, -0.016557)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_320
                                                                                                                                                                        objectName: "joint_320"
                                                                                                                                                                        position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_321
                                                                                                                                                                            objectName: "joint_321"
                                                                                                                                                                            position: Qt.vector3d(-0.00107946, -0.022895, -0.0165571)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_322
                                                                                                                                                                                objectName: "joint_322"
                                                                                                                                                                                position: Qt.vector3d(-0.00107942, -0.022895, -0.016557)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_323
                                                                                                                                                                                    objectName: "joint_323"
                                                                                                                                                                                    position: Qt.vector3d(-0.00107946, -0.0228951, -0.016557)
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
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
                                                                                                                    id: joint_324
                                                                                                                    objectName: "joint_324"
                                                                                                                    position: Qt.vector3d(0.0922927, -0.114575, -0.0482257)
                                                                                                                    Node {
                                                                                                                        id: joint_325
                                                                                                                        objectName: "joint_325"
                                                                                                                        position: Qt.vector3d(0.0115341, -0.0143161, -0.00602426)
                                                                                                                        Node {
                                                                                                                            id: joint_326
                                                                                                                            objectName: "joint_326"
                                                                                                                            position: Qt.vector3d(0.0115341, -0.014316, -0.00602426)
                                                                                                                            Node {
                                                                                                                                id: joint_327
                                                                                                                                objectName: "joint_327"
                                                                                                                                position: Qt.vector3d(0.0115341, -0.014316, -0.00602422)
                                                                                                                                Node {
                                                                                                                                    id: joint_328
                                                                                                                                    objectName: "joint_328"
                                                                                                                                    position: Qt.vector3d(0.0115341, -0.0143157, -0.00602429)
                                                                                                                                    Node {
                                                                                                                                        id: joint_329
                                                                                                                                        objectName: "joint_329"
                                                                                                                                        position: Qt.vector3d(0.0115341, -0.0143161, -0.00602426)
                                                                                                                                        Node {
                                                                                                                                            id: joint_330
                                                                                                                                            objectName: "joint_330"
                                                                                                                                            position: Qt.vector3d(0.0115341, -0.014316, -0.00602422)
                                                                                                                                            Node {
                                                                                                                                                id: joint_331
                                                                                                                                                objectName: "joint_331"
                                                                                                                                                position: Qt.vector3d(0.0115341, -0.0143159, -0.00602426)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_332
                                                                                                                                                    objectName: "joint_332"
                                                                                                                                                    position: Qt.vector3d(0.0115342, -0.014316, -0.00602429)
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_661
                                                    objectName: "joint_661"
                                                    position: Qt.vector3d(0.00690487, -0.0216375, -0.00979311)
                                                }
                                            }
                                            Node {
                                                id: joint_333
                                                objectName: "joint_333"
                                                position: Qt.vector3d(-0.109057, 0.117897, -0.0960073)
                                                Node {
                                                    id: joint_334
                                                    objectName: "joint_334"
                                                    position: Qt.vector3d(-0.0103573, -0.0324557, -0.0146895)
                                                    Node {
                                                        id: joint_335
                                                        objectName: "joint_335"
                                                        position: Qt.vector3d(-0.0103574, -0.0324554, -0.0146895)
                                                        Node {
                                                            id: joint_336
                                                            objectName: "joint_336"
                                                            position: Qt.vector3d(-0.0103574, -0.0324557, -0.0146895)
                                                            Node {
                                                                id: joint_337
                                                                objectName: "joint_337"
                                                                position: Qt.vector3d(-0.0103574, -0.0324557, -0.0146895)
                                                                Node {
                                                                    id: joint_338
                                                                    objectName: "joint_338"
                                                                    position: Qt.vector3d(-0.0103574, -0.0324557, -0.0146895)
                                                                    Node {
                                                                        id: joint_339
                                                                        objectName: "joint_339"
                                                                        position: Qt.vector3d(-0.0103573, -0.0324554, -0.0146895)
                                                                        Node {
                                                                            id: joint_340
                                                                            objectName: "joint_340"
                                                                            position: Qt.vector3d(-0.0103574, -0.0324557, -0.0146895)
                                                                            Node {
                                                                                id: joint_341
                                                                                objectName: "joint_341"
                                                                                position: Qt.vector3d(-0.0104311, -0.0323974, -0.0147356)
                                                                                Node {
                                                                                    id: joint_342
                                                                                    objectName: "joint_342"
                                                                                    position: Qt.vector3d(-0.016518, -0.0275642, -0.0185412)
                                                                                    Node {
                                                                                        id: joint_343
                                                                                        objectName: "joint_343"
                                                                                        position: Qt.vector3d(-0.016518, -0.027565, -0.0185412)
                                                                                        Node {
                                                                                            id: joint_344
                                                                                            objectName: "joint_344"
                                                                                            position: Qt.vector3d(-0.016518, -0.0275642, -0.0185412)
                                                                                            Node {
                                                                                                id: joint_345
                                                                                                objectName: "joint_345"
                                                                                                position: Qt.vector3d(-0.016518, -0.0275645, -0.0185412)
                                                                                                Node {
                                                                                                    id: joint_346
                                                                                                    objectName: "joint_346"
                                                                                                    position: Qt.vector3d(-0.016518, -0.0275647, -0.0185412)
                                                                                                    Node {
                                                                                                        id: joint_347
                                                                                                        objectName: "joint_347"
                                                                                                        position: Qt.vector3d(-0.016518, -0.0275645, -0.0185412)
                                                                                                        Node {
                                                                                                            id: joint_348
                                                                                                            objectName: "joint_348"
                                                                                                            position: Qt.vector3d(-0.016518, -0.0275647, -0.0185412)
                                                                                                            Node {
                                                                                                                id: joint_349
                                                                                                                objectName: "joint_349"
                                                                                                                position: Qt.vector3d(-0.016518, -0.0275642, -0.0185412)
                                                                                                                Node {
                                                                                                                    id: joint_350
                                                                                                                    objectName: "joint_350"
                                                                                                                    position: Qt.vector3d(-0.0101026, -0.0278705, -0.022305)
                                                                                                                    Node {
                                                                                                                        id: joint_351
                                                                                                                        objectName: "joint_351"
                                                                                                                        position: Qt.vector3d(-0.0100922, -0.027871, -0.0223111)
                                                                                                                        Node {
                                                                                                                            id: joint_352
                                                                                                                            objectName: "joint_352"
                                                                                                                            position: Qt.vector3d(-0.0100921, -0.027871, -0.0223111)
                                                                                                                            Node {
                                                                                                                                id: joint_353
                                                                                                                                objectName: "joint_353"
                                                                                                                                position: Qt.vector3d(-0.0100922, -0.0278709, -0.0223111)
                                                                                                                                Node {
                                                                                                                                    id: joint_354
                                                                                                                                    objectName: "joint_354"
                                                                                                                                    position: Qt.vector3d(-0.0100922, -0.027871, -0.0223111)
                                                                                                                                    Node {
                                                                                                                                        id: joint_355
                                                                                                                                        objectName: "joint_355"
                                                                                                                                        position: Qt.vector3d(-0.0100922, -0.0278709, -0.0223112)
                                                                                                                                        Node {
                                                                                                                                            id: joint_356
                                                                                                                                            objectName: "joint_356"
                                                                                                                                            position: Qt.vector3d(-0.0100921, -0.0278707, -0.0223111)
                                                                                                                                            Node {
                                                                                                                                                id: joint_357
                                                                                                                                                objectName: "joint_357"
                                                                                                                                                position: Qt.vector3d(-0.0100922, -0.0278711, -0.0223111)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_358
                                                                                                                                                    objectName: "joint_358"
                                                                                                                                                    position: Qt.vector3d(-0.0100922, -0.0278707, -0.0223111)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_359
                                                                                                                                                        objectName: "joint_359"
                                                                                                                                                        position: Qt.vector3d(-0.0100921, -0.0278711, -0.0223111)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_360
                                                                                                                                                            objectName: "joint_360"
                                                                                                                                                            position: Qt.vector3d(-0.0100922, -0.0278707, -0.0223111)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_361
                                                                                                                                                                objectName: "joint_361"
                                                                                                                                                                position: Qt.vector3d(-0.0100922, -0.0278709, -0.0223111)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_362
                                                                                                                                                                    objectName: "joint_362"
                                                                                                                                                                    position: Qt.vector3d(-0.0100921, -0.0278711, -0.0223111)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_363
                                                                                                                                                                        objectName: "joint_363"
                                                                                                                                                                        position: Qt.vector3d(-0.0100921, -0.0278707, -0.0223111)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_364
                                                                                                                                                                            objectName: "joint_364"
                                                                                                                                                                            position: Qt.vector3d(-0.0100921, -0.0278711, -0.0223111)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_365
                                                                                                                                                                                objectName: "joint_365"
                                                                                                                                                                                position: Qt.vector3d(-0.0100922, -0.0278707, -0.0223111)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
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
                                                                                                                    id: joint_366
                                                                                                                    objectName: "joint_366"
                                                                                                                    position: Qt.vector3d(-0.00140405, -0.216727, -0.240554)
                                                                                                                    Node {
                                                                                                                        id: joint_367
                                                                                                                        objectName: "joint_367"
                                                                                                                        position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300653)
                                                                                                                        Node {
                                                                                                                            id: joint_368
                                                                                                                            objectName: "joint_368"
                                                                                                                            position: Qt.vector3d(-0.000172172, -0.0270853, -0.0300655)
                                                                                                                            Node {
                                                                                                                                id: joint_369
                                                                                                                                objectName: "joint_369"
                                                                                                                                position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300654)
                                                                                                                                Node {
                                                                                                                                    id: joint_370
                                                                                                                                    objectName: "joint_370"
                                                                                                                                    position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300654)
                                                                                                                                    Node {
                                                                                                                                        id: joint_371
                                                                                                                                        objectName: "joint_371"
                                                                                                                                        position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300654)
                                                                                                                                        Node {
                                                                                                                                            id: joint_372
                                                                                                                                            objectName: "joint_372"
                                                                                                                                            position: Qt.vector3d(-0.000172138, -0.0270853, -0.0300655)
                                                                                                                                            Node {
                                                                                                                                                id: joint_373
                                                                                                                                                objectName: "joint_373"
                                                                                                                                                position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300655)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_374
                                                                                                                                                    objectName: "joint_374"
                                                                                                                                                    position: Qt.vector3d(-0.000172172, -0.0270852, -0.0300654)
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
                                                                                                                    id: joint_375
                                                                                                                    objectName: "joint_375"
                                                                                                                    position: Qt.vector3d(-0.0969392, -0.0857307, 0.00570992)
                                                                                                                    Node {
                                                                                                                        id: joint_376
                                                                                                                        objectName: "joint_376"
                                                                                                                        position: Qt.vector3d(-0.012114, -0.0107107, 0.000717538)
                                                                                                                        Node {
                                                                                                                            id: joint_377
                                                                                                                            objectName: "joint_377"
                                                                                                                            position: Qt.vector3d(-0.012114, -0.0107107, 0.00071747)
                                                                                                                            Node {
                                                                                                                                id: joint_378
                                                                                                                                objectName: "joint_378"
                                                                                                                                position: Qt.vector3d(-0.012114, -0.0107109, 0.000717538)
                                                                                                                                Node {
                                                                                                                                    id: joint_379
                                                                                                                                    objectName: "joint_379"
                                                                                                                                    position: Qt.vector3d(-0.012114, -0.0107107, 0.000717504)
                                                                                                                                    Node {
                                                                                                                                        id: joint_380
                                                                                                                                        objectName: "joint_380"
                                                                                                                                        position: Qt.vector3d(-0.012114, -0.0107107, 0.000717504)
                                                                                                                                        Node {
                                                                                                                                            id: joint_381
                                                                                                                                            objectName: "joint_381"
                                                                                                                                            position: Qt.vector3d(-0.0121141, -0.0107106, 0.000717572)
                                                                                                                                            Node {
                                                                                                                                                id: joint_382
                                                                                                                                                objectName: "joint_382"
                                                                                                                                                position: Qt.vector3d(-0.012114, -0.0107107, 0.00071747)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_383
                                                                                                                                                    objectName: "joint_383"
                                                                                                                                                    position: Qt.vector3d(-0.0121141, -0.0107107, 0.000717538)
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_662
                                                    objectName: "joint_662"
                                                    position: Qt.vector3d(-0.00690491, -0.0216372, -0.00979296)
                                                }
                                            }
                                            Node {
                                                id: joint_387
                                                objectName: "joint_387"
                                                position: Qt.vector3d(6.78571e-07, 0.327309, 0.134967)
                                                Node {
                                                    id: joint_388
                                                    objectName: "joint_388"
                                                    position: Qt.vector3d(2.32143e-07, -0.0792678, 0.0432788)
                                                    Node {
                                                        id: joint_389
                                                        objectName: "joint_389"
                                                        position: Qt.vector3d(-5.35714e-07, -0.0885778, 0.00422341)
                                                        Node {
                                                            id: joint_411
                                                            objectName: "joint_411"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_410
                                                        objectName: "joint_410"
                                                    }
                                                }
                                                Node {
                                                    id: joint_409
                                                    objectName: "joint_409"
                                                }
                                            }
                                            Node {
                                                id: joint_390
                                                objectName: "joint_390"
                                                position: Qt.vector3d(0.0533721, 0.19687, 0.176531)
                                                Node {
                                                    id: joint_412
                                                    objectName: "joint_412"
                                                }
                                            }
                                            Node {
                                                id: joint_391
                                                objectName: "joint_391"
                                                position: Qt.vector3d(-0.0659243, 0.214507, 0.167402)
                                                Node {
                                                    id: joint_413
                                                    objectName: "joint_413"
                                                }
                                            }
                                            Node {
                                                id: joint_392
                                                objectName: "joint_392"
                                                position: Qt.vector3d(0.116091, 0.233758, 0.126707)
                                                Node {
                                                    id: joint_393
                                                    objectName: "joint_393"
                                                    position: Qt.vector3d(0.0170029, -0.0891672, -0.00228268)
                                                    Node {
                                                        id: joint_415
                                                        objectName: "joint_415"
                                                    }
                                                }
                                                Node {
                                                    id: joint_414
                                                    objectName: "joint_414"
                                                }
                                            }
                                            Node {
                                                id: joint_394
                                                objectName: "joint_394"
                                                position: Qt.vector3d(0.13451, 0.238022, 0.0818734)
                                                Node {
                                                    id: joint_395
                                                    objectName: "joint_395"
                                                    position: Qt.vector3d(0.0181847, -0.102006, -0.0117354)
                                                    Node {
                                                        id: joint_396
                                                        objectName: "joint_396"
                                                        position: Qt.vector3d(-0.0140241, -0.10256, -0.00073357)
                                                        Node {
                                                            id: joint_418
                                                            objectName: "joint_418"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_417
                                                        objectName: "joint_417"
                                                    }
                                                }
                                                Node {
                                                    id: joint_416
                                                    objectName: "joint_416"
                                                }
                                            }
                                            Node {
                                                id: joint_397
                                                objectName: "joint_397"
                                                position: Qt.vector3d(0.112607, 0.0816089, -0.0045678)
                                                Node {
                                                    id: joint_398
                                                    objectName: "joint_398"
                                                    position: Qt.vector3d(-0.00802243, -0.125975, 0.0143878)
                                                    Node {
                                                        id: joint_420
                                                        objectName: "joint_420"
                                                    }
                                                }
                                                Node {
                                                    id: joint_419
                                                    objectName: "joint_419"
                                                }
                                            }
                                            Node {
                                                id: joint_399
                                                objectName: "joint_399"
                                                position: Qt.vector3d(-0.116091, 0.233759, 0.126707)
                                                Node {
                                                    id: joint_400
                                                    objectName: "joint_400"
                                                    position: Qt.vector3d(-0.0170029, -0.0891669, -0.0022825)
                                                    Node {
                                                        id: joint_422
                                                        objectName: "joint_422"
                                                    }
                                                }
                                                Node {
                                                    id: joint_421
                                                    objectName: "joint_421"
                                                }
                                            }
                                            Node {
                                                id: joint_401
                                                objectName: "joint_401"
                                                position: Qt.vector3d(-0.13451, 0.238022, 0.0818734)
                                                Node {
                                                    id: joint_402
                                                    objectName: "joint_402"
                                                    position: Qt.vector3d(-0.0181847, -0.102006, -0.011736)
                                                    Node {
                                                        id: joint_403
                                                        objectName: "joint_403"
                                                        position: Qt.vector3d(0.014024, -0.102559, -0.000733356)
                                                        Node {
                                                            id: joint_425
                                                            objectName: "joint_425"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_424
                                                        objectName: "joint_424"
                                                    }
                                                }
                                                Node {
                                                    id: joint_423
                                                    objectName: "joint_423"
                                                }
                                            }
                                            Node {
                                                id: joint_404
                                                objectName: "joint_404"
                                                position: Qt.vector3d(-0.112607, 0.0816089, -0.00456782)
                                                Node {
                                                    id: joint_405
                                                    objectName: "joint_405"
                                                    position: Qt.vector3d(0.00802237, -0.125975, 0.0143876)
                                                    Node {
                                                        id: joint_427
                                                        objectName: "joint_427"
                                                    }
                                                }
                                                Node {
                                                    id: joint_426
                                                    objectName: "joint_426"
                                                }
                                            }
                                        }
                                        Node {
                                            id: shoulder_helper_l
                                            objectName: "shoulder_helper_l"
                                            position: Qt.vector3d(0.0477005, 0.0871983, -1.55228e-05)
                                        }
                                        Node {
                                            id: shoulder_helper_r
                                            objectName: "shoulder_helper_r"
                                            position: Qt.vector3d(-0.0477006, 0.0871985, -1.55228e-05)
                                        }
                                        Node {
                                            id: joint_384
                                            objectName: "joint_384"
                                            position: Qt.vector3d(-3.57143e-07, 0.0327606, 0.0672044)
                                            Node {
                                                id: joint_406
                                                objectName: "joint_406"
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_022
                                        objectName: "joint_022"
                                        position: Qt.vector3d(0.031985, 0.299076, -0.123868)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_024
                                                objectName: "joint_024"
                                                position: Qt.vector3d(0.141732, -0.0403873, -0.00737472)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_027
                                                        objectName: "joint_027"
                                                        position: Qt.vector3d(0.211228, -0.164377, 0.000514763)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.140818, -0.109585, 0.000343178)
                                                            Node {
                                                                id: joint_032
                                                                objectName: "joint_032"
                                                                position: Qt.vector3d(0.194986, -0.151471, 0.0168634)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.12999, -0.100981, 0.0112423)
                                                                    Node {
                                                                        id: joint_039
                                                                        objectName: "joint_039"
                                                                        position: Qt.vector3d(0.0838137, -0.0527378, 0.00856382)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.0111113, -0.0174442, 0.02591)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0311309, -0.0475725, 0.0466262)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0261516, -0.0270556, 0.0129761)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.109388, -0.071426, 0.0407306)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0441593, -0.0331305, 0.00175073)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0293124, -0.0232428, 0.00238668)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.113262, -0.0712671, 0.0115727)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0429379, -0.032261, 0.000743917)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0357005, -0.0276179, -3.60182e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.103578, -0.0737974, -0.0193173)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0402183, -0.0347576, -9.50268e-05)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0324734, -0.0259627, 0.0014313)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0840577, -0.0763518, -0.043212)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0361616, -0.0318525, -0.000800073)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0210095, -0.0170502, 0.000602441)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_038
                                                                    objectName: "joint_038"
                                                                    position: Qt.vector3d(0.12999, -0.10098, 0.0112421)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_033
                                                                objectName: "joint_033"
                                                                position: Qt.vector3d(0.103992, -0.0807847, 0.00899383)
                                                            }
                                                            Node {
                                                                id: joint_034
                                                                objectName: "joint_034"
                                                                position: Qt.vector3d(0.168988, -0.131275, 0.014615)
                                                            }
                                                            Node {
                                                                id: joint_035
                                                                objectName: "joint_035"
                                                                position: Qt.vector3d(0.233983, -0.181765, 0.0202361)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.140819, -0.109585, 0.000343178)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_028
                                                        objectName: "joint_028"
                                                        position: Qt.vector3d(0.112655, -0.0876675, 0.000274539)
                                                    }
                                                    Node {
                                                        id: joint_029
                                                        objectName: "joint_029"
                                                        position: Qt.vector3d(0.183064, -0.14246, 0.000446132)
                                                    }
                                                    Node {
                                                        id: joint_030
                                                        objectName: "joint_030"
                                                        position: Qt.vector3d(0.253473, -0.197252, 0.000617717)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_041
                                                objectName: "joint_041"
                                                position: Qt.vector3d(0.141732, -0.0403878, -0.00737448)
                                                Node {
                                                    id: joint_042
                                                    objectName: "joint_042"
                                                    position: Qt.vector3d(1.53269e-07, 0, 2.38419e-07)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_040
                                        objectName: "joint_040"
                                        position: Qt.vector3d(0.138079, 0.22243, 0.0439741)
                                    }
                                    Node {
                                        id: joint_056
                                        objectName: "joint_056"
                                        position: Qt.vector3d(-0.0319854, 0.299076, -0.123868)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_058
                                                objectName: "joint_058"
                                                position: Qt.vector3d(-0.141732, -0.0403873, -0.00737471)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_061
                                                        objectName: "joint_061"
                                                        position: Qt.vector3d(-0.211228, -0.164377, 0.000514771)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.140818, -0.109585, 0.000343178)
                                                            Node {
                                                                id: joint_066
                                                                objectName: "joint_066"
                                                                position: Qt.vector3d(-0.194985, -0.151471, 0.0168635)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.12999, -0.100981, 0.0112423)
                                                                    Node {
                                                                        id: joint_073
                                                                        objectName: "joint_073"
                                                                        position: Qt.vector3d(-0.0838137, -0.0527379, 0.0085638)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.0111113, -0.0174443, 0.02591)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0311308, -0.0475724, 0.0466261)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0261517, -0.0270559, 0.0129762)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.109388, -0.0714257, 0.0407306)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0441596, -0.0331306, 0.00175075)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0293123, -0.0232428, 0.00238668)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.113262, -0.0712674, 0.0115727)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0429378, -0.032261, 0.000743917)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0357003, -0.0276177, -3.60182e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.103578, -0.0737974, -0.0193173)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0402182, -0.0347576, -9.50353e-05)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0324736, -0.025963, 0.0014313)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0840578, -0.0763523, -0.043212)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0361614, -0.0318523, -0.000800065)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0210095, -0.0170502, 0.00060245)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_072
                                                                    objectName: "joint_072"
                                                                    position: Qt.vector3d(-0.12999, -0.100981, 0.0112426)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_067
                                                                objectName: "joint_067"
                                                                position: Qt.vector3d(-0.103992, -0.0807847, 0.00899385)
                                                            }
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(-0.168987, -0.131275, 0.014615)
                                                            }
                                                            Node {
                                                                id: joint_069
                                                                objectName: "joint_069"
                                                                position: Qt.vector3d(-0.233982, -0.181765, 0.0202362)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.140818, -0.109585, 0.000343212)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_062
                                                        objectName: "joint_062"
                                                        position: Qt.vector3d(-0.112655, -0.0876677, 0.000274548)
                                                    }
                                                    Node {
                                                        id: joint_063
                                                        objectName: "joint_063"
                                                        position: Qt.vector3d(-0.183064, -0.14246, 0.000446132)
                                                    }
                                                    Node {
                                                        id: joint_064
                                                        objectName: "joint_064"
                                                        position: Qt.vector3d(-0.253473, -0.197252, 0.000617725)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_075
                                                objectName: "joint_075"
                                                position: Qt.vector3d(-0.141732, -0.0403876, -0.00737471)
                                                Node {
                                                    id: joint_076
                                                    objectName: "joint_076"
                                                    position: Qt.vector3d(0, 0, 8.51495e-09)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_074
                                        objectName: "joint_074"
                                        position: Qt.vector3d(-0.138079, 0.222431, 0.043974)
                                    }
                                    Node {
                                        id: joint_090
                                        objectName: "joint_090"
                                        position: Qt.vector3d(0.0871987, 0.140661, 0.0151554)
                                        Node {
                                            id: joint_092
                                            objectName: "joint_092"
                                            position: Qt.vector3d(0.00164322, -0.000658853, 0.0064831)
                                        }
                                        Node {
                                            id: joint_093
                                            objectName: "joint_093"
                                            position: Qt.vector3d(0.0285823, -0.0114577, 0.112697)
                                        }
                                        Node {
                                            id: joint_094
                                            objectName: "joint_094"
                                            position: Qt.vector3d(0.0332074, 0.0706986, 0.119874)
                                        }
                                        Node {
                                            id: joint_095
                                            objectName: "joint_095"
                                            position: Qt.vector3d(0.116649, -0.0324282, 0.0882301)
                                        }
                                    }
                                    Node {
                                        id: joint_091
                                        objectName: "joint_091"
                                        position: Qt.vector3d(-0.0871986, 0.140661, 0.0151555)
                                        Node {
                                            id: joint_096
                                            objectName: "joint_096"
                                            position: Qt.vector3d(-0.00164451, -0.000659125, 0.00648269)
                                        }
                                        Node {
                                            id: joint_097
                                            objectName: "joint_097"
                                            position: Qt.vector3d(-0.0285744, -0.0114585, 0.112696)
                                        }
                                        Node {
                                            id: joint_098
                                            objectName: "joint_098"
                                            position: Qt.vector3d(-0.033207, 0.0706986, 0.119875)
                                        }
                                        Node {
                                            id: joint_099
                                            objectName: "joint_099"
                                            position: Qt.vector3d(-0.116656, -0.0324285, 0.0882311)
                                        }
                                    }
                                    Node {
                                        id: joint_385
                                        objectName: "joint_385"
                                        position: Qt.vector3d(0.0791888, 0.225814, -0.214309)
                                        Node {
                                            id: joint_407
                                            objectName: "joint_407"
                                        }
                                    }
                                    Node {
                                        id: joint_386
                                        objectName: "joint_386"
                                        position: Qt.vector3d(-0.0791889, 0.225814, -0.214308)
                                        Node {
                                            id: joint_408
                                            objectName: "joint_408"
                                        }
                                    }
                                    Node {
                                        id: joint_428
                                        objectName: "joint_428"
                                        position: Qt.vector3d(0.0871987, 0.230828, 0.0151554)
                                    }
                                    Node {
                                        id: joint_429
                                        objectName: "joint_429"
                                        position: Qt.vector3d(-0.0871986, 0.230828, 0.0151555)
                                    }
                                }
                            }
                            Node {
                                id: joint_440
                                objectName: "joint_440"
                                position: Qt.vector3d(1.35095e-09, 0.130484, 0.153844)
                                Node {
                                    id: joint_460
                                    objectName: "joint_460"
                                    position: Qt.vector3d(9.39896e-10, -0.0461172, 0.0134274)
                                    Node {
                                        id: joint_480
                                        objectName: "joint_480"
                                        position: Qt.vector3d(5.71719e-10, -0.0435765, 0.00308328)
                                        Node {
                                            id: joint_500
                                            objectName: "joint_500"
                                            position: Qt.vector3d(3.35484e-10, -0.0428885, -0.00588654)
                                            Node {
                                                id: joint_520
                                                objectName: "joint_520"
                                                position: Qt.vector3d(2.03509e-10, -0.0437598, -0.0112812)
                                                Node {
                                                    id: joint_540
                                                    objectName: "joint_540"
                                                    position: Qt.vector3d(1.4811e-10, -0.0458969, -0.0118855)
                                                    Node {
                                                        id: joint_560
                                                        objectName: "joint_560"
                                                        position: Qt.vector3d(1.41606e-10, -0.0490061, -0.0108453)
                                                        Node {
                                                            id: joint_580
                                                            objectName: "joint_580"
                                                            position: Qt.vector3d(1.56312e-10, -0.052794, 0.00452593)
                                                            Node {
                                                                id: joint_600
                                                                objectName: "joint_600"
                                                                position: Qt.vector3d(1.64546e-10, -0.0569673, 0.00164344)
                                                                Node {
                                                                    id: joint_620
                                                                    objectName: "joint_620"
                                                                    position: Qt.vector3d(1.38625e-10, -0.0612318, 0.000644548)
                                                                    Node {
                                                                        id: joint_640
                                                                        objectName: "joint_640"
                                                                        position: Qt.vector3d(5.08652e-11, -0.0652949, 0.00437604)
                                                                    }
                                                                }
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
                                id: joint_441
                                objectName: "joint_441"
                                position: Qt.vector3d(0.0630192, 0.131201, 0.149646)
                                Node {
                                    id: joint_461
                                    objectName: "joint_461"
                                    position: Qt.vector3d(0.00672042, -0.0462479, 0.0128552)
                                    Node {
                                        id: joint_481
                                        objectName: "joint_481"
                                        position: Qt.vector3d(0.00650315, -0.0437172, 0.000749094)
                                        Node {
                                            id: joint_501
                                            objectName: "joint_501"
                                            position: Qt.vector3d(0.00587277, -0.0430351, -0.00839012)
                                            Node {
                                                id: joint_521
                                                objectName: "joint_521"
                                                position: Qt.vector3d(0.0049731, -0.0439093, -0.0116671)
                                                Node {
                                                    id: joint_541
                                                    objectName: "joint_541"
                                                    position: Qt.vector3d(0.0039479, -0.0460469, -0.0122601)
                                                    Node {
                                                        id: joint_561
                                                        objectName: "joint_561"
                                                        position: Qt.vector3d(0.002941, -0.0491563, 0.011637)
                                                        Node {
                                                            id: joint_581
                                                            objectName: "joint_581"
                                                            position: Qt.vector3d(0.00209613, -0.0529449, 0.00746131)
                                                            Node {
                                                                id: joint_601
                                                                objectName: "joint_601"
                                                                position: Qt.vector3d(0.00155712, -0.0571195, 0.00165892)
                                                                Node {
                                                                    id: joint_621
                                                                    objectName: "joint_621"
                                                                    position: Qt.vector3d(0.00146778, -0.0613891, 0.00057447)
                                                                    Node {
                                                                        id: joint_641
                                                                        objectName: "joint_641"
                                                                        position: Qt.vector3d(0.00197183, -0.0654599, 0.00408207)
                                                                    }
                                                                }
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
                                id: joint_442
                                objectName: "joint_442"
                                position: Qt.vector3d(0.11987, 0.132866, 0.126595)
                                Node {
                                    id: joint_462
                                    objectName: "joint_462"
                                    position: Qt.vector3d(0.012783, -0.0465516, 0.0111699)
                                    Node {
                                        id: joint_482
                                        objectName: "joint_482"
                                        position: Qt.vector3d(0.0123697, -0.0440437, -0.00225208)
                                        Node {
                                            id: joint_502
                                            objectName: "joint_502"
                                            position: Qt.vector3d(0.0111707, -0.0433752, -0.008723)
                                            Node {
                                                id: joint_522
                                                objectName: "joint_522"
                                                position: Qt.vector3d(0.00945938, -0.0442554, -0.012793)
                                                Node {
                                                    id: joint_542
                                                    objectName: "joint_542"
                                                    position: Qt.vector3d(0.00750937, -0.0463952, 0.0131205)
                                                    Node {
                                                        id: joint_562
                                                        objectName: "joint_562"
                                                        position: Qt.vector3d(0.0055941, -0.0495048, 0.0103993)
                                                        Node {
                                                            id: joint_582
                                                            objectName: "joint_582"
                                                            position: Qt.vector3d(0.00398707, -0.0532942, 0.00635775)
                                                            Node {
                                                                id: joint_602
                                                                objectName: "joint_602"
                                                                position: Qt.vector3d(0.00296184, -0.0574735, 0.000519156)
                                                                Node {
                                                                    id: joint_622
                                                                    objectName: "joint_622"
                                                                    position: Qt.vector3d(0.00279186, -0.0617533, 0.000336851)
                                                                    Node {
                                                                        id: joint_642
                                                                        objectName: "joint_642"
                                                                        position: Qt.vector3d(0.00375066, -0.0658432, 0.00324622)
                                                                    }
                                                                }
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
                                id: joint_443
                                objectName: "joint_443"
                                position: Qt.vector3d(0.164986, 0.134219, 0.0918309)
                                Node {
                                    id: joint_463
                                    objectName: "joint_463"
                                    position: Qt.vector3d(0.0175943, -0.0467984, 0.00847142)
                                    Node {
                                        id: joint_483
                                        objectName: "joint_483"
                                        position: Qt.vector3d(0.0170255, -0.0443092, 0.000823302)
                                        Node {
                                            id: joint_503
                                            objectName: "joint_503"
                                            position: Qt.vector3d(0.0153751, -0.0436512, -0.0078733)
                                            Node {
                                                id: joint_523
                                                objectName: "joint_523"
                                                position: Qt.vector3d(0.0130197, -0.044537, -0.00997806)
                                                Node {
                                                    id: joint_543
                                                    objectName: "joint_543"
                                                    position: Qt.vector3d(0.0103357, -0.0466784, 0.0132758)
                                                    Node {
                                                        id: joint_563
                                                        objectName: "joint_563"
                                                        position: Qt.vector3d(0.00769961, -0.0497882, 0.0103277)
                                                        Node {
                                                            id: joint_583
                                                            objectName: "joint_583"
                                                            position: Qt.vector3d(0.00548777, -0.0535782, 0.00669175)
                                                            Node {
                                                                id: joint_603
                                                                objectName: "joint_603"
                                                                position: Qt.vector3d(0.00407663, -0.0577613, 0.000137959)
                                                                Node {
                                                                    id: joint_623
                                                                    objectName: "joint_623"
                                                                    position: Qt.vector3d(0.00384266, -0.0620492, 0.00084774)
                                                                    Node {
                                                                        id: joint_643
                                                                        objectName: "joint_643"
                                                                        position: Qt.vector3d(0.00516232, -0.0661548, 0.00199553)
                                                                    }
                                                                }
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
                                id: joint_444
                                objectName: "joint_444"
                                position: Qt.vector3d(0.193953, 0.133776, 0.0553879)
                                Node {
                                    id: joint_464
                                    objectName: "joint_464"
                                    position: Qt.vector3d(0.0206833, -0.0467176, 0.00494383)
                                    Node {
                                        id: joint_484
                                        objectName: "joint_484"
                                        position: Qt.vector3d(0.0200146, -0.044222, -0.000983694)
                                        Node {
                                            id: joint_504
                                            objectName: "joint_504"
                                            position: Qt.vector3d(0.0180745, -0.0435607, -0.0157951)
                                            Node {
                                                id: joint_524
                                                objectName: "joint_524"
                                                position: Qt.vector3d(0.0153056, -0.0444449, -0.00753818)
                                                Node {
                                                    id: joint_544
                                                    objectName: "joint_544"
                                                    position: Qt.vector3d(0.0121504, -0.0465855, 0.0100688)
                                                    Node {
                                                        id: joint_564
                                                        objectName: "joint_564"
                                                        position: Qt.vector3d(0.00905144, -0.0496953, 0.0108349)
                                                        Node {
                                                            id: joint_584
                                                            objectName: "joint_584"
                                                            position: Qt.vector3d(0.00645123, -0.0534852, 0.00746438)
                                                            Node {
                                                                id: joint_604
                                                                objectName: "joint_604"
                                                                position: Qt.vector3d(0.00479232, -0.0576671, 0.000665286)
                                                                Node {
                                                                    id: joint_624
                                                                    objectName: "joint_624"
                                                                    position: Qt.vector3d(0.00451735, -0.0619523, -0.000218574)
                                                                    Node {
                                                                        id: joint_644
                                                                        objectName: "joint_644"
                                                                        position: Qt.vector3d(0.00606871, -0.0660524, 0.000508428)
                                                                    }
                                                                }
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
                                id: joint_445
                                objectName: "joint_445"
                                position: Qt.vector3d(0.203934, 0.130484, -0.000481291)
                                Node {
                                    id: joint_465
                                    objectName: "joint_465"
                                    position: Qt.vector3d(0.0217477, -0.0461172, 0.000867471)
                                    Node {
                                        id: joint_485
                                        objectName: "joint_485"
                                        position: Qt.vector3d(0.0210446, -0.0435765, -0.00499867)
                                        Node {
                                            id: joint_505
                                            objectName: "joint_505"
                                            position: Qt.vector3d(0.0190047, -0.0428885, -0.0192353)
                                            Node {
                                                id: joint_525
                                                objectName: "joint_525"
                                                position: Qt.vector3d(0.0160933, -0.0437598, -0.0056798)
                                                Node {
                                                    id: joint_545
                                                    objectName: "joint_545"
                                                    position: Qt.vector3d(0.0127757, -0.0458969, 0.00412633)
                                                    Node {
                                                        id: joint_565
                                                        objectName: "joint_565"
                                                        position: Qt.vector3d(0.00951723, -0.0490061, 0.0102362)
                                                        Node {
                                                            id: joint_585
                                                            objectName: "joint_585"
                                                            position: Qt.vector3d(0.00678325, -0.052794, 0.00753085)
                                                            Node {
                                                                id: joint_605
                                                                objectName: "joint_605"
                                                                position: Qt.vector3d(0.00503898, -0.0569673, 0.000928669)
                                                                Node {
                                                                    id: joint_625
                                                                    objectName: "joint_625"
                                                                    position: Qt.vector3d(0.00474981, -0.0612318, -0.000422817)
                                                                    Node {
                                                                        id: joint_645
                                                                        objectName: "joint_645"
                                                                        position: Qt.vector3d(0.006381, -0.0652949, -0.00102432)
                                                                    }
                                                                }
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
                                id: joint_446
                                objectName: "joint_446"
                                position: Qt.vector3d(0.193953, 0.121522, -0.0746901)
                                Node {
                                    id: joint_466
                                    objectName: "joint_466"
                                    position: Qt.vector3d(0.0206833, -0.0442667, -0.00394246)
                                    Node {
                                        id: joint_486
                                        objectName: "joint_486"
                                        position: Qt.vector3d(0.0200146, -0.0417713, -0.00976152)
                                        Node {
                                            id: joint_506
                                            objectName: "joint_506"
                                            position: Qt.vector3d(0.0180745, -0.0411099, -0.00685473)
                                            Node {
                                                id: joint_526
                                                objectName: "joint_526"
                                                position: Qt.vector3d(0.0153056, -0.0419938, -0.00259171)
                                                Node {
                                                    id: joint_546
                                                    objectName: "joint_546"
                                                    position: Qt.vector3d(0.0121504, -0.044135, -0.00163811)
                                                    Node {
                                                        id: joint_566
                                                        objectName: "joint_566"
                                                        position: Qt.vector3d(0.00905144, -0.0472445, -0.000717725)
                                                        Node {
                                                            id: joint_586
                                                            objectName: "joint_586"
                                                            position: Qt.vector3d(0.00645127, -0.0510347, -1.49863e-06)
                                                            Node {
                                                                id: joint_606
                                                                objectName: "joint_606"
                                                                position: Qt.vector3d(0.00479232, -0.055216, 0.000339636)
                                                                Node {
                                                                    id: joint_626
                                                                    objectName: "joint_626"
                                                                    position: Qt.vector3d(0.00451735, -0.0595014, 0.000165267)
                                                                    Node {
                                                                        id: joint_646
                                                                        objectName: "joint_646"
                                                                        position: Qt.vector3d(0.00606871, -0.0636018, -0.000787147)
                                                                    }
                                                                }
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
                                id: joint_447
                                objectName: "joint_447"
                                position: Qt.vector3d(0.164986, 0.11091, -0.129942)
                                Node {
                                    id: joint_467
                                    objectName: "joint_467"
                                    position: Qt.vector3d(0.0175943, -0.0421366, -0.00843131)
                                    Node {
                                        id: joint_487
                                        objectName: "joint_487"
                                        position: Qt.vector3d(0.0170255, -0.0396475, -0.00831527)
                                        Node {
                                            id: joint_507
                                            objectName: "joint_507"
                                            position: Qt.vector3d(0.0153751, -0.0389896, -0.00723803)
                                            Node {
                                                id: joint_527
                                                objectName: "joint_527"
                                                position: Qt.vector3d(0.0130197, -0.0398753, -0.0055292)
                                                Node {
                                                    id: joint_547
                                                    objectName: "joint_547"
                                                    position: Qt.vector3d(0.0103357, -0.0420166, -0.00351831)
                                                    Node {
                                                        id: joint_567
                                                        objectName: "joint_567"
                                                        position: Qt.vector3d(0.00769961, -0.0451265, -0.00153497)
                                                        Node {
                                                            id: joint_587
                                                            objectName: "joint_587"
                                                            position: Qt.vector3d(0.00548777, -0.0489165, 9.11781e-05)
                                                            Node {
                                                                id: joint_607
                                                                objectName: "joint_607"
                                                                position: Qt.vector3d(0.00407663, -0.0530998, 0.0010307)
                                                                Node {
                                                                    id: joint_627
                                                                    objectName: "joint_627"
                                                                    position: Qt.vector3d(0.00384266, -0.0573874, 0.000953896)
                                                                    Node {
                                                                        id: joint_647
                                                                        objectName: "joint_647"
                                                                        position: Qt.vector3d(0.00516232, -0.0614929, -0.000468748)
                                                                    }
                                                                }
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
                                id: joint_448
                                objectName: "joint_448"
                                position: Qt.vector3d(0.11987, 0.100784, -0.166167)
                                Node {
                                    id: joint_468
                                    objectName: "joint_468"
                                    position: Qt.vector3d(0.012783, -0.0401352, -0.0120948)
                                    Node {
                                        id: joint_488
                                        objectName: "joint_488"
                                        position: Qt.vector3d(0.0123697, -0.0376276, -0.0118776)
                                        Node {
                                            id: joint_508
                                            objectName: "joint_508"
                                            position: Qt.vector3d(0.0111707, -0.0369587, -0.0103228)
                                            Node {
                                                id: joint_528
                                                objectName: "joint_528"
                                                position: Qt.vector3d(0.00945938, -0.0378389, -0.00788478)
                                                Node {
                                                    id: joint_548
                                                    objectName: "joint_548"
                                                    position: Qt.vector3d(0.00750937, -0.039979, -0.00501771)
                                                    Node {
                                                        id: joint_568
                                                        objectName: "joint_568"
                                                        position: Qt.vector3d(0.0055941, -0.0430886, -0.00217584)
                                                        Node {
                                                            id: joint_588
                                                            objectName: "joint_588"
                                                            position: Qt.vector3d(0.00398707, -0.0468777, 0.00018658)
                                                            Node {
                                                                id: joint_608
                                                                objectName: "joint_608"
                                                                position: Qt.vector3d(0.00296184, -0.0510574, 0.00161522)
                                                                Node {
                                                                    id: joint_628
                                                                    objectName: "joint_628"
                                                                    position: Qt.vector3d(0.00279186, -0.055337, 0.00165594)
                                                                    Node {
                                                                        id: joint_648
                                                                        objectName: "joint_648"
                                                                        position: Qt.vector3d(0.00375065, -0.0594267, -0.000145606)
                                                                    }
                                                                }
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
                                id: joint_449
                                objectName: "joint_449"
                                position: Qt.vector3d(0.0630192, 0.0934873, -0.189309)
                                Node {
                                    id: joint_469
                                    objectName: "joint_469"
                                    position: Qt.vector3d(0.00672043, -0.0387051, -0.014494)
                                    Node {
                                        id: joint_489
                                        objectName: "joint_489"
                                        position: Qt.vector3d(0.00650314, -0.0361745, -0.0141974)
                                        Node {
                                            id: joint_509
                                            objectName: "joint_509"
                                            position: Qt.vector3d(0.00587277, -0.0354922, -0.0123243)
                                            Node {
                                                id: joint_529
                                                objectName: "joint_529"
                                                position: Qt.vector3d(0.00497309, -0.0363665, -0.00940854)
                                                Node {
                                                    id: joint_549
                                                    objectName: "joint_549"
                                                    position: Qt.vector3d(0.00394791, -0.0385042, -0.00598373)
                                                    Node {
                                                        id: joint_569
                                                        objectName: "joint_569"
                                                        position: Qt.vector3d(0.00294099, -0.0416136, -0.00258364)
                                                        Node {
                                                            id: joint_589
                                                            objectName: "joint_589"
                                                            position: Qt.vector3d(0.00209614, -0.045402, 0.000257952)
                                                            Node {
                                                                id: joint_609
                                                                objectName: "joint_609"
                                                                position: Qt.vector3d(0.00155713, -0.0495768, 0.00200737)
                                                                Node {
                                                                    id: joint_629
                                                                    objectName: "joint_629"
                                                                    position: Qt.vector3d(0.00146777, -0.0538461, 0.0021309)
                                                                    Node {
                                                                        id: joint_649
                                                                        objectName: "joint_649"
                                                                        position: Qt.vector3d(0.00197183, -0.0579175, 9.47544e-05)
                                                                    }
                                                                }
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
                                id: joint_450
                                objectName: "joint_450"
                                position: Qt.vector3d(-9.99519e-09, 0.0908288, -0.197262)
                                Node {
                                    id: joint_470
                                    objectName: "joint_470"
                                    position: Qt.vector3d(-2.70065e-10, -0.0381859, -0.0153292)
                                    Node {
                                        id: joint_490
                                        objectName: "joint_490"
                                        position: Qt.vector3d(-5.99126e-10, -0.0356456, -0.0150027)
                                        Node {
                                            id: joint_510
                                            objectName: "joint_510"
                                            position: Qt.vector3d(-7.21866e-10, -0.0349577, -0.0130178)
                                            Node {
                                                id: joint_530
                                                objectName: "joint_530"
                                                position: Qt.vector3d(-6.91861e-10, -0.0358287, -0.00993563)
                                                Node {
                                                    id: joint_550
                                                    objectName: "joint_550"
                                                    position: Qt.vector3d(-5.62681e-10, -0.0379659, -0.00631724)
                                                    Node {
                                                        id: joint_570
                                                        objectName: "joint_570"
                                                        position: Qt.vector3d(-3.87898e-10, -0.0410753, -0.00272351)
                                                        Node {
                                                            id: joint_590
                                                            objectName: "joint_590"
                                                            position: Qt.vector3d(-2.21082e-10, -0.044863, 0.000284399)
                                                            Node {
                                                                id: joint_610
                                                                objectName: "joint_610"
                                                                position: Qt.vector3d(-1.15805e-10, -0.049036, 0.00214555)
                                                                Node {
                                                                    id: joint_630
                                                                    objectName: "joint_630"
                                                                    position: Qt.vector3d(-1.25636e-10, -0.053301, 0.00229893)
                                                                    Node {
                                                                        id: joint_650
                                                                        objectName: "joint_650"
                                                                        position: Qt.vector3d(-3.04149e-10, -0.0573641, 0.000183514)
                                                                    }
                                                                }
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
                                id: joint_451
                                objectName: "joint_451"
                                position: Qt.vector3d(-0.0630192, 0.0934873, -0.189309)
                                Node {
                                    id: joint_471
                                    objectName: "joint_471"
                                    position: Qt.vector3d(-0.00672042, -0.0387051, -0.014494)
                                    Node {
                                        id: joint_491
                                        objectName: "joint_491"
                                        position: Qt.vector3d(-0.00650314, -0.0361745, -0.0141974)
                                        Node {
                                            id: joint_511
                                            objectName: "joint_511"
                                            position: Qt.vector3d(-0.00587278, -0.0354922, -0.0123243)
                                            Node {
                                                id: joint_531
                                                objectName: "joint_531"
                                                position: Qt.vector3d(-0.0049731, -0.0363665, -0.00940854)
                                                Node {
                                                    id: joint_551
                                                    objectName: "joint_551"
                                                    position: Qt.vector3d(-0.00394791, -0.0385042, -0.00598373)
                                                    Node {
                                                        id: joint_571
                                                        objectName: "joint_571"
                                                        position: Qt.vector3d(-0.002941, -0.0416136, -0.00258364)
                                                        Node {
                                                            id: joint_591
                                                            objectName: "joint_591"
                                                            position: Qt.vector3d(-0.00209614, -0.045402, 0.000257952)
                                                            Node {
                                                                id: joint_611
                                                                objectName: "joint_611"
                                                                position: Qt.vector3d(-0.00155713, -0.0495768, 0.00200737)
                                                                Node {
                                                                    id: joint_631
                                                                    objectName: "joint_631"
                                                                    position: Qt.vector3d(-0.00146777, -0.0538461, 0.0021309)
                                                                    Node {
                                                                        id: joint_651
                                                                        objectName: "joint_651"
                                                                        position: Qt.vector3d(-0.00197182, -0.0579175, 9.47544e-05)
                                                                    }
                                                                }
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
                                id: joint_452
                                objectName: "joint_452"
                                position: Qt.vector3d(-0.11987, 0.100784, -0.166167)
                                Node {
                                    id: joint_472
                                    objectName: "joint_472"
                                    position: Qt.vector3d(-0.012783, -0.0401352, -0.0120947)
                                    Node {
                                        id: joint_492
                                        objectName: "joint_492"
                                        position: Qt.vector3d(-0.0123697, -0.0376276, -0.0118776)
                                        Node {
                                            id: joint_512
                                            objectName: "joint_512"
                                            position: Qt.vector3d(-0.0111707, -0.0369587, -0.0103228)
                                            Node {
                                                id: joint_532
                                                objectName: "joint_532"
                                                position: Qt.vector3d(-0.00945939, -0.0378389, -0.00788481)
                                                Node {
                                                    id: joint_552
                                                    objectName: "joint_552"
                                                    position: Qt.vector3d(-0.00750937, -0.039979, -0.00501769)
                                                    Node {
                                                        id: joint_572
                                                        objectName: "joint_572"
                                                        position: Qt.vector3d(-0.0055941, -0.0430886, -0.00217582)
                                                        Node {
                                                            id: joint_592
                                                            objectName: "joint_592"
                                                            position: Qt.vector3d(-0.00398706, -0.0468777, 0.000186563)
                                                            Node {
                                                                id: joint_612
                                                                objectName: "joint_612"
                                                                position: Qt.vector3d(-0.00296186, -0.0510574, 0.00161525)
                                                                Node {
                                                                    id: joint_632
                                                                    objectName: "joint_632"
                                                                    position: Qt.vector3d(-0.00279186, -0.055337, 0.00165592)
                                                                    Node {
                                                                        id: joint_652
                                                                        objectName: "joint_652"
                                                                        position: Qt.vector3d(-0.00375066, -0.0594267, -0.000145606)
                                                                    }
                                                                }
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
                                id: joint_453
                                objectName: "joint_453"
                                position: Qt.vector3d(-0.164986, 0.11091, -0.129942)
                                Node {
                                    id: joint_473
                                    objectName: "joint_473"
                                    position: Qt.vector3d(-0.0175943, -0.0421366, -0.00843133)
                                    Node {
                                        id: joint_493
                                        objectName: "joint_493"
                                        position: Qt.vector3d(-0.0170255, -0.0396475, -0.00831526)
                                        Node {
                                            id: joint_513
                                            objectName: "joint_513"
                                            position: Qt.vector3d(-0.0153751, -0.0389896, -0.00723803)
                                            Node {
                                                id: joint_533
                                                objectName: "joint_533"
                                                position: Qt.vector3d(-0.0130197, -0.0398753, -0.00552918)
                                                Node {
                                                    id: joint_553
                                                    objectName: "joint_553"
                                                    position: Qt.vector3d(-0.0103358, -0.0420166, -0.00351831)
                                                    Node {
                                                        id: joint_573
                                                        objectName: "joint_573"
                                                        position: Qt.vector3d(-0.00769959, -0.0451265, -0.00153497)
                                                        Node {
                                                            id: joint_593
                                                            objectName: "joint_593"
                                                            position: Qt.vector3d(-0.00548775, -0.0489165, 9.11781e-05)
                                                            Node {
                                                                id: joint_613
                                                                objectName: "joint_613"
                                                                position: Qt.vector3d(-0.00407662, -0.0530998, 0.00103068)
                                                                Node {
                                                                    id: joint_633
                                                                    objectName: "joint_633"
                                                                    position: Qt.vector3d(-0.00384266, -0.0573874, 0.000953896)
                                                                    Node {
                                                                        id: joint_653
                                                                        objectName: "joint_653"
                                                                        position: Qt.vector3d(-0.00516238, -0.0614929, -0.000468748)
                                                                    }
                                                                }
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
                                id: joint_454
                                objectName: "joint_454"
                                position: Qt.vector3d(-0.193953, 0.121522, -0.07469)
                                Node {
                                    id: joint_474
                                    objectName: "joint_474"
                                    position: Qt.vector3d(-0.0206833, -0.0442667, -0.00394247)
                                    Node {
                                        id: joint_494
                                        objectName: "joint_494"
                                        position: Qt.vector3d(-0.0200146, -0.0417713, -0.00976147)
                                        Node {
                                            id: joint_514
                                            objectName: "joint_514"
                                            position: Qt.vector3d(-0.0180745, -0.0411099, -0.00685481)
                                            Node {
                                                id: joint_534
                                                objectName: "joint_534"
                                                position: Qt.vector3d(-0.0153056, -0.0419938, -0.0025917)
                                                Node {
                                                    id: joint_554
                                                    objectName: "joint_554"
                                                    position: Qt.vector3d(-0.0121504, -0.044135, -0.0016381)
                                                    Node {
                                                        id: joint_574
                                                        objectName: "joint_574"
                                                        position: Qt.vector3d(-0.00905144, -0.0472445, -0.000717717)
                                                        Node {
                                                            id: joint_594
                                                            objectName: "joint_594"
                                                            position: Qt.vector3d(-0.00645127, -0.0510347, -1.50715e-06)
                                                            Node {
                                                                id: joint_614
                                                                objectName: "joint_614"
                                                                position: Qt.vector3d(-0.00479232, -0.055216, 0.000339627)
                                                                Node {
                                                                    id: joint_634
                                                                    objectName: "joint_634"
                                                                    position: Qt.vector3d(-0.00451735, -0.0595014, 0.00016525)
                                                                    Node {
                                                                        id: joint_654
                                                                        objectName: "joint_654"
                                                                        position: Qt.vector3d(-0.00606871, -0.0636018, -0.000787139)
                                                                    }
                                                                }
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
                                id: joint_455
                                objectName: "joint_455"
                                position: Qt.vector3d(-0.203934, 0.130484, -0.000481254)
                                Node {
                                    id: joint_475
                                    objectName: "joint_475"
                                    position: Qt.vector3d(-0.0217477, -0.0461172, 0.000867473)
                                    Node {
                                        id: joint_495
                                        objectName: "joint_495"
                                        position: Qt.vector3d(-0.0210446, -0.0435765, -0.00499863)
                                        Node {
                                            id: joint_515
                                            objectName: "joint_515"
                                            position: Qt.vector3d(-0.0190047, -0.0428885, -0.0192353)
                                            Node {
                                                id: joint_535
                                                objectName: "joint_535"
                                                position: Qt.vector3d(-0.0160933, -0.0437598, -0.00567987)
                                                Node {
                                                    id: joint_555
                                                    objectName: "joint_555"
                                                    position: Qt.vector3d(-0.0127757, -0.0458969, 0.00412634)
                                                    Node {
                                                        id: joint_575
                                                        objectName: "joint_575"
                                                        position: Qt.vector3d(-0.00951723, -0.0490061, 0.0102362)
                                                        Node {
                                                            id: joint_595
                                                            objectName: "joint_595"
                                                            position: Qt.vector3d(-0.00678325, -0.052794, 0.00753087)
                                                            Node {
                                                                id: joint_615
                                                                objectName: "joint_615"
                                                                position: Qt.vector3d(-0.00503898, -0.0569673, 0.000928666)
                                                                Node {
                                                                    id: joint_635
                                                                    objectName: "joint_635"
                                                                    position: Qt.vector3d(-0.00474981, -0.0612318, -0.000422814)
                                                                    Node {
                                                                        id: joint_655
                                                                        objectName: "joint_655"
                                                                        position: Qt.vector3d(-0.006381, -0.0652949, -0.00102432)
                                                                    }
                                                                }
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
                                id: joint_456
                                objectName: "joint_456"
                                position: Qt.vector3d(-0.193953, 0.133776, 0.0553879)
                                Node {
                                    id: joint_476
                                    objectName: "joint_476"
                                    position: Qt.vector3d(-0.0206833, -0.0467176, 0.00494383)
                                    Node {
                                        id: joint_496
                                        objectName: "joint_496"
                                        position: Qt.vector3d(-0.0200146, -0.044222, -0.000983655)
                                        Node {
                                            id: joint_516
                                            objectName: "joint_516"
                                            position: Qt.vector3d(-0.0180745, -0.0435607, -0.0157951)
                                            Node {
                                                id: joint_536
                                                objectName: "joint_536"
                                                position: Qt.vector3d(-0.0153056, -0.0444449, -0.00753822)
                                                Node {
                                                    id: joint_556
                                                    objectName: "joint_556"
                                                    position: Qt.vector3d(-0.0121504, -0.0465855, 0.0100687)
                                                    Node {
                                                        id: joint_576
                                                        objectName: "joint_576"
                                                        position: Qt.vector3d(-0.00905144, -0.0496953, 0.0108348)
                                                        Node {
                                                            id: joint_596
                                                            objectName: "joint_596"
                                                            position: Qt.vector3d(-0.00645127, -0.0534852, 0.00746441)
                                                            Node {
                                                                id: joint_616
                                                                objectName: "joint_616"
                                                                position: Qt.vector3d(-0.00479232, -0.0576671, 0.000665286)
                                                                Node {
                                                                    id: joint_636
                                                                    objectName: "joint_636"
                                                                    position: Qt.vector3d(-0.00451735, -0.0619523, -0.000218562)
                                                                    Node {
                                                                        id: joint_656
                                                                        objectName: "joint_656"
                                                                        position: Qt.vector3d(-0.00606871, -0.0660524, 0.000508415)
                                                                    }
                                                                }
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
                                id: joint_457
                                objectName: "joint_457"
                                position: Qt.vector3d(-0.164986, 0.134219, 0.0918309)
                                Node {
                                    id: joint_477
                                    objectName: "joint_477"
                                    position: Qt.vector3d(-0.0175943, -0.0467984, 0.00847143)
                                    Node {
                                        id: joint_497
                                        objectName: "joint_497"
                                        position: Qt.vector3d(-0.0170254, -0.0443092, 0.00082331)
                                        Node {
                                            id: joint_517
                                            objectName: "joint_517"
                                            position: Qt.vector3d(-0.0153751, -0.0436512, -0.00787329)
                                            Node {
                                                id: joint_537
                                                objectName: "joint_537"
                                                position: Qt.vector3d(-0.0130197, -0.044537, -0.00997812)
                                                Node {
                                                    id: joint_557
                                                    objectName: "joint_557"
                                                    position: Qt.vector3d(-0.0103358, -0.0466784, 0.0132759)
                                                    Node {
                                                        id: joint_577
                                                        objectName: "joint_577"
                                                        position: Qt.vector3d(-0.00769961, -0.0497882, 0.0103278)
                                                        Node {
                                                            id: joint_597
                                                            objectName: "joint_597"
                                                            position: Qt.vector3d(-0.00548773, -0.0535782, 0.00669175)
                                                            Node {
                                                                id: joint_617
                                                                objectName: "joint_617"
                                                                position: Qt.vector3d(-0.00407663, -0.0577613, 0.000137968)
                                                                Node {
                                                                    id: joint_637
                                                                    objectName: "joint_637"
                                                                    position: Qt.vector3d(-0.00384266, -0.0620492, 0.000847714)
                                                                    Node {
                                                                        id: joint_657
                                                                        objectName: "joint_657"
                                                                        position: Qt.vector3d(-0.00516234, -0.0661548, 0.00199554)
                                                                    }
                                                                }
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
                                id: joint_458
                                objectName: "joint_458"
                                position: Qt.vector3d(-0.11987, 0.132866, 0.126595)
                                Node {
                                    id: joint_478
                                    objectName: "joint_478"
                                    position: Qt.vector3d(-0.012783, -0.0465516, 0.0111699)
                                    Node {
                                        id: joint_498
                                        objectName: "joint_498"
                                        position: Qt.vector3d(-0.0123697, -0.0440437, -0.00225208)
                                        Node {
                                            id: joint_518
                                            objectName: "joint_518"
                                            position: Qt.vector3d(-0.0111707, -0.0433752, -0.008723)
                                            Node {
                                                id: joint_538
                                                objectName: "joint_538"
                                                position: Qt.vector3d(-0.00945939, -0.0442554, -0.0127931)
                                                Node {
                                                    id: joint_558
                                                    objectName: "joint_558"
                                                    position: Qt.vector3d(-0.00750937, -0.0463952, 0.0131205)
                                                    Node {
                                                        id: joint_578
                                                        objectName: "joint_578"
                                                        position: Qt.vector3d(-0.0055941, -0.0495048, 0.0103993)
                                                        Node {
                                                            id: joint_598
                                                            objectName: "joint_598"
                                                            position: Qt.vector3d(-0.00398707, -0.0532942, 0.00635777)
                                                            Node {
                                                                id: joint_618
                                                                objectName: "joint_618"
                                                                position: Qt.vector3d(-0.00296184, -0.0574735, 0.000519139)
                                                                Node {
                                                                    id: joint_638
                                                                    objectName: "joint_638"
                                                                    position: Qt.vector3d(-0.00279186, -0.0617533, 0.000336868)
                                                                    Node {
                                                                        id: joint_658
                                                                        objectName: "joint_658"
                                                                        position: Qt.vector3d(-0.00375066, -0.0658432, 0.00324622)
                                                                    }
                                                                }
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
                                id: joint_459
                                objectName: "joint_459"
                                position: Qt.vector3d(-0.0630192, 0.131201, 0.149646)
                                Node {
                                    id: joint_479
                                    objectName: "joint_479"
                                    position: Qt.vector3d(-0.00672041, -0.0462479, 0.0128552)
                                    Node {
                                        id: joint_499
                                        objectName: "joint_499"
                                        position: Qt.vector3d(-0.00650314, -0.0437172, 0.000749111)
                                        Node {
                                            id: joint_519
                                            objectName: "joint_519"
                                            position: Qt.vector3d(-0.00587278, -0.0430351, -0.00839015)
                                            Node {
                                                id: joint_539
                                                objectName: "joint_539"
                                                position: Qt.vector3d(-0.0049731, -0.0439093, -0.0116671)
                                                Node {
                                                    id: joint_559
                                                    objectName: "joint_559"
                                                    position: Qt.vector3d(-0.00394791, -0.0460469, -0.0122601)
                                                    Node {
                                                        id: joint_579
                                                        objectName: "joint_579"
                                                        position: Qt.vector3d(-0.00294099, -0.0491563, 0.011637)
                                                        Node {
                                                            id: joint_599
                                                            objectName: "joint_599"
                                                            position: Qt.vector3d(-0.00209614, -0.0529449, 0.00746131)
                                                            Node {
                                                                id: joint_619
                                                                objectName: "joint_619"
                                                                position: Qt.vector3d(-0.00155713, -0.0571195, 0.00165893)
                                                                Node {
                                                                    id: joint_639
                                                                    objectName: "joint_639"
                                                                    position: Qt.vector3d(-0.00146776, -0.0613891, 0.000574453)
                                                                    Node {
                                                                        id: joint_659
                                                                        objectName: "joint_659"
                                                                        position: Qt.vector3d(-0.00197184, -0.0654599, 0.00408207)
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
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
                id: joint_004
                objectName: "joint_004"
                position: Qt.vector3d(0.230974, 0, -0.0324215)
                Node {
                    id: joint_005
                    objectName: "joint_005"
                    position: Qt.vector3d(0, 0.272619, 0)
                    Node {
                        id: joint_006
                        objectName: "joint_006"
                        position: Qt.vector3d(-0.0370832, -0.29134, 0.252672)
                    }
                }
            }
            Node {
                id: joint_007
                objectName: "joint_007"
                position: Qt.vector3d(-0.230974, 0, -0.0324215)
                Node {
                    id: joint_008
                    objectName: "joint_008"
                    position: Qt.vector3d(0, 0.272619, 0)
                    Node {
                        id: joint_009
                        objectName: "joint_009"
                        position: Qt.vector3d(0.0371997, -0.29134, 0.252716)
                    }
                }
            }
        }
        Model {
            id: part_0
            objectName: "part_0"
            source: "meshes/part_0_mesh.mesh"
            skin: skin860
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget,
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
            skin: skin860
            materials: [
                part_1_material
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin860
            materials: [
                part_2_material
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin860
            materials: [
                part_4_material
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin860
            materials: [
                part_5_material
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin860
            materials: [
                part_6_material
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin860
            materials: [
                part_7_material
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin860
            materials: [
                part_10_material
            ]
        }
        Model {
            id: cutout_11
            objectName: "cutout_11"
            source: "meshes/cutout_11_mesh.mesh"
            skin: skin860
            materials: [
                cutout_11_material
            ]
        }
        Model {
            id: cutout_12
            objectName: "cutout_12"
            source: "meshes/cutout_12_mesh.mesh"
            skin: skin860
            materials: [
                cutout_12_material
            ]
            morphTargets: [
                blink_morphtarget727,
                happy_eyes_morphtarget728,
                focus_eyes_morphtarget729,
                talk_open_morphtarget730,
                laugh_morphtarget731,
                smile_morphtarget732,
                talk_wide_morphtarget733,
                talk_round_morphtarget734
            ]
        }
        Model {
            id: cutout_13
            objectName: "cutout_13"
            source: "meshes/cutout_13_mesh.mesh"
            skin: skin860
            materials: [
                cutout_13_material
            ]
            morphTargets: [
                blink_morphtarget739,
                happy_eyes_morphtarget740,
                focus_eyes_morphtarget741,
                talk_open_morphtarget742,
                laugh_morphtarget743,
                smile_morphtarget744,
                talk_wide_morphtarget745,
                talk_round_morphtarget746
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin860
            materials: [
                part_14_material
            ]
        }
        Model {
            id: blend_15
            objectName: "blend_15"
            source: "meshes/blend_15_mesh.mesh"
            skin: skin860
            materials: [
                blend_15_material
            ]
        }
        Model {
            id: blend_16
            objectName: "blend_16"
            source: "meshes/blend_16_mesh.mesh"
            skin: skin860
            materials: [
                blend_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin860
            materials: [
                part_17_material
            ]
            morphTargets: [
                blink_morphtarget763,
                happy_eyes_morphtarget764,
                focus_eyes_morphtarget765,
                talk_open_morphtarget766,
                laugh_morphtarget767,
                smile_morphtarget768,
                talk_wide_morphtarget769,
                talk_round_morphtarget770
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin860
            materials: [
                part_18_material
            ]
            morphTargets: [
                blink_morphtarget775,
                happy_eyes_morphtarget776,
                focus_eyes_morphtarget777,
                talk_open_morphtarget778,
                laugh_morphtarget779,
                smile_morphtarget780,
                talk_wide_morphtarget781,
                talk_round_morphtarget782
            ]
        }
        Model {
            id: part_19
            objectName: "part_19"
            source: "meshes/part_19_mesh.mesh"
            skin: skin860
            materials: [
                part_19_material
            ]
            morphTargets: [
                blink_morphtarget787,
                happy_eyes_morphtarget788,
                focus_eyes_morphtarget789,
                talk_open_morphtarget790,
                laugh_morphtarget791,
                smile_morphtarget792,
                talk_wide_morphtarget793,
                talk_round_morphtarget794
            ]
        }
        Model {
            id: part_20
            objectName: "part_20"
            source: "meshes/part_20_mesh.mesh"
            skin: skin860
            materials: [
                part_20_material
            ]
            morphTargets: [
                blink_morphtarget799,
                happy_eyes_morphtarget800,
                focus_eyes_morphtarget801,
                talk_open_morphtarget802,
                laugh_morphtarget803,
                smile_morphtarget804,
                talk_wide_morphtarget805,
                talk_round_morphtarget806
            ]
        }
        Model {
            id: cutout_21
            objectName: "cutout_21"
            source: "meshes/cutout_21_mesh.mesh"
            skin: skin860
            materials: [
                cutout_21_material
            ]
            morphTargets: [
                blink_morphtarget811,
                happy_eyes_morphtarget812,
                focus_eyes_morphtarget813,
                talk_open_morphtarget814,
                laugh_morphtarget815,
                smile_morphtarget816,
                talk_wide_morphtarget817,
                talk_round_morphtarget818
            ]
        }
        Model {
            id: part_22
            objectName: "part_22"
            source: "meshes/part_22_mesh.mesh"
            skin: skin860
            materials: [
                part_22_material
            ]
        }
        Model {
            id: part_23
            objectName: "part_23"
            source: "meshes/part_23_mesh.mesh"
            skin: skin860
            materials: [
                part_23_material
            ]
        }
        Model {
            id: part_24
            objectName: "part_24"
            source: "meshes/part_24_mesh.mesh"
            skin: skin860
            materials: [
                part_24_material
            ]
        }
        Model {
            id: part_25
            objectName: "part_25"
            source: "meshes/part_25_mesh.mesh"
            skin: skin860
            materials: [
                part_25_material
            ]
        }
        Model {
            id: part_26
            objectName: "part_26"
            source: "meshes/part_26_mesh.mesh"
            skin: skin860
            materials: [
                part_26_material
            ]
        }
        Model {
            id: part_27
            objectName: "part_27"
            source: "meshes/part_27_mesh.mesh"
            skin: skin860
            materials: [
                part_27_material
            ]
        }
        Model {
            id: part_28
            objectName: "part_28"
            source: "meshes/part_28_mesh.mesh"
            skin: skin860
            materials: [
                part_28_material
            ]
        }
        Model {
            id: part_29
            objectName: "part_29"
            source: "meshes/part_29_mesh.mesh"
            skin: skin860
            materials: [
                part_29_material
            ]
        }
        Model {
            id: part_30
            objectName: "part_30"
            source: "meshes/part_30_mesh.mesh"
            skin: skin860
            materials: [
                part_30_material
            ]
        }
        Model {
            id: blend_31
            objectName: "blend_31"
            source: "meshes/blend_31_mesh.mesh"
            skin: skin860
            materials: [
                blend_31_material
            ]
            morphTargets: [
                blink_morphtarget861,
                happy_eyes_morphtarget862,
                focus_eyes_morphtarget863,
                talk_open_morphtarget864,
                laugh_morphtarget865,
                smile_morphtarget866,
                talk_wide_morphtarget867,
                talk_round_morphtarget868
            ]
        }
    }

    // Animations:
}
