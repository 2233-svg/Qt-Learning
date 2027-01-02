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

    readonly property var rigHairChains: [[joint_562, joint_568], [joint_697, joint_712], [joint_756, joint_771]]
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
    property real avatarCenter: 1.653956
    property real avatarHeight: 3.777060
    property real avatarWidth: 2.326797

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData840: "maps/textureData840.png"
    property url textureData854: "maps/textureData854.png"
    property url textureData986: "maps/textureData986.png"
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData854
    }
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData840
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
        source: node.textureData986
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
        id: part_3_material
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
        id: part_5_material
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
        id: part_7_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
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
        id: part_9_material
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
    PrincipledMaterial {
        id: cutout_13_material
        objectName: "cutout_13"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    PrincipledMaterial {
        id: cutout_14_material
        objectName: "cutout_14"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget886
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget887
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget888
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget889
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget890
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget891
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget892
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget893
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_15_material
        objectName: "cutout_15"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget898
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget899
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget900
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget901
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget902
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget903
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget904
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget905
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_16_material
        objectName: "part_16"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: blend_17_material
        objectName: "blend_17"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_18_material
        objectName: "blend_18"
        baseColor: "#66ffffff"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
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
        id: blink_morphtarget922
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget923
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget924
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget925
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget926
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget927
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget928
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget929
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
        id: blink_morphtarget934
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget935
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget936
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget937
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget938
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget939
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget940
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget941
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_21_material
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
        id: blink_morphtarget946
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget947
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget948
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget949
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget950
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget951
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget952
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget953
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_22_material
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
        id: blink_morphtarget958
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget959
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget960
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget961
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget962
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget963
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget964
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget965
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_23_material
        objectName: "cutout_23"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget970
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget971
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget972
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget973
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget974
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget975
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget976
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget977
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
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
    PrincipledMaterial {
        id: blend_27_material
        objectName: "blend_27"
        baseColor: "#66ffffff"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    Skin {
        id: skin995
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
            joint_833
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.56598, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.59455, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, 0, 0, 0, 1, 0.0324222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193606, 0, 1, 0, 0.0312237, 0, 0, 1, -0.201814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, 0, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193606, 0, 1, 0, 0.0312237, 0, 0, 1, -0.201814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.84069, 0, 0, 1, 0.0381189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.90594, 0, 0, 1, -0.000902946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.90594, 0, 0, 1, -0.000902946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -2.07967, 0, 0, 1, -0.0219527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -2.25748, 0, 0, 1, -0.036822, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -2.60791, 0, 0, 1, 0.0858629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -2.72753, 0, 0, 1, 0.0794892, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -3.23416, 0, 0, 1, -0.0219345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0480722, 0, 1, 0, -2.85901, 0, 0, 1, 0.0169319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.060888, 0, 1, 0, -2.86194, 0, 0, 1, -0.0511535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0480721, 0, 1, 0, -2.85901, 0, 0, 1, 0.0169319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.060888, 0, 1, 0, -2.86194, 0, 0, 1, -0.0511535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0319851, 0, 1, 0, -2.55656, 0, 0, 1, 0.0870464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0319851, 0, 1, 0, -2.55656, 0, 0, 1, 0.0870464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173717, 0, 1, 0, -2.51617, 0, 0, 1, 0.0944211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0477006, 0, 1, 0, -2.69511, 0, 0, 1, 0.0858785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173717, 0, 1, 0, -2.51617, 0, 0, 1, 0.0944211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.384945, 0, 1, 0, -2.35179, 0, 0, 1, 0.0939064, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.286372, 0, 1, 0, -2.4285, 0, 0, 1, 0.0941466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.356781, 0, 1, 0, -2.37371, 0, 0, 1, 0.093975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.427191, 0, 1, 0, -2.31892, 0, 0, 1, 0.0938034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.525763, 0, 1, 0, -2.24221, 0, 0, 1, 0.0935632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.720749, 0, 1, 0, -2.09074, 0, 0, 1, 0.0766998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.629756, 0, 1, 0, -2.16143, 0, 0, 1, 0.0845693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.694751, 0, 1, 0, -2.11093, 0, 0, 1, 0.0789482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.759746, 0, 1, 0, -2.06044, 0, 0, 1, 0.0733271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.525764, 0, 1, 0, -2.24221, 0, 0, 1, 0.0935632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.850739, 0, 1, 0, -1.98976, 0, 0, 1, 0.0654575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.850739, 0, 1, 0, -1.98976, 0, 0, 1, 0.0654576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.934553, 0, 1, 0, -1.93702, 0, 0, 1, 0.0568937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138079, 0, 1, 0, -2.47991, 0, 0, 1, -0.0807961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.0944206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119764, 0, 1, 0, -2.58878, 0, 0, 1, 0.0877812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195879, 0, 1, 0, -1.0253, 0, 0, 1, 0.00471786, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193606, 0, 1, 0, 0.0312237, 0, 0, 1, -0.201814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.0200674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178183, 0, 1, 0, -1.39586, 0, 0, 1, 0.0120861, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195879, 0, 1, 0, -1.0253, 0, 0, 1, 0.00471786, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236779, 0, 1, 0, -0.8008, 0, 0, 1, 0.0455803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195879, 0, 1, 0, -1.0253, 0, 0, 1, 0.00471786, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212893, 0, 1, 0, 0.0169483, 0, 0, 1, -0.110116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0319854, 0, 1, 0, -2.55656, 0, 0, 1, 0.0870463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0319854, 0, 1, 0, -2.55656, 0, 0, 1, 0.0870463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.094421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0477005, 0, 1, 0, -2.69511, 0, 0, 1, 0.0858785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.094421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.384945, 0, 1, 0, -2.35179, 0, 0, 1, 0.0939063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.286372, 0, 1, 0, -2.4285, 0, 0, 1, 0.0941465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.356782, 0, 1, 0, -2.37371, 0, 0, 1, 0.0939749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427191, 0, 1, 0, -2.31892, 0, 0, 1, 0.0938033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.525764, 0, 1, 0, -2.24221, 0, 0, 1, 0.0935631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.720749, 0, 1, 0, -2.09074, 0, 0, 1, 0.0766996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.629756, 0, 1, 0, -2.16143, 0, 0, 1, 0.0845692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.694751, 0, 1, 0, -2.11093, 0, 0, 1, 0.0789481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.759746, 0, 1, 0, -2.06044, 0, 0, 1, 0.0733269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.525764, 0, 1, 0, -2.24221, 0, 0, 1, 0.0935631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.85074, 0, 1, 0, -1.98976, 0, 0, 1, 0.0654573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.85074, 0, 1, 0, -1.98976, 0, 0, 1, 0.0654571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.934553, 0, 1, 0, -1.93702, 0, 0, 1, 0.0568935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138079, 0, 1, 0, -2.47991, 0, 0, 1, -0.080796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173718, 0, 1, 0, -2.51617, 0, 0, 1, 0.0944211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119764, 0, 1, 0, -2.58878, 0, 0, 1, 0.0877816, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.020067, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.020067, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195879, 0, 1, 0, -1.0253, 0, 0, 1, 0.0047173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193606, 0, 1, 0, 0.0312237, 0, 0, 1, -0.201814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.79719, 0, 0, 1, 0.020067, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178183, 0, 1, 0, -1.39586, 0, 0, 1, 0.0120861, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195879, 0, 1, 0, -1.0253, 0, 0, 1, 0.0047173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236779, 0, 1, 0, -0.800799, 0, 0, 1, 0.0455795, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195879, 0, 1, 0, -1.0253, 0, 0, 1, 0.0047173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230974, 0, 1, 0, -0.272619, 0, 0, 1, 0.0324212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212892, 0, 1, 0, 0.0169483, 0, 0, 1, -0.110117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0871988, 0, 1, 0, -2.39814, 0, 0, 1, -0.0519775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0871986, 0, 1, 0, -2.39814, 0, 0, 1, -0.0519775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.088842, 0, 1, 0, -2.39748, 0, 0, 1, -0.0584606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115781, 0, 1, 0, -2.38669, 0, 0, 1, -0.164674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120406, 0, 1, 0, -2.46884, 0, 0, 1, -0.171852, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203847, 0, 1, 0, -2.36571, 0, 0, 1, -0.140208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.088843, 0, 1, 0, -2.39748, 0, 0, 1, -0.0584602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115773, 0, 1, 0, -2.38668, 0, 0, 1, -0.164674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120406, 0, 1, 0, -2.46884, 0, 0, 1, -0.171852, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203855, 0, 1, 0, -2.36571, 0, 0, 1, -0.140209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.861851, 0, 1, 0, -1.97231, 0, 0, 1, 0.0395474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.892982, 0, 1, 0, -1.92474, 0, 0, 1, -0.00707878, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.919133, 0, 1, 0, -1.89769, 0, 0, 1, -0.0200549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.960127, 0, 1, 0, -1.91833, 0, 0, 1, 0.0247269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00429, 0, 1, 0, -1.8852, 0, 0, 1, 0.0229761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.0336, 0, 1, 0, -1.86196, 0, 0, 1, 0.0205895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.964001, 0, 1, 0, -1.91849, 0, 0, 1, 0.0538848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00694, 0, 1, 0, -1.88623, 0, 0, 1, 0.0531409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.04264, 0, 1, 0, -1.85861, 0, 0, 1, 0.0531445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.954317, 0, 1, 0, -1.91596, 0, 0, 1, 0.0847748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.994535, 0, 1, 0, -1.8812, 0, 0, 1, 0.0848698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.02701, 0, 1, 0, -1.85524, 0, 0, 1, 0.0834385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.934797, 0, 1, 0, -1.91341, 0, 0, 1, 0.108669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.970959, 0, 1, 0, -1.88155, 0, 0, 1, 0.10947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.991968, 0, 1, 0, -1.8645, 0, 0, 1, 0.108867, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.861851, 0, 1, 0, -1.97231, 0, 0, 1, 0.0395473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.892982, 0, 1, 0, -1.92474, 0, 0, 1, -0.00707893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.919133, 0, 1, 0, -1.89769, 0, 0, 1, -0.020055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.960127, 0, 1, 0, -1.91833, 0, 0, 1, 0.0247267, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00429, 0, 1, 0, -1.8852, 0, 0, 1, 0.022976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.0336, 0, 1, 0, -1.86196, 0, 0, 1, 0.0205893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.964001, 0, 1, 0, -1.91849, 0, 0, 1, 0.0538846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00694, 0, 1, 0, -1.88623, 0, 0, 1, 0.0531407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.04264, 0, 1, 0, -1.85861, 0, 0, 1, 0.0531443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.954317, 0, 1, 0, -1.91596, 0, 0, 1, 0.0847746, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.994536, 0, 1, 0, -1.8812, 0, 0, 1, 0.0848696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.02701, 0, 1, 0, -1.85524, 0, 0, 1, 0.0834383, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.934797, 0, 1, 0, -1.91341, 0, 0, 1, 0.108669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.970959, 0, 1, 0, -1.88155, 0, 0, 1, 0.109469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.991968, 0, 1, 0, -1.8645, 0, 0, 1, 0.108867, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0175689, 0, 1, 0, -2.75686, 0, 0, 1, -0.0684639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.39286e-06, 0, 1, 0, -2.75758, 0, 0, 1, -0.0758296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0175689, 0, 1, 0, -2.75686, 0, 0, 1, -0.0684639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159605, 0, 1, 0, -1.85627, 0, 0, 1, 0.173954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167959, 0, 1, 0, -1.72598, 0, 0, 1, 0.18714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159601, 0, 1, 0, -1.85627, 0, 0, 1, 0.173954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167962, 0, 1, 0, -1.72598, 0, 0, 1, 0.18714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19558, 0, 1, 0, -1.31584, 0, 0, 1, 0.0107523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195573, 0, 1, 0, -1.31584, 0, 0, 1, 0.0107512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0871988, 0, 1, 0, -2.48831, 0, 0, 1, -0.0519775, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0871986, 0, 1, 0, -2.48831, 0, 0, 1, -0.0519775, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -0.0540512, 0, 1, 0, -2.54151, 0, 0, 1, -0.0621748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0540512, 0, 1, 0, -2.54151, 0, 0, 1, -0.0621748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.241286, 0, 1, 0, -2.59278, 0, 0, 1, 0.0667373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.114073, 0, 1, 0, -2.57403, 0, 0, 1, 0.191139, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241287, 0, 1, 0, -2.59278, 0, 0, 1, 0.0667386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.114073, 0, 1, 0, -2.57403, 0, 0, 1, 0.191138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.233386, 0, 1, 0, -1.71882, 0, 0, 1, -0.102346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140613, 0, 1, 0, -1.80679, 0, 0, 1, -0.100168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0654419, 0, 1, 0, -1.61661, 0, 0, 1, -0.0898176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243715, 0, 1, 0, -1.62577, 0, 0, 1, -0.120014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164377, 0, 1, 0, -1.45759, 0, 0, 1, -0.121551, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10664, 0, 1, 0, -2.7864, 0, 0, 1, 0.0485893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10664, 0, 1, 0, -2.7864, 0, 0, 1, 0.0485893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0540512, 0, 1, 0, -2.54151, 0, 0, 1, -0.0621748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0540512, 0, 1, 0, -2.54151, 0, 0, 1, -0.0621748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.241286, 0, 1, 0, -2.59278, 0, 0, 1, 0.0667373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.114073, 0, 1, 0, -2.57403, 0, 0, 1, 0.191139, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241287, 0, 1, 0, -2.59278, 0, 0, 1, 0.0667386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.114073, 0, 1, 0, -2.57403, 0, 0, 1, 0.191138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.233386, 0, 1, 0, -1.71882, 0, 0, 1, -0.102346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140613, 0, 1, 0, -1.80679, 0, 0, 1, -0.100168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0654419, 0, 1, 0, -1.61661, 0, 0, 1, -0.0898176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243715, 0, 1, 0, -1.62577, 0, 0, 1, -0.120014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164377, 0, 1, 0, -1.45759, 0, 0, 1, -0.121551, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10664, 0, 1, 0, -2.7864, 0, 0, 1, 0.0485893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10664, 0, 1, 0, -2.7864, 0, 0, 1, 0.0485893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103037, 0, 1, 0, -2.55919, 0, 0, 1, -0.0554917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103037, 0, 1, 0, -2.5592, 0, 0, 1, -0.0554917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181429, 0, 1, 0, -2.56995, 0, 0, 1, -0.00205342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.235291, 0, 1, 0, -2.47927, 0, 0, 1, -0.0609866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181429, 0, 1, 0, -2.56995, 0, 0, 1, -0.00205302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235291, 0, 1, 0, -2.47927, 0, 0, 1, -0.0609856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103037, 0, 1, 0, -2.55919, 0, 0, 1, -0.0554917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103037, 0, 1, 0, -2.5592, 0, 0, 1, -0.0554917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181429, 0, 1, 0, -2.56995, 0, 0, 1, -0.00205342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.235291, 0, 1, 0, -2.47927, 0, 0, 1, -0.0609866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181429, 0, 1, 0, -2.56995, 0, 0, 1, -0.00205302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235291, 0, 1, 0, -2.47927, 0, 0, 1, -0.0609856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264121, 0, 1, 0, -2.41436, 0, 0, 1, -0.0916583, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.270075, 0, 1, 0, -2.36927, 0, 0, 1, -0.0976079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.272683, 0, 1, 0, -2.32347, 0, 0, 1, -0.0981296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.275291, 0, 1, 0, -2.27767, 0, 0, 1, -0.0986513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.277899, 0, 1, 0, -2.23187, 0, 0, 1, -0.099173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280507, 0, 1, 0, -2.18606, 0, 0, 1, -0.0996947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.283114, 0, 1, 0, -2.14026, 0, 0, 1, -0.100216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.285722, 0, 1, 0, -2.09446, 0, 0, 1, -0.100738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.28833, 0, 1, 0, -2.04866, 0, 0, 1, -0.10126, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290938, 0, 1, 0, -2.00285, 0, 0, 1, -0.101781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.293546, 0, 1, 0, -1.95705, 0, 0, 1, -0.102303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.296154, 0, 1, 0, -1.91125, 0, 0, 1, -0.102825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.298762, 0, 1, 0, -1.86545, 0, 0, 1, -0.103346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.30137, 0, 1, 0, -1.81964, 0, 0, 1, -0.103868, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303978, 0, 1, 0, -1.77384, 0, 0, 1, -0.10439, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306586, 0, 1, 0, -1.72804, 0, 0, 1, -0.104911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.309194, 0, 1, 0, -1.68224, 0, 0, 1, -0.105433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264121, 0, 1, 0, -2.41436, 0, 0, 1, -0.0916573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.270075, 0, 1, 0, -2.36927, 0, 0, 1, -0.0976068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.272683, 0, 1, 0, -2.32347, 0, 0, 1, -0.0981285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.275291, 0, 1, 0, -2.27767, 0, 0, 1, -0.0986502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.277899, 0, 1, 0, -2.23186, 0, 0, 1, -0.0991719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280507, 0, 1, 0, -2.18606, 0, 0, 1, -0.0996936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.283114, 0, 1, 0, -2.14026, 0, 0, 1, -0.100215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.285722, 0, 1, 0, -2.09446, 0, 0, 1, -0.100737, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.28833, 0, 1, 0, -2.04866, 0, 0, 1, -0.101258, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.290938, 0, 1, 0, -2.00285, 0, 0, 1, -0.10178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.293546, 0, 1, 0, -1.95705, 0, 0, 1, -0.102302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.296154, 0, 1, 0, -1.91125, 0, 0, 1, -0.102823, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.298762, 0, 1, 0, -1.86545, 0, 0, 1, -0.103345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301369, 0, 1, 0, -1.81964, 0, 0, 1, -0.103866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.303977, 0, 1, 0, -1.77384, 0, 0, 1, -0.104388, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306585, 0, 1, 0, -1.72804, 0, 0, 1, -0.10491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.309193, 0, 1, 0, -1.68224, 0, 0, 1, -0.105431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.58882, 0, 0, 1, 0.194466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.50329, 0, 0, 1, 0.211715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.272774, 0, 1, 0, -2.57911, 0, 0, 1, 0.0597053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.307132, 0, 1, 0, -2.49987, 0, 0, 1, 0.0792307, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.34149, 0, 1, 0, -2.42062, 0, 0, 1, 0.0987561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.37172, 0, 1, 0, -2.33941, 0, 0, 1, 0.116742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.40052, 0, 1, 0, -2.25752, 0, 0, 1, 0.134195, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.428433, 0, 1, 0, -2.17564, 0, 0, 1, 0.153058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.455404, 0, 1, 0, -2.0938, 0, 0, 1, 0.173418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.482376, 0, 1, 0, -2.01195, 0, 0, 1, 0.193778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.509347, 0, 1, 0, -1.9301, 0, 0, 1, 0.214138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.535787, 0, 1, 0, -1.84802, 0, 0, 1, 0.234239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.561724, 0, 1, 0, -1.76572, 0, 0, 1, 0.254094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.587661, 0, 1, 0, -1.68342, 0, 0, 1, 0.273949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.613598, 0, 1, 0, -1.60111, 0, 0, 1, 0.293804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.639535, 0, 1, 0, -1.51881, 0, 0, 1, 0.313659, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.668878, 0, 1, 0, -1.43658, 0, 0, 1, 0.327635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.699901, 0, 1, 0, -1.35438, 0, 0, 1, 0.338708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.730924, 0, 1, 0, -1.27219, 0, 0, 1, 0.349782, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.761947, 0, 1, 0, -1.19, 0, 0, 1, 0.360855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.79297, 0, 1, 0, -1.1078, 0, 0, 1, 0.371929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.827317, 0, 1, 0, -1.02648, 0, 0, 1, 0.370796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.862625, 0, 1, 0, -0.945409, 0, 0, 1, 0.366135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.897933, 0, 1, 0, -0.864338, 0, 0, 1, 0.361474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.933241, 0, 1, 0, -0.783267, 0, 0, 1, 0.356813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.968549, 0, 1, 0, -0.702196, 0, 0, 1, 0.352152, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00386, 0, 1, 0, -0.621125, 0, 0, 1, 0.347491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.03916, 0, 1, 0, -0.540054, 0, 0, 1, 0.34283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.07447, 0, 1, 0, -0.458983, 0, 0, 1, 0.338169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.10978, 0, 1, 0, -0.377912, 0, 0, 1, 0.333508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.14509, 0, 1, 0, -0.296841, 0, 0, 1, 0.328847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.565988, 0, 1, 0, -1.52287, 0, 0, 1, 0.482799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.605652, 0, 1, 0, -1.42716, 0, 0, 1, 0.508253, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.645317, 0, 1, 0, -1.33144, 0, 0, 1, 0.533708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.684982, 0, 1, 0, -1.23573, 0, 0, 1, 0.559163, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.724646, 0, 1, 0, -1.14001, 0, 0, 1, 0.584618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.760651, 0, 1, 0, -1.03983, 0, 0, 1, 0.591431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.796612, 0, 1, 0, -0.9396, 0, 0, 1, 0.59802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.832573, 0, 1, 0, -0.839369, 0, 0, 1, 0.60461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.868533, 0, 1, 0, -0.739138, 0, 0, 1, 0.611199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.911382, 0, 1, 0, -0.642713, 0, 0, 1, 0.595744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.95436, 0, 1, 0, -0.546358, 0, 0, 1, 0.579879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.997337, 0, 1, 0, -0.450004, 0, 0, 1, 0.564014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.04031, 0, 1, 0, -0.353649, 0, 0, 1, 0.548149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.08329, 0, 1, 0, -0.257295, 0, 0, 1, 0.532284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.12627, 0, 1, 0, -0.160941, 0, 0, 1, 0.516418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.16925, 0, 1, 0, -0.0645864, 0, 0, 1, 0.500553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.21222, 0, 1, 0, 0.0317679, 0, 0, 1, 0.484688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157706, 0, 1, 0, -2.56506, 0, 0, 1, 0.178408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177272, 0, 1, 0, -2.4675, 0, 0, 1, 0.199462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196838, 0, 1, 0, -2.36993, 0, 0, 1, 0.220517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216403, 0, 1, 0, -2.27237, 0, 0, 1, 0.241571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.237153, 0, 1, 0, -2.17625, 0, 0, 1, 0.266401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261844, 0, 1, 0, -2.08495, 0, 0, 1, 0.303796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.286535, 0, 1, 0, -1.99364, 0, 0, 1, 0.34119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.311225, 0, 1, 0, -1.90234, 0, 0, 1, 0.378584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.342252, 0, 1, 0, -1.81728, 0, 0, 1, 0.424261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.375918, 0, 1, 0, -1.73483, 0, 0, 1, 0.473385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.409583, 0, 1, 0, -1.65238, 0, 0, 1, 0.52251, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.443249, 0, 1, 0, -1.56993, 0, 0, 1, 0.571635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.475251, 0, 1, 0, -1.48159, 0, 0, 1, 0.609875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.506686, 0, 1, 0, -1.39123, 0, 0, 1, 0.644404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.538121, 0, 1, 0, -1.30087, 0, 0, 1, 0.678933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.569556, 0, 1, 0, -1.21052, 0, 0, 1, 0.713462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.597339, 0, 1, 0, -1.11656, 0, 0, 1, 0.738592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.621507, 0, 1, 0, -1.01904, 0, 0, 1, 0.754416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.645675, 0, 1, 0, -0.921521, 0, 0, 1, 0.77024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.669843, 0, 1, 0, -0.824001, 0, 0, 1, 0.786064, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.694012, 0, 1, 0, -0.726481, 0, 0, 1, 0.801888, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.71818, 0, 1, 0, -0.628961, 0, 0, 1, 0.817712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.742348, 0, 1, 0, -0.531441, 0, 0, 1, 0.833536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.766516, 0, 1, 0, -0.433921, 0, 0, 1, 0.84936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.790684, 0, 1, 0, -0.336401, 0, 0, 1, 0.865184, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.347866, 0, 1, 0, -1.55881, 0, 0, 1, 0.626027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.368989, 0, 1, 0, -1.45768, 0, 0, 1, 0.676055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.390112, 0, 1, 0, -1.35654, 0, 0, 1, 0.726082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.411234, 0, 1, 0, -1.2554, 0, 0, 1, 0.77611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.432357, 0, 1, 0, -1.15426, 0, 0, 1, 0.826138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.45348, 0, 1, 0, -1.05312, 0, 0, 1, 0.876165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.474602, 0, 1, 0, -0.951984, 0, 0, 1, 0.926193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.495725, 0, 1, 0, -0.850846, 0, 0, 1, 0.976221, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.516848, 0, 1, 0, -0.749708, 0, 0, 1, 1.02625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.272774, 0, 1, 0, -2.57911, 0, 0, 1, 0.0597065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.307132, 0, 1, 0, -2.49987, 0, 0, 1, 0.0792317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.34149, 0, 1, 0, -2.42062, 0, 0, 1, 0.0987569, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.37172, 0, 1, 0, -2.33941, 0, 0, 1, 0.116743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.400521, 0, 1, 0, -2.25752, 0, 0, 1, 0.134196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.428433, 0, 1, 0, -2.17564, 0, 0, 1, 0.153059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.455405, 0, 1, 0, -2.0938, 0, 0, 1, 0.173419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.482376, 0, 1, 0, -2.01195, 0, 0, 1, 0.193779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.509347, 0, 1, 0, -1.9301, 0, 0, 1, 0.214139, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.535787, 0, 1, 0, -1.84802, 0, 0, 1, 0.23424, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.561724, 0, 1, 0, -1.76572, 0, 0, 1, 0.254095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.587661, 0, 1, 0, -1.68342, 0, 0, 1, 0.273951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.613598, 0, 1, 0, -1.60111, 0, 0, 1, 0.293806, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.639535, 0, 1, 0, -1.51881, 0, 0, 1, 0.313661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.668878, 0, 1, 0, -1.43658, 0, 0, 1, 0.327636, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.699901, 0, 1, 0, -1.35438, 0, 0, 1, 0.33871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.730924, 0, 1, 0, -1.27219, 0, 0, 1, 0.349784, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.761947, 0, 1, 0, -1.19, 0, 0, 1, 0.360858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.79297, 0, 1, 0, -1.1078, 0, 0, 1, 0.371931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.827317, 0, 1, 0, -1.02648, 0, 0, 1, 0.370798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.862625, 0, 1, 0, -0.945409, 0, 0, 1, 0.366137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.897933, 0, 1, 0, -0.864338, 0, 0, 1, 0.361476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.933241, 0, 1, 0, -0.783267, 0, 0, 1, 0.356816, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.968549, 0, 1, 0, -0.702196, 0, 0, 1, 0.352155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00386, 0, 1, 0, -0.621125, 0, 0, 1, 0.347494, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.03916, 0, 1, 0, -0.540054, 0, 0, 1, 0.342833, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07447, 0, 1, 0, -0.458983, 0, 0, 1, 0.338172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.10978, 0, 1, 0, -0.377912, 0, 0, 1, 0.333512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14509, 0, 1, 0, -0.296841, 0, 0, 1, 0.328851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.565986, 0, 1, 0, -1.52288, 0, 0, 1, 0.4828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.605651, 0, 1, 0, -1.42716, 0, 0, 1, 0.508255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.645315, 0, 1, 0, -1.33144, 0, 0, 1, 0.53371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.68498, 0, 1, 0, -1.23573, 0, 0, 1, 0.559165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.724644, 0, 1, 0, -1.14001, 0, 0, 1, 0.58462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.760649, 0, 1, 0, -1.03983, 0, 0, 1, 0.591434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.79661, 0, 1, 0, -0.939601, 0, 0, 1, 0.598023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.832571, 0, 1, 0, -0.839369, 0, 0, 1, 0.604613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.868532, 0, 1, 0, -0.739138, 0, 0, 1, 0.611202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.911381, 0, 1, 0, -0.642713, 0, 0, 1, 0.595747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.954358, 0, 1, 0, -0.546359, 0, 0, 1, 0.579882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.997335, 0, 1, 0, -0.450004, 0, 0, 1, 0.564017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.04031, 0, 1, 0, -0.35365, 0, 0, 1, 0.548153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.08329, 0, 1, 0, -0.257296, 0, 0, 1, 0.532288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.12627, 0, 1, 0, -0.160941, 0, 0, 1, 0.516423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.16924, 0, 1, 0, -0.0645868, 0, 0, 1, 0.500558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.21222, 0, 1, 0, 0.0317676, 0, 0, 1, 0.484693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157706, 0, 1, 0, -2.56506, 0, 0, 1, 0.178409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177272, 0, 1, 0, -2.4675, 0, 0, 1, 0.199463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196837, 0, 1, 0, -2.36993, 0, 0, 1, 0.220518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216403, 0, 1, 0, -2.27237, 0, 0, 1, 0.241572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.237152, 0, 1, 0, -2.17625, 0, 0, 1, 0.266402, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261843, 0, 1, 0, -2.08495, 0, 0, 1, 0.303796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.286534, 0, 1, 0, -1.99364, 0, 0, 1, 0.34119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.311224, 0, 1, 0, -1.90234, 0, 0, 1, 0.378585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.342251, 0, 1, 0, -1.81728, 0, 0, 1, 0.424261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.375916, 0, 1, 0, -1.73483, 0, 0, 1, 0.473386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.409581, 0, 1, 0, -1.65238, 0, 0, 1, 0.522511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.443247, 0, 1, 0, -1.56993, 0, 0, 1, 0.571636, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.475248, 0, 1, 0, -1.48159, 0, 0, 1, 0.609876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.506683, 0, 1, 0, -1.39123, 0, 0, 1, 0.644405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.538118, 0, 1, 0, -1.30087, 0, 0, 1, 0.678934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.569553, 0, 1, 0, -1.21052, 0, 0, 1, 0.713463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.597336, 0, 1, 0, -1.11656, 0, 0, 1, 0.738593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.621504, 0, 1, 0, -1.01904, 0, 0, 1, 0.754416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.645672, 0, 1, 0, -0.921522, 0, 0, 1, 0.77024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.66984, 0, 1, 0, -0.824002, 0, 0, 1, 0.786064, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.694008, 0, 1, 0, -0.726482, 0, 0, 1, 0.801888, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.718176, 0, 1, 0, -0.628962, 0, 0, 1, 0.817712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.742344, 0, 1, 0, -0.531442, 0, 0, 1, 0.833535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.766512, 0, 1, 0, -0.433922, 0, 0, 1, 0.849359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.79068, 0, 1, 0, -0.336402, 0, 0, 1, 0.865183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.347864, 0, 1, 0, -1.55881, 0, 0, 1, 0.626027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.368987, 0, 1, 0, -1.45768, 0, 0, 1, 0.676055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.390109, 0, 1, 0, -1.35654, 0, 0, 1, 0.726082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.411231, 0, 1, 0, -1.2554, 0, 0, 1, 0.77611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.432354, 0, 1, 0, -1.15426, 0, 0, 1, 0.826138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.453476, 0, 1, 0, -1.05312, 0, 0, 1, 0.876165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.474599, 0, 1, 0, -0.951984, 0, 0, 1, 0.926193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.495721, 0, 1, 0, -0.850845, 0, 0, 1, 0.97622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.516843, 0, 1, 0, -0.749707, 0, 0, 1, 1.02625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280347, 0, 1, 0, -1.86175, 0, 0, 1, 0.386299, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.305456, 0, 1, 0, -1.77693, 0, 0, 1, 0.434691, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330566, 0, 1, 0, -1.69212, 0, 0, 1, 0.483083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.355676, 0, 1, 0, -1.6073, 0, 0, 1, 0.531475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.380126, 0, 1, 0, -1.52169, 0, 0, 1, 0.578574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.399629, 0, 1, 0, -1.4301, 0, 0, 1, 0.615961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.419131, 0, 1, 0, -1.33852, 0, 0, 1, 0.653349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.438634, 0, 1, 0, -1.24693, 0, 0, 1, 0.690737, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.458137, 0, 1, 0, -1.15535, 0, 0, 1, 0.728125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473117, 0, 1, 0, -1.05878, 0, 0, 1, 0.752875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.488009, 0, 1, 0, -0.962115, 0, 0, 1, 0.777374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.5029, 0, 1, 0, -0.865449, 0, 0, 1, 0.801874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.517791, 0, 1, 0, -0.768784, 0, 0, 1, 0.826373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.532683, 0, 1, 0, -0.672119, 0, 0, 1, 0.850873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.547574, 0, 1, 0, -0.575454, 0, 0, 1, 0.875372, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.562465, 0, 1, 0, -0.478789, 0, 0, 1, 0.899872, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.577356, 0, 1, 0, -0.382124, 0, 0, 1, 0.924371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.495449, 0, 1, 0, -1.51385, 0, 0, 1, 0.474142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.530364, 0, 1, 0, -1.39101, 0, 0, 1, 0.503306, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.565279, 0, 1, 0, -1.26817, 0, 0, 1, 0.53247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.600195, 0, 1, 0, -1.14534, 0, 0, 1, 0.561635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.634939, 0, 1, 0, -1.02193, 0, 0, 1, 0.587233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.668814, 0, 1, 0, -0.895609, 0, 0, 1, 0.594619, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.702688, 0, 1, 0, -0.769289, 0, 0, 1, 0.602006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.736562, 0, 1, 0, -0.64297, 0, 0, 1, 0.609393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.770437, 0, 1, 0, -0.51665, 0, 0, 1, 0.616779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.804311, 0, 1, 0, -0.390331, 0, 0, 1, 0.624166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.838185, 0, 1, 0, -0.264011, 0, 0, 1, 0.631553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.87206, 0, 1, 0, -0.137692, 0, 0, 1, 0.638939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.905934, 0, 1, 0, -0.0113722, 0, 0, 1, 0.646326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262274, 0, 1, 0, -1.54547, 0, 0, 1, 0.615179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.274038, 0, 1, 0, -1.47067, 0, 0, 1, 0.654671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.285803, 0, 1, 0, -1.39588, 0, 0, 1, 0.694162, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.297567, 0, 1, 0, -1.32108, 0, 0, 1, 0.733654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.309331, 0, 1, 0, -1.24629, 0, 0, 1, 0.773146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.308457, 0, 1, 0, -1.16625, 0, 0, 1, 0.80235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306168, 0, 1, 0, -1.08563, 0, 0, 1, 0.830402, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303879, 0, 1, 0, -1.00501, 0, 0, 1, 0.858453, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.301589, 0, 1, 0, -0.924382, 0, 0, 1, 0.886505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2993, 0, 1, 0, -0.843758, 0, 0, 1, 0.914557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.297011, 0, 1, 0, -0.763134, 0, 0, 1, 0.942608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.294721, 0, 1, 0, -0.68251, 0, 0, 1, 0.97066, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.292432, 0, 1, 0, -0.601887, 0, 0, 1, 0.998712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280346, 0, 1, 0, -1.86175, 0, 0, 1, 0.3863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.305455, 0, 1, 0, -1.77693, 0, 0, 1, 0.434692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330565, 0, 1, 0, -1.69212, 0, 0, 1, 0.483085, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.355674, 0, 1, 0, -1.6073, 0, 0, 1, 0.531477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.380125, 0, 1, 0, -1.52169, 0, 0, 1, 0.578575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.399627, 0, 1, 0, -1.4301, 0, 0, 1, 0.615963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.41913, 0, 1, 0, -1.33852, 0, 0, 1, 0.653351, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.438632, 0, 1, 0, -1.24693, 0, 0, 1, 0.69074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.458135, 0, 1, 0, -1.15535, 0, 0, 1, 0.728128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473115, 0, 1, 0, -1.05878, 0, 0, 1, 0.752877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.488007, 0, 1, 0, -0.962115, 0, 0, 1, 0.777377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.502898, 0, 1, 0, -0.865449, 0, 0, 1, 0.801876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.517789, 0, 1, 0, -0.768784, 0, 0, 1, 0.826376, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.53268, 0, 1, 0, -0.672119, 0, 0, 1, 0.850875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.547571, 0, 1, 0, -0.575454, 0, 0, 1, 0.875375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.562463, 0, 1, 0, -0.478789, 0, 0, 1, 0.899875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.577354, 0, 1, 0, -0.382123, 0, 0, 1, 0.924374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.495448, 0, 1, 0, -1.51385, 0, 0, 1, 0.474144, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.530363, 0, 1, 0, -1.39101, 0, 0, 1, 0.503308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.565278, 0, 1, 0, -1.26817, 0, 0, 1, 0.532472, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.600193, 0, 1, 0, -1.14534, 0, 0, 1, 0.561636, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.634937, 0, 1, 0, -1.02193, 0, 0, 1, 0.587234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.668812, 0, 1, 0, -0.895608, 0, 0, 1, 0.594621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.702686, 0, 1, 0, -0.769289, 0, 0, 1, 0.602008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.73656, 0, 1, 0, -0.642969, 0, 0, 1, 0.609395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.770435, 0, 1, 0, -0.516649, 0, 0, 1, 0.616781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.804309, 0, 1, 0, -0.39033, 0, 0, 1, 0.624168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.838183, 0, 1, 0, -0.26401, 0, 0, 1, 0.631555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.872058, 0, 1, 0, -0.137691, 0, 0, 1, 0.638942, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.905932, 0, 1, 0, -0.0113714, 0, 0, 1, 0.646329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.262273, 0, 1, 0, -1.54547, 0, 0, 1, 0.61518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.274037, 0, 1, 0, -1.47067, 0, 0, 1, 0.654672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.285801, 0, 1, 0, -1.39588, 0, 0, 1, 0.694164, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.297565, 0, 1, 0, -1.32108, 0, 0, 1, 0.733656, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.309329, 0, 1, 0, -1.24629, 0, 0, 1, 0.773148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.308455, 0, 1, 0, -1.16625, 0, 0, 1, 0.802352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306166, 0, 1, 0, -1.08563, 0, 0, 1, 0.830404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.303876, 0, 1, 0, -1.005, 0, 0, 1, 0.858456, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301587, 0, 1, 0, -0.92438, 0, 0, 1, 0.886508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.299297, 0, 1, 0, -0.843757, 0, 0, 1, 0.914559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.297008, 0, 1, 0, -0.763133, 0, 0, 1, 0.942611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.294719, 0, 1, 0, -0.682509, 0, 0, 1, 0.970663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.292429, 0, 1, 0, -0.601885, 0, 0, 1, 0.998715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.19998, 0, 0, 1, 0.299654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.25e-07, 0, 1, 0, -2.19998, 0, 0, 1, 0.299654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0850233, 0, 1, 0, -1.82873, 0, 0, 1, 0.481677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0850232, 0, 1, 0, -1.77083, 0, 0, 1, 0.517548, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0850232, 0, 1, 0, -1.71293, 0, 0, 1, 0.553419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0850231, 0, 1, 0, -1.65503, 0, 0, 1, 0.589289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0850231, 0, 1, 0, -1.59714, 0, 0, 1, 0.62516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0849765, 0, 1, 0, -1.53904, 0, 0, 1, 0.660701, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0849298, 0, 1, 0, -1.48094, 0, 0, 1, 0.696241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0848833, 0, 1, 0, -1.42283, 0, 0, 1, 0.731782, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0848366, 0, 1, 0, -1.36473, 0, 0, 1, 0.767322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.08479, 0, 1, 0, -1.30663, 0, 0, 1, 0.802863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0847434, 0, 1, 0, -1.24853, 0, 0, 1, 0.838404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0846968, 0, 1, 0, -1.19043, 0, 0, 1, 0.873944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0846502, 0, 1, 0, -1.13233, 0, 0, 1, 0.909485, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850232, 0, 1, 0, -1.82873, 0, 0, 1, 0.481677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850232, 0, 1, 0, -1.77083, 0, 0, 1, 0.517548, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850232, 0, 1, 0, -1.71293, 0, 0, 1, 0.553418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850232, 0, 1, 0, -1.65503, 0, 0, 1, 0.589289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850232, 0, 1, 0, -1.59714, 0, 0, 1, 0.62516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0849765, 0, 1, 0, -1.53904, 0, 0, 1, 0.6607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0849298, 0, 1, 0, -1.48094, 0, 0, 1, 0.696241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0848832, 0, 1, 0, -1.42283, 0, 0, 1, 0.731781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0848365, 0, 1, 0, -1.36473, 0, 0, 1, 0.767322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0847898, 0, 1, 0, -1.30663, 0, 0, 1, 0.802863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0847431, 0, 1, 0, -1.24853, 0, 0, 1, 0.838403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0846964, 0, 1, 0, -1.19043, 0, 0, 1, 0.873944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0846497, 0, 1, 0, -1.13233, 0, 0, 1, 0.909484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.362054, 0, 1, 0, -2.40288, 0, 0, 1, 0.141727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378418, 0, 1, 0, -2.37255, 0, 0, 1, 0.153471, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.394783, 0, 1, 0, -2.34223, 0, 0, 1, 0.165215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.411148, 0, 1, 0, -2.3119, 0, 0, 1, 0.176959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.427512, 0, 1, 0, -2.28158, 0, 0, 1, 0.188703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.443877, 0, 1, 0, -2.25125, 0, 0, 1, 0.200447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460241, 0, 1, 0, -2.22092, 0, 0, 1, 0.212191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.476606, 0, 1, 0, -2.1906, 0, 0, 1, 0.223935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.49297, 0, 1, 0, -2.16027, 0, 0, 1, 0.235679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362054, 0, 1, 0, -2.40288, 0, 0, 1, 0.141728, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378418, 0, 1, 0, -2.37255, 0, 0, 1, 0.153472, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.394783, 0, 1, 0, -2.34223, 0, 0, 1, 0.165216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.411147, 0, 1, 0, -2.3119, 0, 0, 1, 0.17696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427512, 0, 1, 0, -2.28157, 0, 0, 1, 0.188704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.443876, 0, 1, 0, -2.25125, 0, 0, 1, 0.200448, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.460241, 0, 1, 0, -2.22092, 0, 0, 1, 0.212192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.476605, 0, 1, 0, -2.1906, 0, 0, 1, 0.223935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.49297, 0, 1, 0, -2.16027, 0, 0, 1, 0.235679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.272774, 0, 1, 0, -2.57911, 0, 0, 1, 0.0597053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157706, 0, 1, 0, -2.56506, 0, 0, 1, 0.178408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.272774, 0, 1, 0, -2.57911, 0, 0, 1, 0.0597065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157706, 0, 1, 0, -2.56506, 0, 0, 1, 0.178409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 6.39813e-10, 0, 1, 0, -2.37523, 0, 0, 1, 0.238386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.65045e-09, 0, 1, 0, -2.33421, 0, 0, 1, 0.253247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.06611e-08, 0, 1, 0, -2.2932, 0, 0, 1, 0.268108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.56717e-08, 0, 1, 0, -2.25218, 0, 0, 1, 0.282969, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.06824e-08, 0, 1, 0, -2.21117, 0, 0, 1, 0.297829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.5693e-08, 0, 1, 0, -2.17015, 0, 0, 1, 0.31269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.07036e-08, 0, 1, 0, -2.12914, 0, 0, 1, 0.327551, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-08, 0, 1, 0, -2.08812, 0, 0, 1, 0.342412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.58882, 0, 0, 1, 0.194466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167959, 0, 1, 0, -1.72598, 0, 0, 1, 0.18714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167962, 0, 1, 0, -1.72598, 0, 0, 1, 0.18714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19558, 0, 1, 0, -1.31584, 0, 0, 1, 0.0107523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195573, 0, 1, 0, -1.31584, 0, 0, 1, 0.0107512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.94612, 0, 0, 1, 0.209092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.01313e-08, 0, 1, 0, -2.90729, 0, 0, 1, 0.222507, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.24054e-08, 0, 1, 0, -2.86847, 0, 0, 1, 0.235922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.46795e-08, 0, 1, 0, -2.82964, 0, 0, 1, 0.249336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.69536e-08, 0, 1, 0, -2.79081, 0, 0, 1, 0.262751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.92277e-08, 0, 1, 0, -2.75199, 0, 0, 1, 0.276166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.15019e-08, 0, 1, 0, -2.71316, 0, 0, 1, 0.289581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.000172358, 0, 1, 0, -2.6745, 0, 0, 1, 0.303442, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00070915, 0, 1, 0, -2.63619, 0, 0, 1, 0.318247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00528222, 0, 1, 0, -2.60363, 0, 0, 1, 0.342865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00985529, 0, 1, 0, -2.57107, 0, 0, 1, 0.367483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0144284, 0, 1, 0, -2.5385, 0, 0, 1, 0.392102, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0190014, 0, 1, 0, -2.50594, 0, 0, 1, 0.41672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0235745, 0, 1, 0, -2.47337, 0, 0, 1, 0.441339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0281476, 0, 1, 0, -2.44081, 0, 0, 1, 0.465957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0327207, 0, 1, 0, -2.40825, 0, 0, 1, 0.490576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0372937, 0, 1, 0, -2.37568, 0, 0, 1, 0.515194, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0946558, 0, 1, 0, -2.36631, 0, 0, 1, 0.489609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0970014, 0, 1, 0, -2.3359, 0, 0, 1, 0.516236, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -0.0862863, 0, 1, 0, -2.27031, 0, 0, 1, 0.659327, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, 0.195594, 0, 1, 0, -2.21812, 0, 0, 1, 0.632667, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -0.00116442, 0, 1, 0, -2.72779, 0, 0, 1, 0.340684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00187718, 0, 1, 0, -2.70711, 0, 0, 1, 0.355134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00258994, 0, 1, 0, -2.68644, 0, 0, 1, 0.369584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0033027, 0, 1, 0, -2.66576, 0, 0, 1, 0.384034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00401546, 0, 1, 0, -2.64508, 0, 0, 1, 0.398483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00472822, 0, 1, 0, -2.62441, 0, 0, 1, 0.412933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00544098, 0, 1, 0, -2.60373, 0, 0, 1, 0.427383, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00615375, 0, 1, 0, -2.58306, 0, 0, 1, 0.441833, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00214314, 0, 1, 0, -2.56541, 0, 0, 1, 0.459417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00188987, 0, 1, 0, -2.54777, 0, 0, 1, 0.477013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0059339, 0, 1, 0, -2.53015, 0, 0, 1, 0.494616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00997795, 0, 1, 0, -2.51253, 0, 0, 1, 0.512218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.014022, 0, 1, 0, -2.4949, 0, 0, 1, 0.529821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.018066, 0, 1, 0, -2.47728, 0, 0, 1, 0.547423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.02211, 0, 1, 0, -2.45965, 0, 0, 1, 0.565026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0261542, 0, 1, 0, -2.44203, 0, 0, 1, 0.582628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0315063, 0, 1, 0, -2.42573, 0, 0, 1, 0.601137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0368603, 0, 1, 0, -2.40944, 0, 0, 1, 0.619647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0422154, 0, 1, 0, -2.39314, 0, 0, 1, 0.638157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0475704, 0, 1, 0, -2.37685, 0, 0, 1, 0.656668, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0529254, 0, 1, 0, -2.36056, 0, 0, 1, 0.675178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0582805, 0, 1, 0, -2.34426, 0, 0, 1, 0.693689, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0636355, 0, 1, 0, -2.32797, 0, 0, 1, 0.712199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0689906, 0, 1, 0, -2.31168, 0, 0, 1, 0.73071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0743456, 0, 1, 0, -2.29538, 0, 0, 1, 0.74922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0797007, 0, 1, 0, -2.27909, 0, 0, 1, 0.767731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850557, 0, 1, 0, -2.26279, 0, 0, 1, 0.786241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0904107, 0, 1, 0, -2.2465, 0, 0, 1, 0.804752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0957658, 0, 1, 0, -2.23021, 0, 0, 1, 0.823262, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101121, 0, 1, 0, -2.21391, 0, 0, 1, 0.841773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106476, 0, 1, 0, -2.19762, 0, 0, 1, 0.860283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111831, 0, 1, 0, -2.18133, 0, 0, 1, 0.878794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109057, 0, 1, 0, -2.84543, 0, 0, 1, 0.175496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119414, 0, 1, 0, -2.81298, 0, 0, 1, 0.190186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129771, 0, 1, 0, -2.78052, 0, 0, 1, 0.204875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140129, 0, 1, 0, -2.74807, 0, 0, 1, 0.219565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150486, 0, 1, 0, -2.71561, 0, 0, 1, 0.234254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160843, 0, 1, 0, -2.68315, 0, 0, 1, 0.248944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1712, 0, 1, 0, -2.6507, 0, 0, 1, 0.263633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181564, 0, 1, 0, -2.61825, 0, 0, 1, 0.278338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.191939, 0, 1, 0, -2.58582, 0, 0, 1, 0.293075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204143, 0, 1, 0, -2.5568, 0, 0, 1, 0.312702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216346, 0, 1, 0, -2.52778, 0, 0, 1, 0.332329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.22855, 0, 1, 0, -2.49876, 0, 0, 1, 0.351956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240754, 0, 1, 0, -2.46974, 0, 0, 1, 0.371583, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252957, 0, 1, 0, -2.44072, 0, 0, 1, 0.39121, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265161, 0, 1, 0, -2.41169, 0, 0, 1, 0.410837, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.277365, 0, 1, 0, -2.38267, 0, 0, 1, 0.430464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.289568, 0, 1, 0, -2.35365, 0, 0, 1, 0.450091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.296553, 0, 1, 0, -2.32383, 0, 0, 1, 0.471026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303534, 0, 1, 0, -2.29401, 0, 0, 1, 0.491963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310513, 0, 1, 0, -2.26419, 0, 0, 1, 0.5129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.317492, 0, 1, 0, -2.23436, 0, 0, 1, 0.533837, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.324472, 0, 1, 0, -2.20454, 0, 0, 1, 0.554774, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.331451, 0, 1, 0, -2.17472, 0, 0, 1, 0.575712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.33843, 0, 1, 0, -2.1449, 0, 0, 1, 0.596649, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.345409, 0, 1, 0, -2.11508, 0, 0, 1, 0.617586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.352388, 0, 1, 0, -2.08525, 0, 0, 1, 0.638523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.359367, 0, 1, 0, -2.05543, 0, 0, 1, 0.65946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366346, 0, 1, 0, -2.02561, 0, 0, 1, 0.680397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.373325, 0, 1, 0, -1.99579, 0, 0, 1, 0.701334, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -0.427997, 0, 1, 0, -2.18181, 0, 0, 1, 0.522412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.439531, 0, 1, 0, -2.1675, 0, 0, 1, 0.528436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.451065, 0, 1, 0, -2.15318, 0, 0, 1, 0.53446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.462599, 0, 1, 0, -2.13887, 0, 0, 1, 0.540485, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.474133, 0, 1, 0, -2.12455, 0, 0, 1, 0.546509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109057, 0, 1, 0, -2.84543, 0, 0, 1, 0.175496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119414, 0, 1, 0, -2.81298, 0, 0, 1, 0.190186, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129771, 0, 1, 0, -2.78052, 0, 0, 1, 0.204875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140129, 0, 1, 0, -2.74807, 0, 0, 1, 0.219565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150486, 0, 1, 0, -2.71561, 0, 0, 1, 0.234254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.160843, 0, 1, 0, -2.68316, 0, 0, 1, 0.248943, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1712, 0, 1, 0, -2.6507, 0, 0, 1, 0.263633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181577, 0, 1, 0, -2.61826, 0, 0, 1, 0.278335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.191994, 0, 1, 0, -2.58584, 0, 0, 1, 0.293063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.208511, 0, 1, 0, -2.55827, 0, 0, 1, 0.311604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225029, 0, 1, 0, -2.53071, 0, 0, 1, 0.330145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241547, 0, 1, 0, -2.50315, 0, 0, 1, 0.348686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258065, 0, 1, 0, -2.47558, 0, 0, 1, 0.367227, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.274583, 0, 1, 0, -2.44802, 0, 0, 1, 0.385768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291101, 0, 1, 0, -2.42045, 0, 0, 1, 0.404309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.307619, 0, 1, 0, -2.39289, 0, 0, 1, 0.42285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.324135, 0, 1, 0, -2.36532, 0, 0, 1, 0.441392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.334236, 0, 1, 0, -2.33745, 0, 0, 1, 0.463698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.34433, 0, 1, 0, -2.30958, 0, 0, 1, 0.486008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.354422, 0, 1, 0, -2.28171, 0, 0, 1, 0.508319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.364514, 0, 1, 0, -2.25384, 0, 0, 1, 0.53063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.374606, 0, 1, 0, -2.22597, 0, 0, 1, 0.552941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.384698, 0, 1, 0, -2.1981, 0, 0, 1, 0.575252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.39479, 0, 1, 0, -2.17023, 0, 0, 1, 0.597562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.404882, 0, 1, 0, -2.14236, 0, 0, 1, 0.619873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.414975, 0, 1, 0, -2.11449, 0, 0, 1, 0.642184, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.425067, 0, 1, 0, -2.08662, 0, 0, 1, 0.664495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.435159, 0, 1, 0, -2.05875, 0, 0, 1, 0.686806, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.445251, 0, 1, 0, -2.03088, 0, 0, 1, 0.709117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.455343, 0, 1, 0, -2.00301, 0, 0, 1, 0.731428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.465435, 0, 1, 0, -1.97514, 0, 0, 1, 0.753739, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, 1.93739e-08, 0, 1, 0, -2.92022, 0, 0, 1, 0.21804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115962, 0, 1, 0, -2.82379, 0, 0, 1, 0.185289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115962, 0, 1, 0, -2.82379, 0, 0, 1, 0.185289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.362054, 0, 1, 0, -2.40288, 0, 0, 1, 0.141727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378418, 0, 1, 0, -2.37255, 0, 0, 1, 0.153471, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.394783, 0, 1, 0, -2.34223, 0, 0, 1, 0.165215, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.411148, 0, 1, 0, -2.3119, 0, 0, 1, 0.176959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.427512, 0, 1, 0, -2.28158, 0, 0, 1, 0.188703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.443877, 0, 1, 0, -2.25125, 0, 0, 1, 0.200447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460241, 0, 1, 0, -2.22092, 0, 0, 1, 0.212191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.476606, 0, 1, 0, -2.1906, 0, 0, 1, 0.223935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362054, 0, 1, 0, -2.40288, 0, 0, 1, 0.141728, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378418, 0, 1, 0, -2.37255, 0, 0, 1, 0.153472, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.394783, 0, 1, 0, -2.34223, 0, 0, 1, 0.165216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.411147, 0, 1, 0, -2.3119, 0, 0, 1, 0.17696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427512, 0, 1, 0, -2.28157, 0, 0, 1, 0.188704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.443876, 0, 1, 0, -2.25125, 0, 0, 1, 0.200448, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.460241, 0, 1, 0, -2.22092, 0, 0, 1, 0.212192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.476605, 0, 1, 0, -2.1906, 0, 0, 1, 0.223935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145291, 0, 1, 0, -1.83099, 0, 0, 1, 0.0311838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115607, 0, 1, 0, -1.97303, 0, 0, 1, -0.0814354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0691587, 0, 1, 0, -1.76892, 0, 0, 1, 0.027382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157625, 0, 1, 0, -1.97477, 0, 0, 1, 0.0306844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145291, 0, 1, 0, -1.83099, 0, 0, 1, 0.0311838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115609, 0, 1, 0, -1.97303, 0, 0, 1, -0.0814354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0691587, 0, 1, 0, -1.76892, 0, 0, 1, 0.027382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157625, 0, 1, 0, -1.97477, 0, 0, 1, 0.0306844, 0, 0, 0, 1)
        ]
    }
    MorphTarget {
        id: blink_morphtarget996
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget997
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget998
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget999
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1000
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1001
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1002
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1003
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
                                        position: Qt.vector3d(0.0368634, -0.771886, 0.0153496)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0350945, -0.752683, -0.0277043)
                                            Node {
                                                id: joint_047
                                                objectName: "joint_047"
                                                position: Qt.vector3d(-0.037368, -0.303843, 0.234236)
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
                                        position: Qt.vector3d(0.0191668, -0.401332, 0.0079813)
                                        Node {
                                            id: joint_137
                                            objectName: "joint_137"
                                            position: Qt.vector3d(0.0173969, -0.0800179, 0.00133382)
                                            Node {
                                                id: joint_560
                                                objectName: "joint_560"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.0368634, -0.771886, 0.0153496)
                                        Node {
                                            id: joint_051
                                            objectName: "joint_051"
                                            position: Qt.vector3d(0.0408997, -0.224503, -0.0408624)
                                        }
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0350945, -0.752683, -0.0277043)
                                            Node {
                                                id: joint_055
                                                objectName: "joint_055"
                                                position: Qt.vector3d(-0.0180813, -0.289568, 0.142538)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0350945, -0.752683, -0.027704)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0368635, -0.771886, 0.0153496)
                                    }
                                    Node {
                                        id: joint_185
                                        objectName: "joint_185"
                                        position: Qt.vector3d(0.07437, -0.0783671, 0.122413)
                                        Node {
                                            id: joint_198
                                            objectName: "joint_198"
                                        }
                                    }
                                    Node {
                                        id: joint_186
                                        objectName: "joint_186"
                                        position: Qt.vector3d(-0.0184031, 0.00960336, 0.120236)
                                        Node {
                                            id: joint_199
                                            objectName: "joint_199"
                                        }
                                    }
                                    Node {
                                        id: joint_187
                                        objectName: "joint_187"
                                        position: Qt.vector3d(-0.0935741, -0.180574, 0.109885)
                                        Node {
                                            id: joint_200
                                            objectName: "joint_200"
                                        }
                                    }
                                    Node {
                                        id: joint_188
                                        objectName: "joint_188"
                                        position: Qt.vector3d(0.0846994, -0.171416, 0.140081)
                                        Node {
                                            id: joint_201
                                            objectName: "joint_201"
                                        }
                                    }
                                    Node {
                                        id: joint_189
                                        objectName: "joint_189"
                                        position: Qt.vector3d(0.00536086, -0.339593, 0.141619)
                                        Node {
                                            id: joint_202
                                            objectName: "joint_202"
                                        }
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
                                            position: Qt.vector3d(-0.0350946, -0.752683, -0.0277042)
                                            Node {
                                                id: joint_081
                                                objectName: "joint_081"
                                                position: Qt.vector3d(0.0373683, -0.303843, 0.234236)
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
                                        position: Qt.vector3d(-0.0191666, -0.401332, 0.00798088)
                                        Node {
                                            id: joint_138
                                            objectName: "joint_138"
                                            position: Qt.vector3d(-0.0173902, -0.0800182, 0.00133493)
                                            Node {
                                                id: joint_561
                                                objectName: "joint_561"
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
                                            position: Qt.vector3d(-0.0350946, -0.752683, -0.0277042)
                                            Node {
                                                id: joint_089
                                                objectName: "joint_089"
                                                position: Qt.vector3d(0.0180817, -0.289568, 0.142538)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0350946, -0.752683, -0.0277039)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0368634, -0.771886, 0.0153497)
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
                                    id: joint_558
                                    objectName: "joint_558"
                                }
                            }
                            Node {
                                id: joint_135
                                objectName: "joint_135"
                                position: Qt.vector3d(-0.159601, -0.0496764, -0.174857)
                            }
                            Node {
                                id: joint_136
                                objectName: "joint_136"
                                position: Qt.vector3d(-0.167962, -0.179963, -0.188043)
                                Node {
                                    id: joint_559
                                    objectName: "joint_559"
                                }
                            }
                            Node {
                                id: joint_826
                                objectName: "joint_826"
                                position: Qt.vector3d(0.145291, -0.0749544, -0.0320868)
                                Node {
                                    id: joint_827
                                    objectName: "joint_827"
                                    position: Qt.vector3d(-0.0296841, 0.142041, 0.112619)
                                }
                            }
                            Node {
                                id: joint_828
                                objectName: "joint_828"
                                position: Qt.vector3d(0.0691587, -0.137028, -0.028285)
                                Node {
                                    id: joint_829
                                    objectName: "joint_829"
                                    position: Qt.vector3d(0.0884663, 0.205849, -0.00330233)
                                }
                            }
                            Node {
                                id: joint_830
                                objectName: "joint_830"
                                position: Qt.vector3d(-0.145291, -0.0749544, -0.0320868)
                                Node {
                                    id: joint_831
                                    objectName: "joint_831"
                                    position: Qt.vector3d(0.0296819, 0.142041, 0.112619)
                                }
                            }
                            Node {
                                id: joint_832
                                objectName: "joint_832"
                                position: Qt.vector3d(-0.0691587, -0.137028, -0.028285)
                                Node {
                                    id: joint_833
                                    objectName: "joint_833"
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
                                    position: Qt.vector3d(1.78571e-08, 0.177816, 0.0148693)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(5.35714e-08, 0.350426, -0.122685)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(0, 0.119627, 0.00637373)
                                            Node {
                                                id: joint_017
                                                objectName: "joint_017"
                                                position: Qt.vector3d(-8.92857e-08, 0.506621, 0.101424)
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
                                                id: joint_141
                                                objectName: "joint_141"
                                                position: Qt.vector3d(6.78571e-07, 0.327309, 0.134967)
                                                Node {
                                                    id: joint_142
                                                    objectName: "joint_142"
                                                    position: Qt.vector3d(2.32143e-07, -0.0792678, 0.0432788)
                                                    Node {
                                                        id: joint_143
                                                        objectName: "joint_143"
                                                        position: Qt.vector3d(-5.35714e-07, -0.0885778, 0.00422341)
                                                        Node {
                                                            id: joint_162
                                                            objectName: "joint_162"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_161
                                                        objectName: "joint_161"
                                                    }
                                                }
                                                Node {
                                                    id: joint_160
                                                    objectName: "joint_160"
                                                }
                                            }
                                            Node {
                                                id: joint_144
                                                objectName: "joint_144"
                                                position: Qt.vector3d(0.0533721, 0.19687, 0.176531)
                                                Node {
                                                    id: joint_163
                                                    objectName: "joint_163"
                                                }
                                            }
                                            Node {
                                                id: joint_145
                                                objectName: "joint_145"
                                                position: Qt.vector3d(-0.0659243, 0.214507, 0.167402)
                                                Node {
                                                    id: joint_164
                                                    objectName: "joint_164"
                                                }
                                            }
                                            Node {
                                                id: joint_146
                                                objectName: "joint_146"
                                                position: Qt.vector3d(0.116091, 0.233758, 0.126707)
                                                Node {
                                                    id: joint_147
                                                    objectName: "joint_147"
                                                    position: Qt.vector3d(0.0170029, -0.0891672, -0.00228268)
                                                    Node {
                                                        id: joint_166
                                                        objectName: "joint_166"
                                                    }
                                                }
                                                Node {
                                                    id: joint_165
                                                    objectName: "joint_165"
                                                }
                                            }
                                            Node {
                                                id: joint_148
                                                objectName: "joint_148"
                                                position: Qt.vector3d(0.13451, 0.238022, 0.0818734)
                                                Node {
                                                    id: joint_149
                                                    objectName: "joint_149"
                                                    position: Qt.vector3d(0.0181847, -0.102006, -0.0117354)
                                                    Node {
                                                        id: joint_150
                                                        objectName: "joint_150"
                                                        position: Qt.vector3d(-0.0140241, -0.10256, -0.00073357)
                                                        Node {
                                                            id: joint_169
                                                            objectName: "joint_169"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_168
                                                        objectName: "joint_168"
                                                    }
                                                }
                                                Node {
                                                    id: joint_167
                                                    objectName: "joint_167"
                                                }
                                            }
                                            Node {
                                                id: joint_151
                                                objectName: "joint_151"
                                                position: Qt.vector3d(0.112607, 0.0816089, -0.0045678)
                                                Node {
                                                    id: joint_152
                                                    objectName: "joint_152"
                                                    position: Qt.vector3d(-0.00802243, -0.125975, 0.0143878)
                                                    Node {
                                                        id: joint_171
                                                        objectName: "joint_171"
                                                    }
                                                }
                                                Node {
                                                    id: joint_170
                                                    objectName: "joint_170"
                                                }
                                            }
                                            Node {
                                                id: joint_153
                                                objectName: "joint_153"
                                                position: Qt.vector3d(-0.116091, 0.233759, 0.126707)
                                                Node {
                                                    id: joint_154
                                                    objectName: "joint_154"
                                                    position: Qt.vector3d(-0.0170029, -0.0891669, -0.0022825)
                                                    Node {
                                                        id: joint_173
                                                        objectName: "joint_173"
                                                    }
                                                }
                                                Node {
                                                    id: joint_172
                                                    objectName: "joint_172"
                                                }
                                            }
                                            Node {
                                                id: joint_155
                                                objectName: "joint_155"
                                                position: Qt.vector3d(-0.13451, 0.238022, 0.0818734)
                                                Node {
                                                    id: joint_156
                                                    objectName: "joint_156"
                                                    position: Qt.vector3d(-0.0181847, -0.102006, -0.011736)
                                                    Node {
                                                        id: joint_157
                                                        objectName: "joint_157"
                                                        position: Qt.vector3d(0.014024, -0.102559, -0.000733356)
                                                        Node {
                                                            id: joint_176
                                                            objectName: "joint_176"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_175
                                                        objectName: "joint_175"
                                                    }
                                                }
                                                Node {
                                                    id: joint_174
                                                    objectName: "joint_174"
                                                }
                                            }
                                            Node {
                                                id: joint_158
                                                objectName: "joint_158"
                                                position: Qt.vector3d(-0.112607, 0.0816089, -0.00456782)
                                                Node {
                                                    id: joint_159
                                                    objectName: "joint_159"
                                                    position: Qt.vector3d(0.00802237, -0.125975, 0.0143876)
                                                    Node {
                                                        id: joint_178
                                                        objectName: "joint_178"
                                                    }
                                                }
                                                Node {
                                                    id: joint_177
                                                    objectName: "joint_177"
                                                }
                                            }
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(0.10664, 0.0588632, 0.0308999)
                                                Node {
                                                    id: joint_203
                                                    objectName: "joint_203"
                                                }
                                            }
                                            Node {
                                                id: joint_191
                                                objectName: "joint_191"
                                                position: Qt.vector3d(-0.10664, 0.0588627, 0.0308999)
                                                Node {
                                                    id: joint_204
                                                    objectName: "joint_204"
                                                }
                                            }
                                            Node {
                                                id: joint_562
                                                objectName: "joint_562"
                                                position: Qt.vector3d(-1.07143e-07, 0.218582, -0.129603)
                                                Node {
                                                    id: joint_563
                                                    objectName: "joint_563"
                                                    position: Qt.vector3d(-2.27412e-09, -0.038826, -0.0134147)
                                                    Node {
                                                        id: joint_564
                                                        objectName: "joint_564"
                                                        position: Qt.vector3d(-2.27411e-09, -0.0388257, -0.0134147)
                                                        Node {
                                                            id: joint_565
                                                            objectName: "joint_565"
                                                            position: Qt.vector3d(-2.27411e-09, -0.0388257, -0.0134147)
                                                            Node {
                                                                id: joint_566
                                                                objectName: "joint_566"
                                                                position: Qt.vector3d(-2.27412e-09, -0.0388257, -0.0134148)
                                                                Node {
                                                                    id: joint_567
                                                                    objectName: "joint_567"
                                                                    position: Qt.vector3d(-2.27412e-09, -0.038826, -0.0134147)
                                                                    Node {
                                                                        id: joint_568
                                                                        objectName: "joint_568"
                                                                        position: Qt.vector3d(-2.27411e-09, -0.038826, -0.0134147)
                                                                        Node {
                                                                            id: joint_569
                                                                            objectName: "joint_569"
                                                                            position: Qt.vector3d(-0.000172327, -0.0386611, -0.0138616)
                                                                            Node {
                                                                                id: joint_570
                                                                                objectName: "joint_570"
                                                                                position: Qt.vector3d(-0.000536792, -0.0383066, -0.0148044)
                                                                                Node {
                                                                                    id: joint_571
                                                                                    objectName: "joint_571"
                                                                                    position: Qt.vector3d(-0.00457307, -0.0325642, -0.0246185)
                                                                                    Node {
                                                                                        id: joint_572
                                                                                        objectName: "joint_572"
                                                                                        position: Qt.vector3d(-0.00457307, -0.0325639, -0.0246185)
                                                                                        Node {
                                                                                            id: joint_573
                                                                                            objectName: "joint_573"
                                                                                            position: Qt.vector3d(-0.00457307, -0.0325642, -0.0246185)
                                                                                            Node {
                                                                                                id: joint_574
                                                                                                objectName: "joint_574"
                                                                                                position: Qt.vector3d(-0.00457307, -0.0325639, -0.0246185)
                                                                                                Node {
                                                                                                    id: joint_575
                                                                                                    objectName: "joint_575"
                                                                                                    position: Qt.vector3d(-0.00457307, -0.0325642, -0.0246184)
                                                                                                    Node {
                                                                                                        id: joint_576
                                                                                                        objectName: "joint_576"
                                                                                                        position: Qt.vector3d(-0.00457307, -0.0325639, -0.0246185)
                                                                                                        Node {
                                                                                                            id: joint_577
                                                                                                            objectName: "joint_577"
                                                                                                            position: Qt.vector3d(-0.00457307, -0.0325642, -0.0246185)
                                                                                                            Node {
                                                                                                                id: joint_578
                                                                                                                objectName: "joint_578"
                                                                                                                position: Qt.vector3d(-0.00457307, -0.0325639, -0.0246185)
                                                                                                            }
                                                                                                            Node {
                                                                                                                id: joint_579
                                                                                                                objectName: "joint_579"
                                                                                                                position: Qt.vector3d(0.127376, -0.0419385, 0.000967196)
                                                                                                                Node {
                                                                                                                    id: joint_580
                                                                                                                    objectName: "joint_580"
                                                                                                                    position: Qt.vector3d(0.0023456, -0.0304089, -0.0266275)
                                                                                                                    Node {
                                                                                                                        id: joint_581
                                                                                                                        objectName: "joint_581"
                                                                                                                        position: Qt.vector3d(0.00234559, -0.0304089, -0.0266274)
                                                                                                                        Node {
                                                                                                                            id: joint_582
                                                                                                                            objectName: "joint_582"
                                                                                                                            position: Qt.vector3d(0.00234559, -0.0304089, -0.0266274)
                                                                                                                            Node {
                                                                                                                                id: joint_583
                                                                                                                                objectName: "joint_583"
                                                                                                                                position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                                Node {
                                                                                                                                    id: joint_584
                                                                                                                                    objectName: "joint_584"
                                                                                                                                    position: Qt.vector3d(0.00234558, -0.030409, -0.0266273)
                                                                                                                                    Node {
                                                                                                                                        id: joint_585
                                                                                                                                        objectName: "joint_585"
                                                                                                                                        position: Qt.vector3d(0.0023456, -0.0304089, -0.0266275)
                                                                                                                                        Node {
                                                                                                                                            id: joint_586
                                                                                                                                            objectName: "joint_586"
                                                                                                                                            position: Qt.vector3d(0.0023456, -0.0304087, -0.0266275)
                                                                                                                                            Node {
                                                                                                                                                id: joint_587
                                                                                                                                                objectName: "joint_587"
                                                                                                                                                position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_588
                                                                                                                                                    objectName: "joint_588"
                                                                                                                                                    position: Qt.vector3d(0.00234559, -0.030409, -0.0266275)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_589
                                                                                                                                                        objectName: "joint_589"
                                                                                                                                                        position: Qt.vector3d(0.00234559, -0.0304087, -0.0266273)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_590
                                                                                                                                                            objectName: "joint_590"
                                                                                                                                                            position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_591
                                                                                                                                                                objectName: "joint_591"
                                                                                                                                                                position: Qt.vector3d(0.00234558, -0.0304089, -0.0266275)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_592
                                                                                                                                                                    objectName: "joint_592"
                                                                                                                                                                    position: Qt.vector3d(0.0023456, -0.0304087, -0.0266275)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_593
                                                                                                                                                                        objectName: "joint_593"
                                                                                                                                                                        position: Qt.vector3d(0.00234559, -0.0304089, -0.0266275)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_594
                                                                                                                                                                            objectName: "joint_594"
                                                                                                                                                                            position: Qt.vector3d(0.00234559, -0.030409, -0.0266275)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_595
                                                                                                                                                                                objectName: "joint_595"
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
                                                                                                                    id: joint_596
                                                                                                                    objectName: "joint_596"
                                                                                                                    position: Qt.vector3d(-0.0253721, -0.0396355, -0.127774)
                                                                                                                    Node {
                                                                                                                        id: joint_597
                                                                                                                        objectName: "joint_597"
                                                                                                                        position: Qt.vector3d(0.00850134, -0.0281805, -0.0209721)
                                                                                                                        Node {
                                                                                                                            id: joint_598
                                                                                                                            objectName: "joint_598"
                                                                                                                            position: Qt.vector3d(0.00850134, -0.0281808, -0.0209722)
                                                                                                                            Node {
                                                                                                                                id: joint_599
                                                                                                                                objectName: "joint_599"
                                                                                                                                position: Qt.vector3d(0.00850136, -0.0281807, -0.0209721)
                                                                                                                                Node {
                                                                                                                                    id: joint_600
                                                                                                                                    objectName: "joint_600"
                                                                                                                                    position: Qt.vector3d(0.00850136, -0.0281805, -0.0209722)
                                                                                                                                    Node {
                                                                                                                                        id: joint_601
                                                                                                                                        objectName: "joint_601"
                                                                                                                                        position: Qt.vector3d(0.00850134, -0.0281808, -0.0209722)
                                                                                                                                        Node {
                                                                                                                                            id: joint_602
                                                                                                                                            objectName: "joint_602"
                                                                                                                                            position: Qt.vector3d(0.00850133, -0.0281807, -0.0209721)
                                                                                                                                            Node {
                                                                                                                                                id: joint_603
                                                                                                                                                objectName: "joint_603"
                                                                                                                                                position: Qt.vector3d(0.00850134, -0.0281807, -0.0209721)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_604
                                                                                                                                                    objectName: "joint_604"
                                                                                                                                                    position: Qt.vector3d(0.00850135, -0.0281807, -0.0209721)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_605
                                                                                                                                                        objectName: "joint_605"
                                                                                                                                                        position: Qt.vector3d(0.00850136, -0.0281804, -0.0209722)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_606
                                                                                                                                                            objectName: "joint_606"
                                                                                                                                                            position: Qt.vector3d(0.00850134, -0.0281807, -0.0209722)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_607
                                                                                                                                                                objectName: "joint_607"
                                                                                                                                                                position: Qt.vector3d(0.00850134, -0.0281807, -0.0209721)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_608
                                                                                                                                                                    objectName: "joint_608"
                                                                                                                                                                    position: Qt.vector3d(0.00850134, -0.0281807, -0.0209722)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_609
                                                                                                                                                                        objectName: "joint_609"
                                                                                                                                                                        position: Qt.vector3d(0.00850133, -0.0281808, -0.0209721)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_610
                                                                                                                                                                            objectName: "joint_610"
                                                                                                                                                                            position: Qt.vector3d(0.00850136, -0.0281804, -0.0209722)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_611
                                                                                                                                                                                objectName: "joint_611"
                                                                                                                                                                                position: Qt.vector3d(0.00850136, -0.0281807, -0.020972)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_612
                                                                                                                                                                                    objectName: "joint_612"
                                                                                                                                                                                    position: Qt.vector3d(0.00850133, -0.0281807, -0.0209723)
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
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
                                                                                                                id: joint_613
                                                                                                                objectName: "joint_613"
                                                                                                                position: Qt.vector3d(-0.0619352, -0.0419388, 0.000966685)
                                                                                                                Node {
                                                                                                                    id: joint_614
                                                                                                                    objectName: "joint_614"
                                                                                                                    position: Qt.vector3d(-0.00144613, -0.0250045, -0.0275919)
                                                                                                                    Node {
                                                                                                                        id: joint_615
                                                                                                                        objectName: "joint_615"
                                                                                                                        position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275918)
                                                                                                                        Node {
                                                                                                                            id: joint_616
                                                                                                                            objectName: "joint_616"
                                                                                                                            position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275919)
                                                                                                                            Node {
                                                                                                                                id: joint_617
                                                                                                                                objectName: "joint_617"
                                                                                                                                position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275918)
                                                                                                                                Node {
                                                                                                                                    id: joint_618
                                                                                                                                    objectName: "joint_618"
                                                                                                                                    position: Qt.vector3d(-0.00144614, -0.0250049, -0.0275918)
                                                                                                                                    Node {
                                                                                                                                        id: joint_619
                                                                                                                                        objectName: "joint_619"
                                                                                                                                        position: Qt.vector3d(-0.00144614, -0.0250044, -0.0275918)
                                                                                                                                        Node {
                                                                                                                                            id: joint_620
                                                                                                                                            objectName: "joint_620"
                                                                                                                                            position: Qt.vector3d(-0.00144614, -0.0250044, -0.0275918)
                                                                                                                                            Node {
                                                                                                                                                id: joint_621
                                                                                                                                                objectName: "joint_621"
                                                                                                                                                position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275919)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_622
                                                                                                                                                    objectName: "joint_622"
                                                                                                                                                    position: Qt.vector3d(-0.00144614, -0.0250048, -0.0275918)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_623
                                                                                                                                                        objectName: "joint_623"
                                                                                                                                                        position: Qt.vector3d(-0.00144614, -0.0250044, -0.0275918)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_624
                                                                                                                                                            objectName: "joint_624"
                                                                                                                                                            position: Qt.vector3d(-0.00144614, -0.0250044, -0.0275918)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_625
                                                                                                                                                                objectName: "joint_625"
                                                                                                                                                                position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275919)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_626
                                                                                                                                                                    objectName: "joint_626"
                                                                                                                                                                    position: Qt.vector3d(-0.00144614, -0.0250045, -0.0275918)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_627
                                                                                                                                                                        objectName: "joint_627"
                                                                                                                                                                        position: Qt.vector3d(-0.00144613, -0.0250047, -0.0275918)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_628
                                                                                                                                                                            objectName: "joint_628"
                                                                                                                                                                            position: Qt.vector3d(-0.00144614, -0.0250044, -0.0275919)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_629
                                                                                                                                                                                objectName: "joint_629"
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
                                                                                                                    id: joint_647
                                                                                                                    objectName: "joint_647"
                                                                                                                    position: Qt.vector3d(-0.0814087, -0.069258, -0.0919362)
                                                                                                                    Node {
                                                                                                                        id: joint_648
                                                                                                                        objectName: "joint_648"
                                                                                                                        position: Qt.vector3d(-0.00650999, -0.0263104, -0.0170406)
                                                                                                                        Node {
                                                                                                                            id: joint_649
                                                                                                                            objectName: "joint_649"
                                                                                                                            position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                            Node {
                                                                                                                                id: joint_650
                                                                                                                                objectName: "joint_650"
                                                                                                                                position: Qt.vector3d(-0.00650997, -0.0263101, -0.0170407)
                                                                                                                                Node {
                                                                                                                                    id: joint_651
                                                                                                                                    objectName: "joint_651"
                                                                                                                                    position: Qt.vector3d(-0.00650999, -0.0263104, -0.0170407)
                                                                                                                                    Node {
                                                                                                                                        id: joint_652
                                                                                                                                        objectName: "joint_652"
                                                                                                                                        position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                                        Node {
                                                                                                                                            id: joint_653
                                                                                                                                            objectName: "joint_653"
                                                                                                                                            position: Qt.vector3d(-0.00650999, -0.0263101, -0.0170407)
                                                                                                                                            Node {
                                                                                                                                                id: joint_654
                                                                                                                                                objectName: "joint_654"
                                                                                                                                                position: Qt.vector3d(-0.00650997, -0.0263104, -0.0170407)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_655
                                                                                                                                                    objectName: "joint_655"
                                                                                                                                                    position: Qt.vector3d(-0.00651, -0.0263101, -0.0170407)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_656
                                                                                                                                                        objectName: "joint_656"
                                                                                                                                                        position: Qt.vector3d(-0.00650999, -0.0263104, -0.0170407)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_657
                                                                                                                                                            objectName: "joint_657"
                                                                                                                                                            position: Qt.vector3d(-0.00650997, -0.0263101, -0.0170407)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_658
                                                                                                                                                                objectName: "joint_658"
                                                                                                                                                                position: Qt.vector3d(-0.00650997, -0.0263101, -0.0170407)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_659
                                                                                                                                                                    objectName: "joint_659"
                                                                                                                                                                    position: Qt.vector3d(-0.00651, -0.0263104, -0.0170407)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_660
                                                                                                                                                                        objectName: "joint_660"
                                                                                                                                                                        position: Qt.vector3d(-0.00651, -0.0263101, -0.0170407)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_661
                                                                                                                                                                            objectName: "joint_661"
                                                                                                                                                                            position: Qt.vector3d(-0.00650997, -0.0263101, -0.0170407)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_662
                                                                                                                                                                                objectName: "joint_662"
                                                                                                                                                                                position: Qt.vector3d(-0.00650997, -0.0263102, -0.0170407)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_663
                                                                                                                                                                                    objectName: "joint_663"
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
                                                                                                                id: joint_630
                                                                                                                objectName: "joint_630"
                                                                                                                position: Qt.vector3d(-0.0791605, -0.0138149, -0.0757895)
                                                                                                                Node {
                                                                                                                    id: joint_631
                                                                                                                    objectName: "joint_631"
                                                                                                                    position: Qt.vector3d(-0.0120773, -0.0277661, -0.0224625)
                                                                                                                    Node {
                                                                                                                        id: joint_632
                                                                                                                        objectName: "joint_632"
                                                                                                                        position: Qt.vector3d(-0.0120773, -0.0277664, -0.0224626)
                                                                                                                        Node {
                                                                                                                            id: joint_633
                                                                                                                            objectName: "joint_633"
                                                                                                                            position: Qt.vector3d(-0.0120773, -0.0277661, -0.0224625)
                                                                                                                            Node {
                                                                                                                                id: joint_634
                                                                                                                                objectName: "joint_634"
                                                                                                                                position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224625)
                                                                                                                                Node {
                                                                                                                                    id: joint_635
                                                                                                                                    objectName: "joint_635"
                                                                                                                                    position: Qt.vector3d(-0.0120773, -0.0277664, -0.0224626)
                                                                                                                                    Node {
                                                                                                                                        id: joint_636
                                                                                                                                        objectName: "joint_636"
                                                                                                                                        position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224625)
                                                                                                                                        Node {
                                                                                                                                            id: joint_637
                                                                                                                                            objectName: "joint_637"
                                                                                                                                            position: Qt.vector3d(-0.0120773, -0.0277661, -0.0224625)
                                                                                                                                            Node {
                                                                                                                                                id: joint_638
                                                                                                                                                objectName: "joint_638"
                                                                                                                                                position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224625)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_639
                                                                                                                                                    objectName: "joint_639"
                                                                                                                                                    position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224626)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_640
                                                                                                                                                        objectName: "joint_640"
                                                                                                                                                        position: Qt.vector3d(-0.0120773, -0.0277661, -0.0224624)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_641
                                                                                                                                                            objectName: "joint_641"
                                                                                                                                                            position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224626)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_642
                                                                                                                                                                objectName: "joint_642"
                                                                                                                                                                position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224626)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_643
                                                                                                                                                                    objectName: "joint_643"
                                                                                                                                                                    position: Qt.vector3d(-0.0120774, -0.0277664, -0.0224625)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_644
                                                                                                                                                                        objectName: "joint_644"
                                                                                                                                                                        position: Qt.vector3d(-0.0120773, -0.027766, -0.0224625)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_645
                                                                                                                                                                            objectName: "joint_645"
                                                                                                                                                                            position: Qt.vector3d(-0.0120773, -0.0277662, -0.0224625)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_646
                                                                                                                                                                                objectName: "joint_646"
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
                                                    id: joint_664
                                                    objectName: "joint_664"
                                                    position: Qt.vector3d(0.000451679, -0.197654, -0.117141)
                                                    Node {
                                                        id: joint_665
                                                        objectName: "joint_665"
                                                        position: Qt.vector3d(0.000712759, -0.0206762, -0.0144499)
                                                        Node {
                                                            id: joint_666
                                                            objectName: "joint_666"
                                                            position: Qt.vector3d(0.000712762, -0.0206757, -0.01445)
                                                            Node {
                                                                id: joint_667
                                                                objectName: "joint_667"
                                                                position: Qt.vector3d(0.000712762, -0.0206759, -0.0144499)
                                                                Node {
                                                                    id: joint_668
                                                                    objectName: "joint_668"
                                                                    position: Qt.vector3d(0.000712759, -0.0206762, -0.0144499)
                                                                    Node {
                                                                        id: joint_669
                                                                        objectName: "joint_669"
                                                                        position: Qt.vector3d(0.000712758, -0.0206757, -0.0144499)
                                                                        Node {
                                                                            id: joint_670
                                                                            objectName: "joint_670"
                                                                            position: Qt.vector3d(0.000712759, -0.0206759, -0.0144499)
                                                                            Node {
                                                                                id: joint_671
                                                                                objectName: "joint_671"
                                                                                position: Qt.vector3d(0.00071276, -0.0206759, -0.0144499)
                                                                                Node {
                                                                                    id: joint_672
                                                                                    objectName: "joint_672"
                                                                                    position: Qt.vector3d(0.000712764, -0.0206759, -0.01445)
                                                                                    Node {
                                                                                        id: joint_673
                                                                                        objectName: "joint_673"
                                                                                        position: Qt.vector3d(-0.0040106, -0.0176503, -0.0175838)
                                                                                        Node {
                                                                                            id: joint_674
                                                                                            objectName: "joint_674"
                                                                                            position: Qt.vector3d(-0.00403301, -0.0176323, -0.0175963)
                                                                                            Node {
                                                                                                id: joint_675
                                                                                                objectName: "joint_675"
                                                                                                position: Qt.vector3d(-0.00404403, -0.0176239, -0.0176025)
                                                                                                Node {
                                                                                                    id: joint_676
                                                                                                    objectName: "joint_676"
                                                                                                    position: Qt.vector3d(-0.00404405, -0.0176239, -0.0176025)
                                                                                                    Node {
                                                                                                        id: joint_677
                                                                                                        objectName: "joint_677"
                                                                                                        position: Qt.vector3d(-0.00404402, -0.0176239, -0.0176025)
                                                                                                        Node {
                                                                                                            id: joint_678
                                                                                                            objectName: "joint_678"
                                                                                                            position: Qt.vector3d(-0.00404402, -0.0176242, -0.0176024)
                                                                                                            Node {
                                                                                                                id: joint_679
                                                                                                                objectName: "joint_679"
                                                                                                                position: Qt.vector3d(-0.00404402, -0.0176236, -0.0176025)
                                                                                                                Node {
                                                                                                                    id: joint_680
                                                                                                                    objectName: "joint_680"
                                                                                                                    position: Qt.vector3d(-0.00404422, -0.0176236, -0.0176026)
                                                                                                                    Node {
                                                                                                                        id: joint_681
                                                                                                                        objectName: "joint_681"
                                                                                                                        position: Qt.vector3d(-0.00535203, -0.0162969, -0.0185086)
                                                                                                                        Node {
                                                                                                                            id: joint_682
                                                                                                                            objectName: "joint_682"
                                                                                                                            position: Qt.vector3d(-0.00535405, -0.0162948, -0.0185099)
                                                                                                                            Node {
                                                                                                                                id: joint_683
                                                                                                                                objectName: "joint_683"
                                                                                                                                position: Qt.vector3d(-0.00535505, -0.0162939, -0.0185105)
                                                                                                                                Node {
                                                                                                                                    id: joint_684
                                                                                                                                    objectName: "joint_684"
                                                                                                                                    position: Qt.vector3d(-0.00535505, -0.0162939, -0.0185105)
                                                                                                                                    Node {
                                                                                                                                        id: joint_685
                                                                                                                                        objectName: "joint_685"
                                                                                                                                        position: Qt.vector3d(-0.00535501, -0.0162937, -0.0185104)
                                                                                                                                        Node {
                                                                                                                                            id: joint_686
                                                                                                                                            objectName: "joint_686"
                                                                                                                                            position: Qt.vector3d(-0.00535504, -0.0162939, -0.0185105)
                                                                                                                                            Node {
                                                                                                                                                id: joint_687
                                                                                                                                                objectName: "joint_687"
                                                                                                                                                position: Qt.vector3d(-0.00535504, -0.0162937, -0.0185105)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_688
                                                                                                                                                    objectName: "joint_688"
                                                                                                                                                    position: Qt.vector3d(-0.00535505, -0.0162939, -0.0185105)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_689
                                                                                                                                                        objectName: "joint_689"
                                                                                                                                                        position: Qt.vector3d(-0.00535505, -0.0162937, -0.0185105)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_690
                                                                                                                                                            objectName: "joint_690"
                                                                                                                                                            position: Qt.vector3d(-0.00535505, -0.0162939, -0.0185105)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_691
                                                                                                                                                                objectName: "joint_691"
                                                                                                                                                                position: Qt.vector3d(-0.00535504, -0.0162938, -0.0185105)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_692
                                                                                                                                                                    objectName: "joint_692"
                                                                                                                                                                    position: Qt.vector3d(-0.00535504, -0.0162938, -0.0185105)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_693
                                                                                                                                                                        objectName: "joint_693"
                                                                                                                                                                        position: Qt.vector3d(-0.00535503, -0.0162937, -0.0185104)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_694
                                                                                                                                                                            objectName: "joint_694"
                                                                                                                                                                            position: Qt.vector3d(-0.00535503, -0.0162938, -0.0185105)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_695
                                                                                                                                                                                objectName: "joint_695"
                                                                                                                                                                                position: Qt.vector3d(-0.00535505, -0.0162938, -0.0185105)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_696
                                                                                                                                                                                    objectName: "joint_696"
                                                                                                                                                                                    position: Qt.vector3d(-0.00535505, -0.0162938, -0.0185105)
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_807
                                                    objectName: "joint_807"
                                                    position: Qt.vector3d(-1.51679e-09, -0.0258958, -0.00894725)
                                                }
                                            }
                                            Node {
                                                id: joint_697
                                                objectName: "joint_697"
                                                position: Qt.vector3d(0.109057, 0.117897, -0.096007)
                                                Node {
                                                    id: joint_698
                                                    objectName: "joint_698"
                                                    position: Qt.vector3d(0.0103572, -0.0324554, -0.0146895)
                                                    Node {
                                                        id: joint_699
                                                        objectName: "joint_699"
                                                        position: Qt.vector3d(0.0103572, -0.0324557, -0.0146895)
                                                        Node {
                                                            id: joint_700
                                                            objectName: "joint_700"
                                                            position: Qt.vector3d(0.0103572, -0.0324552, -0.0146895)
                                                            Node {
                                                                id: joint_701
                                                                objectName: "joint_701"
                                                                position: Qt.vector3d(0.0103572, -0.0324554, -0.0146895)
                                                                Node {
                                                                    id: joint_702
                                                                    objectName: "joint_702"
                                                                    position: Qt.vector3d(0.0103573, -0.0324554, -0.0146895)
                                                                    Node {
                                                                        id: joint_703
                                                                        objectName: "joint_703"
                                                                        position: Qt.vector3d(0.0103572, -0.0324554, -0.0146895)
                                                                        Node {
                                                                            id: joint_704
                                                                            objectName: "joint_704"
                                                                            position: Qt.vector3d(0.0103632, -0.0324465, -0.0147049)
                                                                            Node {
                                                                                id: joint_705
                                                                                objectName: "joint_705"
                                                                                position: Qt.vector3d(0.0103754, -0.0324285, -0.0147363)
                                                                                Node {
                                                                                    id: joint_706
                                                                                    objectName: "joint_706"
                                                                                    position: Qt.vector3d(0.0122037, -0.0290219, -0.0196271)
                                                                                    Node {
                                                                                        id: joint_707
                                                                                        objectName: "joint_707"
                                                                                        position: Qt.vector3d(0.0122036, -0.0290214, -0.019627)
                                                                                        Node {
                                                                                            id: joint_708
                                                                                            objectName: "joint_708"
                                                                                            position: Qt.vector3d(0.0122036, -0.0290219, -0.019627)
                                                                                            Node {
                                                                                                id: joint_709
                                                                                                objectName: "joint_709"
                                                                                                position: Qt.vector3d(0.0122037, -0.0290217, -0.0196271)
                                                                                                Node {
                                                                                                    id: joint_710
                                                                                                    objectName: "joint_710"
                                                                                                    position: Qt.vector3d(0.0122036, -0.0290217, -0.019627)
                                                                                                    Node {
                                                                                                        id: joint_711
                                                                                                        objectName: "joint_711"
                                                                                                        position: Qt.vector3d(0.0122036, -0.0290217, -0.019627)
                                                                                                        Node {
                                                                                                            id: joint_712
                                                                                                            objectName: "joint_712"
                                                                                                            position: Qt.vector3d(0.0122037, -0.0290219, -0.0196271)
                                                                                                            Node {
                                                                                                                id: joint_713
                                                                                                                objectName: "joint_713"
                                                                                                                position: Qt.vector3d(0.0122032, -0.0290217, -0.0196271)
                                                                                                                Node {
                                                                                                                    id: joint_714
                                                                                                                    objectName: "joint_714"
                                                                                                                    position: Qt.vector3d(0.00698543, -0.0298214, -0.0209357)
                                                                                                                    Node {
                                                                                                                        id: joint_715
                                                                                                                        objectName: "joint_715"
                                                                                                                        position: Qt.vector3d(0.00698117, -0.0298217, -0.0209367)
                                                                                                                        Node {
                                                                                                                            id: joint_716
                                                                                                                            objectName: "joint_716"
                                                                                                                            position: Qt.vector3d(0.00697906, -0.0298217, -0.0209371)
                                                                                                                            Node {
                                                                                                                                id: joint_717
                                                                                                                                objectName: "joint_717"
                                                                                                                                position: Qt.vector3d(0.00697902, -0.0298219, -0.0209371)
                                                                                                                                Node {
                                                                                                                                    id: joint_718
                                                                                                                                    objectName: "joint_718"
                                                                                                                                    position: Qt.vector3d(0.00697902, -0.0298219, -0.020937)
                                                                                                                                    Node {
                                                                                                                                        id: joint_719
                                                                                                                                        objectName: "joint_719"
                                                                                                                                        position: Qt.vector3d(0.00697902, -0.0298217, -0.0209371)
                                                                                                                                        Node {
                                                                                                                                            id: joint_720
                                                                                                                                            objectName: "joint_720"
                                                                                                                                            position: Qt.vector3d(0.00697902, -0.0298219, -0.020937)
                                                                                                                                            Node {
                                                                                                                                                id: joint_721
                                                                                                                                                objectName: "joint_721"
                                                                                                                                                position: Qt.vector3d(0.00697902, -0.0298218, -0.020937)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_722
                                                                                                                                                    objectName: "joint_722"
                                                                                                                                                    position: Qt.vector3d(0.00697906, -0.0298218, -0.0209371)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_723
                                                                                                                                                        objectName: "joint_723"
                                                                                                                                                        position: Qt.vector3d(0.00697902, -0.0298218, -0.0209371)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_724
                                                                                                                                                            objectName: "joint_724"
                                                                                                                                                            position: Qt.vector3d(0.00697899, -0.0298219, -0.0209371)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_725
                                                                                                                                                                objectName: "joint_725"
                                                                                                                                                                position: Qt.vector3d(0.00697909, -0.0298219, -0.020937)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_726
                                                                                                                                                                    objectName: "joint_726"
                                                                                                                                                                    position: Qt.vector3d(0.00697899, -0.0298217, -0.020937)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_727
                                                                                                                                                                        objectName: "joint_727"
                                                                                                                                                                        position: Qt.vector3d(0.00697906, -0.0298219, -0.0209372)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_728
                                                                                                                                                                            objectName: "joint_728"
                                                                                                                                                                            position: Qt.vector3d(0.00697902, -0.0298219, -0.020937)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_729
                                                                                                                                                                                objectName: "joint_729"
                                                                                                                                                                                position: Qt.vector3d(0.00697906, -0.0298217, -0.0209371)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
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
                                                                                                                    id: joint_730
                                                                                                                    objectName: "joint_730"
                                                                                                                    position: Qt.vector3d(-0.0230807, -0.0625714, -0.088379)
                                                                                                                    Node {
                                                                                                                        id: joint_731
                                                                                                                        objectName: "joint_731"
                                                                                                                        position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                        Node {
                                                                                                                            id: joint_732
                                                                                                                            objectName: "joint_732"
                                                                                                                            position: Qt.vector3d(-0.00107946, -0.0228951, -0.016557)
                                                                                                                            Node {
                                                                                                                                id: joint_733
                                                                                                                                objectName: "joint_733"
                                                                                                                                position: Qt.vector3d(-0.00107946, -0.0228953, -0.016557)
                                                                                                                                Node {
                                                                                                                                    id: joint_734
                                                                                                                                    objectName: "joint_734"
                                                                                                                                    position: Qt.vector3d(-0.00107946, -0.022895, -0.0165571)
                                                                                                                                    Node {
                                                                                                                                        id: joint_735
                                                                                                                                        objectName: "joint_735"
                                                                                                                                        position: Qt.vector3d(-0.00107942, -0.022895, -0.016557)
                                                                                                                                        Node {
                                                                                                                                            id: joint_736
                                                                                                                                            objectName: "joint_736"
                                                                                                                                            position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                                            Node {
                                                                                                                                                id: joint_737
                                                                                                                                                objectName: "joint_737"
                                                                                                                                                position: Qt.vector3d(-0.00107949, -0.0228951, -0.0165571)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_738
                                                                                                                                                    objectName: "joint_738"
                                                                                                                                                    position: Qt.vector3d(-0.00107942, -0.022895, -0.016557)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_739
                                                                                                                                                        objectName: "joint_739"
                                                                                                                                                        position: Qt.vector3d(-0.00107944, -0.0228953, -0.016557)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_740
                                                                                                                                                            objectName: "joint_740"
                                                                                                                                                            position: Qt.vector3d(-0.00107947, -0.022895, -0.016557)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_741
                                                                                                                                                                objectName: "joint_741"
                                                                                                                                                                position: Qt.vector3d(-0.00107946, -0.022895, -0.016557)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_742
                                                                                                                                                                    objectName: "joint_742"
                                                                                                                                                                    position: Qt.vector3d(-0.00107946, -0.0228953, -0.016557)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_743
                                                                                                                                                                        objectName: "joint_743"
                                                                                                                                                                        position: Qt.vector3d(-0.00107946, -0.022895, -0.0165571)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_744
                                                                                                                                                                            objectName: "joint_744"
                                                                                                                                                                            position: Qt.vector3d(-0.00107942, -0.022895, -0.0165569)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_745
                                                                                                                                                                                objectName: "joint_745"
                                                                                                                                                                                position: Qt.vector3d(-0.00107946, -0.0228951, -0.0165571)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_746
                                                                                                                                                                                    objectName: "joint_746"
                                                                                                                                                                                    position: Qt.vector3d(-0.00107946, -0.022895, -0.0165571)
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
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
                                                                                                                    id: joint_747
                                                                                                                    objectName: "joint_747"
                                                                                                                    position: Qt.vector3d(0.0922922, -0.114572, -0.0482241)
                                                                                                                    Node {
                                                                                                                        id: joint_748
                                                                                                                        objectName: "joint_748"
                                                                                                                        position: Qt.vector3d(0.0115341, -0.0143161, -0.00602426)
                                                                                                                        Node {
                                                                                                                            id: joint_749
                                                                                                                            objectName: "joint_749"
                                                                                                                            position: Qt.vector3d(0.0115341, -0.014316, -0.00602426)
                                                                                                                            Node {
                                                                                                                                id: joint_750
                                                                                                                                objectName: "joint_750"
                                                                                                                                position: Qt.vector3d(0.0115341, -0.0143161, -0.00602422)
                                                                                                                                Node {
                                                                                                                                    id: joint_751
                                                                                                                                    objectName: "joint_751"
                                                                                                                                    position: Qt.vector3d(0.0115341, -0.0143156, -0.00602429)
                                                                                                                                    Node {
                                                                                                                                        id: joint_752
                                                                                                                                        objectName: "joint_752"
                                                                                                                                        position: Qt.vector3d(0.0115341, -0.0143161, -0.00602426)
                                                                                                                                        Node {
                                                                                                                                            id: joint_753
                                                                                                                                            objectName: "joint_753"
                                                                                                                                            position: Qt.vector3d(0.0115341, -0.0143161, -0.00602422)
                                                                                                                                            Node {
                                                                                                                                                id: joint_754
                                                                                                                                                objectName: "joint_754"
                                                                                                                                                position: Qt.vector3d(0.0115341, -0.0143157, -0.00602422)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_755
                                                                                                                                                    objectName: "joint_755"
                                                                                                                                                    position: Qt.vector3d(0.0115342, -0.014316, -0.00602433)
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_808
                                                    objectName: "joint_808"
                                                    position: Qt.vector3d(0.00690487, -0.0216375, -0.00979311)
                                                }
                                            }
                                            Node {
                                                id: joint_756
                                                objectName: "joint_756"
                                                position: Qt.vector3d(-0.109057, 0.117897, -0.0960073)
                                                Node {
                                                    id: joint_757
                                                    objectName: "joint_757"
                                                    position: Qt.vector3d(-0.0103572, -0.0324552, -0.0146894)
                                                    Node {
                                                        id: joint_758
                                                        objectName: "joint_758"
                                                        position: Qt.vector3d(-0.0103572, -0.0324557, -0.0146893)
                                                        Node {
                                                            id: joint_759
                                                            objectName: "joint_759"
                                                            position: Qt.vector3d(-0.0103572, -0.0324549, -0.0146893)
                                                            Node {
                                                                id: joint_760
                                                                objectName: "joint_760"
                                                                position: Qt.vector3d(-0.0103572, -0.0324554, -0.0146894)
                                                                Node {
                                                                    id: joint_761
                                                                    objectName: "joint_761"
                                                                    position: Qt.vector3d(-0.0103573, -0.0324552, -0.0146893)
                                                                    Node {
                                                                        id: joint_762
                                                                        objectName: "joint_762"
                                                                        position: Qt.vector3d(-0.0103572, -0.0324552, -0.0146894)
                                                                        Node {
                                                                            id: joint_763
                                                                            objectName: "joint_763"
                                                                            position: Qt.vector3d(-0.0103765, -0.0324435, -0.0147021)
                                                                            Node {
                                                                                id: joint_764
                                                                                objectName: "joint_764"
                                                                                position: Qt.vector3d(-0.0104166, -0.0324181, -0.0147285)
                                                                                Node {
                                                                                    id: joint_765
                                                                                    objectName: "joint_765"
                                                                                    position: Qt.vector3d(-0.0165179, -0.0275642, -0.018541)
                                                                                    Node {
                                                                                        id: joint_766
                                                                                        objectName: "joint_766"
                                                                                        position: Qt.vector3d(-0.0165179, -0.0275645, -0.018541)
                                                                                        Node {
                                                                                            id: joint_767
                                                                                            objectName: "joint_767"
                                                                                            position: Qt.vector3d(-0.0165178, -0.0275642, -0.018541)
                                                                                            Node {
                                                                                                id: joint_768
                                                                                                objectName: "joint_768"
                                                                                                position: Qt.vector3d(-0.0165179, -0.0275642, -0.0185409)
                                                                                                Node {
                                                                                                    id: joint_769
                                                                                                    objectName: "joint_769"
                                                                                                    position: Qt.vector3d(-0.0165178, -0.0275642, -0.0185411)
                                                                                                    Node {
                                                                                                        id: joint_770
                                                                                                        objectName: "joint_770"
                                                                                                        position: Qt.vector3d(-0.0165179, -0.0275642, -0.018541)
                                                                                                        Node {
                                                                                                            id: joint_771
                                                                                                            objectName: "joint_771"
                                                                                                            position: Qt.vector3d(-0.0165179, -0.0275642, -0.018541)
                                                                                                            Node {
                                                                                                                id: joint_772
                                                                                                                objectName: "joint_772"
                                                                                                                position: Qt.vector3d(-0.0165169, -0.0275642, -0.0185415)
                                                                                                                Node {
                                                                                                                    id: joint_773
                                                                                                                    objectName: "joint_773"
                                                                                                                    position: Qt.vector3d(-0.0101001, -0.027871, -0.0223067)
                                                                                                                    Node {
                                                                                                                        id: joint_774
                                                                                                                        objectName: "joint_774"
                                                                                                                        position: Qt.vector3d(-0.0100948, -0.027871, -0.0223095)
                                                                                                                        Node {
                                                                                                                            id: joint_775
                                                                                                                            objectName: "joint_775"
                                                                                                                            position: Qt.vector3d(-0.010092, -0.0278703, -0.0223109)
                                                                                                                            Node {
                                                                                                                                id: joint_776
                                                                                                                                objectName: "joint_776"
                                                                                                                                position: Qt.vector3d(-0.010092, -0.0278707, -0.0223109)
                                                                                                                                Node {
                                                                                                                                    id: joint_777
                                                                                                                                    objectName: "joint_777"
                                                                                                                                    position: Qt.vector3d(-0.010092, -0.0278707, -0.0223109)
                                                                                                                                    Node {
                                                                                                                                        id: joint_778
                                                                                                                                        objectName: "joint_778"
                                                                                                                                        position: Qt.vector3d(-0.0100921, -0.0278703, -0.0223109)
                                                                                                                                        Node {
                                                                                                                                            id: joint_779
                                                                                                                                            objectName: "joint_779"
                                                                                                                                            position: Qt.vector3d(-0.010092, -0.0278707, -0.0223109)
                                                                                                                                            Node {
                                                                                                                                                id: joint_780
                                                                                                                                                objectName: "joint_780"
                                                                                                                                                position: Qt.vector3d(-0.0100921, -0.0278705, -0.0223109)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_781
                                                                                                                                                    objectName: "joint_781"
                                                                                                                                                    position: Qt.vector3d(-0.010092, -0.0278707, -0.0223109)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_782
                                                                                                                                                        objectName: "joint_782"
                                                                                                                                                        position: Qt.vector3d(-0.0100921, -0.0278705, -0.0223109)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_783
                                                                                                                                                            objectName: "joint_783"
                                                                                                                                                            position: Qt.vector3d(-0.010092, -0.0278707, -0.0223109)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_784
                                                                                                                                                                objectName: "joint_784"
                                                                                                                                                                position: Qt.vector3d(-0.0100921, -0.0278705, -0.0223109)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_785
                                                                                                                                                                    objectName: "joint_785"
                                                                                                                                                                    position: Qt.vector3d(-0.010092, -0.0278707, -0.0223109)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_786
                                                                                                                                                                        objectName: "joint_786"
                                                                                                                                                                        position: Qt.vector3d(-0.0100921, -0.0278706, -0.0223109)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_787
                                                                                                                                                                            objectName: "joint_787"
                                                                                                                                                                            position: Qt.vector3d(-0.010092, -0.0278706, -0.0223109)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_788
                                                                                                                                                                                objectName: "joint_788"
                                                                                                                                                                                position: Qt.vector3d(-0.010092, -0.0278706, -0.0223109)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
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
                                                                                                                    id: joint_789
                                                                                                                    objectName: "joint_789"
                                                                                                                    position: Qt.vector3d(-0.00140251, -0.216722, -0.24055)
                                                                                                                    Node {
                                                                                                                        id: joint_790
                                                                                                                        objectName: "joint_790"
                                                                                                                        position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300653)
                                                                                                                        Node {
                                                                                                                            id: joint_791
                                                                                                                            objectName: "joint_791"
                                                                                                                            position: Qt.vector3d(-0.000172172, -0.0270853, -0.0300655)
                                                                                                                            Node {
                                                                                                                                id: joint_792
                                                                                                                                objectName: "joint_792"
                                                                                                                                position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300654)
                                                                                                                                Node {
                                                                                                                                    id: joint_793
                                                                                                                                    objectName: "joint_793"
                                                                                                                                    position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300654)
                                                                                                                                    Node {
                                                                                                                                        id: joint_794
                                                                                                                                        objectName: "joint_794"
                                                                                                                                        position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300654)
                                                                                                                                        Node {
                                                                                                                                            id: joint_795
                                                                                                                                            objectName: "joint_795"
                                                                                                                                            position: Qt.vector3d(-0.000172138, -0.0270853, -0.0300655)
                                                                                                                                            Node {
                                                                                                                                                id: joint_796
                                                                                                                                                objectName: "joint_796"
                                                                                                                                                position: Qt.vector3d(-0.000172138, -0.0270852, -0.0300655)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_797
                                                                                                                                                    objectName: "joint_797"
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
                                                                                                                    id: joint_798
                                                                                                                    objectName: "joint_798"
                                                                                                                    position: Qt.vector3d(-0.0969377, -0.0857266, 0.00571333)
                                                                                                                    Node {
                                                                                                                        id: joint_799
                                                                                                                        objectName: "joint_799"
                                                                                                                        position: Qt.vector3d(-0.012114, -0.0107107, 0.000717538)
                                                                                                                        Node {
                                                                                                                            id: joint_800
                                                                                                                            objectName: "joint_800"
                                                                                                                            position: Qt.vector3d(-0.012114, -0.0107107, 0.00071747)
                                                                                                                            Node {
                                                                                                                                id: joint_801
                                                                                                                                objectName: "joint_801"
                                                                                                                                position: Qt.vector3d(-0.012114, -0.0107109, 0.000717538)
                                                                                                                                Node {
                                                                                                                                    id: joint_802
                                                                                                                                    objectName: "joint_802"
                                                                                                                                    position: Qt.vector3d(-0.012114, -0.0107107, 0.000717504)
                                                                                                                                    Node {
                                                                                                                                        id: joint_803
                                                                                                                                        objectName: "joint_803"
                                                                                                                                        position: Qt.vector3d(-0.012114, -0.0107107, 0.000717504)
                                                                                                                                        Node {
                                                                                                                                            id: joint_804
                                                                                                                                            objectName: "joint_804"
                                                                                                                                            position: Qt.vector3d(-0.0121141, -0.0107106, 0.000717572)
                                                                                                                                            Node {
                                                                                                                                                id: joint_805
                                                                                                                                                objectName: "joint_805"
                                                                                                                                                position: Qt.vector3d(-0.012114, -0.0107107, 0.00071747)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_806
                                                                                                                                                    objectName: "joint_806"
                                                                                                                                                    position: Qt.vector3d(-0.012114, -0.0107107, 0.000717538)
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_809
                                                    objectName: "joint_809"
                                                    position: Qt.vector3d(-0.00690491, -0.0216372, -0.00979296)
                                                }
                                            }
                                        }
                                        Node {
                                            id: shoulder_helper_l
                                            objectName: "shoulder_helper_l"
                                            position: Qt.vector3d(0.0477005, 0.0871983, -1.56164e-05)
                                        }
                                        Node {
                                            id: shoulder_helper_r
                                            objectName: "shoulder_helper_r"
                                            position: Qt.vector3d(-0.0477006, 0.0871985, -1.56164e-05)
                                        }
                                    }
                                    Node {
                                        id: joint_022
                                        objectName: "joint_022"
                                        position: Qt.vector3d(0.031985, 0.299076, -0.123868)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            position: Qt.vector3d(0, 0, -8.51495e-09)
                                            Node {
                                                id: joint_024
                                                objectName: "joint_024"
                                                position: Qt.vector3d(0.141732, -0.0403873, -0.00737471)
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
                                                                position: Qt.vector3d(0.194985, -0.151471, 0.0168634)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.12999, -0.100981, 0.0112423)
                                                                    Node {
                                                                        id: joint_039
                                                                        objectName: "joint_039"
                                                                        position: Qt.vector3d(0.0838137, -0.0527378, 0.00856381)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.0111113, -0.0174445, 0.0259101)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0311309, -0.0475725, 0.0466262)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0261516, -0.0270555, 0.0129761)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.109388, -0.0714263, 0.0407306)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0441593, -0.0331304, 0.00175073)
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
                                                                        position: Qt.vector3d(0.113262, -0.0712673, 0.0115727)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.042938, -0.0322608, 0.000743917)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0357004, -0.0276179, -3.60182e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.103578, -0.0737976, -0.0193173)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0402184, -0.0347573, -9.50268e-05)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0324734, -0.025963, 0.0014313)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0840577, -0.0763521, -0.043212)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0361616, -0.0318523, -0.000800073)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0210096, -0.0170501, 0.000602441)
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
                                                                position: Qt.vector3d(0.103992, -0.0807847, 0.00899384)
                                                            }
                                                            Node {
                                                                id: joint_034
                                                                objectName: "joint_034"
                                                                position: Qt.vector3d(0.168987, -0.131275, 0.014615)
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
                                                        position: Qt.vector3d(0.112655, -0.0876677, 0.000274548)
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
                                                position: Qt.vector3d(0.141733, -0.0403873, -0.00737419)
                                                Node {
                                                    id: joint_042
                                                    objectName: "joint_042"
                                                    position: Qt.vector3d(-0.0539537, 0.07261, 0.0066394)
                                                    Node {
                                                        id: joint_181
                                                        objectName: "joint_181"
                                                        position: Qt.vector3d(0.121522, 0.00399699, 0.0210439)
                                                        Node {
                                                            id: joint_194
                                                            objectName: "joint_194"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_182
                                                        objectName: "joint_182"
                                                        position: Qt.vector3d(-0.00569127, -0.0147509, -0.103358)
                                                        Node {
                                                            id: joint_195
                                                            objectName: "joint_195"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_207
                                                        objectName: "joint_207"
                                                        position: Qt.vector3d(0.061665, -0.0188313, 0.0898346)
                                                        Node {
                                                            id: joint_208
                                                            objectName: "joint_208"
                                                            position: Qt.vector3d(0.0538624, -0.0906773, 0.0589331)
                                                            Node {
                                                                id: joint_214
                                                                objectName: "joint_214"
                                                            }
                                                            Node {
                                                                id: joint_217
                                                                objectName: "joint_217"
                                                                position: Qt.vector3d(0.0288295, -0.0649144, 0.0306717)
                                                                Node {
                                                                    id: joint_218
                                                                    objectName: "joint_218"
                                                                    position: Qt.vector3d(0.00595413, -0.0450856, 0.00594959)
                                                                    Node {
                                                                        id: joint_219
                                                                        objectName: "joint_219"
                                                                        position: Qt.vector3d(0.00260786, -0.0458025, 0.000521711)
                                                                        Node {
                                                                            id: joint_220
                                                                            objectName: "joint_220"
                                                                            position: Qt.vector3d(0.00260789, -0.0458023, 0.000521719)
                                                                            Node {
                                                                                id: joint_221
                                                                                objectName: "joint_221"
                                                                                position: Qt.vector3d(0.00260784, -0.0458023, 0.000521711)
                                                                                Node {
                                                                                    id: joint_222
                                                                                    objectName: "joint_222"
                                                                                    position: Qt.vector3d(0.00260789, -0.0458024, 0.000521711)
                                                                                    Node {
                                                                                        id: joint_223
                                                                                        objectName: "joint_223"
                                                                                        position: Qt.vector3d(0.00260784, -0.0458024, 0.000521702)
                                                                                        Node {
                                                                                            id: joint_224
                                                                                            objectName: "joint_224"
                                                                                            position: Qt.vector3d(0.00260794, -0.0458023, 0.00052166)
                                                                                            Node {
                                                                                                id: joint_225
                                                                                                objectName: "joint_225"
                                                                                                position: Qt.vector3d(0.00260792, -0.0458024, 0.000521677)
                                                                                                Node {
                                                                                                    id: joint_226
                                                                                                    objectName: "joint_226"
                                                                                                    position: Qt.vector3d(0.00260789, -0.0458025, 0.000521668)
                                                                                                    Node {
                                                                                                        id: joint_227
                                                                                                        objectName: "joint_227"
                                                                                                        position: Qt.vector3d(0.00260796, -0.0458021, 0.00052166)
                                                                                                        Node {
                                                                                                            id: joint_228
                                                                                                            objectName: "joint_228"
                                                                                                            position: Qt.vector3d(0.00260792, -0.0458024, 0.000521668)
                                                                                                            Node {
                                                                                                                id: joint_229
                                                                                                                objectName: "joint_229"
                                                                                                                position: Qt.vector3d(0.00260792, -0.0458023, 0.00052166)
                                                                                                                Node {
                                                                                                                    id: joint_230
                                                                                                                    objectName: "joint_230"
                                                                                                                    position: Qt.vector3d(0.00260792, -0.0458024, 0.000521668)
                                                                                                                    Node {
                                                                                                                        id: joint_231
                                                                                                                        objectName: "joint_231"
                                                                                                                        position: Qt.vector3d(0.00260792, -0.0458024, 0.000521668)
                                                                                                                        Node {
                                                                                                                            id: joint_232
                                                                                                                            objectName: "joint_232"
                                                                                                                            position: Qt.vector3d(0.00260789, -0.0458023, 0.00052166)
                                                                                                                            Node {
                                                                                                                                id: joint_233
                                                                                                                                objectName: "joint_233"
                                                                                                                                position: Qt.vector3d(0.00260789, -0.0458025, 0.00052166)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_213
                                                            objectName: "joint_213"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_253
                                                        objectName: "joint_253"
                                                        position: Qt.vector3d(0.153009, -0.00967516, 0.0280759)
                                                        Node {
                                                            id: joint_254
                                                            objectName: "joint_254"
                                                            position: Qt.vector3d(0.0343581, -0.0792411, -0.0195254)
                                                            Node {
                                                                id: joint_255
                                                                objectName: "joint_255"
                                                                position: Qt.vector3d(0.0343581, -0.0792411, -0.0195254)
                                                                Node {
                                                                    id: joint_256
                                                                    objectName: "joint_256"
                                                                    position: Qt.vector3d(0.0302305, -0.0812122, -0.0179862)
                                                                    Node {
                                                                        id: joint_257
                                                                        objectName: "joint_257"
                                                                        position: Qt.vector3d(0.0288, -0.0818952, -0.0174527)
                                                                        Node {
                                                                            id: joint_258
                                                                            objectName: "joint_258"
                                                                            position: Qt.vector3d(0.0279127, -0.0818719, -0.0188634)
                                                                            Node {
                                                                                id: joint_259
                                                                                objectName: "joint_259"
                                                                                position: Qt.vector3d(0.0269714, -0.0818468, -0.0203599)
                                                                                Node {
                                                                                    id: joint_260
                                                                                    objectName: "joint_260"
                                                                                    position: Qt.vector3d(0.0269714, -0.0818465, -0.0203599)
                                                                                    Node {
                                                                                        id: joint_261
                                                                                        objectName: "joint_261"
                                                                                        position: Qt.vector3d(0.0269715, -0.0818468, -0.0203599)
                                                                                        Node {
                                                                                            id: joint_262
                                                                                            objectName: "joint_262"
                                                                                            position: Qt.vector3d(0.02644, -0.0820818, -0.0201006)
                                                                                            Node {
                                                                                                id: joint_263
                                                                                                objectName: "joint_263"
                                                                                                position: Qt.vector3d(0.025937, -0.0823037, -0.0198552)
                                                                                                Node {
                                                                                                    id: joint_264
                                                                                                    objectName: "joint_264"
                                                                                                    position: Qt.vector3d(0.025937, -0.0823039, -0.0198552)
                                                                                                    Node {
                                                                                                        id: joint_265
                                                                                                        objectName: "joint_265"
                                                                                                        position: Qt.vector3d(0.025937, -0.0823037, -0.0198552)
                                                                                                        Node {
                                                                                                            id: joint_266
                                                                                                            objectName: "joint_266"
                                                                                                            position: Qt.vector3d(0.025937, -0.0823039, -0.0198552)
                                                                                                            Node {
                                                                                                                id: joint_267
                                                                                                                objectName: "joint_267"
                                                                                                                position: Qt.vector3d(0.0293426, -0.08223, -0.0139751)
                                                                                                                Node {
                                                                                                                    id: joint_268
                                                                                                                    objectName: "joint_268"
                                                                                                                    position: Qt.vector3d(0.031023, -0.0821938, -0.0110736)
                                                                                                                    Node {
                                                                                                                        id: joint_269
                                                                                                                        objectName: "joint_269"
                                                                                                                        position: Qt.vector3d(0.031023, -0.0821939, -0.0110737)
                                                                                                                        Node {
                                                                                                                            id: joint_270
                                                                                                                            objectName: "joint_270"
                                                                                                                            position: Qt.vector3d(0.0310231, -0.0821938, -0.0110736)
                                                                                                                            Node {
                                                                                                                                id: joint_271
                                                                                                                                objectName: "joint_271"
                                                                                                                                position: Qt.vector3d(0.0310231, -0.0821939, -0.0110736)
                                                                                                                                Node {
                                                                                                                                    id: joint_272
                                                                                                                                    objectName: "joint_272"
                                                                                                                                    position: Qt.vector3d(0.0343473, -0.0813227, 0.00113334)
                                                                                                                                    Node {
                                                                                                                                        id: joint_273
                                                                                                                                        objectName: "joint_273"
                                                                                                                                        position: Qt.vector3d(0.0353079, -0.081071, 0.00466091)
                                                                                                                                        Node {
                                                                                                                                            id: joint_274
                                                                                                                                            objectName: "joint_274"
                                                                                                                                            position: Qt.vector3d(0.035308, -0.081071, 0.00466095)
                                                                                                                                            Node {
                                                                                                                                                id: joint_275
                                                                                                                                                objectName: "joint_275"
                                                                                                                                                position: Qt.vector3d(0.0353079, -0.0810708, 0.00466091)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_276
                                                                                                                                                    objectName: "joint_276"
                                                                                                                                                    position: Qt.vector3d(0.0353078, -0.081071, 0.00466091)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_277
                                                                                                                                                        objectName: "joint_277"
                                                                                                                                                        position: Qt.vector3d(0.035308, -0.081071, 0.00466095)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_278
                                                                                                                                                            objectName: "joint_278"
                                                                                                                                                            position: Qt.vector3d(0.0353079, -0.081071, 0.00466091)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_279
                                                                                                                                                                objectName: "joint_279"
                                                                                                                                                                position: Qt.vector3d(0.0353079, -0.081071, 0.00466095)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_280
                                                                                                                                                                    objectName: "joint_280"
                                                                                                                                                                    position: Qt.vector3d(0.035308, -0.081071, 0.00466091)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_281
                                                                                                                                                                        objectName: "joint_281"
                                                                                                                                                                        position: Qt.vector3d(0.0353079, -0.081071, 0.00466091)
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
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
                                                                                            position: Qt.vector3d(0.0566404, -0.40723, -0.26866)
                                                                                            Node {
                                                                                                id: joint_283
                                                                                                objectName: "joint_283"
                                                                                                position: Qt.vector3d(0.0396647, -0.0957165, -0.0254549)
                                                                                                Node {
                                                                                                    id: joint_284
                                                                                                    objectName: "joint_284"
                                                                                                    position: Qt.vector3d(0.0396647, -0.0957165, -0.0254548)
                                                                                                    Node {
                                                                                                        id: joint_285
                                                                                                        objectName: "joint_285"
                                                                                                        position: Qt.vector3d(0.0396647, -0.0957165, -0.0254548)
                                                                                                        Node {
                                                                                                            id: joint_286
                                                                                                            objectName: "joint_286"
                                                                                                            position: Qt.vector3d(0.0396647, -0.0957167, -0.025455)
                                                                                                            Node {
                                                                                                                id: joint_287
                                                                                                                objectName: "joint_287"
                                                                                                                position: Qt.vector3d(0.0360046, -0.100178, -0.00681319)
                                                                                                                Node {
                                                                                                                    id: joint_288
                                                                                                                    objectName: "joint_288"
                                                                                                                    position: Qt.vector3d(0.0359608, -0.100231, -0.00658934)
                                                                                                                    Node {
                                                                                                                        id: joint_289
                                                                                                                        objectName: "joint_289"
                                                                                                                        position: Qt.vector3d(0.0359609, -0.100231, -0.00658928)
                                                                                                                        Node {
                                                                                                                            id: joint_290
                                                                                                                            objectName: "joint_290"
                                                                                                                            position: Qt.vector3d(0.0359608, -0.100231, -0.00658934)
                                                                                                                            Node {
                                                                                                                                id: joint_291
                                                                                                                                objectName: "joint_291"
                                                                                                                                position: Qt.vector3d(0.042849, -0.0964251, 0.0154551)
                                                                                                                                Node {
                                                                                                                                    id: joint_292
                                                                                                                                    objectName: "joint_292"
                                                                                                                                    position: Qt.vector3d(0.0429772, -0.0963544, 0.0158651)
                                                                                                                                    Node {
                                                                                                                                        id: joint_293
                                                                                                                                        objectName: "joint_293"
                                                                                                                                        position: Qt.vector3d(0.0429771, -0.0963544, 0.0158651)
                                                                                                                                        Node {
                                                                                                                                            id: joint_294
                                                                                                                                            objectName: "joint_294"
                                                                                                                                            position: Qt.vector3d(0.0429772, -0.0963544, 0.0158651)
                                                                                                                                            Node {
                                                                                                                                                id: joint_295
                                                                                                                                                objectName: "joint_295"
                                                                                                                                                position: Qt.vector3d(0.0429771, -0.0963544, 0.0158651)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_296
                                                                                                                                                    objectName: "joint_296"
                                                                                                                                                    position: Qt.vector3d(0.0429772, -0.0963543, 0.0158652)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_297
                                                                                                                                                        objectName: "joint_297"
                                                                                                                                                        position: Qt.vector3d(0.0429771, -0.0963544, 0.0158651)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_298
                                                                                                                                                            objectName: "joint_298"
                                                                                                                                                            position: Qt.vector3d(0.0429771, -0.0963543, 0.0158651)
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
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
                                                                    id: joint_527
                                                                    objectName: "joint_527"
                                                                    position: Qt.vector3d(0.0205641, -0.0177435, -0.0429712)
                                                                    Node {
                                                                        id: joint_528
                                                                        objectName: "joint_528"
                                                                        position: Qt.vector3d(0.0163645, -0.0303263, -0.0117439)
                                                                        Node {
                                                                            id: joint_529
                                                                            objectName: "joint_529"
                                                                            position: Qt.vector3d(0.0163646, -0.0303263, -0.011744)
                                                                            Node {
                                                                                id: joint_530
                                                                                objectName: "joint_530"
                                                                                position: Qt.vector3d(0.0163645, -0.0303263, -0.011744)
                                                                                Node {
                                                                                    id: joint_531
                                                                                    objectName: "joint_531"
                                                                                    position: Qt.vector3d(0.0163645, -0.0303263, -0.011744)
                                                                                    Node {
                                                                                        id: joint_532
                                                                                        objectName: "joint_532"
                                                                                        position: Qt.vector3d(0.0163645, -0.0303262, -0.0117439)
                                                                                        Node {
                                                                                            id: joint_533
                                                                                            objectName: "joint_533"
                                                                                            position: Qt.vector3d(0.0163646, -0.0303263, -0.0117439)
                                                                                            Node {
                                                                                                id: joint_534
                                                                                                objectName: "joint_534"
                                                                                                position: Qt.vector3d(0.0163645, -0.0303266, -0.0117439)
                                                                                                Node {
                                                                                                    id: joint_535
                                                                                                    objectName: "joint_535"
                                                                                                    position: Qt.vector3d(0.0163645, -0.030326, -0.0117439)
                                                                                                }
                                                                                                Node {
                                                                                                    id: joint_817
                                                                                                    objectName: "joint_817"
                                                                                                }
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_816
                                                                                                objectName: "joint_816"
                                                                                            }
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_815
                                                                                            objectName: "joint_815"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_814
                                                                                        objectName: "joint_814"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_813
                                                                                    objectName: "joint_813"
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_812
                                                                                objectName: "joint_812"
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_811
                                                                            objectName: "joint_811"
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_810
                                                                        objectName: "joint_810"
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_545
                                                            objectName: "joint_545"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_299
                                                        objectName: "joint_299"
                                                        position: Qt.vector3d(0.0379424, -0.0237231, -0.0906267)
                                                        Node {
                                                            id: joint_300
                                                            objectName: "joint_300"
                                                            position: Qt.vector3d(0.0195656, -0.0975631, -0.0210545)
                                                            Node {
                                                                id: joint_301
                                                                objectName: "joint_301"
                                                                position: Qt.vector3d(0.0195656, -0.0975628, -0.0210545)
                                                                Node {
                                                                    id: joint_302
                                                                    objectName: "joint_302"
                                                                    position: Qt.vector3d(0.0195656, -0.0975635, -0.0210545)
                                                                    Node {
                                                                        id: joint_303
                                                                        objectName: "joint_303"
                                                                        position: Qt.vector3d(0.0207498, -0.0961167, -0.0248297)
                                                                        Node {
                                                                            id: joint_304
                                                                            objectName: "joint_304"
                                                                            position: Qt.vector3d(0.0246908, -0.0913056, -0.0373943)
                                                                            Node {
                                                                                id: joint_305
                                                                                objectName: "joint_305"
                                                                                position: Qt.vector3d(0.0246908, -0.0913052, -0.0373944)
                                                                                Node {
                                                                                    id: joint_306
                                                                                    objectName: "joint_306"
                                                                                    position: Qt.vector3d(0.0246908, -0.0913056, -0.0373943)
                                                                                    Node {
                                                                                        id: joint_307
                                                                                        objectName: "joint_307"
                                                                                        position: Qt.vector3d(0.031027, -0.0850534, -0.0456764)
                                                                                        Node {
                                                                                            id: joint_308
                                                                                            objectName: "joint_308"
                                                                                            position: Qt.vector3d(0.0336654, -0.0824499, -0.0491249)
                                                                                            Node {
                                                                                                id: joint_309
                                                                                                objectName: "joint_309"
                                                                                                position: Qt.vector3d(0.0336654, -0.0824502, -0.0491249)
                                                                                                Node {
                                                                                                    id: joint_310
                                                                                                    objectName: "joint_310"
                                                                                                    position: Qt.vector3d(0.0336654, -0.0824502, -0.0491249)
                                                                                                    Node {
                                                                                                        id: joint_311
                                                                                                        objectName: "joint_311"
                                                                                                        position: Qt.vector3d(0.032002, -0.0883462, -0.0382395)
                                                                                                        Node {
                                                                                                            id: joint_312
                                                                                                            objectName: "joint_312"
                                                                                                            position: Qt.vector3d(0.031435, -0.0903563, -0.0345291)
                                                                                                            Node {
                                                                                                                id: joint_313
                                                                                                                objectName: "joint_313"
                                                                                                                position: Qt.vector3d(0.031435, -0.0903561, -0.034529)
                                                                                                                Node {
                                                                                                                    id: joint_314
                                                                                                                    objectName: "joint_314"
                                                                                                                    position: Qt.vector3d(0.031435, -0.0903561, -0.034529)
                                                                                                                    Node {
                                                                                                                        id: joint_315
                                                                                                                        objectName: "joint_315"
                                                                                                                        position: Qt.vector3d(0.0277835, -0.0939559, -0.02513)
                                                                                                                        Node {
                                                                                                                            id: joint_316
                                                                                                                            objectName: "joint_316"
                                                                                                                            position: Qt.vector3d(0.0241682, -0.09752, -0.015824)
                                                                                                                            Node {
                                                                                                                                id: joint_317
                                                                                                                                objectName: "joint_317"
                                                                                                                                position: Qt.vector3d(0.0241681, -0.0975202, -0.0158239)
                                                                                                                                Node {
                                                                                                                                    id: joint_318
                                                                                                                                    objectName: "joint_318"
                                                                                                                                    position: Qt.vector3d(0.0241682, -0.0975199, -0.015824)
                                                                                                                                    Node {
                                                                                                                                        id: joint_319
                                                                                                                                        objectName: "joint_319"
                                                                                                                                        position: Qt.vector3d(0.0241682, -0.09752, -0.0158239)
                                                                                                                                        Node {
                                                                                                                                            id: joint_320
                                                                                                                                            objectName: "joint_320"
                                                                                                                                            position: Qt.vector3d(0.024168, -0.09752, -0.015824)
                                                                                                                                            Node {
                                                                                                                                                id: joint_321
                                                                                                                                                objectName: "joint_321"
                                                                                                                                                position: Qt.vector3d(0.0241682, -0.09752, -0.015824)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_322
                                                                                                                                                    objectName: "joint_322"
                                                                                                                                                    position: Qt.vector3d(0.0241681, -0.09752, -0.015824)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_323
                                                                                                                                                        objectName: "joint_323"
                                                                                                                                                        position: Qt.vector3d(0.0241682, -0.09752, -0.015824)
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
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
                                                                                        position: Qt.vector3d(0.0366408, -0.343522, -0.247443)
                                                                                        Node {
                                                                                            id: joint_325
                                                                                            objectName: "joint_325"
                                                                                            position: Qt.vector3d(0.0211227, -0.101138, -0.0500277)
                                                                                            Node {
                                                                                                id: joint_326
                                                                                                objectName: "joint_326"
                                                                                                position: Qt.vector3d(0.0211227, -0.101138, -0.0500276)
                                                                                                Node {
                                                                                                    id: joint_327
                                                                                                    objectName: "joint_327"
                                                                                                    position: Qt.vector3d(0.0211227, -0.101138, -0.0500278)
                                                                                                    Node {
                                                                                                        id: joint_328
                                                                                                        objectName: "joint_328"
                                                                                                        position: Qt.vector3d(0.0211227, -0.101138, -0.0500277)
                                                                                                        Node {
                                                                                                            id: joint_329
                                                                                                            objectName: "joint_329"
                                                                                                            position: Qt.vector3d(0.0211227, -0.101138, -0.0500277)
                                                                                                            Node {
                                                                                                                id: joint_330
                                                                                                                objectName: "joint_330"
                                                                                                                position: Qt.vector3d(0.0211227, -0.101138, -0.0500277)
                                                                                                                Node {
                                                                                                                    id: joint_331
                                                                                                                    objectName: "joint_331"
                                                                                                                    position: Qt.vector3d(0.0211227, -0.101138, -0.0500276)
                                                                                                                    Node {
                                                                                                                        id: joint_332
                                                                                                                        objectName: "joint_332"
                                                                                                                        position: Qt.vector3d(0.0211226, -0.101138, -0.0500277)
                                                                                                                    }
                                                                                                                }
                                                                                                            }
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
                                                                            position: Qt.vector3d(0.043194, -0.314501, -0.119898)
                                                                            Node {
                                                                                id: joint_414
                                                                                objectName: "joint_414"
                                                                                position: Qt.vector3d(0.0251096, -0.0848165, -0.048392)
                                                                                Node {
                                                                                    id: joint_415
                                                                                    objectName: "joint_415"
                                                                                    position: Qt.vector3d(0.0251096, -0.0848167, -0.048392)
                                                                                    Node {
                                                                                        id: joint_416
                                                                                        objectName: "joint_416"
                                                                                        position: Qt.vector3d(0.0251096, -0.0848167, -0.0483921)
                                                                                        Node {
                                                                                            id: joint_417
                                                                                            objectName: "joint_417"
                                                                                            position: Qt.vector3d(0.0244503, -0.0856122, -0.0470982)
                                                                                            Node {
                                                                                                id: joint_418
                                                                                                objectName: "joint_418"
                                                                                                position: Qt.vector3d(0.0195026, -0.0915857, -0.0373878)
                                                                                                Node {
                                                                                                    id: joint_419
                                                                                                    objectName: "joint_419"
                                                                                                    position: Qt.vector3d(0.0195026, -0.0915857, -0.0373878)
                                                                                                    Node {
                                                                                                        id: joint_420
                                                                                                        objectName: "joint_420"
                                                                                                        position: Qt.vector3d(0.0195026, -0.0915856, -0.0373878)
                                                                                                        Node {
                                                                                                            id: joint_421
                                                                                                            objectName: "joint_421"
                                                                                                            position: Qt.vector3d(0.0195026, -0.0915856, -0.0373878)
                                                                                                            Node {
                                                                                                                id: joint_422
                                                                                                                objectName: "joint_422"
                                                                                                                position: Qt.vector3d(0.0149808, -0.0965667, -0.0247496)
                                                                                                                Node {
                                                                                                                    id: joint_423
                                                                                                                    objectName: "joint_423"
                                                                                                                    position: Qt.vector3d(0.0148913, -0.0966651, -0.0244996)
                                                                                                                    Node {
                                                                                                                        id: joint_424
                                                                                                                        objectName: "joint_424"
                                                                                                                        position: Qt.vector3d(0.0148913, -0.0966652, -0.0244996)
                                                                                                                        Node {
                                                                                                                            id: joint_425
                                                                                                                            objectName: "joint_425"
                                                                                                                            position: Qt.vector3d(0.0148913, -0.096665, -0.0244996)
                                                                                                                            Node {
                                                                                                                                id: joint_426
                                                                                                                                objectName: "joint_426"
                                                                                                                                position: Qt.vector3d(0.0148913, -0.0966651, -0.0244995)
                                                                                                                                Node {
                                                                                                                                    id: joint_427
                                                                                                                                    objectName: "joint_427"
                                                                                                                                    position: Qt.vector3d(0.0148913, -0.0966652, -0.0244996)
                                                                                                                                    Node {
                                                                                                                                        id: joint_428
                                                                                                                                        objectName: "joint_428"
                                                                                                                                        position: Qt.vector3d(0.0148913, -0.0966651, -0.0244995)
                                                                                                                                        Node {
                                                                                                                                            id: joint_429
                                                                                                                                            objectName: "joint_429"
                                                                                                                                            position: Qt.vector3d(0.0148913, -0.0966651, -0.0244996)
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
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
                                                                                id: joint_430
                                                                                objectName: "joint_430"
                                                                                position: Qt.vector3d(0.215102, -0.347903, -0.0878424)
                                                                                Node {
                                                                                    id: joint_431
                                                                                    objectName: "joint_431"
                                                                                    position: Qt.vector3d(0.0349152, -0.122837, -0.0291643)
                                                                                    Node {
                                                                                        id: joint_432
                                                                                        objectName: "joint_432"
                                                                                        position: Qt.vector3d(0.0349152, -0.122837, -0.0291643)
                                                                                        Node {
                                                                                            id: joint_433
                                                                                            objectName: "joint_433"
                                                                                            position: Qt.vector3d(0.0349152, -0.122837, -0.0291644)
                                                                                            Node {
                                                                                                id: joint_434
                                                                                                objectName: "joint_434"
                                                                                                position: Qt.vector3d(0.0347446, -0.123408, -0.025598)
                                                                                                Node {
                                                                                                    id: joint_435
                                                                                                    objectName: "joint_435"
                                                                                                    position: Qt.vector3d(0.0338744, -0.126319, -0.00738668)
                                                                                                    Node {
                                                                                                        id: joint_436
                                                                                                        objectName: "joint_436"
                                                                                                        position: Qt.vector3d(0.0338743, -0.12632, -0.00738668)
                                                                                                        Node {
                                                                                                            id: joint_437
                                                                                                            objectName: "joint_437"
                                                                                                            position: Qt.vector3d(0.0338744, -0.12632, -0.00738668)
                                                                                                            Node {
                                                                                                                id: joint_438
                                                                                                                objectName: "joint_438"
                                                                                                                position: Qt.vector3d(0.0338743, -0.12632, -0.00738668)
                                                                                                                Node {
                                                                                                                    id: joint_439
                                                                                                                    objectName: "joint_439"
                                                                                                                    position: Qt.vector3d(0.0338744, -0.12632, -0.00738662)
                                                                                                                    Node {
                                                                                                                        id: joint_440
                                                                                                                        objectName: "joint_440"
                                                                                                                        position: Qt.vector3d(0.0338744, -0.126319, -0.00738682)
                                                                                                                        Node {
                                                                                                                            id: joint_441
                                                                                                                            objectName: "joint_441"
                                                                                                                            position: Qt.vector3d(0.0338742, -0.12632, -0.00738662)
                                                                                                                            Node {
                                                                                                                                id: joint_442
                                                                                                                                objectName: "joint_442"
                                                                                                                                position: Qt.vector3d(0.0338744, -0.12632, -0.00738675)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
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
                                                                                position: Qt.vector3d(-0.0180728, -0.316281, -0.22888)
                                                                                Node {
                                                                                    id: joint_444
                                                                                    objectName: "joint_444"
                                                                                    position: Qt.vector3d(0.0117642, -0.0747952, -0.0394918)
                                                                                    Node {
                                                                                        id: joint_445
                                                                                        objectName: "joint_445"
                                                                                        position: Qt.vector3d(0.0117642, -0.0747952, -0.0394917)
                                                                                        Node {
                                                                                            id: joint_446
                                                                                            objectName: "joint_446"
                                                                                            position: Qt.vector3d(0.0117642, -0.074795, -0.0394919)
                                                                                            Node {
                                                                                                id: joint_447
                                                                                                objectName: "joint_447"
                                                                                                position: Qt.vector3d(0.0117642, -0.0747952, -0.0394917)
                                                                                                Node {
                                                                                                    id: joint_448
                                                                                                    objectName: "joint_448"
                                                                                                    position: Qt.vector3d(-0.000873566, -0.0800366, -0.0292042)
                                                                                                    Node {
                                                                                                        id: joint_449
                                                                                                        objectName: "joint_449"
                                                                                                        position: Qt.vector3d(-0.00228933, -0.0806236, -0.0280516)
                                                                                                        Node {
                                                                                                            id: joint_450
                                                                                                            objectName: "joint_450"
                                                                                                            position: Qt.vector3d(-0.00228936, -0.0806236, -0.0280516)
                                                                                                            Node {
                                                                                                                id: joint_451
                                                                                                                objectName: "joint_451"
                                                                                                                position: Qt.vector3d(-0.00228936, -0.0806237, -0.0280516)
                                                                                                                Node {
                                                                                                                    id: joint_452
                                                                                                                    objectName: "joint_452"
                                                                                                                    position: Qt.vector3d(-0.0022894, -0.0806236, -0.0280517)
                                                                                                                    Node {
                                                                                                                        id: joint_453
                                                                                                                        objectName: "joint_453"
                                                                                                                        position: Qt.vector3d(-0.00228936, -0.0806237, -0.0280516)
                                                                                                                        Node {
                                                                                                                            id: joint_454
                                                                                                                            objectName: "joint_454"
                                                                                                                            position: Qt.vector3d(-0.00228936, -0.0806237, -0.0280516)
                                                                                                                            Node {
                                                                                                                                id: joint_455
                                                                                                                                objectName: "joint_455"
                                                                                                                                position: Qt.vector3d(-0.00228936, -0.0806236, -0.0280516)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_546
                                                            objectName: "joint_546"
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_040
                                        objectName: "joint_040"
                                        position: Qt.vector3d(0.138079, 0.222431, 0.0439741)
                                    }
                                    Node {
                                        id: joint_056
                                        objectName: "joint_056"
                                        position: Qt.vector3d(-0.0319854, 0.299076, -0.123868)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            position: Qt.vector3d(0, 0, -8.51495e-09)
                                            Node {
                                                id: joint_058
                                                objectName: "joint_058"
                                                position: Qt.vector3d(-0.141732, -0.0403873, -0.0073747)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_061
                                                        objectName: "joint_061"
                                                        position: Qt.vector3d(-0.211228, -0.164377, 0.000514763)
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
                                                                        position: Qt.vector3d(-0.0838136, -0.0527378, 0.00856381)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.0111111, -0.0174445, 0.02591)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0311309, -0.0475725, 0.0466262)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0261516, -0.0270556, 0.0129761)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.109388, -0.0714263, 0.0407306)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0441593, -0.0331305, 0.00175073)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0293124, -0.023243, 0.00238668)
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
                                                                            position: Qt.vector3d(-0.0429379, -0.032261, 0.000743917)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0357003, -0.0276179, -3.60608e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.103578, -0.0737976, -0.0193173)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0402182, -0.0347573, -9.50439e-05)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0324735, -0.025963, 0.00143131)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0840577, -0.0763521, -0.043212)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0361615, -0.0318523, -0.000800065)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0210097, -0.0170501, 0.00060245)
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
                                                                position: Qt.vector3d(-0.103992, -0.0807847, 0.00899386)
                                                            }
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(-0.168987, -0.131275, 0.014615)
                                                            }
                                                            Node {
                                                                id: joint_069
                                                                objectName: "joint_069"
                                                                position: Qt.vector3d(-0.233983, -0.181765, 0.0202362)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.140818, -0.109585, 0.000343221)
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
                                                        position: Qt.vector3d(-0.253473, -0.197252, 0.0006177)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_075
                                                objectName: "joint_075"
                                                position: Qt.vector3d(-0.141732, -0.0403873, -0.00737472)
                                                Node {
                                                    id: joint_076
                                                    objectName: "joint_076"
                                                    position: Qt.vector3d(0.0539536, 0.07261, 0.00663945)
                                                    Node {
                                                        id: joint_183
                                                        objectName: "joint_183"
                                                        position: Qt.vector3d(-0.121523, 0.00399617, 0.021043)
                                                        Node {
                                                            id: joint_196
                                                            objectName: "joint_196"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_184
                                                        objectName: "joint_184"
                                                        position: Qt.vector3d(0.0056907, -0.014752, -0.103357)
                                                        Node {
                                                            id: joint_197
                                                            objectName: "joint_197"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_209
                                                        objectName: "joint_209"
                                                        position: Qt.vector3d(-0.0616652, -0.0188296, 0.0898346)
                                                        Node {
                                                            id: joint_210
                                                            objectName: "joint_210"
                                                            position: Qt.vector3d(-0.0538621, -0.0906786, 0.0589326)
                                                            Node {
                                                                id: joint_216
                                                                objectName: "joint_216"
                                                            }
                                                            Node {
                                                                id: joint_234
                                                                objectName: "joint_234"
                                                                position: Qt.vector3d(-0.0288297, -0.0649158, 0.0306717)
                                                                Node {
                                                                    id: joint_235
                                                                    objectName: "joint_235"
                                                                    position: Qt.vector3d(-0.00595398, -0.0450856, 0.00594945)
                                                                    Node {
                                                                        id: joint_236
                                                                        objectName: "joint_236"
                                                                        position: Qt.vector3d(-0.00260784, -0.0458023, 0.000521702)
                                                                        Node {
                                                                            id: joint_237
                                                                            objectName: "joint_237"
                                                                            position: Qt.vector3d(-0.00260789, -0.0458023, 0.000521702)
                                                                            Node {
                                                                                id: joint_238
                                                                                objectName: "joint_238"
                                                                                position: Qt.vector3d(-0.00260786, -0.0458024, 0.000521711)
                                                                                Node {
                                                                                    id: joint_239
                                                                                    objectName: "joint_239"
                                                                                    position: Qt.vector3d(-0.00260789, -0.0458021, 0.000521702)
                                                                                    Node {
                                                                                        id: joint_240
                                                                                        objectName: "joint_240"
                                                                                        position: Qt.vector3d(-0.00260787, -0.0458021, 0.000521702)
                                                                                        Node {
                                                                                            id: joint_241
                                                                                            objectName: "joint_241"
                                                                                            position: Qt.vector3d(-0.00260786, -0.0458023, 0.0005216)
                                                                                            Node {
                                                                                                id: joint_242
                                                                                                objectName: "joint_242"
                                                                                                position: Qt.vector3d(-0.00260786, -0.0458024, 0.0005216)
                                                                                                Node {
                                                                                                    id: joint_243
                                                                                                    objectName: "joint_243"
                                                                                                    position: Qt.vector3d(-0.00260786, -0.0458021, 0.0005216)
                                                                                                    Node {
                                                                                                        id: joint_244
                                                                                                        objectName: "joint_244"
                                                                                                        position: Qt.vector3d(-0.00260786, -0.0458024, 0.0005216)
                                                                                                        Node {
                                                                                                            id: joint_245
                                                                                                            objectName: "joint_245"
                                                                                                            position: Qt.vector3d(-0.00260786, -0.0458021, 0.000521592)
                                                                                                            Node {
                                                                                                                id: joint_246
                                                                                                                objectName: "joint_246"
                                                                                                                position: Qt.vector3d(-0.00260786, -0.0458023, 0.000521609)
                                                                                                                Node {
                                                                                                                    id: joint_247
                                                                                                                    objectName: "joint_247"
                                                                                                                    position: Qt.vector3d(-0.00260786, -0.0458024, 0.0005216)
                                                                                                                    Node {
                                                                                                                        id: joint_248
                                                                                                                        objectName: "joint_248"
                                                                                                                        position: Qt.vector3d(-0.00260786, -0.0458021, 0.0005216)
                                                                                                                        Node {
                                                                                                                            id: joint_249
                                                                                                                            objectName: "joint_249"
                                                                                                                            position: Qt.vector3d(-0.00260782, -0.0458023, 0.000521609)
                                                                                                                            Node {
                                                                                                                                id: joint_250
                                                                                                                                objectName: "joint_250"
                                                                                                                                position: Qt.vector3d(-0.00260786, -0.0458024, 0.0005216)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_215
                                                            objectName: "joint_215"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_333
                                                        objectName: "joint_333"
                                                        position: Qt.vector3d(-0.15301, -0.00967489, 0.0280751)
                                                        Node {
                                                            id: joint_334
                                                            objectName: "joint_334"
                                                            position: Qt.vector3d(-0.0343577, -0.0792413, -0.0195252)
                                                            Node {
                                                                id: joint_335
                                                                objectName: "joint_335"
                                                                position: Qt.vector3d(-0.0343578, -0.0792411, -0.0195252)
                                                                Node {
                                                                    id: joint_336
                                                                    objectName: "joint_336"
                                                                    position: Qt.vector3d(-0.0302306, -0.0812122, -0.0179861)
                                                                    Node {
                                                                        id: joint_337
                                                                        objectName: "joint_337"
                                                                        position: Qt.vector3d(-0.0288003, -0.0818953, -0.0174527)
                                                                        Node {
                                                                            id: joint_338
                                                                            objectName: "joint_338"
                                                                            position: Qt.vector3d(-0.0279128, -0.0818717, -0.0188635)
                                                                            Node {
                                                                                id: joint_339
                                                                                objectName: "joint_339"
                                                                                position: Qt.vector3d(-0.0269714, -0.0818468, -0.02036)
                                                                                Node {
                                                                                    id: joint_340
                                                                                    objectName: "joint_340"
                                                                                    position: Qt.vector3d(-0.0269713, -0.0818469, -0.0203601)
                                                                                    Node {
                                                                                        id: joint_341
                                                                                        objectName: "joint_341"
                                                                                        position: Qt.vector3d(-0.0269713, -0.0818465, -0.0203601)
                                                                                        Node {
                                                                                            id: joint_342
                                                                                            objectName: "joint_342"
                                                                                            position: Qt.vector3d(-0.02644, -0.0820817, -0.0201007)
                                                                                            Node {
                                                                                                id: joint_343
                                                                                                objectName: "joint_343"
                                                                                                position: Qt.vector3d(-0.0259369, -0.0823037, -0.0198553)
                                                                                                Node {
                                                                                                    id: joint_344
                                                                                                    objectName: "joint_344"
                                                                                                    position: Qt.vector3d(-0.025937, -0.0823039, -0.0198552)
                                                                                                    Node {
                                                                                                        id: joint_345
                                                                                                        objectName: "joint_345"
                                                                                                        position: Qt.vector3d(-0.0259369, -0.0823037, -0.0198553)
                                                                                                        Node {
                                                                                                            id: joint_346
                                                                                                            objectName: "joint_346"
                                                                                                            position: Qt.vector3d(-0.0259369, -0.0823039, -0.0198552)
                                                                                                            Node {
                                                                                                                id: joint_347
                                                                                                                objectName: "joint_347"
                                                                                                                position: Qt.vector3d(-0.0293427, -0.08223, -0.0139751)
                                                                                                                Node {
                                                                                                                    id: joint_348
                                                                                                                    objectName: "joint_348"
                                                                                                                    position: Qt.vector3d(-0.031023, -0.0821939, -0.0110738)
                                                                                                                    Node {
                                                                                                                        id: joint_349
                                                                                                                        objectName: "joint_349"
                                                                                                                        position: Qt.vector3d(-0.031023, -0.0821938, -0.0110738)
                                                                                                                        Node {
                                                                                                                            id: joint_350
                                                                                                                            objectName: "joint_350"
                                                                                                                            position: Qt.vector3d(-0.0310231, -0.0821939, -0.0110738)
                                                                                                                            Node {
                                                                                                                                id: joint_351
                                                                                                                                objectName: "joint_351"
                                                                                                                                position: Qt.vector3d(-0.031023, -0.0821939, -0.0110738)
                                                                                                                                Node {
                                                                                                                                    id: joint_352
                                                                                                                                    objectName: "joint_352"
                                                                                                                                    position: Qt.vector3d(-0.0343473, -0.0813227, 0.00113351)
                                                                                                                                    Node {
                                                                                                                                        id: joint_353
                                                                                                                                        objectName: "joint_353"
                                                                                                                                        position: Qt.vector3d(-0.035308, -0.081071, 0.00466081)
                                                                                                                                        Node {
                                                                                                                                            id: joint_354
                                                                                                                                            objectName: "joint_354"
                                                                                                                                            position: Qt.vector3d(-0.0353079, -0.0810709, 0.00466074)
                                                                                                                                            Node {
                                                                                                                                                id: joint_355
                                                                                                                                                objectName: "joint_355"
                                                                                                                                                position: Qt.vector3d(-0.0353079, -0.081071, 0.00466074)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_356
                                                                                                                                                    objectName: "joint_356"
                                                                                                                                                    position: Qt.vector3d(-0.0353078, -0.081071, 0.00466078)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_357
                                                                                                                                                        objectName: "joint_357"
                                                                                                                                                        position: Qt.vector3d(-0.035308, -0.081071, 0.00466078)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_358
                                                                                                                                                            objectName: "joint_358"
                                                                                                                                                            position: Qt.vector3d(-0.0353079, -0.0810711, 0.00466078)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_359
                                                                                                                                                                objectName: "joint_359"
                                                                                                                                                                position: Qt.vector3d(-0.0353079, -0.0810709, 0.00466078)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_360
                                                                                                                                                                    objectName: "joint_360"
                                                                                                                                                                    position: Qt.vector3d(-0.0353077, -0.081071, 0.00466078)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_361
                                                                                                                                                                        objectName: "joint_361"
                                                                                                                                                                        position: Qt.vector3d(-0.0353081, -0.081071, 0.00466078)
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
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
                                                                                            id: joint_362
                                                                                            objectName: "joint_362"
                                                                                            position: Qt.vector3d(-0.0566388, -0.407229, -0.268661)
                                                                                            Node {
                                                                                                id: joint_363
                                                                                                objectName: "joint_363"
                                                                                                position: Qt.vector3d(-0.0396646, -0.0957166, -0.025455)
                                                                                                Node {
                                                                                                    id: joint_364
                                                                                                    objectName: "joint_364"
                                                                                                    position: Qt.vector3d(-0.0396645, -0.0957165, -0.025455)
                                                                                                    Node {
                                                                                                        id: joint_365
                                                                                                        objectName: "joint_365"
                                                                                                        position: Qt.vector3d(-0.0396645, -0.0957166, -0.0254551)
                                                                                                        Node {
                                                                                                            id: joint_366
                                                                                                            objectName: "joint_366"
                                                                                                            position: Qt.vector3d(-0.0396646, -0.0957167, -0.025455)
                                                                                                            Node {
                                                                                                                id: joint_367
                                                                                                                objectName: "joint_367"
                                                                                                                position: Qt.vector3d(-0.0360048, -0.100178, -0.00681346)
                                                                                                                Node {
                                                                                                                    id: joint_368
                                                                                                                    objectName: "joint_368"
                                                                                                                    position: Qt.vector3d(-0.0359609, -0.100231, -0.00658948)
                                                                                                                    Node {
                                                                                                                        id: joint_369
                                                                                                                        objectName: "joint_369"
                                                                                                                        position: Qt.vector3d(-0.0359609, -0.100231, -0.00658948)
                                                                                                                        Node {
                                                                                                                            id: joint_370
                                                                                                                            objectName: "joint_370"
                                                                                                                            position: Qt.vector3d(-0.0359609, -0.100231, -0.00658948)
                                                                                                                            Node {
                                                                                                                                id: joint_371
                                                                                                                                objectName: "joint_371"
                                                                                                                                position: Qt.vector3d(-0.042849, -0.0964252, 0.0154548)
                                                                                                                                Node {
                                                                                                                                    id: joint_372
                                                                                                                                    objectName: "joint_372"
                                                                                                                                    position: Qt.vector3d(-0.0429771, -0.0963544, 0.0158648)
                                                                                                                                    Node {
                                                                                                                                        id: joint_373
                                                                                                                                        objectName: "joint_373"
                                                                                                                                        position: Qt.vector3d(-0.0429772, -0.0963544, 0.0158649)
                                                                                                                                        Node {
                                                                                                                                            id: joint_374
                                                                                                                                            objectName: "joint_374"
                                                                                                                                            position: Qt.vector3d(-0.0429771, -0.0963544, 0.0158648)
                                                                                                                                            Node {
                                                                                                                                                id: joint_375
                                                                                                                                                objectName: "joint_375"
                                                                                                                                                position: Qt.vector3d(-0.0429772, -0.0963544, 0.0158648)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_376
                                                                                                                                                    objectName: "joint_376"
                                                                                                                                                    position: Qt.vector3d(-0.0429771, -0.0963544, 0.0158648)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_377
                                                                                                                                                        objectName: "joint_377"
                                                                                                                                                        position: Qt.vector3d(-0.0429771, -0.0963544, 0.0158648)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_378
                                                                                                                                                            objectName: "joint_378"
                                                                                                                                                            position: Qt.vector3d(-0.0429771, -0.0963544, 0.0158648)
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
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
                                                                    id: joint_536
                                                                    objectName: "joint_536"
                                                                    position: Qt.vector3d(-0.0205642, -0.0177435, -0.0429707)
                                                                    Node {
                                                                        id: joint_537
                                                                        objectName: "joint_537"
                                                                        position: Qt.vector3d(-0.0163644, -0.0303263, -0.011744)
                                                                        Node {
                                                                            id: joint_538
                                                                            objectName: "joint_538"
                                                                            position: Qt.vector3d(-0.0163645, -0.0303268, -0.011744)
                                                                            Node {
                                                                                id: joint_539
                                                                                objectName: "joint_539"
                                                                                position: Qt.vector3d(-0.0163645, -0.030326, -0.011744)
                                                                                Node {
                                                                                    id: joint_540
                                                                                    objectName: "joint_540"
                                                                                    position: Qt.vector3d(-0.0163645, -0.0303263, -0.011744)
                                                                                    Node {
                                                                                        id: joint_541
                                                                                        objectName: "joint_541"
                                                                                        position: Qt.vector3d(-0.0163644, -0.0303266, -0.011744)
                                                                                        Node {
                                                                                            id: joint_542
                                                                                            objectName: "joint_542"
                                                                                            position: Qt.vector3d(-0.0163645, -0.0303264, -0.011744)
                                                                                            Node {
                                                                                                id: joint_543
                                                                                                objectName: "joint_543"
                                                                                                position: Qt.vector3d(-0.0163644, -0.0303264, -0.011744)
                                                                                                Node {
                                                                                                    id: joint_544
                                                                                                    objectName: "joint_544"
                                                                                                    position: Qt.vector3d(-0.0163645, -0.0303264, -0.011744)
                                                                                                }
                                                                                                Node {
                                                                                                    id: joint_825
                                                                                                    objectName: "joint_825"
                                                                                                }
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_824
                                                                                                objectName: "joint_824"
                                                                                            }
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_823
                                                                                            objectName: "joint_823"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_822
                                                                                        objectName: "joint_822"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_821
                                                                                    objectName: "joint_821"
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_820
                                                                                objectName: "joint_820"
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_819
                                                                            objectName: "joint_819"
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_818
                                                                        objectName: "joint_818"
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_547
                                                            objectName: "joint_547"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_379
                                                        objectName: "joint_379"
                                                        position: Qt.vector3d(-0.0379423, -0.0237222, -0.090627)
                                                        Node {
                                                            id: joint_380
                                                            objectName: "joint_380"
                                                            position: Qt.vector3d(-0.0195655, -0.0975631, -0.0210545)
                                                            Node {
                                                                id: joint_381
                                                                objectName: "joint_381"
                                                                position: Qt.vector3d(-0.0195655, -0.0975628, -0.0210545)
                                                                Node {
                                                                    id: joint_382
                                                                    objectName: "joint_382"
                                                                    position: Qt.vector3d(-0.0195655, -0.0975631, -0.0210545)
                                                                    Node {
                                                                        id: joint_383
                                                                        objectName: "joint_383"
                                                                        position: Qt.vector3d(-0.0207496, -0.0961172, -0.0248297)
                                                                        Node {
                                                                            id: joint_384
                                                                            objectName: "joint_384"
                                                                            position: Qt.vector3d(-0.0246906, -0.0913053, -0.0373943)
                                                                            Node {
                                                                                id: joint_385
                                                                                objectName: "joint_385"
                                                                                position: Qt.vector3d(-0.0246906, -0.0913055, -0.0373943)
                                                                                Node {
                                                                                    id: joint_386
                                                                                    objectName: "joint_386"
                                                                                    position: Qt.vector3d(-0.0246906, -0.0913057, -0.0373942)
                                                                                    Node {
                                                                                        id: joint_387
                                                                                        objectName: "joint_387"
                                                                                        position: Qt.vector3d(-0.0310268, -0.0850533, -0.0456764)
                                                                                        Node {
                                                                                            id: joint_388
                                                                                            objectName: "joint_388"
                                                                                            position: Qt.vector3d(-0.0336652, -0.0824502, -0.049125)
                                                                                            Node {
                                                                                                id: joint_389
                                                                                                objectName: "joint_389"
                                                                                                position: Qt.vector3d(-0.0336651, -0.0824499, -0.049125)
                                                                                                Node {
                                                                                                    id: joint_390
                                                                                                    objectName: "joint_390"
                                                                                                    position: Qt.vector3d(-0.0336652, -0.0824502, -0.0491251)
                                                                                                    Node {
                                                                                                        id: joint_391
                                                                                                        objectName: "joint_391"
                                                                                                        position: Qt.vector3d(-0.0320018, -0.0883463, -0.0382395)
                                                                                                        Node {
                                                                                                            id: joint_392
                                                                                                            objectName: "joint_392"
                                                                                                            position: Qt.vector3d(-0.0314348, -0.0903563, -0.0345291)
                                                                                                            Node {
                                                                                                                id: joint_393
                                                                                                                objectName: "joint_393"
                                                                                                                position: Qt.vector3d(-0.0314347, -0.0903561, -0.0345291)
                                                                                                                Node {
                                                                                                                    id: joint_394
                                                                                                                    objectName: "joint_394"
                                                                                                                    position: Qt.vector3d(-0.0314348, -0.0903563, -0.0345291)
                                                                                                                    Node {
                                                                                                                        id: joint_395
                                                                                                                        objectName: "joint_395"
                                                                                                                        position: Qt.vector3d(-0.0277833, -0.093956, -0.0251298)
                                                                                                                        Node {
                                                                                                                            id: joint_396
                                                                                                                            objectName: "joint_396"
                                                                                                                            position: Qt.vector3d(-0.0241681, -0.09752, -0.0158238)
                                                                                                                            Node {
                                                                                                                                id: joint_397
                                                                                                                                objectName: "joint_397"
                                                                                                                                position: Qt.vector3d(-0.0241681, -0.09752, -0.0158238)
                                                                                                                                Node {
                                                                                                                                    id: joint_398
                                                                                                                                    objectName: "joint_398"
                                                                                                                                    position: Qt.vector3d(-0.024168, -0.0975199, -0.0158238)
                                                                                                                                    Node {
                                                                                                                                        id: joint_399
                                                                                                                                        objectName: "joint_399"
                                                                                                                                        position: Qt.vector3d(-0.0241681, -0.0975201, -0.0158238)
                                                                                                                                        Node {
                                                                                                                                            id: joint_400
                                                                                                                                            objectName: "joint_400"
                                                                                                                                            position: Qt.vector3d(-0.024168, -0.09752, -0.0158238)
                                                                                                                                            Node {
                                                                                                                                                id: joint_401
                                                                                                                                                objectName: "joint_401"
                                                                                                                                                position: Qt.vector3d(-0.0241679, -0.09752, -0.0158238)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_402
                                                                                                                                                    objectName: "joint_402"
                                                                                                                                                    position: Qt.vector3d(-0.0241682, -0.09752, -0.0158238)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_403
                                                                                                                                                        objectName: "joint_403"
                                                                                                                                                        position: Qt.vector3d(-0.024168, -0.09752, -0.0158238)
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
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
                                                                                        id: joint_404
                                                                                        objectName: "joint_404"
                                                                                        position: Qt.vector3d(-0.0366399, -0.343522, -0.247443)
                                                                                        Node {
                                                                                            id: joint_405
                                                                                            objectName: "joint_405"
                                                                                            position: Qt.vector3d(-0.0211224, -0.101138, -0.0500276)
                                                                                            Node {
                                                                                                id: joint_406
                                                                                                objectName: "joint_406"
                                                                                                position: Qt.vector3d(-0.0211224, -0.101138, -0.0500276)
                                                                                                Node {
                                                                                                    id: joint_407
                                                                                                    objectName: "joint_407"
                                                                                                    position: Qt.vector3d(-0.0211224, -0.101139, -0.0500276)
                                                                                                    Node {
                                                                                                        id: joint_408
                                                                                                        objectName: "joint_408"
                                                                                                        position: Qt.vector3d(-0.0211224, -0.101138, -0.0500276)
                                                                                                        Node {
                                                                                                            id: joint_409
                                                                                                            objectName: "joint_409"
                                                                                                            position: Qt.vector3d(-0.0211224, -0.101138, -0.0500275)
                                                                                                            Node {
                                                                                                                id: joint_410
                                                                                                                objectName: "joint_410"
                                                                                                                position: Qt.vector3d(-0.0211224, -0.101138, -0.0500277)
                                                                                                                Node {
                                                                                                                    id: joint_411
                                                                                                                    objectName: "joint_411"
                                                                                                                    position: Qt.vector3d(-0.0211224, -0.101138, -0.0500276)
                                                                                                                    Node {
                                                                                                                        id: joint_412
                                                                                                                        objectName: "joint_412"
                                                                                                                        position: Qt.vector3d(-0.0211225, -0.101138, -0.0500276)
                                                                                                                    }
                                                                                                                }
                                                                                                            }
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
                                                                            position: Qt.vector3d(-0.0431933, -0.314502, -0.119898)
                                                                            Node {
                                                                                id: joint_457
                                                                                objectName: "joint_457"
                                                                                position: Qt.vector3d(-0.0251095, -0.0848164, -0.0483922)
                                                                                Node {
                                                                                    id: joint_458
                                                                                    objectName: "joint_458"
                                                                                    position: Qt.vector3d(-0.0251095, -0.0848167, -0.0483923)
                                                                                    Node {
                                                                                        id: joint_459
                                                                                        objectName: "joint_459"
                                                                                        position: Qt.vector3d(-0.0251095, -0.0848165, -0.0483922)
                                                                                        Node {
                                                                                            id: joint_460
                                                                                            objectName: "joint_460"
                                                                                            position: Qt.vector3d(-0.0244503, -0.0856123, -0.0470985)
                                                                                            Node {
                                                                                                id: joint_461
                                                                                                objectName: "joint_461"
                                                                                                position: Qt.vector3d(-0.0195026, -0.0915856, -0.0373881)
                                                                                                Node {
                                                                                                    id: joint_462
                                                                                                    objectName: "joint_462"
                                                                                                    position: Qt.vector3d(-0.0195025, -0.0915856, -0.0373881)
                                                                                                    Node {
                                                                                                        id: joint_463
                                                                                                        objectName: "joint_463"
                                                                                                        position: Qt.vector3d(-0.0195026, -0.0915856, -0.0373881)
                                                                                                        Node {
                                                                                                            id: joint_464
                                                                                                            objectName: "joint_464"
                                                                                                            position: Qt.vector3d(-0.0195025, -0.0915856, -0.0373881)
                                                                                                            Node {
                                                                                                                id: joint_465
                                                                                                                objectName: "joint_465"
                                                                                                                position: Qt.vector3d(-0.0149806, -0.0965666, -0.0247496)
                                                                                                                Node {
                                                                                                                    id: joint_466
                                                                                                                    objectName: "joint_466"
                                                                                                                    position: Qt.vector3d(-0.0148912, -0.0966653, -0.0244997)
                                                                                                                    Node {
                                                                                                                        id: joint_467
                                                                                                                        objectName: "joint_467"
                                                                                                                        position: Qt.vector3d(-0.0148911, -0.0966652, -0.0244996)
                                                                                                                        Node {
                                                                                                                            id: joint_468
                                                                                                                            objectName: "joint_468"
                                                                                                                            position: Qt.vector3d(-0.0148912, -0.0966652, -0.0244996)
                                                                                                                            Node {
                                                                                                                                id: joint_469
                                                                                                                                objectName: "joint_469"
                                                                                                                                position: Qt.vector3d(-0.0148911, -0.0966652, -0.0244996)
                                                                                                                                Node {
                                                                                                                                    id: joint_470
                                                                                                                                    objectName: "joint_470"
                                                                                                                                    position: Qt.vector3d(-0.0148911, -0.0966652, -0.0244996)
                                                                                                                                    Node {
                                                                                                                                        id: joint_471
                                                                                                                                        objectName: "joint_471"
                                                                                                                                        position: Qt.vector3d(-0.0148912, -0.0966652, -0.0244996)
                                                                                                                                        Node {
                                                                                                                                            id: joint_472
                                                                                                                                            objectName: "joint_472"
                                                                                                                                            position: Qt.vector3d(-0.0148911, -0.0966652, -0.0244996)
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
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
                                                                                id: joint_473
                                                                                objectName: "joint_473"
                                                                                position: Qt.vector3d(-0.215102, -0.347903, -0.0878434)
                                                                                Node {
                                                                                    id: joint_474
                                                                                    objectName: "joint_474"
                                                                                    position: Qt.vector3d(-0.034915, -0.122837, -0.0291643)
                                                                                    Node {
                                                                                        id: joint_475
                                                                                        objectName: "joint_475"
                                                                                        position: Qt.vector3d(-0.034915, -0.122837, -0.0291642)
                                                                                        Node {
                                                                                            id: joint_476
                                                                                            objectName: "joint_476"
                                                                                            position: Qt.vector3d(-0.0349151, -0.122837, -0.0291643)
                                                                                            Node {
                                                                                                id: joint_477
                                                                                                objectName: "joint_477"
                                                                                                position: Qt.vector3d(-0.0347445, -0.123408, -0.0255979)
                                                                                                Node {
                                                                                                    id: joint_478
                                                                                                    objectName: "joint_478"
                                                                                                    position: Qt.vector3d(-0.0338743, -0.12632, -0.00738682)
                                                                                                    Node {
                                                                                                        id: joint_479
                                                                                                        objectName: "joint_479"
                                                                                                        position: Qt.vector3d(-0.0338743, -0.12632, -0.00738675)
                                                                                                        Node {
                                                                                                            id: joint_480
                                                                                                            objectName: "joint_480"
                                                                                                            position: Qt.vector3d(-0.0338744, -0.12632, -0.00738682)
                                                                                                            Node {
                                                                                                                id: joint_481
                                                                                                                objectName: "joint_481"
                                                                                                                position: Qt.vector3d(-0.0338743, -0.12632, -0.00738675)
                                                                                                                Node {
                                                                                                                    id: joint_482
                                                                                                                    objectName: "joint_482"
                                                                                                                    position: Qt.vector3d(-0.0338742, -0.12632, -0.00738682)
                                                                                                                    Node {
                                                                                                                        id: joint_483
                                                                                                                        objectName: "joint_483"
                                                                                                                        position: Qt.vector3d(-0.0338742, -0.12632, -0.00738675)
                                                                                                                        Node {
                                                                                                                            id: joint_484
                                                                                                                            objectName: "joint_484"
                                                                                                                            position: Qt.vector3d(-0.0338744, -0.12632, -0.00738682)
                                                                                                                            Node {
                                                                                                                                id: joint_485
                                                                                                                                objectName: "joint_485"
                                                                                                                                position: Qt.vector3d(-0.0338743, -0.12632, -0.00738675)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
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
                                                                                id: joint_486
                                                                                objectName: "joint_486"
                                                                                position: Qt.vector3d(0.018073, -0.316281, -0.22888)
                                                                                Node {
                                                                                    id: joint_487
                                                                                    objectName: "joint_487"
                                                                                    position: Qt.vector3d(-0.0117641, -0.0747953, -0.0394919)
                                                                                    Node {
                                                                                        id: joint_488
                                                                                        objectName: "joint_488"
                                                                                        position: Qt.vector3d(-0.0117641, -0.0747952, -0.0394919)
                                                                                        Node {
                                                                                            id: joint_489
                                                                                            objectName: "joint_489"
                                                                                            position: Qt.vector3d(-0.011764, -0.0747953, -0.0394919)
                                                                                            Node {
                                                                                                id: joint_490
                                                                                                objectName: "joint_490"
                                                                                                position: Qt.vector3d(-0.011764, -0.0747952, -0.0394919)
                                                                                                Node {
                                                                                                    id: joint_491
                                                                                                    objectName: "joint_491"
                                                                                                    position: Qt.vector3d(0.000873668, -0.0800366, -0.0292043)
                                                                                                    Node {
                                                                                                        id: joint_492
                                                                                                        objectName: "joint_492"
                                                                                                        position: Qt.vector3d(0.0022895, -0.0806238, -0.0280518)
                                                                                                        Node {
                                                                                                            id: joint_493
                                                                                                            objectName: "joint_493"
                                                                                                            position: Qt.vector3d(0.00228947, -0.0806238, -0.0280518)
                                                                                                            Node {
                                                                                                                id: joint_494
                                                                                                                objectName: "joint_494"
                                                                                                                position: Qt.vector3d(0.00228953, -0.0806237, -0.0280519)
                                                                                                                Node {
                                                                                                                    id: joint_495
                                                                                                                    objectName: "joint_495"
                                                                                                                    position: Qt.vector3d(0.00228943, -0.0806238, -0.0280518)
                                                                                                                    Node {
                                                                                                                        id: joint_496
                                                                                                                        objectName: "joint_496"
                                                                                                                        position: Qt.vector3d(0.0022895, -0.0806237, -0.0280518)
                                                                                                                        Node {
                                                                                                                            id: joint_497
                                                                                                                            objectName: "joint_497"
                                                                                                                            position: Qt.vector3d(0.00228947, -0.0806238, -0.0280519)
                                                                                                                            Node {
                                                                                                                                id: joint_498
                                                                                                                                objectName: "joint_498"
                                                                                                                                position: Qt.vector3d(0.0022895, -0.0806238, -0.0280517)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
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
                                                            id: joint_548
                                                            objectName: "joint_548"
                                                        }
                                                    }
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
                                        position: Qt.vector3d(0.0871987, 0.140661, 0.0151555)
                                        Node {
                                            id: joint_092
                                            objectName: "joint_092"
                                            position: Qt.vector3d(0.00164321, -0.000658853, 0.0064831)
                                        }
                                        Node {
                                            id: joint_093
                                            objectName: "joint_093"
                                            position: Qt.vector3d(0.0285822, -0.0114577, 0.112697)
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
                                            position: Qt.vector3d(-0.00164449, -0.000659125, 0.00648268)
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
                                            position: Qt.vector3d(-0.116656, -0.0324285, 0.088231)
                                        }
                                    }
                                    Node {
                                        id: joint_139
                                        objectName: "joint_139"
                                        position: Qt.vector3d(0.0871987, 0.230828, 0.0151555)
                                    }
                                    Node {
                                        id: joint_140
                                        objectName: "joint_140"
                                        position: Qt.vector3d(-0.0871986, 0.230828, 0.0151555)
                                    }
                                    Node {
                                        id: joint_179
                                        objectName: "joint_179"
                                        position: Qt.vector3d(0.0540511, 0.284029, 0.0253528)
                                        Node {
                                            id: joint_192
                                            objectName: "joint_192"
                                        }
                                    }
                                    Node {
                                        id: joint_180
                                        objectName: "joint_180"
                                        position: Qt.vector3d(-0.0540512, 0.284029, 0.0253528)
                                        Node {
                                            id: joint_193
                                            objectName: "joint_193"
                                        }
                                    }
                                    Node {
                                        id: joint_205
                                        objectName: "joint_205"
                                        position: Qt.vector3d(0.103037, 0.301712, 0.0186697)
                                        Node {
                                            id: joint_211
                                            objectName: "joint_211"
                                        }
                                    }
                                    Node {
                                        id: joint_206
                                        objectName: "joint_206"
                                        position: Qt.vector3d(-0.103037, 0.301713, 0.0186697)
                                        Node {
                                            id: joint_212
                                            objectName: "joint_212"
                                        }
                                    }
                                    Node {
                                        id: joint_251
                                        objectName: "joint_251"
                                        position: Qt.vector3d(-3.57143e-08, 0.331335, -0.231288)
                                        Node {
                                            id: joint_252
                                            objectName: "joint_252"
                                            position: Qt.vector3d(0, -0.0855255, -0.0172496)
                                            Node {
                                                id: joint_549
                                                objectName: "joint_549"
                                                position: Qt.vector3d(-6.39813e-10, -0.128066, -0.0266707)
                                                Node {
                                                    id: joint_550
                                                    objectName: "joint_550"
                                                    position: Qt.vector3d(-5.01064e-09, -0.0410145, -0.0148609)
                                                    Node {
                                                        id: joint_551
                                                        objectName: "joint_551"
                                                        position: Qt.vector3d(-5.01064e-09, -0.0410145, -0.0148609)
                                                        Node {
                                                            id: joint_552
                                                            objectName: "joint_552"
                                                            position: Qt.vector3d(-5.01064e-09, -0.0410148, -0.0148608)
                                                            Node {
                                                                id: joint_553
                                                                objectName: "joint_553"
                                                                position: Qt.vector3d(-5.01064e-09, -0.0410145, -0.0148608)
                                                                Node {
                                                                    id: joint_554
                                                                    objectName: "joint_554"
                                                                    position: Qt.vector3d(-5.01064e-09, -0.0410147, -0.0148609)
                                                                    Node {
                                                                        id: joint_555
                                                                        objectName: "joint_555"
                                                                        position: Qt.vector3d(-5.01064e-09, -0.0410145, -0.0148609)
                                                                        Node {
                                                                            id: joint_556
                                                                            objectName: "joint_556"
                                                                            position: Qt.vector3d(-5.01064e-09, -0.0410147, -0.0148608)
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
                                            id: joint_499
                                            objectName: "joint_499"
                                            position: Qt.vector3d(-1.78571e-08, -0.388834, -0.105188)
                                            Node {
                                                id: joint_500
                                                objectName: "joint_500"
                                                position: Qt.vector3d(-1.07143e-07, 0, 1.36239e-07)
                                            }
                                            Node {
                                                id: joint_501
                                                objectName: "joint_501"
                                                position: Qt.vector3d(0.0850233, -0.371257, -0.182023)
                                                Node {
                                                    id: joint_502
                                                    objectName: "joint_502"
                                                    position: Qt.vector3d(-5.96046e-08, -0.0578974, -0.0358707)
                                                    Node {
                                                        id: joint_503
                                                        objectName: "joint_503"
                                                        position: Qt.vector3d(-5.96046e-08, -0.0578974, -0.0358707)
                                                        Node {
                                                            id: joint_504
                                                            objectName: "joint_504"
                                                            position: Qt.vector3d(-5.10897e-08, -0.0578974, -0.0358707)
                                                            Node {
                                                                id: joint_505
                                                                objectName: "joint_505"
                                                                position: Qt.vector3d(-5.96046e-08, -0.0578974, -0.0358707)
                                                                Node {
                                                                    id: joint_506
                                                                    objectName: "joint_506"
                                                                    position: Qt.vector3d(-4.66108e-05, -0.0581006, -0.0355406)
                                                                    Node {
                                                                        id: joint_507
                                                                        objectName: "joint_507"
                                                                        position: Qt.vector3d(-4.66108e-05, -0.0581006, -0.0355406)
                                                                        Node {
                                                                            id: joint_508
                                                                            objectName: "joint_508"
                                                                            position: Qt.vector3d(-4.66023e-05, -0.0581006, -0.0355406)
                                                                            Node {
                                                                                id: joint_509
                                                                                objectName: "joint_509"
                                                                                position: Qt.vector3d(-4.66023e-05, -0.0581007, -0.0355406)
                                                                                Node {
                                                                                    id: joint_510
                                                                                    objectName: "joint_510"
                                                                                    position: Qt.vector3d(-4.66108e-05, -0.0581004, -0.0355406)
                                                                                    Node {
                                                                                        id: joint_511
                                                                                        objectName: "joint_511"
                                                                                        position: Qt.vector3d(-4.66023e-05, -0.0581006, -0.0355407)
                                                                                        Node {
                                                                                            id: joint_512
                                                                                            objectName: "joint_512"
                                                                                            position: Qt.vector3d(-4.66108e-05, -0.0581006, -0.0355406)
                                                                                            Node {
                                                                                                id: joint_513
                                                                                                objectName: "joint_513"
                                                                                                position: Qt.vector3d(-4.66023e-05, -0.0581006, -0.0355406)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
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
                                                id: joint_514
                                                objectName: "joint_514"
                                                position: Qt.vector3d(-0.0850232, -0.371257, -0.182023)
                                                Node {
                                                    id: joint_515
                                                    objectName: "joint_515"
                                                    position: Qt.vector3d(8.51495e-09, -0.0578974, -0.0358706)
                                                    Node {
                                                        id: joint_516
                                                        objectName: "joint_516"
                                                        position: Qt.vector3d(0, -0.0578973, -0.0358707)
                                                        Node {
                                                            id: joint_517
                                                            objectName: "joint_517"
                                                            position: Qt.vector3d(8.51495e-09, -0.0578974, -0.0358706)
                                                            Node {
                                                                id: joint_518
                                                                objectName: "joint_518"
                                                                position: Qt.vector3d(0, -0.0578976, -0.0358707)
                                                                Node {
                                                                    id: joint_519
                                                                    objectName: "joint_519"
                                                                    position: Qt.vector3d(4.66875e-05, -0.0581003, -0.0355406)
                                                                    Node {
                                                                        id: joint_520
                                                                        objectName: "joint_520"
                                                                        position: Qt.vector3d(4.66875e-05, -0.0581006, -0.0355406)
                                                                        Node {
                                                                            id: joint_521
                                                                            objectName: "joint_521"
                                                                            position: Qt.vector3d(4.66875e-05, -0.0581006, -0.0355406)
                                                                            Node {
                                                                                id: joint_522
                                                                                objectName: "joint_522"
                                                                                position: Qt.vector3d(4.66875e-05, -0.0581007, -0.0355406)
                                                                                Node {
                                                                                    id: joint_523
                                                                                    objectName: "joint_523"
                                                                                    position: Qt.vector3d(4.66875e-05, -0.0581004, -0.0355405)
                                                                                    Node {
                                                                                        id: joint_524
                                                                                        objectName: "joint_524"
                                                                                        position: Qt.vector3d(4.6696e-05, -0.0581004, -0.0355406)
                                                                                        Node {
                                                                                            id: joint_525
                                                                                            objectName: "joint_525"
                                                                                            position: Qt.vector3d(4.66875e-05, -0.0581007, -0.0355406)
                                                                                            Node {
                                                                                                id: joint_526
                                                                                                objectName: "joint_526"
                                                                                                position: Qt.vector3d(4.66875e-05, -0.0581004, -0.0355406)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_557
                                            objectName: "joint_557"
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
                position: Qt.vector3d(0.230974, 0, -0.0324222)
                Node {
                    id: joint_005
                    objectName: "joint_005"
                    position: Qt.vector3d(0, 0.272619, 0)
                    Node {
                        id: joint_006
                        objectName: "joint_006"
                        position: Qt.vector3d(-0.037368, -0.303843, 0.234236)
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
                        position: Qt.vector3d(0.0373683, -0.303843, 0.234236)
                    }
                }
            }
        }
        Model {
            id: part_0
            objectName: "part_0"
            source: "meshes/part_0_mesh.mesh"
            skin: skin995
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
            skin: skin995
            materials: [
                part_1_material
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin995
            materials: [
                part_3_material
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin995
            materials: [
                part_5_material
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin995
            materials: [
                part_7_material
            ]
        }
        Model {
            id: part_9
            objectName: "part_9"
            source: "meshes/part_9_mesh.mesh"
            skin: skin995
            materials: [
                part_9_material
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin995
            materials: [
                part_10_material
            ]
        }
        Model {
            id: cutout_13
            objectName: "cutout_13"
            source: "meshes/cutout_13_mesh.mesh"
            skin: skin995
            materials: [
                cutout_13_material
            ]
        }
        Model {
            id: cutout_14
            objectName: "cutout_14"
            source: "meshes/cutout_14_mesh.mesh"
            skin: skin995
            materials: [
                cutout_14_material
            ]
            morphTargets: [
                blink_morphtarget886,
                happy_eyes_morphtarget887,
                focus_eyes_morphtarget888,
                talk_open_morphtarget889,
                laugh_morphtarget890,
                smile_morphtarget891,
                talk_wide_morphtarget892,
                talk_round_morphtarget893
            ]
        }
        Model {
            id: cutout_15
            objectName: "cutout_15"
            source: "meshes/cutout_15_mesh.mesh"
            skin: skin995
            materials: [
                cutout_15_material
            ]
            morphTargets: [
                blink_morphtarget898,
                happy_eyes_morphtarget899,
                focus_eyes_morphtarget900,
                talk_open_morphtarget901,
                laugh_morphtarget902,
                smile_morphtarget903,
                talk_wide_morphtarget904,
                talk_round_morphtarget905
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin995
            materials: [
                part_16_material
            ]
        }
        Model {
            id: blend_17
            objectName: "blend_17"
            source: "meshes/blend_17_mesh.mesh"
            skin: skin995
            materials: [
                blend_17_material
            ]
        }
        Model {
            id: blend_18
            objectName: "blend_18"
            source: "meshes/blend_18_mesh.mesh"
            skin: skin995
            materials: [
                blend_18_material
            ]
        }
        Model {
            id: part_19
            objectName: "part_19"
            source: "meshes/part_19_mesh.mesh"
            skin: skin995
            materials: [
                part_19_material
            ]
            morphTargets: [
                blink_morphtarget922,
                happy_eyes_morphtarget923,
                focus_eyes_morphtarget924,
                talk_open_morphtarget925,
                laugh_morphtarget926,
                smile_morphtarget927,
                talk_wide_morphtarget928,
                talk_round_morphtarget929
            ]
        }
        Model {
            id: part_20
            objectName: "part_20"
            source: "meshes/part_20_mesh.mesh"
            skin: skin995
            materials: [
                part_20_material
            ]
            morphTargets: [
                blink_morphtarget934,
                happy_eyes_morphtarget935,
                focus_eyes_morphtarget936,
                talk_open_morphtarget937,
                laugh_morphtarget938,
                smile_morphtarget939,
                talk_wide_morphtarget940,
                talk_round_morphtarget941
            ]
        }
        Model {
            id: part_21
            objectName: "part_21"
            source: "meshes/part_21_mesh.mesh"
            skin: skin995
            materials: [
                part_21_material
            ]
            morphTargets: [
                blink_morphtarget946,
                happy_eyes_morphtarget947,
                focus_eyes_morphtarget948,
                talk_open_morphtarget949,
                laugh_morphtarget950,
                smile_morphtarget951,
                talk_wide_morphtarget952,
                talk_round_morphtarget953
            ]
        }
        Model {
            id: part_22
            objectName: "part_22"
            source: "meshes/part_22_mesh.mesh"
            skin: skin995
            materials: [
                part_22_material
            ]
            morphTargets: [
                blink_morphtarget958,
                happy_eyes_morphtarget959,
                focus_eyes_morphtarget960,
                talk_open_morphtarget961,
                laugh_morphtarget962,
                smile_morphtarget963,
                talk_wide_morphtarget964,
                talk_round_morphtarget965
            ]
        }
        Model {
            id: cutout_23
            objectName: "cutout_23"
            source: "meshes/cutout_23_mesh.mesh"
            skin: skin995
            materials: [
                cutout_23_material
            ]
            morphTargets: [
                blink_morphtarget970,
                happy_eyes_morphtarget971,
                focus_eyes_morphtarget972,
                talk_open_morphtarget973,
                laugh_morphtarget974,
                smile_morphtarget975,
                talk_wide_morphtarget976,
                talk_round_morphtarget977
            ]
        }
        Model {
            id: part_24
            objectName: "part_24"
            source: "meshes/part_24_mesh.mesh"
            skin: skin995
            materials: [
                part_24_material
            ]
        }
        Model {
            id: part_25
            objectName: "part_25"
            source: "meshes/part_25_mesh.mesh"
            skin: skin995
            materials: [
                part_25_material
            ]
        }
        Model {
            id: part_26
            objectName: "part_26"
            source: "meshes/part_26_mesh.mesh"
            skin: skin995
            materials: [
                part_26_material
            ]
        }
        Model {
            id: blend_27
            objectName: "blend_27"
            source: "meshes/blend_27_mesh.mesh"
            skin: skin995
            materials: [
                blend_27_material
            ]
            morphTargets: [
                blink_morphtarget996,
                happy_eyes_morphtarget997,
                focus_eyes_morphtarget998,
                talk_open_morphtarget999,
                laugh_morphtarget1000,
                smile_morphtarget1001,
                talk_wide_morphtarget1002,
                talk_round_morphtarget1003
            ]
        }
    }

    // Animations:
}
