// Generated locally from the supplied PMX. See the source model's notices.
import QtQuick
import QtQuick3D

Node {
    id: node

    Texture { id: skinRamp; source: "ramps/skin.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hairRamp; source: "ramps/hair.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: clothRamp; source: "ramps/cloth.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: toon_01Ramp; source: "ramps/toon_01.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: toon_03Ramp; source: "ramps/toon_03.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: toon_02Ramp; source: "ramps/toon_02.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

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
    property alias rig_ankle_helper_l: ankle_helper_l
    property alias rig_ankle_helper_r: ankle_helper_r
    property real morph_blink: 0
    property real morph_happy_eyes: 0
    property real morph_focus_eyes: 0
    property real morph_talk_open: 0
    property real morph_smile: 0
    property real morph_talk_wide: 0
    property real morph_talk_round: 0
    property real avatarCenter: 1.488059
    property real avatarHeight: 3.334885
    property real avatarWidth: 1.550000

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData1122: "maps/textureData1122.png"
    property url textureData1136: "maps/textureData1136.png"
    property url textureData1170: "maps/textureData1170.png"
    property url textureData1188: "maps/textureData1188.png"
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
        source: node.textureData1122
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData1136
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData1170
    }
    Texture {
        id: _4_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData1188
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
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: morphTarget
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1019
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1020
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1021
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1022
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1023
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1024
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_2_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: morphTarget1029
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1030
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1031
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1032
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1033
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1034
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget1035
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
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
        id: smile_morphtarget
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1045
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1046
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
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget1051
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1052
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1053
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1054
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1055
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1056
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1057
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
    MorphTarget {
        id: blink_morphtarget1062
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1063
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1064
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1065
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1066
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1067
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1068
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
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_8_material
        objectName: "blend_8"
        baseColor: "#4dffffff"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget1081
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1082
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1083
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1084
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1085
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1086
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1087
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_9_material
        objectName: "cutout_9"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget1092
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1093
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1094
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1095
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1096
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1097
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1098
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
        id: blink_morphtarget1103
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1104
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1105
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1106
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1107
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1108
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1109
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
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
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_01Ramp
        grade: Qt.vector3d(0.992, 0.958, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.932, 0.993, 0.974)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: toon_01Ramp
        grade: Qt.vector3d(0.992, 0.958, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.932, 0.993, 0.974)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_01Ramp
        grade: Qt.vector3d(0.992, 0.958, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.932, 0.993, 0.974)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_01Ramp
        grade: Qt.vector3d(0.992, 0.958, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.932, 0.993, 0.974)
        roughnessValue: 0.560
    }
    PrincipledMaterial {
        id: blend_16_material
        objectName: "blend_16"
        baseColorMap: _2_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget1007
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_02Ramp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_18_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_02Ramp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_19_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_20_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_02Ramp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_21_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_01Ramp
        grade: Qt.vector3d(0.992, 0.958, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.932, 0.993, 0.974)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_22_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_02Ramp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_23_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_02Ramp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_24_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: toon_02Ramp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: happy_eyes_morphtarget1008
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1009
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_25_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: toon_03Ramp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_26_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: toon_03Ramp
        grade: Qt.vector3d(1.105, 1.105, 1.080)
        shadowFloor: 0.780
        specularAmount: 0.099
        rimAmount: 0.068
        colorContrast: 1.087
        colorSaturation: 1.110
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.897, 0.989, 0.960)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_27_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: toon_03Ramp
        grade: Qt.vector3d(1.105, 1.105, 1.080)
        shadowFloor: 0.780
        specularAmount: 0.099
        rimAmount: 0.068
        colorContrast: 1.087
        colorSaturation: 1.110
        brightnessLift: 0.002
        emissiveFloor: 0.061
        rimPower: 2.550
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.897, 0.989, 0.960)
        roughnessValue: 0.420
    }
    PrincipledMaterial {
        id: blend_28_material
        objectName: "blend_28"
        baseColorMap: _4_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: talk_open_morphtarget1010
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1011
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_29_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: toon_02Ramp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.430, 0.940, 0.780)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.960, 0.996, 0.985)
        roughnessValue: 0.600
    }
    Skin {
        id: skin1193
        joints: [
            joint_000,
            joint_001,
            joint_002,
            joint_003,
            joint_004,
            joint_005,
            waist,
            joint_007,
            joint_008,
            joint_009,
            joint_010,
            joint_011,
            joint_012,
            joint_013,
            lower_spine,
            chest,
            joint_016,
            neck,
            head,
            joint_019,
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_023,
            joint_024,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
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
            clavicle_l,
            joint_061,
            upper_arm_l,
            joint_063,
            joint_064,
            joint_065,
            joint_066,
            forearm_l,
            joint_068,
            joint_069,
            joint_070,
            joint_071,
            wrist_l,
            joint_073,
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
            joint_089,
            joint_090,
            eye_l,
            joint_092,
            eye_r,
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
            knee_helper_l,
            joint_111,
            joint_112,
            ankle_helper_l,
            knee_helper_r,
            joint_115,
            joint_116,
            ankle_helper_r,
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
            joint_670,
            joint_671,
            joint_672,
            joint_673,
            joint_674,
            joint_675,
            joint_676,
            joint_677,
            joint_678,
            joint_679,
            joint_680,
            joint_681,
            joint_682,
            joint_683,
            joint_684,
            joint_685,
            joint_686,
            joint_687,
            joint_688,
            joint_689,
            joint_690,
            joint_691,
            joint_692,
            joint_693,
            joint_694,
            joint_695,
            joint_696,
            joint_697,
            joint_698,
            joint_699,
            joint_700,
            joint_701,
            joint_702,
            joint_703,
            joint_704,
            joint_705,
            joint_706,
            joint_707,
            joint_708,
            joint_709,
            joint_710,
            joint_711,
            joint_712,
            joint_713,
            joint_714,
            joint_715,
            joint_716,
            joint_717,
            joint_718,
            joint_719,
            joint_720,
            joint_721,
            joint_722,
            joint_723,
            joint_724,
            joint_725,
            joint_726,
            joint_727,
            joint_728,
            joint_729,
            joint_730,
            joint_731,
            joint_732,
            joint_733,
            joint_734,
            joint_735,
            joint_736,
            joint_737,
            joint_738,
            joint_739,
            joint_740,
            joint_741,
            joint_742,
            joint_743,
            joint_744,
            joint_745,
            joint_746,
            joint_747,
            joint_748,
            joint_749,
            joint_750,
            joint_751,
            joint_752,
            joint_753,
            joint_754,
            joint_755,
            joint_756,
            joint_757,
            joint_758,
            joint_759,
            joint_760,
            joint_761,
            joint_762,
            joint_763,
            joint_764,
            joint_765,
            joint_766,
            joint_767,
            joint_768,
            joint_769,
            joint_770,
            joint_771,
            joint_772,
            joint_773,
            joint_774,
            joint_775,
            joint_776,
            joint_777,
            joint_778,
            joint_779,
            joint_780,
            joint_781,
            joint_782,
            joint_783,
            joint_784,
            joint_785,
            joint_786,
            joint_787,
            joint_788,
            joint_789,
            joint_790,
            joint_791,
            joint_792,
            joint_793,
            joint_794,
            joint_795,
            joint_796,
            joint_797,
            joint_798,
            joint_799,
            joint_800,
            joint_801,
            joint_802,
            joint_803,
            joint_804,
            joint_805,
            joint_806,
            joint_807,
            joint_808,
            joint_809,
            joint_810,
            joint_811,
            joint_812,
            joint_813,
            joint_814,
            joint_815,
            joint_816,
            joint_817,
            joint_818,
            joint_819,
            joint_820,
            joint_821,
            joint_822,
            joint_823,
            joint_824,
            joint_825,
            joint_826,
            joint_827,
            joint_828,
            joint_829,
            joint_830,
            joint_831,
            joint_832,
            joint_833,
            joint_834,
            joint_835,
            joint_836,
            joint_837,
            joint_838,
            joint_839,
            joint_840,
            joint_841,
            joint_842,
            joint_843,
            joint_844,
            joint_845,
            joint_846,
            joint_847,
            joint_848,
            joint_849,
            joint_850,
            joint_851,
            joint_852,
            joint_853,
            joint_854,
            joint_855,
            joint_856,
            joint_857,
            joint_858,
            joint_859,
            joint_860,
            joint_861,
            joint_862,
            joint_863,
            joint_864,
            joint_865,
            joint_866,
            joint_867,
            joint_868,
            joint_869,
            joint_870,
            joint_871,
            joint_872,
            joint_873,
            joint_874,
            joint_875,
            joint_876,
            joint_877,
            joint_878,
            joint_879,
            joint_880,
            joint_881,
            joint_882,
            joint_883,
            joint_884,
            joint_885,
            joint_886,
            joint_887,
            joint_888,
            joint_889,
            joint_890,
            joint_891,
            joint_892,
            joint_893,
            joint_894,
            joint_895,
            joint_896,
            joint_897,
            joint_898,
            joint_899,
            joint_900,
            joint_901,
            joint_902,
            joint_903,
            joint_904,
            joint_905,
            joint_906,
            joint_907,
            joint_908,
            joint_909,
            joint_910,
            joint_911,
            joint_912,
            joint_913,
            joint_914,
            joint_915,
            joint_916,
            joint_917,
            joint_918,
            joint_919,
            joint_920,
            joint_921,
            joint_922,
            joint_923,
            joint_924,
            joint_925,
            joint_926,
            joint_927,
            joint_928,
            joint_929,
            joint_930,
            joint_931,
            joint_932,
            thigh_r,
            knee_r,
            ankle_r,
            joint_936,
            thigh_l,
            knee_l,
            ankle_l,
            joint_940,
            joint_941,
            joint_942,
            joint_943,
            joint_944,
            joint_945,
            joint_946,
            joint_947,
            joint_948,
            joint_949,
            joint_950,
            joint_951,
            joint_952,
            joint_953,
            joint_954,
            joint_955,
            joint_956,
            joint_957,
            joint_958,
            joint_959,
            joint_960,
            joint_961,
            joint_962,
            joint_963,
            joint_964,
            joint_965,
            joint_966,
            joint_967,
            joint_968,
            joint_969,
            joint_970,
            joint_971,
            joint_972,
            joint_973,
            joint_974,
            joint_975,
            joint_976,
            joint_977,
            joint_978,
            joint_979,
            joint_980,
            joint_981,
            joint_982,
            joint_983,
            joint_984,
            joint_985,
            joint_986,
            joint_987,
            joint_988,
            joint_989,
            joint_990,
            joint_991,
            joint_992,
            joint_993,
            joint_994,
            joint_995,
            joint_996,
            joint_997,
            joint_998
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -9.87197e-07, 0, 1, 0, -0.00356805, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -9.87197e-07, 0, 1, 0, -0.00356805, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -9.87197e-07, 0, 1, 0, -1.19434, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -9.87197e-07, 0, 1, 0, -1.19434, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.23083, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.23083, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.45266, 0, 0, 1, 0.0454073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, 0, 0, 0, 1, -0.0158921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.19707, 0, 0, 1, -0.0158921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170862, 0, 1, 0, 0.000199965, 0, 0, 1, -0.142393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, 0, 0, 0, 1, -0.0159088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.197069, 0, 0, 1, -0.0159088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170862, 0, 1, 0, 0.000199233, 0, 0, 1, -0.142411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.50728, 0, 0, 1, -0.0190292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.51349, 0, 0, 1, -0.0190292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.64099, 0, 0, 1, -0.0257486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.78797, 0, 0, 1, -0.0262375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-08, 0, 1, 0, -2.0396, 0, 0, 1, 0.0354016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.15081, 0, 0, 1, 0.0247527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.41994, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.41994, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157424, 0, 1, 0, -0.827624, 0, 0, 1, -0.0424695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.19707, 0, 0, 1, -0.0158921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170862, 0, 1, 0, 0.000199965, 0, 0, 1, -0.142393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.41994, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.41994, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.827624, 0, 0, 1, -0.0424699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.197069, 0, 0, 1, -0.0159092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170862, 0, 1, 0, 0.000199216, 0, 0, 1, -0.142411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01764, 0, 1, 0, -2.01284, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01764, 0, 1, 0, -2.01284, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138337, 0, 1, 0, -1.9878, 0, 0, 1, 0.0476989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138337, 0, 1, 0, -1.9878, 0, 0, 1, 0.0476989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.305471, 0, 1, 0, -1.85366, 0, 0, 1, 0.0500307, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.227475, 0, 1, 0, -1.91626, 0, 0, 1, 0.0489425, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.283186, 0, 1, 0, -1.87155, 0, 0, 1, 0.0497198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.338897, 0, 1, 0, -1.82684, 0, 0, 1, 0.0504971, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.76424, 0, 0, 1, 0.0515853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.554409, 0, 1, 0, -1.65396, 0, 0, 1, 0.0486098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.490235, 0, 1, 0, -1.70543, 0, 0, 1, 0.0499984, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.536074, 0, 1, 0, -1.66867, 0, 0, 1, 0.0490065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.581912, 0, 1, 0, -1.63191, 0, 0, 1, 0.0480147, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.646087, 0, 1, 0, -1.58045, 0, 0, 1, 0.0466261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.667725, 0, 1, 0, -1.52469, 0, 0, 1, 0.0466261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.650908, 0, 1, 0, -1.56979, 0, 0, 1, 0.0185718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.676621, 0, 1, 0, -1.53278, 0, 0, 1, -0.0118868, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.699284, 0, 1, 0, -1.50087, 0, 0, 1, -0.0279059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.726114, 0, 1, 0, -1.52554, 0, 0, 1, 0.0109865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.76665, 0, 1, 0, -1.48685, 0, 0, 1, 0.0127108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.792337, 0, 1, 0, -1.46845, 0, 0, 1, 0.0141855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.727346, 0, 1, 0, -1.52942, 0, 0, 1, 0.037036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.766854, 0, 1, 0, -1.49066, 0, 0, 1, 0.0371644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.796091, 0, 1, 0, -1.47004, 0, 0, 1, 0.037307, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.7213, 0, 1, 0, -1.52914, 0, 0, 1, 0.0637802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.758675, 0, 1, 0, -1.49128, 0, 0, 1, 0.0623703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.782927, 0, 1, 0, -1.47238, 0, 0, 1, 0.0613904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.710257, 0, 1, 0, -1.52522, 0, 0, 1, 0.0910223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.73541, 0, 1, 0, -1.49401, 0, 0, 1, 0.0883868, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.754129, 0, 1, 0, -1.47625, 0, 0, 1, 0.0870214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176398, 0, 1, 0, -2.01284, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176398, 0, 1, 0, -2.01284, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138337, 0, 1, 0, -1.9878, 0, 0, 1, 0.0476993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138337, 0, 1, 0, -1.9878, 0, 0, 1, 0.0476993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.30547, 0, 1, 0, -1.85366, 0, 0, 1, 0.0500315, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.227475, 0, 1, 0, -1.91626, 0, 0, 1, 0.0489431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.283186, 0, 1, 0, -1.87155, 0, 0, 1, 0.0497205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.338897, 0, 1, 0, -1.82684, 0, 0, 1, 0.0504979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416893, 0, 1, 0, -1.76424, 0, 0, 1, 0.0515863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.554409, 0, 1, 0, -1.65397, 0, 0, 1, 0.0485734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.490235, 0, 1, 0, -1.70543, 0, 0, 1, 0.0499794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.536073, 0, 1, 0, -1.66867, 0, 0, 1, 0.0489751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.581912, 0, 1, 0, -1.63191, 0, 0, 1, 0.0479708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.646086, 0, 1, 0, -1.58045, 0, 0, 1, 0.0465647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.667724, 0, 1, 0, -1.52469, 0, 0, 1, 0.0465647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.650903, 0, 1, 0, -1.56979, 0, 0, 1, 0.0185082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.676611, 0, 1, 0, -1.53279, 0, 0, 1, -0.0119596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.699271, 0, 1, 0, -1.50088, 0, 0, 1, -0.0279866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.726108, 0, 1, 0, -1.52555, 0, 0, 1, 0.0109046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.766645, 0, 1, 0, -1.48686, 0, 0, 1, 0.0126172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.792333, 0, 1, 0, -1.46846, 0, 0, 1, 0.0140853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.727344, 0, 1, 0, -1.52943, 0, 0, 1, 0.0369544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.766852, 0, 1, 0, -1.49066, 0, 0, 1, 0.0370712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.796089, 0, 1, 0, -1.47005, 0, 0, 1, 0.0372062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.721302, 0, 1, 0, -1.52914, 0, 0, 1, 0.0636996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.758677, 0, 1, 0, -1.49128, 0, 0, 1, 0.0622786, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.782927, 0, 1, 0, -1.47238, 0, 0, 1, 0.0612922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.710264, 0, 1, 0, -1.52522, 0, 0, 1, 0.090943, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.735415, 0, 1, 0, -1.49401, 0, 0, 1, 0.0882994, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.754134, 0, 1, 0, -1.47624, 0, 0, 1, 0.0869286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -3.05007, 0, 0, 1, -0.0300801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.06399e-06, 0, 1, 0, -3.04989, 0, 0, 1, -0.153414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0470101, 0, 1, 0, -2.24509, 0, 0, 1, 0.0291878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0672482, 0, 1, 0, -2.24984, 0, 0, 1, -0.0837191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0470102, 0, 1, 0, -2.2451, 0, 0, 1, 0.0291878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0672483, 0, 1, 0, -2.24984, 0, 0, 1, -0.0837192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00959743, 0, 1, 0, -2.1556, 0, 0, 1, -0.104906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00959754, 0, 1, 0, -2.1556, 0, 0, 1, -0.104906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.16071e-06, 0, 1, 0, -2.1564, 0, 0, 1, -0.109156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116847, 0, 1, 0, -1.462, 0, 0, 1, 0.0916405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127626, 0, 1, 0, -1.36076, 0, 0, 1, 0.0955228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116844, 0, 1, 0, -1.462, 0, 0, 1, 0.0916406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127636, 0, 1, 0, -1.36076, 0, 0, 1, 0.0955229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14037, 0, 1, 0, -1.22598, 0, 0, 1, -0.0231359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144746, 0, 1, 0, -1.12378, 0, 0, 1, -0.0280958, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152979, 0, 1, 0, -1.04493, 0, 0, 1, -0.0521823, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195443, 0, 1, 0, -0.643832, 0, 0, 1, -0.00476798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140371, 0, 1, 0, -1.22598, 0, 0, 1, -0.0231359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144745, 0, 1, 0, -1.12378, 0, 0, 1, -0.0280957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152975, 0, 1, 0, -1.04493, 0, 0, 1, -0.0521819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195443, 0, 1, 0, -0.643831, 0, 0, 1, -0.00477327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157424, 0, 1, 0, -0.827624, 0, 0, 1, -0.0424698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15743, 0, 1, 0, -0.827624, 0, 0, 1, -0.0424703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144548, 0, 1, 0, -0.826184, 0, 0, 1, -0.0141606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.19707, 0, 0, 1, -0.0158921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.827624, 0, 0, 1, -0.04247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.827624, 0, 0, 1, -0.04247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144548, 0, 1, 0, -0.826183, 0, 0, 1, -0.0141604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.197069, 0, 0, 1, -0.0159085, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138337, 0, 1, 0, -1.9878, 0, 0, 1, 0.0476989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.76424, 0, 0, 1, 0.0515854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.76424, 0, 0, 1, 0.0515854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.76424, 0, 0, 1, 0.0515853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.646087, 0, 1, 0, -1.58045, 0, 0, 1, 0.0466261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138337, 0, 1, 0, -1.9878, 0, 0, 1, 0.0476989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416893, 0, 1, 0, -1.76424, 0, 0, 1, 0.0515863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416889, 0, 1, 0, -1.76424, 0, 0, 1, 0.0515849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416893, 0, 1, 0, -1.76424, 0, 0, 1, 0.0515863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0424106, 0, 1, 0, -2.11295, 0, 0, 1, 0.0309051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.042402, 0, 1, 0, -2.11295, 0, 0, 1, 0.0309051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.646087, 0, 1, 0, -1.58045, 0, 0, 1, 0.0465646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.84863, 0, 0, 1, 0.0145585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0693718, 0, 1, 0, -1.91312, 0, 0, 1, -0.050912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0877068, 0, 1, 0, -1.90076, 0, 0, 1, -0.139515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0820166, 0, 1, 0, -1.80921, 0, 0, 1, -0.144807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0721988, 0, 1, 0, -1.79579, 0, 0, 1, -0.0402334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0823158, 0, 1, 0, -1.8092, 0, 0, 1, -0.144084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0693718, 0, 1, 0, -1.91312, 0, 0, 1, -0.050912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0877066, 0, 1, 0, -1.90076, 0, 0, 1, -0.139515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0820166, 0, 1, 0, -1.80921, 0, 0, 1, -0.144807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0721988, 0, 1, 0, -1.79579, 0, 0, 1, -0.0402334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0823158, 0, 1, 0, -1.8092, 0, 0, 1, -0.144084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.486425, 0, 1, 0, -1.71402, 0, 0, 1, 0.0486132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.568072, 0, 1, 0, -1.6552, 0, 0, 1, 0.0486133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.568072, 0, 1, 0, -1.6552, 0, 0, 1, 0.0486132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.486425, 0, 1, 0, -1.71402, 0, 0, 1, 0.0485948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.568072, 0, 1, 0, -1.6552, 0, 0, 1, 0.0485733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.568072, 0, 1, 0, -1.6552, 0, 0, 1, 0.0485733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189152, 0, 1, 0, -0.288435, 0, 0, 1, -0.00266609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189152, 0, 1, 0, -0.288436, 0, 0, 1, -0.00268284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135696, 0, 1, 0, -1.36009, 0, 0, 1, -0.133172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134424, 0, 1, 0, -1.31425, 0, 0, 1, -0.13991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133152, 0, 1, 0, -1.26841, 0, 0, 1, -0.146648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135696, 0, 1, 0, -1.36009, 0, 0, 1, -0.133172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134424, 0, 1, 0, -1.31425, 0, 0, 1, -0.13991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133152, 0, 1, 0, -1.26841, 0, 0, 1, -0.146648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.79232e-09, 0, 1, 0, -1.59284, 0, 0, 1, -0.150119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0575177, 0, 1, 0, -1.59185, 0, 0, 1, -0.138653, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106279, 0, 1, 0, -1.58992, 0, 0, 1, -0.106087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13886, 0, 1, 0, -1.58951, 0, 0, 1, -0.0575844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150301, 0, 1, 0, -1.59284, 0, 0, 1, -0.000736598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13886, 0, 1, 0, -1.59747, 0, 0, 1, 0.025845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106279, 0, 1, 0, -1.60463, 0, 0, 1, 0.0480706, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0575177, 0, 1, 0, -1.61107, 0, 0, 1, 0.0627632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.56987e-09, 0, 1, 0, -1.61365, 0, 0, 1, 0.0678925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0575177, 0, 1, 0, -1.61107, 0, 0, 1, 0.0627632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106279, 0, 1, 0, -1.60463, 0, 0, 1, 0.0480706, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13886, 0, 1, 0, -1.59747, 0, 0, 1, 0.025845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150301, 0, 1, 0, -1.59284, 0, 0, 1, -0.000736613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13886, 0, 1, 0, -1.58951, 0, 0, 1, -0.0575844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106279, 0, 1, 0, -1.58992, 0, 0, 1, -0.106087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0575177, 0, 1, 0, -1.59185, 0, 0, 1, -0.138653, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.86301e-09, 0, 1, 0, -1.57444, 0, 0, 1, -0.149709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.061281, 0, 1, 0, -1.57356, 0, 0, 1, -0.138295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113233, 0, 1, 0, -1.57185, 0, 0, 1, -0.105857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147945, 0, 1, 0, -1.57149, 0, 0, 1, -0.057496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160135, 0, 1, 0, -1.57444, 0, 0, 1, -0.000736614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147945, 0, 1, 0, -1.57895, 0, 0, 1, 0.0306818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113233, 0, 1, 0, -1.58563, 0, 0, 1, 0.0570744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.061281, 0, 1, 0, -1.59156, 0, 0, 1, 0.0745853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.82898e-09, 0, 1, 0, -1.59392, 0, 0, 1, 0.0807107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.061281, 0, 1, 0, -1.59156, 0, 0, 1, 0.0745853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113233, 0, 1, 0, -1.58563, 0, 0, 1, 0.0570744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147945, 0, 1, 0, -1.57895, 0, 0, 1, 0.0306818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.160135, 0, 1, 0, -1.57444, 0, 0, 1, -0.000736635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147945, 0, 1, 0, -1.57149, 0, 0, 1, -0.057496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113233, 0, 1, 0, -1.57185, 0, 0, 1, -0.105857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.061281, 0, 1, 0, -1.57356, 0, 0, 1, -0.138295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.94502e-09, 0, 1, 0, -1.55603, 0, 0, 1, -0.149494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0644355, 0, 1, 0, -1.55525, 0, 0, 1, -0.138112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119061, 0, 1, 0, -1.55375, 0, 0, 1, -0.105753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155561, 0, 1, 0, -1.55343, 0, 0, 1, -0.0574687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168378, 0, 1, 0, -1.55603, 0, 0, 1, -0.000736619, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155561, 0, 1, 0, -1.56038, 0, 0, 1, 0.0357116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119061, 0, 1, 0, -1.5666, 0, 0, 1, 0.0664218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0644354, 0, 1, 0, -1.57204, 0, 0, 1, 0.0868449, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.12958e-09, 0, 1, 0, -1.5742, 0, 0, 1, 0.0939982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0644355, 0, 1, 0, -1.57204, 0, 0, 1, 0.0868449, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119061, 0, 1, 0, -1.5666, 0, 0, 1, 0.0664217, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155561, 0, 1, 0, -1.56038, 0, 0, 1, 0.0357116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168378, 0, 1, 0, -1.55603, 0, 0, 1, -0.000736642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155561, 0, 1, 0, -1.55343, 0, 0, 1, -0.0574687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119061, 0, 1, 0, -1.55375, 0, 0, 1, -0.105753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0644355, 0, 1, 0, -1.55525, 0, 0, 1, -0.138112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.03492e-09, 0, 1, 0, -1.53762, 0, 0, 1, -0.149438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0672067, 0, 1, 0, -1.53694, 0, 0, 1, -0.138074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124182, 0, 1, 0, -1.53561, 0, 0, 1, -0.105752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162251, 0, 1, 0, -1.53533, 0, 0, 1, -0.0574912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17562, 0, 1, 0, -1.53762, 0, 0, 1, -0.000736618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162251, 0, 1, 0, -1.54178, 0, 0, 1, 0.0407156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124182, 0, 1, 0, -1.54753, 0, 0, 1, 0.0757104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0672067, 0, 1, 0, -1.55251, 0, 0, 1, 0.0990182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.45913e-09, 0, 1, 0, -1.55447, 0, 0, 1, 0.107189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0672067, 0, 1, 0, -1.55251, 0, 0, 1, 0.0990182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124182, 0, 1, 0, -1.54753, 0, 0, 1, 0.0757104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162251, 0, 1, 0, -1.54178, 0, 0, 1, 0.0407156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17562, 0, 1, 0, -1.53762, 0, 0, 1, -0.000736641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162251, 0, 1, 0, -1.53533, 0, 0, 1, -0.0574912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124182, 0, 1, 0, -1.53561, 0, 0, 1, -0.105752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0672067, 0, 1, 0, -1.53694, 0, 0, 1, -0.138074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.12987e-09, 0, 1, 0, -1.51921, 0, 0, 1, -0.149512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0697887, 0, 1, 0, -1.51861, 0, 0, 1, -0.138152, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128953, 0, 1, 0, -1.51744, 0, 0, 1, -0.105835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168485, 0, 1, 0, -1.51719, 0, 0, 1, -0.057554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182367, 0, 1, 0, -1.51921, 0, 0, 1, -0.000736614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168485, 0, 1, 0, -1.52314, 0, 0, 1, 0.045513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128953, 0, 1, 0, -1.52843, 0, 0, 1, 0.0846084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0697887, 0, 1, 0, -1.53297, 0, 0, 1, 0.110673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.80717e-09, 0, 1, 0, -1.53475, 0, 0, 1, 0.119815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0697887, 0, 1, 0, -1.53297, 0, 0, 1, 0.110673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128953, 0, 1, 0, -1.52843, 0, 0, 1, 0.0846084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168485, 0, 1, 0, -1.52314, 0, 0, 1, 0.045513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182367, 0, 1, 0, -1.51921, 0, 0, 1, -0.000736635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168485, 0, 1, 0, -1.51719, 0, 0, 1, -0.057554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128953, 0, 1, 0, -1.51744, 0, 0, 1, -0.105835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0697887, 0, 1, 0, -1.51861, 0, 0, 1, -0.138153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.22758e-09, 0, 1, 0, -1.50081, 0, 0, 1, -0.149692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.072344, 0, 1, 0, -1.50028, 0, 0, 1, -0.138326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133674, 0, 1, 0, -1.49925, 0, 0, 1, -0.105985, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174654, 0, 1, 0, -1.49903, 0, 0, 1, -0.0576497, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189044, 0, 1, 0, -1.50081, 0, 0, 1, -0.000736609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174654, 0, 1, 0, -1.50447, 0, 0, 1, 0.0499614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133674, 0, 1, 0, -1.5093, 0, 0, 1, 0.0928542, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.072344, 0, 1, 0, -1.51342, 0, 0, 1, 0.12147, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.16533e-09, 0, 1, 0, -1.51503, 0, 0, 1, 0.13151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.072344, 0, 1, 0, -1.51342, 0, 0, 1, 0.12147, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133674, 0, 1, 0, -1.5093, 0, 0, 1, 0.0928541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174654, 0, 1, 0, -1.50447, 0, 0, 1, 0.0499614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189044, 0, 1, 0, -1.50081, 0, 0, 1, -0.000736627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174654, 0, 1, 0, -1.49903, 0, 0, 1, -0.0576497, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133674, 0, 1, 0, -1.49925, 0, 0, 1, -0.105985, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.072344, 0, 1, 0, -1.50028, 0, 0, 1, -0.138326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.32634e-09, 0, 1, 0, -1.4824, 0, 0, 1, -0.149958, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0750034, 0, 1, 0, -1.48194, 0, 0, 1, -0.138579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138588, 0, 1, 0, -1.48103, 0, 0, 1, -0.106192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181074, 0, 1, 0, -1.48084, 0, 0, 1, -0.0577727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195993, 0, 1, 0, -1.4824, 0, 0, 1, -0.000736604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181074, 0, 1, 0, -1.48578, 0, 0, 1, 0.0539564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138588, 0, 1, 0, -1.49016, 0, 0, 1, 0.100256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0750034, 0, 1, 0, -1.49386, 0, 0, 1, 0.131159, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.52734e-09, 0, 1, 0, -1.4953, 0, 0, 1, 0.142004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0750034, 0, 1, 0, -1.49386, 0, 0, 1, 0.131159, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138588, 0, 1, 0, -1.49016, 0, 0, 1, 0.100256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181074, 0, 1, 0, -1.48578, 0, 0, 1, 0.0539564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195993, 0, 1, 0, -1.4824, 0, 0, 1, -0.00073662, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181074, 0, 1, 0, -1.48084, 0, 0, 1, -0.0577728, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138588, 0, 1, 0, -1.48103, 0, 0, 1, -0.106192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0750034, 0, 1, 0, -1.48194, 0, 0, 1, -0.138579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.425e-09, 0, 1, 0, -1.46399, 0, 0, 1, -0.150299, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0778664, 0, 1, 0, -1.46359, 0, 0, 1, -0.138899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143878, 0, 1, 0, -1.4628, 0, 0, 1, -0.106447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187986, 0, 1, 0, -1.46264, 0, 0, 1, -0.0579196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203475, 0, 1, 0, -1.46399, 0, 0, 1, -0.0007366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187986, 0, 1, 0, -1.46707, 0, 0, 1, 0.0574321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143878, 0, 1, 0, -1.471, 0, 0, 1, 0.106695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0778664, 0, 1, 0, -1.47429, 0, 0, 1, 0.139585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.88899e-09, 0, 1, 0, -1.47558, 0, 0, 1, 0.151129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0778664, 0, 1, 0, -1.47429, 0, 0, 1, 0.139585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143878, 0, 1, 0, -1.471, 0, 0, 1, 0.106695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187986, 0, 1, 0, -1.46707, 0, 0, 1, 0.057432, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203475, 0, 1, 0, -1.46399, 0, 0, 1, -0.000736616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187986, 0, 1, 0, -1.46264, 0, 0, 1, -0.0579196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143878, 0, 1, 0, -1.4628, 0, 0, 1, -0.106447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0778664, 0, 1, 0, -1.46359, 0, 0, 1, -0.138899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.52299e-09, 0, 1, 0, -1.44558, 0, 0, 1, -0.150706, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0810006, 0, 1, 0, -1.44524, 0, 0, 1, -0.139279, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14967, 0, 1, 0, -1.44456, 0, 0, 1, -0.106747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195553, 0, 1, 0, -1.44441, 0, 0, 1, -0.0580885, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211665, 0, 1, 0, -1.44558, 0, 0, 1, -0.000736599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195553, 0, 1, 0, -1.44834, 0, 0, 1, 0.0603604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14967, 0, 1, 0, -1.45182, 0, 0, 1, 0.112118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0810006, 0, 1, 0, -1.45472, 0, 0, 1, 0.146682, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.24818e-09, 0, 1, 0, -1.45586, 0, 0, 1, 0.158815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0810006, 0, 1, 0, -1.45472, 0, 0, 1, 0.146682, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149669, 0, 1, 0, -1.45182, 0, 0, 1, 0.112118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195553, 0, 1, 0, -1.44834, 0, 0, 1, 0.0603603, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211665, 0, 1, 0, -1.44558, 0, 0, 1, -0.000736615, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195553, 0, 1, 0, -1.44441, 0, 0, 1, -0.0580885, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149669, 0, 1, 0, -1.44456, 0, 0, 1, -0.106747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0810005, 0, 1, 0, -1.44524, 0, 0, 1, -0.139279, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.62031e-09, 0, 1, 0, -1.42718, 0, 0, 1, -0.15118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0844422, 0, 1, 0, -1.42688, 0, 0, 1, -0.139719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156029, 0, 1, 0, -1.4263, 0, 0, 1, -0.107091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203861, 0, 1, 0, -1.42617, 0, 0, 1, -0.0582799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220658, 0, 1, 0, -1.42718, 0, 0, 1, -0.000736601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203861, 0, 1, 0, -1.4296, 0, 0, 1, 0.0627517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156029, 0, 1, 0, -1.43263, 0, 0, 1, 0.116547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0844422, 0, 1, 0, -1.43515, 0, 0, 1, 0.152477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.60489e-09, 0, 1, 0, -1.43613, 0, 0, 1, 0.165091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0844422, 0, 1, 0, -1.43515, 0, 0, 1, 0.152477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156029, 0, 1, 0, -1.43263, 0, 0, 1, 0.116547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203861, 0, 1, 0, -1.4296, 0, 0, 1, 0.0627517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220658, 0, 1, 0, -1.42718, 0, 0, 1, -0.000736616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203861, 0, 1, 0, -1.42617, 0, 0, 1, -0.0582799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156029, 0, 1, 0, -1.4263, 0, 0, 1, -0.107091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0844422, 0, 1, 0, -1.42688, 0, 0, 1, -0.139719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.71751e-09, 0, 1, 0, -1.40877, 0, 0, 1, -0.151722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0881959, 0, 1, 0, -1.40852, 0, 0, 1, -0.140223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162965, 0, 1, 0, -1.40803, 0, 0, 1, -0.107482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212924, 0, 1, 0, -1.40792, 0, 0, 1, -0.058496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230467, 0, 1, 0, -1.40877, 0, 0, 1, -0.000736604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212924, 0, 1, 0, -1.41085, 0, 0, 1, 0.0646546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162965, 0, 1, 0, -1.41343, 0, 0, 1, 0.120071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0881959, 0, 1, 0, -1.41558, 0, 0, 1, 0.157088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.9612e-09, 0, 1, 0, -1.41641, 0, 0, 1, 0.170086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0881959, 0, 1, 0, -1.41558, 0, 0, 1, 0.157088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162965, 0, 1, 0, -1.41343, 0, 0, 1, 0.120071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212924, 0, 1, 0, -1.41085, 0, 0, 1, 0.0646545, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230467, 0, 1, 0, -1.40877, 0, 0, 1, -0.000736621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212924, 0, 1, 0, -1.40792, 0, 0, 1, -0.058496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162965, 0, 1, 0, -1.40803, 0, 0, 1, -0.107482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0881959, 0, 1, 0, -1.40852, 0, 0, 1, -0.140223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.81574e-09, 0, 1, 0, -1.39036, 0, 0, 1, -0.152345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0922347, 0, 1, 0, -1.39016, 0, 0, 1, -0.1408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170428, 0, 1, 0, -1.38976, 0, 0, 1, -0.107928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222674, 0, 1, 0, -1.38967, 0, 0, 1, -0.0587409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.241021, 0, 1, 0, -1.39036, 0, 0, 1, -0.000736607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222674, 0, 1, 0, -1.39209, 0, 0, 1, 0.0661557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170428, 0, 1, 0, -1.39422, 0, 0, 1, 0.122851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0922347, 0, 1, 0, -1.396, 0, 0, 1, 0.160727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.03213e-08, 0, 1, 0, -1.39668, 0, 0, 1, 0.174026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0922347, 0, 1, 0, -1.396, 0, 0, 1, 0.160727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170428, 0, 1, 0, -1.39422, 0, 0, 1, 0.122851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222674, 0, 1, 0, -1.39209, 0, 0, 1, 0.0661557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241021, 0, 1, 0, -1.39036, 0, 0, 1, -0.000736626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222674, 0, 1, 0, -1.38967, 0, 0, 1, -0.0587409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170428, 0, 1, 0, -1.38976, 0, 0, 1, -0.107928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0922347, 0, 1, 0, -1.39016, 0, 0, 1, -0.1408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.91669e-09, 0, 1, 0, -1.37196, 0, 0, 1, -0.153062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0965002, 0, 1, 0, -1.37179, 0, 0, 1, -0.141464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178309, 0, 1, 0, -1.37148, 0, 0, 1, -0.10844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232972, 0, 1, 0, -1.37141, 0, 0, 1, -0.0590209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252167, 0, 1, 0, -1.37196, 0, 0, 1, -0.000736609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232972, 0, 1, 0, -1.37332, 0, 0, 1, 0.0673801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178309, 0, 1, 0, -1.37502, 0, 0, 1, 0.125119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0965002, 0, 1, 0, -1.37642, 0, 0, 1, 0.163695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.06913e-08, 0, 1, 0, -1.37696, 0, 0, 1, 0.17724, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0965002, 0, 1, 0, -1.37642, 0, 0, 1, 0.163695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178309, 0, 1, 0, -1.37502, 0, 0, 1, 0.125119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232972, 0, 1, 0, -1.37332, 0, 0, 1, 0.0673801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252167, 0, 1, 0, -1.37196, 0, 0, 1, -0.000736629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232972, 0, 1, 0, -1.37141, 0, 0, 1, -0.0590209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178309, 0, 1, 0, -1.37148, 0, 0, 1, -0.10844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0965002, 0, 1, 0, -1.37179, 0, 0, 1, -0.141464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.02264e-09, 0, 1, 0, -1.35355, 0, 0, 1, -0.153895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100902, 0, 1, 0, -1.35343, 0, 0, 1, -0.142235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186443, 0, 1, 0, -1.3532, 0, 0, 1, -0.109033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243599, 0, 1, 0, -1.35315, 0, 0, 1, -0.0593441, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26367, 0, 1, 0, -1.35355, 0, 0, 1, -0.000736607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243599, 0, 1, 0, -1.35456, 0, 0, 1, 0.068491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186443, 0, 1, 0, -1.3558, 0, 0, 1, 0.127176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100902, 0, 1, 0, -1.35684, 0, 0, 1, 0.166386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.10797e-08, 0, 1, 0, -1.35724, 0, 0, 1, 0.180154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100902, 0, 1, 0, -1.35684, 0, 0, 1, 0.166386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186443, 0, 1, 0, -1.3558, 0, 0, 1, 0.127176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243599, 0, 1, 0, -1.35456, 0, 0, 1, 0.0684909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.26367, 0, 1, 0, -1.35355, 0, 0, 1, -0.000736626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243599, 0, 1, 0, -1.35315, 0, 0, 1, -0.0593441, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186443, 0, 1, 0, -1.3532, 0, 0, 1, -0.109033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100902, 0, 1, 0, -1.35343, 0, 0, 1, -0.142235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.13644e-09, 0, 1, 0, -1.33514, 0, 0, 1, -0.154871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105319, 0, 1, 0, -1.33506, 0, 0, 1, -0.143138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194604, 0, 1, 0, -1.33491, 0, 0, 1, -0.109725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254263, 0, 1, 0, -1.33488, 0, 0, 1, -0.0597204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.275212, 0, 1, 0, -1.33514, 0, 0, 1, -0.000736598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254263, 0, 1, 0, -1.33579, 0, 0, 1, 0.0696895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194604, 0, 1, 0, -1.33659, 0, 0, 1, 0.129393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105319, 0, 1, 0, -1.33726, 0, 0, 1, 0.169285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14968e-08, 0, 1, 0, -1.33751, 0, 0, 1, 0.183293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105319, 0, 1, 0, -1.33726, 0, 0, 1, 0.169285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194604, 0, 1, 0, -1.33659, 0, 0, 1, 0.129393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254263, 0, 1, 0, -1.33579, 0, 0, 1, 0.0696895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.275212, 0, 1, 0, -1.33514, 0, 0, 1, -0.000736614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254263, 0, 1, 0, -1.33488, 0, 0, 1, -0.0597204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194604, 0, 1, 0, -1.33491, 0, 0, 1, -0.109725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105319, 0, 1, 0, -1.33506, 0, 0, 1, -0.143138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.26149e-09, 0, 1, 0, -1.31673, 0, 0, 1, -0.156023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109598, 0, 1, 0, -1.3167, 0, 0, 1, -0.144203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20251, 0, 1, 0, -1.31663, 0, 0, 1, -0.11054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264592, 0, 1, 0, -1.31662, 0, 0, 1, -0.0601618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.286393, 0, 1, 0, -1.31673, 0, 0, 1, -0.000736579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264592, 0, 1, 0, -1.31702, 0, 0, 1, 0.0712154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20251, 0, 1, 0, -1.31738, 0, 0, 1, 0.132213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109598, 0, 1, 0, -1.31767, 0, 0, 1, 0.17297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.19552e-08, 0, 1, 0, -1.31779, 0, 0, 1, 0.187282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109598, 0, 1, 0, -1.31767, 0, 0, 1, 0.17297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20251, 0, 1, 0, -1.31738, 0, 0, 1, 0.132213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264592, 0, 1, 0, -1.31702, 0, 0, 1, 0.0712154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.286393, 0, 1, 0, -1.31673, 0, 0, 1, -0.000736587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264592, 0, 1, 0, -1.31662, 0, 0, 1, -0.0601618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20251, 0, 1, 0, -1.31663, 0, 0, 1, -0.11054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109598, 0, 1, 0, -1.3167, 0, 0, 1, -0.144203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.160678, 0, 1, 0, -1.70235, 0, 0, 1, -0.192001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173135, 0, 1, 0, -1.70235, 0, 0, 1, -0.177036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.190985, 0, 1, 0, -1.70235, 0, 0, 1, -0.132638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207982, 0, 1, 0, -1.70235, 0, 0, 1, -0.0752244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214635, 0, 1, 0, -1.70235, 0, 0, 1, -0.0406427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215881, 0, 1, 0, -1.70235, 0, 0, 1, -0.0094487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219192, 0, 1, 0, -1.70235, 0, 0, 1, 0.0470688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.21167, 0, 1, 0, -1.70235, 0, 0, 1, 0.0922582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181101, 0, 1, 0, -1.70235, 0, 0, 1, 0.132694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117726, 0, 1, 0, -1.70235, 0, 0, 1, 0.190133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0537422, 0, 1, 0, -1.70235, 0, 0, 1, 0.225625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -1.70235, 0, 0, 1, 0.222946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178588, 0, 1, 0, -1.61174, 0, 0, 1, -0.204067, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188129, 0, 1, 0, -1.61174, 0, 0, 1, -0.186737, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20501, 0, 1, 0, -1.61174, 0, 0, 1, -0.138506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2236, 0, 1, 0, -1.61174, 0, 0, 1, -0.0765015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235019, 0, 1, 0, -1.61174, 0, 0, 1, -0.0387185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.24085, 0, 1, 0, -1.61174, 0, 0, 1, -0.00521815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.245267, 0, 1, 0, -1.61174, 0, 0, 1, 0.0575543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232534, 0, 1, 0, -1.61174, 0, 0, 1, 0.108602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192004, 0, 1, 0, -1.61174, 0, 0, 1, 0.155584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123045, 0, 1, 0, -1.61174, 0, 0, 1, 0.215942, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0557289, 0, 1, 0, -1.61174, 0, 0, 1, 0.251591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -1.61174, 0, 0, 1, 0.248118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1984, 0, 1, 0, -1.52114, 0, 0, 1, -0.218421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.209426, 0, 1, 0, -1.52114, 0, 0, 1, -0.199374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.229543, 0, 1, 0, -1.52114, 0, 0, 1, -0.145893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251955, 0, 1, 0, -1.52114, 0, 0, 1, -0.077085, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265684, 0, 1, 0, -1.52114, 0, 0, 1, -0.03529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.273089, 0, 1, 0, -1.52114, 0, 0, 1, 0.00191404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.279718, 0, 1, 0, -1.52114, 0, 0, 1, 0.0742131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265616, 0, 1, 0, -1.52114, 0, 0, 1, 0.135751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.217769, 0, 1, 0, -1.52114, 0, 0, 1, 0.191576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139759, 0, 1, 0, -1.52114, 0, 0, 1, 0.25665, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0631967, 0, 1, 0, -1.52114, 0, 0, 1, 0.291469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -1.52114, 0, 0, 1, 0.282766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219657, 0, 1, 0, -1.43054, 0, 0, 1, -0.233607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234755, 0, 1, 0, -1.43054, 0, 0, 1, -0.213192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.26074, 0, 1, 0, -1.43054, 0, 0, 1, -0.153547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.288542, 0, 1, 0, -1.43054, 0, 0, 1, -0.0765383, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.303492, 0, 1, 0, -1.43054, 0, 0, 1, -0.0302059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.310906, 0, 1, 0, -1.43054, 0, 0, 1, 0.0115759, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.320118, 0, 1, 0, -1.43054, 0, 0, 1, 0.0951414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306483, 0, 1, 0, -1.43054, 0, 0, 1, 0.16941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252635, 0, 1, 0, -1.43054, 0, 0, 1, 0.235073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163091, 0, 1, 0, -1.43054, 0, 0, 1, 0.30623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0736059, 0, 1, 0, -1.43054, 0, 0, 1, 0.340234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -1.43054, 0, 0, 1, 0.324237, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241949, 0, 1, 0, -1.33994, 0, 0, 1, -0.248521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.262255, 0, 1, 0, -1.33994, 0, 0, 1, -0.226856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295432, 0, 1, 0, -1.33994, 0, 0, 1, -0.160558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.329601, 0, 1, 0, -1.33994, 0, 0, 1, -0.0746205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.345696, 0, 1, 0, -1.33994, 0, 0, 1, -0.0234632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.352659, 0, 1, 0, -1.33994, 0, 0, 1, 0.0233401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.364265, 0, 1, 0, -1.33994, 0, 0, 1, 0.118679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.351403, 0, 1, 0, -1.33994, 0, 0, 1, 0.206025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.29189, 0, 1, 0, -1.33994, 0, 0, 1, 0.281484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189197, 0, 1, 0, -1.33994, 0, 0, 1, 0.359715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0849431, 0, 1, 0, -1.33994, 0, 0, 1, 0.393679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -1.33994, 0, 0, 1, 0.370186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264912, 0, 1, 0, -1.24933, 0, 0, 1, -0.262418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.29047, 0, 1, 0, -1.24933, 0, 0, 1, -0.239453, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.331136, 0, 1, 0, -1.24933, 0, 0, 1, -0.16635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.372119, 0, 1, 0, -1.24933, 0, 0, 1, -0.0712863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.389945, 0, 1, 0, -1.24933, 0, 0, 1, -0.0152075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.39676, 0, 1, 0, -1.24933, 0, 0, 1, 0.0367239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.410183, 0, 1, 0, -1.24933, 0, 0, 1, 0.143408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.397346, 0, 1, 0, -1.24933, 0, 0, 1, 0.242777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.331874, 0, 1, 0, -1.24933, 0, 0, 1, 0.327221, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215166, 0, 1, 0, -1.24933, 0, 0, 1, 0.413199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0957217, 0, 1, 0, -1.24933, 0, 0, 1, 0.448416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -1.24933, 0, 0, 1, 0.418579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.288229, 0, 1, 0, -1.15873, 0, 0, 1, -0.274909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.318353, 0, 1, 0, -1.15873, 0, 0, 1, -0.250492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.366045, 0, 1, 0, -1.15873, 0, 0, 1, -0.170683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.413823, 0, 1, 0, -1.15873, 0, 0, 1, -0.0666862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.43428, 0, 1, 0, -1.15873, 0, 0, 1, -0.00573303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.441674, 0, 1, 0, -1.15873, 0, 0, 1, 0.0511894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.456117, 0, 1, 0, -1.15873, 0, 0, 1, 0.168154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.441983, 0, 1, 0, -1.15873, 0, 0, 1, 0.277585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.369977, 0, 1, 0, -1.15873, 0, 0, 1, 0.369703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239022, 0, 1, 0, -1.15873, 0, 0, 1, 0.463838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104982, 0, 1, 0, -1.15873, 0, 0, 1, 0.501874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -1.15873, 0, 0, 1, 0.467692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.311627, 0, 1, 0, -1.06813, 0, 0, 1, -0.28596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.345263, 0, 1, 0, -1.06813, 0, 0, 1, -0.259903, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.399035, 0, 1, 0, -1.06813, 0, 0, 1, -0.173655, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.45319, 0, 1, 0, -1.06813, 0, 0, 1, -0.0611661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.477134, 0, 1, 0, -1.06813, 0, 0, 1, 0.00451767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.485919, 0, 1, 0, -1.06813, 0, 0, 1, 0.0661431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.500538, 0, 1, 0, -1.06813, 0, 0, 1, 0.191987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.483685, 0, 1, 0, -1.06813, 0, 0, 1, 0.309105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.404641, 0, 1, 0, -1.06813, 0, 0, 1, 0.407352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.259721, 0, 1, 0, -1.06813, 0, 0, 1, 0.509845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112289, 0, 1, 0, -1.06813, 0, 0, 1, 0.552303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -1.06813, 0, 0, 1, 0.516108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.334881, 0, 1, 0, -0.977528, 0, 0, 1, -0.295894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.370964, 0, 1, 0, -0.977528, 0, 0, 1, -0.268036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.429663, 0, 1, 0, -0.977528, 0, 0, 1, -0.175702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.489437, 0, 1, 0, -0.977528, 0, 0, 1, -0.0552677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.517334, 0, 1, 0, -0.977528, 0, 0, 1, 0.0149535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.528066, 0, 1, 0, -0.977528, 0, 0, 1, 0.0809362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.54214, 0, 1, 0, -0.977528, 0, 0, 1, 0.21422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.521525, 0, 1, 0, -0.977528, 0, 0, 1, 0.336732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.435356, 0, 1, 0, -0.977528, 0, 0, 1, 0.439599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.277153, 0, 1, 0, -0.977528, 0, 0, 1, 0.550499, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117736, 0, 1, 0, -0.977528, 0, 0, 1, 0.598769, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -0.977528, 0, 0, 1, 0.562725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.357813, 0, 1, 0, -0.886926, 0, 0, 1, -0.305388, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.39563, 0, 1, 0, -0.886926, 0, 0, 1, -0.275665, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.458165, 0, 1, 0, -0.886926, 0, 0, 1, -0.177595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.522529, 0, 1, 0, -0.886926, 0, 0, 1, -0.0497285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.554101, 0, 1, 0, -0.886926, 0, 0, 1, 0.0248347, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.566739, 0, 1, 0, -0.886926, 0, 0, 1, 0.0948648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.579842, 0, 1, 0, -0.886926, 0, 0, 1, 0.234408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.555279, 0, 1, 0, -0.886926, 0, 0, 1, 0.360596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.462664, 0, 1, 0, -0.886926, 0, 0, 1, 0.466876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.292145, 0, 1, 0, -0.886926, 0, 0, 1, 0.586137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121943, 0, 1, 0, -0.886926, 0, 0, 1, 0.641156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -0.886926, 0, 0, 1, 0.606747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.380288, 0, 1, 0, -0.796324, 0, 0, 1, -0.315479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.41984, 0, 1, 0, -0.796324, 0, 0, 1, -0.283983, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.485458, 0, 1, 0, -0.796324, 0, 0, 1, -0.180443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.553175, 0, 1, 0, -0.796324, 0, 0, 1, -0.0454815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.587048, 0, 1, 0, -0.796324, 0, 0, 1, 0.0332734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.600614, 0, 1, 0, -0.796324, 0, 0, 1, 0.107169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.612784, 0, 1, 0, -0.796324, 0, 0, 1, 0.252349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.585421, 0, 1, 0, -0.796324, 0, 0, 1, 0.381567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.488158, 0, 1, 0, -0.796324, 0, 0, 1, 0.490622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306452, 0, 1, 0, -0.796324, 0, 0, 1, 0.618157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126056, 0, 1, 0, -0.796324, 0, 0, 1, 0.680169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -0.796324, 0, 0, 1, 0.647689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.402221, 0, 1, 0, -0.705722, 0, 0, 1, -0.327555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444582, 0, 1, 0, -0.705722, 0, 0, 1, -0.294605, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.51314, 0, 1, 0, -0.705722, 0, 0, 1, -0.18569, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.582828, 0, 1, 0, -0.705722, 0, 0, 1, -0.0436554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.616181, 0, 1, 0, -0.705722, 0, 0, 1, 0.0392327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.628421, 0, 1, 0, -0.705722, 0, 0, 1, 0.117035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.640335, 0, 1, 0, -0.705722, 0, 0, 1, 0.268087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.613128, 0, 1, 0, -0.705722, 0, 0, 1, 0.401252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.51448, 0, 1, 0, -0.705722, 0, 0, 1, 0.513281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.322768, 0, 1, 0, -0.705722, 0, 0, 1, 0.649018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131747, 0, 1, 0, -0.705722, 0, 0, 1, 0.71733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -0.705722, 0, 0, 1, 0.685375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.423572, 0, 1, 0, -0.615119, 0, 0, 1, -0.343366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.471248, 0, 1, 0, -0.615119, 0, 0, 1, -0.309568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.543489, 0, 1, 0, -0.615119, 0, 0, 1, -0.195119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.613685, 0, 1, 0, -0.615119, 0, 0, 1, -0.0455744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.641901, 0, 1, 0, -0.615119, 0, 0, 1, 0.0415277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.648943, 0, 1, 0, -0.615119, 0, 0, 1, 0.123591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.662083, 0, 1, 0, -0.615119, 0, 0, 1, 0.281906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.640279, 0, 1, 0, -0.615119, 0, 0, 1, 0.421992, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.545325, 0, 1, 0, -0.615119, 0, 0, 1, 0.538302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.344717, 0, 1, 0, -0.615119, 0, 0, 1, 0.682241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.141214, 0, 1, 0, -0.615119, 0, 0, 1, 0.754977, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -0.615119, 0, 0, 1, 0.719941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444345, 0, 1, 0, -0.524517, 0, 0, 1, -0.365012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.50164, 0, 1, 0, -0.524517, 0, 0, 1, -0.331331, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.579464, 0, 1, 0, -0.524517, 0, 0, 1, -0.210848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.648691, 0, 1, 0, -0.524517, 0, 0, 1, -0.0527586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.664998, 0, 1, 0, -0.524517, 0, 0, 1, 0.0388247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.661015, 0, 1, 0, -0.524517, 0, 0, 1, 0.125913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.677842, 0, 1, 0, -0.524517, 0, 0, 1, 0.294335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.669452, 0, 1, 0, -0.524517, 0, 0, 1, 0.446871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.585435, 0, 1, 0, -0.524517, 0, 0, 1, 0.57014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.376857, 0, 1, 0, -0.524517, 0, 0, 1, 0.722406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157183, 0, 1, 0, -0.524517, 0, 0, 1, 0.796271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0136875, 0, 1, 0, -0.524517, 0, 0, 1, 0.75183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160678, 0, 1, 0, -1.70235, 0, 0, 1, -0.192001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173135, 0, 1, 0, -1.70235, 0, 0, 1, -0.177036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.190985, 0, 1, 0, -1.70235, 0, 0, 1, -0.132638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207982, 0, 1, 0, -1.70235, 0, 0, 1, -0.0752244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214635, 0, 1, 0, -1.70235, 0, 0, 1, -0.0406427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215881, 0, 1, 0, -1.70235, 0, 0, 1, -0.0094487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219192, 0, 1, 0, -1.70235, 0, 0, 1, 0.0470688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21167, 0, 1, 0, -1.70235, 0, 0, 1, 0.0922582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181101, 0, 1, 0, -1.70235, 0, 0, 1, 0.132694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117726, 0, 1, 0, -1.70235, 0, 0, 1, 0.190133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0537422, 0, 1, 0, -1.70235, 0, 0, 1, 0.225625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -1.70235, 0, 0, 1, 0.222946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178588, 0, 1, 0, -1.61174, 0, 0, 1, -0.204067, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188129, 0, 1, 0, -1.61174, 0, 0, 1, -0.186737, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20501, 0, 1, 0, -1.61174, 0, 0, 1, -0.138506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2236, 0, 1, 0, -1.61174, 0, 0, 1, -0.0765015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.235019, 0, 1, 0, -1.61174, 0, 0, 1, -0.0387185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.24085, 0, 1, 0, -1.61174, 0, 0, 1, -0.00521815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.245267, 0, 1, 0, -1.61174, 0, 0, 1, 0.0575543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232534, 0, 1, 0, -1.61174, 0, 0, 1, 0.108602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192004, 0, 1, 0, -1.61174, 0, 0, 1, 0.155584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123045, 0, 1, 0, -1.61174, 0, 0, 1, 0.215942, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0557289, 0, 1, 0, -1.61174, 0, 0, 1, 0.251591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -1.61174, 0, 0, 1, 0.248118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1984, 0, 1, 0, -1.52114, 0, 0, 1, -0.218421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.209426, 0, 1, 0, -1.52114, 0, 0, 1, -0.199374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.229543, 0, 1, 0, -1.52114, 0, 0, 1, -0.145893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251955, 0, 1, 0, -1.52114, 0, 0, 1, -0.077085, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265684, 0, 1, 0, -1.52114, 0, 0, 1, -0.03529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.273089, 0, 1, 0, -1.52114, 0, 0, 1, 0.00191404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.279718, 0, 1, 0, -1.52114, 0, 0, 1, 0.0742131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265616, 0, 1, 0, -1.52114, 0, 0, 1, 0.135751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217769, 0, 1, 0, -1.52114, 0, 0, 1, 0.191576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139759, 0, 1, 0, -1.52114, 0, 0, 1, 0.25665, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0631967, 0, 1, 0, -1.52114, 0, 0, 1, 0.291469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -1.52114, 0, 0, 1, 0.282766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219657, 0, 1, 0, -1.43054, 0, 0, 1, -0.233607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234755, 0, 1, 0, -1.43054, 0, 0, 1, -0.213192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26074, 0, 1, 0, -1.43054, 0, 0, 1, -0.153547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.288542, 0, 1, 0, -1.43054, 0, 0, 1, -0.0765383, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303492, 0, 1, 0, -1.43054, 0, 0, 1, -0.0302059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310906, 0, 1, 0, -1.43054, 0, 0, 1, 0.0115759, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.320118, 0, 1, 0, -1.43054, 0, 0, 1, 0.0951414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306483, 0, 1, 0, -1.43054, 0, 0, 1, 0.16941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252635, 0, 1, 0, -1.43054, 0, 0, 1, 0.235073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163091, 0, 1, 0, -1.43054, 0, 0, 1, 0.30623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0736059, 0, 1, 0, -1.43054, 0, 0, 1, 0.340234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -1.43054, 0, 0, 1, 0.324237, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.241949, 0, 1, 0, -1.33994, 0, 0, 1, -0.248521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262255, 0, 1, 0, -1.33994, 0, 0, 1, -0.226856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295432, 0, 1, 0, -1.33994, 0, 0, 1, -0.160558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.329601, 0, 1, 0, -1.33994, 0, 0, 1, -0.0746205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.345696, 0, 1, 0, -1.33994, 0, 0, 1, -0.0234632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.352659, 0, 1, 0, -1.33994, 0, 0, 1, 0.0233401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.364265, 0, 1, 0, -1.33994, 0, 0, 1, 0.118679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351403, 0, 1, 0, -1.33994, 0, 0, 1, 0.206025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29189, 0, 1, 0, -1.33994, 0, 0, 1, 0.281484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189197, 0, 1, 0, -1.33994, 0, 0, 1, 0.359715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0849431, 0, 1, 0, -1.33994, 0, 0, 1, 0.393679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -1.33994, 0, 0, 1, 0.370186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264912, 0, 1, 0, -1.24933, 0, 0, 1, -0.262418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29047, 0, 1, 0, -1.24933, 0, 0, 1, -0.239453, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.331136, 0, 1, 0, -1.24933, 0, 0, 1, -0.16635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.372119, 0, 1, 0, -1.24933, 0, 0, 1, -0.0712863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.389945, 0, 1, 0, -1.24933, 0, 0, 1, -0.0152075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.39676, 0, 1, 0, -1.24933, 0, 0, 1, 0.0367239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.410183, 0, 1, 0, -1.24933, 0, 0, 1, 0.143408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.397346, 0, 1, 0, -1.24933, 0, 0, 1, 0.242777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.331874, 0, 1, 0, -1.24933, 0, 0, 1, 0.327221, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215166, 0, 1, 0, -1.24933, 0, 0, 1, 0.413199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0957217, 0, 1, 0, -1.24933, 0, 0, 1, 0.448416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -1.24933, 0, 0, 1, 0.418579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.288229, 0, 1, 0, -1.15873, 0, 0, 1, -0.274909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.318353, 0, 1, 0, -1.15873, 0, 0, 1, -0.250492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366045, 0, 1, 0, -1.15873, 0, 0, 1, -0.170683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.413823, 0, 1, 0, -1.15873, 0, 0, 1, -0.0666862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.43428, 0, 1, 0, -1.15873, 0, 0, 1, -0.00573303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441674, 0, 1, 0, -1.15873, 0, 0, 1, 0.0511894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.456117, 0, 1, 0, -1.15873, 0, 0, 1, 0.168154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441983, 0, 1, 0, -1.15873, 0, 0, 1, 0.277585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.369977, 0, 1, 0, -1.15873, 0, 0, 1, 0.369703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239022, 0, 1, 0, -1.15873, 0, 0, 1, 0.463838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104982, 0, 1, 0, -1.15873, 0, 0, 1, 0.501874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -1.15873, 0, 0, 1, 0.467692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.311627, 0, 1, 0, -1.06813, 0, 0, 1, -0.28596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.345263, 0, 1, 0, -1.06813, 0, 0, 1, -0.259903, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.399035, 0, 1, 0, -1.06813, 0, 0, 1, -0.173655, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.45319, 0, 1, 0, -1.06813, 0, 0, 1, -0.0611661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.477134, 0, 1, 0, -1.06813, 0, 0, 1, 0.00451767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.485919, 0, 1, 0, -1.06813, 0, 0, 1, 0.0661431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.500538, 0, 1, 0, -1.06813, 0, 0, 1, 0.191987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.483685, 0, 1, 0, -1.06813, 0, 0, 1, 0.309105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.404641, 0, 1, 0, -1.06813, 0, 0, 1, 0.407352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.259721, 0, 1, 0, -1.06813, 0, 0, 1, 0.509845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112289, 0, 1, 0, -1.06813, 0, 0, 1, 0.552303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -1.06813, 0, 0, 1, 0.516108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.334881, 0, 1, 0, -0.977528, 0, 0, 1, -0.295894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.370964, 0, 1, 0, -0.977528, 0, 0, 1, -0.268036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.429663, 0, 1, 0, -0.977528, 0, 0, 1, -0.175702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.489437, 0, 1, 0, -0.977528, 0, 0, 1, -0.0552677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.517334, 0, 1, 0, -0.977528, 0, 0, 1, 0.0149535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.528066, 0, 1, 0, -0.977528, 0, 0, 1, 0.0809362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.54214, 0, 1, 0, -0.977528, 0, 0, 1, 0.21422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.521525, 0, 1, 0, -0.977528, 0, 0, 1, 0.336732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.435356, 0, 1, 0, -0.977528, 0, 0, 1, 0.439599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.277153, 0, 1, 0, -0.977528, 0, 0, 1, 0.550499, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117736, 0, 1, 0, -0.977528, 0, 0, 1, 0.598769, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -0.977528, 0, 0, 1, 0.562725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.357813, 0, 1, 0, -0.886926, 0, 0, 1, -0.305388, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.39563, 0, 1, 0, -0.886926, 0, 0, 1, -0.275665, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.458165, 0, 1, 0, -0.886926, 0, 0, 1, -0.177595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.522529, 0, 1, 0, -0.886926, 0, 0, 1, -0.0497285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.554101, 0, 1, 0, -0.886926, 0, 0, 1, 0.0248347, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.566739, 0, 1, 0, -0.886926, 0, 0, 1, 0.0948648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.579842, 0, 1, 0, -0.886926, 0, 0, 1, 0.234408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.555279, 0, 1, 0, -0.886926, 0, 0, 1, 0.360596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.462664, 0, 1, 0, -0.886926, 0, 0, 1, 0.466876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.292145, 0, 1, 0, -0.886926, 0, 0, 1, 0.586137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.121943, 0, 1, 0, -0.886926, 0, 0, 1, 0.641156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -0.886926, 0, 0, 1, 0.606747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.380288, 0, 1, 0, -0.796324, 0, 0, 1, -0.315479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.41984, 0, 1, 0, -0.796324, 0, 0, 1, -0.283983, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.485458, 0, 1, 0, -0.796324, 0, 0, 1, -0.180443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.553175, 0, 1, 0, -0.796324, 0, 0, 1, -0.0454815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.587048, 0, 1, 0, -0.796324, 0, 0, 1, 0.0332734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.600614, 0, 1, 0, -0.796324, 0, 0, 1, 0.107169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.612784, 0, 1, 0, -0.796324, 0, 0, 1, 0.252349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.585421, 0, 1, 0, -0.796324, 0, 0, 1, 0.381567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.488158, 0, 1, 0, -0.796324, 0, 0, 1, 0.490622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306452, 0, 1, 0, -0.796324, 0, 0, 1, 0.618157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126056, 0, 1, 0, -0.796324, 0, 0, 1, 0.680169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -0.796324, 0, 0, 1, 0.647689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.402221, 0, 1, 0, -0.705722, 0, 0, 1, -0.327555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444582, 0, 1, 0, -0.705722, 0, 0, 1, -0.294605, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.51314, 0, 1, 0, -0.705722, 0, 0, 1, -0.18569, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.582828, 0, 1, 0, -0.705722, 0, 0, 1, -0.0436554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.616181, 0, 1, 0, -0.705722, 0, 0, 1, 0.0392327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.628421, 0, 1, 0, -0.705722, 0, 0, 1, 0.117035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.640335, 0, 1, 0, -0.705722, 0, 0, 1, 0.268087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.613128, 0, 1, 0, -0.705722, 0, 0, 1, 0.401252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.51448, 0, 1, 0, -0.705722, 0, 0, 1, 0.513281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.322768, 0, 1, 0, -0.705722, 0, 0, 1, 0.649018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131747, 0, 1, 0, -0.705722, 0, 0, 1, 0.71733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -0.705722, 0, 0, 1, 0.685375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.423572, 0, 1, 0, -0.615119, 0, 0, 1, -0.343366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.471248, 0, 1, 0, -0.615119, 0, 0, 1, -0.309568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.543489, 0, 1, 0, -0.615119, 0, 0, 1, -0.195119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.613685, 0, 1, 0, -0.615119, 0, 0, 1, -0.0455744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.641901, 0, 1, 0, -0.615119, 0, 0, 1, 0.0415277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.648943, 0, 1, 0, -0.615119, 0, 0, 1, 0.123591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.662083, 0, 1, 0, -0.615119, 0, 0, 1, 0.281906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.640279, 0, 1, 0, -0.615119, 0, 0, 1, 0.421992, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.545325, 0, 1, 0, -0.615119, 0, 0, 1, 0.538302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.344717, 0, 1, 0, -0.615119, 0, 0, 1, 0.682241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.141214, 0, 1, 0, -0.615119, 0, 0, 1, 0.754977, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -0.615119, 0, 0, 1, 0.719941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444345, 0, 1, 0, -0.524517, 0, 0, 1, -0.365012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.50164, 0, 1, 0, -0.524517, 0, 0, 1, -0.331331, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.579464, 0, 1, 0, -0.524517, 0, 0, 1, -0.210848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.648691, 0, 1, 0, -0.524517, 0, 0, 1, -0.0527586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.664998, 0, 1, 0, -0.524517, 0, 0, 1, 0.0388247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.661015, 0, 1, 0, -0.524517, 0, 0, 1, 0.125913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.677842, 0, 1, 0, -0.524517, 0, 0, 1, 0.294335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.669452, 0, 1, 0, -0.524517, 0, 0, 1, 0.446871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.585435, 0, 1, 0, -0.524517, 0, 0, 1, 0.57014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.376857, 0, 1, 0, -0.524517, 0, 0, 1, 0.722406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157183, 0, 1, 0, -0.524517, 0, 0, 1, 0.796271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0136875, 0, 1, 0, -0.524517, 0, 0, 1, 0.75183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124045, 0, 1, 0, -1.35438, 0, 0, 1, 0.170878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124974, 0, 1, 0, -1.31867, 0, 0, 1, 0.171307, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.125903, 0, 1, 0, -1.28295, 0, 0, 1, 0.171735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124045, 0, 1, 0, -1.35438, 0, 0, 1, 0.170878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124974, 0, 1, 0, -1.31867, 0, 0, 1, 0.171307, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.125904, 0, 1, 0, -1.28295, 0, 0, 1, 0.171735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.141531, 0, 1, 0, -2.38059, 0, 0, 1, -0.0489166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154187, 0, 1, 0, -2.27316, 0, 0, 1, -0.0465967, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161191, 0, 1, 0, -2.17581, 0, 0, 1, -0.0524685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139989, 0, 1, 0, -2.09305, 0, 0, 1, -0.0742951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.141531, 0, 1, 0, -2.38059, 0, 0, 1, -0.0489166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154187, 0, 1, 0, -2.27316, 0, 0, 1, -0.0465966, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161191, 0, 1, 0, -2.17581, 0, 0, 1, -0.0524684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139989, 0, 1, 0, -2.09305, 0, 0, 1, -0.0742951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0728035, 0, 1, 0, -2.43289, 0, 0, 1, -0.0877052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102334, 0, 1, 0, -2.34533, 0, 0, 1, -0.109489, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104403, 0, 1, 0, -2.26805, 0, 0, 1, -0.113107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0728036, 0, 1, 0, -2.43289, 0, 0, 1, -0.0877054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102334, 0, 1, 0, -2.34533, 0, 0, 1, -0.10949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11176, 0, 1, 0, -2.26474, 0, 0, 1, -0.110401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-07, 0, 1, 0, -2.44704, 0, 0, 1, -0.109956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.60714e-07, 0, 1, 0, -2.36308, 0, 0, 1, -0.154281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00116522, 0, 1, 0, -2.28516, 0, 0, 1, -0.157582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0177134, 0, 1, 0, -2.49412, 0, 0, 1, -0.0372148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0567288, 0, 1, 0, -2.59003, 0, 0, 1, 0.0439553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0280463, 0, 1, 0, -2.57756, 0, 0, 1, 0.12479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138816, 0, 1, 0, -2.27167, 0, 0, 1, -0.047627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102073, 0, 1, 0, -2.10946, 0, 0, 1, -0.0843659, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138816, 0, 1, 0, -2.27167, 0, 0, 1, -0.0476269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102073, 0, 1, 0, -2.10946, 0, 0, 1, -0.0843659, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -2.30708, 0, 0, 1, 0.164801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.13989e-08, 0, 1, 0, -2.10845, 0, 0, 1, 0.221639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.1971, 0, 0, 1, 0.164955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.11754, 0, 0, 1, 0.200261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.02869, 0, 0, 1, 0.241836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.93515, 0, 0, 1, 0.289058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.84067, 0, 0, 1, 0.341204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.74812, 0, 0, 1, 0.397454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.65955, 0, 0, 1, 0.45689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.026652, 0, 1, 0, -1.57613, 0, 0, 1, 0.518495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0495804, 0, 1, 0, -1.49817, 0, 0, 1, 0.581154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0713219, 0, 1, 0, -1.42514, 0, 0, 1, 0.643653, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.091251, 0, 1, 0, -1.35565, 0, 0, 1, 0.70468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109052, 0, 1, 0, -1.28746, 0, 0, 1, 0.762826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124718, 0, 1, 0, -1.21745, 0, 0, 1, 0.816581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138553, 0, 1, 0, -1.14168, 0, 0, 1, 0.86434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151169, 0, 1, 0, -1.05532, 0, 0, 1, 0.904396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163489, 0, 1, 0, -0.952712, 0, 0, 1, 0.934947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.176745, 0, 1, 0, -0.827326, 0, 0, 1, 0.954091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192479, 0, 1, 0, -0.671782, 0, 0, 1, 0.959828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0706801, 0, 1, 0, -2.19335, 0, 0, 1, 0.152751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.076941, 0, 1, 0, -2.11442, 0, 0, 1, 0.195239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0839318, 0, 1, 0, -2.02823, 0, 0, 1, 0.236532, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0925061, 0, 1, 0, -1.93849, 0, 0, 1, 0.277846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103355, 0, 1, 0, -1.84822, 0, 0, 1, 0.320138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117006, 0, 1, 0, -1.75979, 0, 0, 1, 0.364105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133827, 0, 1, 0, -1.67482, 0, 0, 1, 0.410186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15402, 0, 1, 0, -1.59431, 0, 0, 1, 0.45856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177627, 0, 1, 0, -1.51854, 0, 0, 1, 0.509147, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204526, 0, 1, 0, -1.44711, 0, 0, 1, 0.561608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234433, 0, 1, 0, -1.37893, 0, 0, 1, 0.615343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.266902, 0, 1, 0, -1.31225, 0, 0, 1, 0.669496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.301324, 0, 1, 0, -1.2446, 0, 0, 1, 0.722948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.336927, 0, 1, 0, -1.17286, 0, 0, 1, 0.774324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.372779, 0, 1, 0, -1.0932, 0, 0, 1, 0.821988, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.407782, 0, 1, 0, -1.00111, 0, 0, 1, 0.864045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.440677, 0, 1, 0, -0.891408, 0, 0, 1, 0.89834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.470044, 0, 1, 0, -0.758211, 0, 0, 1, 0.922462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186262, 0, 1, 0, -2.16785, 0, 0, 1, 0.0793506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196119, 0, 1, 0, -2.09203, 0, 0, 1, 0.122091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206351, 0, 1, 0, -2.00995, 0, 0, 1, 0.163571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21785, 0, 1, 0, -1.9247, 0, 0, 1, 0.204626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231368, 0, 1, 0, -1.83881, 0, 0, 1, 0.245868, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.247515, 0, 1, 0, -1.7543, 0, 0, 1, 0.287687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.266762, 0, 1, 0, -1.67266, 0, 0, 1, 0.33025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.289435, 0, 1, 0, -1.59485, 0, 0, 1, 0.373499, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.315723, 0, 1, 0, -1.5213, 0, 0, 1, 0.417156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.345671, 0, 1, 0, -1.45191, 0, 0, 1, 0.460719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.379184, 0, 1, 0, -1.38606, 0, 0, 1, 0.503461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416026, 0, 1, 0, -1.32259, 0, 0, 1, 0.544435, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.45582, 0, 1, 0, -1.25981, 0, 0, 1, 0.58247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.498047, 0, 1, 0, -1.19552, 0, 0, 1, 0.616171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.542049, 0, 1, 0, -1.12697, 0, 0, 1, 0.64392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.587023, 0, 1, 0, -1.05089, 0, 0, 1, 0.663878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.632029, 0, 1, 0, -0.963484, 0, 0, 1, 0.673981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.675984, 0, 1, 0, -0.860422, 0, 0, 1, 0.671944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.026652, 0, 1, 0, -1.57613, 0, 0, 1, 0.518495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0495804, 0, 1, 0, -1.49817, 0, 0, 1, 0.581154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0713219, 0, 1, 0, -1.42514, 0, 0, 1, 0.643653, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.091251, 0, 1, 0, -1.35565, 0, 0, 1, 0.70468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109052, 0, 1, 0, -1.28746, 0, 0, 1, 0.762826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124718, 0, 1, 0, -1.21745, 0, 0, 1, 0.816581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138553, 0, 1, 0, -1.14168, 0, 0, 1, 0.86434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151169, 0, 1, 0, -1.05532, 0, 0, 1, 0.904396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163489, 0, 1, 0, -0.952712, 0, 0, 1, 0.934947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.176745, 0, 1, 0, -0.827326, 0, 0, 1, 0.954091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192479, 0, 1, 0, -0.671782, 0, 0, 1, 0.959828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0706801, 0, 1, 0, -2.19335, 0, 0, 1, 0.152751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.076941, 0, 1, 0, -2.11442, 0, 0, 1, 0.195239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0839318, 0, 1, 0, -2.02823, 0, 0, 1, 0.236532, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0925061, 0, 1, 0, -1.93849, 0, 0, 1, 0.277846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103355, 0, 1, 0, -1.84822, 0, 0, 1, 0.320138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117006, 0, 1, 0, -1.75979, 0, 0, 1, 0.364105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133827, 0, 1, 0, -1.67482, 0, 0, 1, 0.410186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15402, 0, 1, 0, -1.59431, 0, 0, 1, 0.45856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177627, 0, 1, 0, -1.51854, 0, 0, 1, 0.509147, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204526, 0, 1, 0, -1.44711, 0, 0, 1, 0.561608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234433, 0, 1, 0, -1.37893, 0, 0, 1, 0.615343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.266902, 0, 1, 0, -1.31225, 0, 0, 1, 0.669496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301324, 0, 1, 0, -1.2446, 0, 0, 1, 0.722948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.336927, 0, 1, 0, -1.17286, 0, 0, 1, 0.774324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.372779, 0, 1, 0, -1.0932, 0, 0, 1, 0.821988, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.407782, 0, 1, 0, -1.00111, 0, 0, 1, 0.864045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.440677, 0, 1, 0, -0.891408, 0, 0, 1, 0.89834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.470044, 0, 1, 0, -0.758211, 0, 0, 1, 0.922462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186262, 0, 1, 0, -2.16785, 0, 0, 1, 0.0793506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196119, 0, 1, 0, -2.09203, 0, 0, 1, 0.122091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206351, 0, 1, 0, -2.00995, 0, 0, 1, 0.163571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.21785, 0, 1, 0, -1.9247, 0, 0, 1, 0.204626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231368, 0, 1, 0, -1.83881, 0, 0, 1, 0.245868, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247515, 0, 1, 0, -1.7543, 0, 0, 1, 0.287687, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.266762, 0, 1, 0, -1.67266, 0, 0, 1, 0.33025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.289435, 0, 1, 0, -1.59485, 0, 0, 1, 0.373499, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.315723, 0, 1, 0, -1.5213, 0, 0, 1, 0.417156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.345671, 0, 1, 0, -1.45191, 0, 0, 1, 0.460719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.379184, 0, 1, 0, -1.38606, 0, 0, 1, 0.503461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416026, 0, 1, 0, -1.32259, 0, 0, 1, 0.544435, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.45582, 0, 1, 0, -1.25981, 0, 0, 1, 0.58247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.498047, 0, 1, 0, -1.19552, 0, 0, 1, 0.616171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.542049, 0, 1, 0, -1.12697, 0, 0, 1, 0.64392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.587023, 0, 1, 0, -1.05089, 0, 0, 1, 0.663878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.632029, 0, 1, 0, -0.963484, 0, 0, 1, 0.673981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.675984, 0, 1, 0, -0.860422, 0, 0, 1, 0.671944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.083424, 0, 1, 0, -2.12072, 0, 0, 1, 0.253623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0935836, 0, 1, 0, -2.05023, 0, 0, 1, 0.288863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103743, 0, 1, 0, -1.97975, 0, 0, 1, 0.324102, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113903, 0, 1, 0, -1.90926, 0, 0, 1, 0.359341, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124062, 0, 1, 0, -1.83877, 0, 0, 1, 0.394581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146397, 0, 1, 0, -1.77453, 0, 0, 1, 0.435491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168732, 0, 1, 0, -1.71029, 0, 0, 1, 0.476401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.191068, 0, 1, 0, -1.64605, 0, 0, 1, 0.517311, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213403, 0, 1, 0, -1.58181, 0, 0, 1, 0.558222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243298, 0, 1, 0, -1.52612, 0, 0, 1, 0.606259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.273193, 0, 1, 0, -1.47044, 0, 0, 1, 0.654297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303089, 0, 1, 0, -1.41476, 0, 0, 1, 0.702334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.332984, 0, 1, 0, -1.35908, 0, 0, 1, 0.750372, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.440441, 0, 1, 0, -1.21709, 0, 0, 1, 0.977314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.083424, 0, 1, 0, -2.12072, 0, 0, 1, 0.253623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0935836, 0, 1, 0, -2.05023, 0, 0, 1, 0.288863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103743, 0, 1, 0, -1.97975, 0, 0, 1, 0.324102, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113903, 0, 1, 0, -1.90926, 0, 0, 1, 0.359341, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124062, 0, 1, 0, -1.83877, 0, 0, 1, 0.394581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.146397, 0, 1, 0, -1.77453, 0, 0, 1, 0.435491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168732, 0, 1, 0, -1.71029, 0, 0, 1, 0.476401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.191068, 0, 1, 0, -1.64605, 0, 0, 1, 0.517311, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213403, 0, 1, 0, -1.58181, 0, 0, 1, 0.558222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243298, 0, 1, 0, -1.52612, 0, 0, 1, 0.606259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.273193, 0, 1, 0, -1.47044, 0, 0, 1, 0.654297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.303089, 0, 1, 0, -1.41476, 0, 0, 1, 0.702334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.332984, 0, 1, 0, -1.35908, 0, 0, 1, 0.750372, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.440441, 0, 1, 0, -1.21709, 0, 0, 1, 0.977314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.35979, 0, 0, 1, 0.0509249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.92857e-08, 0, 1, 0, -2.52382, 0, 0, 1, 0.111887, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.66875, 0, 0, 1, 0.194266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0890723, 0, 1, 0, -2.68996, 0, 0, 1, 0.19799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0996396, 0, 1, 0, -2.7845, 0, 0, 1, 0.24858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110207, 0, 1, 0, -2.87903, 0, 0, 1, 0.29917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0890723, 0, 1, 0, -2.68996, 0, 0, 1, 0.19799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0996396, 0, 1, 0, -2.7845, 0, 0, 1, 0.24858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.110207, 0, 1, 0, -2.87903, 0, 0, 1, 0.29917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 4.46429e-07, 0, 1, 0, -2.30061, 0, 0, 1, 0.285095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.017351, 0, 1, 0, -2.59191, 0, 0, 1, 0.0857408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115038, 0, 1, 0, -2.6048, 0, 0, 1, -0.0454615, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0173506, 0, 1, 0, -2.59191, 0, 0, 1, 0.0857404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115037, 0, 1, 0, -2.6048, 0, 0, 1, -0.0454625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.25e-07, 0, 1, 0, -2.01688, 0, 0, 1, -0.157853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.09775, 0, 1, 0, -1.98983, 0, 0, 1, -0.0872298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.114029, 0, 1, 0, -2.05071, 0, 0, 1, 0.0575814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0573036, 0, 1, 0, -2.00465, 0, 0, 1, 0.146089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.097755, 0, 1, 0, -1.98983, 0, 0, 1, -0.0872298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.114022, 0, 1, 0, -2.05071, 0, 0, 1, 0.0575815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0572951, 0, 1, 0, -2.00465, 0, 0, 1, 0.146089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -1.8485, 0, 0, 1, 0.180421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.32143e-07, 0, 1, 0, -2.10636, 0, 0, 1, -0.180594, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -2.08642, 0, 0, 1, -0.171279, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -1.98935, 0, 0, 1, -0.172548, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.41994, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.827624, 0, 0, 1, -0.0424699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.197069, 0, 0, 1, -0.0159092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175003, 0, 1, 0, -0.0237105, 0, 0, 1, -0.116339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.41994, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157424, 0, 1, 0, -0.827624, 0, 0, 1, -0.0424695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.19707, 0, 0, 1, -0.0158921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175002, 0, 1, 0, -0.0237101, 0, 0, 1, -0.116321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169946, 0, 1, 0, -0.175989, 0, 0, 1, -0.0379271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169946, 0, 1, 0, -0.175989, 0, 0, 1, -0.0379104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.92857e-09, 0, 1, 0, -1.77707, 0, 0, 1, 0.158993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.32143e-07, 0, 1, 0, -2.03493, 0, 0, 1, -0.168923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0572951, 0, 1, 0, -1.94037, 0, 0, 1, 0.146089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.114022, 0, 1, 0, -2.015, 0, 0, 1, 0.0575815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.097755, 0, 1, 0, -1.9184, 0, 0, 1, -0.0872298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0573036, 0, 1, 0, -1.94037, 0, 0, 1, 0.146089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.114029, 0, 1, 0, -2.015, 0, 0, 1, 0.0575814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.09775, 0, 1, 0, -1.9184, 0, 0, 1, -0.0872298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0313576, 0, 1, 0, -2.58418, 0, 0, 1, 0.151342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.32143e-07, 0, 1, 0, -2.22918, 0, 0, 1, 0.256523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104923, 0, 1, 0, -2.83177, 0, 0, 1, 0.273875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0802659, 0, 1, 0, -2.61118, 0, 0, 1, 0.155832, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0603057, 0, 1, 0, -2.43261, 0, 0, 1, 0.0602722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.03133e-08, 0, 1, 0, -2.20777, 0, 0, 1, 0.107847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -2.03788, 0, 0, 1, -0.170644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.25e-07, 0, 1, 0, -1.86207, 0, 0, 1, -0.168722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0314929, 0, 1, 0, -2.58547, 0, 0, 1, 0.151342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.33384e-07, 0, 1, 0, -1.78287, 0, 0, 1, -0.163502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104923, 0, 1, 0, -2.83177, 0, 0, 1, 0.273875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0802659, 0, 1, 0, -2.61118, 0, 0, 1, 0.155832, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0603058, 0, 1, 0, -2.43261, 0, 0, 1, 0.0602723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.26014, 0, 0, 1, 0.0308208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.04299e-07, 0, 1, 0, -1.85015, 0, 0, 1, -0.271022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157188, 0, 1, 0, -2.19057, 0, 0, 1, -0.0292575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157188, 0, 1, 0, -2.19057, 0, 0, 1, -0.0292575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0991164, 0, 1, 0, -2.5838, 0, 0, 1, 0.00353779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0538149, 0, 1, 0, -2.31828, 0, 0, 1, -0.186027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0005836, 0, 1, 0, -2.32412, 0, 0, 1, -0.15263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.99405e-07, 0, 1, 0, -2.20916, 0, 0, 1, -0.0286926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0976212, 0, 1, 0, -2.30503, 0, 0, 1, -0.109034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0186646, 0, 1, 0, -2.1848, 0, 0, 1, -0.0477675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1013, 0, 1, 0, -2.30669, 0, 0, 1, -0.10768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0186641, 0, 1, 0, -2.1848, 0, 0, 1, -0.0477679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171791, 0, 1, 0, -2.13443, 0, 0, 1, -0.0415551, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.141347, 0, 1, 0, -1.99735, 0, 0, 1, -0.0358316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107077, 0, 1, 0, -1.98069, 0, 0, 1, -0.0552323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171791, 0, 1, 0, -2.13443, 0, 0, 1, -0.0415552, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.141347, 0, 1, 0, -1.99735, 0, 0, 1, -0.0358317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107077, 0, 1, 0, -1.98069, 0, 0, 1, -0.0552319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127636, 0, 1, 0, -1.32454, 0, 0, 1, 0.0955229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116844, 0, 1, 0, -1.42578, 0, 0, 1, 0.0916406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127626, 0, 1, 0, -1.32454, 0, 0, 1, 0.0955228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116847, 0, 1, 0, -1.42578, 0, 0, 1, 0.0916405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140371, 0, 1, 0, -1.18976, 0, 0, 1, -0.0231359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14037, 0, 1, 0, -1.18976, 0, 0, 1, -0.0231359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0656249, 0, 1, 0, -1.97762, 0, 0, 1, -0.132671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111602, 0, 1, 0, -1.76178, 0, 0, 1, -0.199516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158383, 0, 1, 0, -1.54591, 0, 0, 1, -0.26567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.065625, 0, 1, 0, -1.97762, 0, 0, 1, -0.132671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111602, 0, 1, 0, -1.76178, 0, 0, 1, -0.199516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158383, 0, 1, 0, -1.54591, 0, 0, 1, -0.26567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0617681, 0, 1, 0, -1.9934, 0, 0, 1, 0.148833, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.098426, 0, 1, 0, -1.84752, 0, 0, 1, 0.187673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0617679, 0, 1, 0, -1.9934, 0, 0, 1, 0.148833, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0984256, 0, 1, 0, -1.84752, 0, 0, 1, 0.187673, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: root
        objectName: "ROOT"
        Node {
            id: joint_000
            objectName: "joint_000"
            position: Qt.vector3d(9.87197e-07, 0.00356805, 0)
        }
        Node {
            id: joint_001
            objectName: "joint_001"
            position: Qt.vector3d(9.87197e-07, 0.00356805, 0)
            Node {
                id: joint_002
                objectName: "joint_002"
                position: Qt.vector3d(0, 1.19078, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    Node {
                        id: joint_004
                        objectName: "joint_004"
                        position: Qt.vector3d(-9.87197e-07, 0.0364866, 0)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            Node {
                                id: waist
                                objectName: "waist"
                                position: Qt.vector3d(0, 0.221831, -0.0454073)
                                Node {
                                    id: joint_013
                                    objectName: "joint_013"
                                    position: Qt.vector3d(0, 0.0546221, 0.0644365)
                                    Node {
                                        id: joint_019
                                        objectName: "joint_019"
                                        position: Qt.vector3d(0.132067, -0.0873429, -0.0053082)
                                        Node {
                                            id: thigh_fk_l
                                            objectName: "thigh_fk_l"
                                            Node {
                                                id: knee_fk_l
                                                objectName: "knee_fk_l"
                                                position: Qt.vector3d(0.0253571, -0.592318, 0.0287485)
                                                Node {
                                                    id: ankle_fk_l
                                                    objectName: "ankle_fk_l"
                                                    position: Qt.vector3d(0.0258607, -0.630554, -0.0265774)
                                                    Node {
                                                        id: joint_023
                                                        objectName: "joint_023"
                                                        position: Qt.vector3d(-0.012423, -0.19727, 0.126501)
                                                    }
                                                }
                                                Node {
                                                    id: joint_105
                                                    objectName: "joint_105"
                                                    position: Qt.vector3d(0.0380191, -0.183792, -0.0377015)
                                                }
                                                Node {
                                                    id: ankle_helper_l
                                                    objectName: "ankle_helper_l"
                                                    position: Qt.vector3d(0.0258606, -0.630554, -0.0265774)
                                                }
                                                Node {
                                                    id: joint_147
                                                    objectName: "joint_147"
                                                    position: Qt.vector3d(0.031728, -0.539188, -0.0398034)
                                                    Node {
                                                        id: joint_943
                                                        objectName: "joint_943"
                                                        position: Qt.vector3d(-0.0192062, -0.112446, 0.0352443)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_102
                                                objectName: "joint_102"
                                                position: Qt.vector3d(0.0083034, -0.193963, 0.00941493)
                                                Node {
                                                    id: joint_988
                                                    objectName: "joint_988"
                                                    position: Qt.vector3d(0, -0.0362227, 4.25747e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_103
                                                objectName: "joint_103"
                                                position: Qt.vector3d(0.0126786, -0.296159, 0.0143748)
                                                Node {
                                                    id: joint_104
                                                    objectName: "joint_104"
                                                    position: Qt.vector3d(0.00823322, -0.0788556, 0.0240865)
                                                }
                                            }
                                            Node {
                                                id: knee_helper_l
                                                objectName: "knee_helper_l"
                                                position: Qt.vector3d(0.0253572, -0.592318, 0.0287488)
                                            }
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                                position: Qt.vector3d(0.0253626, -0.592318, 0.0287493)
                                            }
                                            Node {
                                                id: joint_112
                                                objectName: "joint_112"
                                                position: Qt.vector3d(0.0124808, -0.593758, 0.000439609)
                                            }
                                            Node {
                                                id: joint_149
                                                objectName: "joint_149"
                                                position: Qt.vector3d(0.003629, -0.0598559, 0.119451)
                                                Node {
                                                    id: joint_150
                                                    objectName: "joint_150"
                                                    position: Qt.vector3d(-0.0012718, -0.0458373, 0.00673791)
                                                    Node {
                                                        id: joint_151
                                                        objectName: "joint_151"
                                                        position: Qt.vector3d(-0.00127181, -0.0458374, 0.00673792)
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
                                                position: Qt.vector3d(0.0253571, -0.592318, 0.0287485)
                                                Node {
                                                    id: ankle_l
                                                    objectName: "ankle_l"
                                                    position: Qt.vector3d(0.0258607, -0.630554, -0.0265774)
                                                    Node {
                                                        id: joint_940
                                                        objectName: "joint_940"
                                                        position: Qt.vector3d(-0.00828247, -0.17336, 0.100428)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_024
                                        objectName: "joint_024"
                                        position: Qt.vector3d(-0.132067, -0.0873428, -0.00530783)
                                        Node {
                                            id: thigh_fk_r
                                            objectName: "thigh_fk_r"
                                            Node {
                                                id: knee_fk_r
                                                objectName: "knee_fk_r"
                                                position: Qt.vector3d(-0.0253571, -0.592318, 0.0287486)
                                                Node {
                                                    id: ankle_fk_r
                                                    objectName: "ankle_fk_r"
                                                    position: Qt.vector3d(-0.025861, -0.630555, -0.0265607)
                                                    Node {
                                                        id: joint_028
                                                        objectName: "joint_028"
                                                        position: Qt.vector3d(0.0124234, -0.197269, 0.126502)
                                                    }
                                                }
                                                Node {
                                                    id: joint_109
                                                    objectName: "joint_109"
                                                    position: Qt.vector3d(-0.0380193, -0.183793, -0.0376967)
                                                }
                                                Node {
                                                    id: ankle_helper_r
                                                    objectName: "ankle_helper_r"
                                                    position: Qt.vector3d(-0.0258608, -0.630555, -0.0265615)
                                                }
                                                Node {
                                                    id: joint_148
                                                    objectName: "joint_148"
                                                    position: Qt.vector3d(-0.031728, -0.539188, -0.0397871)
                                                    Node {
                                                        id: joint_942
                                                        objectName: "joint_942"
                                                        position: Qt.vector3d(0.0192065, -0.112446, 0.0352443)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_106
                                                objectName: "joint_106"
                                                position: Qt.vector3d(-0.00830397, -0.193964, 0.0094145)
                                                Node {
                                                    id: joint_987
                                                    objectName: "joint_987"
                                                    position: Qt.vector3d(1.70299e-08, -0.0362227, 2.12874e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_107
                                                objectName: "joint_107"
                                                position: Qt.vector3d(-0.0126784, -0.296159, 0.0143743)
                                                Node {
                                                    id: joint_108
                                                    objectName: "joint_108"
                                                    position: Qt.vector3d(-0.00822919, -0.0788555, 0.0240862)
                                                }
                                            }
                                            Node {
                                                id: knee_helper_r
                                                objectName: "knee_helper_r"
                                                position: Qt.vector3d(-0.025357, -0.592318, 0.0287487)
                                            }
                                            Node {
                                                id: joint_115
                                                objectName: "joint_115"
                                                position: Qt.vector3d(-0.0253572, -0.592318, 0.0287487)
                                            }
                                            Node {
                                                id: joint_116
                                                objectName: "joint_116"
                                                position: Qt.vector3d(-0.0124805, -0.593759, 0.000439)
                                            }
                                            Node {
                                                id: joint_152
                                                objectName: "joint_152"
                                                position: Qt.vector3d(-0.0036292, -0.0598563, 0.119451)
                                                Node {
                                                    id: joint_153
                                                    objectName: "joint_153"
                                                    position: Qt.vector3d(0.00127204, -0.0458373, 0.00673791)
                                                    Node {
                                                        id: joint_154
                                                        objectName: "joint_154"
                                                        position: Qt.vector3d(0.00127201, -0.0458374, 0.00673792)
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
                                                position: Qt.vector3d(-0.0253571, -0.592318, 0.0287486)
                                                Node {
                                                    id: ankle_r
                                                    objectName: "ankle_r"
                                                    position: Qt.vector3d(-0.025861, -0.630555, -0.0265607)
                                                    Node {
                                                        id: joint_936
                                                        objectName: "joint_936"
                                                        position: Qt.vector3d(0.00828181, -0.173359, 0.10043)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_098
                                        objectName: "joint_098"
                                        position: Qt.vector3d(0.116847, -0.0452839, -0.11067)
                                        Node {
                                            id: joint_986
                                            objectName: "joint_986"
                                            position: Qt.vector3d(0, -0.0362223, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_099
                                        objectName: "joint_099"
                                        position: Qt.vector3d(0.127626, -0.146525, -0.114552)
                                        Node {
                                            id: joint_985
                                            objectName: "joint_985"
                                            position: Qt.vector3d(0, -0.0362227, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_100
                                        objectName: "joint_100"
                                        position: Qt.vector3d(-0.116844, -0.0452839, -0.11067)
                                        Node {
                                            id: joint_984
                                            objectName: "joint_984"
                                            position: Qt.vector3d(0, -0.0362223, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_101
                                        objectName: "joint_101"
                                        position: Qt.vector3d(-0.127636, -0.146525, -0.114552)
                                        Node {
                                            id: joint_983
                                            objectName: "joint_983"
                                            position: Qt.vector3d(0, -0.0362227, 0)
                                        }
                                    }
                                }
                                Node {
                                    id: lower_spine
                                    objectName: "lower_spine"
                                    position: Qt.vector3d(0, 0.0608289, 0.0644365)
                                    Node {
                                        id: chest
                                        objectName: "chest"
                                        position: Qt.vector3d(1.78571e-08, 0.127501, 0.00671939)
                                        Node {
                                            id: joint_016
                                            objectName: "joint_016"
                                            position: Qt.vector3d(-1.78571e-08, 0.146977, 0.000488899)
                                            Node {
                                                id: neck
                                                objectName: "neck"
                                                position: Qt.vector3d(-3.57143e-08, 0.251632, -0.061639)
                                                Node {
                                                    id: head
                                                    objectName: "head"
                                                    position: Qt.vector3d(1.78571e-08, 0.111211, 0.0106489)
                                                    Node {
                                                        id: joint_089
                                                        objectName: "joint_089"
                                                        position: Qt.vector3d(1.78571e-08, 0.89926, 0.0548328)
                                                        Node {
                                                            id: joint_090
                                                            objectName: "joint_090"
                                                            position: Qt.vector3d(-1.06399e-06, -0.000183105, 0.123333)
                                                        }
                                                    }
                                                    Node {
                                                        id: eye_l
                                                        objectName: "eye_l"
                                                        position: Qt.vector3d(0.0470102, 0.094282, -0.00443514)
                                                        Node {
                                                            id: joint_092
                                                            objectName: "joint_092"
                                                            position: Qt.vector3d(0.020238, 0.00474453, 0.112907)
                                                        }
                                                    }
                                                    Node {
                                                        id: eye_r
                                                        objectName: "eye_r"
                                                        position: Qt.vector3d(-0.0470102, 0.094285, -0.00443514)
                                                        Node {
                                                            id: joint_094
                                                            objectName: "joint_094"
                                                            position: Qt.vector3d(-0.0202381, 0.00474153, 0.112907)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_095
                                                        objectName: "joint_095"
                                                        position: Qt.vector3d(0.00959745, 0.0047918, 0.129659)
                                                    }
                                                    Node {
                                                        id: joint_096
                                                        objectName: "joint_096"
                                                        position: Qt.vector3d(-0.00959752, 0.0047918, 0.129659)
                                                    }
                                                    Node {
                                                        id: joint_097
                                                        objectName: "joint_097"
                                                        position: Qt.vector3d(1.17857e-06, 0.00558458, 0.133909)
                                                    }
                                                    Node {
                                                        id: joint_753
                                                        objectName: "joint_753"
                                                        position: Qt.vector3d(-0.14153, 0.229782, 0.0736693)
                                                        Node {
                                                            id: joint_754
                                                            objectName: "joint_754"
                                                            position: Qt.vector3d(-0.0126563, -0.107438, -0.00231991)
                                                            Node {
                                                                id: joint_755
                                                                objectName: "joint_755"
                                                                position: Qt.vector3d(-0.00700372, -0.0973429, 0.00587182)
                                                                Node {
                                                                    id: joint_756
                                                                    objectName: "joint_756"
                                                                    position: Qt.vector3d(0.0212012, -0.0827665, 0.0218266)
                                                                }
                                                                Node {
                                                                    id: joint_980
                                                                    objectName: "joint_980"
                                                                    position: Qt.vector3d(-0.0106006, -0.0413832, -0.0109133)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_981
                                                                objectName: "joint_981"
                                                                position: Qt.vector3d(0.0128402, -0.275805, -0.010765)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_982
                                                            objectName: "joint_982"
                                                            position: Qt.vector3d(0.0344532, -0.399908, 0.00631531)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_757
                                                        objectName: "joint_757"
                                                        position: Qt.vector3d(0.141531, 0.229782, 0.0736693)
                                                        Node {
                                                            id: joint_758
                                                            objectName: "joint_758"
                                                            position: Qt.vector3d(0.0126564, -0.107438, -0.00232004)
                                                            Node {
                                                                id: joint_759
                                                                objectName: "joint_759"
                                                                position: Qt.vector3d(0.00700355, -0.0973433, 0.00587184)
                                                                Node {
                                                                    id: joint_760
                                                                    objectName: "joint_760"
                                                                    position: Qt.vector3d(-0.0212012, -0.0827657, 0.0218267)
                                                                }
                                                                Node {
                                                                    id: joint_977
                                                                    objectName: "joint_977"
                                                                    position: Qt.vector3d(0.0106006, -0.0413829, -0.0109133)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_978
                                                                objectName: "joint_978"
                                                                position: Qt.vector3d(-0.0128398, -0.275806, -0.010765)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_979
                                                            objectName: "joint_979"
                                                            position: Qt.vector3d(-0.0344537, -0.399909, 0.00631565)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_761
                                                        objectName: "joint_761"
                                                        position: Qt.vector3d(0.0728035, 0.282077, 0.112458)
                                                        Node {
                                                            id: joint_762
                                                            objectName: "joint_762"
                                                            position: Qt.vector3d(0.0295306, -0.0875593, 0.021784)
                                                            Node {
                                                                id: joint_763
                                                                objectName: "joint_763"
                                                                position: Qt.vector3d(0.00206849, -0.0772753, 0.00361785)
                                                            }
                                                            Node {
                                                                id: joint_975
                                                                objectName: "joint_975"
                                                                position: Qt.vector3d(-0.00103425, -0.0386377, -0.00180892)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_976
                                                            objectName: "joint_976"
                                                            position: Qt.vector3d(-0.0541393, -0.248085, -0.0399373)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_764
                                                        objectName: "joint_764"
                                                        position: Qt.vector3d(-0.0728036, 0.282077, 0.112458)
                                                        Node {
                                                            id: joint_765
                                                            objectName: "joint_765"
                                                            position: Qt.vector3d(-0.0295304, -0.0875596, 0.0217843)
                                                            Node {
                                                                id: joint_766
                                                                objectName: "joint_766"
                                                                position: Qt.vector3d(-0.00942572, -0.0805938, 0.000911389)
                                                            }
                                                            Node {
                                                                id: joint_973
                                                                objectName: "joint_973"
                                                                position: Qt.vector3d(0.00471286, -0.0402968, -0.000455703)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_974
                                                            objectName: "joint_974"
                                                            position: Qt.vector3d(0.054139, -0.248085, -0.0399378)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_767
                                                        objectName: "joint_767"
                                                        position: Qt.vector3d(3.75e-07, 0.296224, 0.134708)
                                                        Node {
                                                            id: joint_768
                                                            objectName: "joint_768"
                                                            position: Qt.vector3d(3.03571e-07, -0.0839552, 0.0443253)
                                                            Node {
                                                                id: joint_769
                                                                objectName: "joint_769"
                                                                position: Qt.vector3d(-0.00116588, -0.0779174, 0.00330135)
                                                            }
                                                            Node {
                                                                id: joint_971
                                                                objectName: "joint_971"
                                                                position: Qt.vector3d(0.00058294, -0.0389587, -0.00165067)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_972
                                                            objectName: "joint_972"
                                                            position: Qt.vector3d(-5.56548e-07, -0.237873, -0.081263)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_770
                                                        objectName: "joint_770"
                                                        position: Qt.vector3d(0.0177134, 0.343308, 0.0619675)
                                                        Node {
                                                            id: joint_771
                                                            objectName: "joint_771"
                                                            position: Qt.vector3d(0.0390154, 0.0959113, -0.08117)
                                                            Node {
                                                                id: joint_772
                                                                objectName: "joint_772"
                                                                position: Qt.vector3d(-0.0847752, -0.0124692, -0.0808349)
                                                            }
                                                            Node {
                                                                id: joint_969
                                                                objectName: "joint_969"
                                                                position: Qt.vector3d(0.0423876, -0.00623458, 0.0404175)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_970
                                                            objectName: "joint_970"
                                                            position: Qt.vector3d(-0.0715283, -0.175837, 0.148812)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_773
                                                        objectName: "joint_773"
                                                        position: Qt.vector3d(0.138816, 0.12086, 0.0723796)
                                                        Node {
                                                            id: joint_774
                                                            objectName: "joint_774"
                                                            position: Qt.vector3d(-0.0367433, -0.162213, 0.036739)
                                                        }
                                                        Node {
                                                            id: joint_968
                                                            objectName: "joint_968"
                                                            position: Qt.vector3d(0.0183717, -0.0811062, -0.0183695)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_775
                                                        objectName: "joint_775"
                                                        position: Qt.vector3d(-0.138816, 0.12086, 0.0723796)
                                                        Node {
                                                            id: joint_776
                                                            objectName: "joint_776"
                                                            position: Qt.vector3d(0.0367433, -0.162213, 0.036739)
                                                        }
                                                        Node {
                                                            id: joint_967
                                                            objectName: "joint_967"
                                                            position: Qt.vector3d(-0.0183717, -0.0811062, -0.0183695)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_777
                                                        objectName: "joint_777"
                                                        position: Qt.vector3d(3.57143e-08, 0.156268, -0.140048)
                                                        Node {
                                                            id: joint_778
                                                            objectName: "joint_778"
                                                            position: Qt.vector3d(-4.9256e-08, -0.198626, -0.0568383)
                                                        }
                                                        Node {
                                                            id: joint_779
                                                            objectName: "joint_779"
                                                            position: Qt.vector3d(-1.78571e-08, -0.109982, -0.000153899)
                                                            Node {
                                                                id: joint_780
                                                                objectName: "joint_780"
                                                                position: Qt.vector3d(0, -0.0795626, -0.0353059)
                                                                Node {
                                                                    id: joint_781
                                                                    objectName: "joint_781"
                                                                    position: Qt.vector3d(0, -0.0888491, -0.0415756)
                                                                    Node {
                                                                        id: joint_782
                                                                        objectName: "joint_782"
                                                                        position: Qt.vector3d(0, -0.0935373, -0.0472217)
                                                                        Node {
                                                                            id: joint_783
                                                                            objectName: "joint_783"
                                                                            position: Qt.vector3d(0, -0.0944835, -0.0521462)
                                                                            Node {
                                                                                id: joint_784
                                                                                objectName: "joint_784"
                                                                                position: Qt.vector3d(0, -0.0925431, -0.0562503)
                                                                                Node {
                                                                                    id: joint_785
                                                                                    objectName: "joint_785"
                                                                                    position: Qt.vector3d(0, -0.0885714, -0.0594359)
                                                                                    Node {
                                                                                        id: joint_786
                                                                                        objectName: "joint_786"
                                                                                        position: Qt.vector3d(0.026652, -0.0834247, -0.0616049)
                                                                                        Node {
                                                                                            id: joint_787
                                                                                            objectName: "joint_787"
                                                                                            position: Qt.vector3d(0.0229284, -0.0779578, -0.0626586)
                                                                                            Node {
                                                                                                id: joint_788
                                                                                                objectName: "joint_788"
                                                                                                position: Qt.vector3d(0.0217415, -0.0730272, -0.0624988)
                                                                                                Node {
                                                                                                    id: joint_789
                                                                                                    objectName: "joint_789"
                                                                                                    position: Qt.vector3d(0.0199291, -0.0694877, -0.0610273)
                                                                                                    Node {
                                                                                                        id: joint_790
                                                                                                        objectName: "joint_790"
                                                                                                        position: Qt.vector3d(0.0178008, -0.0681953, -0.0581457)
                                                                                                        Node {
                                                                                                            id: joint_791
                                                                                                            objectName: "joint_791"
                                                                                                            position: Qt.vector3d(0.0156662, -0.0700058, -0.0537556)
                                                                                                            Node {
                                                                                                                id: joint_792
                                                                                                                objectName: "joint_792"
                                                                                                                position: Qt.vector3d(0.0138349, -0.0757745, -0.0477586)
                                                                                                                Node {
                                                                                                                    id: joint_793
                                                                                                                    objectName: "joint_793"
                                                                                                                    position: Qt.vector3d(0.0126163, -0.0863569, -0.0400566)
                                                                                                                    Node {
                                                                                                                        id: joint_794
                                                                                                                        objectName: "joint_794"
                                                                                                                        position: Qt.vector3d(0.0123201, -0.102609, -0.030551)
                                                                                                                        Node {
                                                                                                                            id: joint_795
                                                                                                                            objectName: "joint_795"
                                                                                                                            position: Qt.vector3d(0.0132559, -0.125386, -0.0191438)
                                                                                                                            Node {
                                                                                                                                id: joint_796
                                                                                                                                objectName: "joint_796"
                                                                                                                                position: Qt.vector3d(0.0157333, -0.155544, -0.00573642)
                                                                                                                            }
                                                                                                                        }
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
                                                                                        id: joint_833
                                                                                        objectName: "joint_833"
                                                                                        position: Qt.vector3d(-0.026652, -0.0834247, -0.0616049)
                                                                                        Node {
                                                                                            id: joint_834
                                                                                            objectName: "joint_834"
                                                                                            position: Qt.vector3d(-0.0229284, -0.0779578, -0.0626586)
                                                                                            Node {
                                                                                                id: joint_835
                                                                                                objectName: "joint_835"
                                                                                                position: Qt.vector3d(-0.0217415, -0.0730272, -0.0624988)
                                                                                                Node {
                                                                                                    id: joint_836
                                                                                                    objectName: "joint_836"
                                                                                                    position: Qt.vector3d(-0.0199291, -0.0694877, -0.0610273)
                                                                                                    Node {
                                                                                                        id: joint_837
                                                                                                        objectName: "joint_837"
                                                                                                        position: Qt.vector3d(-0.0178008, -0.0681953, -0.0581457)
                                                                                                        Node {
                                                                                                            id: joint_838
                                                                                                            objectName: "joint_838"
                                                                                                            position: Qt.vector3d(-0.0156662, -0.0700058, -0.0537556)
                                                                                                            Node {
                                                                                                                id: joint_839
                                                                                                                objectName: "joint_839"
                                                                                                                position: Qt.vector3d(-0.0138349, -0.0757745, -0.0477586)
                                                                                                                Node {
                                                                                                                    id: joint_840
                                                                                                                    objectName: "joint_840"
                                                                                                                    position: Qt.vector3d(-0.0126163, -0.0863569, -0.0400566)
                                                                                                                    Node {
                                                                                                                        id: joint_841
                                                                                                                        objectName: "joint_841"
                                                                                                                        position: Qt.vector3d(-0.0123201, -0.102609, -0.030551)
                                                                                                                        Node {
                                                                                                                            id: joint_842
                                                                                                                            objectName: "joint_842"
                                                                                                                            position: Qt.vector3d(-0.0132559, -0.125386, -0.0191438)
                                                                                                                            Node {
                                                                                                                                id: joint_843
                                                                                                                                objectName: "joint_843"
                                                                                                                                position: Qt.vector3d(-0.0157333, -0.155544, -0.00573642)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_797
                                                            objectName: "joint_797"
                                                            position: Qt.vector3d(0.0706801, -0.113727, 0.0120495)
                                                            Node {
                                                                id: joint_798
                                                                objectName: "joint_798"
                                                                position: Qt.vector3d(0.00626092, -0.0789343, -0.042488)
                                                                Node {
                                                                    id: joint_799
                                                                    objectName: "joint_799"
                                                                    position: Qt.vector3d(0.00699082, -0.0861928, -0.0412929)
                                                                    Node {
                                                                        id: joint_800
                                                                        objectName: "joint_800"
                                                                        position: Qt.vector3d(0.00857422, -0.0897401, -0.0413139)
                                                                        Node {
                                                                            id: joint_801
                                                                            objectName: "joint_801"
                                                                            position: Qt.vector3d(0.0108486, -0.0902608, -0.0422917)
                                                                            Node {
                                                                                id: joint_802
                                                                                objectName: "joint_802"
                                                                                position: Qt.vector3d(0.0136516, -0.0884397, -0.0439672)
                                                                                Node {
                                                                                    id: joint_803
                                                                                    objectName: "joint_803"
                                                                                    position: Qt.vector3d(0.0168206, -0.0849612, -0.0460811)
                                                                                    Node {
                                                                                        id: joint_804
                                                                                        objectName: "joint_804"
                                                                                        position: Qt.vector3d(0.0201931, -0.080511, -0.0483741)
                                                                                        Node {
                                                                                            id: joint_805
                                                                                            objectName: "joint_805"
                                                                                            position: Qt.vector3d(0.0236067, -0.075773, -0.050587)
                                                                                            Node {
                                                                                                id: joint_806
                                                                                                objectName: "joint_806"
                                                                                                position: Qt.vector3d(0.0268989, -0.0714328, -0.0524606)
                                                                                                Node {
                                                                                                    id: joint_807
                                                                                                    objectName: "joint_807"
                                                                                                    position: Qt.vector3d(0.0299072, -0.0681748, -0.0537354)
                                                                                                    Node {
                                                                                                        id: joint_808
                                                                                                        objectName: "joint_808"
                                                                                                        position: Qt.vector3d(0.032469, -0.0666839, -0.0541524)
                                                                                                        Node {
                                                                                                            id: joint_809
                                                                                                            objectName: "joint_809"
                                                                                                            position: Qt.vector3d(0.034422, -0.0676448, -0.0534524)
                                                                                                            Node {
                                                                                                                id: joint_810
                                                                                                                objectName: "joint_810"
                                                                                                                position: Qt.vector3d(0.0356037, -0.0717425, -0.0513759)
                                                                                                                Node {
                                                                                                                    id: joint_811
                                                                                                                    objectName: "joint_811"
                                                                                                                    position: Qt.vector3d(0.0358514, -0.0796617, -0.0476638)
                                                                                                                    Node {
                                                                                                                        id: joint_812
                                                                                                                        objectName: "joint_812"
                                                                                                                        position: Qt.vector3d(0.0350028, -0.0920874, -0.0420568)
                                                                                                                        Node {
                                                                                                                            id: joint_813
                                                                                                                            objectName: "joint_813"
                                                                                                                            position: Qt.vector3d(0.0328954, -0.109704, -0.0342958)
                                                                                                                            Node {
                                                                                                                                id: joint_814
                                                                                                                                objectName: "joint_814"
                                                                                                                                position: Qt.vector3d(0.0293666, -0.133197, -0.0241212)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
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
                                                                    id: joint_880
                                                                    objectName: "joint_880"
                                                                    position: Qt.vector3d(0.00648299, 0.00630406, -0.0583838)
                                                                    Node {
                                                                        id: joint_881
                                                                        objectName: "joint_881"
                                                                        position: Qt.vector3d(0.0101596, -0.0704887, -0.0352394)
                                                                        Node {
                                                                            id: joint_882
                                                                            objectName: "joint_882"
                                                                            position: Qt.vector3d(0.0101596, -0.0704887, -0.0352394)
                                                                            Node {
                                                                                id: joint_883
                                                                                objectName: "joint_883"
                                                                                position: Qt.vector3d(0.0101596, -0.0704885, -0.0352394)
                                                                                Node {
                                                                                    id: joint_884
                                                                                    objectName: "joint_884"
                                                                                    position: Qt.vector3d(0.0101596, -0.0704887, -0.0352394)
                                                                                    Node {
                                                                                        id: joint_885
                                                                                        objectName: "joint_885"
                                                                                        position: Qt.vector3d(0.0223351, -0.0642407, -0.0409102)
                                                                                        Node {
                                                                                            id: joint_886
                                                                                            objectName: "joint_886"
                                                                                            position: Qt.vector3d(0.0223351, -0.0642407, -0.0409102)
                                                                                            Node {
                                                                                                id: joint_887
                                                                                                objectName: "joint_887"
                                                                                                position: Qt.vector3d(0.0223351, -0.0642405, -0.0409102)
                                                                                                Node {
                                                                                                    id: joint_888
                                                                                                    objectName: "joint_888"
                                                                                                    position: Qt.vector3d(0.0223351, -0.0642407, -0.0409102)
                                                                                                    Node {
                                                                                                        id: joint_889
                                                                                                        objectName: "joint_889"
                                                                                                        position: Qt.vector3d(0.0298954, -0.0556816, -0.0480376)
                                                                                                        Node {
                                                                                                            id: joint_890
                                                                                                            objectName: "joint_890"
                                                                                                            position: Qt.vector3d(0.0298953, -0.0556815, -0.0480376)
                                                                                                            Node {
                                                                                                                id: joint_891
                                                                                                                objectName: "joint_891"
                                                                                                                position: Qt.vector3d(0.0298954, -0.0556815, -0.0480375)
                                                                                                                Node {
                                                                                                                    id: joint_892
                                                                                                                    objectName: "joint_892"
                                                                                                                    position: Qt.vector3d(0.0298953, -0.0556816, -0.0480377)
                                                                                                                    Node {
                                                                                                                        id: joint_893
                                                                                                                        objectName: "joint_893"
                                                                                                                        position: Qt.vector3d(0.107457, -0.141993, -0.226942)
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_815
                                                            objectName: "joint_815"
                                                            position: Qt.vector3d(0.186262, -0.139229, 0.0854502)
                                                            Node {
                                                                id: joint_816
                                                                objectName: "joint_816"
                                                                position: Qt.vector3d(0.00985706, -0.0758204, -0.0427407)
                                                                Node {
                                                                    id: joint_817
                                                                    objectName: "joint_817"
                                                                    position: Qt.vector3d(0.0102317, -0.0820755, -0.04148)
                                                                    Node {
                                                                        id: joint_818
                                                                        objectName: "joint_818"
                                                                        position: Qt.vector3d(0.011499, -0.0852564, -0.0410547)
                                                                        Node {
                                                                            id: joint_819
                                                                            objectName: "joint_819"
                                                                            position: Qt.vector3d(0.013518, -0.0858914, -0.0412421)
                                                                            Node {
                                                                                id: joint_820
                                                                                objectName: "joint_820"
                                                                                position: Qt.vector3d(0.0161475, -0.0845097, -0.041819)
                                                                                Node {
                                                                                    id: joint_821
                                                                                    objectName: "joint_821"
                                                                                    position: Qt.vector3d(0.0192463, -0.0816398, -0.0425625)
                                                                                    Node {
                                                                                        id: joint_822
                                                                                        objectName: "joint_822"
                                                                                        position: Qt.vector3d(0.0226734, -0.0778102, -0.0432495)
                                                                                        Node {
                                                                                            id: joint_823
                                                                                            objectName: "joint_823"
                                                                                            position: Qt.vector3d(0.0262877, -0.0735499, -0.0436572)
                                                                                            Node {
                                                                                                id: joint_824
                                                                                                objectName: "joint_824"
                                                                                                position: Qt.vector3d(0.029948, -0.0693876, -0.0435626)
                                                                                                Node {
                                                                                                    id: joint_825
                                                                                                    objectName: "joint_825"
                                                                                                    position: Qt.vector3d(0.0335132, -0.0658519, -0.0427426)
                                                                                                    Node {
                                                                                                        id: joint_826
                                                                                                        objectName: "joint_826"
                                                                                                        position: Qt.vector3d(0.0368422, -0.0634717, -0.0409741)
                                                                                                        Node {
                                                                                                            id: joint_827
                                                                                                            objectName: "joint_827"
                                                                                                            position: Qt.vector3d(0.0397941, -0.0627755, -0.0380346)
                                                                                                            Node {
                                                                                                                id: joint_828
                                                                                                                objectName: "joint_828"
                                                                                                                position: Qt.vector3d(0.0422273, -0.064292, -0.0337006)
                                                                                                                Node {
                                                                                                                    id: joint_829
                                                                                                                    objectName: "joint_829"
                                                                                                                    position: Qt.vector3d(0.0440013, -0.0685502, -0.0277495)
                                                                                                                    Node {
                                                                                                                        id: joint_830
                                                                                                                        objectName: "joint_830"
                                                                                                                        position: Qt.vector3d(0.0449745, -0.0760787, -0.019958)
                                                                                                                        Node {
                                                                                                                            id: joint_831
                                                                                                                            objectName: "joint_831"
                                                                                                                            position: Qt.vector3d(0.0450059, -0.0874062, -0.0101034)
                                                                                                                            Node {
                                                                                                                                id: joint_832
                                                                                                                                objectName: "joint_832"
                                                                                                                                position: Qt.vector3d(0.0439546, -0.103061, 0.00203753)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_844
                                                            objectName: "joint_844"
                                                            position: Qt.vector3d(-0.0706801, -0.113727, 0.0120495)
                                                            Node {
                                                                id: joint_845
                                                                objectName: "joint_845"
                                                                position: Qt.vector3d(-0.00626092, -0.0789343, -0.042488)
                                                                Node {
                                                                    id: joint_846
                                                                    objectName: "joint_846"
                                                                    position: Qt.vector3d(-0.00699082, -0.0861928, -0.0412929)
                                                                    Node {
                                                                        id: joint_847
                                                                        objectName: "joint_847"
                                                                        position: Qt.vector3d(-0.00857422, -0.0897401, -0.0413139)
                                                                        Node {
                                                                            id: joint_848
                                                                            objectName: "joint_848"
                                                                            position: Qt.vector3d(-0.0108486, -0.0902608, -0.0422917)
                                                                            Node {
                                                                                id: joint_849
                                                                                objectName: "joint_849"
                                                                                position: Qt.vector3d(-0.0136516, -0.0884397, -0.0439672)
                                                                                Node {
                                                                                    id: joint_850
                                                                                    objectName: "joint_850"
                                                                                    position: Qt.vector3d(-0.0168206, -0.0849612, -0.0460811)
                                                                                    Node {
                                                                                        id: joint_851
                                                                                        objectName: "joint_851"
                                                                                        position: Qt.vector3d(-0.0201931, -0.080511, -0.0483741)
                                                                                        Node {
                                                                                            id: joint_852
                                                                                            objectName: "joint_852"
                                                                                            position: Qt.vector3d(-0.0236067, -0.075773, -0.050587)
                                                                                            Node {
                                                                                                id: joint_853
                                                                                                objectName: "joint_853"
                                                                                                position: Qt.vector3d(-0.0268989, -0.0714328, -0.0524606)
                                                                                                Node {
                                                                                                    id: joint_854
                                                                                                    objectName: "joint_854"
                                                                                                    position: Qt.vector3d(-0.0299072, -0.0681748, -0.0537354)
                                                                                                    Node {
                                                                                                        id: joint_855
                                                                                                        objectName: "joint_855"
                                                                                                        position: Qt.vector3d(-0.032469, -0.0666839, -0.0541524)
                                                                                                        Node {
                                                                                                            id: joint_856
                                                                                                            objectName: "joint_856"
                                                                                                            position: Qt.vector3d(-0.034422, -0.0676448, -0.0534524)
                                                                                                            Node {
                                                                                                                id: joint_857
                                                                                                                objectName: "joint_857"
                                                                                                                position: Qt.vector3d(-0.0356037, -0.0717425, -0.0513759)
                                                                                                                Node {
                                                                                                                    id: joint_858
                                                                                                                    objectName: "joint_858"
                                                                                                                    position: Qt.vector3d(-0.0358514, -0.0796617, -0.0476638)
                                                                                                                    Node {
                                                                                                                        id: joint_859
                                                                                                                        objectName: "joint_859"
                                                                                                                        position: Qt.vector3d(-0.0350028, -0.0920874, -0.0420568)
                                                                                                                        Node {
                                                                                                                            id: joint_860
                                                                                                                            objectName: "joint_860"
                                                                                                                            position: Qt.vector3d(-0.0328954, -0.109704, -0.0342958)
                                                                                                                            Node {
                                                                                                                                id: joint_861
                                                                                                                                objectName: "joint_861"
                                                                                                                                position: Qt.vector3d(-0.0293666, -0.133197, -0.0241212)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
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
                                                                    id: joint_894
                                                                    objectName: "joint_894"
                                                                    position: Qt.vector3d(-0.00648299, 0.00630406, -0.0583838)
                                                                    Node {
                                                                        id: joint_895
                                                                        objectName: "joint_895"
                                                                        position: Qt.vector3d(-0.0101596, -0.0704887, -0.0352395)
                                                                        Node {
                                                                            id: joint_896
                                                                            objectName: "joint_896"
                                                                            position: Qt.vector3d(-0.0101596, -0.0704887, -0.0352394)
                                                                            Node {
                                                                                id: joint_897
                                                                                objectName: "joint_897"
                                                                                position: Qt.vector3d(-0.0101596, -0.0704885, -0.0352394)
                                                                                Node {
                                                                                    id: joint_898
                                                                                    objectName: "joint_898"
                                                                                    position: Qt.vector3d(-0.0101596, -0.0704887, -0.0352394)
                                                                                    Node {
                                                                                        id: joint_899
                                                                                        objectName: "joint_899"
                                                                                        position: Qt.vector3d(-0.0223351, -0.0642407, -0.0409102)
                                                                                        Node {
                                                                                            id: joint_900
                                                                                            objectName: "joint_900"
                                                                                            position: Qt.vector3d(-0.0223351, -0.0642407, -0.0409102)
                                                                                            Node {
                                                                                                id: joint_901
                                                                                                objectName: "joint_901"
                                                                                                position: Qt.vector3d(-0.0223351, -0.0642405, -0.0409102)
                                                                                                Node {
                                                                                                    id: joint_902
                                                                                                    objectName: "joint_902"
                                                                                                    position: Qt.vector3d(-0.0223351, -0.0642407, -0.0409102)
                                                                                                    Node {
                                                                                                        id: joint_903
                                                                                                        objectName: "joint_903"
                                                                                                        position: Qt.vector3d(-0.0298954, -0.0556816, -0.0480376)
                                                                                                        Node {
                                                                                                            id: joint_904
                                                                                                            objectName: "joint_904"
                                                                                                            position: Qt.vector3d(-0.0298953, -0.0556815, -0.0480376)
                                                                                                            Node {
                                                                                                                id: joint_905
                                                                                                                objectName: "joint_905"
                                                                                                                position: Qt.vector3d(-0.0298954, -0.0556815, -0.0480375)
                                                                                                                Node {
                                                                                                                    id: joint_906
                                                                                                                    objectName: "joint_906"
                                                                                                                    position: Qt.vector3d(-0.0298953, -0.0556816, -0.0480377)
                                                                                                                    Node {
                                                                                                                        id: joint_907
                                                                                                                        objectName: "joint_907"
                                                                                                                        position: Qt.vector3d(-0.107457, -0.141993, -0.226942)
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_862
                                                            objectName: "joint_862"
                                                            position: Qt.vector3d(-0.186262, -0.139229, 0.0854502)
                                                            Node {
                                                                id: joint_863
                                                                objectName: "joint_863"
                                                                position: Qt.vector3d(-0.00985706, -0.0758204, -0.0427407)
                                                                Node {
                                                                    id: joint_864
                                                                    objectName: "joint_864"
                                                                    position: Qt.vector3d(-0.0102317, -0.0820755, -0.04148)
                                                                    Node {
                                                                        id: joint_865
                                                                        objectName: "joint_865"
                                                                        position: Qt.vector3d(-0.011499, -0.0852564, -0.0410547)
                                                                        Node {
                                                                            id: joint_866
                                                                            objectName: "joint_866"
                                                                            position: Qt.vector3d(-0.013518, -0.0858914, -0.0412421)
                                                                            Node {
                                                                                id: joint_867
                                                                                objectName: "joint_867"
                                                                                position: Qt.vector3d(-0.0161475, -0.0845097, -0.041819)
                                                                                Node {
                                                                                    id: joint_868
                                                                                    objectName: "joint_868"
                                                                                    position: Qt.vector3d(-0.0192463, -0.0816398, -0.0425625)
                                                                                    Node {
                                                                                        id: joint_869
                                                                                        objectName: "joint_869"
                                                                                        position: Qt.vector3d(-0.0226734, -0.0778102, -0.0432495)
                                                                                        Node {
                                                                                            id: joint_870
                                                                                            objectName: "joint_870"
                                                                                            position: Qt.vector3d(-0.0262877, -0.0735499, -0.0436572)
                                                                                            Node {
                                                                                                id: joint_871
                                                                                                objectName: "joint_871"
                                                                                                position: Qt.vector3d(-0.029948, -0.0693876, -0.0435626)
                                                                                                Node {
                                                                                                    id: joint_872
                                                                                                    objectName: "joint_872"
                                                                                                    position: Qt.vector3d(-0.0335132, -0.0658519, -0.0427426)
                                                                                                    Node {
                                                                                                        id: joint_873
                                                                                                        objectName: "joint_873"
                                                                                                        position: Qt.vector3d(-0.0368422, -0.0634717, -0.0409741)
                                                                                                        Node {
                                                                                                            id: joint_874
                                                                                                            objectName: "joint_874"
                                                                                                            position: Qt.vector3d(-0.0397941, -0.0627755, -0.0380346)
                                                                                                            Node {
                                                                                                                id: joint_875
                                                                                                                objectName: "joint_875"
                                                                                                                position: Qt.vector3d(-0.0422273, -0.064292, -0.0337006)
                                                                                                                Node {
                                                                                                                    id: joint_876
                                                                                                                    objectName: "joint_876"
                                                                                                                    position: Qt.vector3d(-0.0440013, -0.0685502, -0.0277495)
                                                                                                                    Node {
                                                                                                                        id: joint_877
                                                                                                                        objectName: "joint_877"
                                                                                                                        position: Qt.vector3d(-0.0449745, -0.0760787, -0.019958)
                                                                                                                        Node {
                                                                                                                            id: joint_878
                                                                                                                            objectName: "joint_878"
                                                                                                                            position: Qt.vector3d(-0.0450059, -0.0874062, -0.0101034)
                                                                                                                            Node {
                                                                                                                                id: joint_879
                                                                                                                                objectName: "joint_879"
                                                                                                                                position: Qt.vector3d(-0.0439546, -0.103061, 0.00203753)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_957
                                                            objectName: "joint_957"
                                                            position: Qt.vector3d(4.24562e-08, -0.0993131, 0.0569536)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_908
                                                        objectName: "joint_908"
                                                        position: Qt.vector3d(0, 0.208982, -0.0261722)
                                                        Node {
                                                            id: joint_909
                                                            objectName: "joint_909"
                                                            position: Qt.vector3d(-7.14286e-08, 0.164024, -0.0609623)
                                                            Node {
                                                                id: joint_910
                                                                objectName: "joint_910"
                                                                position: Qt.vector3d(8.92857e-08, 0.144932, -0.0823789)
                                                                Node {
                                                                    id: joint_911
                                                                    objectName: "joint_911"
                                                                    position: Qt.vector3d(0.0890723, 0.0212097, -0.00372369)
                                                                    Node {
                                                                        id: joint_912
                                                                        objectName: "joint_912"
                                                                        position: Qt.vector3d(0.0105673, 0.0945383, -0.0505901)
                                                                        Node {
                                                                            id: joint_913
                                                                            objectName: "joint_913"
                                                                            position: Qt.vector3d(0.0105675, 0.0945366, -0.05059)
                                                                            Node {
                                                                                id: joint_954
                                                                                objectName: "joint_954"
                                                                                position: Qt.vector3d(-0.00528375, -0.0472682, 0.025295)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_955
                                                                            objectName: "joint_955"
                                                                            position: Qt.vector3d(-0.0193737, -0.173317, 0.0927483)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_956
                                                                        objectName: "joint_956"
                                                                        position: Qt.vector3d(-0.0287666, -0.257354, 0.137718)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_914
                                                                    objectName: "joint_914"
                                                                    position: Qt.vector3d(-0.0890723, 0.0212097, -0.00372376)
                                                                    Node {
                                                                        id: joint_915
                                                                        objectName: "joint_915"
                                                                        position: Qt.vector3d(-0.0105673, 0.0945383, -0.0505901)
                                                                        Node {
                                                                            id: joint_916
                                                                            objectName: "joint_916"
                                                                            position: Qt.vector3d(-0.0105675, 0.0945369, -0.0505899)
                                                                            Node {
                                                                                id: joint_962
                                                                                objectName: "joint_962"
                                                                                position: Qt.vector3d(0.00528374, -0.0472685, 0.0252949)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_963
                                                                            objectName: "joint_963"
                                                                            position: Qt.vector3d(0.0193737, -0.173318, 0.0927482)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_964
                                                                        objectName: "joint_964"
                                                                        position: Qt.vector3d(0.0287665, -0.257354, 0.137718)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_965
                                                                    objectName: "joint_965"
                                                                    position: Qt.vector3d(0, -0.408614, 0.163445)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_966
                                                                objectName: "joint_966"
                                                                position: Qt.vector3d(-4.15013e-07, -0.673664, 0.382909)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_917
                                                            objectName: "joint_917"
                                                            position: Qt.vector3d(-4.28571e-07, -0.0591839, -0.23417)
                                                            Node {
                                                                id: joint_953
                                                                objectName: "joint_953"
                                                                position: Qt.vector3d(2.14286e-07, -0.071429, 0.0285714)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_918
                                                            objectName: "joint_918"
                                                            position: Qt.vector3d(-0.017351, 0.232116, -0.0348159)
                                                            Node {
                                                                id: joint_919
                                                                objectName: "joint_919"
                                                                position: Qt.vector3d(-0.0976874, 0.0128885, 0.131202)
                                                            }
                                                            Node {
                                                                id: joint_952
                                                                objectName: "joint_952"
                                                                position: Qt.vector3d(0.0487086, -0.00772694, -0.0656011)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_920
                                                            objectName: "joint_920"
                                                            position: Qt.vector3d(0.0173506, 0.232116, -0.0348155)
                                                            Node {
                                                                id: joint_921
                                                                objectName: "joint_921"
                                                                position: Qt.vector3d(0.0976869, 0.0128885, 0.131203)
                                                            }
                                                            Node {
                                                                id: joint_960
                                                                objectName: "joint_960"
                                                                position: Qt.vector3d(-0.0488434, -0.00644439, -0.0656014)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_961
                                                            objectName: "joint_961"
                                                            position: Qt.vector3d(2.51241e-07, -0.576929, 0.214427)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_029
                                                objectName: "joint_029"
                                                position: Qt.vector3d(-0.01764, 0.224872, -0.0716696)
                                                Node {
                                                    id: clavicle_r
                                                    objectName: "clavicle_r"
                                                    Node {
                                                        id: joint_031
                                                        objectName: "joint_031"
                                                        position: Qt.vector3d(-0.120697, -0.0250448, -0.00226673)
                                                        Node {
                                                            id: upper_arm_r
                                                            objectName: "upper_arm_r"
                                                            Node {
                                                                id: joint_033
                                                                objectName: "joint_033"
                                                                position: Qt.vector3d(-0.167134, -0.134133, -0.00233185)
                                                            }
                                                            Node {
                                                                id: joint_034
                                                                objectName: "joint_034"
                                                                position: Qt.vector3d(-0.0891379, -0.0715373, -0.00124366)
                                                            }
                                                            Node {
                                                                id: joint_035
                                                                objectName: "joint_035"
                                                                position: Qt.vector3d(-0.144849, -0.116248, -0.00202094)
                                                            }
                                                            Node {
                                                                id: joint_036
                                                                objectName: "joint_036"
                                                                position: Qt.vector3d(-0.20056, -0.160959, -0.00279823)
                                                                Node {
                                                                    id: forearm_r
                                                                    objectName: "forearm_r"
                                                                    position: Qt.vector3d(-0.0779957, -0.0625951, -0.00108819)
                                                                    Node {
                                                                        id: joint_038
                                                                        objectName: "joint_038"
                                                                        position: Qt.vector3d(-0.137516, -0.110278, 0.00297554)
                                                                        Node {
                                                                            id: wrist_r
                                                                            objectName: "wrist_r"
                                                                            position: Qt.vector3d(-0.0916775, -0.0735186, 0.00198369)
                                                                            Node {
                                                                                id: joint_043
                                                                                objectName: "joint_043"
                                                                                position: Qt.vector3d(-0.0216381, -0.0557577, 0)
                                                                            }
                                                                            Node {
                                                                                id: thumb_base_r
                                                                                objectName: "thumb_base_r"
                                                                                position: Qt.vector3d(-0.0048211, -0.01066, 0.0280543)
                                                                                Node {
                                                                                    id: thumb_middle_r
                                                                                    objectName: "thumb_middle_r"
                                                                                    position: Qt.vector3d(-0.0257132, -0.0370027, 0.0304586)
                                                                                    Node {
                                                                                        id: thumb_tip_r
                                                                                        objectName: "thumb_tip_r"
                                                                                        position: Qt.vector3d(-0.0226625, -0.0319165, 0.0160191)
                                                                                    }
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: index_base_r
                                                                                objectName: "index_base_r"
                                                                                position: Qt.vector3d(-0.0800277, -0.054904, 0.0356396)
                                                                                Node {
                                                                                    id: index_middle_r
                                                                                    objectName: "index_middle_r"
                                                                                    position: Qt.vector3d(-0.0405359, -0.0386926, -0.00172433)
                                                                                    Node {
                                                                                        id: index_tip_r
                                                                                        objectName: "index_tip_r"
                                                                                        position: Qt.vector3d(-0.0256867, -0.0183953, -0.00147468)
                                                                                    }
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: middle_base_r
                                                                                objectName: "middle_base_r"
                                                                                position: Qt.vector3d(-0.0812593, -0.0510228, 0.0095901)
                                                                                Node {
                                                                                    id: middle_middle_r
                                                                                    objectName: "middle_middle_r"
                                                                                    position: Qt.vector3d(-0.0395079, -0.0387651, -0.000128469)
                                                                                    Node {
                                                                                        id: middle_tip_r
                                                                                        objectName: "middle_tip_r"
                                                                                        position: Qt.vector3d(-0.0292367, -0.0206164, -0.000142574)
                                                                                    }
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: ring_base_r
                                                                                objectName: "ring_base_r"
                                                                                position: Qt.vector3d(-0.0752131, -0.0513055, -0.0171541)
                                                                                Node {
                                                                                    id: ring_middle_r
                                                                                    objectName: "ring_middle_r"
                                                                                    position: Qt.vector3d(-0.0373756, -0.0378611, 0.0014099)
                                                                                    Node {
                                                                                        id: ring_tip_r
                                                                                        objectName: "ring_tip_r"
                                                                                        position: Qt.vector3d(-0.0242513, -0.0188996, 0.000979905)
                                                                                    }
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: pinky_base_r
                                                                                objectName: "pinky_base_r"
                                                                                position: Qt.vector3d(-0.0641705, -0.0552251, -0.0443962)
                                                                                Node {
                                                                                    id: pinky_middle_r
                                                                                    objectName: "pinky_middle_r"
                                                                                    position: Qt.vector3d(-0.0251525, -0.0312072, 0.00263547)
                                                                                    Node {
                                                                                        id: pinky_tip_r
                                                                                        objectName: "pinky_tip_r"
                                                                                        position: Qt.vector3d(-0.0187197, -0.0177648, 0.00136539)
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_039
                                                                        objectName: "joint_039"
                                                                        position: Qt.vector3d(-0.073342, -0.058815, 0.00158695)
                                                                        Node {
                                                                            id: joint_141
                                                                            objectName: "joint_141"
                                                                            position: Qt.vector3d(0.00380996, 0.0085922, 0.00138517)
                                                                            Node {
                                                                                id: joint_142
                                                                                objectName: "joint_142"
                                                                                position: Qt.vector3d(-0.0816473, -0.0588247, -5.96046e-08)
                                                                                Node {
                                                                                    id: joint_143
                                                                                    objectName: "joint_143"
                                                                                    position: Qt.vector3d(-2.04359e-07, 2.72478e-07, 1.70299e-08)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_040
                                                                        objectName: "joint_040"
                                                                        position: Qt.vector3d(-0.119181, -0.0955742, 0.0025788)
                                                                    }
                                                                    Node {
                                                                        id: joint_041
                                                                        objectName: "joint_041"
                                                                        position: Qt.vector3d(-0.165019, -0.132334, 0.00357065)
                                                                    }
                                                                    Node {
                                                                        id: joint_122
                                                                        objectName: "joint_122"
                                                                        position: Qt.vector3d(-0.229194, -0.183797, 0.00495924)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_119
                                                                    objectName: "joint_119"
                                                                    position: Qt.vector3d(-0.0779954, -0.0625951, -0.00108827)
                                                                }
                                                                Node {
                                                                    id: joint_120
                                                                    objectName: "joint_120"
                                                                    position: Qt.vector3d(-0.0779961, -0.0625962, -0.00108828)
                                                                }
                                                                Node {
                                                                    id: joint_121
                                                                    objectName: "joint_121"
                                                                    position: Qt.vector3d(-0.0779957, -0.0625951, -0.00108821)
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_118
                                                        objectName: "joint_118"
                                                        position: Qt.vector3d(-0.120697, -0.0250448, -0.00226675)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_059
                                                objectName: "joint_059"
                                                position: Qt.vector3d(0.0176398, 0.224872, -0.0716697)
                                                Node {
                                                    id: clavicle_l
                                                    objectName: "clavicle_l"
                                                    Node {
                                                        id: joint_061
                                                        objectName: "joint_061"
                                                        position: Qt.vector3d(0.120697, -0.0250448, -0.00226707)
                                                        Node {
                                                            id: upper_arm_l
                                                            objectName: "upper_arm_l"
                                                            Node {
                                                                id: joint_063
                                                                objectName: "joint_063"
                                                                position: Qt.vector3d(0.167134, -0.134133, -0.00233223)
                                                            }
                                                            Node {
                                                                id: joint_064
                                                                objectName: "joint_064"
                                                                position: Qt.vector3d(0.0891379, -0.0715373, -0.00124386)
                                                            }
                                                            Node {
                                                                id: joint_065
                                                                objectName: "joint_065"
                                                                position: Qt.vector3d(0.144849, -0.116248, -0.00202127)
                                                            }
                                                            Node {
                                                                id: joint_066
                                                                objectName: "joint_066"
                                                                position: Qt.vector3d(0.20056, -0.160959, -0.00279867)
                                                                Node {
                                                                    id: forearm_l
                                                                    objectName: "forearm_l"
                                                                    position: Qt.vector3d(0.0779956, -0.0625951, -0.00108837)
                                                                    Node {
                                                                        id: joint_068
                                                                        objectName: "joint_068"
                                                                        position: Qt.vector3d(0.137516, -0.110277, 0.00301295)
                                                                        Node {
                                                                            id: wrist_l
                                                                            objectName: "wrist_l"
                                                                            position: Qt.vector3d(0.0916774, -0.0735178, 0.00200863)
                                                                            Node {
                                                                                id: joint_073
                                                                                objectName: "joint_073"
                                                                                position: Qt.vector3d(0.0216375, -0.0557568, 0)
                                                                            }
                                                                            Node {
                                                                                id: thumb_base_l
                                                                                objectName: "thumb_base_l"
                                                                                position: Qt.vector3d(0.0048166, -0.0106562, 0.0280565)
                                                                                Node {
                                                                                    id: thumb_middle_l
                                                                                    objectName: "thumb_middle_l"
                                                                                    position: Qt.vector3d(0.0257084, -0.0369986, 0.0304678)
                                                                                    Node {
                                                                                        id: thumb_tip_l
                                                                                        objectName: "thumb_tip_l"
                                                                                        position: Qt.vector3d(0.0226592, -0.0319146, 0.016027)
                                                                                    }
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: index_base_l
                                                                                objectName: "index_base_l"
                                                                                position: Qt.vector3d(0.0800219, -0.0548988, 0.0356601)
                                                                                Node {
                                                                                    id: index_middle_l
                                                                                    objectName: "index_middle_l"
                                                                                    position: Qt.vector3d(0.0405373, -0.0386915, -0.00171261)
                                                                                    Node {
                                                                                        id: index_tip_l
                                                                                        objectName: "index_tip_l"
                                                                                        position: Qt.vector3d(0.0256876, -0.0183952, -0.00146803)
                                                                                    }
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: middle_base_l
                                                                                objectName: "middle_base_l"
                                                                                position: Qt.vector3d(0.0812578, -0.0510212, 0.00961029)
                                                                                Node {
                                                                                    id: middle_middle_l
                                                                                    objectName: "middle_middle_l"
                                                                                    position: Qt.vector3d(0.0395081, -0.0387651, -0.000116765)
                                                                                    Node {
                                                                                        id: middle_tip_l
                                                                                        objectName: "middle_tip_l"
                                                                                        position: Qt.vector3d(0.0292367, -0.0206163, -0.000135005)
                                                                                    }
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: ring_base_l
                                                                                objectName: "ring_base_l"
                                                                                position: Qt.vector3d(0.0752161, -0.0513073, -0.0171349)
                                                                                Node {
                                                                                    id: ring_middle_l
                                                                                    objectName: "ring_middle_l"
                                                                                    position: Qt.vector3d(0.0373743, -0.0378621, 0.00142101)
                                                                                    Node {
                                                                                        id: ring_tip_l
                                                                                        objectName: "ring_tip_l"
                                                                                        position: Qt.vector3d(0.0242508, -0.0188999, 0.000986397)
                                                                                    }
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: pinky_base_l
                                                                                objectName: "pinky_base_l"
                                                                                position: Qt.vector3d(0.0641779, -0.0552307, -0.0443783)
                                                                                Node {
                                                                                    id: pinky_middle_l
                                                                                    objectName: "pinky_middle_l"
                                                                                    position: Qt.vector3d(0.0251509, -0.0312078, 0.00264362)
                                                                                    Node {
                                                                                        id: pinky_tip_l
                                                                                        objectName: "pinky_tip_l"
                                                                                        position: Qt.vector3d(0.0187188, -0.0177655, 0.00137075)
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_069
                                                                        objectName: "joint_069"
                                                                        position: Qt.vector3d(0.073342, -0.0588146, 0.00160691)
                                                                        Node {
                                                                            id: joint_144
                                                                            objectName: "joint_144"
                                                                            position: Qt.vector3d(-0.00380996, 0.00859233, 0.00138463)
                                                                            Node {
                                                                                id: joint_145
                                                                                objectName: "joint_145"
                                                                                position: Qt.vector3d(0.0816475, -0.0588243, 2.14747e-05)
                                                                                Node {
                                                                                    id: joint_146
                                                                                    objectName: "joint_146"
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_070
                                                                        objectName: "joint_070"
                                                                        position: Qt.vector3d(0.119181, -0.0955737, 0.00261122)
                                                                    }
                                                                    Node {
                                                                        id: joint_071
                                                                        objectName: "joint_071"
                                                                        position: Qt.vector3d(0.165019, -0.132333, 0.00361555)
                                                                    }
                                                                    Node {
                                                                        id: joint_129
                                                                        objectName: "joint_129"
                                                                        position: Qt.vector3d(0.229194, -0.183796, 0.00502167)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_124
                                                                    objectName: "joint_124"
                                                                    position: Qt.vector3d(0.0779957, -0.0625954, -0.0010884)
                                                                }
                                                                Node {
                                                                    id: joint_125
                                                                    objectName: "joint_125"
                                                                    position: Qt.vector3d(0.0779923, -0.0625951, -0.00108691)
                                                                }
                                                                Node {
                                                                    id: joint_126
                                                                    objectName: "joint_126"
                                                                    position: Qt.vector3d(0.0779956, -0.0625951, -0.00108839)
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_123
                                                        objectName: "joint_123"
                                                        position: Qt.vector3d(0.120697, -0.0250444, -0.0022667)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_127
                                                objectName: "joint_127"
                                                position: Qt.vector3d(0.0424106, 0.324984, -0.0571426)
                                            }
                                            Node {
                                                id: joint_128
                                                objectName: "joint_128"
                                                position: Qt.vector3d(-0.042402, 0.324984, -0.0571426)
                                            }
                                            Node {
                                                id: joint_130
                                                objectName: "joint_130"
                                                position: Qt.vector3d(0, 0.0606643, -0.040796)
                                                Node {
                                                    id: joint_131
                                                    objectName: "joint_131"
                                                    position: Qt.vector3d(0.0693718, 0.0644869, 0.0654705)
                                                }
                                                Node {
                                                    id: joint_134
                                                    objectName: "joint_134"
                                                    position: Qt.vector3d(0.0721988, -0.0528472, 0.0547919)
                                                    Node {
                                                        id: joint_135
                                                        objectName: "joint_135"
                                                        position: Qt.vector3d(0.010117, 0.0134142, 0.103851)
                                                    }
                                                }
                                                Node {
                                                    id: joint_136
                                                    objectName: "joint_136"
                                                    position: Qt.vector3d(-0.0693718, 0.0644869, 0.0654705)
                                                }
                                                Node {
                                                    id: joint_139
                                                    objectName: "joint_139"
                                                    position: Qt.vector3d(-0.0721988, -0.0528472, 0.0547919)
                                                    Node {
                                                        id: joint_140
                                                        objectName: "joint_140"
                                                        position: Qt.vector3d(-0.010117, 0.0134142, 0.103851)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_132
                                                objectName: "joint_132"
                                                position: Qt.vector3d(0.0877068, 0.112787, 0.113278)
                                                Node {
                                                    id: joint_133
                                                    objectName: "joint_133"
                                                    position: Qt.vector3d(-0.00569022, -0.0915467, 0.00529158)
                                                }
                                            }
                                            Node {
                                                id: joint_137
                                                objectName: "joint_137"
                                                position: Qt.vector3d(-0.0877066, 0.112786, 0.113278)
                                                Node {
                                                    id: joint_138
                                                    objectName: "joint_138"
                                                    position: Qt.vector3d(0.00569006, -0.0915452, 0.00529158)
                                                }
                                            }
                                            Node {
                                                id: joint_922
                                                objectName: "joint_922"
                                                position: Qt.vector3d(-1.25e-07, 0.228913, 0.131616)
                                                Node {
                                                    id: joint_930
                                                    objectName: "joint_930"
                                                    position: Qt.vector3d(-1.07143e-07, 0.0894728, 0.0227409)
                                                    Node {
                                                        id: joint_945
                                                        objectName: "joint_945"
                                                        position: Qt.vector3d(0, -0.0714284, -0.0116711)
                                                    }
                                                }
                                                Node {
                                                    id: joint_931
                                                    objectName: "joint_931"
                                                    position: Qt.vector3d(1.78571e-08, 0.0695406, 0.013426)
                                                    Node {
                                                        id: joint_932
                                                        objectName: "joint_932"
                                                        position: Qt.vector3d(0, -0.0970772, 0.0012691)
                                                    }
                                                    Node {
                                                        id: joint_958
                                                        objectName: "joint_958"
                                                        position: Qt.vector3d(0, -0.048539, -0.000634568)
                                                    }
                                                }
                                                Node {
                                                    id: joint_959
                                                    objectName: "joint_959"
                                                    position: Qt.vector3d(0, -0.154809, 0.0108689)
                                                }
                                            }
                                            Node {
                                                id: joint_923
                                                objectName: "joint_923"
                                                position: Qt.vector3d(0.09775, 0.201856, 0.0609924)
                                                Node {
                                                    id: joint_951
                                                    objectName: "joint_951"
                                                    position: Qt.vector3d(0, -0.0714286, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_924
                                                objectName: "joint_924"
                                                position: Qt.vector3d(0.114029, 0.26274, -0.0838188)
                                                Node {
                                                    id: joint_950
                                                    objectName: "joint_950"
                                                    position: Qt.vector3d(0, -0.0357141, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_925
                                                objectName: "joint_925"
                                                position: Qt.vector3d(0.0573036, 0.216684, -0.172326)
                                                Node {
                                                    id: joint_949
                                                    objectName: "joint_949"
                                                    position: Qt.vector3d(0, -0.0642857, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_926
                                                objectName: "joint_926"
                                                position: Qt.vector3d(-0.097755, 0.201856, 0.0609924)
                                                Node {
                                                    id: joint_948
                                                    objectName: "joint_948"
                                                    position: Qt.vector3d(0, -0.0714286, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_927
                                                objectName: "joint_927"
                                                position: Qt.vector3d(-0.114022, 0.26274, -0.083819)
                                                Node {
                                                    id: joint_947
                                                    objectName: "joint_947"
                                                    position: Qt.vector3d(0, -0.0357141, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_928
                                                objectName: "joint_928"
                                                position: Qt.vector3d(-0.0572951, 0.216684, -0.172326)
                                                Node {
                                                    id: joint_946
                                                    objectName: "joint_946"
                                                    position: Qt.vector3d(0, -0.0642857, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_929
                                                objectName: "joint_929"
                                                position: Qt.vector3d(-1.78571e-08, 0.06053, -0.206659)
                                                Node {
                                                    id: joint_944
                                                    objectName: "joint_944"
                                                    position: Qt.vector3d(8.92857e-09, -0.0714284, 0.0214286)
                                                }
                                            }
                                            Node {
                                                id: joint_989
                                                objectName: "joint_989"
                                                position: Qt.vector3d(-0.0656249, 0.189651, 0.106433)
                                                Node {
                                                    id: joint_990
                                                    objectName: "joint_990"
                                                    position: Qt.vector3d(-0.0459773, -0.21584, 0.0668453)
                                                    Node {
                                                        id: joint_991
                                                        objectName: "joint_991"
                                                        position: Qt.vector3d(-0.0467806, -0.215874, 0.0661542)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_992
                                                objectName: "joint_992"
                                                position: Qt.vector3d(0.065625, 0.189651, 0.106433)
                                                Node {
                                                    id: joint_993
                                                    objectName: "joint_993"
                                                    position: Qt.vector3d(0.0459774, -0.21584, 0.0668455)
                                                    Node {
                                                        id: joint_994
                                                        objectName: "joint_994"
                                                        position: Qt.vector3d(0.0467806, -0.215874, 0.066154)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_995
                                                objectName: "joint_995"
                                                position: Qt.vector3d(-0.0617681, 0.205434, -0.17507)
                                                Node {
                                                    id: joint_996
                                                    objectName: "joint_996"
                                                    position: Qt.vector3d(-0.0366579, -0.145881, -0.0388401)
                                                }
                                            }
                                            Node {
                                                id: joint_997
                                                objectName: "joint_997"
                                                position: Qt.vector3d(0.0617679, 0.205434, -0.17507)
                                                Node {
                                                    id: joint_998
                                                    objectName: "joint_998"
                                                    position: Qt.vector3d(0.0366577, -0.145883, -0.0388403)
                                                }
                                            }
                                        }
                                        Node {
                                            id: joint_411
                                            objectName: "joint_411"
                                            position: Qt.vector3d(-0.160678, 0.0613526, 0.166252)
                                            Node {
                                                id: joint_423
                                                objectName: "joint_423"
                                                position: Qt.vector3d(-0.0179098, -0.0906022, 0.012066)
                                                Node {
                                                    id: joint_435
                                                    objectName: "joint_435"
                                                    position: Qt.vector3d(-0.0198117, -0.0906023, 0.0143546)
                                                    Node {
                                                        id: joint_447
                                                        objectName: "joint_447"
                                                        position: Qt.vector3d(-0.0212571, -0.0906019, 0.0151853)
                                                        Node {
                                                            id: joint_459
                                                            objectName: "joint_459"
                                                            position: Qt.vector3d(-0.0222922, -0.0906022, 0.0149142)
                                                            Node {
                                                                id: joint_471
                                                                objectName: "joint_471"
                                                                position: Qt.vector3d(-0.0229633, -0.0906021, 0.0138974)
                                                                Node {
                                                                    id: joint_483
                                                                    objectName: "joint_483"
                                                                    position: Qt.vector3d(-0.0233165, -0.0906022, 0.012491)
                                                                    Node {
                                                                        id: joint_495
                                                                        objectName: "joint_495"
                                                                        position: Qt.vector3d(-0.0233981, -0.0906022, 0.0110509)
                                                                        Node {
                                                                            id: joint_507
                                                                            objectName: "joint_507"
                                                                            position: Qt.vector3d(-0.0232543, -0.0906021, 0.00993347)
                                                                            Node {
                                                                                id: joint_519
                                                                                objectName: "joint_519"
                                                                                position: Qt.vector3d(-0.0229315, -0.0906023, 0.00949451)
                                                                                Node {
                                                                                    id: joint_531
                                                                                    objectName: "joint_531"
                                                                                    position: Qt.vector3d(-0.0224756, -0.0906022, 0.0100903)
                                                                                    Node {
                                                                                        id: joint_543
                                                                                        objectName: "joint_543"
                                                                                        position: Qt.vector3d(-0.0219332, -0.0906022, 0.0120769)
                                                                                        Node {
                                                                                            id: joint_555
                                                                                            objectName: "joint_555"
                                                                                            position: Qt.vector3d(-0.0213503, -0.0906022, 0.0158103)
                                                                                            Node {
                                                                                                id: joint_567
                                                                                                objectName: "joint_567"
                                                                                                position: Qt.vector3d(-0.0207732, -0.0906021, 0.0216466)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_412
                                            objectName: "joint_412"
                                            position: Qt.vector3d(-0.173135, 0.0613526, 0.151288)
                                            Node {
                                                id: joint_424
                                                objectName: "joint_424"
                                                position: Qt.vector3d(-0.0149942, -0.0906022, 0.009701)
                                                Node {
                                                    id: joint_436
                                                    objectName: "joint_436"
                                                    position: Qt.vector3d(-0.0212962, -0.0906023, 0.0126371)
                                                    Node {
                                                        id: joint_448
                                                        objectName: "joint_448"
                                                        position: Qt.vector3d(-0.0253291, -0.0906019, 0.0138175)
                                                        Node {
                                                            id: joint_460
                                                            objectName: "joint_460"
                                                            position: Qt.vector3d(-0.0275, -0.0906022, 0.0136638)
                                                            Node {
                                                                id: joint_472
                                                                objectName: "joint_472"
                                                                position: Qt.vector3d(-0.0282156, -0.0906021, 0.0125972)
                                                                Node {
                                                                    id: joint_484
                                                                    objectName: "joint_484"
                                                                    position: Qt.vector3d(-0.027883, -0.0906022, 0.011039)
                                                                    Node {
                                                                        id: joint_496
                                                                        objectName: "joint_496"
                                                                        position: Qt.vector3d(-0.0269093, -0.0906022, 0.00941065)
                                                                        Node {
                                                                            id: joint_508
                                                                            objectName: "joint_508"
                                                                            position: Qt.vector3d(-0.0257013, -0.0906021, 0.00813345)
                                                                            Node {
                                                                                id: joint_520
                                                                                objectName: "joint_520"
                                                                                position: Qt.vector3d(-0.024666, -0.0906023, 0.00762876)
                                                                                Node {
                                                                                    id: joint_532
                                                                                    objectName: "joint_532"
                                                                                    position: Qt.vector3d(-0.0242105, -0.0906022, 0.00831796)
                                                                                    Node {
                                                                                        id: joint_544
                                                                                        objectName: "joint_544"
                                                                                        position: Qt.vector3d(-0.0247415, -0.0906022, 0.0106224)
                                                                                        Node {
                                                                                            id: joint_556
                                                                                            objectName: "joint_556"
                                                                                            position: Qt.vector3d(-0.0266663, -0.0906022, 0.0149634)
                                                                                            Node {
                                                                                                id: joint_568
                                                                                                objectName: "joint_568"
                                                                                                position: Qt.vector3d(-0.0303916, -0.0906021, 0.0217622)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_413
                                            objectName: "joint_413"
                                            position: Qt.vector3d(-0.190985, 0.0613526, 0.106889)
                                            Node {
                                                id: joint_425
                                                objectName: "joint_425"
                                                position: Qt.vector3d(-0.0140245, -0.0906022, 0.00586869)
                                                Node {
                                                    id: joint_437
                                                    objectName: "joint_437"
                                                    position: Qt.vector3d(-0.0245336, -0.0906023, 0.00738638)
                                                    Node {
                                                        id: joint_449
                                                        objectName: "joint_449"
                                                        position: Qt.vector3d(-0.0311961, -0.0906019, 0.00765484)
                                                        Node {
                                                            id: joint_461
                                                            objectName: "joint_461"
                                                            position: Qt.vector3d(-0.0346925, -0.0906022, 0.0070109)
                                                            Node {
                                                                id: joint_473
                                                                objectName: "joint_473"
                                                                position: Qt.vector3d(-0.0357034, -0.0906021, 0.00579132)
                                                                Node {
                                                                    id: joint_485
                                                                    objectName: "joint_485"
                                                                    position: Qt.vector3d(-0.0349092, -0.0906022, 0.00433295)
                                                                    Node {
                                                                        id: joint_497
                                                                        objectName: "joint_497"
                                                                        position: Qt.vector3d(-0.0329906, -0.0906022, 0.00297257)
                                                                        Node {
                                                                            id: joint_509
                                                                            objectName: "joint_509"
                                                                            position: Qt.vector3d(-0.030628, -0.0906021, 0.00204699)
                                                                            Node {
                                                                                id: joint_521
                                                                                objectName: "joint_521"
                                                                                position: Qt.vector3d(-0.028502, -0.0906023, 0.00189301)
                                                                                Node {
                                                                                    id: joint_533
                                                                                    objectName: "joint_533"
                                                                                    position: Qt.vector3d(-0.0272931, -0.0906022, 0.00284747)
                                                                                    Node {
                                                                                        id: joint_545
                                                                                        objectName: "joint_545"
                                                                                        position: Qt.vector3d(-0.0276819, -0.0906022, 0.00524713)
                                                                                        Node {
                                                                                            id: joint_557
                                                                                            objectName: "joint_557"
                                                                                            position: Qt.vector3d(-0.0303491, -0.0906022, 0.00942882)
                                                                                            Node {
                                                                                                id: joint_569
                                                                                                objectName: "joint_569"
                                                                                                position: Qt.vector3d(-0.0359748, -0.0906021, 0.0157294)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_414
                                            objectName: "joint_414"
                                            position: Qt.vector3d(-0.207982, 0.0613526, 0.0494758)
                                            Node {
                                                id: joint_426
                                                objectName: "joint_426"
                                                position: Qt.vector3d(-0.0156178, -0.0906022, 0.00127714)
                                                Node {
                                                    id: joint_438
                                                    objectName: "joint_438"
                                                    position: Qt.vector3d(-0.0283547, -0.0906023, 0.000583504)
                                                    Node {
                                                        id: joint_450
                                                        objectName: "joint_450"
                                                        position: Qt.vector3d(-0.0365871, -0.0906019, -0.000546677)
                                                        Node {
                                                            id: joint_462
                                                            objectName: "joint_462"
                                                            position: Qt.vector3d(-0.0410597, -0.0906022, -0.00191782)
                                                            Node {
                                                                id: joint_474
                                                                objectName: "joint_474"
                                                                position: Qt.vector3d(-0.0425173, -0.0906021, -0.00333419)
                                                                Node {
                                                                    id: joint_486
                                                                    objectName: "joint_486"
                                                                    position: Qt.vector3d(-0.0417046, -0.0906022, -0.00460018)
                                                                    Node {
                                                                        id: joint_498
                                                                        objectName: "joint_498"
                                                                        position: Qt.vector3d(-0.0393664, -0.0906022, -0.00552011)
                                                                        Node {
                                                                            id: joint_510
                                                                            objectName: "joint_510"
                                                                            position: Qt.vector3d(-0.0362473, -0.0906021, -0.00589833)
                                                                            Node {
                                                                                id: joint_522
                                                                                objectName: "joint_522"
                                                                                position: Qt.vector3d(-0.0330921, -0.0906023, -0.00553918)
                                                                                Node {
                                                                                    id: joint_534
                                                                                    objectName: "joint_534"
                                                                                    position: Qt.vector3d(-0.0306457, -0.0906022, -0.00424701)
                                                                                    Node {
                                                                                        id: joint_546
                                                                                        objectName: "joint_546"
                                                                                        position: Qt.vector3d(-0.0296527, -0.0906022, -0.00182616)
                                                                                        Node {
                                                                                            id: joint_558
                                                                                            objectName: "joint_558"
                                                                                            position: Qt.vector3d(-0.0308577, -0.0906022, 0.00191904)
                                                                                            Node {
                                                                                                id: joint_570
                                                                                                objectName: "joint_570"
                                                                                                position: Qt.vector3d(-0.0350056, -0.0906021, 0.00718423)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_415
                                            objectName: "joint_415"
                                            position: Qt.vector3d(-0.214635, 0.0613526, 0.0148941)
                                            Node {
                                                id: joint_427
                                                objectName: "joint_427"
                                                position: Qt.vector3d(-0.0203843, -0.0906022, -0.00192422)
                                                Node {
                                                    id: joint_439
                                                    objectName: "joint_439"
                                                    position: Qt.vector3d(-0.0306652, -0.0906023, -0.00342849)
                                                    Node {
                                                        id: joint_451
                                                        objectName: "joint_451"
                                                        position: Qt.vector3d(-0.0378075, -0.0906019, -0.00508415)
                                                        Node {
                                                            id: joint_463
                                                            objectName: "joint_463"
                                                            position: Qt.vector3d(-0.0422045, -0.0906022, -0.0067427)
                                                            Node {
                                                                id: joint_475
                                                                objectName: "joint_475"
                                                                position: Qt.vector3d(-0.0442491, -0.0906021, -0.00825565)
                                                                Node {
                                                                    id: joint_487
                                                                    objectName: "joint_487"
                                                                    position: Qt.vector3d(-0.0443345, -0.0906022, -0.00947448)
                                                                    Node {
                                                                        id: joint_499
                                                                        objectName: "joint_499"
                                                                        position: Qt.vector3d(-0.0428539, -0.0906022, -0.0102507)
                                                                        Node {
                                                                            id: joint_511
                                                                            objectName: "joint_511"
                                                                            position: Qt.vector3d(-0.0402004, -0.0906021, -0.0104358)
                                                                            Node {
                                                                                id: joint_523
                                                                                objectName: "joint_523"
                                                                                position: Qt.vector3d(-0.0367671, -0.0906023, -0.00988128)
                                                                                Node {
                                                                                    id: joint_535
                                                                                    objectName: "joint_535"
                                                                                    position: Qt.vector3d(-0.0329469, -0.0906022, -0.00843863)
                                                                                    Node {
                                                                                        id: joint_547
                                                                                        objectName: "joint_547"
                                                                                        position: Qt.vector3d(-0.0291333, -0.0906022, -0.00595937)
                                                                                        Node {
                                                                                            id: joint_559
                                                                                            objectName: "joint_559"
                                                                                            position: Qt.vector3d(-0.025719, -0.0906022, -0.00229497)
                                                                                            Node {
                                                                                                id: joint_571
                                                                                                objectName: "joint_571"
                                                                                                position: Qt.vector3d(-0.0230977, -0.0906021, 0.00270305)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_416
                                            objectName: "joint_416"
                                            position: Qt.vector3d(-0.215881, 0.0613526, -0.0162999)
                                            Node {
                                                id: joint_428
                                                objectName: "joint_428"
                                                position: Qt.vector3d(-0.024969, -0.0906022, -0.00423055)
                                                Node {
                                                    id: joint_440
                                                    objectName: "joint_440"
                                                    position: Qt.vector3d(-0.0322397, -0.0906023, -0.0071322)
                                                    Node {
                                                        id: joint_452
                                                        objectName: "joint_452"
                                                        position: Qt.vector3d(-0.0378166, -0.0906019, -0.00966186)
                                                        Node {
                                                            id: joint_464
                                                            objectName: "joint_464"
                                                            position: Qt.vector3d(-0.0417528, -0.0906022, -0.0117642)
                                                            Node {
                                                                id: joint_476
                                                                objectName: "joint_476"
                                                                position: Qt.vector3d(-0.0441009, -0.0906021, -0.0133838)
                                                                Node {
                                                                    id: joint_488
                                                                    objectName: "joint_488"
                                                                    position: Qt.vector3d(-0.044914, -0.0906022, -0.0144655)
                                                                    Node {
                                                                        id: joint_500
                                                                        objectName: "joint_500"
                                                                        position: Qt.vector3d(-0.0442452, -0.0906022, -0.0149537)
                                                                        Node {
                                                                            id: joint_512
                                                                            objectName: "joint_512"
                                                                            position: Qt.vector3d(-0.0421471, -0.0906021, -0.0147932)
                                                                            Node {
                                                                                id: joint_524
                                                                                objectName: "joint_524"
                                                                                position: Qt.vector3d(-0.0386728, -0.0906023, -0.0139285)
                                                                                Node {
                                                                                    id: joint_536
                                                                                    objectName: "joint_536"
                                                                                    position: Qt.vector3d(-0.0338752, -0.0906022, -0.0123045)
                                                                                    Node {
                                                                                        id: joint_548
                                                                                        objectName: "joint_548"
                                                                                        position: Qt.vector3d(-0.0278072, -0.0906022, -0.00986561)
                                                                                        Node {
                                                                                            id: joint_560
                                                                                            objectName: "joint_560"
                                                                                            position: Qt.vector3d(-0.0205217, -0.0906022, -0.00655658)
                                                                                            Node {
                                                                                                id: joint_572
                                                                                                objectName: "joint_572"
                                                                                                position: Qt.vector3d(-0.0120716, -0.0906021, -0.00232204)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_417
                                            objectName: "joint_417"
                                            position: Qt.vector3d(-0.219192, 0.0613526, -0.0728174)
                                            Node {
                                                id: joint_429
                                                objectName: "joint_429"
                                                position: Qt.vector3d(-0.0260756, -0.0906022, -0.0104855)
                                                Node {
                                                    id: joint_441
                                                    objectName: "joint_441"
                                                    position: Qt.vector3d(-0.0344504, -0.0906023, -0.0166588)
                                                    Node {
                                                        id: joint_453
                                                        objectName: "joint_453"
                                                        position: Qt.vector3d(-0.0403997, -0.0906019, -0.0209283)
                                                        Node {
                                                            id: joint_465
                                                            objectName: "joint_465"
                                                            position: Qt.vector3d(-0.0441476, -0.0906022, -0.0235373)
                                                            Node {
                                                                id: joint_477
                                                                objectName: "joint_477"
                                                                position: Qt.vector3d(-0.0459177, -0.0906021, -0.0247289)
                                                                Node {
                                                                    id: joint_489
                                                                    objectName: "joint_489"
                                                                    position: Qt.vector3d(-0.0459342, -0.0906022, -0.0247466)
                                                                    Node {
                                                                        id: joint_501
                                                                        objectName: "joint_501"
                                                                        position: Qt.vector3d(-0.0444211, -0.0906022, -0.0238334)
                                                                        Node {
                                                                            id: joint_513
                                                                            objectName: "joint_513"
                                                                            position: Qt.vector3d(-0.0416022, -0.0906021, -0.0222327)
                                                                            Node {
                                                                                id: joint_525
                                                                                objectName: "joint_525"
                                                                                position: Qt.vector3d(-0.0377014, -0.0906023, -0.0201876)
                                                                                Node {
                                                                                    id: joint_537
                                                                                    objectName: "joint_537"
                                                                                    position: Qt.vector3d(-0.0329428, -0.0906022, -0.0179415)
                                                                                    Node {
                                                                                        id: joint_549
                                                                                        objectName: "joint_549"
                                                                                        position: Qt.vector3d(-0.0275503, -0.0906022, -0.0157376)
                                                                                        Node {
                                                                                            id: joint_561
                                                                                            objectName: "joint_561"
                                                                                            position: Qt.vector3d(-0.0217479, -0.0906022, -0.0138191)
                                                                                            Node {
                                                                                                id: joint_573
                                                                                                objectName: "joint_573"
                                                                                                position: Qt.vector3d(-0.0157595, -0.0906021, -0.0124294)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_418
                                            objectName: "joint_418"
                                            position: Qt.vector3d(-0.21167, 0.0613526, -0.118007)
                                            Node {
                                                id: joint_430
                                                objectName: "joint_430"
                                                position: Qt.vector3d(-0.0208638, -0.0906022, -0.0163439)
                                                Node {
                                                    id: joint_442
                                                    objectName: "joint_442"
                                                    position: Qt.vector3d(-0.0330819, -0.0906023, -0.0271484)
                                                    Node {
                                                        id: joint_454
                                                        objectName: "joint_454"
                                                        position: Qt.vector3d(-0.0408669, -0.0906019, -0.0336596)
                                                        Node {
                                                            id: joint_466
                                                            objectName: "joint_466"
                                                            position: Qt.vector3d(-0.0449202, -0.0906022, -0.036615)
                                                            Node {
                                                                id: joint_478
                                                                objectName: "joint_478"
                                                                position: Qt.vector3d(-0.0459431, -0.0906021, -0.0367519)
                                                                Node {
                                                                    id: joint_490
                                                                    objectName: "joint_490"
                                                                    position: Qt.vector3d(-0.0446366, -0.0906022, -0.0348079)
                                                                    Node {
                                                                        id: joint_502
                                                                        objectName: "joint_502"
                                                                        position: Qt.vector3d(-0.041702, -0.0906022, -0.0315203)
                                                                        Node {
                                                                            id: joint_514
                                                                            objectName: "joint_514"
                                                                            position: Qt.vector3d(-0.0378406, -0.0906021, -0.0276267)
                                                                            Node {
                                                                                id: joint_526
                                                                                objectName: "joint_526"
                                                                                position: Qt.vector3d(-0.0337535, -0.0906023, -0.0238645)
                                                                                Node {
                                                                                    id: joint_538
                                                                                    objectName: "joint_538"
                                                                                    position: Qt.vector3d(-0.030142, -0.0906022, -0.0209711)
                                                                                    Node {
                                                                                        id: joint_550
                                                                                        objectName: "joint_550"
                                                                                        position: Qt.vector3d(-0.0277073, -0.0906022, -0.0196841)
                                                                                        Node {
                                                                                            id: joint_562
                                                                                            objectName: "joint_562"
                                                                                            position: Qt.vector3d(-0.0271505, -0.0906022, -0.0207408)
                                                                                            Node {
                                                                                                id: joint_574
                                                                                                objectName: "joint_574"
                                                                                                position: Qt.vector3d(-0.0291731, -0.0906021, -0.0248789)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_419
                                            objectName: "joint_419"
                                            position: Qt.vector3d(-0.181101, 0.0613526, -0.158443)
                                            Node {
                                                id: joint_431
                                                objectName: "joint_431"
                                                position: Qt.vector3d(-0.0109035, -0.0906022, -0.0228897)
                                                Node {
                                                    id: joint_443
                                                    objectName: "joint_443"
                                                    position: Qt.vector3d(-0.0257652, -0.0906023, -0.035992)
                                                    Node {
                                                        id: joint_455
                                                        objectName: "joint_455"
                                                        position: Qt.vector3d(-0.0348655, -0.0906019, -0.0434973)
                                                        Node {
                                                            id: joint_467
                                                            objectName: "joint_467"
                                                            position: Qt.vector3d(-0.039255, -0.0906022, -0.0464106)
                                                            Node {
                                                                id: joint_479
                                                                objectName: "joint_479"
                                                                position: Qt.vector3d(-0.0399841, -0.0906021, -0.0457369)
                                                                Node {
                                                                    id: joint_491
                                                                    objectName: "joint_491"
                                                                    position: Qt.vector3d(-0.0381035, -0.0906022, -0.0424817)
                                                                    Node {
                                                                        id: joint_503
                                                                        objectName: "joint_503"
                                                                        position: Qt.vector3d(-0.0346636, -0.0906022, -0.0376498)
                                                                        Node {
                                                                            id: joint_515
                                                                            objectName: "joint_515"
                                                                            position: Qt.vector3d(-0.030715, -0.0906021, -0.0322464)
                                                                            Node {
                                                                                id: joint_527
                                                                                objectName: "joint_527"
                                                                                position: Qt.vector3d(-0.0273082, -0.0906023, -0.0272768)
                                                                                Node {
                                                                                    id: joint_539
                                                                                    objectName: "joint_539"
                                                                                    position: Qt.vector3d(-0.0254939, -0.0906022, -0.023746)
                                                                                    Node {
                                                                                        id: joint_551
                                                                                        objectName: "joint_551"
                                                                                        position: Qt.vector3d(-0.0263223, -0.0906022, -0.0226591)
                                                                                        Node {
                                                                                            id: joint_563
                                                                                            objectName: "joint_563"
                                                                                            position: Qt.vector3d(-0.0308445, -0.0906022, -0.0250214)
                                                                                            Node {
                                                                                                id: joint_575
                                                                                                objectName: "joint_575"
                                                                                                position: Qt.vector3d(-0.0401104, -0.0906021, -0.0318378)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_420
                                            objectName: "joint_420"
                                            position: Qt.vector3d(-0.117726, 0.0613526, -0.215882)
                                            Node {
                                                id: joint_432
                                                objectName: "joint_432"
                                                position: Qt.vector3d(-0.00531903, -0.0906022, -0.0258086)
                                                Node {
                                                    id: joint_444
                                                    objectName: "joint_444"
                                                    position: Qt.vector3d(-0.0167144, -0.0906023, -0.0407083)
                                                    Node {
                                                        id: joint_456
                                                        objectName: "joint_456"
                                                        position: Qt.vector3d(-0.0233322, -0.0906019, -0.0495801)
                                                        Node {
                                                            id: joint_468
                                                            objectName: "joint_468"
                                                            position: Qt.vector3d(-0.0261058, -0.0906022, -0.0534852)
                                                            Node {
                                                                id: joint_480
                                                                objectName: "joint_480"
                                                                position: Qt.vector3d(-0.025969, -0.0906021, -0.0534842)
                                                                Node {
                                                                    id: joint_492
                                                                    objectName: "joint_492"
                                                                    position: Qt.vector3d(-0.0238555, -0.0906022, -0.0506381)
                                                                    Node {
                                                                        id: joint_504
                                                                        objectName: "joint_504"
                                                                        position: Qt.vector3d(-0.0206989, -0.0906022, -0.0460078)
                                                                        Node {
                                                                            id: joint_516
                                                                            objectName: "joint_516"
                                                                            position: Qt.vector3d(-0.0174329, -0.0906021, -0.0406541)
                                                                            Node {
                                                                                id: joint_528
                                                                                objectName: "joint_528"
                                                                                position: Qt.vector3d(-0.0149914, -0.0906023, -0.0356379)
                                                                                Node {
                                                                                    id: joint_540
                                                                                    objectName: "joint_540"
                                                                                    position: Qt.vector3d(-0.0143075, -0.0906022, -0.0320199)
                                                                                    Node {
                                                                                        id: joint_552
                                                                                        objectName: "joint_552"
                                                                                        position: Qt.vector3d(-0.0163156, -0.0906022, -0.0308612)
                                                                                        Node {
                                                                                            id: joint_564
                                                                                            objectName: "joint_564"
                                                                                            position: Qt.vector3d(-0.0219487, -0.0906022, -0.0332227)
                                                                                            Node {
                                                                                                id: joint_576
                                                                                                objectName: "joint_576"
                                                                                                position: Qt.vector3d(-0.0321409, -0.0906021, -0.0401649)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_421
                                            objectName: "joint_421"
                                            position: Qt.vector3d(-0.0537422, 0.0613526, -0.251373)
                                            Node {
                                                id: joint_433
                                                objectName: "joint_433"
                                                position: Qt.vector3d(-0.0019867, -0.0906022, -0.025966)
                                                Node {
                                                    id: joint_445
                                                    objectName: "joint_445"
                                                    position: Qt.vector3d(-0.0074678, -0.0906023, -0.039878)
                                                    Node {
                                                        id: joint_457
                                                        objectName: "joint_457"
                                                        position: Qt.vector3d(-0.0104091, -0.0906019, -0.0487649)
                                                        Node {
                                                            id: joint_469
                                                            objectName: "joint_469"
                                                            position: Qt.vector3d(-0.0113372, -0.0906022, -0.0534451)
                                                            Node {
                                                                id: joint_481
                                                                objectName: "joint_481"
                                                                position: Qt.vector3d(-0.0107786, -0.0906021, -0.0547369)
                                                                Node {
                                                                    id: joint_493
                                                                    objectName: "joint_493"
                                                                    position: Qt.vector3d(-0.00925978, -0.0906022, -0.0534587)
                                                                    Node {
                                                                        id: joint_505
                                                                        objectName: "joint_505"
                                                                        position: Qt.vector3d(-0.00730724, -0.0906022, -0.0504288)
                                                                        Node {
                                                                            id: joint_517
                                                                            objectName: "joint_517"
                                                                            position: Qt.vector3d(-0.00544753, -0.0906021, -0.0464657)
                                                                            Node {
                                                                                id: joint_529
                                                                                objectName: "joint_529"
                                                                                position: Qt.vector3d(-0.00420716, -0.0906023, -0.0423876)
                                                                                Node {
                                                                                    id: joint_541
                                                                                    objectName: "joint_541"
                                                                                    position: Qt.vector3d(-0.00411267, -0.0906022, -0.039013)
                                                                                    Node {
                                                                                        id: joint_553
                                                                                        objectName: "joint_553"
                                                                                        position: Qt.vector3d(-0.00569052, -0.0906022, -0.0371602)
                                                                                        Node {
                                                                                            id: joint_565
                                                                                            objectName: "joint_565"
                                                                                            position: Qt.vector3d(-0.00946727, -0.0906022, -0.0376475)
                                                                                            Node {
                                                                                                id: joint_577
                                                                                                objectName: "joint_577"
                                                                                                position: Qt.vector3d(-0.0159694, -0.0906021, -0.0412935)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_422
                                            objectName: "joint_422"
                                            position: Qt.vector3d(-0.0136875, 0.0613526, -0.248694)
                                            Node {
                                                id: joint_434
                                                objectName: "joint_434"
                                                position: Qt.vector3d(0, -0.0906022, -0.0251721)
                                                Node {
                                                    id: joint_446
                                                    objectName: "joint_446"
                                                    position: Qt.vector3d(0, -0.0906023, -0.0346486)
                                                    Node {
                                                        id: joint_458
                                                        objectName: "joint_458"
                                                        position: Qt.vector3d(0, -0.0906019, -0.041471)
                                                        Node {
                                                            id: joint_470
                                                            objectName: "joint_470"
                                                            position: Qt.vector3d(0, -0.0906022, -0.0459491)
                                                            Node {
                                                                id: joint_482
                                                                objectName: "joint_482"
                                                                position: Qt.vector3d(0, -0.0906021, -0.0483929)
                                                                Node {
                                                                    id: joint_494
                                                                    objectName: "joint_494"
                                                                    position: Qt.vector3d(0, -0.0906022, -0.0491122)
                                                                    Node {
                                                                        id: joint_506
                                                                        objectName: "joint_506"
                                                                        position: Qt.vector3d(0, -0.0906022, -0.0484169)
                                                                        Node {
                                                                            id: joint_518
                                                                            objectName: "joint_518"
                                                                            position: Qt.vector3d(0, -0.0906021, -0.0466168)
                                                                            Node {
                                                                                id: joint_530
                                                                                objectName: "joint_530"
                                                                                position: Qt.vector3d(0, -0.0906023, -0.0440218)
                                                                                Node {
                                                                                    id: joint_542
                                                                                    objectName: "joint_542"
                                                                                    position: Qt.vector3d(0, -0.0906022, -0.0409416)
                                                                                    Node {
                                                                                        id: joint_554
                                                                                        objectName: "joint_554"
                                                                                        position: Qt.vector3d(0, -0.0906022, -0.0376863)
                                                                                        Node {
                                                                                            id: joint_566
                                                                                            objectName: "joint_566"
                                                                                            position: Qt.vector3d(0, -0.0906022, -0.0345657)
                                                                                            Node {
                                                                                                id: joint_578
                                                                                                objectName: "joint_578"
                                                                                                position: Qt.vector3d(0, -0.0906021, -0.0318895)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_579
                                            objectName: "joint_579"
                                            position: Qt.vector3d(0.160678, 0.0613526, 0.166252)
                                            Node {
                                                id: joint_591
                                                objectName: "joint_591"
                                                position: Qt.vector3d(0.0179098, -0.0906022, 0.012066)
                                                Node {
                                                    id: joint_603
                                                    objectName: "joint_603"
                                                    position: Qt.vector3d(0.0198117, -0.0906023, 0.0143546)
                                                    Node {
                                                        id: joint_615
                                                        objectName: "joint_615"
                                                        position: Qt.vector3d(0.0212571, -0.0906019, 0.0151853)
                                                        Node {
                                                            id: joint_627
                                                            objectName: "joint_627"
                                                            position: Qt.vector3d(0.0222922, -0.0906022, 0.0149142)
                                                            Node {
                                                                id: joint_639
                                                                objectName: "joint_639"
                                                                position: Qt.vector3d(0.0229633, -0.0906021, 0.0138974)
                                                                Node {
                                                                    id: joint_651
                                                                    objectName: "joint_651"
                                                                    position: Qt.vector3d(0.0233165, -0.0906022, 0.012491)
                                                                    Node {
                                                                        id: joint_663
                                                                        objectName: "joint_663"
                                                                        position: Qt.vector3d(0.0233981, -0.0906022, 0.0110509)
                                                                        Node {
                                                                            id: joint_675
                                                                            objectName: "joint_675"
                                                                            position: Qt.vector3d(0.0232543, -0.0906021, 0.00993347)
                                                                            Node {
                                                                                id: joint_687
                                                                                objectName: "joint_687"
                                                                                position: Qt.vector3d(0.0229315, -0.0906023, 0.00949451)
                                                                                Node {
                                                                                    id: joint_699
                                                                                    objectName: "joint_699"
                                                                                    position: Qt.vector3d(0.0224756, -0.0906022, 0.0100903)
                                                                                    Node {
                                                                                        id: joint_711
                                                                                        objectName: "joint_711"
                                                                                        position: Qt.vector3d(0.0219332, -0.0906022, 0.0120769)
                                                                                        Node {
                                                                                            id: joint_723
                                                                                            objectName: "joint_723"
                                                                                            position: Qt.vector3d(0.0213503, -0.0906022, 0.0158103)
                                                                                            Node {
                                                                                                id: joint_735
                                                                                                objectName: "joint_735"
                                                                                                position: Qt.vector3d(0.0207732, -0.0906021, 0.0216466)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_580
                                            objectName: "joint_580"
                                            position: Qt.vector3d(0.173135, 0.0613526, 0.151288)
                                            Node {
                                                id: joint_592
                                                objectName: "joint_592"
                                                position: Qt.vector3d(0.0149942, -0.0906022, 0.009701)
                                                Node {
                                                    id: joint_604
                                                    objectName: "joint_604"
                                                    position: Qt.vector3d(0.0212962, -0.0906023, 0.0126371)
                                                    Node {
                                                        id: joint_616
                                                        objectName: "joint_616"
                                                        position: Qt.vector3d(0.0253291, -0.0906019, 0.0138175)
                                                        Node {
                                                            id: joint_628
                                                            objectName: "joint_628"
                                                            position: Qt.vector3d(0.0275, -0.0906022, 0.0136638)
                                                            Node {
                                                                id: joint_640
                                                                objectName: "joint_640"
                                                                position: Qt.vector3d(0.0282156, -0.0906021, 0.0125972)
                                                                Node {
                                                                    id: joint_652
                                                                    objectName: "joint_652"
                                                                    position: Qt.vector3d(0.027883, -0.0906022, 0.011039)
                                                                    Node {
                                                                        id: joint_664
                                                                        objectName: "joint_664"
                                                                        position: Qt.vector3d(0.0269093, -0.0906022, 0.00941065)
                                                                        Node {
                                                                            id: joint_676
                                                                            objectName: "joint_676"
                                                                            position: Qt.vector3d(0.0257013, -0.0906021, 0.00813345)
                                                                            Node {
                                                                                id: joint_688
                                                                                objectName: "joint_688"
                                                                                position: Qt.vector3d(0.024666, -0.0906023, 0.00762876)
                                                                                Node {
                                                                                    id: joint_700
                                                                                    objectName: "joint_700"
                                                                                    position: Qt.vector3d(0.0242105, -0.0906022, 0.00831796)
                                                                                    Node {
                                                                                        id: joint_712
                                                                                        objectName: "joint_712"
                                                                                        position: Qt.vector3d(0.0247415, -0.0906022, 0.0106224)
                                                                                        Node {
                                                                                            id: joint_724
                                                                                            objectName: "joint_724"
                                                                                            position: Qt.vector3d(0.0266663, -0.0906022, 0.0149634)
                                                                                            Node {
                                                                                                id: joint_736
                                                                                                objectName: "joint_736"
                                                                                                position: Qt.vector3d(0.0303916, -0.0906021, 0.0217622)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_581
                                            objectName: "joint_581"
                                            position: Qt.vector3d(0.190985, 0.0613526, 0.106889)
                                            Node {
                                                id: joint_593
                                                objectName: "joint_593"
                                                position: Qt.vector3d(0.0140245, -0.0906022, 0.00586869)
                                                Node {
                                                    id: joint_605
                                                    objectName: "joint_605"
                                                    position: Qt.vector3d(0.0245336, -0.0906023, 0.00738638)
                                                    Node {
                                                        id: joint_617
                                                        objectName: "joint_617"
                                                        position: Qt.vector3d(0.0311961, -0.0906019, 0.00765484)
                                                        Node {
                                                            id: joint_629
                                                            objectName: "joint_629"
                                                            position: Qt.vector3d(0.0346925, -0.0906022, 0.0070109)
                                                            Node {
                                                                id: joint_641
                                                                objectName: "joint_641"
                                                                position: Qt.vector3d(0.0357034, -0.0906021, 0.00579132)
                                                                Node {
                                                                    id: joint_653
                                                                    objectName: "joint_653"
                                                                    position: Qt.vector3d(0.0349092, -0.0906022, 0.00433295)
                                                                    Node {
                                                                        id: joint_665
                                                                        objectName: "joint_665"
                                                                        position: Qt.vector3d(0.0329906, -0.0906022, 0.00297257)
                                                                        Node {
                                                                            id: joint_677
                                                                            objectName: "joint_677"
                                                                            position: Qt.vector3d(0.030628, -0.0906021, 0.00204699)
                                                                            Node {
                                                                                id: joint_689
                                                                                objectName: "joint_689"
                                                                                position: Qt.vector3d(0.028502, -0.0906023, 0.00189301)
                                                                                Node {
                                                                                    id: joint_701
                                                                                    objectName: "joint_701"
                                                                                    position: Qt.vector3d(0.0272931, -0.0906022, 0.00284747)
                                                                                    Node {
                                                                                        id: joint_713
                                                                                        objectName: "joint_713"
                                                                                        position: Qt.vector3d(0.0276819, -0.0906022, 0.00524713)
                                                                                        Node {
                                                                                            id: joint_725
                                                                                            objectName: "joint_725"
                                                                                            position: Qt.vector3d(0.0303491, -0.0906022, 0.00942882)
                                                                                            Node {
                                                                                                id: joint_737
                                                                                                objectName: "joint_737"
                                                                                                position: Qt.vector3d(0.0359748, -0.0906021, 0.0157294)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_582
                                            objectName: "joint_582"
                                            position: Qt.vector3d(0.207982, 0.0613526, 0.0494758)
                                            Node {
                                                id: joint_594
                                                objectName: "joint_594"
                                                position: Qt.vector3d(0.0156178, -0.0906022, 0.00127714)
                                                Node {
                                                    id: joint_606
                                                    objectName: "joint_606"
                                                    position: Qt.vector3d(0.0283547, -0.0906023, 0.000583504)
                                                    Node {
                                                        id: joint_618
                                                        objectName: "joint_618"
                                                        position: Qt.vector3d(0.0365871, -0.0906019, -0.000546677)
                                                        Node {
                                                            id: joint_630
                                                            objectName: "joint_630"
                                                            position: Qt.vector3d(0.0410597, -0.0906022, -0.00191782)
                                                            Node {
                                                                id: joint_642
                                                                objectName: "joint_642"
                                                                position: Qt.vector3d(0.0425173, -0.0906021, -0.00333419)
                                                                Node {
                                                                    id: joint_654
                                                                    objectName: "joint_654"
                                                                    position: Qt.vector3d(0.0417046, -0.0906022, -0.00460018)
                                                                    Node {
                                                                        id: joint_666
                                                                        objectName: "joint_666"
                                                                        position: Qt.vector3d(0.0393664, -0.0906022, -0.00552011)
                                                                        Node {
                                                                            id: joint_678
                                                                            objectName: "joint_678"
                                                                            position: Qt.vector3d(0.0362473, -0.0906021, -0.00589833)
                                                                            Node {
                                                                                id: joint_690
                                                                                objectName: "joint_690"
                                                                                position: Qt.vector3d(0.0330921, -0.0906023, -0.00553918)
                                                                                Node {
                                                                                    id: joint_702
                                                                                    objectName: "joint_702"
                                                                                    position: Qt.vector3d(0.0306457, -0.0906022, -0.00424701)
                                                                                    Node {
                                                                                        id: joint_714
                                                                                        objectName: "joint_714"
                                                                                        position: Qt.vector3d(0.0296527, -0.0906022, -0.00182616)
                                                                                        Node {
                                                                                            id: joint_726
                                                                                            objectName: "joint_726"
                                                                                            position: Qt.vector3d(0.0308577, -0.0906022, 0.00191904)
                                                                                            Node {
                                                                                                id: joint_738
                                                                                                objectName: "joint_738"
                                                                                                position: Qt.vector3d(0.0350056, -0.0906021, 0.00718423)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_583
                                            objectName: "joint_583"
                                            position: Qt.vector3d(0.214635, 0.0613526, 0.0148941)
                                            Node {
                                                id: joint_595
                                                objectName: "joint_595"
                                                position: Qt.vector3d(0.0203843, -0.0906022, -0.00192422)
                                                Node {
                                                    id: joint_607
                                                    objectName: "joint_607"
                                                    position: Qt.vector3d(0.0306652, -0.0906023, -0.00342849)
                                                    Node {
                                                        id: joint_619
                                                        objectName: "joint_619"
                                                        position: Qt.vector3d(0.0378075, -0.0906019, -0.00508415)
                                                        Node {
                                                            id: joint_631
                                                            objectName: "joint_631"
                                                            position: Qt.vector3d(0.0422045, -0.0906022, -0.0067427)
                                                            Node {
                                                                id: joint_643
                                                                objectName: "joint_643"
                                                                position: Qt.vector3d(0.0442491, -0.0906021, -0.00825565)
                                                                Node {
                                                                    id: joint_655
                                                                    objectName: "joint_655"
                                                                    position: Qt.vector3d(0.0443345, -0.0906022, -0.00947448)
                                                                    Node {
                                                                        id: joint_667
                                                                        objectName: "joint_667"
                                                                        position: Qt.vector3d(0.0428539, -0.0906022, -0.0102507)
                                                                        Node {
                                                                            id: joint_679
                                                                            objectName: "joint_679"
                                                                            position: Qt.vector3d(0.0402004, -0.0906021, -0.0104358)
                                                                            Node {
                                                                                id: joint_691
                                                                                objectName: "joint_691"
                                                                                position: Qt.vector3d(0.0367671, -0.0906023, -0.00988128)
                                                                                Node {
                                                                                    id: joint_703
                                                                                    objectName: "joint_703"
                                                                                    position: Qt.vector3d(0.0329469, -0.0906022, -0.00843863)
                                                                                    Node {
                                                                                        id: joint_715
                                                                                        objectName: "joint_715"
                                                                                        position: Qt.vector3d(0.0291333, -0.0906022, -0.00595937)
                                                                                        Node {
                                                                                            id: joint_727
                                                                                            objectName: "joint_727"
                                                                                            position: Qt.vector3d(0.025719, -0.0906022, -0.00229497)
                                                                                            Node {
                                                                                                id: joint_739
                                                                                                objectName: "joint_739"
                                                                                                position: Qt.vector3d(0.0230977, -0.0906021, 0.00270305)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_584
                                            objectName: "joint_584"
                                            position: Qt.vector3d(0.215881, 0.0613526, -0.0162999)
                                            Node {
                                                id: joint_596
                                                objectName: "joint_596"
                                                position: Qt.vector3d(0.024969, -0.0906022, -0.00423055)
                                                Node {
                                                    id: joint_608
                                                    objectName: "joint_608"
                                                    position: Qt.vector3d(0.0322397, -0.0906023, -0.0071322)
                                                    Node {
                                                        id: joint_620
                                                        objectName: "joint_620"
                                                        position: Qt.vector3d(0.0378166, -0.0906019, -0.00966186)
                                                        Node {
                                                            id: joint_632
                                                            objectName: "joint_632"
                                                            position: Qt.vector3d(0.0417528, -0.0906022, -0.0117642)
                                                            Node {
                                                                id: joint_644
                                                                objectName: "joint_644"
                                                                position: Qt.vector3d(0.0441009, -0.0906021, -0.0133838)
                                                                Node {
                                                                    id: joint_656
                                                                    objectName: "joint_656"
                                                                    position: Qt.vector3d(0.044914, -0.0906022, -0.0144655)
                                                                    Node {
                                                                        id: joint_668
                                                                        objectName: "joint_668"
                                                                        position: Qt.vector3d(0.0442452, -0.0906022, -0.0149537)
                                                                        Node {
                                                                            id: joint_680
                                                                            objectName: "joint_680"
                                                                            position: Qt.vector3d(0.0421471, -0.0906021, -0.0147932)
                                                                            Node {
                                                                                id: joint_692
                                                                                objectName: "joint_692"
                                                                                position: Qt.vector3d(0.0386728, -0.0906023, -0.0139285)
                                                                                Node {
                                                                                    id: joint_704
                                                                                    objectName: "joint_704"
                                                                                    position: Qt.vector3d(0.0338752, -0.0906022, -0.0123045)
                                                                                    Node {
                                                                                        id: joint_716
                                                                                        objectName: "joint_716"
                                                                                        position: Qt.vector3d(0.0278072, -0.0906022, -0.00986561)
                                                                                        Node {
                                                                                            id: joint_728
                                                                                            objectName: "joint_728"
                                                                                            position: Qt.vector3d(0.0205217, -0.0906022, -0.00655658)
                                                                                            Node {
                                                                                                id: joint_740
                                                                                                objectName: "joint_740"
                                                                                                position: Qt.vector3d(0.0120716, -0.0906021, -0.00232204)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_585
                                            objectName: "joint_585"
                                            position: Qt.vector3d(0.219192, 0.0613526, -0.0728174)
                                            Node {
                                                id: joint_597
                                                objectName: "joint_597"
                                                position: Qt.vector3d(0.0260756, -0.0906022, -0.0104855)
                                                Node {
                                                    id: joint_609
                                                    objectName: "joint_609"
                                                    position: Qt.vector3d(0.0344504, -0.0906023, -0.0166588)
                                                    Node {
                                                        id: joint_621
                                                        objectName: "joint_621"
                                                        position: Qt.vector3d(0.0403997, -0.0906019, -0.0209283)
                                                        Node {
                                                            id: joint_633
                                                            objectName: "joint_633"
                                                            position: Qt.vector3d(0.0441476, -0.0906022, -0.0235373)
                                                            Node {
                                                                id: joint_645
                                                                objectName: "joint_645"
                                                                position: Qt.vector3d(0.0459177, -0.0906021, -0.0247289)
                                                                Node {
                                                                    id: joint_657
                                                                    objectName: "joint_657"
                                                                    position: Qt.vector3d(0.0459342, -0.0906022, -0.0247466)
                                                                    Node {
                                                                        id: joint_669
                                                                        objectName: "joint_669"
                                                                        position: Qt.vector3d(0.0444211, -0.0906022, -0.0238334)
                                                                        Node {
                                                                            id: joint_681
                                                                            objectName: "joint_681"
                                                                            position: Qt.vector3d(0.0416022, -0.0906021, -0.0222327)
                                                                            Node {
                                                                                id: joint_693
                                                                                objectName: "joint_693"
                                                                                position: Qt.vector3d(0.0377014, -0.0906023, -0.0201876)
                                                                                Node {
                                                                                    id: joint_705
                                                                                    objectName: "joint_705"
                                                                                    position: Qt.vector3d(0.0329428, -0.0906022, -0.0179415)
                                                                                    Node {
                                                                                        id: joint_717
                                                                                        objectName: "joint_717"
                                                                                        position: Qt.vector3d(0.0275503, -0.0906022, -0.0157376)
                                                                                        Node {
                                                                                            id: joint_729
                                                                                            objectName: "joint_729"
                                                                                            position: Qt.vector3d(0.0217479, -0.0906022, -0.0138191)
                                                                                            Node {
                                                                                                id: joint_741
                                                                                                objectName: "joint_741"
                                                                                                position: Qt.vector3d(0.0157595, -0.0906021, -0.0124294)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_586
                                            objectName: "joint_586"
                                            position: Qt.vector3d(0.21167, 0.0613526, -0.118007)
                                            Node {
                                                id: joint_598
                                                objectName: "joint_598"
                                                position: Qt.vector3d(0.0208638, -0.0906022, -0.0163439)
                                                Node {
                                                    id: joint_610
                                                    objectName: "joint_610"
                                                    position: Qt.vector3d(0.0330819, -0.0906023, -0.0271484)
                                                    Node {
                                                        id: joint_622
                                                        objectName: "joint_622"
                                                        position: Qt.vector3d(0.0408669, -0.0906019, -0.0336596)
                                                        Node {
                                                            id: joint_634
                                                            objectName: "joint_634"
                                                            position: Qt.vector3d(0.0449202, -0.0906022, -0.036615)
                                                            Node {
                                                                id: joint_646
                                                                objectName: "joint_646"
                                                                position: Qt.vector3d(0.0459431, -0.0906021, -0.0367519)
                                                                Node {
                                                                    id: joint_658
                                                                    objectName: "joint_658"
                                                                    position: Qt.vector3d(0.0446366, -0.0906022, -0.0348079)
                                                                    Node {
                                                                        id: joint_670
                                                                        objectName: "joint_670"
                                                                        position: Qt.vector3d(0.041702, -0.0906022, -0.0315203)
                                                                        Node {
                                                                            id: joint_682
                                                                            objectName: "joint_682"
                                                                            position: Qt.vector3d(0.0378406, -0.0906021, -0.0276267)
                                                                            Node {
                                                                                id: joint_694
                                                                                objectName: "joint_694"
                                                                                position: Qt.vector3d(0.0337535, -0.0906023, -0.0238645)
                                                                                Node {
                                                                                    id: joint_706
                                                                                    objectName: "joint_706"
                                                                                    position: Qt.vector3d(0.030142, -0.0906022, -0.0209711)
                                                                                    Node {
                                                                                        id: joint_718
                                                                                        objectName: "joint_718"
                                                                                        position: Qt.vector3d(0.0277073, -0.0906022, -0.0196841)
                                                                                        Node {
                                                                                            id: joint_730
                                                                                            objectName: "joint_730"
                                                                                            position: Qt.vector3d(0.0271505, -0.0906022, -0.0207408)
                                                                                            Node {
                                                                                                id: joint_742
                                                                                                objectName: "joint_742"
                                                                                                position: Qt.vector3d(0.0291731, -0.0906021, -0.0248789)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_587
                                            objectName: "joint_587"
                                            position: Qt.vector3d(0.181101, 0.0613526, -0.158443)
                                            Node {
                                                id: joint_599
                                                objectName: "joint_599"
                                                position: Qt.vector3d(0.0109035, -0.0906022, -0.0228897)
                                                Node {
                                                    id: joint_611
                                                    objectName: "joint_611"
                                                    position: Qt.vector3d(0.0257652, -0.0906023, -0.035992)
                                                    Node {
                                                        id: joint_623
                                                        objectName: "joint_623"
                                                        position: Qt.vector3d(0.0348655, -0.0906019, -0.0434973)
                                                        Node {
                                                            id: joint_635
                                                            objectName: "joint_635"
                                                            position: Qt.vector3d(0.039255, -0.0906022, -0.0464106)
                                                            Node {
                                                                id: joint_647
                                                                objectName: "joint_647"
                                                                position: Qt.vector3d(0.0399841, -0.0906021, -0.0457369)
                                                                Node {
                                                                    id: joint_659
                                                                    objectName: "joint_659"
                                                                    position: Qt.vector3d(0.0381035, -0.0906022, -0.0424817)
                                                                    Node {
                                                                        id: joint_671
                                                                        objectName: "joint_671"
                                                                        position: Qt.vector3d(0.0346636, -0.0906022, -0.0376498)
                                                                        Node {
                                                                            id: joint_683
                                                                            objectName: "joint_683"
                                                                            position: Qt.vector3d(0.030715, -0.0906021, -0.0322464)
                                                                            Node {
                                                                                id: joint_695
                                                                                objectName: "joint_695"
                                                                                position: Qt.vector3d(0.0273082, -0.0906023, -0.0272768)
                                                                                Node {
                                                                                    id: joint_707
                                                                                    objectName: "joint_707"
                                                                                    position: Qt.vector3d(0.0254939, -0.0906022, -0.023746)
                                                                                    Node {
                                                                                        id: joint_719
                                                                                        objectName: "joint_719"
                                                                                        position: Qt.vector3d(0.0263223, -0.0906022, -0.0226591)
                                                                                        Node {
                                                                                            id: joint_731
                                                                                            objectName: "joint_731"
                                                                                            position: Qt.vector3d(0.0308445, -0.0906022, -0.0250214)
                                                                                            Node {
                                                                                                id: joint_743
                                                                                                objectName: "joint_743"
                                                                                                position: Qt.vector3d(0.0401104, -0.0906021, -0.0318378)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_588
                                            objectName: "joint_588"
                                            position: Qt.vector3d(0.117726, 0.0613526, -0.215882)
                                            Node {
                                                id: joint_600
                                                objectName: "joint_600"
                                                position: Qt.vector3d(0.00531903, -0.0906022, -0.0258086)
                                                Node {
                                                    id: joint_612
                                                    objectName: "joint_612"
                                                    position: Qt.vector3d(0.0167144, -0.0906023, -0.0407083)
                                                    Node {
                                                        id: joint_624
                                                        objectName: "joint_624"
                                                        position: Qt.vector3d(0.0233322, -0.0906019, -0.0495801)
                                                        Node {
                                                            id: joint_636
                                                            objectName: "joint_636"
                                                            position: Qt.vector3d(0.0261058, -0.0906022, -0.0534852)
                                                            Node {
                                                                id: joint_648
                                                                objectName: "joint_648"
                                                                position: Qt.vector3d(0.025969, -0.0906021, -0.0534842)
                                                                Node {
                                                                    id: joint_660
                                                                    objectName: "joint_660"
                                                                    position: Qt.vector3d(0.0238555, -0.0906022, -0.0506381)
                                                                    Node {
                                                                        id: joint_672
                                                                        objectName: "joint_672"
                                                                        position: Qt.vector3d(0.0206989, -0.0906022, -0.0460078)
                                                                        Node {
                                                                            id: joint_684
                                                                            objectName: "joint_684"
                                                                            position: Qt.vector3d(0.0174329, -0.0906021, -0.0406541)
                                                                            Node {
                                                                                id: joint_696
                                                                                objectName: "joint_696"
                                                                                position: Qt.vector3d(0.0149914, -0.0906023, -0.0356379)
                                                                                Node {
                                                                                    id: joint_708
                                                                                    objectName: "joint_708"
                                                                                    position: Qt.vector3d(0.0143075, -0.0906022, -0.0320199)
                                                                                    Node {
                                                                                        id: joint_720
                                                                                        objectName: "joint_720"
                                                                                        position: Qt.vector3d(0.0163156, -0.0906022, -0.0308612)
                                                                                        Node {
                                                                                            id: joint_732
                                                                                            objectName: "joint_732"
                                                                                            position: Qt.vector3d(0.0219487, -0.0906022, -0.0332227)
                                                                                            Node {
                                                                                                id: joint_744
                                                                                                objectName: "joint_744"
                                                                                                position: Qt.vector3d(0.0321409, -0.0906021, -0.0401649)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_589
                                            objectName: "joint_589"
                                            position: Qt.vector3d(0.0537422, 0.0613526, -0.251373)
                                            Node {
                                                id: joint_601
                                                objectName: "joint_601"
                                                position: Qt.vector3d(0.0019867, -0.0906022, -0.025966)
                                                Node {
                                                    id: joint_613
                                                    objectName: "joint_613"
                                                    position: Qt.vector3d(0.0074678, -0.0906023, -0.039878)
                                                    Node {
                                                        id: joint_625
                                                        objectName: "joint_625"
                                                        position: Qt.vector3d(0.0104091, -0.0906019, -0.0487649)
                                                        Node {
                                                            id: joint_637
                                                            objectName: "joint_637"
                                                            position: Qt.vector3d(0.0113372, -0.0906022, -0.0534451)
                                                            Node {
                                                                id: joint_649
                                                                objectName: "joint_649"
                                                                position: Qt.vector3d(0.0107786, -0.0906021, -0.0547369)
                                                                Node {
                                                                    id: joint_661
                                                                    objectName: "joint_661"
                                                                    position: Qt.vector3d(0.00925978, -0.0906022, -0.0534587)
                                                                    Node {
                                                                        id: joint_673
                                                                        objectName: "joint_673"
                                                                        position: Qt.vector3d(0.00730724, -0.0906022, -0.0504288)
                                                                        Node {
                                                                            id: joint_685
                                                                            objectName: "joint_685"
                                                                            position: Qt.vector3d(0.00544753, -0.0906021, -0.0464657)
                                                                            Node {
                                                                                id: joint_697
                                                                                objectName: "joint_697"
                                                                                position: Qt.vector3d(0.00420716, -0.0906023, -0.0423876)
                                                                                Node {
                                                                                    id: joint_709
                                                                                    objectName: "joint_709"
                                                                                    position: Qt.vector3d(0.00411267, -0.0906022, -0.039013)
                                                                                    Node {
                                                                                        id: joint_721
                                                                                        objectName: "joint_721"
                                                                                        position: Qt.vector3d(0.00569052, -0.0906022, -0.0371602)
                                                                                        Node {
                                                                                            id: joint_733
                                                                                            objectName: "joint_733"
                                                                                            position: Qt.vector3d(0.00946727, -0.0906022, -0.0376475)
                                                                                            Node {
                                                                                                id: joint_745
                                                                                                objectName: "joint_745"
                                                                                                position: Qt.vector3d(0.0159694, -0.0906021, -0.0412935)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_590
                                            objectName: "joint_590"
                                            position: Qt.vector3d(0.0136875, 0.0613526, -0.248694)
                                            Node {
                                                id: joint_602
                                                objectName: "joint_602"
                                                position: Qt.vector3d(0, -0.0906022, -0.0251721)
                                                Node {
                                                    id: joint_614
                                                    objectName: "joint_614"
                                                    position: Qt.vector3d(0, -0.0906023, -0.0346486)
                                                    Node {
                                                        id: joint_626
                                                        objectName: "joint_626"
                                                        position: Qt.vector3d(0, -0.0906019, -0.041471)
                                                        Node {
                                                            id: joint_638
                                                            objectName: "joint_638"
                                                            position: Qt.vector3d(0, -0.0906022, -0.0459491)
                                                            Node {
                                                                id: joint_650
                                                                objectName: "joint_650"
                                                                position: Qt.vector3d(0, -0.0906021, -0.0483929)
                                                                Node {
                                                                    id: joint_662
                                                                    objectName: "joint_662"
                                                                    position: Qt.vector3d(0, -0.0906022, -0.0491122)
                                                                    Node {
                                                                        id: joint_674
                                                                        objectName: "joint_674"
                                                                        position: Qt.vector3d(0, -0.0906022, -0.0484169)
                                                                        Node {
                                                                            id: joint_686
                                                                            objectName: "joint_686"
                                                                            position: Qt.vector3d(0, -0.0906021, -0.0466168)
                                                                            Node {
                                                                                id: joint_698
                                                                                objectName: "joint_698"
                                                                                position: Qt.vector3d(0, -0.0906023, -0.0440218)
                                                                                Node {
                                                                                    id: joint_710
                                                                                    objectName: "joint_710"
                                                                                    position: Qt.vector3d(0, -0.0906022, -0.0409416)
                                                                                    Node {
                                                                                        id: joint_722
                                                                                        objectName: "joint_722"
                                                                                        position: Qt.vector3d(0, -0.0906022, -0.0376863)
                                                                                        Node {
                                                                                            id: joint_734
                                                                                            objectName: "joint_734"
                                                                                            position: Qt.vector3d(0, -0.0906022, -0.0345657)
                                                                                            Node {
                                                                                                id: joint_746
                                                                                                objectName: "joint_746"
                                                                                                position: Qt.vector3d(0, -0.0906021, -0.0318895)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_155
                                        objectName: "joint_155"
                                        position: Qt.vector3d(1.79232e-09, 0.0793517, 0.13109)
                                        Node {
                                            id: joint_171
                                            objectName: "joint_171"
                                            position: Qt.vector3d(7.06875e-11, -0.0184073, -0.000410284)
                                            Node {
                                                id: joint_187
                                                objectName: "joint_187"
                                                position: Qt.vector3d(8.20073e-11, -0.0184074, -0.000215207)
                                                Node {
                                                    id: joint_203
                                                    objectName: "joint_203"
                                                    position: Qt.vector3d(8.99046e-11, -0.0184073, -5.56537e-05)
                                                    Node {
                                                        id: joint_219
                                                        objectName: "joint_219"
                                                        position: Qt.vector3d(9.49493e-11, -0.0184074, 7.4063e-05)
                                                        Node {
                                                            id: joint_235
                                                            objectName: "joint_235"
                                                            position: Qt.vector3d(9.77103e-11, -0.0184073, 0.000179546)
                                                            Node {
                                                                id: joint_251
                                                                objectName: "joint_251"
                                                                position: Qt.vector3d(9.87583e-11, -0.0184073, 0.000266535)
                                                                Node {
                                                                    id: joint_267
                                                                    objectName: "joint_267"
                                                                    position: Qt.vector3d(9.86614e-11, -0.0184074, 0.0003407)
                                                                    Node {
                                                                        id: joint_283
                                                                        objectName: "joint_283"
                                                                        position: Qt.vector3d(9.79907e-11, -0.0184073, 0.000407645)
                                                                        Node {
                                                                            id: joint_299
                                                                            objectName: "joint_299"
                                                                            position: Qt.vector3d(9.73144e-11, -0.0184074, 0.000473125)
                                                                            Node {
                                                                                id: joint_315
                                                                                objectName: "joint_315"
                                                                                position: Qt.vector3d(9.72035e-11, -0.0184074, 0.000542709)
                                                                                Node {
                                                                                    id: joint_331
                                                                                    objectName: "joint_331"
                                                                                    position: Qt.vector3d(9.82264e-11, -0.0184071, 0.000622221)
                                                                                    Node {
                                                                                        id: joint_347
                                                                                        objectName: "joint_347"
                                                                                        position: Qt.vector3d(1.00953e-10, -0.0184074, 0.000717163)
                                                                                        Node {
                                                                                            id: joint_363
                                                                                            objectName: "joint_363"
                                                                                            position: Qt.vector3d(1.05953e-10, -0.0184073, 0.000833307)
                                                                                            Node {
                                                                                                id: joint_379
                                                                                                objectName: "joint_379"
                                                                                                position: Qt.vector3d(1.13796e-10, -0.0184074, 0.000976307)
                                                                                                Node {
                                                                                                    id: joint_395
                                                                                                    objectName: "joint_395"
                                                                                                    position: Qt.vector3d(1.25052e-10, -0.0184073, 0.00115182)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_156
                                        objectName: "joint_156"
                                        position: Qt.vector3d(0.0575177, 0.0783582, 0.119624)
                                        Node {
                                            id: joint_172
                                            objectName: "joint_172"
                                            position: Qt.vector3d(0.00376329, -0.0182913, -0.000358633)
                                            Node {
                                                id: joint_188
                                                objectName: "joint_188"
                                                position: Qt.vector3d(0.00315446, -0.0183043, -0.000182424)
                                                Node {
                                                    id: joint_204
                                                    objectName: "joint_204"
                                                    position: Qt.vector3d(0.00277122, -0.018316, -3.83854e-05)
                                                    Node {
                                                        id: joint_220
                                                        objectName: "joint_220"
                                                        position: Qt.vector3d(0.00258203, -0.0183261, 7.86866e-05)
                                                        Node {
                                                            id: joint_236
                                                            objectName: "joint_236"
                                                            position: Qt.vector3d(0.00255529, -0.0183344, 0.000173935)
                                                            Node {
                                                                id: joint_252
                                                                objectName: "joint_252"
                                                                position: Qt.vector3d(0.00265945, -0.0183417, 0.000252519)
                                                                Node {
                                                                    id: joint_268
                                                                    objectName: "joint_268"
                                                                    position: Qt.vector3d(0.00286293, -0.018348, 0.000319626)
                                                                    Node {
                                                                        id: joint_284
                                                                        objectName: "joint_284"
                                                                        position: Qt.vector3d(0.00313419, -0.0183529, 0.00038049)
                                                                        Node {
                                                                            id: joint_300
                                                                            objectName: "joint_300"
                                                                            position: Qt.vector3d(0.00344162, -0.0183569, 0.000440155)
                                                                            Node {
                                                                                id: joint_316
                                                                                objectName: "joint_316"
                                                                                position: Qt.vector3d(0.0037537, -0.0183599, 0.000503923)
                                                                                Node {
                                                                                    id: joint_332
                                                                                    objectName: "joint_332"
                                                                                    position: Qt.vector3d(0.00403884, -0.0183622, 0.000576879)
                                                                                    Node {
                                                                                        id: joint_348
                                                                                        objectName: "joint_348"
                                                                                        position: Qt.vector3d(0.00426545, -0.0183633, 0.000664217)
                                                                                        Node {
                                                                                            id: joint_364
                                                                                            objectName: "joint_364"
                                                                                            position: Qt.vector3d(0.00440202, -0.0183644, 0.000771131)
                                                                                            Node {
                                                                                                id: joint_380
                                                                                                objectName: "joint_380"
                                                                                                position: Qt.vector3d(0.00441693, -0.0183646, 0.000902798)
                                                                                                Node {
                                                                                                    id: joint_396
                                                                                                    objectName: "joint_396"
                                                                                                    position: Qt.vector3d(0.00427863, -0.0183641, 0.00106433)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_157
                                        objectName: "joint_157"
                                        position: Qt.vector3d(0.106279, 0.0764261, 0.0870577)
                                        Node {
                                            id: joint_173
                                            objectName: "joint_173"
                                            position: Qt.vector3d(0.00695365, -0.0180661, -0.000229997)
                                            Node {
                                                id: joint_189
                                                objectName: "joint_189"
                                                position: Qt.vector3d(0.00582868, -0.0181043, -0.000103908)
                                                Node {
                                                    id: joint_205
                                                    objectName: "joint_205"
                                                    position: Qt.vector3d(0.00512055, -0.0181378, -9.70704e-07)
                                                    Node {
                                                        id: joint_221
                                                        objectName: "joint_221"
                                                        position: Qt.vector3d(0.00477096, -0.0181675, 8.2612e-05)
                                                        Node {
                                                            id: joint_237
                                                            objectName: "joint_237"
                                                            position: Qt.vector3d(0.00472153, -0.0181928, 0.000150629)
                                                            Node {
                                                                id: joint_253
                                                                objectName: "joint_253"
                                                                position: Qt.vector3d(0.00491403, -0.0182142, 0.000206922)
                                                                Node {
                                                                    id: joint_269
                                                                    objectName: "joint_269"
                                                                    position: Qt.vector3d(0.00529001, -0.0182323, 0.000255321)
                                                                    Node {
                                                                        id: joint_285
                                                                        objectName: "joint_285"
                                                                        position: Qt.vector3d(0.00579122, -0.0182471, 0.000299598)
                                                                        Node {
                                                                            id: joint_301
                                                                            objectName: "joint_301"
                                                                            position: Qt.vector3d(0.00635929, -0.0182588, 0.000343587)
                                                                            Node {
                                                                                id: joint_317
                                                                                objectName: "joint_317"
                                                                                position: Qt.vector3d(0.00693592, -0.0182676, 0.000391126)
                                                                                Node {
                                                                                    id: joint_333
                                                                                    objectName: "joint_333"
                                                                                    position: Qt.vector3d(0.00746281, -0.0182742, 0.00044597)
                                                                                    Node {
                                                                                        id: joint_349
                                                                                        objectName: "joint_349"
                                                                                        position: Qt.vector3d(0.00788156, -0.0182784, 0.000511978)
                                                                                        Node {
                                                                                            id: joint_365
                                                                                            objectName: "joint_365"
                                                                                            position: Qt.vector3d(0.00813385, -0.0182807, 0.000592964)
                                                                                            Node {
                                                                                                id: joint_381
                                                                                                objectName: "joint_381"
                                                                                                position: Qt.vector3d(0.00816143, -0.0182813, 0.0006927)
                                                                                                Node {
                                                                                                    id: joint_397
                                                                                                    objectName: "joint_397"
                                                                                                    position: Qt.vector3d(0.00790586, -0.0182802, 0.000815059)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_158
                                        objectName: "joint_158"
                                        position: Qt.vector3d(0.13886, 0.0760148, 0.0385552)
                                        Node {
                                            id: joint_174
                                            objectName: "joint_174"
                                            position: Qt.vector3d(0.00908538, -0.018018, -8.84277e-05)
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(0.00761553, -0.0180618, -2.72947e-05)
                                                Node {
                                                    id: joint_206
                                                    objectName: "joint_206"
                                                    position: Qt.vector3d(0.00669033, -0.0181002, 2.24837e-05)
                                                    Node {
                                                        id: joint_222
                                                        objectName: "joint_222"
                                                        position: Qt.vector3d(0.00623356, -0.0181337, 6.28276e-05)
                                                        Node {
                                                            id: joint_238
                                                            objectName: "joint_238"
                                                            position: Qt.vector3d(0.006169, -0.0181625, 9.57038e-05)
                                                            Node {
                                                                id: joint_254
                                                                objectName: "joint_254"
                                                                position: Qt.vector3d(0.00642048, -0.0181874, 0.00012305)
                                                                Node {
                                                                    id: joint_270
                                                                    objectName: "joint_270"
                                                                    position: Qt.vector3d(0.00691172, -0.0182076, 0.000146815)
                                                                    Node {
                                                                        id: joint_286
                                                                        objectName: "joint_286"
                                                                        position: Qt.vector3d(0.00756659, -0.0182244, 0.000168945)
                                                                        Node {
                                                                            id: joint_302
                                                                            objectName: "joint_302"
                                                                            position: Qt.vector3d(0.00830884, -0.0182379, 0.000191378)
                                                                            Node {
                                                                                id: joint_318
                                                                                objectName: "joint_318"
                                                                                position: Qt.vector3d(0.00906224, -0.018248, 0.00021608)
                                                                                Node {
                                                                                    id: joint_334
                                                                                    objectName: "joint_334"
                                                                                    position: Qt.vector3d(0.00975059, -0.0182555, 0.000244958)
                                                                                    Node {
                                                                                        id: joint_350
                                                                                        objectName: "joint_350"
                                                                                        position: Qt.vector3d(0.0102978, -0.0182603, 0.00028001)
                                                                                        Node {
                                                                                            id: joint_366
                                                                                            objectName: "joint_366"
                                                                                            position: Qt.vector3d(0.0106274, -0.0182629, 0.00032313)
                                                                                            Node {
                                                                                                id: joint_382
                                                                                                objectName: "joint_382"
                                                                                                position: Qt.vector3d(0.0106634, -0.0182634, 0.000376301)
                                                                                                Node {
                                                                                                    id: joint_398
                                                                                                    objectName: "joint_398"
                                                                                                    position: Qt.vector3d(0.0103295, -0.0182623, 0.000441453)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_159
                                        objectName: "joint_159"
                                        position: Qt.vector3d(0.150301, 0.0793517, -0.0182926)
                                        Node {
                                            id: joint_175
                                            objectName: "joint_175"
                                            position: Qt.vector3d(0.00983393, -0.0184073, 1.54333e-08)
                                            Node {
                                                id: joint_191
                                                objectName: "joint_191"
                                                position: Qt.vector3d(0.008243, -0.0184074, 5.52141e-09)
                                                Node {
                                                    id: joint_207
                                                    objectName: "joint_207"
                                                    position: Qt.vector3d(0.00724156, -0.0184073, -9.31323e-10)
                                                    Node {
                                                        id: joint_223
                                                        objectName: "joint_223"
                                                        position: Qt.vector3d(0.00674716, -0.0184074, -4.324e-09)
                                                        Node {
                                                            id: joint_239
                                                            objectName: "joint_239"
                                                            position: Qt.vector3d(0.00667727, -0.0184073, -5.58794e-09)
                                                            Node {
                                                                id: joint_255
                                                                objectName: "joint_255"
                                                                position: Qt.vector3d(0.00694948, -0.0184073, -4.98923e-09)
                                                                Node {
                                                                    id: joint_271
                                                                    objectName: "joint_271"
                                                                    position: Qt.vector3d(0.0074812, -0.0184074, -3.12658e-09)
                                                                    Node {
                                                                        id: joint_287
                                                                        objectName: "joint_287"
                                                                        position: Qt.vector3d(0.00819002, -0.0184073, -9.31323e-10)
                                                                        Node {
                                                                            id: joint_303
                                                                            objectName: "joint_303"
                                                                            position: Qt.vector3d(0.00899342, -0.0184074, 1.39698e-09)
                                                                            Node {
                                                                                id: joint_319
                                                                                objectName: "joint_319"
                                                                                position: Qt.vector3d(0.00980888, -0.0184074, 2.86049e-09)
                                                                                Node {
                                                                                    id: joint_335
                                                                                    objectName: "joint_335"
                                                                                    position: Qt.vector3d(0.010554, -0.0184071, 3.4592e-09)
                                                                                    Node {
                                                                                        id: joint_351
                                                                                        objectName: "joint_351"
                                                                                        position: Qt.vector3d(0.0111462, -0.0184074, 1.79612e-09)
                                                                                        Node {
                                                                                            id: joint_367
                                                                                            objectName: "joint_367"
                                                                                            position: Qt.vector3d(0.011503, -0.0184073, -1.92917e-09)
                                                                                            Node {
                                                                                                id: joint_383
                                                                                                objectName: "joint_383"
                                                                                                position: Qt.vector3d(0.011542, -0.0184074, -8.78104e-09)
                                                                                                Node {
                                                                                                    id: joint_399
                                                                                                    objectName: "joint_399"
                                                                                                    position: Qt.vector3d(0.0111806, -0.0184073, -1.92917e-08)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_160
                                        objectName: "joint_160"
                                        position: Qt.vector3d(0.13886, 0.0839757, -0.0448742)
                                        Node {
                                            id: joint_176
                                            objectName: "joint_176"
                                            position: Qt.vector3d(0.00908538, -0.018522, -0.00483675)
                                            Node {
                                                id: joint_192
                                                objectName: "joint_192"
                                                position: Qt.vector3d(0.00761553, -0.0185654, -0.00502983)
                                                Node {
                                                    id: joint_208
                                                    objectName: "joint_208"
                                                    position: Qt.vector3d(0.00669033, -0.018604, -0.00500398)
                                                    Node {
                                                        id: joint_224
                                                        objectName: "joint_224"
                                                        position: Qt.vector3d(0.00623356, -0.0186375, -0.00479744)
                                                        Node {
                                                            id: joint_240
                                                            objectName: "joint_240"
                                                            position: Qt.vector3d(0.006169, -0.0186663, -0.00444838)
                                                            Node {
                                                                id: joint_256
                                                                objectName: "joint_256"
                                                                position: Qt.vector3d(0.00642048, -0.0186911, -0.00399504)
                                                                Node {
                                                                    id: joint_272
                                                                    objectName: "joint_272"
                                                                    position: Qt.vector3d(0.00691172, -0.0187114, -0.00347561)
                                                                    Node {
                                                                        id: joint_288
                                                                        objectName: "joint_288"
                                                                        position: Qt.vector3d(0.00756659, -0.0187283, -0.0029283)
                                                                        Node {
                                                                            id: joint_304
                                                                            objectName: "joint_304"
                                                                            position: Qt.vector3d(0.00830884, -0.0187416, -0.00239133)
                                                                            Node {
                                                                                id: joint_320
                                                                                objectName: "joint_320"
                                                                                position: Qt.vector3d(0.00906224, -0.018752, -0.00190287)
                                                                                Node {
                                                                                    id: joint_336
                                                                                    objectName: "joint_336"
                                                                                    position: Qt.vector3d(0.00975059, -0.0187592, -0.00150117)
                                                                                    Node {
                                                                                        id: joint_352
                                                                                        objectName: "joint_352"
                                                                                        position: Qt.vector3d(0.0102978, -0.0187641, -0.00122442)
                                                                                        Node {
                                                                                            id: joint_368
                                                                                            objectName: "joint_368"
                                                                                            position: Qt.vector3d(0.0106274, -0.0187667, -0.00111081)
                                                                                            Node {
                                                                                                id: joint_384
                                                                                                objectName: "joint_384"
                                                                                                position: Qt.vector3d(0.0106634, -0.0187672, -0.00119857)
                                                                                                Node {
                                                                                                    id: joint_400
                                                                                                    objectName: "joint_400"
                                                                                                    position: Qt.vector3d(0.0103295, -0.0187661, -0.00152592)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_161
                                        objectName: "joint_161"
                                        position: Qt.vector3d(0.106279, 0.0911357, -0.0670998)
                                        Node {
                                            id: joint_177
                                            objectName: "joint_177"
                                            position: Qt.vector3d(0.00695365, -0.0189966, -0.00900375)
                                            Node {
                                                id: joint_193
                                                objectName: "joint_193"
                                                position: Qt.vector3d(0.00582868, -0.0190352, -0.00934737)
                                                Node {
                                                    id: joint_209
                                                    objectName: "joint_209"
                                                    position: Qt.vector3d(0.00512055, -0.019069, -0.00928866)
                                                    Node {
                                                        id: joint_225
                                                        objectName: "joint_225"
                                                        position: Qt.vector3d(0.00477096, -0.0190983, -0.00889799)
                                                        Node {
                                                            id: joint_241
                                                            objectName: "joint_241"
                                                            position: Qt.vector3d(0.00472153, -0.0191238, -0.00824574)
                                                            Node {
                                                                id: joint_257
                                                                objectName: "joint_257"
                                                                position: Qt.vector3d(0.00491403, -0.0191453, -0.00740232)
                                                                Node {
                                                                    id: joint_273
                                                                    objectName: "joint_273"
                                                                    position: Qt.vector3d(0.00529001, -0.0191631, -0.00643806)
                                                                    Node {
                                                                        id: joint_289
                                                                        objectName: "joint_289"
                                                                        position: Qt.vector3d(0.00579122, -0.019178, -0.00542338)
                                                                        Node {
                                                                            id: joint_305
                                                                            objectName: "joint_305"
                                                                            position: Qt.vector3d(0.00635929, -0.0191896, -0.00442861)
                                                                            Node {
                                                                                id: joint_321
                                                                                objectName: "joint_321"
                                                                                position: Qt.vector3d(0.00693592, -0.0191986, -0.00352419)
                                                                                Node {
                                                                                    id: joint_337
                                                                                    objectName: "joint_337"
                                                                                    position: Qt.vector3d(0.00746281, -0.0192051, -0.00278048)
                                                                                    Node {
                                                                                        id: joint_353
                                                                                        objectName: "joint_353"
                                                                                        position: Qt.vector3d(0.00788156, -0.0192092, -0.00226781)
                                                                                        Node {
                                                                                            id: joint_369
                                                                                            objectName: "joint_369"
                                                                                            position: Qt.vector3d(0.00813385, -0.0192115, -0.00205663)
                                                                                            Node {
                                                                                                id: joint_385
                                                                                                objectName: "joint_385"
                                                                                                position: Qt.vector3d(0.00816143, -0.0192122, -0.00221728)
                                                                                                Node {
                                                                                                    id: joint_401
                                                                                                    objectName: "joint_401"
                                                                                                    position: Qt.vector3d(0.00790586, -0.0192114, -0.00282015)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_162
                                        objectName: "joint_162"
                                        position: Qt.vector3d(0.0575177, 0.0975774, -0.0817924)
                                        Node {
                                            id: joint_178
                                            objectName: "joint_178"
                                            position: Qt.vector3d(0.00376329, -0.0195075, -0.0118221)
                                            Node {
                                                id: joint_194
                                                objectName: "joint_194"
                                                position: Qt.vector3d(0.00315446, -0.0195208, -0.0122596)
                                                Node {
                                                    id: joint_210
                                                    objectName: "joint_210"
                                                    position: Qt.vector3d(0.00277122, -0.0195322, -0.0121733)
                                                    Node {
                                                        id: joint_226
                                                        objectName: "joint_226"
                                                        position: Qt.vector3d(0.00258203, -0.019542, -0.011655)
                                                        Node {
                                                            id: joint_242
                                                            objectName: "joint_242"
                                                            position: Qt.vector3d(0.00255528, -0.0195509, -0.0107965)
                                                            Node {
                                                                id: joint_258
                                                                objectName: "joint_258"
                                                                position: Qt.vector3d(0.00265945, -0.0195581, -0.00968942)
                                                                Node {
                                                                    id: joint_274
                                                                    objectName: "joint_274"
                                                                    position: Qt.vector3d(0.00286293, -0.0195641, -0.00842569)
                                                                    Node {
                                                                        id: joint_290
                                                                        objectName: "joint_290"
                                                                        position: Qt.vector3d(0.00313419, -0.0195691, -0.00709695)
                                                                        Node {
                                                                            id: joint_306
                                                                            objectName: "joint_306"
                                                                            position: Qt.vector3d(0.00344162, -0.0195732, -0.00579502)
                                                                            Node {
                                                                                id: joint_322
                                                                                objectName: "joint_322"
                                                                                position: Qt.vector3d(0.0037537, -0.0195761, -0.00461168)
                                                                                Node {
                                                                                    id: joint_338
                                                                                    objectName: "joint_338"
                                                                                    position: Qt.vector3d(0.00403883, -0.0195784, -0.00363868)
                                                                                    Node {
                                                                                        id: joint_354
                                                                                        objectName: "joint_354"
                                                                                        position: Qt.vector3d(0.00426547, -0.0195798, -0.00296777)
                                                                                        Node {
                                                                                            id: joint_370
                                                                                            objectName: "joint_370"
                                                                                            position: Qt.vector3d(0.00440202, -0.0195806, -0.00269071)
                                                                                            Node {
                                                                                                id: joint_386
                                                                                                objectName: "joint_386"
                                                                                                position: Qt.vector3d(0.00441692, -0.0195808, -0.00289931)
                                                                                                Node {
                                                                                                    id: joint_402
                                                                                                    objectName: "joint_402"
                                                                                                    position: Qt.vector3d(0.00427863, -0.0195806, -0.00368527)
                                                                                                }
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_750
                                                                                                objectName: "joint_750"
                                                                                                position: Qt.vector3d(0.0231426, -0.00245271, -0.00449279)
                                                                                                Node {
                                                                                                    id: joint_751
                                                                                                    objectName: "joint_751"
                                                                                                    position: Qt.vector3d(0.000929628, -0.0357161, -0.000428319)
                                                                                                    Node {
                                                                                                        id: joint_752
                                                                                                        objectName: "joint_752"
                                                                                                        position: Qt.vector3d(0.000929637, -0.0357161, -0.000428319)
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_163
                                        objectName: "joint_163"
                                        position: Qt.vector3d(-6.56987e-09, 0.100154, -0.0869217)
                                        Node {
                                            id: joint_179
                                            objectName: "joint_179"
                                            position: Qt.vector3d(-2.59109e-10, -0.0197236, -0.0128182)
                                            Node {
                                                id: joint_195
                                                objectName: "joint_195"
                                                position: Qt.vector3d(-3.00603e-10, -0.0197239, -0.0132875)
                                                Node {
                                                    id: joint_211
                                                    objectName: "joint_211"
                                                    position: Qt.vector3d(-3.2955e-10, -0.0197238, -0.0131904)
                                                    Node {
                                                        id: joint_227
                                                        objectName: "joint_227"
                                                        position: Qt.vector3d(-3.48042e-10, -0.0197238, -0.0126264)
                                                        Node {
                                                            id: joint_243
                                                            objectName: "joint_243"
                                                            position: Qt.vector3d(-3.58164e-10, -0.0197239, -0.0116947)
                                                            Node {
                                                                id: joint_259
                                                                objectName: "joint_259"
                                                                position: Qt.vector3d(-3.62003e-10, -0.0197238, -0.0104946)
                                                                Node {
                                                                    id: joint_275
                                                                    objectName: "joint_275"
                                                                    position: Qt.vector3d(-3.61651e-10, -0.0197238, -0.00912518)
                                                                    Node {
                                                                        id: joint_291
                                                                        objectName: "joint_291"
                                                                        position: Qt.vector3d(-3.59192e-10, -0.0197239, -0.00768585)
                                                                        Node {
                                                                            id: joint_307
                                                                            objectName: "joint_307"
                                                                            position: Qt.vector3d(-3.56713e-10, -0.0197238, -0.00627582)
                                                                            Node {
                                                                                id: joint_323
                                                                                objectName: "joint_323"
                                                                                position: Qt.vector3d(-3.56306e-10, -0.0197238, -0.00499434)
                                                                                Node {
                                                                                    id: joint_339
                                                                                    objectName: "joint_339"
                                                                                    position: Qt.vector3d(-3.60055e-10, -0.019724, -0.00394068)
                                                                                    Node {
                                                                                        id: joint_355
                                                                                        objectName: "joint_355"
                                                                                        position: Qt.vector3d(-3.7005e-10, -0.0197236, -0.00321407)
                                                                                        Node {
                                                                                            id: joint_371
                                                                                            objectName: "joint_371"
                                                                                            position: Qt.vector3d(-3.88379e-10, -0.0197239, -0.00291376)
                                                                                            Node {
                                                                                                id: joint_387
                                                                                                objectName: "joint_387"
                                                                                                position: Qt.vector3d(-4.17126e-10, -0.0197238, -0.00313905)
                                                                                                Node {
                                                                                                    id: joint_403
                                                                                                    objectName: "joint_403"
                                                                                                    position: Qt.vector3d(-4.58383e-10, -0.0197239, -0.00398913)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_164
                                        objectName: "joint_164"
                                        position: Qt.vector3d(-0.0575177, 0.0975774, -0.0817924)
                                        Node {
                                            id: joint_180
                                            objectName: "joint_180"
                                            position: Qt.vector3d(-0.00376329, -0.0195075, -0.0118221)
                                            Node {
                                                id: joint_196
                                                objectName: "joint_196"
                                                position: Qt.vector3d(-0.00315447, -0.0195208, -0.0122596)
                                                Node {
                                                    id: joint_212
                                                    objectName: "joint_212"
                                                    position: Qt.vector3d(-0.00277122, -0.0195322, -0.0121733)
                                                    Node {
                                                        id: joint_228
                                                        objectName: "joint_228"
                                                        position: Qt.vector3d(-0.00258202, -0.019542, -0.011655)
                                                        Node {
                                                            id: joint_244
                                                            objectName: "joint_244"
                                                            position: Qt.vector3d(-0.00255529, -0.0195509, -0.0107965)
                                                            Node {
                                                                id: joint_260
                                                                objectName: "joint_260"
                                                                position: Qt.vector3d(-0.00265944, -0.0195581, -0.00968942)
                                                                Node {
                                                                    id: joint_276
                                                                    objectName: "joint_276"
                                                                    position: Qt.vector3d(-0.00286293, -0.0195641, -0.00842569)
                                                                    Node {
                                                                        id: joint_292
                                                                        objectName: "joint_292"
                                                                        position: Qt.vector3d(-0.00313418, -0.0195691, -0.00709695)
                                                                        Node {
                                                                            id: joint_308
                                                                            objectName: "joint_308"
                                                                            position: Qt.vector3d(-0.00344162, -0.0195732, -0.00579502)
                                                                            Node {
                                                                                id: joint_324
                                                                                objectName: "joint_324"
                                                                                position: Qt.vector3d(-0.0037537, -0.0195761, -0.00461168)
                                                                                Node {
                                                                                    id: joint_340
                                                                                    objectName: "joint_340"
                                                                                    position: Qt.vector3d(-0.00403883, -0.0195784, -0.00363868)
                                                                                    Node {
                                                                                        id: joint_356
                                                                                        objectName: "joint_356"
                                                                                        position: Qt.vector3d(-0.00426547, -0.0195798, -0.00296777)
                                                                                        Node {
                                                                                            id: joint_372
                                                                                            objectName: "joint_372"
                                                                                            position: Qt.vector3d(-0.00440202, -0.0195806, -0.00269071)
                                                                                            Node {
                                                                                                id: joint_388
                                                                                                objectName: "joint_388"
                                                                                                position: Qt.vector3d(-0.00441693, -0.0195808, -0.00289931)
                                                                                                Node {
                                                                                                    id: joint_404
                                                                                                    objectName: "joint_404"
                                                                                                    position: Qt.vector3d(-0.00427863, -0.0195806, -0.00368527)
                                                                                                }
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_747
                                                                                                objectName: "joint_747"
                                                                                                position: Qt.vector3d(-0.0231424, -0.00245271, -0.00449279)
                                                                                                Node {
                                                                                                    id: joint_748
                                                                                                    objectName: "joint_748"
                                                                                                    position: Qt.vector3d(-0.000929424, -0.0357162, -0.000428387)
                                                                                                    Node {
                                                                                                        id: joint_749
                                                                                                        objectName: "joint_749"
                                                                                                        position: Qt.vector3d(-0.000929415, -0.0357162, -0.000428404)
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_165
                                        objectName: "joint_165"
                                        position: Qt.vector3d(-0.106279, 0.0911357, -0.0670998)
                                        Node {
                                            id: joint_181
                                            objectName: "joint_181"
                                            position: Qt.vector3d(-0.00695366, -0.0189966, -0.00900375)
                                            Node {
                                                id: joint_197
                                                objectName: "joint_197"
                                                position: Qt.vector3d(-0.00582868, -0.0190352, -0.00934737)
                                                Node {
                                                    id: joint_213
                                                    objectName: "joint_213"
                                                    position: Qt.vector3d(-0.00512054, -0.019069, -0.00928866)
                                                    Node {
                                                        id: joint_229
                                                        objectName: "joint_229"
                                                        position: Qt.vector3d(-0.00477095, -0.0190983, -0.00889799)
                                                        Node {
                                                            id: joint_245
                                                            objectName: "joint_245"
                                                            position: Qt.vector3d(-0.00472153, -0.0191238, -0.00824575)
                                                            Node {
                                                                id: joint_261
                                                                objectName: "joint_261"
                                                                position: Qt.vector3d(-0.00491402, -0.0191453, -0.00740232)
                                                                Node {
                                                                    id: joint_277
                                                                    objectName: "joint_277"
                                                                    position: Qt.vector3d(-0.00529001, -0.0191631, -0.00643805)
                                                                    Node {
                                                                        id: joint_293
                                                                        objectName: "joint_293"
                                                                        position: Qt.vector3d(-0.0057912, -0.019178, -0.00542338)
                                                                        Node {
                                                                            id: joint_309
                                                                            objectName: "joint_309"
                                                                            position: Qt.vector3d(-0.0063593, -0.0191896, -0.00442862)
                                                                            Node {
                                                                                id: joint_325
                                                                                objectName: "joint_325"
                                                                                position: Qt.vector3d(-0.00693594, -0.0191986, -0.00352419)
                                                                                Node {
                                                                                    id: joint_341
                                                                                    objectName: "joint_341"
                                                                                    position: Qt.vector3d(-0.00746279, -0.0192051, -0.00278046)
                                                                                    Node {
                                                                                        id: joint_357
                                                                                        objectName: "joint_357"
                                                                                        position: Qt.vector3d(-0.00788156, -0.0192092, -0.00226781)
                                                                                        Node {
                                                                                            id: joint_373
                                                                                            objectName: "joint_373"
                                                                                            position: Qt.vector3d(-0.00813387, -0.0192115, -0.00205663)
                                                                                            Node {
                                                                                                id: joint_389
                                                                                                objectName: "joint_389"
                                                                                                position: Qt.vector3d(-0.00816143, -0.0192122, -0.00221728)
                                                                                                Node {
                                                                                                    id: joint_405
                                                                                                    objectName: "joint_405"
                                                                                                    position: Qt.vector3d(-0.00790589, -0.0192114, -0.00282016)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_166
                                        objectName: "joint_166"
                                        position: Qt.vector3d(-0.13886, 0.0839757, -0.0448742)
                                        Node {
                                            id: joint_182
                                            objectName: "joint_182"
                                            position: Qt.vector3d(-0.00908539, -0.018522, -0.00483675)
                                            Node {
                                                id: joint_198
                                                objectName: "joint_198"
                                                position: Qt.vector3d(-0.00761553, -0.0185654, -0.00502982)
                                                Node {
                                                    id: joint_214
                                                    objectName: "joint_214"
                                                    position: Qt.vector3d(-0.00669031, -0.018604, -0.00500399)
                                                    Node {
                                                        id: joint_230
                                                        objectName: "joint_230"
                                                        position: Qt.vector3d(-0.00623354, -0.0186375, -0.00479744)
                                                        Node {
                                                            id: joint_246
                                                            objectName: "joint_246"
                                                            position: Qt.vector3d(-0.00616898, -0.0186663, -0.00444838)
                                                            Node {
                                                                id: joint_262
                                                                objectName: "joint_262"
                                                                position: Qt.vector3d(-0.00642048, -0.0186911, -0.00399504)
                                                                Node {
                                                                    id: joint_278
                                                                    objectName: "joint_278"
                                                                    position: Qt.vector3d(-0.00691172, -0.0187114, -0.00347562)
                                                                    Node {
                                                                        id: joint_294
                                                                        objectName: "joint_294"
                                                                        position: Qt.vector3d(-0.00756659, -0.0187283, -0.0029283)
                                                                        Node {
                                                                            id: joint_310
                                                                            objectName: "joint_310"
                                                                            position: Qt.vector3d(-0.00830884, -0.0187416, -0.00239132)
                                                                            Node {
                                                                                id: joint_326
                                                                                objectName: "joint_326"
                                                                                position: Qt.vector3d(-0.00906224, -0.018752, -0.00190288)
                                                                                Node {
                                                                                    id: joint_342
                                                                                    objectName: "joint_342"
                                                                                    position: Qt.vector3d(-0.0097506, -0.0187592, -0.00150116)
                                                                                    Node {
                                                                                        id: joint_358
                                                                                        objectName: "joint_358"
                                                                                        position: Qt.vector3d(-0.0102977, -0.0187641, -0.00122441)
                                                                                        Node {
                                                                                            id: joint_374
                                                                                            objectName: "joint_374"
                                                                                            position: Qt.vector3d(-0.0106274, -0.0187667, -0.00111082)
                                                                                            Node {
                                                                                                id: joint_390
                                                                                                objectName: "joint_390"
                                                                                                position: Qt.vector3d(-0.0106634, -0.0187672, -0.00119858)
                                                                                                Node {
                                                                                                    id: joint_406
                                                                                                    objectName: "joint_406"
                                                                                                    position: Qt.vector3d(-0.0103295, -0.0187661, -0.00152591)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_167
                                        objectName: "joint_167"
                                        position: Qt.vector3d(-0.150301, 0.0793517, -0.0182926)
                                        Node {
                                            id: joint_183
                                            objectName: "joint_183"
                                            position: Qt.vector3d(-0.00983393, -0.0184073, 2.14204e-08)
                                            Node {
                                                id: joint_199
                                                objectName: "joint_199"
                                                position: Qt.vector3d(-0.00824302, -0.0184074, 7.45058e-09)
                                                Node {
                                                    id: joint_215
                                                    objectName: "joint_215"
                                                    position: Qt.vector3d(-0.00724154, -0.0184073, -1.33046e-09)
                                                    Node {
                                                        id: joint_231
                                                        objectName: "joint_231"
                                                        position: Qt.vector3d(-0.00674716, -0.0184074, -6.18664e-09)
                                                        Node {
                                                            id: joint_247
                                                            objectName: "joint_247"
                                                            position: Qt.vector3d(-0.00667727, -0.0184073, -7.7832e-09)
                                                            Node {
                                                                id: joint_263
                                                                objectName: "joint_263"
                                                                position: Qt.vector3d(-0.00694946, -0.0184073, -6.9184e-09)
                                                                Node {
                                                                    id: joint_279
                                                                    objectName: "joint_279"
                                                                    position: Qt.vector3d(-0.00748118, -0.0184074, -4.39052e-09)
                                                                    Node {
                                                                        id: joint_295
                                                                        objectName: "joint_295"
                                                                        position: Qt.vector3d(-0.00819002, -0.0184073, -1.06437e-09)
                                                                        Node {
                                                                            id: joint_311
                                                                            objectName: "joint_311"
                                                                            position: Qt.vector3d(-0.0089934, -0.0184074, 1.99569e-09)
                                                                            Node {
                                                                                id: joint_327
                                                                                objectName: "joint_327"
                                                                                position: Qt.vector3d(-0.00980888, -0.0184074, 4.39052e-09)
                                                                                Node {
                                                                                    id: joint_343
                                                                                    objectName: "joint_343"
                                                                                    position: Qt.vector3d(-0.010554, -0.0184071, 4.9227e-09)
                                                                                    Node {
                                                                                        id: joint_359
                                                                                        objectName: "joint_359"
                                                                                        position: Qt.vector3d(-0.0111462, -0.0184074, 2.72744e-09)
                                                                                        Node {
                                                                                            id: joint_375
                                                                                            objectName: "joint_375"
                                                                                            position: Qt.vector3d(-0.011503, -0.0184073, -2.52788e-09)
                                                                                            Node {
                                                                                                id: joint_391
                                                                                                objectName: "joint_391"
                                                                                                position: Qt.vector3d(-0.011542, -0.0184074, -1.24398e-08)
                                                                                                Node {
                                                                                                    id: joint_407
                                                                                                    objectName: "joint_407"
                                                                                                    position: Qt.vector3d(-0.0111806, -0.0184073, -2.70084e-08)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_168
                                        objectName: "joint_168"
                                        position: Qt.vector3d(-0.13886, 0.0760148, 0.0385552)
                                        Node {
                                            id: joint_184
                                            objectName: "joint_184"
                                            position: Qt.vector3d(-0.00908538, -0.018018, -8.8415e-05)
                                            Node {
                                                id: joint_200
                                                objectName: "joint_200"
                                                position: Qt.vector3d(-0.00761553, -0.0180618, -2.72947e-05)
                                                Node {
                                                    id: joint_216
                                                    objectName: "joint_216"
                                                    position: Qt.vector3d(-0.00669033, -0.0181002, 2.2488e-05)
                                                    Node {
                                                        id: joint_232
                                                        objectName: "joint_232"
                                                        position: Qt.vector3d(-0.00623354, -0.0181337, 6.28276e-05)
                                                        Node {
                                                            id: joint_248
                                                            objectName: "joint_248"
                                                            position: Qt.vector3d(-0.00616898, -0.0181625, 9.56995e-05)
                                                            Node {
                                                                id: joint_264
                                                                objectName: "joint_264"
                                                                position: Qt.vector3d(-0.00642048, -0.0181874, 0.00012305)
                                                                Node {
                                                                    id: joint_280
                                                                    objectName: "joint_280"
                                                                    position: Qt.vector3d(-0.00691172, -0.0182076, 0.000146823)
                                                                    Node {
                                                                        id: joint_296
                                                                        objectName: "joint_296"
                                                                        position: Qt.vector3d(-0.00756659, -0.0182244, 0.000168941)
                                                                        Node {
                                                                            id: joint_312
                                                                            objectName: "joint_312"
                                                                            position: Qt.vector3d(-0.00830884, -0.0182379, 0.000191382)
                                                                            Node {
                                                                                id: joint_328
                                                                                objectName: "joint_328"
                                                                                position: Qt.vector3d(-0.00906224, -0.018248, 0.000216071)
                                                                                Node {
                                                                                    id: joint_344
                                                                                    objectName: "joint_344"
                                                                                    position: Qt.vector3d(-0.0097506, -0.0182555, 0.000244967)
                                                                                    Node {
                                                                                        id: joint_360
                                                                                        objectName: "joint_360"
                                                                                        position: Qt.vector3d(-0.0102977, -0.0182603, 0.000280001)
                                                                                        Node {
                                                                                            id: joint_376
                                                                                            objectName: "joint_376"
                                                                                            position: Qt.vector3d(-0.0106274, -0.0182629, 0.000323134)
                                                                                            Node {
                                                                                                id: joint_392
                                                                                                objectName: "joint_392"
                                                                                                position: Qt.vector3d(-0.0106634, -0.0182634, 0.000376301)
                                                                                                Node {
                                                                                                    id: joint_408
                                                                                                    objectName: "joint_408"
                                                                                                    position: Qt.vector3d(-0.0103295, -0.0182623, 0.000441453)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_169
                                        objectName: "joint_169"
                                        position: Qt.vector3d(-0.106279, 0.0764261, 0.0870576)
                                        Node {
                                            id: joint_185
                                            objectName: "joint_185"
                                            position: Qt.vector3d(-0.00695365, -0.0180661, -0.000229972)
                                            Node {
                                                id: joint_201
                                                objectName: "joint_201"
                                                position: Qt.vector3d(-0.00582868, -0.0181043, -0.000103882)
                                                Node {
                                                    id: joint_217
                                                    objectName: "joint_217"
                                                    position: Qt.vector3d(-0.00512056, -0.0181378, -9.70704e-07)
                                                    Node {
                                                        id: joint_233
                                                        objectName: "joint_233"
                                                        position: Qt.vector3d(-0.00477095, -0.0181675, 8.26035e-05)
                                                        Node {
                                                            id: joint_249
                                                            objectName: "joint_249"
                                                            position: Qt.vector3d(-0.00472153, -0.0181928, 0.000150612)
                                                            Node {
                                                                id: joint_265
                                                                objectName: "joint_265"
                                                                position: Qt.vector3d(-0.00491402, -0.0182142, 0.000206939)
                                                                Node {
                                                                    id: joint_281
                                                                    objectName: "joint_281"
                                                                    position: Qt.vector3d(-0.00529001, -0.0182323, 0.000255312)
                                                                    Node {
                                                                        id: joint_297
                                                                        objectName: "joint_297"
                                                                        position: Qt.vector3d(-0.0057912, -0.0182471, 0.00029959)
                                                                        Node {
                                                                            id: joint_313
                                                                            objectName: "joint_313"
                                                                            position: Qt.vector3d(-0.0063593, -0.0182588, 0.000343604)
                                                                            Node {
                                                                                id: joint_329
                                                                                objectName: "joint_329"
                                                                                position: Qt.vector3d(-0.00693594, -0.0182676, 0.000391109)
                                                                                Node {
                                                                                    id: joint_345
                                                                                    objectName: "joint_345"
                                                                                    position: Qt.vector3d(-0.00746279, -0.0182742, 0.000445979)
                                                                                    Node {
                                                                                        id: joint_361
                                                                                        objectName: "joint_361"
                                                                                        position: Qt.vector3d(-0.00788156, -0.0182784, 0.00051197)
                                                                                        Node {
                                                                                            id: joint_377
                                                                                            objectName: "joint_377"
                                                                                            position: Qt.vector3d(-0.00813387, -0.0182807, 0.000592964)
                                                                                            Node {
                                                                                                id: joint_393
                                                                                                objectName: "joint_393"
                                                                                                position: Qt.vector3d(-0.00816143, -0.0182813, 0.0006927)
                                                                                                Node {
                                                                                                    id: joint_409
                                                                                                    objectName: "joint_409"
                                                                                                    position: Qt.vector3d(-0.00790586, -0.0182802, 0.000815059)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_170
                                        objectName: "joint_170"
                                        position: Qt.vector3d(-0.0575177, 0.0783582, 0.119624)
                                        Node {
                                            id: joint_186
                                            objectName: "joint_186"
                                            position: Qt.vector3d(-0.00376329, -0.0182913, -0.000358624)
                                            Node {
                                                id: joint_202
                                                objectName: "joint_202"
                                                position: Qt.vector3d(-0.00315446, -0.0183043, -0.000182407)
                                                Node {
                                                    id: joint_218
                                                    objectName: "joint_218"
                                                    position: Qt.vector3d(-0.00277122, -0.018316, -3.83854e-05)
                                                    Node {
                                                        id: joint_234
                                                        objectName: "joint_234"
                                                        position: Qt.vector3d(-0.00258202, -0.0183261, 7.86866e-05)
                                                        Node {
                                                            id: joint_250
                                                            objectName: "joint_250"
                                                            position: Qt.vector3d(-0.00255528, -0.0183344, 0.000173918)
                                                            Node {
                                                                id: joint_266
                                                                objectName: "joint_266"
                                                                position: Qt.vector3d(-0.00265944, -0.0183417, 0.000252519)
                                                                Node {
                                                                    id: joint_282
                                                                    objectName: "joint_282"
                                                                    position: Qt.vector3d(-0.00286293, -0.018348, 0.000319626)
                                                                    Node {
                                                                        id: joint_298
                                                                        objectName: "joint_298"
                                                                        position: Qt.vector3d(-0.00313418, -0.0183529, 0.00038049)
                                                                        Node {
                                                                            id: joint_314
                                                                            objectName: "joint_314"
                                                                            position: Qt.vector3d(-0.00344162, -0.0183569, 0.000440155)
                                                                            Node {
                                                                                id: joint_330
                                                                                objectName: "joint_330"
                                                                                position: Qt.vector3d(-0.0037537, -0.0183599, 0.000503923)
                                                                                Node {
                                                                                    id: joint_346
                                                                                    objectName: "joint_346"
                                                                                    position: Qt.vector3d(-0.00403884, -0.0183622, 0.000576879)
                                                                                    Node {
                                                                                        id: joint_362
                                                                                        objectName: "joint_362"
                                                                                        position: Qt.vector3d(-0.00426546, -0.0183633, 0.000664226)
                                                                                        Node {
                                                                                            id: joint_378
                                                                                            objectName: "joint_378"
                                                                                            position: Qt.vector3d(-0.00440202, -0.0183644, 0.000771139)
                                                                                            Node {
                                                                                                id: joint_394
                                                                                                objectName: "joint_394"
                                                                                                position: Qt.vector3d(-0.00441693, -0.0183646, 0.00090278)
                                                                                                Node {
                                                                                                    id: joint_410
                                                                                                    objectName: "joint_410"
                                                                                                    position: Qt.vector3d(-0.00427863, -0.0183641, 0.00106433)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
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
                id: joint_007
                objectName: "joint_007"
                position: Qt.vector3d(0.183284, -0.00356805, 0.0158921)
                Node {
                    id: joint_008
                    objectName: "joint_008"
                    position: Qt.vector3d(0, 0.19707, 0)
                    Node {
                        id: joint_009
                        objectName: "joint_009"
                        position: Qt.vector3d(-0.012423, -0.19727, 0.126501)
                    }
                }
            }
            Node {
                id: joint_010
                objectName: "joint_010"
                position: Qt.vector3d(-0.183286, -0.00356805, 0.0159088)
                Node {
                    id: joint_011
                    objectName: "joint_011"
                    position: Qt.vector3d(0, 0.197069, 0)
                    Node {
                        id: joint_012
                        objectName: "joint_012"
                        position: Qt.vector3d(0.0124234, -0.197269, 0.126503)
                    }
                }
            }
            Node {
                id: joint_941
                objectName: "joint_941"
                position: Qt.vector3d(-9.87197e-07, -0.00356805, 0)
            }
        }
        Model {
            id: part_0
            objectName: "part_0"
            source: "meshes/part_0_mesh.mesh"
            skin: skin1193
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget1007,
                happy_eyes_morphtarget1008,
                focus_eyes_morphtarget1009,
                talk_open_morphtarget1010,
                smile_morphtarget1011,
                talk_wide_morphtarget,
                talk_round_morphtarget
            ]
        }
        Model {
            id: part_1
            objectName: "part_1"
            source: "meshes/part_1_mesh.mesh"
            skin: skin1193
            materials: [
                part_1_material
            ]
            morphTargets: [
                morphTarget,
                morphTarget1019,
                morphTarget1020,
                morphTarget1021,
                morphTarget1022,
                morphTarget1023,
                morphTarget1024
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin1193
            materials: [
                part_2_material
            ]
            morphTargets: [
                morphTarget1029,
                morphTarget1030,
                morphTarget1031,
                morphTarget1032,
                morphTarget1033,
                morphTarget1034,
                morphTarget1035
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin1193
            materials: [
                part_3_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget,
                smile_morphtarget,
                talk_wide_morphtarget1045,
                talk_round_morphtarget1046
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin1193
            materials: [
                part_4_material
            ]
            morphTargets: [
                blink_morphtarget1051,
                happy_eyes_morphtarget1052,
                focus_eyes_morphtarget1053,
                talk_open_morphtarget1054,
                smile_morphtarget1055,
                talk_wide_morphtarget1056,
                talk_round_morphtarget1057
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin1193
            materials: [
                part_5_material
            ]
            morphTargets: [
                blink_morphtarget1062,
                happy_eyes_morphtarget1063,
                focus_eyes_morphtarget1064,
                talk_open_morphtarget1065,
                smile_morphtarget1066,
                talk_wide_morphtarget1067,
                talk_round_morphtarget1068
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin1193
            materials: [
                part_6_material
            ]
        }
        Model {
            id: blend_7
            objectName: "blend_7"
            source: "meshes/blend_7_mesh.mesh"
            skin: skin1193
            materials: [
                blend_7_material
            ]
        }
        Model {
            id: blend_8
            objectName: "blend_8"
            source: "meshes/blend_8_mesh.mesh"
            skin: skin1193
            materials: [
                blend_8_material
            ]
            morphTargets: [
                blink_morphtarget1081,
                happy_eyes_morphtarget1082,
                focus_eyes_morphtarget1083,
                talk_open_morphtarget1084,
                smile_morphtarget1085,
                talk_wide_morphtarget1086,
                talk_round_morphtarget1087
            ]
        }
        Model {
            id: cutout_9
            objectName: "cutout_9"
            source: "meshes/cutout_9_mesh.mesh"
            skin: skin1193
            materials: [
                cutout_9_material
            ]
            morphTargets: [
                blink_morphtarget1092,
                happy_eyes_morphtarget1093,
                focus_eyes_morphtarget1094,
                talk_open_morphtarget1095,
                smile_morphtarget1096,
                talk_wide_morphtarget1097,
                talk_round_morphtarget1098
            ]
        }
        Model {
            id: cutout_10
            objectName: "cutout_10"
            source: "meshes/cutout_10_mesh.mesh"
            skin: skin1193
            materials: [
                cutout_10_material
            ]
            morphTargets: [
                blink_morphtarget1103,
                happy_eyes_morphtarget1104,
                focus_eyes_morphtarget1105,
                talk_open_morphtarget1106,
                smile_morphtarget1107,
                talk_wide_morphtarget1108,
                talk_round_morphtarget1109
            ]
        }
        Model {
            id: cutout_11
            objectName: "cutout_11"
            source: "meshes/cutout_11_mesh.mesh"
            skin: skin1193
            materials: [
                cutout_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin1193
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin1193
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin1193
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin1193
            materials: [
                part_15_material
            ]
        }
        Model {
            id: blend_16
            objectName: "blend_16"
            source: "meshes/blend_16_mesh.mesh"
            skin: skin1193
            materials: [
                blend_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin1193
            materials: [
                part_17_material
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin1193
            materials: [
                part_18_material
            ]
        }
        Model {
            id: part_19
            objectName: "part_19"
            source: "meshes/part_19_mesh.mesh"
            skin: skin1193
            materials: [
                part_19_material
            ]
        }
        Model {
            id: part_20
            objectName: "part_20"
            source: "meshes/part_20_mesh.mesh"
            skin: skin1193
            materials: [
                part_20_material
            ]
        }
        Model {
            id: part_21
            objectName: "part_21"
            source: "meshes/part_21_mesh.mesh"
            skin: skin1193
            materials: [
                part_21_material
            ]
        }
        Model {
            id: part_22
            objectName: "part_22"
            source: "meshes/part_22_mesh.mesh"
            skin: skin1193
            materials: [
                part_22_material
            ]
        }
        Model {
            id: part_23
            objectName: "part_23"
            source: "meshes/part_23_mesh.mesh"
            skin: skin1193
            materials: [
                part_23_material
            ]
        }
        Model {
            id: part_24
            objectName: "part_24"
            source: "meshes/part_24_mesh.mesh"
            skin: skin1193
            materials: [
                part_24_material
            ]
        }
        Model {
            id: part_25
            objectName: "part_25"
            source: "meshes/part_25_mesh.mesh"
            skin: skin1193
            materials: [
                part_25_material
            ]
        }
        Model {
            id: part_26
            objectName: "part_26"
            source: "meshes/part_26_mesh.mesh"
            skin: skin1193
            materials: [
                part_26_material
            ]
        }
        Model {
            id: part_27
            objectName: "part_27"
            source: "meshes/part_27_mesh.mesh"
            skin: skin1193
            materials: [
                part_27_material
            ]
        }
        Model {
            id: blend_28
            objectName: "blend_28"
            source: "meshes/blend_28_mesh.mesh"
            skin: skin1193
            materials: [
                blend_28_material
            ]
        }
        Model {
            id: part_29
            objectName: "part_29"
            source: "meshes/part_29_mesh.mesh"
            skin: skin1193
            materials: [
                part_29_material
            ]
        }
    }

    // Animations:
}
