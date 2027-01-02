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

    readonly property var rigHairChains: [[joint_513, joint_515], [joint_521, joint_523]]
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
    property real avatarCenter: 1.497822
    property real avatarHeight: 3.354896
    property real avatarWidth: 1.815385

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData880: "maps/textureData880.png"
    property url textureData944: "maps/textureData944.png"
    property url textureData894: "maps/textureData894.png"
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData944
    }
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData880
    }
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData894
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.995, 0.954, 0.922)
        shadowFloor: 0.785
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.032
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.960, 0.921)
        roughnessValue: 0.560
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
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_2_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.995, 0.954, 0.922)
        shadowFloor: 0.785
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.032
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.960, 0.921)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_4_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.125, 1.100, 1.045)
        shadowFloor: 0.778
        specularAmount: 0.097
        rimAmount: 0.067
        colorContrast: 1.087
        colorSaturation: 1.115
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.941, 0.881)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_5_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.125, 1.100, 1.045)
        shadowFloor: 0.778
        specularAmount: 0.097
        rimAmount: 0.067
        colorContrast: 1.087
        colorSaturation: 1.115
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.941, 0.881)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_6_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.125, 1.100, 1.045)
        shadowFloor: 0.778
        specularAmount: 0.097
        rimAmount: 0.067
        colorContrast: 1.087
        colorSaturation: 1.115
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.941, 0.881)
        roughnessValue: 0.420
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
        id: blink_morphtarget912
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget913
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget914
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget915
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget916
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget917
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget918
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget919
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
        id: blink_morphtarget924
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget925
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget926
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget927
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget928
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget929
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget930
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget931
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: part_11_material
        objectName: "part_11"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: blend_12_material
        objectName: "blend_12"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_13_material
        objectName: "blend_13"
        baseColor: "#80ffffff"
        baseColorMap: _3_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget950
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget951
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget952
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget953
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget954
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget955
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget956
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget957
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget962
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget963
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget964
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget965
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget966
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget967
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget968
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget969
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget974
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget975
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget976
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget977
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget978
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget979
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget980
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget981
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget986
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget987
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget988
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget989
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget990
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget991
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget992
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget993
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_18_material
        objectName: "cutout_18"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget998
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget999
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1000
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1001
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1002
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1003
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1004
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1005
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_19_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_20_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_21_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_22_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_23_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        detailGrade: Qt.vector3d(1.450, 1.200, 1.050)
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    PrincipledMaterial {
        id: blend_25_material
        objectName: "blend_25"
        baseColorMap: _1_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_26_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        detailGrade: Qt.vector3d(1.450, 1.200, 1.050)
        grade: Qt.vector3d(1.045, 1.035, 1.020)
        shadowFloor: 0.716
        specularAmount: 0.057
        rimAmount: 0.043
        colorContrast: 1.075
        colorSaturation: 1.095
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.670, 0.340)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.977, 0.954)
        roughnessValue: 0.600
    }
    PrincipledMaterial {
        id: blend_28_material
        objectName: "blend_28"
        baseColor: "#4dffffff"
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    Skin {
        id: skin1037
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
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_046,
            thigh_l,
            joint_048,
            knee_l,
            joint_050,
            knee_helper_l,
            ankle_l,
            ankle_helper_l,
            joint_054,
            joint_055,
            clavicle_r,
            joint_057,
            shoulder_helper_r,
            upper_arm_r,
            joint_060,
            joint_061,
            joint_062,
            joint_063,
            forearm_r,
            joint_065,
            joint_066,
            joint_067,
            joint_068,
            elbow_helper_r,
            wrist_r,
            joint_071,
            joint_072,
            joint_073,
            joint_074,
            joint_075,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
            joint_079,
            thigh_r,
            joint_081,
            knee_r,
            joint_083,
            knee_helper_r,
            ankle_r,
            ankle_helper_r,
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
            joint_859
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.39391, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.42248, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213386, 0, 1, 0, 0, 0, 0, 1, -0.0195863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213386, 0, 1, 0, -0.198514, 0, 0, 1, -0.0195863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.184872, 0, 1, 0, -0.000234184, 0, 0, 1, -0.211683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213386, 0, 1, 0, 0, 0, 0, 1, -0.0195924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213386, 0, 1, 0, -0.198513, 0, 0, 1, -0.0195924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.184873, 0, 1, 0, -0.000234184, 0, 0, 1, -0.211678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.63812, 0, 0, 1, 0.0339303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.69652, 0, 0, 1, -0.0337562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.69652, 0, 0, 1, -0.0337562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.84051, 0, 0, 1, -0.0478575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.14286e-08, 0, 1, 0, -1.99356, 0, 0, 1, -0.0524244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.14286e-07, 0, 1, 0, -2.30309, 0, 0, 1, 0.0414367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-07, 0, 1, 0, -2.413, 0, 0, 1, 0.0354569, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.89715, 0, 0, 1, -0.0219345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0446313, 0, 1, 0, -2.52046, 0, 0, 1, 0.00467991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0659192, 0, 1, 0, -2.51618, 0, 0, 1, -0.0819815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0446317, 0, 1, 0, -2.52046, 0, 0, 1, 0.00467993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0659197, 0, 1, 0, -2.51618, 0, 0, 1, -0.0819814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277337, 0, 1, 0, -2.25187, 0, 0, 1, 0.050586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277337, 0, 1, 0, -2.25187, 0, 0, 1, 0.050586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16171, 0, 1, 0, -2.2137, 0, 0, 1, 0.0575572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0418334, 0, 1, 0, -2.36375, 0, 0, 1, 0.0442637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16171, 0, 1, 0, -2.2137, 0, 0, 1, 0.0575572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.356124, 0, 1, 0, -2.0624, 0, 0, 1, 0.0570834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265397, 0, 1, 0, -2.13301, 0, 0, 1, 0.0573045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330202, 0, 1, 0, -2.08258, 0, 0, 1, 0.0571466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.395007, 0, 1, 0, -2.03215, 0, 0, 1, 0.0569886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.485733, 0, 1, 0, -1.96154, 0, 0, 1, 0.0567675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.656633, 0, 1, 0, -1.82859, 0, 0, 1, 0.0535578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.57688, 0, 1, 0, -1.89063, 0, 0, 1, 0.0550556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.633847, 0, 1, 0, -1.84632, 0, 0, 1, 0.0539857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.690814, 0, 1, 0, -1.802, 0, 0, 1, 0.0529158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.485365, 0, 1, 0, -1.96183, 0, 0, 1, 0.0567771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.770567, 0, 1, 0, -1.73995, 0, 0, 1, 0.0514179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.770567, 0, 1, 0, -1.73995, 0, 0, 1, 0.0514179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.85017, 0, 1, 0, -1.69573, 0, 0, 1, 0.0486252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135276, 0, 1, 0, -2.19082, 0, 0, 1, -0.0921488, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16171, 0, 1, 0, -2.2137, 0, 0, 1, 0.0575576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.59919, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.59919, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174241, 0, 1, 0, -0.924244, 0, 0, 1, -0.0456275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213386, 0, 1, 0, -0.198514, 0, 0, 1, -0.0195863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.184872, 0, 1, 0, -0.000234184, 0, 0, 1, -0.211683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.59919, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155881, 0, 1, 0, -1.25461, 0, 0, 1, -0.0300101, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174241, 0, 1, 0, -0.924244, 0, 0, 1, -0.0456275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216789, 0, 1, 0, -0.700008, 0, 0, 1, -0.00498578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174241, 0, 1, 0, -0.924244, 0, 0, 1, -0.0456276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213386, 0, 1, 0, -0.198514, 0, 0, 1, -0.0195863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213386, 0, 1, 0, -0.198514, 0, 0, 1, -0.0195871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206781, 0, 1, 0, -0.00940414, 0, 0, 1, -0.0965598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.25187, 0, 0, 1, 0.0505861, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.25187, 0, 0, 1, 0.0505861, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161711, 0, 1, 0, -2.2137, 0, 0, 1, 0.0575573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0418336, 0, 1, 0, -2.36375, 0, 0, 1, 0.0442638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161711, 0, 1, 0, -2.2137, 0, 0, 1, 0.0575573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.356124, 0, 1, 0, -2.0624, 0, 0, 1, 0.0570835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265398, 0, 1, 0, -2.13301, 0, 0, 1, 0.0573046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330202, 0, 1, 0, -2.08258, 0, 0, 1, 0.0571467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.395007, 0, 1, 0, -2.03215, 0, 0, 1, 0.0569887, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.485733, 0, 1, 0, -1.96154, 0, 0, 1, 0.0567676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.656633, 0, 1, 0, -1.82859, 0, 0, 1, 0.0535578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.57688, 0, 1, 0, -1.89063, 0, 0, 1, 0.0550557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.633847, 0, 1, 0, -1.84632, 0, 0, 1, 0.0539858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.690814, 0, 1, 0, -1.802, 0, 0, 1, 0.0529159, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.485366, 0, 1, 0, -1.96183, 0, 0, 1, 0.0567771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.770567, 0, 1, 0, -1.73995, 0, 0, 1, 0.051418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.770567, 0, 1, 0, -1.73995, 0, 0, 1, 0.051418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.85017, 0, 1, 0, -1.69573, 0, 0, 1, 0.0486252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135276, 0, 1, 0, -2.19082, 0, 0, 1, -0.0921487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161711, 0, 1, 0, -2.2137, 0, 0, 1, 0.0575573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.59919, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.59919, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174241, 0, 1, 0, -0.924244, 0, 0, 1, -0.0456293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213386, 0, 1, 0, -0.198513, 0, 0, 1, -0.0195924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.184873, 0, 1, 0, -0.000234184, 0, 0, 1, -0.211678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.59919, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15588, 0, 1, 0, -1.25461, 0, 0, 1, -0.0300113, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174241, 0, 1, 0, -0.924244, 0, 0, 1, -0.0456293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216789, 0, 1, 0, -0.700007, 0, 0, 1, -0.00498896, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174241, 0, 1, 0, -0.924244, 0, 0, 1, -0.0456294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213386, 0, 1, 0, -0.198513, 0, 0, 1, -0.0195924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213386, 0, 1, 0, -0.198514, 0, 0, 1, -0.0195929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206781, 0, 1, 0, -0.009404, 0, 0, 1, -0.0965659, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0633353, 0, 1, 0, -2.08557, 0, 0, 1, -0.0561788, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0732702, 0, 1, 0, -2.08541, 0, 0, 1, -0.0820889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0979278, 0, 1, 0, -2.08501, 0, 0, 1, -0.146373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100427, 0, 1, 0, -2.16326, 0, 0, 1, -0.145895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165907, 0, 1, 0, -2.09029, 0, 0, 1, -0.120334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0633352, 0, 1, 0, -2.08557, 0, 0, 1, -0.0561789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.073271, 0, 1, 0, -2.08541, 0, 0, 1, -0.0820886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0979199, 0, 1, 0, -2.08501, 0, 0, 1, -0.146373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100427, 0, 1, 0, -2.16326, 0, 0, 1, -0.145895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165914, 0, 1, 0, -2.09029, 0, 0, 1, -0.120334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.776853, 0, 1, 0, -1.72322, 0, 0, 1, 0.0338693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.804816, 0, 1, 0, -1.68049, 0, 0, 1, -0.00801233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.834823, 0, 1, 0, -1.64944, 0, 0, 1, -0.0229014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.876732, 0, 1, 0, -1.67596, 0, 0, 1, 0.0200039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.919707, 0, 1, 0, -1.64372, 0, 0, 1, 0.0183001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.945739, 0, 1, 0, -1.62307, 0, 0, 1, 0.0161805, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.878139, 0, 1, 0, -1.68019, 0, 0, 1, 0.047644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.923365, 0, 1, 0, -1.64621, 0, 0, 1, 0.0468604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.956252, 0, 1, 0, -1.62077, 0, 0, 1, 0.0468638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.869681, 0, 1, 0, -1.67832, 0, 0, 1, 0.0736827, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.909666, 0, 1, 0, -1.64376, 0, 0, 1, 0.0737772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.939572, 0, 1, 0, -1.61985, 0, 0, 1, 0.072459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.851303, 0, 1, 0, -1.67309, 0, 0, 1, 0.0953277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.882913, 0, 1, 0, -1.64525, 0, 0, 1, 0.096027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.90282, 0, 1, 0, -1.62909, 0, 0, 1, 0.0954562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.776853, 0, 1, 0, -1.72322, 0, 0, 1, 0.0338695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.804816, 0, 1, 0, -1.68049, 0, 0, 1, -0.00801234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.834823, 0, 1, 0, -1.64944, 0, 0, 1, -0.0229013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.876732, 0, 1, 0, -1.67596, 0, 0, 1, 0.0200039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.919707, 0, 1, 0, -1.64372, 0, 0, 1, 0.0183001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.945739, 0, 1, 0, -1.62307, 0, 0, 1, 0.0161805, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.878139, 0, 1, 0, -1.68019, 0, 0, 1, 0.047644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.923365, 0, 1, 0, -1.64621, 0, 0, 1, 0.0468604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.956252, 0, 1, 0, -1.62077, 0, 0, 1, 0.0468638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.869681, 0, 1, 0, -1.67832, 0, 0, 1, 0.0736827, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.909666, 0, 1, 0, -1.64376, 0, 0, 1, 0.0737772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.939572, 0, 1, 0, -1.61985, 0, 0, 1, 0.0724591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.851304, 0, 1, 0, -1.67309, 0, 0, 1, 0.0953277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.882913, 0, 1, 0, -1.64525, 0, 0, 1, 0.0960271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.902821, 0, 1, 0, -1.62909, 0, 0, 1, 0.0954562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0151624, 0, 1, 0, -2.41574, 0, 0, 1, -0.102835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.75e-07, 0, 1, 0, -2.4173, 0, 0, 1, -0.106445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0151629, 0, 1, 0, -2.41573, 0, 0, 1, -0.102835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132678, 0, 1, 0, -1.65046, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132673, 0, 1, 0, -1.65047, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13925, 0, 1, 0, -1.5197, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.176104, 0, 1, 0, -1.1351, 0, 0, 1, -0.0354293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139251, 0, 1, 0, -1.5197, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.176097, 0, 1, 0, -1.1351, 0, 0, 1, -0.0354312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13925, 0, 1, 0, -1.5197, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.176104, 0, 1, 0, -1.1351, 0, 0, 1, -0.0354293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139251, 0, 1, 0, -1.5197, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.176097, 0, 1, 0, -1.1351, 0, 0, 1, -0.0354312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0633353, 0, 1, 0, -2.15106, 0, 0, 1, -0.0561788, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0633352, 0, 1, 0, -2.15106, 0, 0, 1, -0.0561789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.14286e-07, 0, 1, 0, -2.41154, 0, 0, 1, -0.0883937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.14286e-07, 0, 1, 0, -2.42361, 0, 0, 1, -0.0906628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0817932, 0, 1, 0, -2.51689, 0, 0, 1, 0.147713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.086982, 0, 1, 0, -2.48763, 0, 0, 1, 0.153753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0921707, 0, 1, 0, -2.45836, 0, 0, 1, 0.159794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0973595, 0, 1, 0, -2.4291, 0, 0, 1, 0.165834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102548, 0, 1, 0, -2.39984, 0, 0, 1, 0.171874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107737, 0, 1, 0, -2.37057, 0, 0, 1, 0.177915, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112926, 0, 1, 0, -2.34131, 0, 0, 1, 0.183955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120754, 0, 1, 0, -2.31321, 0, 0, 1, 0.192881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128582, 0, 1, 0, -2.28511, 0, 0, 1, 0.201808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13641, 0, 1, 0, -2.25701, 0, 0, 1, 0.210734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144238, 0, 1, 0, -2.2289, 0, 0, 1, 0.21966, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152066, 0, 1, 0, -2.2008, 0, 0, 1, 0.228586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159894, 0, 1, 0, -2.1727, 0, 0, 1, 0.237513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168706, 0, 1, 0, -2.14533, 0, 0, 1, 0.246978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177517, 0, 1, 0, -2.11796, 0, 0, 1, 0.256443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186329, 0, 1, 0, -2.09059, 0, 0, 1, 0.265908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19514, 0, 1, 0, -2.06322, 0, 0, 1, 0.275373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203952, 0, 1, 0, -2.03585, 0, 0, 1, 0.284838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212763, 0, 1, 0, -2.00848, 0, 0, 1, 0.294304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221575, 0, 1, 0, -1.98111, 0, 0, 1, 0.303769, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230386, 0, 1, 0, -1.95373, 0, 0, 1, 0.313234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239198, 0, 1, 0, -1.92636, 0, 0, 1, 0.322699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.248009, 0, 1, 0, -1.89899, 0, 0, 1, 0.332164, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.25682, 0, 1, 0, -1.87162, 0, 0, 1, 0.341629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265632, 0, 1, 0, -1.84425, 0, 0, 1, 0.351094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157625, 0, 1, 0, -2.38684, 0, 0, 1, 0.0764872, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168826, 0, 1, 0, -2.36809, 0, 0, 1, 0.0782954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.180028, 0, 1, 0, -2.34934, 0, 0, 1, 0.0801036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.191229, 0, 1, 0, -2.3306, 0, 0, 1, 0.0819118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20243, 0, 1, 0, -2.31185, 0, 0, 1, 0.08372, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213631, 0, 1, 0, -2.2931, 0, 0, 1, 0.0855282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.224833, 0, 1, 0, -2.27436, 0, 0, 1, 0.0873364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236829, 0, 1, 0, -2.25646, 0, 0, 1, 0.0912018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.248824, 0, 1, 0, -2.23857, 0, 0, 1, 0.0950673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26082, 0, 1, 0, -2.22068, 0, 0, 1, 0.0989327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.272816, 0, 1, 0, -2.20278, 0, 0, 1, 0.102798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.284812, 0, 1, 0, -2.18489, 0, 0, 1, 0.106664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.296808, 0, 1, 0, -2.167, 0, 0, 1, 0.110529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.308803, 0, 1, 0, -2.14911, 0, 0, 1, 0.114394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.320799, 0, 1, 0, -2.13121, 0, 0, 1, 0.11826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.332795, 0, 1, 0, -2.11332, 0, 0, 1, 0.122125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.344791, 0, 1, 0, -2.09543, 0, 0, 1, 0.125991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.356787, 0, 1, 0, -2.07753, 0, 0, 1, 0.129856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.368782, 0, 1, 0, -2.05964, 0, 0, 1, 0.133721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154531, 0, 1, 0, -2.33375, 0, 0, 1, 0.110889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167551, 0, 1, 0, -2.31132, 0, 0, 1, 0.119083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.180571, 0, 1, 0, -2.28888, 0, 0, 1, 0.127278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193592, 0, 1, 0, -2.26644, 0, 0, 1, 0.135473, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206612, 0, 1, 0, -2.24401, 0, 0, 1, 0.143667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219632, 0, 1, 0, -2.22157, 0, 0, 1, 0.151862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232652, 0, 1, 0, -2.19913, 0, 0, 1, 0.160056, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.244616, 0, 1, 0, -2.17819, 0, 0, 1, 0.16991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.25658, 0, 1, 0, -2.15725, 0, 0, 1, 0.179764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268543, 0, 1, 0, -2.13631, 0, 0, 1, 0.189618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280507, 0, 1, 0, -2.11537, 0, 0, 1, 0.199472, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29247, 0, 1, 0, -2.09443, 0, 0, 1, 0.209326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.304434, 0, 1, 0, -2.07348, 0, 0, 1, 0.21918, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316398, 0, 1, 0, -2.05254, 0, 0, 1, 0.229034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.328361, 0, 1, 0, -2.0316, 0, 0, 1, 0.238888, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.340325, 0, 1, 0, -2.01066, 0, 0, 1, 0.248742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.352289, 0, 1, 0, -1.98972, 0, 0, 1, 0.258596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.364252, 0, 1, 0, -1.96878, 0, 0, 1, 0.26845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.376216, 0, 1, 0, -1.94783, 0, 0, 1, 0.278304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0924356, 0, 1, 0, -2.20474, 0, 0, 1, 0.281723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0948138, 0, 1, 0, -2.17715, 0, 0, 1, 0.29547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.097192, 0, 1, 0, -2.14957, 0, 0, 1, 0.309217, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0995701, 0, 1, 0, -2.12199, 0, 0, 1, 0.322964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101948, 0, 1, 0, -2.09441, 0, 0, 1, 0.33671, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104326, 0, 1, 0, -2.06683, 0, 0, 1, 0.350457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106705, 0, 1, 0, -2.03925, 0, 0, 1, 0.364204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0966323, 0, 1, 0, -2.01347, 0, 0, 1, 0.366976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.08656, 0, 1, 0, -1.9877, 0, 0, 1, 0.369747, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0764877, 0, 1, 0, -1.96192, 0, 0, 1, 0.372519, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0664154, 0, 1, 0, -1.93615, 0, 0, 1, 0.37529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0563431, 0, 1, 0, -1.91037, 0, 0, 1, 0.378062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0462708, 0, 1, 0, -1.8846, 0, 0, 1, 0.380834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0361985, 0, 1, 0, -1.85882, 0, 0, 1, 0.383605, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0261262, 0, 1, 0, -1.83305, 0, 0, 1, 0.386377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0160539, 0, 1, 0, -1.80728, 0, 0, 1, 0.389148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00598154, 0, 1, 0, -1.7815, 0, 0, 1, 0.39192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00409077, 0, 1, 0, -1.75573, 0, 0, 1, 0.394692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0141631, 0, 1, 0, -1.72995, 0, 0, 1, 0.397463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0544097, 0, 1, 0, -2.14008, 0, 0, 1, 0.358303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0469809, 0, 1, 0, -2.11484, 0, 0, 1, 0.373719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0395521, 0, 1, 0, -2.0896, 0, 0, 1, 0.389136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0321233, 0, 1, 0, -2.06437, 0, 0, 1, 0.404552, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0246944, 0, 1, 0, -2.03913, 0, 0, 1, 0.419968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0172656, 0, 1, 0, -2.01389, 0, 0, 1, 0.435384, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00983677, 0, 1, 0, -1.98865, 0, 0, 1, 0.4508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00240794, 0, 1, 0, -1.96341, 0, 0, 1, 0.466217, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00502089, 0, 1, 0, -1.93817, 0, 0, 1, 0.481633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0124497, 0, 1, 0, -1.91293, 0, 0, 1, 0.497049, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0198786, 0, 1, 0, -1.8877, 0, 0, 1, 0.512465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0273074, 0, 1, 0, -1.86246, 0, 0, 1, 0.527881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0347362, 0, 1, 0, -1.83722, 0, 0, 1, 0.543298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0817933, 0, 1, 0, -2.51689, 0, 0, 1, 0.147713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0869821, 0, 1, 0, -2.48763, 0, 0, 1, 0.153753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0921709, 0, 1, 0, -2.45836, 0, 0, 1, 0.159794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0973597, 0, 1, 0, -2.4291, 0, 0, 1, 0.165834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102549, 0, 1, 0, -2.39984, 0, 0, 1, 0.171874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107737, 0, 1, 0, -2.37057, 0, 0, 1, 0.177915, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112926, 0, 1, 0, -2.34131, 0, 0, 1, 0.183955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120754, 0, 1, 0, -2.31321, 0, 0, 1, 0.192881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128582, 0, 1, 0, -2.28511, 0, 0, 1, 0.201808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13641, 0, 1, 0, -2.25701, 0, 0, 1, 0.210734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144239, 0, 1, 0, -2.2289, 0, 0, 1, 0.21966, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152067, 0, 1, 0, -2.2008, 0, 0, 1, 0.228587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159895, 0, 1, 0, -2.1727, 0, 0, 1, 0.237513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168706, 0, 1, 0, -2.14533, 0, 0, 1, 0.246978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177518, 0, 1, 0, -2.11796, 0, 0, 1, 0.256443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186329, 0, 1, 0, -2.09059, 0, 0, 1, 0.265909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195141, 0, 1, 0, -2.06322, 0, 0, 1, 0.275374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203952, 0, 1, 0, -2.03585, 0, 0, 1, 0.284839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212764, 0, 1, 0, -2.00848, 0, 0, 1, 0.294304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221575, 0, 1, 0, -1.98111, 0, 0, 1, 0.303769, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230387, 0, 1, 0, -1.95373, 0, 0, 1, 0.313234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239198, 0, 1, 0, -1.92636, 0, 0, 1, 0.322699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.24801, 0, 1, 0, -1.89899, 0, 0, 1, 0.332165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256821, 0, 1, 0, -1.87162, 0, 0, 1, 0.34163, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265633, 0, 1, 0, -1.84425, 0, 0, 1, 0.351095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157625, 0, 1, 0, -2.38684, 0, 0, 1, 0.076487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168827, 0, 1, 0, -2.36809, 0, 0, 1, 0.0782953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.180028, 0, 1, 0, -2.34934, 0, 0, 1, 0.0801036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.191229, 0, 1, 0, -2.3306, 0, 0, 1, 0.0819119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20243, 0, 1, 0, -2.31185, 0, 0, 1, 0.0837201, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213631, 0, 1, 0, -2.2931, 0, 0, 1, 0.0855284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.224833, 0, 1, 0, -2.27436, 0, 0, 1, 0.0873367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236829, 0, 1, 0, -2.25646, 0, 0, 1, 0.0912021, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.248824, 0, 1, 0, -2.23857, 0, 0, 1, 0.0950675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.26082, 0, 1, 0, -2.22068, 0, 0, 1, 0.0989329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.272816, 0, 1, 0, -2.20278, 0, 0, 1, 0.102798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.284812, 0, 1, 0, -2.18489, 0, 0, 1, 0.106664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.296808, 0, 1, 0, -2.167, 0, 0, 1, 0.110529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.308804, 0, 1, 0, -2.14911, 0, 0, 1, 0.114395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.3208, 0, 1, 0, -2.13121, 0, 0, 1, 0.11826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.332796, 0, 1, 0, -2.11332, 0, 0, 1, 0.122125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.344792, 0, 1, 0, -2.09543, 0, 0, 1, 0.125991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.356787, 0, 1, 0, -2.07753, 0, 0, 1, 0.129856, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.368783, 0, 1, 0, -2.05964, 0, 0, 1, 0.133722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154531, 0, 1, 0, -2.33375, 0, 0, 1, 0.110889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167552, 0, 1, 0, -2.31132, 0, 0, 1, 0.119083, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.180572, 0, 1, 0, -2.28888, 0, 0, 1, 0.127278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193592, 0, 1, 0, -2.26644, 0, 0, 1, 0.135472, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206612, 0, 1, 0, -2.24401, 0, 0, 1, 0.143667, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219633, 0, 1, 0, -2.22157, 0, 0, 1, 0.151862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232653, 0, 1, 0, -2.19913, 0, 0, 1, 0.160056, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.244617, 0, 1, 0, -2.17819, 0, 0, 1, 0.16991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25658, 0, 1, 0, -2.15725, 0, 0, 1, 0.179764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268544, 0, 1, 0, -2.13631, 0, 0, 1, 0.189618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280508, 0, 1, 0, -2.11537, 0, 0, 1, 0.199472, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.292471, 0, 1, 0, -2.09443, 0, 0, 1, 0.209326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.304435, 0, 1, 0, -2.07348, 0, 0, 1, 0.21918, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.316399, 0, 1, 0, -2.05254, 0, 0, 1, 0.229034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.328362, 0, 1, 0, -2.0316, 0, 0, 1, 0.238888, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.340326, 0, 1, 0, -2.01066, 0, 0, 1, 0.248742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.352289, 0, 1, 0, -1.98972, 0, 0, 1, 0.258596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.364253, 0, 1, 0, -1.96878, 0, 0, 1, 0.26845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.376217, 0, 1, 0, -1.94783, 0, 0, 1, 0.278304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0774743, 0, 1, 0, -2.19956, 0, 0, 1, 0.276733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0804347, 0, 1, 0, -2.17414, 0, 0, 1, 0.292218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0833951, 0, 1, 0, -2.14871, 0, 0, 1, 0.307703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0863555, 0, 1, 0, -2.12329, 0, 0, 1, 0.323189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.089316, 0, 1, 0, -2.09787, 0, 0, 1, 0.338674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0922764, 0, 1, 0, -2.07244, 0, 0, 1, 0.35416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0952368, 0, 1, 0, -2.04702, 0, 0, 1, 0.369645, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0873291, 0, 1, 0, -2.02128, 0, 0, 1, 0.376754, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0794214, 0, 1, 0, -1.99554, 0, 0, 1, 0.383862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0715137, 0, 1, 0, -1.96981, 0, 0, 1, 0.390971, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.063606, 0, 1, 0, -1.94407, 0, 0, 1, 0.39808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0556984, 0, 1, 0, -1.91833, 0, 0, 1, 0.405188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0477907, 0, 1, 0, -1.89259, 0, 0, 1, 0.412297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.039883, 0, 1, 0, -1.86685, 0, 0, 1, 0.419406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0319753, 0, 1, 0, -1.84111, 0, 0, 1, 0.426514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0240676, 0, 1, 0, -1.81538, 0, 0, 1, 0.433623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0161599, 0, 1, 0, -1.78964, 0, 0, 1, 0.440732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00825224, 0, 1, 0, -1.7639, 0, 0, 1, 0.44784, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.000344549, 0, 1, 0, -1.73816, 0, 0, 1, 0.454949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107623, 0, 1, 0, -2.7116, 0, 0, 1, 0.141168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120362, 0, 1, 0, -2.70311, 0, 0, 1, 0.164579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133101, 0, 1, 0, -2.69463, 0, 0, 1, 0.187991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145839, 0, 1, 0, -2.68614, 0, 0, 1, 0.211402, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147938, 0, 1, 0, -2.66514, 0, 0, 1, 0.217829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150037, 0, 1, 0, -2.64414, 0, 0, 1, 0.224255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152135, 0, 1, 0, -2.62314, 0, 0, 1, 0.230681, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154234, 0, 1, 0, -2.60214, 0, 0, 1, 0.237107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156332, 0, 1, 0, -2.58114, 0, 0, 1, 0.243534, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158431, 0, 1, 0, -2.56014, 0, 0, 1, 0.24996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160529, 0, 1, 0, -2.53914, 0, 0, 1, 0.256386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162628, 0, 1, 0, -2.51814, 0, 0, 1, 0.262812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164726, 0, 1, 0, -2.49714, 0, 0, 1, 0.269239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170481, 0, 1, 0, -2.47246, 0, 0, 1, 0.280381, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.176236, 0, 1, 0, -2.44779, 0, 0, 1, 0.291524, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181991, 0, 1, 0, -2.42311, 0, 0, 1, 0.302666, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187746, 0, 1, 0, -2.39844, 0, 0, 1, 0.313809, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193501, 0, 1, 0, -2.37376, 0, 0, 1, 0.324951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199256, 0, 1, 0, -2.34909, 0, 0, 1, 0.336094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205011, 0, 1, 0, -2.32441, 0, 0, 1, 0.347237, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213803, 0, 1, 0, -2.30766, 0, 0, 1, 0.357577, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222596, 0, 1, 0, -2.2909, 0, 0, 1, 0.367917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231388, 0, 1, 0, -2.27415, 0, 0, 1, 0.378256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240181, 0, 1, 0, -2.25739, 0, 0, 1, 0.388596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.248973, 0, 1, 0, -2.24064, 0, 0, 1, 0.398936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.257765, 0, 1, 0, -2.22388, 0, 0, 1, 0.409276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.266558, 0, 1, 0, -2.20712, 0, 0, 1, 0.419616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.284049, 0, 1, 0, -2.18885, 0, 0, 1, 0.420973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.301539, 0, 1, 0, -2.17058, 0, 0, 1, 0.42233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31903, 0, 1, 0, -2.15231, 0, 0, 1, 0.423686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.33652, 0, 1, 0, -2.13404, 0, 0, 1, 0.425043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.354011, 0, 1, 0, -2.11577, 0, 0, 1, 0.4264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.371501, 0, 1, 0, -2.0975, 0, 0, 1, 0.427757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.388992, 0, 1, 0, -2.07923, 0, 0, 1, 0.429113, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.406483, 0, 1, 0, -2.06096, 0, 0, 1, 0.43047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.423973, 0, 1, 0, -2.04269, 0, 0, 1, 0.431827, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441464, 0, 1, 0, -2.02442, 0, 0, 1, 0.433183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181094, 0, 1, 0, -2.56862, 0, 0, 1, 0.285205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.184702, 0, 1, 0, -2.54895, 0, 0, 1, 0.296246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18831, 0, 1, 0, -2.52928, 0, 0, 1, 0.307287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.191917, 0, 1, 0, -2.50961, 0, 0, 1, 0.318327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195525, 0, 1, 0, -2.48995, 0, 0, 1, 0.329368, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199133, 0, 1, 0, -2.47028, 0, 0, 1, 0.340409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202741, 0, 1, 0, -2.45061, 0, 0, 1, 0.35145, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204418, 0, 1, 0, -2.43389, 0, 0, 1, 0.367993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206095, 0, 1, 0, -2.41717, 0, 0, 1, 0.384536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207772, 0, 1, 0, -2.40044, 0, 0, 1, 0.401079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.209449, 0, 1, 0, -2.38372, 0, 0, 1, 0.417622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211126, 0, 1, 0, -2.367, 0, 0, 1, 0.434166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212803, 0, 1, 0, -2.35028, 0, 0, 1, 0.450709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21448, 0, 1, 0, -2.33356, 0, 0, 1, 0.467252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216157, 0, 1, 0, -2.31683, 0, 0, 1, 0.483795, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217834, 0, 1, 0, -2.30011, 0, 0, 1, 0.500338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219511, 0, 1, 0, -2.28339, 0, 0, 1, 0.516882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221189, 0, 1, 0, -2.26667, 0, 0, 1, 0.533425, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222866, 0, 1, 0, -2.24995, 0, 0, 1, 0.549968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26003, 0, 1, 0, -2.42057, 0, 0, 1, 0.279244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.271594, 0, 1, 0, -2.40421, 0, 0, 1, 0.288246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.283157, 0, 1, 0, -2.38785, 0, 0, 1, 0.297248, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29472, 0, 1, 0, -2.37149, 0, 0, 1, 0.30625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306284, 0, 1, 0, -2.35514, 0, 0, 1, 0.315252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.317847, 0, 1, 0, -2.33878, 0, 0, 1, 0.324254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.329411, 0, 1, 0, -2.32242, 0, 0, 1, 0.333256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.338498, 0, 1, 0, -2.30463, 0, 0, 1, 0.33948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.347585, 0, 1, 0, -2.28684, 0, 0, 1, 0.345705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.356672, 0, 1, 0, -2.26905, 0, 0, 1, 0.351929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.365759, 0, 1, 0, -2.25127, 0, 0, 1, 0.358154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.374846, 0, 1, 0, -2.23348, 0, 0, 1, 0.364378, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.383934, 0, 1, 0, -2.21569, 0, 0, 1, 0.370603, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.393021, 0, 1, 0, -2.1979, 0, 0, 1, 0.376827, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.402108, 0, 1, 0, -2.18011, 0, 0, 1, 0.383051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.411195, 0, 1, 0, -2.16233, 0, 0, 1, 0.389276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.420282, 0, 1, 0, -2.14454, 0, 0, 1, 0.395501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.42937, 0, 1, 0, -2.12675, 0, 0, 1, 0.401725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.438457, 0, 1, 0, -2.10896, 0, 0, 1, 0.407949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.276457, 0, 1, 0, -2.32001, 0, 0, 1, 0.381396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.281856, 0, 1, 0, -2.29885, 0, 0, 1, 0.396118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287255, 0, 1, 0, -2.27768, 0, 0, 1, 0.410839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.292654, 0, 1, 0, -2.25652, 0, 0, 1, 0.425561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.298053, 0, 1, 0, -2.23535, 0, 0, 1, 0.440282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303452, 0, 1, 0, -2.21419, 0, 0, 1, 0.455004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.308851, 0, 1, 0, -2.19303, 0, 0, 1, 0.469725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31425, 0, 1, 0, -2.17186, 0, 0, 1, 0.484447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.319649, 0, 1, 0, -2.1507, 0, 0, 1, 0.499168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.325048, 0, 1, 0, -2.12953, 0, 0, 1, 0.51389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330447, 0, 1, 0, -2.10837, 0, 0, 1, 0.528611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.335846, 0, 1, 0, -2.0872, 0, 0, 1, 0.543332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.341245, 0, 1, 0, -2.06604, 0, 0, 1, 0.558054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107622, 0, 1, 0, -2.7116, 0, 0, 1, 0.141168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120361, 0, 1, 0, -2.70311, 0, 0, 1, 0.164579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1331, 0, 1, 0, -2.69463, 0, 0, 1, 0.187991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145839, 0, 1, 0, -2.68614, 0, 0, 1, 0.211403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147938, 0, 1, 0, -2.66514, 0, 0, 1, 0.217829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150036, 0, 1, 0, -2.64414, 0, 0, 1, 0.224255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152135, 0, 1, 0, -2.62314, 0, 0, 1, 0.230681, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154233, 0, 1, 0, -2.60214, 0, 0, 1, 0.237108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156332, 0, 1, 0, -2.58114, 0, 0, 1, 0.243534, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158431, 0, 1, 0, -2.56014, 0, 0, 1, 0.24996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.160529, 0, 1, 0, -2.53914, 0, 0, 1, 0.256386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162628, 0, 1, 0, -2.51814, 0, 0, 1, 0.262813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164726, 0, 1, 0, -2.49714, 0, 0, 1, 0.269239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170481, 0, 1, 0, -2.47246, 0, 0, 1, 0.280381, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.176236, 0, 1, 0, -2.44779, 0, 0, 1, 0.291524, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181991, 0, 1, 0, -2.42311, 0, 0, 1, 0.302666, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187746, 0, 1, 0, -2.39844, 0, 0, 1, 0.313809, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193501, 0, 1, 0, -2.37376, 0, 0, 1, 0.324951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199256, 0, 1, 0, -2.34909, 0, 0, 1, 0.336094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205011, 0, 1, 0, -2.32441, 0, 0, 1, 0.347236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213803, 0, 1, 0, -2.30766, 0, 0, 1, 0.357576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222596, 0, 1, 0, -2.2909, 0, 0, 1, 0.367916, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231388, 0, 1, 0, -2.27415, 0, 0, 1, 0.378256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240181, 0, 1, 0, -2.25739, 0, 0, 1, 0.388596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.248973, 0, 1, 0, -2.24064, 0, 0, 1, 0.398936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.257766, 0, 1, 0, -2.22388, 0, 0, 1, 0.409276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.266558, 0, 1, 0, -2.20712, 0, 0, 1, 0.419616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.284049, 0, 1, 0, -2.18885, 0, 0, 1, 0.420973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301539, 0, 1, 0, -2.17058, 0, 0, 1, 0.422329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31903, 0, 1, 0, -2.15231, 0, 0, 1, 0.423686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.33652, 0, 1, 0, -2.13404, 0, 0, 1, 0.425042, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.354011, 0, 1, 0, -2.11577, 0, 0, 1, 0.426399, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.371502, 0, 1, 0, -2.0975, 0, 0, 1, 0.427755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.388992, 0, 1, 0, -2.07923, 0, 0, 1, 0.429112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.406483, 0, 1, 0, -2.06096, 0, 0, 1, 0.430468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.423973, 0, 1, 0, -2.04269, 0, 0, 1, 0.431825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.441464, 0, 1, 0, -2.02441, 0, 0, 1, 0.433182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.181094, 0, 1, 0, -2.56862, 0, 0, 1, 0.285205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.184702, 0, 1, 0, -2.54895, 0, 0, 1, 0.296245, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18831, 0, 1, 0, -2.52928, 0, 0, 1, 0.307286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.191918, 0, 1, 0, -2.50961, 0, 0, 1, 0.318327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195525, 0, 1, 0, -2.48995, 0, 0, 1, 0.329368, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199133, 0, 1, 0, -2.47028, 0, 0, 1, 0.340409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202741, 0, 1, 0, -2.45061, 0, 0, 1, 0.351449, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204418, 0, 1, 0, -2.43389, 0, 0, 1, 0.367993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206095, 0, 1, 0, -2.41717, 0, 0, 1, 0.384536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207772, 0, 1, 0, -2.40044, 0, 0, 1, 0.401079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.209449, 0, 1, 0, -2.38372, 0, 0, 1, 0.417622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211126, 0, 1, 0, -2.367, 0, 0, 1, 0.434165, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212803, 0, 1, 0, -2.35028, 0, 0, 1, 0.450709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.21448, 0, 1, 0, -2.33356, 0, 0, 1, 0.467252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216157, 0, 1, 0, -2.31683, 0, 0, 1, 0.483795, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.217835, 0, 1, 0, -2.30011, 0, 0, 1, 0.500338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219512, 0, 1, 0, -2.28339, 0, 0, 1, 0.516881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221189, 0, 1, 0, -2.26667, 0, 0, 1, 0.533425, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222866, 0, 1, 0, -2.24995, 0, 0, 1, 0.549968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.26003, 0, 1, 0, -2.42057, 0, 0, 1, 0.279244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.271594, 0, 1, 0, -2.40421, 0, 0, 1, 0.288246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.283157, 0, 1, 0, -2.38785, 0, 0, 1, 0.297248, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.29472, 0, 1, 0, -2.3715, 0, 0, 1, 0.30625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306284, 0, 1, 0, -2.35514, 0, 0, 1, 0.315252, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.317847, 0, 1, 0, -2.33878, 0, 0, 1, 0.324254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.32941, 0, 1, 0, -2.32242, 0, 0, 1, 0.333256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.338498, 0, 1, 0, -2.30463, 0, 0, 1, 0.33948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.347585, 0, 1, 0, -2.28684, 0, 0, 1, 0.345705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.356672, 0, 1, 0, -2.26905, 0, 0, 1, 0.351929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.365759, 0, 1, 0, -2.25127, 0, 0, 1, 0.358154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.374846, 0, 1, 0, -2.23348, 0, 0, 1, 0.364378, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.383934, 0, 1, 0, -2.21569, 0, 0, 1, 0.370602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.393021, 0, 1, 0, -2.1979, 0, 0, 1, 0.376827, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.402108, 0, 1, 0, -2.18011, 0, 0, 1, 0.383051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.411195, 0, 1, 0, -2.16233, 0, 0, 1, 0.389276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.420282, 0, 1, 0, -2.14454, 0, 0, 1, 0.3955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.42937, 0, 1, 0, -2.12675, 0, 0, 1, 0.401724, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.438457, 0, 1, 0, -2.10896, 0, 0, 1, 0.407949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.276457, 0, 1, 0, -2.32001, 0, 0, 1, 0.381396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.281856, 0, 1, 0, -2.29885, 0, 0, 1, 0.396118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287255, 0, 1, 0, -2.27768, 0, 0, 1, 0.410839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.292654, 0, 1, 0, -2.25652, 0, 0, 1, 0.42556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.298053, 0, 1, 0, -2.23535, 0, 0, 1, 0.440282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.303452, 0, 1, 0, -2.21419, 0, 0, 1, 0.455003, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.308851, 0, 1, 0, -2.19302, 0, 0, 1, 0.469725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.314249, 0, 1, 0, -2.17186, 0, 0, 1, 0.484446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.319649, 0, 1, 0, -2.1507, 0, 0, 1, 0.499167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.325048, 0, 1, 0, -2.12953, 0, 0, 1, 0.513889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330447, 0, 1, 0, -2.10837, 0, 0, 1, 0.52861, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.335846, 0, 1, 0, -2.0872, 0, 0, 1, 0.543331, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.341245, 0, 1, 0, -2.06604, 0, 0, 1, 0.558053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0843876, 0, 1, 0, -2.50226, 0, 0, 1, 0.150733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0843877, 0, 1, 0, -2.50226, 0, 0, 1, 0.150733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113992, 0, 1, 0, -2.70736, 0, 0, 1, 0.152873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113992, 0, 1, 0, -2.70736, 0, 0, 1, 0.152873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0111679, 0, 1, 0, -2.57126, 0, 0, 1, 0.217149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0111676, 0, 1, 0, -2.57126, 0, 0, 1, 0.217149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.000492018, 0, 1, 0, -2.69907, 0, 0, 1, -0.0964075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000840696, 0, 1, 0, -2.62537, 0, 0, 1, -0.141436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0111882, 0, 1, 0, -2.53974, 0, 0, 1, -0.143182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0461582, 0, 1, 0, -2.54992, 0, 0, 1, -0.141744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00558309, 0, 1, 0, -2.6108, 0, 0, 1, -0.155669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00321279, 0, 1, 0, -2.53729, 0, 0, 1, -0.169546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0519922, 0, 1, 0, -2.63765, 0, 0, 1, -0.124097, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0814815, 0, 1, 0, -2.5577, 0, 0, 1, -0.118408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0704042, 0, 1, 0, -2.6103, 0, 0, 1, -0.124866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129557, 0, 1, 0, -2.63338, 0, 0, 1, -0.0602745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132644, 0, 1, 0, -2.51696, 0, 0, 1, -0.0851913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149431, 0, 1, 0, -2.58763, 0, 0, 1, -0.0704162, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157399, 0, 1, 0, -2.50496, 0, 0, 1, -0.0685547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13532, 0, 1, 0, -2.54958, 0, 0, 1, -0.0417178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116066, 0, 1, 0, -2.4588, 0, 0, 1, -0.0331823, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153767, 0, 1, 0, -2.51421, 0, 0, 1, -0.0350055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161014, 0, 1, 0, -2.54079, 0, 0, 1, -0.0291154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129557, 0, 1, 0, -2.63338, 0, 0, 1, -0.0602746, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132644, 0, 1, 0, -2.51696, 0, 0, 1, -0.0851914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14943, 0, 1, 0, -2.58763, 0, 0, 1, -0.0704162, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157399, 0, 1, 0, -2.50496, 0, 0, 1, -0.0685548, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13532, 0, 1, 0, -2.54958, 0, 0, 1, -0.0417178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116066, 0, 1, 0, -2.4588, 0, 0, 1, -0.0331824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153767, 0, 1, 0, -2.51421, 0, 0, 1, -0.0350056, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161014, 0, 1, 0, -2.54079, 0, 0, 1, -0.0291156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00919855, 0, 1, 0, -2.73118, 0, 0, 1, -0.0949242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0340483, 0, 1, 0, -2.71163, 0, 0, 1, -0.162345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0197722, 0, 1, 0, -2.64742, 0, 0, 1, -0.196799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0111679, 0, 1, 0, -2.57126, 0, 0, 1, 0.217149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0111676, 0, 1, 0, -2.57126, 0, 0, 1, 0.217149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.000492018, 0, 1, 0, -2.69907, 0, 0, 1, -0.0964075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000840696, 0, 1, 0, -2.62537, 0, 0, 1, -0.141436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0111882, 0, 1, 0, -2.53974, 0, 0, 1, -0.143182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0461582, 0, 1, 0, -2.54992, 0, 0, 1, -0.141744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00558309, 0, 1, 0, -2.6108, 0, 0, 1, -0.155669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00321279, 0, 1, 0, -2.53729, 0, 0, 1, -0.169546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0519922, 0, 1, 0, -2.63765, 0, 0, 1, -0.124097, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0814815, 0, 1, 0, -2.5577, 0, 0, 1, -0.118408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0704042, 0, 1, 0, -2.6103, 0, 0, 1, -0.124866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129557, 0, 1, 0, -2.63338, 0, 0, 1, -0.0602745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132644, 0, 1, 0, -2.51696, 0, 0, 1, -0.0851913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149431, 0, 1, 0, -2.58763, 0, 0, 1, -0.0704162, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157399, 0, 1, 0, -2.50496, 0, 0, 1, -0.0685547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13532, 0, 1, 0, -2.54958, 0, 0, 1, -0.0417178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116066, 0, 1, 0, -2.4588, 0, 0, 1, -0.0331823, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153767, 0, 1, 0, -2.51421, 0, 0, 1, -0.0350055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161014, 0, 1, 0, -2.54079, 0, 0, 1, -0.0291154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129557, 0, 1, 0, -2.63338, 0, 0, 1, -0.0602746, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132644, 0, 1, 0, -2.51696, 0, 0, 1, -0.0851914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14943, 0, 1, 0, -2.58763, 0, 0, 1, -0.0704162, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157399, 0, 1, 0, -2.50496, 0, 0, 1, -0.0685548, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13532, 0, 1, 0, -2.54958, 0, 0, 1, -0.0417178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116066, 0, 1, 0, -2.4588, 0, 0, 1, -0.0331824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153767, 0, 1, 0, -2.51421, 0, 0, 1, -0.0350056, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161014, 0, 1, 0, -2.54079, 0, 0, 1, -0.0291156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00919855, 0, 1, 0, -2.73118, 0, 0, 1, -0.0949242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0340483, 0, 1, 0, -2.71163, 0, 0, 1, -0.162345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0197722, 0, 1, 0, -2.64742, 0, 0, 1, -0.196799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -1.82292, 0, 0, 1, 0.0712271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.92857e-08, 0, 1, 0, -1.79225, 0, 0, 1, 0.0968331, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.14286e-08, 0, 1, 0, -1.76158, 0, 0, 1, 0.122439, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.35714e-08, 0, 1, 0, -1.73091, 0, 0, 1, 0.148045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-08, 0, 1, 0, -1.70024, 0, 0, 1, 0.173651, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.35714e-08, 0, 1, 0, -1.66822, 0, 0, 1, 0.197547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.14286e-08, 0, 1, 0, -1.63619, 0, 0, 1, 0.221443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.92857e-08, 0, 1, 0, -1.60417, 0, 0, 1, 0.24534, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -1.57214, 0, 0, 1, 0.269236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.82027, 0, 0, 1, -0.143989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.01786e-08, 0, 1, 0, -1.78715, 0, 0, 1, -0.157488, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.25e-08, 0, 1, 0, -1.75403, 0, 0, 1, -0.170987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.48214e-08, 0, 1, 0, -1.72091, 0, 0, 1, -0.184486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.07143e-07, 0, 1, 0, -1.68779, 0, 0, 1, -0.197986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.58928e-08, 0, 1, 0, -1.65382, 0, 0, 1, -0.209189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.46429e-08, 0, 1, 0, -1.61985, 0, 0, 1, -0.220393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.33929e-08, 0, 1, 0, -1.58588, 0, 0, 1, -0.231597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -1.55191, 0, 0, 1, -0.2428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117903, 0, 1, 0, -1.82554, 0, 0, 1, -0.114089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132943, 0, 1, 0, -1.79374, 0, 0, 1, -0.125389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147983, 0, 1, 0, -1.76194, 0, 0, 1, -0.13669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163023, 0, 1, 0, -1.73014, 0, 0, 1, -0.147991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178063, 0, 1, 0, -1.69834, 0, 0, 1, -0.159292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198103, 0, 1, 0, -1.67186, 0, 0, 1, -0.160932, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.218142, 0, 1, 0, -1.64537, 0, 0, 1, -0.162573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.238181, 0, 1, 0, -1.61889, 0, 0, 1, -0.164214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231492, 0, 1, 0, -1.56516, 0, 0, 1, -0.194605, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155462, 0, 1, 0, -1.83936, 0, 0, 1, -0.0201313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.180889, 0, 1, 0, -1.81, 0, 0, 1, -0.0181389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206317, 0, 1, 0, -1.78065, 0, 0, 1, -0.0161465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231745, 0, 1, 0, -1.7513, 0, 0, 1, -0.014154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.257173, 0, 1, 0, -1.72195, 0, 0, 1, -0.0121616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.278512, 0, 1, 0, -1.68942, 0, 0, 1, -0.0101483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.299851, 0, 1, 0, -1.65689, 0, 0, 1, -0.00813496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.32119, 0, 1, 0, -1.62437, 0, 0, 1, -0.00612162, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.342529, 0, 1, 0, -1.59184, 0, 0, 1, -0.00410829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0989902, 0, 1, 0, -1.83035, 0, 0, 1, 0.0500213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115215, 0, 1, 0, -1.79985, 0, 0, 1, 0.0724254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131441, 0, 1, 0, -1.76934, 0, 0, 1, 0.0948295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147666, 0, 1, 0, -1.73884, 0, 0, 1, 0.117234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163891, 0, 1, 0, -1.70833, 0, 0, 1, 0.139638, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179289, 0, 1, 0, -1.67589, 0, 0, 1, 0.159799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194687, 0, 1, 0, -1.64345, 0, 0, 1, 0.179961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210085, 0, 1, 0, -1.61101, 0, 0, 1, 0.200122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225483, 0, 1, 0, -1.57856, 0, 0, 1, 0.220284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117903, 0, 1, 0, -1.82554, 0, 0, 1, -0.114089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132943, 0, 1, 0, -1.79374, 0, 0, 1, -0.125389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147983, 0, 1, 0, -1.76194, 0, 0, 1, -0.13669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163023, 0, 1, 0, -1.73014, 0, 0, 1, -0.147991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178063, 0, 1, 0, -1.69834, 0, 0, 1, -0.159292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198102, 0, 1, 0, -1.67186, 0, 0, 1, -0.160933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.218142, 0, 1, 0, -1.64538, 0, 0, 1, -0.162573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238181, 0, 1, 0, -1.61889, 0, 0, 1, -0.164214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231492, 0, 1, 0, -1.56516, 0, 0, 1, -0.194605, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155462, 0, 1, 0, -1.83936, 0, 0, 1, -0.0201313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18089, 0, 1, 0, -1.81, 0, 0, 1, -0.0181389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206318, 0, 1, 0, -1.78065, 0, 0, 1, -0.0161465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231746, 0, 1, 0, -1.7513, 0, 0, 1, -0.0141541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.257174, 0, 1, 0, -1.72195, 0, 0, 1, -0.0121617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.278513, 0, 1, 0, -1.68942, 0, 0, 1, -0.0101483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.299852, 0, 1, 0, -1.65689, 0, 0, 1, -0.00813487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.321191, 0, 1, 0, -1.62437, 0, 0, 1, -0.00612143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.34253, 0, 1, 0, -1.59184, 0, 0, 1, -0.004108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0989903, 0, 1, 0, -1.83035, 0, 0, 1, 0.0500213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115215, 0, 1, 0, -1.79985, 0, 0, 1, 0.0724253, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131441, 0, 1, 0, -1.76934, 0, 0, 1, 0.0948293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147666, 0, 1, 0, -1.73884, 0, 0, 1, 0.117233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163891, 0, 1, 0, -1.70833, 0, 0, 1, 0.139637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179289, 0, 1, 0, -1.67589, 0, 0, 1, 0.159799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194687, 0, 1, 0, -1.64345, 0, 0, 1, 0.17996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210084, 0, 1, 0, -1.61101, 0, 0, 1, 0.200122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225482, 0, 1, 0, -1.57856, 0, 0, 1, 0.220283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.25e-07, 0, 1, 0, -1.54012, 0, 0, 1, 0.293132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -1.50809, 0, 0, 1, 0.317028, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.60714e-07, 0, 1, 0, -1.47607, 0, 0, 1, 0.340924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-07, 0, 1, 0, -1.44404, 0, 0, 1, 0.36482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 4.91071e-08, 0, 1, 0, -1.51794, 0, 0, 1, -0.254004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.03571e-08, 0, 1, 0, -1.48397, 0, 0, 1, -0.265208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.11607e-07, 0, 1, 0, -1.45, 0, 0, 1, -0.276411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -1.41603, 0, 0, 1, -0.287615, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.24485, 0, 1, 0, -1.53187, 0, 0, 1, -0.203433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258207, 0, 1, 0, -1.49857, 0, 0, 1, -0.212261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.271564, 0, 1, 0, -1.46527, 0, 0, 1, -0.221089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.284921, 0, 1, 0, -1.43198, 0, 0, 1, -0.229917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.363868, 0, 1, 0, -1.55931, 0, 0, 1, -0.00209495, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.385207, 0, 1, 0, -1.52679, 0, 0, 1, -8.16163e-05, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.406546, 0, 1, 0, -1.49426, 0, 0, 1, 0.00193172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.427885, 0, 1, 0, -1.46174, 0, 0, 1, 0.00394505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240881, 0, 1, 0, -1.54612, 0, 0, 1, 0.240446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256278, 0, 1, 0, -1.51368, 0, 0, 1, 0.260607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.271676, 0, 1, 0, -1.48123, 0, 0, 1, 0.280769, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287074, 0, 1, 0, -1.44879, 0, 0, 1, 0.30093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.244849, 0, 1, 0, -1.53187, 0, 0, 1, -0.203433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258207, 0, 1, 0, -1.49857, 0, 0, 1, -0.212261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.271564, 0, 1, 0, -1.46527, 0, 0, 1, -0.221089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.284921, 0, 1, 0, -1.43198, 0, 0, 1, -0.229918, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.363869, 0, 1, 0, -1.55932, 0, 0, 1, -0.00209457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.385208, 0, 1, 0, -1.52679, 0, 0, 1, -8.11334e-05, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.406547, 0, 1, 0, -1.49426, 0, 0, 1, 0.0019323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427886, 0, 1, 0, -1.46174, 0, 0, 1, 0.00394573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.24088, 0, 1, 0, -1.54612, 0, 0, 1, 0.240445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256278, 0, 1, 0, -1.51368, 0, 0, 1, 0.260606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.271676, 0, 1, 0, -1.48123, 0, 0, 1, 0.280768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287074, 0, 1, 0, -1.44879, 0, 0, 1, 0.30093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136682, 0, 1, 0, -1.83245, 0, 0, 1, -0.0671099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156916, 0, 1, 0, -1.80187, 0, 0, 1, -0.0717642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17715, 0, 1, 0, -1.7713, 0, 0, 1, -0.0764184, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197384, 0, 1, 0, -1.74072, 0, 0, 1, -0.0810726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.217618, 0, 1, 0, -1.71015, 0, 0, 1, -0.0857268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238308, 0, 1, 0, -1.68064, 0, 0, 1, -0.0855405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258997, 0, 1, 0, -1.65113, 0, 0, 1, -0.0853541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.279686, 0, 1, 0, -1.62163, 0, 0, 1, -0.0851678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287011, 0, 1, 0, -1.5785, 0, 0, 1, -0.0993564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.304359, 0, 1, 0, -1.54559, 0, 0, 1, -0.102764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.321707, 0, 1, 0, -1.51268, 0, 0, 1, -0.106171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.339055, 0, 1, 0, -1.47977, 0, 0, 1, -0.109579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.356404, 0, 1, 0, -1.44686, 0, 0, 1, -0.112986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127226, 0, 1, 0, -1.83485, 0, 0, 1, 0.014945, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.148053, 0, 1, 0, -1.80493, 0, 0, 1, 0.0271432, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168879, 0, 1, 0, -1.775, 0, 0, 1, 0.0393414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189706, 0, 1, 0, -1.74507, 0, 0, 1, 0.0515396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210532, 0, 1, 0, -1.71514, 0, 0, 1, 0.0637378, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228901, 0, 1, 0, -1.68266, 0, 0, 1, 0.0748253, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247269, 0, 1, 0, -1.65017, 0, 0, 1, 0.0859128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265638, 0, 1, 0, -1.61769, 0, 0, 1, 0.0970002, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.284006, 0, 1, 0, -1.5852, 0, 0, 1, 0.108088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.302375, 0, 1, 0, -1.55272, 0, 0, 1, 0.119175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.320743, 0, 1, 0, -1.52023, 0, 0, 1, 0.130263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.339111, 0, 1, 0, -1.48775, 0, 0, 1, 0.14135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.35748, 0, 1, 0, -1.45526, 0, 0, 1, 0.152438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0494952, 0, 1, 0, -1.82663, 0, 0, 1, 0.0606242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0576078, 0, 1, 0, -1.79605, 0, 0, 1, 0.0846292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0657204, 0, 1, 0, -1.76546, 0, 0, 1, 0.108634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0738329, 0, 1, 0, -1.73488, 0, 0, 1, 0.132639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0819455, 0, 1, 0, -1.70429, 0, 0, 1, 0.156644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0896444, 0, 1, 0, -1.67206, 0, 0, 1, 0.178673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0973433, 0, 1, 0, -1.63982, 0, 0, 1, 0.200702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105042, 0, 1, 0, -1.60759, 0, 0, 1, 0.222731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112741, 0, 1, 0, -1.57535, 0, 0, 1, 0.24476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12044, 0, 1, 0, -1.54312, 0, 0, 1, 0.266788, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128139, 0, 1, 0, -1.51089, 0, 0, 1, 0.288817, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135838, 0, 1, 0, -1.47865, 0, 0, 1, 0.310846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143537, 0, 1, 0, -1.44642, 0, 0, 1, 0.332875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.049495, 0, 1, 0, -1.82663, 0, 0, 1, 0.0606242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0576077, 0, 1, 0, -1.79605, 0, 0, 1, 0.0846293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0657203, 0, 1, 0, -1.76546, 0, 0, 1, 0.108634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.073833, 0, 1, 0, -1.73488, 0, 0, 1, 0.132639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0819457, 0, 1, 0, -1.70429, 0, 0, 1, 0.156644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0896446, 0, 1, 0, -1.67206, 0, 0, 1, 0.178673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0973435, 0, 1, 0, -1.63982, 0, 0, 1, 0.200702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105042, 0, 1, 0, -1.60759, 0, 0, 1, 0.222731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112741, 0, 1, 0, -1.57535, 0, 0, 1, 0.24476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12044, 0, 1, 0, -1.54312, 0, 0, 1, 0.266789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128139, 0, 1, 0, -1.51089, 0, 0, 1, 0.288817, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135838, 0, 1, 0, -1.47865, 0, 0, 1, 0.310846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143537, 0, 1, 0, -1.44642, 0, 0, 1, 0.332875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127226, 0, 1, 0, -1.83485, 0, 0, 1, 0.014945, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.148052, 0, 1, 0, -1.80493, 0, 0, 1, 0.0271433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168879, 0, 1, 0, -1.775, 0, 0, 1, 0.0393415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189706, 0, 1, 0, -1.74507, 0, 0, 1, 0.0515398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210532, 0, 1, 0, -1.71514, 0, 0, 1, 0.0637381, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228901, 0, 1, 0, -1.68266, 0, 0, 1, 0.0748255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.247269, 0, 1, 0, -1.65017, 0, 0, 1, 0.085913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265638, 0, 1, 0, -1.61769, 0, 0, 1, 0.0970004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.284006, 0, 1, 0, -1.5852, 0, 0, 1, 0.108088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.302374, 0, 1, 0, -1.55272, 0, 0, 1, 0.119175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.320743, 0, 1, 0, -1.52023, 0, 0, 1, 0.130263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.339111, 0, 1, 0, -1.48775, 0, 0, 1, 0.14135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.35748, 0, 1, 0, -1.45526, 0, 0, 1, 0.152438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136682, 0, 1, 0, -1.83245, 0, 0, 1, -0.0671099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156916, 0, 1, 0, -1.80187, 0, 0, 1, -0.0717641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17715, 0, 1, 0, -1.7713, 0, 0, 1, -0.0764183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197384, 0, 1, 0, -1.74072, 0, 0, 1, -0.0810725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217618, 0, 1, 0, -1.71014, 0, 0, 1, -0.0857267, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.238307, 0, 1, 0, -1.68064, 0, 0, 1, -0.0855404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258997, 0, 1, 0, -1.65113, 0, 0, 1, -0.085354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.279686, 0, 1, 0, -1.62163, 0, 0, 1, -0.0851677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287011, 0, 1, 0, -1.5785, 0, 0, 1, -0.0993565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.304359, 0, 1, 0, -1.54559, 0, 0, 1, -0.102764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.321707, 0, 1, 0, -1.51268, 0, 0, 1, -0.106171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.339055, 0, 1, 0, -1.47977, 0, 0, 1, -0.109579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.356403, 0, 1, 0, -1.44686, 0, 0, 1, -0.112986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0589515, 0, 1, 0, -1.8229, 0, 0, 1, -0.129039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0664716, 0, 1, 0, -1.79044, 0, 0, 1, -0.141439, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0739916, 0, 1, 0, -1.75798, 0, 0, 1, -0.153839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0815116, 0, 1, 0, -1.72553, 0, 0, 1, -0.166239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0890316, 0, 1, 0, -1.69307, 0, 0, 1, -0.178639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0990513, 0, 1, 0, -1.66284, 0, 0, 1, -0.185061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109071, 0, 1, 0, -1.63261, 0, 0, 1, -0.191483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.119091, 0, 1, 0, -1.60239, 0, 0, 1, -0.197905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115746, 0, 1, 0, -1.55854, 0, 0, 1, -0.218702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122425, 0, 1, 0, -1.5249, 0, 0, 1, -0.228718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129103, 0, 1, 0, -1.49127, 0, 0, 1, -0.238734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135782, 0, 1, 0, -1.45764, 0, 0, 1, -0.24875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.142461, 0, 1, 0, -1.424, 0, 0, 1, -0.258766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0589515, 0, 1, 0, -1.8229, 0, 0, 1, -0.129039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0664715, 0, 1, 0, -1.79044, 0, 0, 1, -0.141439, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0739915, 0, 1, 0, -1.75798, 0, 0, 1, -0.153839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0815115, 0, 1, 0, -1.72553, 0, 0, 1, -0.166239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0890314, 0, 1, 0, -1.69307, 0, 0, 1, -0.178639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0990512, 0, 1, 0, -1.66284, 0, 0, 1, -0.185061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109071, 0, 1, 0, -1.63261, 0, 0, 1, -0.191483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119091, 0, 1, 0, -1.60239, 0, 0, 1, -0.197905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115746, 0, 1, 0, -1.55854, 0, 0, 1, -0.218703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.122425, 0, 1, 0, -1.5249, 0, 0, 1, -0.228718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129103, 0, 1, 0, -1.49127, 0, 0, 1, -0.238734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135782, 0, 1, 0, -1.45764, 0, 0, 1, -0.24875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.142461, 0, 1, 0, -1.424, 0, 0, 1, -0.258766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.284949, 0, 1, 0, -1.61965, 0, 0, 1, -0.137104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256192, 0, 1, 0, -1.64561, 0, 0, 1, -0.177814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.293754, 0, 1, 0, -1.67087, 0, 0, 1, -0.115739, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.333807, 0, 1, 0, -1.60536, 0, 0, 1, -0.113304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.296246, 0, 1, 0, -1.58009, 0, 0, 1, -0.175379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.284949, 0, 1, 0, -1.61965, 0, 0, 1, -0.137105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256192, 0, 1, 0, -1.64561, 0, 0, 1, -0.177814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.293753, 0, 1, 0, -1.67087, 0, 0, 1, -0.11574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.333807, 0, 1, 0, -1.60536, 0, 0, 1, -0.113305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.296245, 0, 1, 0, -1.58009, 0, 0, 1, -0.17538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.233917, 0, 1, 0, -0.268156, 0, 0, 1, 0.0546032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205287, 0, 1, 0, -0.268704, 0, 0, 1, 0.0560554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.233918, 0, 1, 0, -0.268155, 0, 0, 1, 0.0545982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205287, 0, 1, 0, -0.268704, 0, 0, 1, 0.0560504, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236382, 0, 1, 0, -0.299975, 0, 0, 1, 0.0583899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316025, 0, 1, 0, -0.368451, 0, 0, 1, 0.137646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204115, 0, 1, 0, -0.30385, 0, 0, 1, 0.0605741, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126808, 0, 1, 0, -0.365367, 0, 0, 1, 0.13539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236382, 0, 1, 0, -0.299975, 0, 0, 1, 0.0583851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.316026, 0, 1, 0, -0.36845, 0, 0, 1, 0.137642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207514, 0, 1, 0, -0.303068, 0, 0, 1, 0.0581457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128331, 0, 1, 0, -0.365626, 0, 0, 1, 0.13008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.233917, 0, 1, 0, -0.268156, 0, 0, 1, 0.0546032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205287, 0, 1, 0, -0.268704, 0, 0, 1, 0.0560554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.233918, 0, 1, 0, -0.268155, 0, 0, 1, 0.0545982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205287, 0, 1, 0, -0.268704, 0, 0, 1, 0.0560504, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236382, 0, 1, 0, -0.299975, 0, 0, 1, 0.0583899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316025, 0, 1, 0, -0.368451, 0, 0, 1, 0.137646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204115, 0, 1, 0, -0.30385, 0, 0, 1, 0.0605741, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126808, 0, 1, 0, -0.365367, 0, 0, 1, 0.13539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236382, 0, 1, 0, -0.299975, 0, 0, 1, 0.0583851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.316026, 0, 1, 0, -0.36845, 0, 0, 1, 0.137642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207514, 0, 1, 0, -0.303068, 0, 0, 1, 0.0581457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128331, 0, 1, 0, -0.365626, 0, 0, 1, 0.13008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.731219, 0, 1, 0, -1.77433, 0, 0, 1, 0.0585367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.731219, 0, 1, 0, -1.77433, 0, 0, 1, 0.0585374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.731219, 0, 1, 0, -1.77433, 0, 0, 1, 0.0585367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.731219, 0, 1, 0, -1.77433, 0, 0, 1, 0.0585374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0531635, 0, 1, 0, -1.85199, 0, 0, 1, 0.0885508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.071185, 0, 1, 0, -1.81112, 0, 0, 1, 0.133807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0892066, 0, 1, 0, -1.77026, 0, 0, 1, 0.179063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107228, 0, 1, 0, -1.7294, 0, 0, 1, 0.224318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12525, 0, 1, 0, -1.68854, 0, 0, 1, 0.269574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143173, 0, 1, 0, -1.64163, 0, 0, 1, 0.308446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161084, 0, 1, 0, -1.59395, 0, 0, 1, 0.3465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178995, 0, 1, 0, -1.54626, 0, 0, 1, 0.384554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196906, 0, 1, 0, -1.49858, 0, 0, 1, 0.422608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213449, 0, 1, 0, -1.44832, 0, 0, 1, 0.457848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.229938, 0, 1, 0, -1.39795, 0, 0, 1, 0.492977, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246427, 0, 1, 0, -1.34759, 0, 0, 1, 0.528106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262902, 0, 1, 0, -1.2972, 0, 0, 1, 0.563206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.277411, 0, 1, 0, -1.24368, 0, 0, 1, 0.594315, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29192, 0, 1, 0, -1.19016, 0, 0, 1, 0.625424, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306429, 0, 1, 0, -1.13664, 0, 0, 1, 0.656533, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.320768, 0, 1, 0, -1.08302, 0, 0, 1, 0.687509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.329934, 0, 1, 0, -1.02615, 0, 0, 1, 0.714433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.3391, 0, 1, 0, -0.969287, 0, 0, 1, 0.741356, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.348267, 0, 1, 0, -0.912421, 0, 0, 1, 0.76828, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.357433, 0, 1, 0, -0.855556, 0, 0, 1, 0.795204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0531635, 0, 1, 0, -1.85199, 0, 0, 1, 0.0885509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0711849, 0, 1, 0, -1.81112, 0, 0, 1, 0.133807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0892064, 0, 1, 0, -1.77026, 0, 0, 1, 0.179063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107228, 0, 1, 0, -1.7294, 0, 0, 1, 0.224318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.125249, 0, 1, 0, -1.68854, 0, 0, 1, 0.269574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143173, 0, 1, 0, -1.64163, 0, 0, 1, 0.308445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161084, 0, 1, 0, -1.59395, 0, 0, 1, 0.3465, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178995, 0, 1, 0, -1.54626, 0, 0, 1, 0.384554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196906, 0, 1, 0, -1.49858, 0, 0, 1, 0.422608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213449, 0, 1, 0, -1.44832, 0, 0, 1, 0.457848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.229938, 0, 1, 0, -1.39795, 0, 0, 1, 0.492976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246427, 0, 1, 0, -1.34759, 0, 0, 1, 0.528105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.262902, 0, 1, 0, -1.2972, 0, 0, 1, 0.563205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.277411, 0, 1, 0, -1.24368, 0, 0, 1, 0.594314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.29192, 0, 1, 0, -1.19016, 0, 0, 1, 0.625423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306429, 0, 1, 0, -1.13664, 0, 0, 1, 0.656532, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.320768, 0, 1, 0, -1.08302, 0, 0, 1, 0.687508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.329934, 0, 1, 0, -1.02615, 0, 0, 1, 0.714431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.339101, 0, 1, 0, -0.969286, 0, 0, 1, 0.741354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.348267, 0, 1, 0, -0.91242, 0, 0, 1, 0.768278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.357434, 0, 1, 0, -0.855555, 0, 0, 1, 0.795201, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.96429e-07, 0, 1, 0, -1.88565, 0, 0, 1, 0.0624318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0154806, 0, 1, 0, -1.9039, 0, 0, 1, 0.0566959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.013868, 0, 1, 0, -1.87502, 0, 0, 1, 0.0685142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0154805, 0, 1, 0, -1.9039, 0, 0, 1, 0.056696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0138678, 0, 1, 0, -1.87502, 0, 0, 1, 0.0685143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.96429e-07, 0, 1, 0, -1.88565, 0, 0, 1, 0.0624318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0154806, 0, 1, 0, -1.9039, 0, 0, 1, 0.0566959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.013868, 0, 1, 0, -1.87502, 0, 0, 1, 0.0685142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0154805, 0, 1, 0, -1.9039, 0, 0, 1, 0.056696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0138678, 0, 1, 0, -1.87502, 0, 0, 1, 0.0685143, 0, 0, 0, 1)
        ]
    }
    MorphTarget {
        id: blink_morphtarget1038
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1039
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1040
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1041
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1042
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1043
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1044
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1045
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
                position: Qt.vector3d(0, 1.39391, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0285714, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.215638, -0.0339303)
                        Node {
                            id: joint_011
                            objectName: "joint_011"
                            position: Qt.vector3d(0, 0.0583985, 0.0676866)
                            Node {
                                id: joint_042
                                objectName: "joint_042"
                                position: Qt.vector3d(0.136731, -0.097331, -0.0200352)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0375102, -0.674942, 0.0319065)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.039145, -0.72573, -0.0260412)
                                            Node {
                                                id: joint_046
                                                objectName: "joint_046"
                                                position: Qt.vector3d(-0.028514, -0.198279, 0.192097)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_l
                                    objectName: "thigh_l"
                                    position: Qt.vector3d(0, 0, 2.12874e-09)
                                    Node {
                                        id: joint_048
                                        objectName: "joint_048"
                                        position: Qt.vector3d(0.0191502, -0.344576, 0.0162892)
                                        Node {
                                            id: joint_134
                                            objectName: "joint_134"
                                            position: Qt.vector3d(0.0202231, -0.119514, 0.00541916)
                                            Node {
                                                id: joint_138
                                                objectName: "joint_138"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.0375102, -0.674942, 0.0319065)
                                        Node {
                                            id: joint_050
                                            objectName: "joint_050"
                                            position: Qt.vector3d(0.0425478, -0.224236, -0.0406417)
                                        }
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.039145, -0.72573, -0.0260412)
                                            Node {
                                                id: joint_054
                                                objectName: "joint_054"
                                                position: Qt.vector3d(-0.00660515, -0.189109, 0.0769736)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0391449, -0.72573, -0.0260404)
                                        }
                                        Node {
                                            id: joint_780
                                            objectName: "joint_780"
                                            position: Qt.vector3d(0.0596767, -0.656088, -0.100231)
                                            Node {
                                                id: joint_792
                                                objectName: "joint_792"
                                            }
                                        }
                                        Node {
                                            id: joint_781
                                            objectName: "joint_781"
                                            position: Qt.vector3d(0.0310461, -0.655539, -0.101683)
                                            Node {
                                                id: joint_793
                                                objectName: "joint_793"
                                            }
                                        }
                                        Node {
                                            id: joint_784
                                            objectName: "joint_784"
                                            position: Qt.vector3d(0.062141, -0.624269, -0.104017)
                                            Node {
                                                id: joint_785
                                                objectName: "joint_785"
                                                position: Qt.vector3d(0.0796434, 0.0684757, -0.0792561)
                                                Node {
                                                    id: joint_797
                                                    objectName: "joint_797"
                                                }
                                            }
                                            Node {
                                                id: joint_796
                                                objectName: "joint_796"
                                            }
                                        }
                                        Node {
                                            id: joint_786
                                            objectName: "joint_786"
                                            position: Qt.vector3d(0.0298746, -0.620394, -0.106202)
                                            Node {
                                                id: joint_787
                                                objectName: "joint_787"
                                                position: Qt.vector3d(-0.0773071, 0.0615175, -0.0748157)
                                                Node {
                                                    id: joint_799
                                                    objectName: "joint_799"
                                                }
                                            }
                                            Node {
                                                id: joint_798
                                                objectName: "joint_798"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0375102, -0.674942, 0.0319066)
                                    }
                                }
                            }
                            Node {
                                id: joint_075
                                objectName: "joint_075"
                                position: Qt.vector3d(-0.136731, -0.0973309, -0.0200348)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.03751, -0.674942, 0.0319079)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0391454, -0.72573, -0.0260369)
                                            Node {
                                                id: joint_079
                                                objectName: "joint_079"
                                                position: Qt.vector3d(0.0285134, -0.198279, 0.192086)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_r
                                    objectName: "thigh_r"
                                    position: Qt.vector3d(0, 0, -2.12874e-09)
                                    Node {
                                        id: joint_081
                                        objectName: "joint_081"
                                        position: Qt.vector3d(-0.0191498, -0.344577, 0.0162899)
                                        Node {
                                            id: joint_136
                                            objectName: "joint_136"
                                            position: Qt.vector3d(-0.0202161, -0.119514, 0.00541992)
                                            Node {
                                                id: joint_140
                                                objectName: "joint_140"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_r
                                        objectName: "knee_r"
                                        position: Qt.vector3d(-0.03751, -0.674942, 0.0319079)
                                        Node {
                                            id: joint_083
                                            objectName: "joint_083"
                                            position: Qt.vector3d(-0.0425482, -0.224236, -0.0406403)
                                        }
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0391454, -0.72573, -0.0260369)
                                            Node {
                                                id: joint_087
                                                objectName: "joint_087"
                                                position: Qt.vector3d(0.00660535, -0.189109, 0.0769735)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0391452, -0.72573, -0.0260364)
                                        }
                                        Node {
                                            id: joint_782
                                            objectName: "joint_782"
                                            position: Qt.vector3d(-0.0596772, -0.656088, -0.100227)
                                            Node {
                                                id: joint_794
                                                objectName: "joint_794"
                                            }
                                        }
                                        Node {
                                            id: joint_783
                                            objectName: "joint_783"
                                            position: Qt.vector3d(-0.0310465, -0.65554, -0.10168)
                                            Node {
                                                id: joint_795
                                                objectName: "joint_795"
                                            }
                                        }
                                        Node {
                                            id: joint_788
                                            objectName: "joint_788"
                                            position: Qt.vector3d(-0.0621415, -0.624269, -0.104014)
                                            Node {
                                                id: joint_789
                                                objectName: "joint_789"
                                                position: Qt.vector3d(-0.0796435, 0.0684754, -0.0792565)
                                                Node {
                                                    id: joint_801
                                                    objectName: "joint_801"
                                                }
                                            }
                                            Node {
                                                id: joint_800
                                                objectName: "joint_800"
                                            }
                                        }
                                        Node {
                                            id: joint_790
                                            objectName: "joint_790"
                                            position: Qt.vector3d(-0.0332736, -0.621176, -0.103775)
                                            Node {
                                                id: joint_791
                                                objectName: "joint_791"
                                                position: Qt.vector3d(0.0791835, 0.0625587, -0.0719344)
                                                Node {
                                                    id: joint_803
                                                    objectName: "joint_803"
                                                }
                                            }
                                            Node {
                                                id: joint_802
                                                objectName: "joint_802"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0375099, -0.674943, 0.031908)
                                    }
                                }
                            }
                            Node {
                                id: joint_131
                                objectName: "joint_131"
                                position: Qt.vector3d(0.132678, -0.0460524, -0.155029)
                            }
                            Node {
                                id: joint_132
                                objectName: "joint_132"
                                position: Qt.vector3d(-0.132673, -0.0460523, -0.155029)
                            }
                            Node {
                                id: joint_133
                                objectName: "joint_133"
                                position: Qt.vector3d(0.13925, -0.176816, -0.158377)
                                Node {
                                    id: joint_137
                                    objectName: "joint_137"
                                }
                            }
                            Node {
                                id: joint_135
                                objectName: "joint_135"
                                position: Qt.vector3d(-0.139251, -0.176816, -0.158377)
                                Node {
                                    id: joint_139
                                    objectName: "joint_139"
                                }
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0583985, 0.0676866)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.14399, 0.0141013)
                                Node {
                                    id: joint_014
                                    objectName: "joint_014"
                                    position: Qt.vector3d(-8.92857e-08, 0.153049, 0.0045669)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(-1.42857e-07, 0.309535, -0.0938611)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(-1.42857e-07, 0.109912, 0.00597984)
                                            Node {
                                                id: joint_017
                                                objectName: "joint_017"
                                                position: Qt.vector3d(3.57143e-07, 0.484151, 0.0573914)
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0446317, 0.107456, 0.0307769)
                                                Node {
                                                    id: joint_019
                                                    objectName: "joint_019"
                                                    position: Qt.vector3d(0.0212879, -0.00427737, 0.0866614)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0446313, 0.107458, 0.0307769)
                                                Node {
                                                    id: joint_021
                                                    objectName: "joint_021"
                                                    position: Qt.vector3d(-0.021288, -0.00428009, 0.0866614)
                                                }
                                            }
                                            Node {
                                                id: joint_128
                                                objectName: "joint_128"
                                                position: Qt.vector3d(0.0151627, 0.00273214, 0.138292)
                                            }
                                            Node {
                                                id: joint_129
                                                objectName: "joint_129"
                                                position: Qt.vector3d(1.23214e-06, 0.00429916, 0.141902)
                                            }
                                            Node {
                                                id: joint_130
                                                objectName: "joint_130"
                                                position: Qt.vector3d(-0.0151625, 0.00273187, 0.138292)
                                            }
                                            Node {
                                                id: joint_143
                                                objectName: "joint_143"
                                                position: Qt.vector3d(5.71429e-07, -0.00145803, 0.123851)
                                            }
                                            Node {
                                                id: joint_144
                                                objectName: "joint_144"
                                                position: Qt.vector3d(5.71429e-07, 0.0106087, 0.12612)
                                            }
                                            Node {
                                                id: joint_145
                                                objectName: "joint_145"
                                                position: Qt.vector3d(0.0817935, 0.103886, -0.112256)
                                                Node {
                                                    id: joint_146
                                                    objectName: "joint_146"
                                                    position: Qt.vector3d(0.00518877, -0.0292631, -0.00604032)
                                                    Node {
                                                        id: joint_147
                                                        objectName: "joint_147"
                                                        position: Qt.vector3d(0.00518877, -0.0292634, -0.00604032)
                                                        Node {
                                                            id: joint_148
                                                            objectName: "joint_148"
                                                            position: Qt.vector3d(0.00518878, -0.0292636, -0.00604032)
                                                            Node {
                                                                id: joint_149
                                                                objectName: "joint_149"
                                                                position: Qt.vector3d(0.00518877, -0.0292634, -0.0060403)
                                                                Node {
                                                                    id: joint_150
                                                                    objectName: "joint_150"
                                                                    position: Qt.vector3d(0.00518877, -0.0292634, -0.0060403)
                                                                    Node {
                                                                        id: joint_151
                                                                        objectName: "joint_151"
                                                                        position: Qt.vector3d(0.00518877, -0.0292634, -0.00604033)
                                                                        Node {
                                                                            id: joint_152
                                                                            objectName: "joint_152"
                                                                            position: Qt.vector3d(0.00782811, -0.028101, -0.00892627)
                                                                            Node {
                                                                                id: joint_153
                                                                                objectName: "joint_153"
                                                                                position: Qt.vector3d(0.00782812, -0.028101, -0.00892629)
                                                                                Node {
                                                                                    id: joint_154
                                                                                    objectName: "joint_154"
                                                                                    position: Qt.vector3d(0.00782811, -0.0281011, -0.00892627)
                                                                                    Node {
                                                                                        id: joint_155
                                                                                        objectName: "joint_155"
                                                                                        position: Qt.vector3d(0.00782812, -0.0281008, -0.00892627)
                                                                                        Node {
                                                                                            id: joint_156
                                                                                            objectName: "joint_156"
                                                                                            position: Qt.vector3d(0.00782812, -0.028101, -0.00892626)
                                                                                            Node {
                                                                                                id: joint_157
                                                                                                objectName: "joint_157"
                                                                                                position: Qt.vector3d(0.00782812, -0.0281008, -0.00892631)
                                                                                                Node {
                                                                                                    id: joint_158
                                                                                                    objectName: "joint_158"
                                                                                                    position: Qt.vector3d(0.00881142, -0.0273711, -0.00946513)
                                                                                                    Node {
                                                                                                        id: joint_159
                                                                                                        objectName: "joint_159"
                                                                                                        position: Qt.vector3d(0.00881146, -0.027371, -0.00946513)
                                                                                                        Node {
                                                                                                            id: joint_160
                                                                                                            objectName: "joint_160"
                                                                                                            position: Qt.vector3d(0.00881147, -0.027371, -0.00946515)
                                                                                                            Node {
                                                                                                                id: joint_161
                                                                                                                objectName: "joint_161"
                                                                                                                position: Qt.vector3d(0.00881144, -0.0273713, -0.00946513)
                                                                                                                Node {
                                                                                                                    id: joint_162
                                                                                                                    objectName: "joint_162"
                                                                                                                    position: Qt.vector3d(0.00881144, -0.027371, -0.00946513)
                                                                                                                    Node {
                                                                                                                        id: joint_163
                                                                                                                        objectName: "joint_163"
                                                                                                                        position: Qt.vector3d(0.00881146, -0.027371, -0.00946515)
                                                                                                                        Node {
                                                                                                                            id: joint_164
                                                                                                                            objectName: "joint_164"
                                                                                                                            position: Qt.vector3d(0.00881146, -0.027371, -0.00946515)
                                                                                                                            Node {
                                                                                                                                id: joint_165
                                                                                                                                objectName: "joint_165"
                                                                                                                                position: Qt.vector3d(0.00881144, -0.0273711, -0.00946512)
                                                                                                                                Node {
                                                                                                                                    id: joint_166
                                                                                                                                    objectName: "joint_166"
                                                                                                                                    position: Qt.vector3d(0.00881142, -0.0273711, -0.00946515)
                                                                                                                                    Node {
                                                                                                                                        id: joint_167
                                                                                                                                        objectName: "joint_167"
                                                                                                                                        position: Qt.vector3d(0.00881146, -0.027371, -0.00946512)
                                                                                                                                        Node {
                                                                                                                                            id: joint_168
                                                                                                                                            objectName: "joint_168"
                                                                                                                                            position: Qt.vector3d(0.00881146, -0.0273711, -0.00946515)
                                                                                                                                            Node {
                                                                                                                                                id: joint_169
                                                                                                                                                objectName: "joint_169"
                                                                                                                                                position: Qt.vector3d(0.00881146, -0.0273711, -0.00946515)
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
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
                                                                            id: joint_208
                                                                            objectName: "joint_208"
                                                                            position: Qt.vector3d(-0.0204902, -0.136573, -0.0977682)
                                                                            Node {
                                                                                id: joint_209
                                                                                objectName: "joint_209"
                                                                                position: Qt.vector3d(0.00237818, -0.0275814, -0.0137468)
                                                                                Node {
                                                                                    id: joint_210
                                                                                    objectName: "joint_210"
                                                                                    position: Qt.vector3d(0.00237817, -0.0275815, -0.0137468)
                                                                                    Node {
                                                                                        id: joint_211
                                                                                        objectName: "joint_211"
                                                                                        position: Qt.vector3d(0.00237818, -0.0275814, -0.0137468)
                                                                                        Node {
                                                                                            id: joint_212
                                                                                            objectName: "joint_212"
                                                                                            position: Qt.vector3d(0.00237817, -0.0275814, -0.0137468)
                                                                                            Node {
                                                                                                id: joint_213
                                                                                                objectName: "joint_213"
                                                                                                position: Qt.vector3d(0.00237817, -0.0275815, -0.0137468)
                                                                                                Node {
                                                                                                    id: joint_214
                                                                                                    objectName: "joint_214"
                                                                                                    position: Qt.vector3d(0.00237818, -0.0275812, -0.0137468)
                                                                                                    Node {
                                                                                                        id: joint_215
                                                                                                        objectName: "joint_215"
                                                                                                        position: Qt.vector3d(-0.0100723, -0.0257747, -0.00277158)
                                                                                                        Node {
                                                                                                            id: joint_216
                                                                                                            objectName: "joint_216"
                                                                                                            position: Qt.vector3d(-0.0100723, -0.0257745, -0.00277162)
                                                                                                            Node {
                                                                                                                id: joint_217
                                                                                                                objectName: "joint_217"
                                                                                                                position: Qt.vector3d(-0.0100723, -0.0257748, -0.00277158)
                                                                                                                Node {
                                                                                                                    id: joint_218
                                                                                                                    objectName: "joint_218"
                                                                                                                    position: Qt.vector3d(-0.0100723, -0.0257745, -0.00277158)
                                                                                                                    Node {
                                                                                                                        id: joint_219
                                                                                                                        objectName: "joint_219"
                                                                                                                        position: Qt.vector3d(-0.0100723, -0.0257745, -0.00277162)
                                                                                                                        Node {
                                                                                                                            id: joint_220
                                                                                                                            objectName: "joint_220"
                                                                                                                            position: Qt.vector3d(-0.0100723, -0.0257747, -0.00277158)
                                                                                                                            Node {
                                                                                                                                id: joint_221
                                                                                                                                objectName: "joint_221"
                                                                                                                                position: Qt.vector3d(-0.0100723, -0.0257748, -0.00277155)
                                                                                                                                Node {
                                                                                                                                    id: joint_222
                                                                                                                                    objectName: "joint_222"
                                                                                                                                    position: Qt.vector3d(-0.0100723, -0.0257745, -0.00277162)
                                                                                                                                    Node {
                                                                                                                                        id: joint_223
                                                                                                                                        objectName: "joint_223"
                                                                                                                                        position: Qt.vector3d(-0.0100723, -0.0257747, -0.00277162)
                                                                                                                                        Node {
                                                                                                                                            id: joint_224
                                                                                                                                            objectName: "joint_224"
                                                                                                                                            position: Qt.vector3d(-0.0100723, -0.0257745, -0.00277158)
                                                                                                                                            Node {
                                                                                                                                                id: joint_225
                                                                                                                                                objectName: "joint_225"
                                                                                                                                                position: Qt.vector3d(-0.0100723, -0.0257745, -0.00277162)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_226
                                                                                                                                                    objectName: "joint_226"
                                                                                                                                                    position: Qt.vector3d(-0.0100723, -0.0257747, -0.00277158)
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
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
                                                                                id: joint_227
                                                                                objectName: "joint_227"
                                                                                position: Qt.vector3d(-0.0380258, -0.0646538, -0.0765799)
                                                                                Node {
                                                                                    id: joint_228
                                                                                    objectName: "joint_228"
                                                                                    position: Qt.vector3d(-0.00742883, -0.0252387, -0.0154162)
                                                                                    Node {
                                                                                        id: joint_229
                                                                                        objectName: "joint_229"
                                                                                        position: Qt.vector3d(-0.00742883, -0.0252387, -0.0154162)
                                                                                        Node {
                                                                                            id: joint_230
                                                                                            objectName: "joint_230"
                                                                                            position: Qt.vector3d(-0.00742883, -0.0252387, -0.0154162)
                                                                                            Node {
                                                                                                id: joint_231
                                                                                                objectName: "joint_231"
                                                                                                position: Qt.vector3d(-0.00742883, -0.0252386, -0.0154162)
                                                                                                Node {
                                                                                                    id: joint_232
                                                                                                    objectName: "joint_232"
                                                                                                    position: Qt.vector3d(-0.00742883, -0.0252384, -0.0154162)
                                                                                                    Node {
                                                                                                        id: joint_233
                                                                                                        objectName: "joint_233"
                                                                                                        position: Qt.vector3d(-0.00742883, -0.0252387, -0.0154162)
                                                                                                        Node {
                                                                                                            id: joint_234
                                                                                                            objectName: "joint_234"
                                                                                                            position: Qt.vector3d(-0.00742883, -0.0252387, -0.0154162)
                                                                                                            Node {
                                                                                                                id: joint_235
                                                                                                                objectName: "joint_235"
                                                                                                                position: Qt.vector3d(-0.00742883, -0.0252386, -0.0154161)
                                                                                                                Node {
                                                                                                                    id: joint_236
                                                                                                                    objectName: "joint_236"
                                                                                                                    position: Qt.vector3d(-0.00742883, -0.0252386, -0.0154162)
                                                                                                                    Node {
                                                                                                                        id: joint_237
                                                                                                                        objectName: "joint_237"
                                                                                                                        position: Qt.vector3d(-0.00742883, -0.0252387, -0.0154162)
                                                                                                                        Node {
                                                                                                                            id: joint_238
                                                                                                                            objectName: "joint_238"
                                                                                                                            position: Qt.vector3d(-0.00742883, -0.0252387, -0.0154162)
                                                                                                                            Node {
                                                                                                                                id: joint_239
                                                                                                                                objectName: "joint_239"
                                                                                                                                position: Qt.vector3d(-0.00742883, -0.0252387, -0.0154161)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    position: Qt.vector3d(0.0758319, -0.130051, 0.0712259)
                                                    Node {
                                                        id: joint_171
                                                        objectName: "joint_171"
                                                        position: Qt.vector3d(0.0112013, -0.0187468, -0.00180819)
                                                        Node {
                                                            id: joint_172
                                                            objectName: "joint_172"
                                                            position: Qt.vector3d(0.0112013, -0.0187468, -0.00180821)
                                                            Node {
                                                                id: joint_173
                                                                objectName: "joint_173"
                                                                position: Qt.vector3d(0.0112013, -0.0187471, -0.0018082)
                                                                Node {
                                                                    id: joint_174
                                                                    objectName: "joint_174"
                                                                    position: Qt.vector3d(0.0112013, -0.0187465, -0.00180819)
                                                                    Node {
                                                                        id: joint_175
                                                                        objectName: "joint_175"
                                                                        position: Qt.vector3d(0.0112012, -0.0187468, -0.0018082)
                                                                        Node {
                                                                            id: joint_176
                                                                            objectName: "joint_176"
                                                                            position: Qt.vector3d(0.0112013, -0.0187469, -0.0018082)
                                                                            Node {
                                                                                id: joint_177
                                                                                objectName: "joint_177"
                                                                                position: Qt.vector3d(0.0119958, -0.0178931, -0.00386541)
                                                                                Node {
                                                                                    id: joint_178
                                                                                    objectName: "joint_178"
                                                                                    position: Qt.vector3d(0.0119958, -0.0178931, -0.00386542)
                                                                                    Node {
                                                                                        id: joint_179
                                                                                        objectName: "joint_179"
                                                                                        position: Qt.vector3d(0.0119958, -0.0178934, -0.00386541)
                                                                                        Node {
                                                                                            id: joint_180
                                                                                            objectName: "joint_180"
                                                                                            position: Qt.vector3d(0.0119958, -0.0178931, -0.00386542)
                                                                                            Node {
                                                                                                id: joint_181
                                                                                                objectName: "joint_181"
                                                                                                position: Qt.vector3d(0.0119958, -0.0178932, -0.00386542)
                                                                                                Node {
                                                                                                    id: joint_182
                                                                                                    objectName: "joint_182"
                                                                                                    position: Qt.vector3d(0.0119958, -0.0178928, -0.0038654)
                                                                                                    Node {
                                                                                                        id: joint_183
                                                                                                        objectName: "joint_183"
                                                                                                        position: Qt.vector3d(0.0119958, -0.0178931, -0.00386542)
                                                                                                        Node {
                                                                                                            id: joint_184
                                                                                                            objectName: "joint_184"
                                                                                                            position: Qt.vector3d(0.0119959, -0.0178931, -0.00386541)
                                                                                                            Node {
                                                                                                                id: joint_185
                                                                                                                objectName: "joint_185"
                                                                                                                position: Qt.vector3d(0.0119958, -0.0178931, -0.00386543)
                                                                                                                Node {
                                                                                                                    id: joint_186
                                                                                                                    objectName: "joint_186"
                                                                                                                    position: Qt.vector3d(0.0119958, -0.0178934, -0.00386541)
                                                                                                                    Node {
                                                                                                                        id: joint_187
                                                                                                                        objectName: "joint_187"
                                                                                                                        position: Qt.vector3d(0.0119958, -0.0178931, -0.00386541)
                                                                                                                        Node {
                                                                                                                            id: joint_188
                                                                                                                            objectName: "joint_188"
                                                                                                                            position: Qt.vector3d(0.0119958, -0.0178931, -0.0038654)
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_189
                                                    objectName: "joint_189"
                                                    position: Qt.vector3d(0.0727376, -0.183135, 0.0368244)
                                                    Node {
                                                        id: joint_190
                                                        objectName: "joint_190"
                                                        position: Qt.vector3d(0.0130203, -0.0224367, -0.0081946)
                                                        Node {
                                                            id: joint_191
                                                            objectName: "joint_191"
                                                            position: Qt.vector3d(0.0130203, -0.0224367, -0.00819458)
                                                            Node {
                                                                id: joint_192
                                                                objectName: "joint_192"
                                                                position: Qt.vector3d(0.0130203, -0.0224365, -0.00819459)
                                                                Node {
                                                                    id: joint_193
                                                                    objectName: "joint_193"
                                                                    position: Qt.vector3d(0.0130203, -0.0224364, -0.00819459)
                                                                    Node {
                                                                        id: joint_194
                                                                        objectName: "joint_194"
                                                                        position: Qt.vector3d(0.0130203, -0.0224367, -0.0081946)
                                                                        Node {
                                                                            id: joint_195
                                                                            objectName: "joint_195"
                                                                            position: Qt.vector3d(0.0130203, -0.0224365, -0.00819458)
                                                                            Node {
                                                                                id: joint_196
                                                                                objectName: "joint_196"
                                                                                position: Qt.vector3d(0.0119636, -0.0209419, -0.00985399)
                                                                                Node {
                                                                                    id: joint_197
                                                                                    objectName: "joint_197"
                                                                                    position: Qt.vector3d(0.0119636, -0.0209416, -0.00985398)
                                                                                    Node {
                                                                                        id: joint_198
                                                                                        objectName: "joint_198"
                                                                                        position: Qt.vector3d(0.0119636, -0.0209419, -0.00985399)
                                                                                        Node {
                                                                                            id: joint_199
                                                                                            objectName: "joint_199"
                                                                                            position: Qt.vector3d(0.0119636, -0.0209417, -0.00985399)
                                                                                            Node {
                                                                                                id: joint_200
                                                                                                objectName: "joint_200"
                                                                                                position: Qt.vector3d(0.0119636, -0.0209419, -0.00985398)
                                                                                                Node {
                                                                                                    id: joint_201
                                                                                                    objectName: "joint_201"
                                                                                                    position: Qt.vector3d(0.0119636, -0.0209416, -0.00985399)
                                                                                                    Node {
                                                                                                        id: joint_202
                                                                                                        objectName: "joint_202"
                                                                                                        position: Qt.vector3d(0.0119637, -0.0209417, -0.00985399)
                                                                                                        Node {
                                                                                                            id: joint_203
                                                                                                            objectName: "joint_203"
                                                                                                            position: Qt.vector3d(0.0119636, -0.0209419, -0.00985398)
                                                                                                            Node {
                                                                                                                id: joint_204
                                                                                                                objectName: "joint_204"
                                                                                                                position: Qt.vector3d(0.0119637, -0.0209416, -0.00985398)
                                                                                                                Node {
                                                                                                                    id: joint_205
                                                                                                                    objectName: "joint_205"
                                                                                                                    position: Qt.vector3d(0.0119636, -0.0209419, -0.00985401)
                                                                                                                    Node {
                                                                                                                        id: joint_206
                                                                                                                        objectName: "joint_206"
                                                                                                                        position: Qt.vector3d(0.0119636, -0.0209417, -0.00985398)
                                                                                                                        Node {
                                                                                                                            id: joint_207
                                                                                                                            objectName: "joint_207"
                                                                                                                            position: Qt.vector3d(0.0119637, -0.0209419, -0.00985398)
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_498
                                                    objectName: "joint_498"
                                                    position: Qt.vector3d(0.00259439, -0.0146313, -0.00302017)
                                                }
                                            }
                                            Node {
                                                id: joint_240
                                                objectName: "joint_240"
                                                position: Qt.vector3d(-0.081793, 0.103886, -0.112256)
                                                Node {
                                                    id: joint_241
                                                    objectName: "joint_241"
                                                    position: Qt.vector3d(-0.0051888, -0.0292634, -0.0060403)
                                                    Node {
                                                        id: joint_242
                                                        objectName: "joint_242"
                                                        position: Qt.vector3d(-0.0051888, -0.0292634, -0.00604028)
                                                        Node {
                                                            id: joint_243
                                                            objectName: "joint_243"
                                                            position: Qt.vector3d(-0.00518881, -0.0292631, -0.00604033)
                                                            Node {
                                                                id: joint_244
                                                                objectName: "joint_244"
                                                                position: Qt.vector3d(-0.00518881, -0.0292634, -0.0060403)
                                                                Node {
                                                                    id: joint_245
                                                                    objectName: "joint_245"
                                                                    position: Qt.vector3d(-0.0051888, -0.0292634, -0.0060403)
                                                                    Node {
                                                                        id: joint_246
                                                                        objectName: "joint_246"
                                                                        position: Qt.vector3d(-0.00518881, -0.0292634, -0.0060403)
                                                                        Node {
                                                                            id: joint_247
                                                                            objectName: "joint_247"
                                                                            position: Qt.vector3d(-0.0078281, -0.028101, -0.00892634)
                                                                            Node {
                                                                                id: joint_248
                                                                                objectName: "joint_248"
                                                                                position: Qt.vector3d(-0.00782809, -0.028101, -0.00892634)
                                                                                Node {
                                                                                    id: joint_249
                                                                                    objectName: "joint_249"
                                                                                    position: Qt.vector3d(-0.0078281, -0.0281011, -0.00892637)
                                                                                    Node {
                                                                                        id: joint_250
                                                                                        objectName: "joint_250"
                                                                                        position: Qt.vector3d(-0.00782811, -0.028101, -0.00892636)
                                                                                        Node {
                                                                                            id: joint_251
                                                                                            objectName: "joint_251"
                                                                                            position: Qt.vector3d(-0.0078281, -0.0281011, -0.00892634)
                                                                                            Node {
                                                                                                id: joint_252
                                                                                                objectName: "joint_252"
                                                                                                position: Qt.vector3d(-0.0078281, -0.0281008, -0.00892636)
                                                                                                Node {
                                                                                                    id: joint_253
                                                                                                    objectName: "joint_253"
                                                                                                    position: Qt.vector3d(-0.00881149, -0.027371, -0.00946513)
                                                                                                    Node {
                                                                                                        id: joint_254
                                                                                                        objectName: "joint_254"
                                                                                                        position: Qt.vector3d(-0.00881147, -0.0273711, -0.00946518)
                                                                                                        Node {
                                                                                                            id: joint_255
                                                                                                            objectName: "joint_255"
                                                                                                            position: Qt.vector3d(-0.00881147, -0.0273711, -0.00946515)
                                                                                                            Node {
                                                                                                                id: joint_256
                                                                                                                objectName: "joint_256"
                                                                                                                position: Qt.vector3d(-0.00881149, -0.0273709, -0.00946517)
                                                                                                                Node {
                                                                                                                    id: joint_257
                                                                                                                    objectName: "joint_257"
                                                                                                                    position: Qt.vector3d(-0.00881149, -0.0273713, -0.00946513)
                                                                                                                    Node {
                                                                                                                        id: joint_258
                                                                                                                        objectName: "joint_258"
                                                                                                                        position: Qt.vector3d(-0.00881147, -0.0273709, -0.00946517)
                                                                                                                        Node {
                                                                                                                            id: joint_259
                                                                                                                            objectName: "joint_259"
                                                                                                                            position: Qt.vector3d(-0.00881147, -0.0273711, -0.00946515)
                                                                                                                            Node {
                                                                                                                                id: joint_260
                                                                                                                                objectName: "joint_260"
                                                                                                                                position: Qt.vector3d(-0.00881149, -0.0273711, -0.00946515)
                                                                                                                                Node {
                                                                                                                                    id: joint_261
                                                                                                                                    objectName: "joint_261"
                                                                                                                                    position: Qt.vector3d(-0.00881149, -0.0273709, -0.00946515)
                                                                                                                                    Node {
                                                                                                                                        id: joint_262
                                                                                                                                        objectName: "joint_262"
                                                                                                                                        position: Qt.vector3d(-0.00881147, -0.027371, -0.00946518)
                                                                                                                                        Node {
                                                                                                                                            id: joint_263
                                                                                                                                            objectName: "joint_263"
                                                                                                                                            position: Qt.vector3d(-0.00881146, -0.0273711, -0.00946515)
                                                                                                                                            Node {
                                                                                                                                                id: joint_264
                                                                                                                                                objectName: "joint_264"
                                                                                                                                                position: Qt.vector3d(-0.00881151, -0.0273711, -0.00946515)
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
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
                                                                            id: joint_303
                                                                            objectName: "joint_303"
                                                                            position: Qt.vector3d(0.0354519, -0.141749, -0.0927776)
                                                                            Node {
                                                                                id: joint_304
                                                                                objectName: "joint_304"
                                                                                position: Qt.vector3d(-0.00296042, -0.0254232, -0.0154854)
                                                                                Node {
                                                                                    id: joint_305
                                                                                    objectName: "joint_305"
                                                                                    position: Qt.vector3d(-0.00296043, -0.025423, -0.0154854)
                                                                                    Node {
                                                                                        id: joint_306
                                                                                        objectName: "joint_306"
                                                                                        position: Qt.vector3d(-0.00296042, -0.025423, -0.0154854)
                                                                                        Node {
                                                                                            id: joint_307
                                                                                            objectName: "joint_307"
                                                                                            position: Qt.vector3d(-0.00296043, -0.0254233, -0.0154854)
                                                                                            Node {
                                                                                                id: joint_308
                                                                                                objectName: "joint_308"
                                                                                                position: Qt.vector3d(-0.00296043, -0.025423, -0.0154854)
                                                                                                Node {
                                                                                                    id: joint_309
                                                                                                    objectName: "joint_309"
                                                                                                    position: Qt.vector3d(-0.00296042, -0.025423, -0.0154854)
                                                                                                    Node {
                                                                                                        id: joint_310
                                                                                                        objectName: "joint_310"
                                                                                                        position: Qt.vector3d(0.00790769, -0.0257384, -0.00710865)
                                                                                                        Node {
                                                                                                            id: joint_311
                                                                                                            objectName: "joint_311"
                                                                                                            position: Qt.vector3d(0.00790769, -0.0257386, -0.00710869)
                                                                                                            Node {
                                                                                                                id: joint_312
                                                                                                                objectName: "joint_312"
                                                                                                                position: Qt.vector3d(0.00790769, -0.0257383, -0.00710869)
                                                                                                                Node {
                                                                                                                    id: joint_313
                                                                                                                    objectName: "joint_313"
                                                                                                                    position: Qt.vector3d(0.00790769, -0.0257383, -0.00710865)
                                                                                                                    Node {
                                                                                                                        id: joint_314
                                                                                                                        objectName: "joint_314"
                                                                                                                        position: Qt.vector3d(0.00790768, -0.0257384, -0.00710865)
                                                                                                                        Node {
                                                                                                                            id: joint_315
                                                                                                                            objectName: "joint_315"
                                                                                                                            position: Qt.vector3d(0.00790769, -0.0257384, -0.00710869)
                                                                                                                            Node {
                                                                                                                                id: joint_316
                                                                                                                                objectName: "joint_316"
                                                                                                                                position: Qt.vector3d(0.00790769, -0.0257384, -0.00710869)
                                                                                                                                Node {
                                                                                                                                    id: joint_317
                                                                                                                                    objectName: "joint_317"
                                                                                                                                    position: Qt.vector3d(0.00790769, -0.0257386, -0.00710865)
                                                                                                                                    Node {
                                                                                                                                        id: joint_318
                                                                                                                                        objectName: "joint_318"
                                                                                                                                        position: Qt.vector3d(0.00790768, -0.0257383, -0.00710865)
                                                                                                                                        Node {
                                                                                                                                            id: joint_319
                                                                                                                                            objectName: "joint_319"
                                                                                                                                            position: Qt.vector3d(0.00790769, -0.0257383, -0.00710865)
                                                                                                                                            Node {
                                                                                                                                                id: joint_320
                                                                                                                                                objectName: "joint_320"
                                                                                                                                                position: Qt.vector3d(0.00790769, -0.0257384, -0.00710869)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_321
                                                                                                                                                    objectName: "joint_321"
                                                                                                                                                    position: Qt.vector3d(0.00790769, -0.0257384, -0.00710865)
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    position: Qt.vector3d(-0.075832, -0.130051, 0.0712262)
                                                    Node {
                                                        id: joint_266
                                                        objectName: "joint_266"
                                                        position: Qt.vector3d(-0.0112012, -0.0187468, -0.00180829)
                                                        Node {
                                                            id: joint_267
                                                            objectName: "joint_267"
                                                            position: Qt.vector3d(-0.0112012, -0.0187471, -0.00180828)
                                                            Node {
                                                                id: joint_268
                                                                objectName: "joint_268"
                                                                position: Qt.vector3d(-0.0112012, -0.0187465, -0.00180829)
                                                                Node {
                                                                    id: joint_269
                                                                    objectName: "joint_269"
                                                                    position: Qt.vector3d(-0.0112012, -0.0187468, -0.00180828)
                                                                    Node {
                                                                        id: joint_270
                                                                        objectName: "joint_270"
                                                                        position: Qt.vector3d(-0.0112012, -0.0187468, -0.00180829)
                                                                        Node {
                                                                            id: joint_271
                                                                            objectName: "joint_271"
                                                                            position: Qt.vector3d(-0.0112012, -0.0187469, -0.00180829)
                                                                            Node {
                                                                                id: joint_272
                                                                                objectName: "joint_272"
                                                                                position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                Node {
                                                                                    id: joint_273
                                                                                    objectName: "joint_273"
                                                                                    position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                    Node {
                                                                                        id: joint_274
                                                                                        objectName: "joint_274"
                                                                                        position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                        Node {
                                                                                            id: joint_275
                                                                                            objectName: "joint_275"
                                                                                            position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                            Node {
                                                                                                id: joint_276
                                                                                                objectName: "joint_276"
                                                                                                position: Qt.vector3d(-0.0119959, -0.0178932, -0.00386539)
                                                                                                Node {
                                                                                                    id: joint_277
                                                                                                    objectName: "joint_277"
                                                                                                    position: Qt.vector3d(-0.0119959, -0.0178928, -0.00386541)
                                                                                                    Node {
                                                                                                        id: joint_278
                                                                                                        objectName: "joint_278"
                                                                                                        position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                                        Node {
                                                                                                            id: joint_279
                                                                                                            objectName: "joint_279"
                                                                                                            position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                                            Node {
                                                                                                                id: joint_280
                                                                                                                objectName: "joint_280"
                                                                                                                position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                                                Node {
                                                                                                                    id: joint_281
                                                                                                                    objectName: "joint_281"
                                                                                                                    position: Qt.vector3d(-0.0119959, -0.017893, -0.0038654)
                                                                                                                    Node {
                                                                                                                        id: joint_282
                                                                                                                        objectName: "joint_282"
                                                                                                                        position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                                                        Node {
                                                                                                                            id: joint_283
                                                                                                                            objectName: "joint_283"
                                                                                                                            position: Qt.vector3d(-0.0119959, -0.0178931, -0.0038654)
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    position: Qt.vector3d(-0.0727379, -0.183134, 0.0368246)
                                                    Node {
                                                        id: joint_285
                                                        objectName: "joint_285"
                                                        position: Qt.vector3d(-0.0130203, -0.0224367, -0.00819462)
                                                        Node {
                                                            id: joint_286
                                                            objectName: "joint_286"
                                                            position: Qt.vector3d(-0.0130203, -0.0224367, -0.00819462)
                                                            Node {
                                                                id: joint_287
                                                                objectName: "joint_287"
                                                                position: Qt.vector3d(-0.0130203, -0.0224365, -0.0081946)
                                                                Node {
                                                                    id: joint_288
                                                                    objectName: "joint_288"
                                                                    position: Qt.vector3d(-0.0130203, -0.0224364, -0.00819463)
                                                                    Node {
                                                                        id: joint_289
                                                                        objectName: "joint_289"
                                                                        position: Qt.vector3d(-0.0130203, -0.0224367, -0.00819462)
                                                                        Node {
                                                                            id: joint_290
                                                                            objectName: "joint_290"
                                                                            position: Qt.vector3d(-0.0130203, -0.0224365, -0.00819462)
                                                                            Node {
                                                                                id: joint_291
                                                                                objectName: "joint_291"
                                                                                position: Qt.vector3d(-0.0119636, -0.0209419, -0.00985398)
                                                                                Node {
                                                                                    id: joint_292
                                                                                    objectName: "joint_292"
                                                                                    position: Qt.vector3d(-0.0119636, -0.0209416, -0.00985396)
                                                                                    Node {
                                                                                        id: joint_293
                                                                                        objectName: "joint_293"
                                                                                        position: Qt.vector3d(-0.0119636, -0.0209417, -0.00985398)
                                                                                        Node {
                                                                                            id: joint_294
                                                                                            objectName: "joint_294"
                                                                                            position: Qt.vector3d(-0.0119637, -0.0209419, -0.00985398)
                                                                                            Node {
                                                                                                id: joint_295
                                                                                                objectName: "joint_295"
                                                                                                position: Qt.vector3d(-0.0119636, -0.0209416, -0.00985394)
                                                                                                Node {
                                                                                                    id: joint_296
                                                                                                    objectName: "joint_296"
                                                                                                    position: Qt.vector3d(-0.0119636, -0.0209417, -0.00985398)
                                                                                                    Node {
                                                                                                        id: joint_297
                                                                                                        objectName: "joint_297"
                                                                                                        position: Qt.vector3d(-0.0119636, -0.0209419, -0.00985399)
                                                                                                        Node {
                                                                                                            id: joint_298
                                                                                                            objectName: "joint_298"
                                                                                                            position: Qt.vector3d(-0.0119636, -0.0209416, -0.00985394)
                                                                                                            Node {
                                                                                                                id: joint_299
                                                                                                                objectName: "joint_299"
                                                                                                                position: Qt.vector3d(-0.0119637, -0.0209417, -0.00985398)
                                                                                                                Node {
                                                                                                                    id: joint_300
                                                                                                                    objectName: "joint_300"
                                                                                                                    position: Qt.vector3d(-0.0119636, -0.0209419, -0.00985398)
                                                                                                                    Node {
                                                                                                                        id: joint_301
                                                                                                                        objectName: "joint_301"
                                                                                                                        position: Qt.vector3d(-0.0119636, -0.0209416, -0.00985396)
                                                                                                                        Node {
                                                                                                                            id: joint_302
                                                                                                                            objectName: "joint_302"
                                                                                                                            position: Qt.vector3d(-0.0119637, -0.0209417, -0.00985398)
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    position: Qt.vector3d(-0.0025944, -0.0146318, -0.00302013)
                                                }
                                            }
                                            Node {
                                                id: joint_322
                                                objectName: "joint_322"
                                                position: Qt.vector3d(0.107623, 0.298597, -0.105711)
                                                Node {
                                                    id: joint_323
                                                    objectName: "joint_323"
                                                    position: Qt.vector3d(0.0127388, -0.00848552, -0.0234116)
                                                    Node {
                                                        id: joint_324
                                                        objectName: "joint_324"
                                                        position: Qt.vector3d(0.0127388, -0.00848525, -0.0234116)
                                                        Node {
                                                            id: joint_325
                                                            objectName: "joint_325"
                                                            position: Qt.vector3d(0.0127388, -0.00848552, -0.0234115)
                                                            Node {
                                                                id: joint_326
                                                                objectName: "joint_326"
                                                                position: Qt.vector3d(0.00209856, -0.021001, -0.00642627)
                                                                Node {
                                                                    id: joint_327
                                                                    objectName: "joint_327"
                                                                    position: Qt.vector3d(0.00209856, -0.0210005, -0.00642623)
                                                                    Node {
                                                                        id: joint_328
                                                                        objectName: "joint_328"
                                                                        position: Qt.vector3d(0.00209856, -0.0210007, -0.00642623)
                                                                        Node {
                                                                            id: joint_329
                                                                            objectName: "joint_329"
                                                                            position: Qt.vector3d(0.00209856, -0.0210007, -0.00642627)
                                                                            Node {
                                                                                id: joint_330
                                                                                objectName: "joint_330"
                                                                                position: Qt.vector3d(0.00209858, -0.0210007, -0.00642625)
                                                                                Node {
                                                                                    id: joint_331
                                                                                    objectName: "joint_331"
                                                                                    position: Qt.vector3d(0.00209856, -0.0210007, -0.00642623)
                                                                                    Node {
                                                                                        id: joint_332
                                                                                        objectName: "joint_332"
                                                                                        position: Qt.vector3d(0.00209854, -0.0210007, -0.00642623)
                                                                                        Node {
                                                                                            id: joint_333
                                                                                            objectName: "joint_333"
                                                                                            position: Qt.vector3d(0.00209858, -0.021001, -0.00642627)
                                                                                            Node {
                                                                                                id: joint_334
                                                                                                objectName: "joint_334"
                                                                                                position: Qt.vector3d(0.00209856, -0.0210005, -0.00642625)
                                                                                                Node {
                                                                                                    id: joint_335
                                                                                                    objectName: "joint_335"
                                                                                                    position: Qt.vector3d(0.00575488, -0.0246746, -0.0111426)
                                                                                                    Node {
                                                                                                        id: joint_336
                                                                                                        objectName: "joint_336"
                                                                                                        position: Qt.vector3d(0.0057549, -0.0246748, -0.0111426)
                                                                                                        Node {
                                                                                                            id: joint_337
                                                                                                            objectName: "joint_337"
                                                                                                            position: Qt.vector3d(0.00575488, -0.0246746, -0.0111426)
                                                                                                            Node {
                                                                                                                id: joint_338
                                                                                                                objectName: "joint_338"
                                                                                                                position: Qt.vector3d(0.00575488, -0.0246748, -0.0111426)
                                                                                                                Node {
                                                                                                                    id: joint_339
                                                                                                                    objectName: "joint_339"
                                                                                                                    position: Qt.vector3d(0.0057549, -0.0246746, -0.0111426)
                                                                                                                    Node {
                                                                                                                        id: joint_340
                                                                                                                        objectName: "joint_340"
                                                                                                                        position: Qt.vector3d(0.00575488, -0.0246748, -0.0111426)
                                                                                                                        Node {
                                                                                                                            id: joint_341
                                                                                                                            objectName: "joint_341"
                                                                                                                            position: Qt.vector3d(0.00575486, -0.0246746, -0.0111426)
                                                                                                                            Node {
                                                                                                                                id: joint_342
                                                                                                                                objectName: "joint_342"
                                                                                                                                position: Qt.vector3d(0.00879247, -0.0167558, -0.0103399)
                                                                                                                                Node {
                                                                                                                                    id: joint_343
                                                                                                                                    objectName: "joint_343"
                                                                                                                                    position: Qt.vector3d(0.00879249, -0.0167558, -0.01034)
                                                                                                                                    Node {
                                                                                                                                        id: joint_344
                                                                                                                                        objectName: "joint_344"
                                                                                                                                        position: Qt.vector3d(0.00879247, -0.0167559, -0.0103399)
                                                                                                                                        Node {
                                                                                                                                            id: joint_345
                                                                                                                                            objectName: "joint_345"
                                                                                                                                            position: Qt.vector3d(0.00879245, -0.0167555, -0.0103399)
                                                                                                                                            Node {
                                                                                                                                                id: joint_346
                                                                                                                                                objectName: "joint_346"
                                                                                                                                                position: Qt.vector3d(0.00879249, -0.0167559, -0.0103399)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_347
                                                                                                                                                    objectName: "joint_347"
                                                                                                                                                    position: Qt.vector3d(0.00879245, -0.0167555, -0.0103399)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_348
                                                                                                                                                        objectName: "joint_348"
                                                                                                                                                        position: Qt.vector3d(0.00879249, -0.0167559, -0.01034)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_349
                                                                                                                                                            objectName: "joint_349"
                                                                                                                                                            position: Qt.vector3d(0.0174906, -0.0182708, -0.00135674)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_350
                                                                                                                                                                objectName: "joint_350"
                                                                                                                                                                position: Qt.vector3d(0.0174906, -0.0182709, -0.0013567)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_351
                                                                                                                                                                    objectName: "joint_351"
                                                                                                                                                                    position: Qt.vector3d(0.0174906, -0.018271, -0.00135674)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_352
                                                                                                                                                                        objectName: "joint_352"
                                                                                                                                                                        position: Qt.vector3d(0.0174906, -0.0182709, -0.0013567)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_353
                                                                                                                                                                            objectName: "joint_353"
                                                                                                                                                                            position: Qt.vector3d(0.0174906, -0.0182708, -0.0013567)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_354
                                                                                                                                                                                objectName: "joint_354"
                                                                                                                                                                                position: Qt.vector3d(0.0174906, -0.0182709, -0.00135677)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_355
                                                                                                                                                                                    objectName: "joint_355"
                                                                                                                                                                                    position: Qt.vector3d(0.0174906, -0.018271, -0.0013567)
                                                                                                                                                                                    Node {
                                                                                                                                                                                        id: joint_356
                                                                                                                                                                                        objectName: "joint_356"
                                                                                                                                                                                        position: Qt.vector3d(0.0174906, -0.0182709, -0.00135674)
                                                                                                                                                                                        Node {
                                                                                                                                                                                            id: joint_357
                                                                                                                                                                                            objectName: "joint_357"
                                                                                                                                                                                            position: Qt.vector3d(0.0174906, -0.0182708, -0.0013567)
                                                                                                                                                                                            Node {
                                                                                                                                                                                                id: joint_358
                                                                                                                                                                                                objectName: "joint_358"
                                                                                                                                                                                                position: Qt.vector3d(0.0174906, -0.0182709, -0.0013567)
                                                                                                                                                                                            }
                                                                                                                                                                                        }
                                                                                                                                                                                    }
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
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
                                                                                                                                id: joint_397
                                                                                                                                objectName: "joint_397"
                                                                                                                                position: Qt.vector3d(0.0714463, -0.0044008, -0.0341597)
                                                                                                                                Node {
                                                                                                                                    id: joint_398
                                                                                                                                    objectName: "joint_398"
                                                                                                                                    position: Qt.vector3d(0.00539901, -0.0211648, -0.0147215)
                                                                                                                                    Node {
                                                                                                                                        id: joint_399
                                                                                                                                        objectName: "joint_399"
                                                                                                                                        position: Qt.vector3d(0.00539904, -0.0211646, -0.0147215)
                                                                                                                                        Node {
                                                                                                                                            id: joint_400
                                                                                                                                            objectName: "joint_400"
                                                                                                                                            position: Qt.vector3d(0.00539899, -0.0211648, -0.0147215)
                                                                                                                                            Node {
                                                                                                                                                id: joint_401
                                                                                                                                                objectName: "joint_401"
                                                                                                                                                position: Qt.vector3d(0.00539899, -0.0211648, -0.0147214)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_402
                                                                                                                                                    objectName: "joint_402"
                                                                                                                                                    position: Qt.vector3d(0.00539902, -0.0211648, -0.0147215)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_403
                                                                                                                                                        objectName: "joint_403"
                                                                                                                                                        position: Qt.vector3d(0.00539902, -0.0211645, -0.0147215)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_404
                                                                                                                                                            objectName: "joint_404"
                                                                                                                                                            position: Qt.vector3d(0.00539899, -0.0211646, -0.0147214)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_405
                                                                                                                                                                objectName: "joint_405"
                                                                                                                                                                position: Qt.vector3d(0.00539902, -0.0211648, -0.0147215)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_406
                                                                                                                                                                    objectName: "joint_406"
                                                                                                                                                                    position: Qt.vector3d(0.00539902, -0.0211648, -0.0147215)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_407
                                                                                                                                                                        objectName: "joint_407"
                                                                                                                                                                        position: Qt.vector3d(0.00539895, -0.0211648, -0.0147215)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_408
                                                                                                                                                                            objectName: "joint_408"
                                                                                                                                                                            position: Qt.vector3d(0.00539902, -0.0211645, -0.0147214)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_409
                                                                                                                                                                                objectName: "joint_409"
                                                                                                                                                                                position: Qt.vector3d(0.00539902, -0.0211648, -0.0147215)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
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
                                                                                                    id: joint_378
                                                                                                    objectName: "joint_378"
                                                                                                    position: Qt.vector3d(0.0953039, -0.0765662, -0.010005)
                                                                                                    Node {
                                                                                                        id: joint_379
                                                                                                        objectName: "joint_379"
                                                                                                        position: Qt.vector3d(0.0115634, -0.0163585, -0.009002)
                                                                                                        Node {
                                                                                                            id: joint_380
                                                                                                            objectName: "joint_380"
                                                                                                            position: Qt.vector3d(0.0115634, -0.0163588, -0.00900204)
                                                                                                            Node {
                                                                                                                id: joint_381
                                                                                                                objectName: "joint_381"
                                                                                                                position: Qt.vector3d(0.0115634, -0.0163591, -0.00900204)
                                                                                                                Node {
                                                                                                                    id: joint_382
                                                                                                                    objectName: "joint_382"
                                                                                                                    position: Qt.vector3d(0.0115633, -0.0163582, -0.009002)
                                                                                                                    Node {
                                                                                                                        id: joint_383
                                                                                                                        objectName: "joint_383"
                                                                                                                        position: Qt.vector3d(0.0115634, -0.0163585, -0.009002)
                                                                                                                        Node {
                                                                                                                            id: joint_384
                                                                                                                            objectName: "joint_384"
                                                                                                                            position: Qt.vector3d(0.0115634, -0.0163588, -0.00900204)
                                                                                                                            Node {
                                                                                                                                id: joint_385
                                                                                                                                objectName: "joint_385"
                                                                                                                                position: Qt.vector3d(0.00908719, -0.0177882, -0.00622446)
                                                                                                                                Node {
                                                                                                                                    id: joint_386
                                                                                                                                    objectName: "joint_386"
                                                                                                                                    position: Qt.vector3d(0.00908719, -0.0177879, -0.0062245)
                                                                                                                                    Node {
                                                                                                                                        id: joint_387
                                                                                                                                        objectName: "joint_387"
                                                                                                                                        position: Qt.vector3d(0.00908719, -0.0177882, -0.0062245)
                                                                                                                                        Node {
                                                                                                                                            id: joint_388
                                                                                                                                            objectName: "joint_388"
                                                                                                                                            position: Qt.vector3d(0.00908722, -0.0177881, -0.0062245)
                                                                                                                                            Node {
                                                                                                                                                id: joint_389
                                                                                                                                                objectName: "joint_389"
                                                                                                                                                position: Qt.vector3d(0.00908719, -0.0177882, -0.00622446)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_390
                                                                                                                                                    objectName: "joint_390"
                                                                                                                                                    position: Qt.vector3d(0.00908715, -0.0177881, -0.0062245)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_391
                                                                                                                                                        objectName: "joint_391"
                                                                                                                                                        position: Qt.vector3d(0.00908722, -0.0177882, -0.0062245)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_392
                                                                                                                                                            objectName: "joint_392"
                                                                                                                                                            position: Qt.vector3d(0.00908719, -0.0177882, -0.00622443)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_393
                                                                                                                                                                objectName: "joint_393"
                                                                                                                                                                position: Qt.vector3d(0.00908722, -0.0177879, -0.00622453)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_394
                                                                                                                                                                    objectName: "joint_394"
                                                                                                                                                                    position: Qt.vector3d(0.00908719, -0.0177881, -0.0062245)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_395
                                                                                                                                                                        objectName: "joint_395"
                                                                                                                                                                        position: Qt.vector3d(0.00908719, -0.0177882, -0.00622446)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_396
                                                                                                                                                                            objectName: "joint_396"
                                                                                                                                                                            position: Qt.vector3d(0.00908715, -0.0177882, -0.00622446)
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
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
                                                                id: joint_359
                                                                objectName: "joint_359"
                                                                position: Qt.vector3d(0.0352546, -0.117525, -0.0738026)
                                                                Node {
                                                                    id: joint_360
                                                                    objectName: "joint_360"
                                                                    position: Qt.vector3d(0.0036078, -0.019668, -0.0110408)
                                                                    Node {
                                                                        id: joint_361
                                                                        objectName: "joint_361"
                                                                        position: Qt.vector3d(0.0036078, -0.0196683, -0.0110408)
                                                                        Node {
                                                                            id: joint_362
                                                                            objectName: "joint_362"
                                                                            position: Qt.vector3d(0.0036078, -0.0196683, -0.0110408)
                                                                            Node {
                                                                                id: joint_363
                                                                                objectName: "joint_363"
                                                                                position: Qt.vector3d(0.0036078, -0.019668, -0.0110408)
                                                                                Node {
                                                                                    id: joint_364
                                                                                    objectName: "joint_364"
                                                                                    position: Qt.vector3d(0.00360778, -0.019668, -0.0110408)
                                                                                    Node {
                                                                                        id: joint_365
                                                                                        objectName: "joint_365"
                                                                                        position: Qt.vector3d(0.00360782, -0.0196683, -0.0110408)
                                                                                        Node {
                                                                                            id: joint_366
                                                                                            objectName: "joint_366"
                                                                                            position: Qt.vector3d(0.00167707, -0.016722, -0.0165432)
                                                                                            Node {
                                                                                                id: joint_367
                                                                                                objectName: "joint_367"
                                                                                                position: Qt.vector3d(0.00167705, -0.016722, -0.0165432)
                                                                                                Node {
                                                                                                    id: joint_368
                                                                                                    objectName: "joint_368"
                                                                                                    position: Qt.vector3d(0.00167707, -0.016722, -0.0165432)
                                                                                                    Node {
                                                                                                        id: joint_369
                                                                                                        objectName: "joint_369"
                                                                                                        position: Qt.vector3d(0.00167707, -0.016722, -0.0165432)
                                                                                                        Node {
                                                                                                            id: joint_370
                                                                                                            objectName: "joint_370"
                                                                                                            position: Qt.vector3d(0.00167704, -0.016722, -0.0165432)
                                                                                                            Node {
                                                                                                                id: joint_371
                                                                                                                objectName: "joint_371"
                                                                                                                position: Qt.vector3d(0.00167709, -0.016722, -0.0165432)
                                                                                                                Node {
                                                                                                                    id: joint_372
                                                                                                                    objectName: "joint_372"
                                                                                                                    position: Qt.vector3d(0.00167707, -0.016722, -0.0165432)
                                                                                                                    Node {
                                                                                                                        id: joint_373
                                                                                                                        objectName: "joint_373"
                                                                                                                        position: Qt.vector3d(0.00167705, -0.016722, -0.0165432)
                                                                                                                        Node {
                                                                                                                            id: joint_374
                                                                                                                            objectName: "joint_374"
                                                                                                                            position: Qt.vector3d(0.00167705, -0.016722, -0.0165432)
                                                                                                                            Node {
                                                                                                                                id: joint_375
                                                                                                                                objectName: "joint_375"
                                                                                                                                position: Qt.vector3d(0.00167709, -0.016722, -0.0165431)
                                                                                                                                Node {
                                                                                                                                    id: joint_376
                                                                                                                                    objectName: "joint_376"
                                                                                                                                    position: Qt.vector3d(0.00167705, -0.0167221, -0.0165432)
                                                                                                                                    Node {
                                                                                                                                        id: joint_377
                                                                                                                                        objectName: "joint_377"
                                                                                                                                        position: Qt.vector3d(0.00167707, -0.0167219, -0.0165433)
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_500
                                                    objectName: "joint_500"
                                                    position: Qt.vector3d(0.00636939, -0.00424276, -0.0117058)
                                                }
                                            }
                                            Node {
                                                id: joint_410
                                                objectName: "joint_410"
                                                position: Qt.vector3d(-0.107622, 0.298597, -0.105711)
                                                Node {
                                                    id: joint_411
                                                    objectName: "joint_411"
                                                    position: Qt.vector3d(-0.0127389, -0.00848525, -0.0234117)
                                                    Node {
                                                        id: joint_412
                                                        objectName: "joint_412"
                                                        position: Qt.vector3d(-0.0127389, -0.00848579, -0.0234117)
                                                        Node {
                                                            id: joint_413
                                                            objectName: "joint_413"
                                                            position: Qt.vector3d(-0.0127389, -0.00848498, -0.0234116)
                                                            Node {
                                                                id: joint_414
                                                                objectName: "joint_414"
                                                                position: Qt.vector3d(-0.00209859, -0.021001, -0.00642627)
                                                                Node {
                                                                    id: joint_415
                                                                    objectName: "joint_415"
                                                                    position: Qt.vector3d(-0.00209858, -0.0210005, -0.00642627)
                                                                    Node {
                                                                        id: joint_416
                                                                        objectName: "joint_416"
                                                                        position: Qt.vector3d(-0.00209859, -0.0210007, -0.00642627)
                                                                        Node {
                                                                            id: joint_417
                                                                            objectName: "joint_417"
                                                                            position: Qt.vector3d(-0.00209858, -0.0210007, -0.00642625)
                                                                            Node {
                                                                                id: joint_418
                                                                                objectName: "joint_418"
                                                                                position: Qt.vector3d(-0.00209858, -0.0210005, -0.00642627)
                                                                                Node {
                                                                                    id: joint_419
                                                                                    objectName: "joint_419"
                                                                                    position: Qt.vector3d(-0.00209856, -0.0210007, -0.00642628)
                                                                                    Node {
                                                                                        id: joint_420
                                                                                        objectName: "joint_420"
                                                                                        position: Qt.vector3d(-0.00209861, -0.0210007, -0.00642627)
                                                                                        Node {
                                                                                            id: joint_421
                                                                                            objectName: "joint_421"
                                                                                            position: Qt.vector3d(-0.00209858, -0.0210007, -0.00642625)
                                                                                            Node {
                                                                                                id: joint_422
                                                                                                objectName: "joint_422"
                                                                                                position: Qt.vector3d(-0.00209858, -0.0210007, -0.00642628)
                                                                                                Node {
                                                                                                    id: joint_423
                                                                                                    objectName: "joint_423"
                                                                                                    position: Qt.vector3d(-0.00575495, -0.0246748, -0.0111425)
                                                                                                    Node {
                                                                                                        id: joint_424
                                                                                                        objectName: "joint_424"
                                                                                                        position: Qt.vector3d(-0.00575493, -0.0246746, -0.0111425)
                                                                                                        Node {
                                                                                                            id: joint_425
                                                                                                            objectName: "joint_425"
                                                                                                            position: Qt.vector3d(-0.00575495, -0.0246748, -0.0111425)
                                                                                                            Node {
                                                                                                                id: joint_426
                                                                                                                objectName: "joint_426"
                                                                                                                position: Qt.vector3d(-0.00575493, -0.0246748, -0.0111425)
                                                                                                                Node {
                                                                                                                    id: joint_427
                                                                                                                    objectName: "joint_427"
                                                                                                                    position: Qt.vector3d(-0.00575495, -0.0246748, -0.0111425)
                                                                                                                    Node {
                                                                                                                        id: joint_428
                                                                                                                        objectName: "joint_428"
                                                                                                                        position: Qt.vector3d(-0.00575493, -0.0246746, -0.0111425)
                                                                                                                        Node {
                                                                                                                            id: joint_429
                                                                                                                            objectName: "joint_429"
                                                                                                                            position: Qt.vector3d(-0.00575495, -0.0246748, -0.0111425)
                                                                                                                            Node {
                                                                                                                                id: joint_430
                                                                                                                                objectName: "joint_430"
                                                                                                                                position: Qt.vector3d(-0.00879249, -0.0167558, -0.0103399)
                                                                                                                                Node {
                                                                                                                                    id: joint_431
                                                                                                                                    objectName: "joint_431"
                                                                                                                                    position: Qt.vector3d(-0.00879249, -0.0167561, -0.0103399)
                                                                                                                                    Node {
                                                                                                                                        id: joint_432
                                                                                                                                        objectName: "joint_432"
                                                                                                                                        position: Qt.vector3d(-0.00879249, -0.0167556, -0.0103399)
                                                                                                                                        Node {
                                                                                                                                            id: joint_433
                                                                                                                                            objectName: "joint_433"
                                                                                                                                            position: Qt.vector3d(-0.00879249, -0.0167559, -0.01034)
                                                                                                                                            Node {
                                                                                                                                                id: joint_434
                                                                                                                                                objectName: "joint_434"
                                                                                                                                                position: Qt.vector3d(-0.00879249, -0.0167556, -0.0103399)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_435
                                                                                                                                                    objectName: "joint_435"
                                                                                                                                                    position: Qt.vector3d(-0.0087925, -0.0167559, -0.0103399)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_436
                                                                                                                                                        objectName: "joint_436"
                                                                                                                                                        position: Qt.vector3d(-0.00879249, -0.0167558, -0.0103399)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_437
                                                                                                                                                            objectName: "joint_437"
                                                                                                                                                            position: Qt.vector3d(-0.0174906, -0.0182709, -0.00135657)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_438
                                                                                                                                                                objectName: "joint_438"
                                                                                                                                                                position: Qt.vector3d(-0.0174906, -0.0182709, -0.00135657)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_439
                                                                                                                                                                    objectName: "joint_439"
                                                                                                                                                                    position: Qt.vector3d(-0.0174906, -0.018271, -0.00135653)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_440
                                                                                                                                                                        objectName: "joint_440"
                                                                                                                                                                        position: Qt.vector3d(-0.0174906, -0.0182708, -0.00135657)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_441
                                                                                                                                                                            objectName: "joint_441"
                                                                                                                                                                            position: Qt.vector3d(-0.0174906, -0.0182709, -0.00135653)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_442
                                                                                                                                                                                objectName: "joint_442"
                                                                                                                                                                                position: Qt.vector3d(-0.0174905, -0.0182709, -0.00135657)
                                                                                                                                                                                Node {
                                                                                                                                                                                    id: joint_443
                                                                                                                                                                                    objectName: "joint_443"
                                                                                                                                                                                    position: Qt.vector3d(-0.0174906, -0.018271, -0.0013566)
                                                                                                                                                                                    Node {
                                                                                                                                                                                        id: joint_444
                                                                                                                                                                                        objectName: "joint_444"
                                                                                                                                                                                        position: Qt.vector3d(-0.0174906, -0.0182708, -0.0013565)
                                                                                                                                                                                        Node {
                                                                                                                                                                                            id: joint_445
                                                                                                                                                                                            objectName: "joint_445"
                                                                                                                                                                                            position: Qt.vector3d(-0.0174906, -0.0182709, -0.0013566)
                                                                                                                                                                                            Node {
                                                                                                                                                                                                id: joint_446
                                                                                                                                                                                                objectName: "joint_446"
                                                                                                                                                                                                position: Qt.vector3d(-0.0174906, -0.0182709, -0.00135657)
                                                                                                                                                                                            }
                                                                                                                                                                                        }
                                                                                                                                                                                    }
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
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
                                                                                                                                id: joint_485
                                                                                                                                objectName: "joint_485"
                                                                                                                                position: Qt.vector3d(-0.0714457, -0.00440134, -0.0341598)
                                                                                                                                Node {
                                                                                                                                    id: joint_486
                                                                                                                                    objectName: "joint_486"
                                                                                                                                    position: Qt.vector3d(-0.00539901, -0.0211648, -0.0147214)
                                                                                                                                    Node {
                                                                                                                                        id: joint_487
                                                                                                                                        objectName: "joint_487"
                                                                                                                                        position: Qt.vector3d(-0.00539902, -0.0211646, -0.0147214)
                                                                                                                                        Node {
                                                                                                                                            id: joint_488
                                                                                                                                            objectName: "joint_488"
                                                                                                                                            position: Qt.vector3d(-0.00539899, -0.0211646, -0.0147214)
                                                                                                                                            Node {
                                                                                                                                                id: joint_489
                                                                                                                                                objectName: "joint_489"
                                                                                                                                                position: Qt.vector3d(-0.00539899, -0.0211648, -0.0147214)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_490
                                                                                                                                                    objectName: "joint_490"
                                                                                                                                                    position: Qt.vector3d(-0.00539902, -0.0211648, -0.0147214)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_491
                                                                                                                                                        objectName: "joint_491"
                                                                                                                                                        position: Qt.vector3d(-0.00539899, -0.0211645, -0.0147214)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_492
                                                                                                                                                            objectName: "joint_492"
                                                                                                                                                            position: Qt.vector3d(-0.00539895, -0.0211648, -0.0147214)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_493
                                                                                                                                                                objectName: "joint_493"
                                                                                                                                                                position: Qt.vector3d(-0.00539906, -0.0211648, -0.0147214)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_494
                                                                                                                                                                    objectName: "joint_494"
                                                                                                                                                                    position: Qt.vector3d(-0.00539899, -0.0211648, -0.0147214)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_495
                                                                                                                                                                        objectName: "joint_495"
                                                                                                                                                                        position: Qt.vector3d(-0.00539899, -0.0211643, -0.0147214)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_496
                                                                                                                                                                            objectName: "joint_496"
                                                                                                                                                                            position: Qt.vector3d(-0.00539902, -0.0211648, -0.0147214)
                                                                                                                                                                            Node {
                                                                                                                                                                                id: joint_497
                                                                                                                                                                                objectName: "joint_497"
                                                                                                                                                                                position: Qt.vector3d(-0.00539899, -0.0211648, -0.0147214)
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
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
                                                                                                    id: joint_466
                                                                                                    objectName: "joint_466"
                                                                                                    position: Qt.vector3d(-0.0953039, -0.0765664, -0.0100047)
                                                                                                    Node {
                                                                                                        id: joint_467
                                                                                                        objectName: "joint_467"
                                                                                                        position: Qt.vector3d(-0.0115634, -0.0163585, -0.009002)
                                                                                                        Node {
                                                                                                            id: joint_468
                                                                                                            objectName: "joint_468"
                                                                                                            position: Qt.vector3d(-0.0115633, -0.0163585, -0.00900204)
                                                                                                            Node {
                                                                                                                id: joint_469
                                                                                                                objectName: "joint_469"
                                                                                                                position: Qt.vector3d(-0.0115634, -0.0163585, -0.009002)
                                                                                                                Node {
                                                                                                                    id: joint_470
                                                                                                                    objectName: "joint_470"
                                                                                                                    position: Qt.vector3d(-0.0115634, -0.0163588, -0.009002)
                                                                                                                    Node {
                                                                                                                        id: joint_471
                                                                                                                        objectName: "joint_471"
                                                                                                                        position: Qt.vector3d(-0.0115633, -0.0163585, -0.00900204)
                                                                                                                        Node {
                                                                                                                            id: joint_472
                                                                                                                            objectName: "joint_472"
                                                                                                                            position: Qt.vector3d(-0.0115634, -0.0163585, -0.009002)
                                                                                                                            Node {
                                                                                                                                id: joint_473
                                                                                                                                objectName: "joint_473"
                                                                                                                                position: Qt.vector3d(-0.00908719, -0.0177882, -0.00622443)
                                                                                                                                Node {
                                                                                                                                    id: joint_474
                                                                                                                                    objectName: "joint_474"
                                                                                                                                    position: Qt.vector3d(-0.00908722, -0.0177882, -0.00622439)
                                                                                                                                    Node {
                                                                                                                                        id: joint_475
                                                                                                                                        objectName: "joint_475"
                                                                                                                                        position: Qt.vector3d(-0.00908719, -0.0177882, -0.00622443)
                                                                                                                                        Node {
                                                                                                                                            id: joint_476
                                                                                                                                            objectName: "joint_476"
                                                                                                                                            position: Qt.vector3d(-0.00908719, -0.0177882, -0.00622443)
                                                                                                                                            Node {
                                                                                                                                                id: joint_477
                                                                                                                                                objectName: "joint_477"
                                                                                                                                                position: Qt.vector3d(-0.00908722, -0.0177883, -0.00622439)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_478
                                                                                                                                                    objectName: "joint_478"
                                                                                                                                                    position: Qt.vector3d(-0.00908719, -0.0177881, -0.00622443)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_479
                                                                                                                                                        objectName: "joint_479"
                                                                                                                                                        position: Qt.vector3d(-0.00908715, -0.0177882, -0.00622443)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_480
                                                                                                                                                            objectName: "joint_480"
                                                                                                                                                            position: Qt.vector3d(-0.00908726, -0.0177882, -0.00622436)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_481
                                                                                                                                                                objectName: "joint_481"
                                                                                                                                                                position: Qt.vector3d(-0.00908719, -0.0177883, -0.00622443)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_482
                                                                                                                                                                    objectName: "joint_482"
                                                                                                                                                                    position: Qt.vector3d(-0.00908719, -0.0177883, -0.00622443)
                                                                                                                                                                    Node {
                                                                                                                                                                        id: joint_483
                                                                                                                                                                        objectName: "joint_483"
                                                                                                                                                                        position: Qt.vector3d(-0.00908722, -0.0177879, -0.00622443)
                                                                                                                                                                        Node {
                                                                                                                                                                            id: joint_484
                                                                                                                                                                            objectName: "joint_484"
                                                                                                                                                                            position: Qt.vector3d(-0.00908715, -0.0177882, -0.00622443)
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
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
                                                                position: Qt.vector3d(-0.0352551, -0.117525, -0.073802)
                                                                Node {
                                                                    id: joint_448
                                                                    objectName: "joint_448"
                                                                    position: Qt.vector3d(-0.00360778, -0.019668, -0.0110408)
                                                                    Node {
                                                                        id: joint_449
                                                                        objectName: "joint_449"
                                                                        position: Qt.vector3d(-0.00360784, -0.0196686, -0.0110408)
                                                                        Node {
                                                                            id: joint_450
                                                                            objectName: "joint_450"
                                                                            position: Qt.vector3d(-0.0036078, -0.019668, -0.0110408)
                                                                            Node {
                                                                                id: joint_451
                                                                                objectName: "joint_451"
                                                                                position: Qt.vector3d(-0.0036078, -0.019668, -0.0110408)
                                                                                Node {
                                                                                    id: joint_452
                                                                                    objectName: "joint_452"
                                                                                    position: Qt.vector3d(-0.00360782, -0.019668, -0.0110408)
                                                                                    Node {
                                                                                        id: joint_453
                                                                                        objectName: "joint_453"
                                                                                        position: Qt.vector3d(-0.00360778, -0.019668, -0.0110408)
                                                                                        Node {
                                                                                            id: joint_454
                                                                                            objectName: "joint_454"
                                                                                            position: Qt.vector3d(-0.00167709, -0.016722, -0.0165432)
                                                                                            Node {
                                                                                                id: joint_455
                                                                                                objectName: "joint_455"
                                                                                                position: Qt.vector3d(-0.00167707, -0.0167217, -0.0165432)
                                                                                                Node {
                                                                                                    id: joint_456
                                                                                                    objectName: "joint_456"
                                                                                                    position: Qt.vector3d(-0.00167709, -0.016722, -0.0165432)
                                                                                                    Node {
                                                                                                        id: joint_457
                                                                                                        objectName: "joint_457"
                                                                                                        position: Qt.vector3d(-0.00167707, -0.016722, -0.0165432)
                                                                                                        Node {
                                                                                                            id: joint_458
                                                                                                            objectName: "joint_458"
                                                                                                            position: Qt.vector3d(-0.00167707, -0.0167217, -0.0165432)
                                                                                                            Node {
                                                                                                                id: joint_459
                                                                                                                objectName: "joint_459"
                                                                                                                position: Qt.vector3d(-0.00167707, -0.016722, -0.0165432)
                                                                                                                Node {
                                                                                                                    id: joint_460
                                                                                                                    objectName: "joint_460"
                                                                                                                    position: Qt.vector3d(-0.00167707, -0.016722, -0.0165433)
                                                                                                                    Node {
                                                                                                                        id: joint_461
                                                                                                                        objectName: "joint_461"
                                                                                                                        position: Qt.vector3d(-0.00167705, -0.0167217, -0.0165432)
                                                                                                                        Node {
                                                                                                                            id: joint_462
                                                                                                                            objectName: "joint_462"
                                                                                                                            position: Qt.vector3d(-0.00167709, -0.016722, -0.0165432)
                                                                                                                            Node {
                                                                                                                                id: joint_463
                                                                                                                                objectName: "joint_463"
                                                                                                                                position: Qt.vector3d(-0.00167707, -0.0167219, -0.0165432)
                                                                                                                                Node {
                                                                                                                                    id: joint_464
                                                                                                                                    objectName: "joint_464"
                                                                                                                                    position: Qt.vector3d(-0.00167709, -0.0167221, -0.0165431)
                                                                                                                                    Node {
                                                                                                                                        id: joint_465
                                                                                                                                        objectName: "joint_465"
                                                                                                                                        position: Qt.vector3d(-0.00167707, -0.0167219, -0.0165432)
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_501
                                                    objectName: "joint_501"
                                                    position: Qt.vector3d(-0.00636945, -0.00424249, -0.0117058)
                                                }
                                            }
                                            Node {
                                                id: joint_502
                                                objectName: "joint_502"
                                                position: Qt.vector3d(0.0111683, 0.158254, -0.181693)
                                                Node {
                                                    id: joint_532
                                                    objectName: "joint_532"
                                                }
                                            }
                                            Node {
                                                id: joint_503
                                                objectName: "joint_503"
                                                position: Qt.vector3d(-0.0111672, 0.158254, -0.181692)
                                                Node {
                                                    id: joint_533
                                                    objectName: "joint_533"
                                                }
                                            }
                                            Node {
                                                id: joint_504
                                                objectName: "joint_504"
                                                position: Qt.vector3d(-0.000491661, 0.286067, 0.131864)
                                                Node {
                                                    id: joint_505
                                                    objectName: "joint_505"
                                                    position: Qt.vector3d(0.00133271, -0.073704, 0.0450289)
                                                    Node {
                                                        id: joint_506
                                                        objectName: "joint_506"
                                                        position: Qt.vector3d(0.0103475, -0.0856296, 0.00174516)
                                                        Node {
                                                            id: joint_536
                                                            objectName: "joint_536"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_507
                                                        objectName: "joint_507"
                                                        position: Qt.vector3d(-0.0469989, -0.0754411, 0.000307671)
                                                        Node {
                                                            id: joint_537
                                                            objectName: "joint_537"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_508
                                                        objectName: "joint_508"
                                                        position: Qt.vector3d(-0.00642379, -0.0145667, 0.014233)
                                                        Node {
                                                            id: joint_509
                                                            objectName: "joint_509"
                                                            position: Qt.vector3d(0.0023703, -0.0735092, 0.0138764)
                                                            Node {
                                                                id: joint_539
                                                                objectName: "joint_539"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_538
                                                            objectName: "joint_538"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_535
                                                        objectName: "joint_535"
                                                    }
                                                }
                                                Node {
                                                    id: joint_534
                                                    objectName: "joint_534"
                                                }
                                            }
                                            Node {
                                                id: joint_510
                                                objectName: "joint_510"
                                                position: Qt.vector3d(0.0519925, 0.224648, 0.159553)
                                                Node {
                                                    id: joint_511
                                                    objectName: "joint_511"
                                                    position: Qt.vector3d(0.0294894, -0.0799536, -0.00568874)
                                                    Node {
                                                        id: joint_541
                                                        objectName: "joint_541"
                                                    }
                                                }
                                                Node {
                                                    id: joint_540
                                                    objectName: "joint_540"
                                                }
                                            }
                                            Node {
                                                id: joint_512
                                                objectName: "joint_512"
                                                position: Qt.vector3d(-0.0704039, 0.1973, 0.160323)
                                                Node {
                                                    id: joint_542
                                                    objectName: "joint_542"
                                                }
                                            }
                                            Node {
                                                id: joint_513
                                                objectName: "joint_513"
                                                position: Qt.vector3d(0.129557, 0.220374, 0.0957314)
                                                Node {
                                                    id: joint_514
                                                    objectName: "joint_514"
                                                    position: Qt.vector3d(0.00308693, -0.116413, 0.0249168)
                                                    Node {
                                                        id: joint_544
                                                        objectName: "joint_544"
                                                    }
                                                }
                                                Node {
                                                    id: joint_515
                                                    objectName: "joint_515"
                                                    position: Qt.vector3d(0.0198738, -0.0457429, 0.0101417)
                                                    Node {
                                                        id: joint_516
                                                        objectName: "joint_516"
                                                        position: Qt.vector3d(0.00796875, -0.0826732, -0.0018615)
                                                        Node {
                                                            id: joint_546
                                                            objectName: "joint_546"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_545
                                                        objectName: "joint_545"
                                                    }
                                                }
                                                Node {
                                                    id: joint_519
                                                    objectName: "joint_519"
                                                    position: Qt.vector3d(0.0242105, -0.119167, -0.025269)
                                                    Node {
                                                        id: joint_549
                                                        objectName: "joint_549"
                                                    }
                                                }
                                                Node {
                                                    id: joint_520
                                                    objectName: "joint_520"
                                                    position: Qt.vector3d(0.0314569, -0.0925871, -0.0311591)
                                                    Node {
                                                        id: joint_550
                                                        objectName: "joint_550"
                                                    }
                                                }
                                                Node {
                                                    id: joint_543
                                                    objectName: "joint_543"
                                                }
                                            }
                                            Node {
                                                id: joint_517
                                                objectName: "joint_517"
                                                position: Qt.vector3d(0.13532, 0.136582, 0.0771747)
                                                Node {
                                                    id: joint_518
                                                    objectName: "joint_518"
                                                    position: Qt.vector3d(-0.0192541, -0.0907852, -0.00853546)
                                                    Node {
                                                        id: joint_548
                                                        objectName: "joint_548"
                                                    }
                                                }
                                                Node {
                                                    id: joint_547
                                                    objectName: "joint_547"
                                                }
                                            }
                                            Node {
                                                id: joint_521
                                                objectName: "joint_521"
                                                position: Qt.vector3d(-0.129557, 0.220374, 0.0957314)
                                                Node {
                                                    id: joint_522
                                                    objectName: "joint_522"
                                                    position: Qt.vector3d(-0.00308708, -0.116413, 0.0249168)
                                                    Node {
                                                        id: joint_552
                                                        objectName: "joint_552"
                                                    }
                                                }
                                                Node {
                                                    id: joint_523
                                                    objectName: "joint_523"
                                                    position: Qt.vector3d(-0.0198732, -0.0457423, 0.0101417)
                                                    Node {
                                                        id: joint_524
                                                        objectName: "joint_524"
                                                        position: Qt.vector3d(-0.00796892, -0.0826729, -0.00186143)
                                                        Node {
                                                            id: joint_554
                                                            objectName: "joint_554"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_553
                                                        objectName: "joint_553"
                                                    }
                                                }
                                                Node {
                                                    id: joint_527
                                                    objectName: "joint_527"
                                                    position: Qt.vector3d(-0.0242104, -0.119166, -0.025269)
                                                    Node {
                                                        id: joint_557
                                                        objectName: "joint_557"
                                                    }
                                                }
                                                Node {
                                                    id: joint_528
                                                    objectName: "joint_528"
                                                    position: Qt.vector3d(-0.0314571, -0.0925868, -0.031159)
                                                    Node {
                                                        id: joint_558
                                                        objectName: "joint_558"
                                                    }
                                                }
                                                Node {
                                                    id: joint_551
                                                    objectName: "joint_551"
                                                }
                                            }
                                            Node {
                                                id: joint_525
                                                objectName: "joint_525"
                                                position: Qt.vector3d(-0.13532, 0.136582, 0.0771747)
                                                Node {
                                                    id: joint_526
                                                    objectName: "joint_526"
                                                    position: Qt.vector3d(0.0192544, -0.0907846, -0.00853547)
                                                    Node {
                                                        id: joint_556
                                                        objectName: "joint_556"
                                                    }
                                                }
                                                Node {
                                                    id: joint_555
                                                    objectName: "joint_555"
                                                }
                                            }
                                            Node {
                                                id: joint_529
                                                objectName: "joint_529"
                                                position: Qt.vector3d(-0.0091982, 0.318177, 0.130381)
                                                Node {
                                                    id: joint_530
                                                    objectName: "joint_530"
                                                    position: Qt.vector3d(-0.0248498, -0.0195528, 0.0674213)
                                                    Node {
                                                        id: joint_531
                                                        objectName: "joint_531"
                                                        position: Qt.vector3d(0.0142762, -0.0642038, 0.034454)
                                                        Node {
                                                            id: joint_561
                                                            objectName: "joint_561"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_560
                                                        objectName: "joint_560"
                                                    }
                                                }
                                                Node {
                                                    id: joint_559
                                                    objectName: "joint_559"
                                                }
                                            }
                                        }
                                        Node {
                                            id: shoulder_helper_l
                                            objectName: "shoulder_helper_l"
                                            position: Qt.vector3d(0.0418336, 0.0606586, -0.00282698)
                                        }
                                        Node {
                                            id: shoulder_helper_r
                                            objectName: "shoulder_helper_r"
                                            position: Qt.vector3d(-0.0418334, 0.0606586, -0.00282707)
                                        }
                                    }
                                    Node {
                                        id: joint_022
                                        objectName: "joint_022"
                                        position: Qt.vector3d(0.0277338, 0.258318, -0.10301)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_024
                                                objectName: "joint_024"
                                                position: Qt.vector3d(0.133976, -0.0381775, -0.00697116)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_027
                                                        objectName: "joint_027"
                                                        position: Qt.vector3d(0.194414, -0.151292, 0.000473789)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.129609, -0.100861, 0.000315858)
                                                            Node {
                                                                id: joint_032
                                                                objectName: "joint_032"
                                                                position: Qt.vector3d(0.170901, -0.132956, 0.00320978)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.113934, -0.0886367, 0.00213985)
                                                                    Node {
                                                                        id: joint_039
                                                                        objectName: "joint_039"
                                                                        position: Qt.vector3d(0.0796033, -0.044223, 0.00279268)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00628608, -0.0167314, 0.0175486)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0279631, -0.0427317, 0.0418817)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.030007, -0.0310443, 0.0148891)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.106165, -0.0639928, 0.031414)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0429749, -0.0322418, 0.00170378)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0260323, -0.020642, 0.00211961)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.107572, -0.0597608, 0.00377389)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0452258, -0.0339797, 0.000783558)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0328868, -0.0254412, -3.32509e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0991141, -0.0616312, -0.0222648)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.039985, -0.0345557, -9.44904e-05)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0299063, -0.0239105, 0.00131816)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0807363, -0.0668591, -0.0439098)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0316091, -0.0278427, -0.00069935)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.019908, -0.0161561, 0.000570859)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_038
                                                                    objectName: "joint_038"
                                                                    position: Qt.vector3d(0.113934, -0.0886367, 0.00213983)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_033
                                                                objectName: "joint_033"
                                                                position: Qt.vector3d(0.091147, -0.0709098, 0.00171188)
                                                            }
                                                            Node {
                                                                id: joint_034
                                                                objectName: "joint_034"
                                                                position: Qt.vector3d(0.148114, -0.115228, 0.00278181)
                                                                Node {
                                                                    id: joint_804
                                                                    objectName: "joint_804"
                                                                    position: Qt.vector3d(0.0973723, -0.0719876, -0.00455095)
                                                                    Node {
                                                                        id: joint_806
                                                                        objectName: "joint_806"
                                                                        position: Qt.vector3d(-1.36239e-07, 4.08718e-07, 0)
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_035
                                                                objectName: "joint_035"
                                                                position: Qt.vector3d(0.205081, -0.159546, 0.00385174)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.129242, -0.100575, 0.0003063)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_028
                                                        objectName: "joint_028"
                                                        position: Qt.vector3d(0.103687, -0.0806892, 0.000252694)
                                                    }
                                                    Node {
                                                        id: joint_029
                                                        objectName: "joint_029"
                                                        position: Qt.vector3d(0.168492, -0.13112, 0.000410621)
                                                    }
                                                    Node {
                                                        id: joint_030
                                                        objectName: "joint_030"
                                                        position: Qt.vector3d(0.233296, -0.181551, 0.000568547)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_041
                                                objectName: "joint_041"
                                                position: Qt.vector3d(0.133976, -0.038178, -0.00697155)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_040
                                        objectName: "joint_040"
                                        position: Qt.vector3d(0.135276, 0.197265, 0.0397244)
                                    }
                                    Node {
                                        id: joint_055
                                        objectName: "joint_055"
                                        position: Qt.vector3d(-0.0277338, 0.258318, -0.103011)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_057
                                                objectName: "joint_057"
                                                position: Qt.vector3d(-0.133977, -0.0381775, -0.00697118)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_060
                                                        objectName: "joint_060"
                                                        position: Qt.vector3d(-0.194413, -0.151292, 0.000473797)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.129609, -0.100861, 0.000315858)
                                                            Node {
                                                                id: joint_065
                                                                objectName: "joint_065"
                                                                position: Qt.vector3d(-0.1709, -0.132956, 0.00320979)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.113934, -0.0886371, 0.00213986)
                                                                    Node {
                                                                        id: joint_072
                                                                        objectName: "joint_072"
                                                                        position: Qt.vector3d(-0.0796033, -0.0442228, 0.00279274)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00628601, -0.0167313, 0.0175485)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0279632, -0.0427318, 0.0418818)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0300068, -0.031044, 0.014889)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.106165, -0.063993, 0.0314141)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0429748, -0.0322417, 0.00170378)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0260324, -0.020642, 0.00211962)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.107572, -0.0597605, 0.00377398)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0452258, -0.0339798, 0.000783558)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0328868, -0.0254413, -3.31657e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.0991141, -0.0616311, -0.0222648)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0399849, -0.0345558, -9.44819e-05)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0299062, -0.0239104, 0.00131816)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0807364, -0.0668587, -0.0439098)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.031609, -0.0278427, -0.000699341)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0199081, -0.0161561, 0.000570859)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_071
                                                                    objectName: "joint_071"
                                                                    position: Qt.vector3d(-0.113934, -0.0886371, 0.00213986)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_066
                                                                objectName: "joint_066"
                                                                position: Qt.vector3d(-0.0911469, -0.0709099, 0.00171188)
                                                            }
                                                            Node {
                                                                id: joint_067
                                                                objectName: "joint_067"
                                                                position: Qt.vector3d(-0.148114, -0.115228, 0.00278182)
                                                                Node {
                                                                    id: joint_805
                                                                    objectName: "joint_805"
                                                                    position: Qt.vector3d(-0.097372, -0.071987, -0.00455159)
                                                                    Node {
                                                                        id: joint_807
                                                                        objectName: "joint_807"
                                                                        position: Qt.vector3d(0, -2.72478e-07, 0)
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(-0.205081, -0.159547, 0.00385176)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.129242, -0.100576, 0.000306359)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_061
                                                        objectName: "joint_061"
                                                        position: Qt.vector3d(-0.103687, -0.0806892, 0.000252694)
                                                    }
                                                    Node {
                                                        id: joint_062
                                                        objectName: "joint_062"
                                                        position: Qt.vector3d(-0.168492, -0.13112, 0.000410621)
                                                    }
                                                    Node {
                                                        id: joint_063
                                                        objectName: "joint_063"
                                                        position: Qt.vector3d(-0.233296, -0.18155, 0.000568552)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_074
                                                objectName: "joint_074"
                                                position: Qt.vector3d(-0.133977, -0.0381775, -0.00697121)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_073
                                        objectName: "joint_073"
                                        position: Qt.vector3d(-0.135276, 0.197265, 0.0397243)
                                    }
                                    Node {
                                        id: joint_088
                                        objectName: "joint_088"
                                        position: Qt.vector3d(0.0633354, 0.0920149, 0.00375444)
                                        Node {
                                            id: joint_089
                                            objectName: "joint_089"
                                            position: Qt.vector3d(0.00993486, -0.000160217, 0.0259101)
                                        }
                                        Node {
                                            id: joint_090
                                            objectName: "joint_090"
                                            position: Qt.vector3d(0.0345925, -0.000557627, 0.0901938)
                                        }
                                        Node {
                                            id: joint_091
                                            objectName: "joint_091"
                                            position: Qt.vector3d(0.0370921, 0.0776885, 0.0897164)
                                        }
                                        Node {
                                            id: joint_092
                                            objectName: "joint_092"
                                            position: Qt.vector3d(0.102572, 0.00471606, 0.0641547)
                                        }
                                    }
                                    Node {
                                        id: joint_093
                                        objectName: "joint_093"
                                        position: Qt.vector3d(-0.0633352, 0.0920151, 0.00375445)
                                        Node {
                                            id: joint_094
                                            objectName: "joint_094"
                                            position: Qt.vector3d(-0.00993575, -0.00016049, 0.0259097)
                                        }
                                        Node {
                                            id: joint_095
                                            objectName: "joint_095"
                                            position: Qt.vector3d(-0.0345847, -0.000558581, 0.090194)
                                        }
                                        Node {
                                            id: joint_096
                                            objectName: "joint_096"
                                            position: Qt.vector3d(-0.0370915, 0.0776893, 0.0897166)
                                        }
                                        Node {
                                            id: joint_097
                                            objectName: "joint_097"
                                            position: Qt.vector3d(-0.102579, 0.00471728, 0.0641551)
                                        }
                                    }
                                    Node {
                                        id: joint_141
                                        objectName: "joint_141"
                                        position: Qt.vector3d(0.0633354, 0.157506, 0.00375444)
                                    }
                                    Node {
                                        id: joint_142
                                        objectName: "joint_142"
                                        position: Qt.vector3d(-0.0633352, 0.157506, 0.00375445)
                                    }
                                }
                            }
                            Node {
                                id: joint_562
                                objectName: "joint_562"
                                position: Qt.vector3d(-1.07143e-07, 0.126399, -0.104983)
                                Node {
                                    id: joint_563
                                    objectName: "joint_563"
                                    position: Qt.vector3d(1.78571e-08, -0.0306684, -0.025606)
                                    Node {
                                        id: joint_564
                                        objectName: "joint_564"
                                        position: Qt.vector3d(1.78571e-08, -0.030668, -0.025606)
                                        Node {
                                            id: joint_565
                                            objectName: "joint_565"
                                            position: Qt.vector3d(1.78571e-08, -0.0306681, -0.025606)
                                            Node {
                                                id: joint_566
                                                objectName: "joint_566"
                                                position: Qt.vector3d(1.78571e-08, -0.0306683, -0.0256061)
                                                Node {
                                                    id: joint_567
                                                    objectName: "joint_567"
                                                    position: Qt.vector3d(-1.78571e-08, -0.0320249, -0.0238961)
                                                    Node {
                                                        id: joint_568
                                                        objectName: "joint_568"
                                                        position: Qt.vector3d(-1.78571e-08, -0.0320251, -0.0238961)
                                                        Node {
                                                            id: joint_569
                                                            objectName: "joint_569"
                                                            position: Qt.vector3d(-1.78571e-08, -0.0320251, -0.0238961)
                                                            Node {
                                                                id: joint_570
                                                                objectName: "joint_570"
                                                                position: Qt.vector3d(-1.78571e-08, -0.0320249, -0.0238961)
                                                                Node {
                                                                    id: joint_634
                                                                    objectName: "joint_634"
                                                                    position: Qt.vector3d(-1.78571e-08, -0.0320249, -0.0238961)
                                                                    Node {
                                                                        id: joint_635
                                                                        objectName: "joint_635"
                                                                        position: Qt.vector3d(-1.78572e-08, -0.0320251, -0.0238961)
                                                                        Node {
                                                                            id: joint_636
                                                                            objectName: "joint_636"
                                                                            position: Qt.vector3d(-1.78571e-08, -0.0320252, -0.0238961)
                                                                            Node {
                                                                                id: joint_637
                                                                                objectName: "joint_637"
                                                                                position: Qt.vector3d(-1.78571e-08, -0.0320248, -0.0238961)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_571
                                objectName: "joint_571"
                                position: Qt.vector3d(1.78571e-08, 0.123749, 0.110232)
                                Node {
                                    id: joint_572
                                    objectName: "joint_572"
                                    position: Qt.vector3d(2.23214e-08, -0.0331192, 0.0134992)
                                    Node {
                                        id: joint_573
                                        objectName: "joint_573"
                                        position: Qt.vector3d(2.23214e-08, -0.0331193, 0.0134993)
                                        Node {
                                            id: joint_574
                                            objectName: "joint_574"
                                            position: Qt.vector3d(2.23214e-08, -0.0331189, 0.0134992)
                                            Node {
                                                id: joint_575
                                                objectName: "joint_575"
                                                position: Qt.vector3d(2.23214e-08, -0.0331192, 0.0134992)
                                                Node {
                                                    id: joint_576
                                                    objectName: "joint_576"
                                                    position: Qt.vector3d(-3.125e-08, -0.0339702, 0.0112037)
                                                    Node {
                                                        id: joint_577
                                                        objectName: "joint_577"
                                                        position: Qt.vector3d(-3.125e-08, -0.03397, 0.0112037)
                                                        Node {
                                                            id: joint_578
                                                            objectName: "joint_578"
                                                            position: Qt.vector3d(-3.125e-08, -0.0339702, 0.0112036)
                                                            Node {
                                                                id: joint_579
                                                                objectName: "joint_579"
                                                                position: Qt.vector3d(-3.125e-08, -0.0339702, 0.0112037)
                                                                Node {
                                                                    id: joint_638
                                                                    objectName: "joint_638"
                                                                    position: Qt.vector3d(-3.125e-08, -0.0339703, 0.0112037)
                                                                    Node {
                                                                        id: joint_639
                                                                        objectName: "joint_639"
                                                                        position: Qt.vector3d(-3.125e-08, -0.0339699, 0.0112037)
                                                                        Node {
                                                                            id: joint_640
                                                                            objectName: "joint_640"
                                                                            position: Qt.vector3d(-3.125e-08, -0.0339702, 0.0112037)
                                                                            Node {
                                                                                id: joint_641
                                                                                objectName: "joint_641"
                                                                                position: Qt.vector3d(-3.125e-08, -0.03397, 0.0112037)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                position: Qt.vector3d(0.117903, 0.129022, 0.0803323)
                                Node {
                                    id: joint_581
                                    objectName: "joint_581"
                                    position: Qt.vector3d(0.01504, -0.031799, 0.0113008)
                                    Node {
                                        id: joint_582
                                        objectName: "joint_582"
                                        position: Qt.vector3d(0.01504, -0.031799, 0.0113008)
                                        Node {
                                            id: joint_583
                                            objectName: "joint_583"
                                            position: Qt.vector3d(0.01504, -0.0317992, 0.0113008)
                                            Node {
                                                id: joint_584
                                                objectName: "joint_584"
                                                position: Qt.vector3d(0.01504, -0.031799, 0.0113008)
                                                Node {
                                                    id: joint_585
                                                    objectName: "joint_585"
                                                    position: Qt.vector3d(0.0200394, -0.0264845, 0.00164068)
                                                    Node {
                                                        id: joint_586
                                                        objectName: "joint_586"
                                                        position: Qt.vector3d(0.0200394, -0.0264841, 0.00164069)
                                                        Node {
                                                            id: joint_587
                                                            objectName: "joint_587"
                                                            position: Qt.vector3d(0.0200394, -0.0264844, 0.00164068)
                                                            Node {
                                                                id: joint_588
                                                                objectName: "joint_588"
                                                                position: Qt.vector3d(-0.00668894, -0.0537295, 0.0303908)
                                                                Node {
                                                                    id: joint_642
                                                                    objectName: "joint_642"
                                                                    position: Qt.vector3d(0.0133573, -0.0332956, 0.00882818)
                                                                    Node {
                                                                        id: joint_643
                                                                        objectName: "joint_643"
                                                                        position: Qt.vector3d(0.0133573, -0.0332956, 0.00882823)
                                                                        Node {
                                                                            id: joint_644
                                                                            objectName: "joint_644"
                                                                            position: Qt.vector3d(0.0133573, -0.0332956, 0.00882821)
                                                                            Node {
                                                                                id: joint_645
                                                                                objectName: "joint_645"
                                                                                position: Qt.vector3d(0.0133573, -0.0332955, 0.00882818)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                Node {
                                                    id: joint_770
                                                    objectName: "joint_770"
                                                    position: Qt.vector3d(0.106886, -0.0786919, -0.0221874)
                                                    Node {
                                                        id: joint_771
                                                        objectName: "joint_771"
                                                        position: Qt.vector3d(-0.028757, 0.0259537, 0.0407093)
                                                    }
                                                    Node {
                                                        id: joint_772
                                                        objectName: "joint_772"
                                                        position: Qt.vector3d(0.00880451, 0.0512231, -0.0213656)
                                                    }
                                                    Node {
                                                        id: joint_773
                                                        objectName: "joint_773"
                                                        position: Qt.vector3d(0.0488576, -0.0142935, -0.0238)
                                                    }
                                                    Node {
                                                        id: joint_774
                                                        objectName: "joint_774"
                                                        position: Qt.vector3d(0.0112965, -0.0395635, 0.0382749)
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
                                position: Qt.vector3d(0.155462, 0.142839, -0.0136249)
                                Node {
                                    id: joint_590
                                    objectName: "joint_590"
                                    position: Qt.vector3d(0.0254279, -0.0293523, -0.00199242)
                                    Node {
                                        id: joint_591
                                        objectName: "joint_591"
                                        position: Qt.vector3d(0.025428, -0.0293523, -0.00199242)
                                        Node {
                                            id: joint_592
                                            objectName: "joint_592"
                                            position: Qt.vector3d(0.025428, -0.0293523, -0.00199242)
                                            Node {
                                                id: joint_593
                                                objectName: "joint_593"
                                                position: Qt.vector3d(0.0254279, -0.0293523, -0.00199242)
                                                Node {
                                                    id: joint_594
                                                    objectName: "joint_594"
                                                    position: Qt.vector3d(0.021339, -0.0325264, -0.00201334)
                                                    Node {
                                                        id: joint_595
                                                        objectName: "joint_595"
                                                        position: Qt.vector3d(0.021339, -0.0325262, -0.00201333)
                                                        Node {
                                                            id: joint_596
                                                            objectName: "joint_596"
                                                            position: Qt.vector3d(0.021339, -0.0325263, -0.00201333)
                                                            Node {
                                                                id: joint_597
                                                                objectName: "joint_597"
                                                                position: Qt.vector3d(0.021339, -0.0325264, -0.00201333)
                                                                Node {
                                                                    id: joint_646
                                                                    objectName: "joint_646"
                                                                    position: Qt.vector3d(0.021339, -0.0325263, -0.00201333)
                                                                    Node {
                                                                        id: joint_647
                                                                        objectName: "joint_647"
                                                                        position: Qt.vector3d(0.021339, -0.0325263, -0.00201333)
                                                                        Node {
                                                                            id: joint_648
                                                                            objectName: "joint_648"
                                                                            position: Qt.vector3d(0.021339, -0.0325263, -0.00201333)
                                                                            Node {
                                                                                id: joint_649
                                                                                objectName: "joint_649"
                                                                                position: Qt.vector3d(0.021339, -0.0325262, -0.00201333)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_598
                                objectName: "joint_598"
                                position: Qt.vector3d(0.0989902, 0.133835, -0.0837775)
                                Node {
                                    id: joint_599
                                    objectName: "joint_599"
                                    position: Qt.vector3d(0.0162253, -0.0305044, -0.0224041)
                                    Node {
                                        id: joint_600
                                        objectName: "joint_600"
                                        position: Qt.vector3d(0.0162253, -0.0305042, -0.0224041)
                                        Node {
                                            id: joint_601
                                            objectName: "joint_601"
                                            position: Qt.vector3d(0.0162253, -0.0305044, -0.0224041)
                                            Node {
                                                id: joint_602
                                                objectName: "joint_602"
                                                position: Qt.vector3d(0.0162253, -0.0305045, -0.0224041)
                                                Node {
                                                    id: joint_603
                                                    objectName: "joint_603"
                                                    position: Qt.vector3d(0.0153978, -0.0324428, -0.0201616)
                                                    Node {
                                                        id: joint_604
                                                        objectName: "joint_604"
                                                        position: Qt.vector3d(0.0153978, -0.0324429, -0.0201616)
                                                        Node {
                                                            id: joint_605
                                                            objectName: "joint_605"
                                                            position: Qt.vector3d(0.0153979, -0.0324429, -0.0201616)
                                                            Node {
                                                                id: joint_606
                                                                objectName: "joint_606"
                                                                position: Qt.vector3d(0.0153978, -0.0324428, -0.0201616)
                                                                Node {
                                                                    id: joint_650
                                                                    objectName: "joint_650"
                                                                    position: Qt.vector3d(0.0153978, -0.0324428, -0.0201616)
                                                                    Node {
                                                                        id: joint_651
                                                                        objectName: "joint_651"
                                                                        position: Qt.vector3d(0.0153979, -0.0324429, -0.0201616)
                                                                        Node {
                                                                            id: joint_652
                                                                            objectName: "joint_652"
                                                                            position: Qt.vector3d(0.0153978, -0.0324429, -0.0201616)
                                                                            Node {
                                                                                id: joint_653
                                                                                objectName: "joint_653"
                                                                                position: Qt.vector3d(0.0153979, -0.0324429, -0.0201616)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_607
                                objectName: "joint_607"
                                position: Qt.vector3d(-0.117903, 0.129023, 0.0803323)
                                Node {
                                    id: joint_608
                                    objectName: "joint_608"
                                    position: Qt.vector3d(-0.01504, -0.031799, 0.0113009)
                                    Node {
                                        id: joint_609
                                        objectName: "joint_609"
                                        position: Qt.vector3d(-0.01504, -0.0317992, 0.0113008)
                                        Node {
                                            id: joint_610
                                            objectName: "joint_610"
                                            position: Qt.vector3d(-0.01504, -0.0317992, 0.0113009)
                                            Node {
                                                id: joint_611
                                                objectName: "joint_611"
                                                position: Qt.vector3d(-0.01504, -0.0317989, 0.0113009)
                                                Node {
                                                    id: joint_612
                                                    objectName: "joint_612"
                                                    position: Qt.vector3d(-0.0200394, -0.0264844, 0.00164071)
                                                    Node {
                                                        id: joint_613
                                                        objectName: "joint_613"
                                                        position: Qt.vector3d(-0.0200394, -0.0264844, 0.00164071)
                                                        Node {
                                                            id: joint_614
                                                            objectName: "joint_614"
                                                            position: Qt.vector3d(-0.0200394, -0.0264844, 0.00164071)
                                                            Node {
                                                                id: joint_615
                                                                objectName: "joint_615"
                                                                position: Qt.vector3d(0.00668904, -0.0537293, 0.0303907)
                                                                Node {
                                                                    id: joint_654
                                                                    objectName: "joint_654"
                                                                    position: Qt.vector3d(-0.0133573, -0.0332956, 0.0088282)
                                                                    Node {
                                                                        id: joint_655
                                                                        objectName: "joint_655"
                                                                        position: Qt.vector3d(-0.0133572, -0.0332956, 0.00882821)
                                                                        Node {
                                                                            id: joint_656
                                                                            objectName: "joint_656"
                                                                            position: Qt.vector3d(-0.0133573, -0.0332956, 0.0088282)
                                                                            Node {
                                                                                id: joint_657
                                                                                objectName: "joint_657"
                                                                                position: Qt.vector3d(-0.0133573, -0.0332956, 0.0088282)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                Node {
                                                    id: joint_775
                                                    objectName: "joint_775"
                                                    position: Qt.vector3d(-0.106886, -0.0786923, -0.0221871)
                                                    Node {
                                                        id: joint_776
                                                        objectName: "joint_776"
                                                        position: Qt.vector3d(0.0287572, 0.025954, 0.0407092)
                                                    }
                                                    Node {
                                                        id: joint_777
                                                        objectName: "joint_777"
                                                        position: Qt.vector3d(-0.0088041, 0.0512232, -0.0213653)
                                                    }
                                                    Node {
                                                        id: joint_778
                                                        objectName: "joint_778"
                                                        position: Qt.vector3d(-0.0488576, -0.0142935, -0.0238001)
                                                    }
                                                    Node {
                                                        id: joint_779
                                                        objectName: "joint_779"
                                                        position: Qt.vector3d(-0.0112962, -0.0395632, 0.0382747)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_616
                                objectName: "joint_616"
                                position: Qt.vector3d(-0.155462, 0.142839, -0.0136249)
                                Node {
                                    id: joint_617
                                    objectName: "joint_617"
                                    position: Qt.vector3d(-0.025428, -0.0293523, -0.0019924)
                                    Node {
                                        id: joint_618
                                        objectName: "joint_618"
                                        position: Qt.vector3d(-0.025428, -0.0293522, -0.0019924)
                                        Node {
                                            id: joint_619
                                            objectName: "joint_619"
                                            position: Qt.vector3d(-0.0254279, -0.0293523, -0.0019924)
                                            Node {
                                                id: joint_620
                                                objectName: "joint_620"
                                                position: Qt.vector3d(-0.025428, -0.0293523, -0.0019924)
                                                Node {
                                                    id: joint_621
                                                    objectName: "joint_621"
                                                    position: Qt.vector3d(-0.0213391, -0.0325263, -0.00201343)
                                                    Node {
                                                        id: joint_622
                                                        objectName: "joint_622"
                                                        position: Qt.vector3d(-0.0213391, -0.0325264, -0.00201343)
                                                        Node {
                                                            id: joint_623
                                                            objectName: "joint_623"
                                                            position: Qt.vector3d(-0.021339, -0.0325262, -0.00201343)
                                                            Node {
                                                                id: joint_624
                                                                objectName: "joint_624"
                                                                position: Qt.vector3d(-0.0213391, -0.0325262, -0.00201343)
                                                                Node {
                                                                    id: joint_658
                                                                    objectName: "joint_658"
                                                                    position: Qt.vector3d(-0.0213391, -0.0325263, -0.00201343)
                                                                    Node {
                                                                        id: joint_659
                                                                        objectName: "joint_659"
                                                                        position: Qt.vector3d(-0.021339, -0.0325262, -0.00201343)
                                                                        Node {
                                                                            id: joint_660
                                                                            objectName: "joint_660"
                                                                            position: Qt.vector3d(-0.0213391, -0.0325263, -0.00201343)
                                                                            Node {
                                                                                id: joint_661
                                                                                objectName: "joint_661"
                                                                                position: Qt.vector3d(-0.0213391, -0.0325263, -0.00201343)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_625
                                objectName: "joint_625"
                                position: Qt.vector3d(-0.0989903, 0.133835, -0.0837775)
                                Node {
                                    id: joint_626
                                    objectName: "joint_626"
                                    position: Qt.vector3d(-0.0162252, -0.0305044, -0.022404)
                                    Node {
                                        id: joint_627
                                        objectName: "joint_627"
                                        position: Qt.vector3d(-0.0162252, -0.0305045, -0.022404)
                                        Node {
                                            id: joint_628
                                            objectName: "joint_628"
                                            position: Qt.vector3d(-0.0162251, -0.0305045, -0.022404)
                                            Node {
                                                id: joint_629
                                                objectName: "joint_629"
                                                position: Qt.vector3d(-0.0162252, -0.0305045, -0.022404)
                                                Node {
                                                    id: joint_630
                                                    objectName: "joint_630"
                                                    position: Qt.vector3d(-0.0153978, -0.0324429, -0.0201615)
                                                    Node {
                                                        id: joint_631
                                                        objectName: "joint_631"
                                                        position: Qt.vector3d(-0.0153978, -0.0324429, -0.0201615)
                                                        Node {
                                                            id: joint_632
                                                            objectName: "joint_632"
                                                            position: Qt.vector3d(-0.0153978, -0.0324429, -0.0201615)
                                                            Node {
                                                                id: joint_633
                                                                objectName: "joint_633"
                                                                position: Qt.vector3d(-0.0153978, -0.0324429, -0.0201615)
                                                                Node {
                                                                    id: joint_662
                                                                    objectName: "joint_662"
                                                                    position: Qt.vector3d(-0.0153978, -0.0324429, -0.0201615)
                                                                    Node {
                                                                        id: joint_663
                                                                        objectName: "joint_663"
                                                                        position: Qt.vector3d(-0.0153978, -0.0324429, -0.0201615)
                                                                        Node {
                                                                            id: joint_664
                                                                            objectName: "joint_664"
                                                                            position: Qt.vector3d(-0.0153978, -0.032443, -0.0201615)
                                                                            Node {
                                                                                id: joint_665
                                                                                objectName: "joint_665"
                                                                                position: Qt.vector3d(-0.0153978, -0.0324429, -0.0201615)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_666
                                objectName: "joint_666"
                                position: Qt.vector3d(-0.136682, 0.13593, 0.0333537)
                                Node {
                                    id: joint_667
                                    objectName: "joint_667"
                                    position: Qt.vector3d(-0.020234, -0.0305755, 0.00465424)
                                    Node {
                                        id: joint_668
                                        objectName: "joint_668"
                                        position: Qt.vector3d(-0.020234, -0.0305758, 0.00465423)
                                        Node {
                                            id: joint_669
                                            objectName: "joint_669"
                                            position: Qt.vector3d(-0.020234, -0.0305756, 0.00465424)
                                            Node {
                                                id: joint_670
                                                objectName: "joint_670"
                                                position: Qt.vector3d(-0.020234, -0.0305758, 0.00465422)
                                                Node {
                                                    id: joint_671
                                                    objectName: "joint_671"
                                                    position: Qt.vector3d(-0.0206892, -0.0295052, -0.00018635)
                                                    Node {
                                                        id: joint_672
                                                        objectName: "joint_672"
                                                        position: Qt.vector3d(-0.0206892, -0.0295055, -0.000186367)
                                                        Node {
                                                            id: joint_673
                                                            objectName: "joint_673"
                                                            position: Qt.vector3d(-0.0206892, -0.0295052, -0.000186358)
                                                            Node {
                                                                id: joint_674
                                                                objectName: "joint_674"
                                                                position: Qt.vector3d(-0.00732502, -0.0431277, 0.0141886)
                                                                Node {
                                                                    id: joint_675
                                                                    objectName: "joint_675"
                                                                    position: Qt.vector3d(-0.0173481, -0.032911, 0.00340738)
                                                                    Node {
                                                                        id: joint_676
                                                                        objectName: "joint_676"
                                                                        position: Qt.vector3d(-0.0173482, -0.032911, 0.00340739)
                                                                        Node {
                                                                            id: joint_677
                                                                            objectName: "joint_677"
                                                                            position: Qt.vector3d(-0.0173481, -0.032911, 0.00340738)
                                                                            Node {
                                                                                id: joint_678
                                                                                objectName: "joint_678"
                                                                                position: Qt.vector3d(-0.0173482, -0.0329108, 0.00340738)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_679
                                objectName: "joint_679"
                                position: Qt.vector3d(-0.127226, 0.138337, -0.0487012)
                                Node {
                                    id: joint_680
                                    objectName: "joint_680"
                                    position: Qt.vector3d(-0.0208266, -0.0299286, -0.0121982)
                                    Node {
                                        id: joint_681
                                        objectName: "joint_681"
                                        position: Qt.vector3d(-0.0208266, -0.0299281, -0.0121982)
                                        Node {
                                            id: joint_682
                                            objectName: "joint_682"
                                            position: Qt.vector3d(-0.0208266, -0.0299285, -0.0121982)
                                            Node {
                                                id: joint_683
                                                objectName: "joint_683"
                                                position: Qt.vector3d(-0.0208266, -0.0299283, -0.0121982)
                                                Node {
                                                    id: joint_684
                                                    objectName: "joint_684"
                                                    position: Qt.vector3d(-0.0183684, -0.0324847, -0.0110875)
                                                    Node {
                                                        id: joint_685
                                                        objectName: "joint_685"
                                                        position: Qt.vector3d(-0.0183684, -0.0324845, -0.0110875)
                                                        Node {
                                                            id: joint_686
                                                            objectName: "joint_686"
                                                            position: Qt.vector3d(-0.0183684, -0.0324846, -0.0110875)
                                                            Node {
                                                                id: joint_687
                                                                objectName: "joint_687"
                                                                position: Qt.vector3d(-0.0183684, -0.0324845, -0.0110875)
                                                                Node {
                                                                    id: joint_688
                                                                    objectName: "joint_688"
                                                                    position: Qt.vector3d(-0.0183685, -0.0324846, -0.0110875)
                                                                    Node {
                                                                        id: joint_689
                                                                        objectName: "joint_689"
                                                                        position: Qt.vector3d(-0.0183684, -0.0324847, -0.0110875)
                                                                        Node {
                                                                            id: joint_690
                                                                            objectName: "joint_690"
                                                                            position: Qt.vector3d(-0.0183684, -0.0324845, -0.0110875)
                                                                            Node {
                                                                                id: joint_691
                                                                                objectName: "joint_691"
                                                                                position: Qt.vector3d(-0.0183684, -0.0324846, -0.0110875)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_692
                                objectName: "joint_692"
                                position: Qt.vector3d(-0.0494952, 0.130117, -0.0943804)
                                Node {
                                    id: joint_693
                                    objectName: "joint_693"
                                    position: Qt.vector3d(-0.00811257, -0.0305865, -0.024005)
                                    Node {
                                        id: joint_694
                                        objectName: "joint_694"
                                        position: Qt.vector3d(-0.00811258, -0.0305862, -0.024005)
                                        Node {
                                            id: joint_695
                                            objectName: "joint_695"
                                            position: Qt.vector3d(-0.00811257, -0.0305864, -0.024005)
                                            Node {
                                                id: joint_696
                                                objectName: "joint_696"
                                                position: Qt.vector3d(-0.00811258, -0.0305862, -0.024005)
                                                Node {
                                                    id: joint_697
                                                    objectName: "joint_697"
                                                    position: Qt.vector3d(-0.00769892, -0.0322339, -0.0220288)
                                                    Node {
                                                        id: joint_698
                                                        objectName: "joint_698"
                                                        position: Qt.vector3d(-0.00769892, -0.0322341, -0.0220288)
                                                        Node {
                                                            id: joint_699
                                                            objectName: "joint_699"
                                                            position: Qt.vector3d(-0.00769892, -0.0322341, -0.0220288)
                                                            Node {
                                                                id: joint_700
                                                                objectName: "joint_700"
                                                                position: Qt.vector3d(-0.00769892, -0.0322338, -0.0220288)
                                                                Node {
                                                                    id: joint_701
                                                                    objectName: "joint_701"
                                                                    position: Qt.vector3d(-0.00769892, -0.0322339, -0.0220288)
                                                                    Node {
                                                                        id: joint_702
                                                                        objectName: "joint_702"
                                                                        position: Qt.vector3d(-0.0076989, -0.0322341, -0.0220288)
                                                                        Node {
                                                                            id: joint_703
                                                                            objectName: "joint_703"
                                                                            position: Qt.vector3d(-0.00769894, -0.0322341, -0.0220288)
                                                                            Node {
                                                                                id: joint_704
                                                                                objectName: "joint_704"
                                                                                position: Qt.vector3d(-0.00769891, -0.0322339, -0.0220288)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_705
                                objectName: "joint_705"
                                position: Qt.vector3d(0.049495, 0.130117, -0.0943804)
                                Node {
                                    id: joint_706
                                    objectName: "joint_706"
                                    position: Qt.vector3d(0.00811267, -0.0305865, -0.0240051)
                                    Node {
                                        id: joint_707
                                        objectName: "joint_707"
                                        position: Qt.vector3d(0.00811265, -0.0305861, -0.0240051)
                                        Node {
                                            id: joint_708
                                            objectName: "joint_708"
                                            position: Qt.vector3d(0.00811267, -0.0305862, -0.0240051)
                                            Node {
                                                id: joint_709
                                                objectName: "joint_709"
                                                position: Qt.vector3d(0.00811265, -0.0305864, -0.0240051)
                                                Node {
                                                    id: joint_710
                                                    objectName: "joint_710"
                                                    position: Qt.vector3d(0.00769891, -0.0322339, -0.0220289)
                                                    Node {
                                                        id: joint_711
                                                        objectName: "joint_711"
                                                        position: Qt.vector3d(0.00769892, -0.0322341, -0.0220288)
                                                        Node {
                                                            id: joint_712
                                                            objectName: "joint_712"
                                                            position: Qt.vector3d(0.00769891, -0.0322338, -0.0220288)
                                                            Node {
                                                                id: joint_713
                                                                objectName: "joint_713"
                                                                position: Qt.vector3d(0.00769891, -0.0322339, -0.0220288)
                                                                Node {
                                                                    id: joint_714
                                                                    objectName: "joint_714"
                                                                    position: Qt.vector3d(0.0076989, -0.0322339, -0.0220288)
                                                                    Node {
                                                                        id: joint_715
                                                                        objectName: "joint_715"
                                                                        position: Qt.vector3d(0.00769893, -0.0322339, -0.0220289)
                                                                        Node {
                                                                            id: joint_716
                                                                            objectName: "joint_716"
                                                                            position: Qt.vector3d(0.00769891, -0.0322339, -0.0220288)
                                                                            Node {
                                                                                id: joint_717
                                                                                objectName: "joint_717"
                                                                                position: Qt.vector3d(0.00769892, -0.0322339, -0.0220289)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_718
                                objectName: "joint_718"
                                position: Qt.vector3d(0.127226, 0.138337, -0.0487012)
                                Node {
                                    id: joint_719
                                    objectName: "joint_719"
                                    position: Qt.vector3d(0.0208266, -0.0299286, -0.0121983)
                                    Node {
                                        id: joint_720
                                        objectName: "joint_720"
                                        position: Qt.vector3d(0.0208266, -0.0299281, -0.0121983)
                                        Node {
                                            id: joint_721
                                            objectName: "joint_721"
                                            position: Qt.vector3d(0.0208266, -0.0299285, -0.0121983)
                                            Node {
                                                id: joint_722
                                                objectName: "joint_722"
                                                position: Qt.vector3d(0.0208266, -0.0299282, -0.0121983)
                                                Node {
                                                    id: joint_723
                                                    objectName: "joint_723"
                                                    position: Qt.vector3d(0.0183684, -0.0324846, -0.0110874)
                                                    Node {
                                                        id: joint_724
                                                        objectName: "joint_724"
                                                        position: Qt.vector3d(0.0183684, -0.0324846, -0.0110875)
                                                        Node {
                                                            id: joint_725
                                                            objectName: "joint_725"
                                                            position: Qt.vector3d(0.0183684, -0.0324845, -0.0110874)
                                                            Node {
                                                                id: joint_726
                                                                objectName: "joint_726"
                                                                position: Qt.vector3d(0.0183684, -0.0324847, -0.0110875)
                                                                Node {
                                                                    id: joint_727
                                                                    objectName: "joint_727"
                                                                    position: Qt.vector3d(0.0183684, -0.0324846, -0.0110875)
                                                                    Node {
                                                                        id: joint_728
                                                                        objectName: "joint_728"
                                                                        position: Qt.vector3d(0.0183684, -0.0324845, -0.0110875)
                                                                        Node {
                                                                            id: joint_729
                                                                            objectName: "joint_729"
                                                                            position: Qt.vector3d(0.0183684, -0.0324846, -0.0110874)
                                                                            Node {
                                                                                id: joint_730
                                                                                objectName: "joint_730"
                                                                                position: Qt.vector3d(0.0183684, -0.0324845, -0.0110874)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_731
                                objectName: "joint_731"
                                position: Qt.vector3d(0.136682, 0.13593, 0.0333537)
                                Node {
                                    id: joint_732
                                    objectName: "joint_732"
                                    position: Qt.vector3d(0.020234, -0.0305758, 0.00465419)
                                    Node {
                                        id: joint_733
                                        objectName: "joint_733"
                                        position: Qt.vector3d(0.020234, -0.0305756, 0.00465419)
                                        Node {
                                            id: joint_734
                                            objectName: "joint_734"
                                            position: Qt.vector3d(0.020234, -0.0305756, 0.00465419)
                                            Node {
                                                id: joint_735
                                                objectName: "joint_735"
                                                position: Qt.vector3d(0.020234, -0.0305758, 0.00465419)
                                                Node {
                                                    id: joint_736
                                                    objectName: "joint_736"
                                                    position: Qt.vector3d(0.0206892, -0.0295055, -0.000186341)
                                                    Node {
                                                        id: joint_737
                                                        objectName: "joint_737"
                                                        position: Qt.vector3d(0.0206892, -0.0295052, -0.000186324)
                                                        Node {
                                                            id: joint_738
                                                            objectName: "joint_738"
                                                            position: Qt.vector3d(0.0206892, -0.0295053, -0.000186324)
                                                            Node {
                                                                id: joint_739
                                                                objectName: "joint_739"
                                                                position: Qt.vector3d(0.00732504, -0.043128, 0.0141887)
                                                                Node {
                                                                    id: joint_740
                                                                    objectName: "joint_740"
                                                                    position: Qt.vector3d(0.0173482, -0.0329108, 0.00340744)
                                                                    Node {
                                                                        id: joint_741
                                                                        objectName: "joint_741"
                                                                        position: Qt.vector3d(0.0173481, -0.032911, 0.00340744)
                                                                        Node {
                                                                            id: joint_742
                                                                            objectName: "joint_742"
                                                                            position: Qt.vector3d(0.0173481, -0.0329109, 0.00340743)
                                                                            Node {
                                                                                id: joint_743
                                                                                objectName: "joint_743"
                                                                                position: Qt.vector3d(0.0173482, -0.0329109, 0.00340743)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_744
                                objectName: "joint_744"
                                position: Qt.vector3d(0.0589515, 0.126386, 0.0952824)
                                Node {
                                    id: joint_745
                                    objectName: "joint_745"
                                    position: Qt.vector3d(0.00752003, -0.032459, 0.0124)
                                    Node {
                                        id: joint_746
                                        objectName: "joint_746"
                                        position: Qt.vector3d(0.00752003, -0.0324591, 0.0124)
                                        Node {
                                            id: joint_747
                                            objectName: "joint_747"
                                            position: Qt.vector3d(0.00752002, -0.0324591, 0.0124)
                                            Node {
                                                id: joint_748
                                                objectName: "joint_748"
                                                position: Qt.vector3d(0.00752003, -0.0324591, 0.0124)
                                                Node {
                                                    id: joint_749
                                                    objectName: "joint_749"
                                                    position: Qt.vector3d(0.0100197, -0.0302273, 0.0064222)
                                                    Node {
                                                        id: joint_750
                                                        objectName: "joint_750"
                                                        position: Qt.vector3d(0.0100197, -0.0302271, 0.00642218)
                                                        Node {
                                                            id: joint_751
                                                            objectName: "joint_751"
                                                            position: Qt.vector3d(0.0100197, -0.0302273, 0.00642216)
                                                            Node {
                                                                id: joint_752
                                                                objectName: "joint_752"
                                                                position: Qt.vector3d(-0.0033445, -0.0438499, 0.0207972)
                                                                Node {
                                                                    id: joint_753
                                                                    objectName: "joint_753"
                                                                    position: Qt.vector3d(0.00667863, -0.0336327, 0.0100159)
                                                                    Node {
                                                                        id: joint_754
                                                                        objectName: "joint_754"
                                                                        position: Qt.vector3d(0.00667863, -0.033633, 0.0100159)
                                                                        Node {
                                                                            id: joint_755
                                                                            objectName: "joint_755"
                                                                            position: Qt.vector3d(0.00667862, -0.0336327, 0.0100159)
                                                                            Node {
                                                                                id: joint_756
                                                                                objectName: "joint_756"
                                                                                position: Qt.vector3d(0.00667863, -0.033633, 0.0100159)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_757
                                objectName: "joint_757"
                                position: Qt.vector3d(-0.0589515, 0.126386, 0.0952824)
                                Node {
                                    id: joint_758
                                    objectName: "joint_758"
                                    position: Qt.vector3d(-0.00752, -0.0324593, 0.0124)
                                    Node {
                                        id: joint_759
                                        objectName: "joint_759"
                                        position: Qt.vector3d(-0.00751999, -0.0324591, 0.0124)
                                        Node {
                                            id: joint_760
                                            objectName: "joint_760"
                                            position: Qt.vector3d(-0.00752, -0.032459, 0.0124)
                                            Node {
                                                id: joint_761
                                                objectName: "joint_761"
                                                position: Qt.vector3d(-0.00751998, -0.0324591, 0.0124)
                                                Node {
                                                    id: joint_762
                                                    objectName: "joint_762"
                                                    position: Qt.vector3d(-0.0100197, -0.0302273, 0.00642218)
                                                    Node {
                                                        id: joint_763
                                                        objectName: "joint_763"
                                                        position: Qt.vector3d(-0.0100197, -0.0302273, 0.0064222)
                                                        Node {
                                                            id: joint_764
                                                            objectName: "joint_764"
                                                            position: Qt.vector3d(-0.0100197, -0.0302271, 0.0064222)
                                                            Node {
                                                                id: joint_765
                                                                objectName: "joint_765"
                                                                position: Qt.vector3d(0.00334451, -0.0438498, 0.0207972)
                                                                Node {
                                                                    id: joint_766
                                                                    objectName: "joint_766"
                                                                    position: Qt.vector3d(-0.00667865, -0.0336328, 0.0100159)
                                                                    Node {
                                                                        id: joint_767
                                                                        objectName: "joint_767"
                                                                        position: Qt.vector3d(-0.00667866, -0.0336328, 0.0100159)
                                                                        Node {
                                                                            id: joint_768
                                                                            objectName: "joint_768"
                                                                            position: Qt.vector3d(-0.00667865, -0.033633, 0.0100159)
                                                                            Node {
                                                                                id: joint_769
                                                                                objectName: "joint_769"
                                                                                position: Qt.vector3d(-0.00667865, -0.0336328, 0.0100159)
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                position: Qt.vector3d(0.0531635, 0.155468, -0.122307)
                                Node {
                                    id: joint_809
                                    objectName: "joint_809"
                                    position: Qt.vector3d(0.0180215, -0.0408619, -0.0452558)
                                    Node {
                                        id: joint_810
                                        objectName: "joint_810"
                                        position: Qt.vector3d(0.0180215, -0.0408619, -0.0452558)
                                        Node {
                                            id: joint_811
                                            objectName: "joint_811"
                                            position: Qt.vector3d(0.0180215, -0.0408621, -0.0452558)
                                            Node {
                                                id: joint_812
                                                objectName: "joint_812"
                                                position: Qt.vector3d(0.0180216, -0.0408618, -0.0452559)
                                                Node {
                                                    id: joint_813
                                                    objectName: "joint_813"
                                                    position: Qt.vector3d(0.0179234, -0.0469088, -0.0388714)
                                                    Node {
                                                        id: joint_814
                                                        objectName: "joint_814"
                                                        position: Qt.vector3d(0.0179109, -0.0476828, -0.0380542)
                                                        Node {
                                                            id: joint_815
                                                            objectName: "joint_815"
                                                            position: Qt.vector3d(0.0179109, -0.0476828, -0.0380543)
                                                            Node {
                                                                id: joint_816
                                                                objectName: "joint_816"
                                                                position: Qt.vector3d(0.0179109, -0.0476828, -0.0380542)
                                                                Node {
                                                                    id: joint_817
                                                                    objectName: "joint_817"
                                                                    position: Qt.vector3d(0.016543, -0.0502633, -0.0352398)
                                                                    Node {
                                                                        id: joint_818
                                                                        objectName: "joint_818"
                                                                        position: Qt.vector3d(0.016489, -0.0503652, -0.0351287)
                                                                        Node {
                                                                            id: joint_819
                                                                            objectName: "joint_819"
                                                                            position: Qt.vector3d(0.016489, -0.0503652, -0.0351287)
                                                                            Node {
                                                                                id: joint_820
                                                                                objectName: "joint_820"
                                                                                position: Qt.vector3d(0.0164751, -0.0503874, -0.0351005)
                                                                                Node {
                                                                                    id: joint_821
                                                                                    objectName: "joint_821"
                                                                                    position: Qt.vector3d(0.0145089, -0.0535191, -0.0311091)
                                                                                    Node {
                                                                                        id: joint_822
                                                                                        objectName: "joint_822"
                                                                                        position: Qt.vector3d(0.0145089, -0.0535188, -0.0311091)
                                                                                        Node {
                                                                                            id: joint_823
                                                                                            objectName: "joint_823"
                                                                                            position: Qt.vector3d(0.0145089, -0.0535191, -0.0311091)
                                                                                            Node {
                                                                                                id: joint_824
                                                                                                objectName: "joint_824"
                                                                                                position: Qt.vector3d(0.0143391, -0.0536252, -0.0309761)
                                                                                                Node {
                                                                                                    id: joint_825
                                                                                                    objectName: "joint_825"
                                                                                                    position: Qt.vector3d(0.00916624, -0.0568654, -0.0269235)
                                                                                                    Node {
                                                                                                        id: joint_826
                                                                                                        objectName: "joint_826"
                                                                                                        position: Qt.vector3d(0.00916628, -0.0568654, -0.0269236)
                                                                                                        Node {
                                                                                                            id: joint_827
                                                                                                            objectName: "joint_827"
                                                                                                            position: Qt.vector3d(0.00916628, -0.0568653, -0.0269236)
                                                                                                            Node {
                                                                                                                id: joint_828
                                                                                                                objectName: "joint_828"
                                                                                                                position: Qt.vector3d(0.00916624, -0.0568654, -0.0269236)
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_829
                                objectName: "joint_829"
                                position: Qt.vector3d(-0.0531635, 0.155468, -0.122307)
                                Node {
                                    id: joint_830
                                    objectName: "joint_830"
                                    position: Qt.vector3d(-0.0180215, -0.0408619, -0.0452558)
                                    Node {
                                        id: joint_831
                                        objectName: "joint_831"
                                        position: Qt.vector3d(-0.0180215, -0.0408619, -0.0452558)
                                        Node {
                                            id: joint_832
                                            objectName: "joint_832"
                                            position: Qt.vector3d(-0.0180215, -0.0408619, -0.0452558)
                                            Node {
                                                id: joint_833
                                                objectName: "joint_833"
                                                position: Qt.vector3d(-0.0180215, -0.0408621, -0.0452558)
                                                Node {
                                                    id: joint_834
                                                    objectName: "joint_834"
                                                    position: Qt.vector3d(-0.0179236, -0.0469089, -0.0388713)
                                                    Node {
                                                        id: joint_835
                                                        objectName: "joint_835"
                                                        position: Qt.vector3d(-0.017911, -0.0476828, -0.0380541)
                                                        Node {
                                                            id: joint_836
                                                            objectName: "joint_836"
                                                            position: Qt.vector3d(-0.017911, -0.0476825, -0.0380541)
                                                            Node {
                                                                id: joint_837
                                                                objectName: "joint_837"
                                                                position: Qt.vector3d(-0.017911, -0.0476828, -0.0380541)
                                                                Node {
                                                                    id: joint_838
                                                                    objectName: "joint_838"
                                                                    position: Qt.vector3d(-0.016543, -0.0502634, -0.0352397)
                                                                    Node {
                                                                        id: joint_839
                                                                        objectName: "joint_839"
                                                                        position: Qt.vector3d(-0.0164889, -0.0503652, -0.0351286)
                                                                        Node {
                                                                            id: joint_840
                                                                            objectName: "joint_840"
                                                                            position: Qt.vector3d(-0.016489, -0.0503652, -0.0351286)
                                                                            Node {
                                                                                id: joint_841
                                                                                objectName: "joint_841"
                                                                                position: Qt.vector3d(-0.0164751, -0.0503874, -0.0351004)
                                                                                Node {
                                                                                    id: joint_842
                                                                                    objectName: "joint_842"
                                                                                    position: Qt.vector3d(-0.0145089, -0.0535191, -0.0311089)
                                                                                    Node {
                                                                                        id: joint_843
                                                                                        objectName: "joint_843"
                                                                                        position: Qt.vector3d(-0.014509, -0.0535191, -0.0311089)
                                                                                        Node {
                                                                                            id: joint_844
                                                                                            objectName: "joint_844"
                                                                                            position: Qt.vector3d(-0.0145089, -0.053519, -0.0311089)
                                                                                            Node {
                                                                                                id: joint_845
                                                                                                objectName: "joint_845"
                                                                                                position: Qt.vector3d(-0.0143392, -0.0536254, -0.0309758)
                                                                                                Node {
                                                                                                    id: joint_846
                                                                                                    objectName: "joint_846"
                                                                                                    position: Qt.vector3d(-0.00916644, -0.0568654, -0.0269233)
                                                                                                    Node {
                                                                                                        id: joint_847
                                                                                                        objectName: "joint_847"
                                                                                                        position: Qt.vector3d(-0.00916644, -0.0568654, -0.0269234)
                                                                                                        Node {
                                                                                                            id: joint_848
                                                                                                            objectName: "joint_848"
                                                                                                            position: Qt.vector3d(-0.00916641, -0.0568654, -0.0269234)
                                                                                                            Node {
                                                                                                                id: joint_849
                                                                                                                objectName: "joint_849"
                                                                                                                position: Qt.vector3d(-0.00916648, -0.0568654, -0.0269233)
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_850
                                objectName: "joint_850"
                                position: Qt.vector3d(-1.96429e-07, 0.189136, -0.096188)
                                Node {
                                    id: joint_851
                                    objectName: "joint_851"
                                    position: Qt.vector3d(0.0154808, 0.0182467, 0.00573592)
                                    Node {
                                        id: joint_856
                                        objectName: "joint_856"
                                    }
                                }
                                Node {
                                    id: joint_852
                                    objectName: "joint_852"
                                    position: Qt.vector3d(0.0138682, -0.0106327, -0.00608244)
                                    Node {
                                        id: joint_857
                                        objectName: "joint_857"
                                    }
                                }
                                Node {
                                    id: joint_853
                                    objectName: "joint_853"
                                    position: Qt.vector3d(-0.0154803, 0.0182467, 0.00573584)
                                    Node {
                                        id: joint_858
                                        objectName: "joint_858"
                                    }
                                }
                                Node {
                                    id: joint_854
                                    objectName: "joint_854"
                                    position: Qt.vector3d(-0.0138676, -0.0106327, -0.00608249)
                                    Node {
                                        id: joint_859
                                        objectName: "joint_859"
                                    }
                                }
                                Node {
                                    id: joint_855
                                    objectName: "joint_855"
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: joint_004
                objectName: "joint_004"
                position: Qt.vector3d(0.213386, 0, 0.0195863)
                Node {
                    id: joint_005
                    objectName: "joint_005"
                    position: Qt.vector3d(0, 0.198514, 0)
                    Node {
                        id: joint_006
                        objectName: "joint_006"
                        position: Qt.vector3d(-0.028514, -0.198279, 0.192097)
                    }
                }
            }
            Node {
                id: joint_007
                objectName: "joint_007"
                position: Qt.vector3d(-0.213386, 0, 0.0195924)
                Node {
                    id: joint_008
                    objectName: "joint_008"
                    position: Qt.vector3d(0, 0.198513, 0)
                    Node {
                        id: joint_009
                        objectName: "joint_009"
                        position: Qt.vector3d(0.0285134, -0.198279, 0.192086)
                    }
                }
            }
        }
        Model {
            id: part_0
            objectName: "part_0"
            source: "meshes/part_0_mesh.mesh"
            skin: skin1037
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
            skin: skin1037
            materials: [
                part_1_material
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin1037
            materials: [
                part_2_material
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin1037
            materials: [
                part_3_material
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin1037
            materials: [
                part_4_material
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin1037
            materials: [
                part_5_material
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin1037
            materials: [
                part_6_material
            ]
        }
        Model {
            id: cutout_8
            objectName: "cutout_8"
            source: "meshes/cutout_8_mesh.mesh"
            skin: skin1037
            materials: [
                cutout_8_material
            ]
        }
        Model {
            id: cutout_9
            objectName: "cutout_9"
            source: "meshes/cutout_9_mesh.mesh"
            skin: skin1037
            materials: [
                cutout_9_material
            ]
            morphTargets: [
                blink_morphtarget912,
                happy_eyes_morphtarget913,
                focus_eyes_morphtarget914,
                talk_open_morphtarget915,
                laugh_morphtarget916,
                smile_morphtarget917,
                talk_wide_morphtarget918,
                talk_round_morphtarget919
            ]
        }
        Model {
            id: cutout_10
            objectName: "cutout_10"
            source: "meshes/cutout_10_mesh.mesh"
            skin: skin1037
            materials: [
                cutout_10_material
            ]
            morphTargets: [
                blink_morphtarget924,
                happy_eyes_morphtarget925,
                focus_eyes_morphtarget926,
                talk_open_morphtarget927,
                laugh_morphtarget928,
                smile_morphtarget929,
                talk_wide_morphtarget930,
                talk_round_morphtarget931
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin1037
            materials: [
                part_11_material
            ]
        }
        Model {
            id: blend_12
            objectName: "blend_12"
            source: "meshes/blend_12_mesh.mesh"
            skin: skin1037
            materials: [
                blend_12_material
            ]
        }
        Model {
            id: blend_13
            objectName: "blend_13"
            source: "meshes/blend_13_mesh.mesh"
            skin: skin1037
            materials: [
                blend_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin1037
            materials: [
                part_14_material
            ]
            morphTargets: [
                blink_morphtarget950,
                happy_eyes_morphtarget951,
                focus_eyes_morphtarget952,
                talk_open_morphtarget953,
                laugh_morphtarget954,
                smile_morphtarget955,
                talk_wide_morphtarget956,
                talk_round_morphtarget957
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin1037
            materials: [
                part_15_material
            ]
            morphTargets: [
                blink_morphtarget962,
                happy_eyes_morphtarget963,
                focus_eyes_morphtarget964,
                talk_open_morphtarget965,
                laugh_morphtarget966,
                smile_morphtarget967,
                talk_wide_morphtarget968,
                talk_round_morphtarget969
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin1037
            materials: [
                part_16_material
            ]
            morphTargets: [
                blink_morphtarget974,
                happy_eyes_morphtarget975,
                focus_eyes_morphtarget976,
                talk_open_morphtarget977,
                laugh_morphtarget978,
                smile_morphtarget979,
                talk_wide_morphtarget980,
                talk_round_morphtarget981
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin1037
            materials: [
                part_17_material
            ]
            morphTargets: [
                blink_morphtarget986,
                happy_eyes_morphtarget987,
                focus_eyes_morphtarget988,
                talk_open_morphtarget989,
                laugh_morphtarget990,
                smile_morphtarget991,
                talk_wide_morphtarget992,
                talk_round_morphtarget993
            ]
        }
        Model {
            id: cutout_18
            objectName: "cutout_18"
            source: "meshes/cutout_18_mesh.mesh"
            skin: skin1037
            materials: [
                cutout_18_material
            ]
            morphTargets: [
                blink_morphtarget998,
                happy_eyes_morphtarget999,
                focus_eyes_morphtarget1000,
                talk_open_morphtarget1001,
                laugh_morphtarget1002,
                smile_morphtarget1003,
                talk_wide_morphtarget1004,
                talk_round_morphtarget1005
            ]
        }
        Model {
            id: part_19
            objectName: "part_19"
            source: "meshes/part_19_mesh.mesh"
            skin: skin1037
            materials: [
                part_19_material
            ]
        }
        Model {
            id: part_20
            objectName: "part_20"
            source: "meshes/part_20_mesh.mesh"
            skin: skin1037
            materials: [
                part_20_material
            ]
        }
        Model {
            id: part_21
            objectName: "part_21"
            source: "meshes/part_21_mesh.mesh"
            skin: skin1037
            materials: [
                part_21_material
            ]
        }
        Model {
            id: part_22
            objectName: "part_22"
            source: "meshes/part_22_mesh.mesh"
            skin: skin1037
            materials: [
                part_22_material
            ]
        }
        Model {
            id: part_23
            objectName: "part_23"
            source: "meshes/part_23_mesh.mesh"
            skin: skin1037
            materials: [
                part_23_material
            ]
        }
        Model {
            id: blend_25
            objectName: "blend_25"
            source: "meshes/blend_25_mesh.mesh"
            skin: skin1037
            materials: [
                blend_25_material
            ]
        }
        Model {
            id: part_26
            objectName: "part_26"
            source: "meshes/part_26_mesh.mesh"
            skin: skin1037
            materials: [
                part_26_material
            ]
        }
        Model {
            id: blend_28
            objectName: "blend_28"
            source: "meshes/blend_28_mesh.mesh"
            skin: skin1037
            materials: [
                blend_28_material
            ]
            morphTargets: [
                blink_morphtarget1038,
                happy_eyes_morphtarget1039,
                focus_eyes_morphtarget1040,
                talk_open_morphtarget1041,
                laugh_morphtarget1042,
                smile_morphtarget1043,
                talk_wide_morphtarget1044,
                talk_round_morphtarget1045
            ]
        }
    }

    // Animations:
}
