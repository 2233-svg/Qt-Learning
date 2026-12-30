// Generated locally from the supplied PMX. See the source model's notices.
import QtQuick
import QtQuick3D

Node {
    id: node

    readonly property var rigHairChains: [[joint_156, joint_162], [joint_203, joint_209], [joint_225, joint_227]]

    property alias rig_thumb_base_l: joint_124
    property alias rig_thumb_middle_l: joint_125
    property alias rig_thumb_tip_l: joint_126
    property alias rig_thumb_base_r: joint_139
    property alias rig_thumb_middle_r: joint_140
    property alias rig_thumb_tip_r: joint_141

    property alias rig_waist: joint_012
    property alias rig_lower_spine: joint_014
    property alias rig_clavicle_l: joint_028
    property alias rig_thigh_l: joint_049
    property alias rig_thigh_fk_l: joint_045
    property alias rig_knee_l: joint_050
    property alias rig_knee_fk_l: joint_046
    property alias rig_ankle_l: joint_053
    property alias rig_ankle_fk_l: joint_047
    property alias rig_knee_helper_l: joint_052
    property alias rig_ankle_helper_l: joint_054
    property alias rig_clavicle_r: joint_057
    property alias rig_thigh_r: joint_078
    property alias rig_thigh_fk_r: joint_074
    property alias rig_knee_r: joint_079
    property alias rig_knee_fk_r: joint_075
    property alias rig_ankle_r: joint_082
    property alias rig_ankle_fk_r: joint_076
    property alias rig_knee_helper_r: joint_081
    property alias rig_ankle_helper_r: joint_083
    property alias rig_index_base_r: joint_142
    property alias rig_index_middle_r: joint_143
    property alias rig_index_tip_r: joint_144
    property alias rig_middle_base_r: joint_145
    property alias rig_middle_middle_r: joint_146
    property alias rig_middle_tip_r: joint_147
    property alias rig_ring_base_r: joint_148
    property alias rig_ring_middle_r: joint_149
    property alias rig_ring_tip_r: joint_150
    property alias rig_pinky_base_r: joint_151
    property alias rig_pinky_middle_r: joint_152
    property alias rig_pinky_tip_r: joint_153

    Texture { id: skinRamp; source: "ramps/skin.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hairRamp; source: "ramps/hair.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: clothRamp; source: "ramps/cloth.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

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
    property real morph_blink: 0
    property real morph_happy_eyes: 0
    property real morph_focus_eyes: 0
    property real morph_talk_open: 0
    property real morph_laugh: 0
    property real morph_smile: 0
    property real morph_talk_wide: 0
    property real morph_talk_round: 0
    property real avatarCenter: 1.489578
    property real avatarHeight: 3.337069
    property real avatarWidth: 3.806775

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData1061: "maps/textureData1061.png"
    property url textureData1075: "maps/textureData1075.png"
    property url textureData1179: "maps/textureData1179.png"
    property url textureData1213: "maps/textureData1213.png"
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData1075
    }
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData1061
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData1179
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _4_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData1213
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
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.95, 0.98, 1.0)
        shadowFloor: 0.76
        specularAmount: 0.018
        rimAmount: 0.012
    }
    OfficialRampMaterial {
        id: part_2_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.95, 0.98, 1.0)
        shadowFloor: 0.76
        specularAmount: 0.018
        rimAmount: 0.012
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
        id: blink_morphtarget
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1092
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1093
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1094
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1095
        objectName: "laugh"
        weight: node.morph_laugh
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
        id: cutout_5_material
        objectName: "cutout_5"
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
        id: laugh_morphtarget1107
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1108
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1109
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1110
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
    OfficialRampMaterial {
        id: part_7_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    MorphTarget {
        id: blink_morphtarget1119
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1120
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1121
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1122
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1123
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1124
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1125
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1126
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: blend_8_material
        objectName: "blend_8"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_9_material
        objectName: "blend_9"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_10_material
        objectName: "blend_10"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_11_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    MorphTarget {
        id: blink_morphtarget1143
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1144
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1145
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1146
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1147
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1148
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1149
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1150
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_12_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    MorphTarget {
        id: happy_eyes_morphtarget1156
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1157
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1158
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1159
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1160
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1161
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1162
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
        id: blink_morphtarget1167
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1168
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1169
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1170
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1171
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1172
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1173
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1174
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_14_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.08, 1.08, 1.08)
        shadowFloor: 0.75
        specularAmount: 0.085
        rimAmount: 0.062
    }
    MorphTarget {
        id: blink_morphtarget1155
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_0_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.95, 0.98, 1.0)
        shadowFloor: 0.76
        specularAmount: 0.018
        rimAmount: 0.012
    }
    OfficialRampMaterial {
        id: part_16_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    PrincipledMaterial {
        id: blend_17_material
        objectName: "blend_17"
        baseColorMap: _1_texture
        roughness: 0.7300000190734863
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: blend_18_material
        objectName: "blend_18"
        baseColorMap: _1_texture
        roughness: 0.7300000190734863
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_19_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    OfficialRampMaterial {
        id: part_21_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    PrincipledMaterial {
        id: blend_22_material
        objectName: "blend_22"
        baseColorMap: _2_texture
        roughness: 0.7300000190734863
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_23_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    OfficialRampMaterial {
        id: part_24_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _4_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    MorphTarget {
        id: blink_morphtarget1063
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_25_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    OfficialRampMaterial {
        id: part_26_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    OfficialRampMaterial {
        id: part_27_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    PrincipledMaterial {
        id: blend_28_material
        objectName: "blend_28"
        baseColorMap: _2_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_29_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.67
        specularAmount: 0.055
        rimAmount: 0.032
    }
    OfficialRampMaterial {
        id: part_30_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.64
        specularAmount: 0.13
        rimAmount: 0.045
    }
    OfficialRampMaterial {
        id: part_31_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.64
        specularAmount: 0.13
        rimAmount: 0.045
    }
    OfficialRampMaterial {
        id: part_32_material
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1, 1, 1)
        shadowFloor: 0.64
        specularAmount: 0.13
        rimAmount: 0.045
    }
    PrincipledMaterial {
        id: blend_46_material
        objectName: "blend_46"
        baseColor: "#66ffffff"
        roughness: 0.7300000190734863
        alphaMode: PrincipledMaterial.Blend
    }
    Skin {
        id: skin1250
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
            joint_010,
            joint_011,
            joint_012,
            joint_013,
            joint_014,
            chest,
            joint_016,
            neck,
            head,
            joint_019,
            eye_l,
            joint_021,
            eye_r,
            joint_023,
            joint_024,
            joint_025,
            joint_026,
            joint_027,
            joint_028,
            joint_029,
            shoulder_helper_l,
            upper_arm_l,
            joint_032,
            joint_033,
            joint_034,
            joint_035,
            forearm_l,
            joint_037,
            joint_038,
            joint_039,
            joint_040,
            elbow_helper_l,
            wrist_l,
            joint_043,
            joint_044,
            joint_045,
            joint_046,
            joint_047,
            joint_048,
            joint_049,
            joint_050,
            joint_051,
            joint_052,
            joint_053,
            joint_054,
            joint_055,
            joint_056,
            joint_057,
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
            joint_933,
            joint_934,
            joint_935,
            joint_936,
            joint_937,
            joint_938,
            joint_939,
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
            joint_998,
            joint_999,
            joint_1000,
            joint_1001,
            joint_1002,
            joint_1003,
            joint_1004,
            joint_1005,
            joint_1006,
            joint_1007,
            joint_1008,
            joint_1009,
            joint_1010,
            joint_1011,
            joint_1012,
            joint_1013,
            joint_1014,
            joint_1015,
            joint_1016,
            joint_1017,
            joint_1018,
            joint_1019,
            joint_1020,
            joint_1021,
            joint_1022,
            joint_1023,
            joint_1024,
            joint_1025,
            joint_1026,
            joint_1027,
            joint_1028,
            joint_1029,
            joint_1030,
            joint_1031,
            joint_1032,
            joint_1033,
            joint_1034,
            joint_1035,
            joint_1036,
            joint_1037,
            joint_1038,
            joint_1039,
            joint_1040,
            joint_1041,
            joint_1042,
            joint_1043,
            joint_1044,
            joint_1045,
            joint_1046,
            joint_1047,
            joint_1048,
            joint_1049,
            joint_1050,
            joint_1051,
            joint_1052,
            joint_1053,
            joint_1054
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.52728, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.52728, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.52728, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.52728, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199584, 0, 1, 0, 0, 0, 0, 1, 0.0694024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200528, 0, 1, 0, -0.249294, 0, 0, 1, 0.0709062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199584, 0, 1, 0, -0.0146362, 0, 0, 1, 0.00252989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199584, 0, 1, 0, 0, 0, 0, 1, 0.0694024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200528, 0, 1, 0, -0.249294, 0, 0, 1, 0.0709062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199584, 0, 1, 0, -0.0146362, 0, 0, 1, 0.00252989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.84151, 0, 0, 1, 0.0715359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -1.85885, 0, 0, 1, -0.000254699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -1.85885, 0, 0, 1, -0.000254699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.9939, 0, 0, 1, -0.0134734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.25e-07, 0, 1, 0, -2.14691, 0, 0, 1, -0.0179916, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -2.50696, 0, 0, 1, 0.0786543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.38393e-07, 0, 1, 0, -2.6104, 0, 0, 1, 0.0763006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -3.03078, 0, 0, 1, -0.0219345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0451152, 0, 1, 0, -2.71978, 0, 0, 1, 0.0395154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0610176, 0, 1, 0, -2.71941, 0, 0, 1, -0.0477895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0451151, 0, 1, 0, -2.71979, 0, 0, 1, 0.0395154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0610176, 0, 1, 0, -2.71941, 0, 0, 1, -0.0477895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0228629, 0, 1, 0, -2.62047, 0, 0, 1, -0.0616798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.08929e-06, 0, 1, 0, -2.6197, 0, 0, 1, -0.0718338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0228629, 0, 1, 0, -2.62047, 0, 0, 1, -0.0616798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0217688, 0, 1, 0, -2.46207, 0, 0, 1, 0.0857128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0217688, 0, 1, 0, -2.46207, 0, 0, 1, 0.0857128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183571, 0, 1, 0, -2.42048, 0, 0, 1, 0.0892526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0390235, 0, 1, 0, -2.5806, 0, 0, 1, 0.0796866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183571, 0, 1, 0, -2.42048, 0, 0, 1, 0.0892526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.372047, 0, 1, 0, -2.27874, 0, 0, 1, 0.0929291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.284092, 0, 1, 0, -2.34489, 0, 0, 1, 0.0912134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.346917, 0, 1, 0, -2.29764, 0, 0, 1, 0.0924389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.409743, 0, 1, 0, -2.2504, 0, 0, 1, 0.0936645, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.497698, 0, 1, 0, -2.18426, 0, 0, 1, 0.0978661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.680223, 0, 1, 0, -2.04698, 0, 0, 1, 0.0908731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.595045, 0, 1, 0, -2.11105, 0, 0, 1, 0.0941365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.655887, 0, 1, 0, -2.06529, 0, 0, 1, 0.0918055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.716729, 0, 1, 0, -2.01953, 0, 0, 1, 0.0894745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.497698, 0, 1, 0, -2.18426, 0, 0, 1, 0.0978661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.801907, 0, 1, 0, -1.95547, 0, 0, 1, 0.0862111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.801907, 0, 1, 0, -1.95547, 0, 0, 1, 0.0862111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143728, 0, 1, 0, -1.74791, 0, 0, 1, 0.0280352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143728, 0, 1, 0, -1.74791, 0, 0, 1, 0.0280352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173004, 0, 1, 0, -0.991067, 0, 0, 1, 0.0210935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200528, 0, 1, 0, -0.249294, 0, 0, 1, 0.0709062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199584, 0, 1, 0, -0.0146362, 0, 0, 1, 0.00252989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143728, 0, 1, 0, -1.74791, 0, 0, 1, 0.0280352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173004, 0, 1, 0, -0.991067, 0, 0, 1, 0.0210935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211694, 0, 1, 0, -0.684668, 0, 0, 1, 0.0688013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173004, 0, 1, 0, -0.991067, 0, 0, 1, 0.0210935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200528, 0, 1, 0, -0.249294, 0, 0, 1, 0.0709062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200528, 0, 1, 0, -0.249294, 0, 0, 1, 0.0709062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199584, 0, 1, 0, -0.0146362, 0, 0, 1, 0.00252989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0217688, 0, 1, 0, -2.46207, 0, 0, 1, 0.0857128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0217688, 0, 1, 0, -2.46207, 0, 0, 1, 0.0857128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183571, 0, 1, 0, -2.42048, 0, 0, 1, 0.0892526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0390235, 0, 1, 0, -2.5806, 0, 0, 1, 0.0796866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183571, 0, 1, 0, -2.42048, 0, 0, 1, 0.0892526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.372047, 0, 1, 0, -2.27874, 0, 0, 1, 0.0929291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.284092, 0, 1, 0, -2.34489, 0, 0, 1, 0.0912134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.346917, 0, 1, 0, -2.29764, 0, 0, 1, 0.0924389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.409743, 0, 1, 0, -2.2504, 0, 0, 1, 0.0936644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.497698, 0, 1, 0, -2.18426, 0, 0, 1, 0.0978661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.680223, 0, 1, 0, -2.04698, 0, 0, 1, 0.0908731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.595045, 0, 1, 0, -2.11105, 0, 0, 1, 0.0941365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.655887, 0, 1, 0, -2.06529, 0, 0, 1, 0.0918055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.716729, 0, 1, 0, -2.01953, 0, 0, 1, 0.0894745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.497698, 0, 1, 0, -2.18426, 0, 0, 1, 0.0978661, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.801907, 0, 1, 0, -1.95547, 0, 0, 1, 0.0862111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.801907, 0, 1, 0, -1.95547, 0, 0, 1, 0.0862111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143728, 0, 1, 0, -1.74791, 0, 0, 1, 0.0280352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143728, 0, 1, 0, -1.74791, 0, 0, 1, 0.0280352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173004, 0, 1, 0, -0.991067, 0, 0, 1, 0.0210935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200528, 0, 1, 0, -0.249294, 0, 0, 1, 0.0709062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199584, 0, 1, 0, -0.0146362, 0, 0, 1, 0.00252989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143728, 0, 1, 0, -1.74791, 0, 0, 1, 0.0280352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173004, 0, 1, 0, -0.991067, 0, 0, 1, 0.0210935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211694, 0, 1, 0, -0.684668, 0, 0, 1, 0.0688013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173004, 0, 1, 0, -0.991067, 0, 0, 1, 0.0210935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200528, 0, 1, 0, -0.249294, 0, 0, 1, 0.0709062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200528, 0, 1, 0, -0.249294, 0, 0, 1, 0.0709062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199584, 0, 1, 0, -0.0146362, 0, 0, 1, 0.00252989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.72227e-09, 0, 1, 0, -2.25397, 0, 0, 1, 0.0283085, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102586, 0, 1, 0, -2.32678, 0, 0, 1, -0.0650867, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128806, 0, 1, 0, -2.32617, 0, 0, 1, -0.17481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.121285, 0, 1, 0, -2.19251, 0, 0, 1, -0.231183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106767, 0, 1, 0, -2.18246, 0, 0, 1, -0.0519519, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.121728, 0, 1, 0, -2.1925, 0, 0, 1, -0.230293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102586, 0, 1, 0, -2.32678, 0, 0, 1, -0.0650867, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128806, 0, 1, 0, -2.32617, 0, 0, 1, -0.17481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121285, 0, 1, 0, -2.19251, 0, 0, 1, -0.231183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106767, 0, 1, 0, -2.18246, 0, 0, 1, -0.0519519, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121728, 0, 1, 0, -2.1925, 0, 0, 1, -0.230293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0724471, 0, 1, 0, -2.2535, 0, 0, 1, -0.04533, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0724471, 0, 1, 0, -2.2535, 0, 0, 1, -0.04533, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144358, 0, 1, 0, -1.80833, 0, 0, 1, 0.169631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144354, 0, 1, 0, -1.80833, 0, 0, 1, 0.169631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211694, 0, 1, 0, -0.767525, 0, 0, 1, 0.0688019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151823, 0, 1, 0, -1.68377, 0, 0, 1, 0.179777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175037, 0, 1, 0, -1.28931, 0, 0, 1, 0.0241038, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211694, 0, 1, 0, -0.767525, 0, 0, 1, 0.0688012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151826, 0, 1, 0, -1.68377, 0, 0, 1, 0.179777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17503, 0, 1, 0, -1.28931, 0, 0, 1, 0.0241027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136745, 0, 1, 0, -2.36124, 0, 0, 1, -0.102947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136745, 0, 1, 0, -2.36124, 0, 0, 1, -0.102947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211694, 0, 1, 0, -0.684668, 0, 0, 1, 0.0688013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211694, 0, 1, 0, -0.684668, 0, 0, 1, 0.0688013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183571, 0, 1, 0, -2.42048, 0, 0, 1, 0.0892526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183571, 0, 1, 0, -2.42048, 0, 0, 1, 0.0892526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.63424, 0, 0, 1, 0.0171851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.63424, 0, 0, 1, 0.0171851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.63424, 0, 0, 1, 0.0171851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.63424, 0, 0, 1, 0.0171851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1703, 0, 1, 0, -1.17669, 0, 0, 1, -0.0551462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173003, 0, 1, 0, -0.991067, 0, 0, 1, 0.021094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1703, 0, 1, 0, -1.17669, 0, 0, 1, -0.0551462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173004, 0, 1, 0, -0.991067, 0, 0, 1, 0.0210935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162694, 0, 1, 0, -0.99158, 0, 0, 1, 0.052292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162694, 0, 1, 0, -0.99158, 0, 0, 1, 0.052292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.87345, 0, 1, 0, -1.90447, 0, 0, 1, 0.0840705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.87345, 0, 1, 0, -1.90447, 0, 0, 1, 0.0840705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.810627, 0, 1, 0, -1.93726, 0, 0, 1, 0.0639708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.843384, 0, 1, 0, -1.89588, 0, 0, 1, 0.0303553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.868472, 0, 1, 0, -1.86756, 0, 0, 1, 0.00424631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.908319, 0, 1, 0, -1.89088, 0, 0, 1, 0.0533332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.948654, 0, 1, 0, -1.85651, 0, 0, 1, 0.0544051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.977233, 0, 1, 0, -1.83795, 0, 0, 1, 0.0554479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.911535, 0, 1, 0, -1.89238, 0, 0, 1, 0.0803604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.95175, 0, 1, 0, -1.85773, 0, 0, 1, 0.0816923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.986896, 0, 1, 0, -1.83554, 0, 0, 1, 0.0826785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.903022, 0, 1, 0, -1.89078, 0, 0, 1, 0.106325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.941777, 0, 1, 0, -1.85762, 0, 0, 1, 0.108738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.974317, 0, 1, 0, -1.83842, 0, 0, 1, 0.1102, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.885482, 0, 1, 0, -1.88777, 0, 0, 1, 0.128106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.919962, 0, 1, 0, -1.85759, 0, 0, 1, 0.130936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.939532, 0, 1, 0, -1.84422, 0, 0, 1, 0.132234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.810627, 0, 1, 0, -1.93726, 0, 0, 1, 0.06397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.843384, 0, 1, 0, -1.89588, 0, 0, 1, 0.0303544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.868472, 0, 1, 0, -1.86756, 0, 0, 1, 0.00424535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.908319, 0, 1, 0, -1.89088, 0, 0, 1, 0.0533321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.948655, 0, 1, 0, -1.85651, 0, 0, 1, 0.054404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.977233, 0, 1, 0, -1.83795, 0, 0, 1, 0.0554466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.911535, 0, 1, 0, -1.89237, 0, 0, 1, 0.0803593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.95175, 0, 1, 0, -1.85773, 0, 0, 1, 0.0816912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.986896, 0, 1, 0, -1.83554, 0, 0, 1, 0.0826772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.903023, 0, 1, 0, -1.89078, 0, 0, 1, 0.106324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.941778, 0, 1, 0, -1.85762, 0, 0, 1, 0.108737, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.974317, 0, 1, 0, -1.83842, 0, 0, 1, 0.110199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.885482, 0, 1, 0, -1.88777, 0, 0, 1, 0.128105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.919962, 0, 1, 0, -1.85759, 0, 0, 1, 0.130935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.939532, 0, 1, 0, -1.84422, 0, 0, 1, 0.132233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60714e-07, 0, 1, 0, -2.61675, 0, 0, 1, -0.0553617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60714e-07, 0, 1, 0, -2.6251, 0, 0, 1, -0.0566037, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.86698, 0, 0, 1, 0.181676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.14286e-08, 0, 1, 0, -2.6773, 0, 0, 1, 0.212623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0560027, 0, 1, 0, -2.52795, 0, 0, 1, 0.209847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0699142, 0, 1, 0, -2.43588, 0, 0, 1, 0.219479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0247199, 0, 1, 0, -2.43368, 0, 0, 1, 0.236317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0936822, 0, 1, 0, -2.44834, 0, 0, 1, 0.19185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0419393, 0, 1, 0, -2.53705, 0, 0, 1, 0.220225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0505961, 0, 1, 0, -2.45579, 0, 0, 1, 0.221003, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0900259, 0, 1, 0, -2.40614, 0, 0, 1, 0.253192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0904225, 0, 1, 0, -2.46644, 0, 0, 1, 0.19175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00787216, 0, 1, 0, -2.43834, 0, 0, 1, 0.246229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.142023, 0, 1, 0, -2.76334, 0, 0, 1, 0.215236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133957, 0, 1, 0, -2.64732, 0, 0, 1, 0.227805, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0702686, 0, 1, 0, -2.76489, 0, 0, 1, 0.274045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0707908, 0, 1, 0, -2.67748, 0, 0, 1, 0.272933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0551166, 0, 1, 0, -2.59731, 0, 0, 1, 0.257134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.048069, 0, 1, 0, -2.68916, 0, 0, 1, 0.295669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0154572, 0, 1, 0, -2.57584, 0, 0, 1, 0.287801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0835814, 0, 1, 0, -2.7537, 0, 0, 1, 0.264207, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0586407, 0, 1, 0, -2.64088, 0, 0, 1, 0.261315, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0192504, 0, 1, 0, -2.54202, 0, 0, 1, 0.24362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.047358, 0, 1, 0, -2.72874, 0, 0, 1, 0.292189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0108004, 0, 1, 0, -2.62185, 0, 0, 1, 0.288941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.142201, 0, 1, 0, -2.75035, 0, 0, 1, 0.218277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128972, 0, 1, 0, -2.63597, 0, 0, 1, 0.224729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101476, 0, 1, 0, -2.60133, 0, 0, 1, 0.242757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147896, 0, 1, 0, -2.66279, 0, 0, 1, 0.158715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-07, 0, 1, 0, -2.60083, 0, 0, 1, 0.172943, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60714e-07, 0, 1, 0, -2.522, 0, 0, 1, 0.171343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.006038, 0, 1, 0, -2.44232, 0, 0, 1, 0.181869, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.039955, 0, 1, 0, -2.46819, 0, 0, 1, 0.174824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0517514, 0, 1, 0, -2.44896, 0, 0, 1, 0.184849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00220023, 0, 1, 0, -2.91291, 0, 0, 1, -0.0425797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0237028, 0, 1, 0, -2.87839, 0, 0, 1, -0.0834475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0260948, 0, 1, 0, -2.78906, 0, 0, 1, -0.125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0694275, 0, 1, 0, -2.8836, 0, 0, 1, -0.0718781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0967815, 0, 1, 0, -2.82523, 0, 0, 1, -0.0871099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0997872, 0, 1, 0, -2.76061, 0, 0, 1, -0.0833334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0758002, 0, 1, 0, -2.83463, 0, 0, 1, -0.110692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0730381, 0, 1, 0, -2.76449, 0, 0, 1, -0.113013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0183494, 0, 1, 0, -2.89286, 0, 0, 1, -0.0778401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0193995, 0, 1, 0, -2.833, 0, 0, 1, -0.122101, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.010467, 0, 1, 0, -2.78761, 0, 0, 1, -0.131774, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0149068, 0, 1, 0, -2.79594, 0, 0, 1, -0.143203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0374724, 0, 1, 0, -2.7538, 0, 0, 1, -0.141289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0443772, 0, 1, 0, -2.80275, 0, 0, 1, -0.120486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0260438, 0, 1, 0, -2.74803, 0, 0, 1, -0.114995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126, 0, 1, 0, -2.86844, 0, 0, 1, -0.00723434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150036, 0, 1, 0, -2.76671, 0, 0, 1, -0.00355961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132742, 0, 1, 0, -2.6712, 0, 0, 1, -0.0140496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0914603, 0, 1, 0, -2.61561, 0, 0, 1, -0.0394571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117996, 0, 1, 0, -2.69521, 0, 0, 1, -0.0511112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155899, 0, 1, 0, -2.81026, 0, 0, 1, 0.0562999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162777, 0, 1, 0, -2.70183, 0, 0, 1, 0.0675901, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134039, 0, 1, 0, -2.61384, 0, 0, 1, 0.0437032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0902121, 0, 1, 0, -2.58108, 0, 0, 1, -0.000431005, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147856, 0, 1, 0, -2.59825, 0, 0, 1, 0.0667792, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172897, 0, 1, 0, -2.75192, 0, 0, 1, 0.135584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15734, 0, 1, 0, -2.62638, 0, 0, 1, 0.128212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0974947, 0, 1, 0, -2.54933, 0, 0, 1, 0.0634357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199771, 0, 1, 0, -2.71387, 0, 0, 1, 0.13285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205018, 0, 1, 0, -2.60433, 0, 0, 1, 0.133762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126591, 0, 1, 0, -2.86366, 0, 0, 1, -0.0082198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138544, 0, 1, 0, -2.77332, 0, 0, 1, -0.0127648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124079, 0, 1, 0, -2.68871, 0, 0, 1, -0.0343168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0935933, 0, 1, 0, -2.64897, 0, 0, 1, -0.0621693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15272, 0, 1, 0, -2.73321, 0, 0, 1, 0.0500243, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124824, 0, 1, 0, -2.66005, 0, 0, 1, 0.0224729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10959, 0, 1, 0, -2.70145, 0, 0, 1, -0.0628854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.141095, 0, 1, 0, -2.85416, 0, 0, 1, 0.109352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169127, 0, 1, 0, -2.74771, 0, 0, 1, 0.139452, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164108, 0, 1, 0, -2.65056, 0, 0, 1, 0.117901, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.122846, 0, 1, 0, -2.59689, 0, 0, 1, 0.0459738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124789, 0, 1, 0, -2.57658, 0, 0, 1, 0.0608858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.148032, 0, 1, 0, -2.59823, 0, 0, 1, 0.118854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0953579, 0, 1, 0, -2.53968, 0, 0, 1, 0.0497886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171185, 0, 1, 0, -2.81324, 0, 0, 1, 0.113539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199175, 0, 1, 0, -2.7206, 0, 0, 1, 0.156245, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204379, 0, 1, 0, -2.61114, 0, 0, 1, 0.174082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0123631, 0, 1, 0, -2.95572, 0, 0, 1, -0.0396095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0474999, 0, 1, 0, -2.91778, 0, 0, 1, -0.125212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0635518, 0, 1, 0, -2.83042, 0, 0, 1, -0.173447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0214648, 0, 1, 0, -2.95185, 0, 0, 1, -0.0364016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.071398, 0, 1, 0, -2.89432, 0, 0, 1, -0.0877349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0938526, 0, 1, 0, -2.81171, 0, 0, 1, -0.104077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109759, 0, 1, 0, -2.77563, 0, 0, 1, -0.0599461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.86698, 0, 0, 1, 0.181676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.14286e-08, 0, 1, 0, -2.6773, 0, 0, 1, 0.212623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0560027, 0, 1, 0, -2.52795, 0, 0, 1, 0.209847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0699142, 0, 1, 0, -2.43588, 0, 0, 1, 0.219479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0247199, 0, 1, 0, -2.43368, 0, 0, 1, 0.236317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0936822, 0, 1, 0, -2.44834, 0, 0, 1, 0.19185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0419393, 0, 1, 0, -2.53705, 0, 0, 1, 0.220225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0505961, 0, 1, 0, -2.45579, 0, 0, 1, 0.221003, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0900259, 0, 1, 0, -2.40614, 0, 0, 1, 0.253192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0904225, 0, 1, 0, -2.46644, 0, 0, 1, 0.19175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00787216, 0, 1, 0, -2.43834, 0, 0, 1, 0.246229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.142023, 0, 1, 0, -2.76334, 0, 0, 1, 0.215236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133957, 0, 1, 0, -2.64732, 0, 0, 1, 0.227805, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0702686, 0, 1, 0, -2.76489, 0, 0, 1, 0.274045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0707908, 0, 1, 0, -2.67748, 0, 0, 1, 0.272933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0551166, 0, 1, 0, -2.59731, 0, 0, 1, 0.257134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.048069, 0, 1, 0, -2.68916, 0, 0, 1, 0.295669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0154572, 0, 1, 0, -2.57584, 0, 0, 1, 0.287801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0835814, 0, 1, 0, -2.7537, 0, 0, 1, 0.264207, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0586407, 0, 1, 0, -2.64088, 0, 0, 1, 0.261315, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0192504, 0, 1, 0, -2.54202, 0, 0, 1, 0.24362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.047358, 0, 1, 0, -2.72874, 0, 0, 1, 0.292189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0108004, 0, 1, 0, -2.62185, 0, 0, 1, 0.288941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.142201, 0, 1, 0, -2.75035, 0, 0, 1, 0.218277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128972, 0, 1, 0, -2.63597, 0, 0, 1, 0.224729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101476, 0, 1, 0, -2.60133, 0, 0, 1, 0.242757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147896, 0, 1, 0, -2.66279, 0, 0, 1, 0.158715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-07, 0, 1, 0, -2.60083, 0, 0, 1, 0.172943, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60714e-07, 0, 1, 0, -2.522, 0, 0, 1, 0.171343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.006038, 0, 1, 0, -2.44232, 0, 0, 1, 0.181869, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.039955, 0, 1, 0, -2.46819, 0, 0, 1, 0.174824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0517514, 0, 1, 0, -2.44896, 0, 0, 1, 0.184849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00220023, 0, 1, 0, -2.91291, 0, 0, 1, -0.0425797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0237028, 0, 1, 0, -2.87839, 0, 0, 1, -0.0834475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0260948, 0, 1, 0, -2.78906, 0, 0, 1, -0.125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0694275, 0, 1, 0, -2.8836, 0, 0, 1, -0.0718781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0967815, 0, 1, 0, -2.82523, 0, 0, 1, -0.0871099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0997872, 0, 1, 0, -2.76061, 0, 0, 1, -0.0833334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0758002, 0, 1, 0, -2.83463, 0, 0, 1, -0.110692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0730381, 0, 1, 0, -2.76449, 0, 0, 1, -0.113013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0183494, 0, 1, 0, -2.89286, 0, 0, 1, -0.0778401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0193995, 0, 1, 0, -2.833, 0, 0, 1, -0.122101, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.010467, 0, 1, 0, -2.78761, 0, 0, 1, -0.131774, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0149068, 0, 1, 0, -2.79594, 0, 0, 1, -0.143203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0374724, 0, 1, 0, -2.7538, 0, 0, 1, -0.141289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0443772, 0, 1, 0, -2.80275, 0, 0, 1, -0.120486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0260438, 0, 1, 0, -2.74803, 0, 0, 1, -0.114995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126, 0, 1, 0, -2.86844, 0, 0, 1, -0.00723434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150036, 0, 1, 0, -2.76671, 0, 0, 1, -0.00355961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132742, 0, 1, 0, -2.6712, 0, 0, 1, -0.0140496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0914603, 0, 1, 0, -2.61561, 0, 0, 1, -0.0394571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117996, 0, 1, 0, -2.69521, 0, 0, 1, -0.0511112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155899, 0, 1, 0, -2.81026, 0, 0, 1, 0.0562999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162777, 0, 1, 0, -2.70183, 0, 0, 1, 0.0675901, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134039, 0, 1, 0, -2.61384, 0, 0, 1, 0.0437032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0902121, 0, 1, 0, -2.58108, 0, 0, 1, -0.000431005, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147856, 0, 1, 0, -2.59825, 0, 0, 1, 0.0667792, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172897, 0, 1, 0, -2.75192, 0, 0, 1, 0.135584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15734, 0, 1, 0, -2.62638, 0, 0, 1, 0.128212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0974947, 0, 1, 0, -2.54933, 0, 0, 1, 0.0634357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199771, 0, 1, 0, -2.71387, 0, 0, 1, 0.13285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205018, 0, 1, 0, -2.60433, 0, 0, 1, 0.133762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126591, 0, 1, 0, -2.86366, 0, 0, 1, -0.0082198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138544, 0, 1, 0, -2.77332, 0, 0, 1, -0.0127648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124079, 0, 1, 0, -2.68871, 0, 0, 1, -0.0343168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0935933, 0, 1, 0, -2.64897, 0, 0, 1, -0.0621693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15272, 0, 1, 0, -2.73321, 0, 0, 1, 0.0500243, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124824, 0, 1, 0, -2.66005, 0, 0, 1, 0.0224729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10959, 0, 1, 0, -2.70145, 0, 0, 1, -0.0628854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.141095, 0, 1, 0, -2.85416, 0, 0, 1, 0.109352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169127, 0, 1, 0, -2.74771, 0, 0, 1, 0.139452, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164108, 0, 1, 0, -2.65056, 0, 0, 1, 0.117901, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.122846, 0, 1, 0, -2.59689, 0, 0, 1, 0.0459738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124789, 0, 1, 0, -2.57658, 0, 0, 1, 0.0608858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.148032, 0, 1, 0, -2.59823, 0, 0, 1, 0.118854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0953579, 0, 1, 0, -2.53968, 0, 0, 1, 0.0497886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171185, 0, 1, 0, -2.81324, 0, 0, 1, 0.113539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199175, 0, 1, 0, -2.7206, 0, 0, 1, 0.156245, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204379, 0, 1, 0, -2.61114, 0, 0, 1, 0.174082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0123631, 0, 1, 0, -2.95572, 0, 0, 1, -0.0396095, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0474999, 0, 1, 0, -2.91778, 0, 0, 1, -0.125212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0635518, 0, 1, 0, -2.83042, 0, 0, 1, -0.173447, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0214648, 0, 1, 0, -2.95185, 0, 0, 1, -0.0364016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.071398, 0, 1, 0, -2.89432, 0, 0, 1, -0.0877349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0938526, 0, 1, 0, -2.81171, 0, 0, 1, -0.104077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109759, 0, 1, 0, -2.77563, 0, 0, 1, -0.0599461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.71414e-07, 0, 1, 0, -2.05155, 0, 0, 1, 0.0603178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, 0.01, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, -0.442654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, -0.442654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, -0.142857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200107, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.577985, 0, 1, 0, -0.35413, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.914393, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0278104, 0, 1, 0, -2.05155, 0, 0, 1, 0.0603177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0278104, 0, 1, 0, -2.05155, 0, 0, 1, 0.0603177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.027811, 0, 1, 0, -2.05155, 0, 0, 1, 0.0603178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0817825, 0, 1, 0, -2.02178, 0, 0, 1, 0.147778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135754, 0, 1, 0, -1.99201, 0, 0, 1, 0.235238, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189725, 0, 1, 0, -1.96224, 0, 0, 1, 0.322698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.27247, 0, 1, 0, -1.99659, 0, 0, 1, 0.375065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.355215, 0, 1, 0, -2.03093, 0, 0, 1, 0.427433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.43796, 0, 1, 0, -2.06528, 0, 0, 1, 0.479801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.509785, 0, 1, 0, -2.13157, 0, 0, 1, 0.486904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.581611, 0, 1, 0, -2.19786, 0, 0, 1, 0.494006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.653436, 0, 1, 0, -2.26415, 0, 0, 1, 0.501109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.77393, 0, 1, 0, -2.28851, 0, 0, 1, 0.502007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.894424, 0, 1, 0, -2.31286, 0, 0, 1, 0.502906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.01492, 0, 1, 0, -2.33721, 0, 0, 1, 0.503805, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.1332, 0, 1, 0, -2.33857, 0, 0, 1, 0.476602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.25148, 0, 1, 0, -2.33993, 0, 0, 1, 0.449399, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.36977, 0, 1, 0, -2.34129, 0, 0, 1, 0.422197, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.48857, 0, 1, 0, -2.34659, 0, 0, 1, 0.393705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60737, 0, 1, 0, -2.35188, 0, 0, 1, 0.365212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.72618, 0, 1, 0, -2.35717, 0, 0, 1, 0.33672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.84498, 0, 1, 0, -2.36247, 0, 0, 1, 0.308228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.96378, 0, 1, 0, -2.36776, 0, 0, 1, 0.279736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.685598, 0, 1, 0, -2.21457, 0, 0, 1, 0.528029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.776455, 0, 1, 0, -2.18999, 0, 0, 1, 0.54437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.867313, 0, 1, 0, -2.1654, 0, 0, 1, 0.560711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.95817, 0, 1, 0, -2.14082, 0, 0, 1, 0.577052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.04868, 0, 1, 0, -2.11507, 0, 0, 1, 0.577013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.13919, 0, 1, 0, -2.08932, 0, 0, 1, 0.576975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.2297, 0, 1, 0, -2.06357, 0, 0, 1, 0.576936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.32021, 0, 1, 0, -2.03782, 0, 0, 1, 0.576897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.41072, 0, 1, 0, -2.01207, 0, 0, 1, 0.576859, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.556855, 0, 1, 0, -2.11646, 0, 0, 1, 0.514205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.623099, 0, 1, 0, -2.06443, 0, 0, 1, 0.544743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.689342, 0, 1, 0, -2.0124, 0, 0, 1, 0.575282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.755585, 0, 1, 0, -1.96038, 0, 0, 1, 0.60582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.821827, 0, 1, 0, -1.90835, 0, 0, 1, 0.636359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.888071, 0, 1, 0, -1.85632, 0, 0, 1, 0.666897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.427986, 0, 1, 0, -2.00784, 0, 0, 1, 0.490371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46352, 0, 1, 0, -1.95527, 0, 0, 1, 0.514926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.499055, 0, 1, 0, -1.90269, 0, 0, 1, 0.539481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.534589, 0, 1, 0, -1.85012, 0, 0, 1, 0.564036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.570124, 0, 1, 0, -1.79754, 0, 0, 1, 0.588591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.605658, 0, 1, 0, -1.74496, 0, 0, 1, 0.613146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262935, 0, 1, 0, -1.94346, 0, 0, 1, 0.393188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.345758, 0, 1, 0, -1.86321, 0, 0, 1, 0.448496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.428582, 0, 1, 0, -1.78296, 0, 0, 1, 0.503805, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115591, 0, 1, 0, -1.94182, 0, 0, 1, 0.23213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183702, 0, 1, 0, -1.86489, 0, 0, 1, 0.309365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251812, 0, 1, 0, -1.78796, 0, 0, 1, 0.3866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0278104, 0, 1, 0, -2.05155, 0, 0, 1, 0.0603177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.081782, 0, 1, 0, -2.02178, 0, 0, 1, 0.147778, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135754, 0, 1, 0, -1.99201, 0, 0, 1, 0.235238, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189725, 0, 1, 0, -1.96224, 0, 0, 1, 0.322698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.27247, 0, 1, 0, -1.99659, 0, 0, 1, 0.375066, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.355215, 0, 1, 0, -2.03093, 0, 0, 1, 0.427433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.43796, 0, 1, 0, -2.06528, 0, 0, 1, 0.479801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.509786, 0, 1, 0, -2.13157, 0, 0, 1, 0.486904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.581611, 0, 1, 0, -2.19786, 0, 0, 1, 0.494006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.653436, 0, 1, 0, -2.26415, 0, 0, 1, 0.501108, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.77393, 0, 1, 0, -2.28851, 0, 0, 1, 0.502007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.894423, 0, 1, 0, -2.31286, 0, 0, 1, 0.502905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.01492, 0, 1, 0, -2.33721, 0, 0, 1, 0.503804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.1332, 0, 1, 0, -2.33857, 0, 0, 1, 0.476601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.25148, 0, 1, 0, -2.33993, 0, 0, 1, 0.449398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.36977, 0, 1, 0, -2.34129, 0, 0, 1, 0.422196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48857, 0, 1, 0, -2.34659, 0, 0, 1, 0.393704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.60737, 0, 1, 0, -2.35188, 0, 0, 1, 0.365212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.72618, 0, 1, 0, -2.35717, 0, 0, 1, 0.33672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.84498, 0, 1, 0, -2.36247, 0, 0, 1, 0.308229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.96378, 0, 1, 0, -2.36776, 0, 0, 1, 0.279737, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.685598, 0, 1, 0, -2.21457, 0, 0, 1, 0.528029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.776456, 0, 1, 0, -2.18999, 0, 0, 1, 0.54437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.867314, 0, 1, 0, -2.1654, 0, 0, 1, 0.560711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.958171, 0, 1, 0, -2.14082, 0, 0, 1, 0.577052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.04868, 0, 1, 0, -2.11507, 0, 0, 1, 0.577013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.13919, 0, 1, 0, -2.08932, 0, 0, 1, 0.576975, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.2297, 0, 1, 0, -2.06357, 0, 0, 1, 0.576936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.32021, 0, 1, 0, -2.03782, 0, 0, 1, 0.576898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.41072, 0, 1, 0, -2.01206, 0, 0, 1, 0.576859, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.556826, 0, 1, 0, -2.11648, 0, 0, 1, 0.514236, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.623056, 0, 1, 0, -2.06445, 0, 0, 1, 0.544794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.689286, 0, 1, 0, -2.01242, 0, 0, 1, 0.575353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.755516, 0, 1, 0, -1.96039, 0, 0, 1, 0.605911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.821746, 0, 1, 0, -1.90835, 0, 0, 1, 0.63647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.887977, 0, 1, 0, -1.85632, 0, 0, 1, 0.667029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427938, 0, 1, 0, -2.00788, 0, 0, 1, 0.490419, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.46346, 0, 1, 0, -1.95531, 0, 0, 1, 0.514992, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.498982, 0, 1, 0, -1.90273, 0, 0, 1, 0.539565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.534504, 0, 1, 0, -1.85016, 0, 0, 1, 0.564138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.570026, 0, 1, 0, -1.79758, 0, 0, 1, 0.58871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.605548, 0, 1, 0, -1.74501, 0, 0, 1, 0.613283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.262935, 0, 1, 0, -1.94346, 0, 0, 1, 0.393187, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.345758, 0, 1, 0, -1.86321, 0, 0, 1, 0.448496, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.428581, 0, 1, 0, -1.78296, 0, 0, 1, 0.503805, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115591, 0, 1, 0, -1.94182, 0, 0, 1, 0.23213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183702, 0, 1, 0, -1.86489, 0, 0, 1, 0.309365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251812, 0, 1, 0, -1.78796, 0, 0, 1, 0.3866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151823, 0, 1, 0, -1.68377, 0, 0, 1, 0.179777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175037, 0, 1, 0, -1.28931, 0, 0, 1, 0.0241038, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151826, 0, 1, 0, -1.68377, 0, 0, 1, 0.179777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17503, 0, 1, 0, -1.28931, 0, 0, 1, 0.0241027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211694, 0, 1, 0, -0.767525, 0, 0, 1, 0.0688019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211694, 0, 1, 0, -0.767525, 0, 0, 1, 0.0688012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0378465, 0, 1, 0, -2.52686, 0, 0, 1, 0.0220761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0694338, 0, 1, 0, -2.4604, 0, 0, 1, -0.0185579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0799275, 0, 1, 0, -2.42985, 0, 0, 1, -0.0449594, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0378465, 0, 1, 0, -2.52686, 0, 0, 1, 0.0220761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0694338, 0, 1, 0, -2.4604, 0, 0, 1, -0.0185579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0799275, 0, 1, 0, -2.42985, 0, 0, 1, -0.0449594, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0378457, 0, 1, 0, -2.52686, 0, 0, 1, 0.022076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0694331, 0, 1, 0, -2.4604, 0, 0, 1, -0.0185581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.080122, 0, 1, 0, -2.43048, 0, 0, 1, -0.045167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0378457, 0, 1, 0, -2.52686, 0, 0, 1, 0.022076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0694331, 0, 1, 0, -2.4604, 0, 0, 1, -0.0185581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.080122, 0, 1, 0, -2.43048, 0, 0, 1, -0.045167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.96429e-07, 0, 1, 0, -2.49619, 0, 0, 1, -0.00333491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.96429e-07, 0, 1, 0, -2.49619, 0, 0, 1, -0.00333491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0582282, 0, 1, 0, -2.45805, 0, 0, 1, 0.159039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104582, 0, 1, 0, -2.34814, 0, 0, 1, 0.17149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13638, 0, 1, 0, -2.23683, 0, 0, 1, 0.131596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150471, 0, 1, 0, -2.34047, 0, 0, 1, 0.159077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0582281, 0, 1, 0, -2.45805, 0, 0, 1, 0.159039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104582, 0, 1, 0, -2.34814, 0, 0, 1, 0.17149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13638, 0, 1, 0, -2.23683, 0, 0, 1, 0.131596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150471, 0, 1, 0, -2.34047, 0, 0, 1, 0.159077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0582282, 0, 1, 0, -2.45805, 0, 0, 1, 0.159039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104582, 0, 1, 0, -2.34814, 0, 0, 1, 0.17149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13638, 0, 1, 0, -2.23683, 0, 0, 1, 0.131596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150471, 0, 1, 0, -2.34047, 0, 0, 1, 0.159077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0582281, 0, 1, 0, -2.45805, 0, 0, 1, 0.159039, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104582, 0, 1, 0, -2.34814, 0, 0, 1, 0.17149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13638, 0, 1, 0, -2.23683, 0, 0, 1, 0.131596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150471, 0, 1, 0, -2.34047, 0, 0, 1, 0.159077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206385, 0, 1, 0, -0.251324, 0, 0, 1, 0.145957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206495, 0, 1, 0, -0.257941, 0, 0, 1, 0.155047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206495, 0, 1, 0, -0.246476, 0, 0, 1, 0.164047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187012, 0, 1, 0, -1.43893, 0, 0, 1, 0.186164, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186595, 0, 1, 0, -1.43778, 0, 0, 1, -0.0927281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206385, 0, 1, 0, -0.251324, 0, 0, 1, 0.145957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206495, 0, 1, 0, -0.257941, 0, 0, 1, 0.155047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206495, 0, 1, 0, -0.246477, 0, 0, 1, 0.164047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187012, 0, 1, 0, -1.43893, 0, 0, 1, 0.186164, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186595, 0, 1, 0, -1.43778, 0, 0, 1, -0.0927281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212927, 0, 1, 0, -0.254603, 0, 0, 1, 0.149785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240469, 0, 1, 0, -0.240009, 0, 0, 1, 0.142684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216249, 0, 1, 0, -0.246542, 0, 0, 1, 0.14743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.23925, 0, 1, 0, -0.213641, 0, 0, 1, 0.150529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199863, 0, 1, 0, -0.254988, 0, 0, 1, 0.151226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172399, 0, 1, 0, -0.24048, 0, 0, 1, 0.143063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199003, 0, 1, 0, -0.249081, 0, 0, 1, 0.149298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175372, 0, 1, 0, -0.214383, 0, 0, 1, 0.150676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196562, 0, 1, 0, -1.43695, 0, 0, 1, -0.0966522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221644, 0, 1, 0, -1.42673, 0, 0, 1, -0.0871848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179272, 0, 1, 0, -1.43509, 0, 0, 1, -0.0991379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154947, 0, 1, 0, -1.41975, 0, 0, 1, -0.0959604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194944, 0, 1, 0, -1.43957, 0, 0, 1, 0.187734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220678, 0, 1, 0, -1.42863, 0, 0, 1, 0.178573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17984, 0, 1, 0, -1.43731, 0, 0, 1, 0.190332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154341, 0, 1, 0, -1.4198, 0, 0, 1, 0.188312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212927, 0, 1, 0, -0.254603, 0, 0, 1, 0.149785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240704, 0, 1, 0, -0.240678, 0, 0, 1, 0.141999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216249, 0, 1, 0, -0.246542, 0, 0, 1, 0.14743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238895, 0, 1, 0, -0.213481, 0, 0, 1, 0.150954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199863, 0, 1, 0, -0.254988, 0, 0, 1, 0.151226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172398, 0, 1, 0, -0.240494, 0, 0, 1, 0.143046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199003, 0, 1, 0, -0.249081, 0, 0, 1, 0.149298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174745, 0, 1, 0, -0.214967, 0, 0, 1, 0.15131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196562, 0, 1, 0, -1.43695, 0, 0, 1, -0.0966521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221644, 0, 1, 0, -1.42673, 0, 0, 1, -0.0871847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179272, 0, 1, 0, -1.43509, 0, 0, 1, -0.0991379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154947, 0, 1, 0, -1.41975, 0, 0, 1, -0.0959604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194944, 0, 1, 0, -1.43957, 0, 0, 1, 0.187734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220678, 0, 1, 0, -1.42863, 0, 0, 1, 0.178573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17984, 0, 1, 0, -1.43731, 0, 0, 1, 0.190332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156019, 0, 1, 0, -1.42165, 0, 0, 1, 0.189016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206385, 0, 1, 0, -0.251324, 0, 0, 1, 0.145957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206495, 0, 1, 0, -0.257941, 0, 0, 1, 0.155047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206495, 0, 1, 0, -0.246476, 0, 0, 1, 0.164047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187012, 0, 1, 0, -1.43893, 0, 0, 1, 0.186164, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186595, 0, 1, 0, -1.43778, 0, 0, 1, -0.0927281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206385, 0, 1, 0, -0.251324, 0, 0, 1, 0.145957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206495, 0, 1, 0, -0.257941, 0, 0, 1, 0.155047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206495, 0, 1, 0, -0.246477, 0, 0, 1, 0.164047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187012, 0, 1, 0, -1.43893, 0, 0, 1, 0.186164, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186595, 0, 1, 0, -1.43778, 0, 0, 1, -0.0927281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212927, 0, 1, 0, -0.254603, 0, 0, 1, 0.149785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240469, 0, 1, 0, -0.240009, 0, 0, 1, 0.142684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216249, 0, 1, 0, -0.246542, 0, 0, 1, 0.14743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.23925, 0, 1, 0, -0.213641, 0, 0, 1, 0.150529, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199863, 0, 1, 0, -0.254988, 0, 0, 1, 0.151226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172399, 0, 1, 0, -0.24048, 0, 0, 1, 0.143063, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199003, 0, 1, 0, -0.249081, 0, 0, 1, 0.149298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175372, 0, 1, 0, -0.214383, 0, 0, 1, 0.150676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196562, 0, 1, 0, -1.43695, 0, 0, 1, -0.0966522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221644, 0, 1, 0, -1.42673, 0, 0, 1, -0.0871848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179272, 0, 1, 0, -1.43509, 0, 0, 1, -0.0991379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154947, 0, 1, 0, -1.41975, 0, 0, 1, -0.0959604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194944, 0, 1, 0, -1.43957, 0, 0, 1, 0.187734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220678, 0, 1, 0, -1.42863, 0, 0, 1, 0.178573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17984, 0, 1, 0, -1.43731, 0, 0, 1, 0.190332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154341, 0, 1, 0, -1.4198, 0, 0, 1, 0.188312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212927, 0, 1, 0, -0.254603, 0, 0, 1, 0.149785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240704, 0, 1, 0, -0.240678, 0, 0, 1, 0.141999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216249, 0, 1, 0, -0.246542, 0, 0, 1, 0.14743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238895, 0, 1, 0, -0.213481, 0, 0, 1, 0.150954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199863, 0, 1, 0, -0.254988, 0, 0, 1, 0.151226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172398, 0, 1, 0, -0.240494, 0, 0, 1, 0.143046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199003, 0, 1, 0, -0.249081, 0, 0, 1, 0.149298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174745, 0, 1, 0, -0.214967, 0, 0, 1, 0.15131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196562, 0, 1, 0, -1.43695, 0, 0, 1, -0.0966521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221644, 0, 1, 0, -1.42673, 0, 0, 1, -0.0871847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179272, 0, 1, 0, -1.43509, 0, 0, 1, -0.0991379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154947, 0, 1, 0, -1.41975, 0, 0, 1, -0.0959604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194944, 0, 1, 0, -1.43957, 0, 0, 1, 0.187734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220678, 0, 1, 0, -1.42863, 0, 0, 1, 0.178573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17984, 0, 1, 0, -1.43731, 0, 0, 1, 0.190332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156019, 0, 1, 0, -1.42165, 0, 0, 1, 0.189016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.17843, 0, 0, 1, -0.152966, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.03676, 0, 0, 1, -0.151078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.17843, 0, 0, 1, -0.152966, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.03676, 0, 0, 1, -0.151078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.680856, 0, 1, 0, -2.1058, 0, 0, 1, 0.0940391, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.680856, 0, 1, 0, -2.1058, 0, 0, 1, 0.0940391, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.672765, 0, 1, 0, -2.1075, 0, 0, 1, 0.084946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.681287, 0, 1, 0, -2.09877, 0, 0, 1, 0.0650561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.672939, 0, 1, 0, -2.10754, 0, 0, 1, 0.102185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.680334, 0, 1, 0, -2.10076, 0, 0, 1, 0.120934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.672765, 0, 1, 0, -2.1075, 0, 0, 1, 0.084946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.681287, 0, 1, 0, -2.09877, 0, 0, 1, 0.0650561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.672939, 0, 1, 0, -2.10754, 0, 0, 1, 0.102185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.680334, 0, 1, 0, -2.10076, 0, 0, 1, 0.120934, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.680878, 0, 1, 0, -2.10581, 0, 0, 1, 0.0940572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.680878, 0, 1, 0, -2.10581, 0, 0, 1, 0.0940572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.673242, 0, 1, 0, -2.10761, 0, 0, 1, 0.102454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.681651, 0, 1, 0, -2.09971, 0, 0, 1, 0.121033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.673242, 0, 1, 0, -2.10761, 0, 0, 1, 0.102454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.681651, 0, 1, 0, -2.09971, 0, 0, 1, 0.121033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.672483, 0, 1, 0, -2.10744, 0, 0, 1, 0.0852314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.679314, 0, 1, 0, -2.10052, 0, 0, 1, 0.0660211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.672483, 0, 1, 0, -2.10744, 0, 0, 1, 0.0852314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.679314, 0, 1, 0, -2.10052, 0, 0, 1, 0.0660211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258214, 0, 1, 0, -2.35417, 0, 0, 1, 0.156337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.314533, 0, 1, 0, -2.31103, 0, 0, 1, 0.162263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.370852, 0, 1, 0, -2.2679, 0, 0, 1, 0.168189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.42717, 0, 1, 0, -2.22476, 0, 0, 1, 0.174115, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258214, 0, 1, 0, -2.35417, 0, 0, 1, 0.156337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.314533, 0, 1, 0, -2.31104, 0, 0, 1, 0.162263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.370852, 0, 1, 0, -2.2679, 0, 0, 1, 0.16819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427171, 0, 1, 0, -2.22476, 0, 0, 1, 0.174116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258214, 0, 1, 0, -2.35417, 0, 0, 1, 0.156337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.314533, 0, 1, 0, -2.31103, 0, 0, 1, 0.162263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.370852, 0, 1, 0, -2.2679, 0, 0, 1, 0.168189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.42717, 0, 1, 0, -2.22476, 0, 0, 1, 0.174115, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258214, 0, 1, 0, -2.35417, 0, 0, 1, 0.156337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.314533, 0, 1, 0, -2.31104, 0, 0, 1, 0.162263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.370852, 0, 1, 0, -2.2679, 0, 0, 1, 0.16819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427171, 0, 1, 0, -2.22476, 0, 0, 1, 0.174116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.92857e-07, 0, 1, 0, -2.63494, 0, 0, 1, -0.0858342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0248172, 0, 1, 0, -2.60031, 0, 0, 1, -0.0576122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0248177, 0, 1, 0, -2.60031, 0, 0, 1, -0.0576123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145593, 0, 1, 0, -2.8851, 0, 0, 1, 0.150642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156262, 0, 1, 0, -2.8929, 0, 0, 1, 0.15385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164271, 0, 1, 0, -2.87221, 0, 0, 1, 0.16235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154078, 0, 1, 0, -2.88559, 0, 0, 1, 0.140993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178958, 0, 1, 0, -2.84044, 0, 0, 1, 0.112522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145079, 0, 1, 0, -2.88796, 0, 0, 1, 0.162013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139001, 0, 1, 0, -2.85742, 0, 0, 1, 0.213535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145593, 0, 1, 0, -2.8851, 0, 0, 1, 0.150642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156262, 0, 1, 0, -2.8929, 0, 0, 1, 0.15385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16427, 0, 1, 0, -2.87221, 0, 0, 1, 0.16235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154077, 0, 1, 0, -2.88559, 0, 0, 1, 0.140993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178958, 0, 1, 0, -2.84044, 0, 0, 1, 0.112522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145079, 0, 1, 0, -2.88796, 0, 0, 1, 0.162014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139, 0, 1, 0, -2.85742, 0, 0, 1, 0.213535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145593, 0, 1, 0, -2.8851, 0, 0, 1, 0.150642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156262, 0, 1, 0, -2.8929, 0, 0, 1, 0.15385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164271, 0, 1, 0, -2.87221, 0, 0, 1, 0.16235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154078, 0, 1, 0, -2.88559, 0, 0, 1, 0.140993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178958, 0, 1, 0, -2.84044, 0, 0, 1, 0.112522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145079, 0, 1, 0, -2.88796, 0, 0, 1, 0.162013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139001, 0, 1, 0, -2.85742, 0, 0, 1, 0.213535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145593, 0, 1, 0, -2.8851, 0, 0, 1, 0.150642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156262, 0, 1, 0, -2.8929, 0, 0, 1, 0.15385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16427, 0, 1, 0, -2.87221, 0, 0, 1, 0.16235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154077, 0, 1, 0, -2.88559, 0, 0, 1, 0.140993, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178958, 0, 1, 0, -2.84044, 0, 0, 1, 0.112522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145079, 0, 1, 0, -2.88796, 0, 0, 1, 0.162014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139, 0, 1, 0, -2.85742, 0, 0, 1, 0.213535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.86228, 0, 0, 1, 0.186333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.72626, 0, 0, 1, 0.249014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.85562, 0, 0, 1, -0.15377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -1.75116, 0, 0, 1, -0.171528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.60714e-07, 0, 1, 0, -1.6466, 0, 0, 1, -0.188758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127268, 0, 1, 0, -1.87308, 0, 0, 1, -0.123173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179583, 0, 1, 0, -1.75601, 0, 0, 1, -0.130459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207011, 0, 1, 0, -1.91095, 0, 0, 1, 9.73216e-05, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211546, 0, 1, 0, -1.87295, 0, 0, 1, 0.0385061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280587, 0, 1, 0, -1.7271, 0, 0, 1, 0.0396018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156381, 0, 1, 0, -1.86558, 0, 0, 1, 0.17906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19979, 0, 1, 0, -1.72766, 0, 0, 1, 0.22261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127268, 0, 1, 0, -1.87308, 0, 0, 1, -0.123173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179583, 0, 1, 0, -1.75601, 0, 0, 1, -0.130459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207011, 0, 1, 0, -1.91095, 0, 0, 1, 9.69831e-05, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211546, 0, 1, 0, -1.87295, 0, 0, 1, 0.0385062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280588, 0, 1, 0, -1.7271, 0, 0, 1, 0.0396018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15638, 0, 1, 0, -1.86558, 0, 0, 1, 0.17906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19979, 0, 1, 0, -1.72766, 0, 0, 1, 0.222611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.80443, 0, 0, 1, 0.258791, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60714e-07, 0, 1, 0, -1.81447, 0, 0, 1, 0.278821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.67857e-07, 0, 1, 0, -1.79455, 0, 0, 1, 0.302407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.018751, 0, 1, 0, -1.80708, 0, 0, 1, 0.264277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0899491, 0, 1, 0, -1.69549, 0, 0, 1, 0.355675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.018751, 0, 1, 0, -1.80708, 0, 0, 1, 0.264277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0899496, 0, 1, 0, -1.69549, 0, 0, 1, 0.355675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.86228, 0, 0, 1, 0.186333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.72626, 0, 0, 1, 0.249014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.85562, 0, 0, 1, -0.15377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -1.75116, 0, 0, 1, -0.171528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.60714e-07, 0, 1, 0, -1.6466, 0, 0, 1, -0.188758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127268, 0, 1, 0, -1.87308, 0, 0, 1, -0.123173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179583, 0, 1, 0, -1.75601, 0, 0, 1, -0.130459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207011, 0, 1, 0, -1.91095, 0, 0, 1, 9.73216e-05, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211546, 0, 1, 0, -1.87295, 0, 0, 1, 0.0385061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280587, 0, 1, 0, -1.7271, 0, 0, 1, 0.0396018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156381, 0, 1, 0, -1.86558, 0, 0, 1, 0.17906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19979, 0, 1, 0, -1.72766, 0, 0, 1, 0.22261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127268, 0, 1, 0, -1.87308, 0, 0, 1, -0.123173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179583, 0, 1, 0, -1.75601, 0, 0, 1, -0.130459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207011, 0, 1, 0, -1.91095, 0, 0, 1, 9.69831e-05, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211546, 0, 1, 0, -1.87295, 0, 0, 1, 0.0385062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280588, 0, 1, 0, -1.7271, 0, 0, 1, 0.0396018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15638, 0, 1, 0, -1.86558, 0, 0, 1, 0.17906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19979, 0, 1, 0, -1.72766, 0, 0, 1, 0.222611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.80443, 0, 0, 1, 0.258791, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60714e-07, 0, 1, 0, -1.81447, 0, 0, 1, 0.278821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.67857e-07, 0, 1, 0, -1.79455, 0, 0, 1, 0.302407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.018751, 0, 1, 0, -1.80708, 0, 0, 1, 0.264277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0899491, 0, 1, 0, -1.69549, 0, 0, 1, 0.355675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.018751, 0, 1, 0, -1.80708, 0, 0, 1, 0.264277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0899496, 0, 1, 0, -1.69549, 0, 0, 1, 0.355675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153184, 0, 1, 0, -1.98651, 0, 0, 1, -0.00715411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156573, 0, 1, 0, -1.99012, 0, 0, 1, -0.00690752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170307, 0, 1, 0, -1.97463, 0, 0, 1, -0.00690757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153184, 0, 1, 0, -1.98651, 0, 0, 1, -0.00715391, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156574, 0, 1, 0, -1.99012, 0, 0, 1, -0.00690704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170308, 0, 1, 0, -1.97463, 0, 0, 1, -0.00690696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153184, 0, 1, 0, -1.98651, 0, 0, 1, -0.00715411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156573, 0, 1, 0, -1.99012, 0, 0, 1, -0.00690752, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170307, 0, 1, 0, -1.97463, 0, 0, 1, -0.00690757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153184, 0, 1, 0, -1.98651, 0, 0, 1, -0.00715391, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156574, 0, 1, 0, -1.99012, 0, 0, 1, -0.00690704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170308, 0, 1, 0, -1.97463, 0, 0, 1, -0.00690696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155859, 0, 1, 0, -1.98912, 0, 0, 1, -0.0149994, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154516, 0, 1, 0, -1.98954, 0, 0, 1, -0.0398953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157583, 0, 1, 0, -1.98021, 0, 0, 1, -0.0216526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169897, 0, 1, 0, -1.94714, 0, 0, 1, -0.0454606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154283, 0, 1, 0, -1.98922, 0, 0, 1, 0.00120309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152077, 0, 1, 0, -1.98715, 0, 0, 1, 0.0278407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159975, 0, 1, 0, -1.98003, 0, 0, 1, 0.00685193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181202, 0, 1, 0, -1.95282, 0, 0, 1, 0.0328516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155859, 0, 1, 0, -1.98912, 0, 0, 1, -0.0149991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151349, 0, 1, 0, -1.98869, 0, 0, 1, -0.0411674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157583, 0, 1, 0, -1.98021, 0, 0, 1, -0.0216525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16409, 0, 1, 0, -1.94368, 0, 0, 1, -0.0429385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154283, 0, 1, 0, -1.98922, 0, 0, 1, 0.00120341, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150187, 0, 1, 0, -1.98869, 0, 0, 1, 0.0284786, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159975, 0, 1, 0, -1.98003, 0, 0, 1, 0.00685205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18475, 0, 1, 0, -1.95103, 0, 0, 1, 0.028894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155859, 0, 1, 0, -1.98912, 0, 0, 1, -0.0149994, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154516, 0, 1, 0, -1.98954, 0, 0, 1, -0.0398953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157583, 0, 1, 0, -1.98021, 0, 0, 1, -0.0216526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169897, 0, 1, 0, -1.94714, 0, 0, 1, -0.0454606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154283, 0, 1, 0, -1.98922, 0, 0, 1, 0.00120309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152077, 0, 1, 0, -1.98715, 0, 0, 1, 0.0278407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159975, 0, 1, 0, -1.98003, 0, 0, 1, 0.00685193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.181202, 0, 1, 0, -1.95282, 0, 0, 1, 0.0328516, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155859, 0, 1, 0, -1.98912, 0, 0, 1, -0.0149991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151349, 0, 1, 0, -1.98869, 0, 0, 1, -0.0411674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157583, 0, 1, 0, -1.98021, 0, 0, 1, -0.0216525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16409, 0, 1, 0, -1.94368, 0, 0, 1, -0.0429385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.154283, 0, 1, 0, -1.98922, 0, 0, 1, 0.00120341, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150187, 0, 1, 0, -1.98869, 0, 0, 1, 0.0284786, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159975, 0, 1, 0, -1.98003, 0, 0, 1, 0.00685205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18475, 0, 1, 0, -1.95103, 0, 0, 1, 0.028894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.739974, 0, 1, 0, -2.00385, 0, 0, 1, 0.0503087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.724669, 0, 1, 0, -1.98471, 0, 0, 1, 0.0531289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.709232, 0, 1, 0, -1.96861, 0, 0, 1, 0.0613136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695881, 0, 1, 0, -1.95664, 0, 0, 1, 0.0740614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.686796, 0, 1, 0, -1.94932, 0, 0, 1, 0.0901247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.683573, 0, 1, 0, -1.94687, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.686796, 0, 1, 0, -1.94932, 0, 0, 1, 0.125963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695881, 0, 1, 0, -1.95664, 0, 0, 1, 0.142231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.709232, 0, 1, 0, -1.96861, 0, 0, 1, 0.155141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.724669, 0, 1, 0, -1.98471, 0, 0, 1, 0.163429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.739974, 0, 1, 0, -2.00385, 0, 0, 1, 0.166285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.752211, 0, 1, 0, -2.02276, 0, 0, 1, 0.163429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.761621, 0, 1, 0, -2.04099, 0, 0, 1, 0.155141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.767988, 0, 1, 0, -2.05626, 0, 0, 1, 0.142231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.771563, 0, 1, 0, -2.06643, 0, 0, 1, 0.125963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.772702, 0, 1, 0, -2.07001, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.771563, 0, 1, 0, -2.06643, 0, 0, 1, 0.0901247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.767988, 0, 1, 0, -2.05626, 0, 0, 1, 0.0740614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.761621, 0, 1, 0, -2.04099, 0, 0, 1, 0.0613136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.752211, 0, 1, 0, -2.02276, 0, 0, 1, 0.053129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.770912, 0, 1, 0, -1.97968, 0, 0, 1, 0.0295364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.751502, 0, 1, 0, -1.9543, 0, 0, 1, 0.0333733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.733215, 0, 1, 0, -1.93198, 0, 0, 1, 0.0445084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.718178, 0, 1, 0, -1.91465, 0, 0, 1, 0.0618517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.708279, 0, 1, 0, -1.90371, 0, 0, 1, 0.0837057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.704823, 0, 1, 0, -1.89997, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.708279, 0, 1, 0, -1.90371, 0, 0, 1, 0.132382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.718178, 0, 1, 0, -1.91465, 0, 0, 1, 0.15444, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.733215, 0, 1, 0, -1.93198, 0, 0, 1, 0.171946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.751502, 0, 1, 0, -1.9543, 0, 0, 1, 0.183185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.770912, 0, 1, 0, -1.97968, 0, 0, 1, 0.187058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.788128, 0, 1, 0, -2.00398, 0, 0, 1, 0.183185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.802881, 0, 1, 0, -2.02647, 0, 0, 1, 0.171946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814065, 0, 1, 0, -2.04471, 0, 0, 1, 0.15444, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.821001, 0, 1, 0, -2.0566, 0, 0, 1, 0.132382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.823347, 0, 1, 0, -2.06073, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.821001, 0, 1, 0, -2.0566, 0, 0, 1, 0.0837057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814065, 0, 1, 0, -2.04471, 0, 0, 1, 0.0618517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.802881, 0, 1, 0, -2.02647, 0, 0, 1, 0.0445084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.788128, 0, 1, 0, -2.00398, 0, 0, 1, 0.0333733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.80185, 0, 1, 0, -1.95551, 0, 0, 1, 0.00819906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.777344, 0, 1, 0, -1.92367, 0, 0, 1, 0.0130803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.754416, 0, 1, 0, -1.89557, 0, 0, 1, 0.0272461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.735666, 0, 1, 0, -1.87367, 0, 0, 1, 0.04931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.72337, 0, 1, 0, -1.85981, 0, 0, 1, 0.0771121, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.719086, 0, 1, 0, -1.85507, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.72337, 0, 1, 0, -1.85981, 0, 0, 1, 0.138976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.735666, 0, 1, 0, -1.87367, 0, 0, 1, 0.166982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.754416, 0, 1, 0, -1.89557, 0, 0, 1, 0.189208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.777344, 0, 1, 0, -1.92367, 0, 0, 1, 0.203478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.80185, 0, 1, 0, -1.95551, 0, 0, 1, 0.208395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.824092, 0, 1, 0, -1.98631, 0, 0, 1, 0.203478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.843337, 0, 1, 0, -2.0147, 0, 0, 1, 0.189208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.858055, 0, 1, 0, -2.03765, 0, 0, 1, 0.166982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.867246, 0, 1, 0, -2.05258, 0, 0, 1, 0.138976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.870366, 0, 1, 0, -2.05776, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.867246, 0, 1, 0, -2.05258, 0, 0, 1, 0.0771121, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.858055, 0, 1, 0, -2.03765, 0, 0, 1, 0.04931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.843337, 0, 1, 0, -2.0147, 0, 0, 1, 0.0272462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.824092, 0, 1, 0, -1.98631, 0, 0, 1, 0.0130803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.832788, 0, 1, 0, -1.93134, 0, 0, 1, -0.0157508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.804611, 0, 1, 0, -1.89479, 0, 0, 1, -0.00969741, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.778391, 0, 1, 0, -1.86242, 0, 0, 1, 0.00787028, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.757042, 0, 1, 0, -1.83713, 0, 0, 1, 0.0352326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.743083, 0, 1, 0, -1.82109, 0, 0, 1, 0.0697112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.738227, 0, 1, 0, -1.81559, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.743083, 0, 1, 0, -1.82109, 0, 0, 1, 0.146377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.757042, 0, 1, 0, -1.83713, 0, 0, 1, 0.18106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.778391, 0, 1, 0, -1.86242, 0, 0, 1, 0.208584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.804611, 0, 1, 0, -1.89479, 0, 0, 1, 0.226256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.832788, 0, 1, 0, -1.93134, 0, 0, 1, 0.232345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.858711, 0, 1, 0, -1.96683, 0, 0, 1, 0.226256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.881296, 0, 1, 0, -1.99945, 0, 0, 1, 0.208584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.898678, 0, 1, 0, -2.02574, 0, 0, 1, 0.18106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.909586, 0, 1, 0, -2.04282, 0, 0, 1, 0.146377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.913299, 0, 1, 0, -2.04873, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.909586, 0, 1, 0, -2.04282, 0, 0, 1, 0.0697111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.898678, 0, 1, 0, -2.02574, 0, 0, 1, 0.0352326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.881296, 0, 1, 0, -1.99945, 0, 0, 1, 0.0078703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.858711, 0, 1, 0, -1.96683, 0, 0, 1, -0.0096974, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.739974, 0, 1, 0, -2.00385, 0, 0, 1, 0.0503087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.724669, 0, 1, 0, -1.98471, 0, 0, 1, 0.0531289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.709232, 0, 1, 0, -1.96861, 0, 0, 1, 0.0613136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.695881, 0, 1, 0, -1.95664, 0, 0, 1, 0.0740614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.686796, 0, 1, 0, -1.94932, 0, 0, 1, 0.0901247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.683573, 0, 1, 0, -1.94687, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.686796, 0, 1, 0, -1.94932, 0, 0, 1, 0.125963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.695881, 0, 1, 0, -1.95664, 0, 0, 1, 0.142231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.709232, 0, 1, 0, -1.96861, 0, 0, 1, 0.155141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.724669, 0, 1, 0, -1.98471, 0, 0, 1, 0.163429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.739974, 0, 1, 0, -2.00385, 0, 0, 1, 0.166285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.752211, 0, 1, 0, -2.02276, 0, 0, 1, 0.163429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.761621, 0, 1, 0, -2.04099, 0, 0, 1, 0.155141, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.767988, 0, 1, 0, -2.05626, 0, 0, 1, 0.142231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.771563, 0, 1, 0, -2.06643, 0, 0, 1, 0.125963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.772702, 0, 1, 0, -2.07001, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.771563, 0, 1, 0, -2.06643, 0, 0, 1, 0.0901247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.767988, 0, 1, 0, -2.05626, 0, 0, 1, 0.0740614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.761621, 0, 1, 0, -2.04099, 0, 0, 1, 0.0613136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.752211, 0, 1, 0, -2.02276, 0, 0, 1, 0.053129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.770912, 0, 1, 0, -1.97968, 0, 0, 1, 0.0295364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.751502, 0, 1, 0, -1.9543, 0, 0, 1, 0.0333733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.733215, 0, 1, 0, -1.93198, 0, 0, 1, 0.0445084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.718178, 0, 1, 0, -1.91465, 0, 0, 1, 0.0618517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.708279, 0, 1, 0, -1.90371, 0, 0, 1, 0.0837057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.704823, 0, 1, 0, -1.89997, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.708279, 0, 1, 0, -1.90371, 0, 0, 1, 0.132382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.718178, 0, 1, 0, -1.91465, 0, 0, 1, 0.15444, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.733215, 0, 1, 0, -1.93198, 0, 0, 1, 0.171946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.751502, 0, 1, 0, -1.9543, 0, 0, 1, 0.183185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.770912, 0, 1, 0, -1.97968, 0, 0, 1, 0.187058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.788128, 0, 1, 0, -2.00398, 0, 0, 1, 0.183185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.802881, 0, 1, 0, -2.02647, 0, 0, 1, 0.171946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814065, 0, 1, 0, -2.04471, 0, 0, 1, 0.15444, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.821001, 0, 1, 0, -2.0566, 0, 0, 1, 0.132382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.823347, 0, 1, 0, -2.06073, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.821001, 0, 1, 0, -2.0566, 0, 0, 1, 0.0837057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814065, 0, 1, 0, -2.04471, 0, 0, 1, 0.0618517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.802881, 0, 1, 0, -2.02647, 0, 0, 1, 0.0445084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.788128, 0, 1, 0, -2.00398, 0, 0, 1, 0.0333733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.80185, 0, 1, 0, -1.95551, 0, 0, 1, 0.00819906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.777344, 0, 1, 0, -1.92367, 0, 0, 1, 0.0130803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.754416, 0, 1, 0, -1.89557, 0, 0, 1, 0.0272461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.735666, 0, 1, 0, -1.87367, 0, 0, 1, 0.04931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.72337, 0, 1, 0, -1.85981, 0, 0, 1, 0.0771121, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.719086, 0, 1, 0, -1.85507, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.72337, 0, 1, 0, -1.85981, 0, 0, 1, 0.138976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.735666, 0, 1, 0, -1.87367, 0, 0, 1, 0.166982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.754416, 0, 1, 0, -1.89557, 0, 0, 1, 0.189208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.777344, 0, 1, 0, -1.92367, 0, 0, 1, 0.203478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.80185, 0, 1, 0, -1.95551, 0, 0, 1, 0.208395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.824092, 0, 1, 0, -1.98631, 0, 0, 1, 0.203478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.843337, 0, 1, 0, -2.0147, 0, 0, 1, 0.189208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.858055, 0, 1, 0, -2.03765, 0, 0, 1, 0.166982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.867246, 0, 1, 0, -2.05258, 0, 0, 1, 0.138976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.870366, 0, 1, 0, -2.05776, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.867246, 0, 1, 0, -2.05258, 0, 0, 1, 0.0771121, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.858055, 0, 1, 0, -2.03765, 0, 0, 1, 0.04931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.843337, 0, 1, 0, -2.0147, 0, 0, 1, 0.0272462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.824092, 0, 1, 0, -1.98631, 0, 0, 1, 0.0130803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.832788, 0, 1, 0, -1.93134, 0, 0, 1, -0.0157508, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.804611, 0, 1, 0, -1.89479, 0, 0, 1, -0.00969741, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.778391, 0, 1, 0, -1.86242, 0, 0, 1, 0.00787028, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.757042, 0, 1, 0, -1.83713, 0, 0, 1, 0.0352326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.743083, 0, 1, 0, -1.82109, 0, 0, 1, 0.0697112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.738227, 0, 1, 0, -1.81559, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.743083, 0, 1, 0, -1.82109, 0, 0, 1, 0.146377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.757042, 0, 1, 0, -1.83713, 0, 0, 1, 0.18106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.778391, 0, 1, 0, -1.86242, 0, 0, 1, 0.208584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.804611, 0, 1, 0, -1.89479, 0, 0, 1, 0.226256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.832788, 0, 1, 0, -1.93134, 0, 0, 1, 0.232345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.858711, 0, 1, 0, -1.96683, 0, 0, 1, 0.226256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.881296, 0, 1, 0, -1.99945, 0, 0, 1, 0.208584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.898678, 0, 1, 0, -2.02574, 0, 0, 1, 0.18106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.909586, 0, 1, 0, -2.04282, 0, 0, 1, 0.146377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.913299, 0, 1, 0, -2.04873, 0, 0, 1, 0.107931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.909586, 0, 1, 0, -2.04282, 0, 0, 1, 0.0697111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.898678, 0, 1, 0, -2.02574, 0, 0, 1, 0.0352326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.881296, 0, 1, 0, -1.99945, 0, 0, 1, 0.0078703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.858711, 0, 1, 0, -1.96683, 0, 0, 1, -0.0096974, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-07, 0, 1, 0, -1.98131, 0, 0, 1, 0.350474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.23467e-07, 0, 1, 0, -1.95355, 0, 0, 1, 0.38987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, 0.01, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, -0.442654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, -0.442654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, -0.142857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200108, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14286, 0, 1, 0, -0.35413, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0591441, 0, 1, 0, -1.95355, 0, 0, 1, 0.38987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0591444, 0, 1, 0, -1.95355, 0, 0, 1, 0.38987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.83173e-08, 0, 1, 0, -2.1035, 0, 0, 1, 0.356678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, 0.01, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, -0.442654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77154, 0, 1, 0, -0.714286, 0, 0, 1, -0.442654, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, -0.142857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48582, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200108, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14286, 0, 1, 0, -0.35413, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0884088, 0, 1, 0, -2.1035, 0, 0, 1, 0.356678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0884088, 0, 1, 0, -2.1035, 0, 0, 1, 0.356678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0884088, 0, 1, 0, -2.1035, 0, 0, 1, 0.356678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115652, 0, 1, 0, -2.13064, 0, 0, 1, 0.434611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.142895, 0, 1, 0, -2.15778, 0, 0, 1, 0.512543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170137, 0, 1, 0, -2.18492, 0, 0, 1, 0.590475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239985, 0, 1, 0, -2.14267, 0, 0, 1, 0.659647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.309833, 0, 1, 0, -2.10041, 0, 0, 1, 0.728818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.43758, 0, 1, 0, -2.16044, 0, 0, 1, 0.747312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.526728, 0, 1, 0, -2.15228, 0, 0, 1, 0.79959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.615875, 0, 1, 0, -2.14412, 0, 0, 1, 0.851869, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.451399, 0, 1, 0, -2.15814, 0, 0, 1, 0.729077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.608832, 0, 1, 0, -2.14592, 0, 0, 1, 0.774279, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.766264, 0, 1, 0, -2.1337, 0, 0, 1, 0.819481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.923696, 0, 1, 0, -2.12148, 0, 0, 1, 0.864684, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.09068, 0, 1, 0, -2.13835, 0, 0, 1, 0.863094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.25767, 0, 1, 0, -2.15521, 0, 0, 1, 0.861504, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.42465, 0, 1, 0, -2.17207, 0, 0, 1, 0.859914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.42465, 0, 1, 0, -2.17207, 0, 0, 1, 0.845035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.42465, 0, 1, 0, -2.17207, 0, 0, 1, 0.830156, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.42465, 0, 1, 0, -2.17207, 0, 0, 1, 0.815277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.77277, 0, 1, 0, -1.94449, 0, 0, 1, 0.834835, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.12089, 0, 1, 0, -1.71692, 0, 0, 1, 0.854392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.469, 0, 1, 0, -1.48934, 0, 0, 1, 0.873949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.79424, 0, 1, 0, -1.28901, 0, 0, 1, 0.92912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.11948, 0, 1, 0, -1.08868, 0, 0, 1, 0.984291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0884088, 0, 1, 0, -2.1035, 0, 0, 1, 0.356678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115652, 0, 1, 0, -2.13064, 0, 0, 1, 0.43461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.142895, 0, 1, 0, -2.15778, 0, 0, 1, 0.512543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170138, 0, 1, 0, -2.18492, 0, 0, 1, 0.590475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239986, 0, 1, 0, -2.14267, 0, 0, 1, 0.659647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.309833, 0, 1, 0, -2.10041, 0, 0, 1, 0.728818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.43758, 0, 1, 0, -2.16044, 0, 0, 1, 0.747312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.442187, 0, 1, 0, -2.15967, 0, 0, 1, 0.741233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.446793, 0, 1, 0, -2.15891, 0, 0, 1, 0.735155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.4514, 0, 1, 0, -2.15814, 0, 0, 1, 0.729077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.608832, 0, 1, 0, -2.14592, 0, 0, 1, 0.774279, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.766265, 0, 1, 0, -2.1337, 0, 0, 1, 0.819481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.923698, 0, 1, 0, -2.12148, 0, 0, 1, 0.864683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.04259, 0, 1, 0, -2.15699, 0, 0, 1, 0.869397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.16149, 0, 1, 0, -2.19249, 0, 0, 1, 0.874111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42465, 0, 1, 0, -2.17207, 0, 0, 1, 0.859914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42465, 0, 1, 0, -2.17207, 0, 0, 1, 0.845035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42465, 0, 1, 0, -2.17207, 0, 0, 1, 0.830155, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42465, 0, 1, 0, -2.17207, 0, 0, 1, 0.815276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.77277, 0, 1, 0, -1.94449, 0, 0, 1, 0.834832, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.12089, 0, 1, 0, -1.71692, 0, 0, 1, 0.854389, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.469, 0, 1, 0, -1.48934, 0, 0, 1, 0.873946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.79424, 0, 1, 0, -1.28901, 0, 0, 1, 0.929118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.11948, 0, 1, 0, -1.08868, 0, 0, 1, 0.98429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0591441, 0, 1, 0, -1.95355, 0, 0, 1, 0.38987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115168, 0, 1, 0, -1.88703, 0, 0, 1, 0.431049, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171191, 0, 1, 0, -1.82051, 0, 0, 1, 0.472227, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.227214, 0, 1, 0, -1.75398, 0, 0, 1, 0.513406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.297228, 0, 1, 0, -1.6988, 0, 0, 1, 0.553339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.367242, 0, 1, 0, -1.64363, 0, 0, 1, 0.593271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437256, 0, 1, 0, -1.58845, 0, 0, 1, 0.633204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.518147, 0, 1, 0, -1.54583, 0, 0, 1, 0.676956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.599037, 0, 1, 0, -1.50321, 0, 0, 1, 0.720708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.679927, 0, 1, 0, -1.46058, 0, 0, 1, 0.76446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.828023, 0, 1, 0, -1.3992, 0, 0, 1, 0.851888, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.976119, 0, 1, 0, -1.33782, 0, 0, 1, 0.939316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.12421, 0, 1, 0, -1.27644, 0, 0, 1, 1.02674, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.27399, 0, 1, 0, -1.238, 0, 0, 1, 1.12146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.42378, 0, 1, 0, -1.19957, 0, 0, 1, 1.21618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.57356, 0, 1, 0, -1.16114, 0, 0, 1, 1.3109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.72334, 0, 1, 0, -1.12271, 0, 0, 1, 1.40562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.87312, 0, 1, 0, -1.08428, 0, 0, 1, 1.50034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0591444, 0, 1, 0, -1.95355, 0, 0, 1, 0.38987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115168, 0, 1, 0, -1.88703, 0, 0, 1, 0.431049, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171191, 0, 1, 0, -1.82051, 0, 0, 1, 0.472228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.227215, 0, 1, 0, -1.75398, 0, 0, 1, 0.513406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.297229, 0, 1, 0, -1.6988, 0, 0, 1, 0.553339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.367243, 0, 1, 0, -1.64363, 0, 0, 1, 0.593272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437257, 0, 1, 0, -1.58845, 0, 0, 1, 0.633205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.518147, 0, 1, 0, -1.54583, 0, 0, 1, 0.676957, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.599038, 0, 1, 0, -1.50321, 0, 0, 1, 0.720709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.679928, 0, 1, 0, -1.46058, 0, 0, 1, 0.76446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.828024, 0, 1, 0, -1.3992, 0, 0, 1, 0.851889, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.97612, 0, 1, 0, -1.33782, 0, 0, 1, 0.939318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.12422, 0, 1, 0, -1.27644, 0, 0, 1, 1.02675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.274, 0, 1, 0, -1.23801, 0, 0, 1, 1.12146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42378, 0, 1, 0, -1.19958, 0, 0, 1, 1.21618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.57356, 0, 1, 0, -1.16114, 0, 0, 1, 1.3109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.72334, 0, 1, 0, -1.12271, 0, 0, 1, 1.40562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.87312, 0, 1, 0, -1.08428, 0, 0, 1, 1.50034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.522585, 0, 1, 0, -1.48343, 0, 0, 1, 0.683398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.626479, 0, 1, 0, -1.48801, 0, 0, 1, 0.73382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.724916, 0, 1, 0, -1.50382, 0, 0, 1, 0.79163, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.85787, 0, 1, 0, -1.40917, 0, 0, 1, 0.896244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.990534, 0, 1, 0, -1.3194, 0, 0, 1, 1.01257, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.189, 0, 1, 0, -1.2189, 0, 0, 1, 1.12554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.522583, 0, 1, 0, -1.48343, 0, 0, 1, 0.6834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.626478, 0, 1, 0, -1.48801, 0, 0, 1, 0.733821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.724914, 0, 1, 0, -1.50382, 0, 0, 1, 0.791632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.857868, 0, 1, 0, -1.40916, 0, 0, 1, 0.896246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.990531, 0, 1, 0, -1.31939, 0, 0, 1, 1.01258, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.18899, 0, 1, 0, -1.21889, 0, 0, 1, 1.12555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.438686, 0, 1, 0, -2.16164, 0, 0, 1, 0.82208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378083, 0, 1, 0, -2.02345, 0, 0, 1, 0.834025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.264375, 0, 1, 0, -1.88711, 0, 0, 1, 0.788543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.25685, 0, 1, 0, -2.23176, 0, 0, 1, 0.893119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.14511, 0, 1, 0, -2.01275, 0, 0, 1, 0.956136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.22821, 0, 1, 0, -2.24848, 0, 0, 1, 0.88716, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.03224, 0, 1, 0, -2.05766, 0, 0, 1, 0.968672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.21184, 0, 1, 0, -2.25964, 0, 0, 1, 0.875105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.960802, 0, 1, 0, -2.13654, 0, 0, 1, 0.936295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.67339, 0, 1, 0, -2.05516, 0, 0, 1, 0.820071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.07019, 0, 1, 0, -1.41706, 0, 0, 1, 0.892271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.51984, 0, 1, 0, -2.04581, 0, 0, 1, 0.814425, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.6801, 0, 1, 0, -1.5542, 0, 0, 1, 0.874989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.40761, 0, 1, 0, -2.04569, 0, 0, 1, 0.810116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.435, 0, 1, 0, -1.68151, 0, 0, 1, 0.854302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.438686, 0, 1, 0, -2.16164, 0, 0, 1, 0.82208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378083, 0, 1, 0, -2.02345, 0, 0, 1, 0.834025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.264375, 0, 1, 0, -1.88711, 0, 0, 1, 0.788543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.25685, 0, 1, 0, -2.23176, 0, 0, 1, 0.893119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14511, 0, 1, 0, -2.01275, 0, 0, 1, 0.956135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.22821, 0, 1, 0, -2.24848, 0, 0, 1, 0.887161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.03224, 0, 1, 0, -2.05766, 0, 0, 1, 0.968672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.21184, 0, 1, 0, -2.25964, 0, 0, 1, 0.875105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.960802, 0, 1, 0, -2.13654, 0, 0, 1, 0.936295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.67339, 0, 1, 0, -2.05516, 0, 0, 1, 0.820072, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.07019, 0, 1, 0, -1.41707, 0, 0, 1, 0.892271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.51984, 0, 1, 0, -2.04581, 0, 0, 1, 0.814425, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.6801, 0, 1, 0, -1.5542, 0, 0, 1, 0.874989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.40761, 0, 1, 0, -2.04569, 0, 0, 1, 0.810116, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.435, 0, 1, 0, -1.68151, 0, 0, 1, 0.854302, 0, 0, 0, 1)
        ]
    }
    MorphTarget {
        id: blink_morphtarget1251
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1252
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1253
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1254
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1255
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1256
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1257
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1258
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
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 1.52728, 0)
                }
            }
            Node {
                id: joint_002
                objectName: "joint_002"
                position: Qt.vector3d(0, 1.52728, 0)
                Node {
                    id: joint_004
                    objectName: "joint_004"
                    Node {
                        id: joint_012
                        objectName: "joint_012"
                        position: Qt.vector3d(0, 0.314231, -0.0715359)
                        Node {
                            id: joint_013
                            objectName: "joint_013"
                            position: Qt.vector3d(-1.78571e-08, 0.0173318, 0.0717906)
                            Node {
                                id: joint_044
                                objectName: "joint_044"
                                position: Qt.vector3d(0.143728, -0.110936, -0.0282899)
                                Node {
                                    id: joint_045
                                    objectName: "joint_045"
                                    Node {
                                        id: joint_046
                                        objectName: "joint_046"
                                        position: Qt.vector3d(0.029276, -0.756843, 0.00694173)
                                        Node {
                                            id: joint_047
                                            objectName: "joint_047"
                                            position: Qt.vector3d(0.0275244, -0.741774, -0.0498127)
                                            Node {
                                                id: joint_048
                                                objectName: "joint_048"
                                                position: Qt.vector3d(-0.000943712, -0.234658, 0.0683763)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_049
                                    objectName: "joint_049"
                                    Node {
                                        id: joint_050
                                        objectName: "joint_050"
                                        position: Qt.vector3d(0.029276, -0.756843, 0.00694173)
                                        Node {
                                            id: joint_051
                                            objectName: "joint_051"
                                            position: Qt.vector3d(0.0386906, -0.306399, -0.0477078)
                                            Node {
                                                id: joint_108
                                                objectName: "joint_108"
                                            }
                                        }
                                        Node {
                                            id: joint_053
                                            objectName: "joint_053"
                                            position: Qt.vector3d(0.0275244, -0.741774, -0.0498127)
                                            Node {
                                                id: joint_055
                                                objectName: "joint_055"
                                                position: Qt.vector3d(-0.000943712, -0.234658, 0.0683763)
                                            }
                                            Node {
                                                id: joint_479
                                                objectName: "joint_479"
                                                position: Qt.vector3d(0.00585658, 0.00203015, -0.075051)
                                                Node {
                                                    id: joint_480
                                                    objectName: "joint_480"
                                                    position: Qt.vector3d(0.000110337, 0.00661738, -0.00908945)
                                                    Node {
                                                        id: joint_481
                                                        objectName: "joint_481"
                                                        position: Qt.vector3d(-3.40598e-08, -0.0114648, -0.00900013)
                                                        Node {
                                                            id: joint_523
                                                            objectName: "joint_523"
                                                            position: Qt.vector3d(-3.40598e-08, -3.40598e-08, -5.10897e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_522
                                                        objectName: "joint_522"
                                                        position: Qt.vector3d(-6.81196e-08, 1.70299e-08, -5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_489
                                                    objectName: "joint_489"
                                                    position: Qt.vector3d(0.0065425, 0.00327924, -0.00382764)
                                                    Node {
                                                        id: joint_490
                                                        objectName: "joint_490"
                                                        position: Qt.vector3d(0.0275416, -0.0145941, 0.00710125)
                                                        Node {
                                                            id: joint_532
                                                            objectName: "joint_532"
                                                            position: Qt.vector3d(-8.51495e-08, -3.40598e-08, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_531
                                                        objectName: "joint_531"
                                                        position: Qt.vector3d(-8.51495e-08, 0, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_491
                                                    objectName: "joint_491"
                                                    position: Qt.vector3d(0.00986448, -0.00478152, -0.00147312)
                                                    Node {
                                                        id: joint_492
                                                        objectName: "joint_492"
                                                        position: Qt.vector3d(0.0230008, -0.0329018, -0.0030984)
                                                        Node {
                                                            id: joint_534
                                                            objectName: "joint_534"
                                                            position: Qt.vector3d(0, 3.40598e-08, 1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_533
                                                        objectName: "joint_533"
                                                        position: Qt.vector3d(-5.10897e-08, 5.10897e-08, 5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_493
                                                    objectName: "joint_493"
                                                    position: Qt.vector3d(-0.00652184, 0.0036638, -0.00526832)
                                                    Node {
                                                        id: joint_494
                                                        objectName: "joint_494"
                                                        position: Qt.vector3d(-0.0274636, -0.0145073, 0.00816262)
                                                        Node {
                                                            id: joint_536
                                                            objectName: "joint_536"
                                                            position: Qt.vector3d(3.40598e-08, 5.10897e-08, 5.10897e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_535
                                                        objectName: "joint_535"
                                                        position: Qt.vector3d(-1.70299e-08, 3.40598e-08, -3.40598e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_495
                                                    objectName: "joint_495"
                                                    position: Qt.vector3d(-0.0073819, -0.0022425, -0.00334043)
                                                    Node {
                                                        id: joint_496
                                                        objectName: "joint_496"
                                                        position: Qt.vector3d(-0.0236309, -0.0346986, -0.00137826)
                                                        Node {
                                                            id: joint_538
                                                            objectName: "joint_538"
                                                            position: Qt.vector3d(-1.70299e-08, -5.10897e-08, 5.10897e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_537
                                                        objectName: "joint_537"
                                                        position: Qt.vector3d(3.40598e-08, 3.40598e-08, -6.81196e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_521
                                                    objectName: "joint_521"
                                                    position: Qt.vector3d(0, -5.10897e-08, -5.10897e-08)
                                                }
                                            }
                                        }
                                        Node {
                                            id: joint_054
                                            objectName: "joint_054"
                                            position: Qt.vector3d(0.0275244, -0.741774, -0.0498127)
                                        }
                                        Node {
                                            id: joint_100
                                            objectName: "joint_100"
                                            position: Qt.vector3d(0.0386906, -0.223542, -0.0477084)
                                            Node {
                                                id: joint_447
                                                objectName: "joint_447"
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_052
                                        objectName: "joint_052"
                                        position: Qt.vector3d(0.029276, -0.756843, 0.00694173)
                                    }
                                    Node {
                                        id: joint_102
                                        objectName: "joint_102"
                                        position: Qt.vector3d(0.0313097, -0.458604, 0.00393142)
                                        Node {
                                            id: joint_444
                                            objectName: "joint_444"
                                        }
                                    }
                                    Node {
                                        id: joint_116
                                        objectName: "joint_116"
                                        position: Qt.vector3d(0.0265723, -0.571216, 0.0831815)
                                        Node {
                                            id: joint_117
                                            objectName: "joint_117"
                                            position: Qt.vector3d(0.00270356, -0.185627, -0.0762402)
                                        }
                                    }
                                    Node {
                                        id: joint_121
                                        objectName: "joint_121"
                                        position: Qt.vector3d(0.0189664, -0.75633, -0.0242568)
                                    }
                                    Node {
                                        id: joint_482
                                        objectName: "joint_482"
                                        position: Qt.vector3d(0.0432848, -0.308979, -0.158128)
                                        Node {
                                            id: joint_501
                                            objectName: "joint_501"
                                            position: Qt.vector3d(0.00793149, 0.000635147, -0.00157063)
                                            Node {
                                                id: joint_502
                                                objectName: "joint_502"
                                                position: Qt.vector3d(0.0257345, -0.0109396, 0.00916134)
                                                Node {
                                                    id: joint_544
                                                    objectName: "joint_544"
                                                    position: Qt.vector3d(-6.81196e-08, -4.08718e-07, 6.81196e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_543
                                                objectName: "joint_543"
                                                position: Qt.vector3d(-1.70299e-08, 0, -1.70299e-08)
                                            }
                                        }
                                        Node {
                                            id: joint_503
                                            objectName: "joint_503"
                                            position: Qt.vector3d(-0.00717235, -0.00162479, -0.00416843)
                                            Node {
                                                id: joint_504
                                                objectName: "joint_504"
                                                position: Qt.vector3d(-0.0254991, -0.0175054, 0.00201978)
                                                Node {
                                                    id: joint_546
                                                    objectName: "joint_546"
                                                    position: Qt.vector3d(6.81196e-08, 0, -1.70299e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_545
                                                objectName: "joint_545"
                                                position: Qt.vector3d(-3.40598e-08, 0, 5.10897e-08)
                                            }
                                        }
                                        Node {
                                            id: joint_524
                                            objectName: "joint_524"
                                            position: Qt.vector3d(5.10897e-08, -6.81196e-07, 5.10897e-08)
                                        }
                                    }
                                    Node {
                                        id: joint_483
                                        objectName: "joint_483"
                                        position: Qt.vector3d(0.0428677, -0.310132, 0.120763)
                                        Node {
                                            id: joint_497
                                            objectName: "joint_497"
                                            position: Qt.vector3d(0.0099666, -0.000826018, 0.00392405)
                                            Node {
                                                id: joint_498
                                                objectName: "joint_498"
                                                position: Qt.vector3d(0.0250822, -0.0102204, -0.00946741)
                                                Node {
                                                    id: joint_540
                                                    objectName: "joint_540"
                                                }
                                            }
                                            Node {
                                                id: joint_539
                                                objectName: "joint_539"
                                                position: Qt.vector3d(-6.81196e-08, -1.36239e-07, 0)
                                            }
                                        }
                                        Node {
                                            id: joint_499
                                            objectName: "joint_499"
                                            position: Qt.vector3d(-0.0073232, -0.00268473, 0.00640978)
                                            Node {
                                                id: joint_500
                                                objectName: "joint_500"
                                                position: Qt.vector3d(-0.0243252, -0.0153448, -0.0031775)
                                                Node {
                                                    id: joint_542
                                                    objectName: "joint_542"
                                                    position: Qt.vector3d(-3.40598e-08, 0, 8.51495e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_541
                                                objectName: "joint_541"
                                            }
                                        }
                                        Node {
                                            id: joint_525
                                            objectName: "joint_525"
                                            position: Qt.vector3d(-3.40598e-08, -4.08718e-07, 0)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_073
                                objectName: "joint_073"
                                position: Qt.vector3d(-0.143728, -0.110936, -0.0282899)
                                Node {
                                    id: joint_074
                                    objectName: "joint_074"
                                    Node {
                                        id: joint_075
                                        objectName: "joint_075"
                                        position: Qt.vector3d(-0.029276, -0.756843, 0.00694173)
                                        Node {
                                            id: joint_076
                                            objectName: "joint_076"
                                            position: Qt.vector3d(-0.0275244, -0.741774, -0.0498127)
                                            Node {
                                                id: joint_077
                                                objectName: "joint_077"
                                                position: Qt.vector3d(0.000943712, -0.234658, 0.0683763)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_078
                                    objectName: "joint_078"
                                    Node {
                                        id: joint_079
                                        objectName: "joint_079"
                                        position: Qt.vector3d(-0.029276, -0.756843, 0.00694173)
                                        Node {
                                            id: joint_080
                                            objectName: "joint_080"
                                            position: Qt.vector3d(-0.0386906, -0.306399, -0.0477078)
                                            Node {
                                                id: joint_109
                                                objectName: "joint_109"
                                            }
                                        }
                                        Node {
                                            id: joint_082
                                            objectName: "joint_082"
                                            position: Qt.vector3d(-0.0275244, -0.741774, -0.0498127)
                                            Node {
                                                id: joint_084
                                                objectName: "joint_084"
                                                position: Qt.vector3d(0.000943712, -0.234658, 0.0683763)
                                            }
                                            Node {
                                                id: joint_484
                                                objectName: "joint_484"
                                                position: Qt.vector3d(-0.00585662, 0.00203015, -0.075051)
                                                Node {
                                                    id: joint_485
                                                    objectName: "joint_485"
                                                    position: Qt.vector3d(-0.000110371, 0.00661743, -0.00908949)
                                                    Node {
                                                        id: joint_486
                                                        objectName: "joint_486"
                                                        position: Qt.vector3d(3.40598e-08, -0.0114648, -0.0090001)
                                                        Node {
                                                            id: joint_528
                                                            objectName: "joint_528"
                                                            position: Qt.vector3d(-5.10897e-08, 1.70299e-08, -3.40598e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_527
                                                        objectName: "joint_527"
                                                        position: Qt.vector3d(-1.70299e-08, -3.40598e-08, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_505
                                                    objectName: "joint_505"
                                                    position: Qt.vector3d(-0.0065425, 0.00327933, -0.00382766)
                                                    Node {
                                                        id: joint_506
                                                        objectName: "joint_506"
                                                        position: Qt.vector3d(-0.0277767, -0.013925, 0.00778576)
                                                        Node {
                                                            id: joint_548
                                                            objectName: "joint_548"
                                                            position: Qt.vector3d(-1.70299e-08, 3.40598e-08, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_547
                                                        objectName: "joint_547"
                                                        position: Qt.vector3d(-3.40598e-08, 6.81196e-08, 3.40598e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_507
                                                    objectName: "joint_507"
                                                    position: Qt.vector3d(-0.00986447, -0.00478148, -0.00147312)
                                                    Node {
                                                        id: joint_508
                                                        objectName: "joint_508"
                                                        position: Qt.vector3d(-0.0226463, -0.0330614, -0.00352403)
                                                        Node {
                                                            id: joint_550
                                                            objectName: "joint_550"
                                                            position: Qt.vector3d(5.10897e-08, -5.10897e-08, -5.10897e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_549
                                                        objectName: "joint_549"
                                                        position: Qt.vector3d(-6.81196e-08, 1.70299e-08, 6.81196e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_509
                                                    objectName: "joint_509"
                                                    position: Qt.vector3d(0.0065218, 0.00366385, -0.00526834)
                                                    Node {
                                                        id: joint_510
                                                        objectName: "joint_510"
                                                        position: Qt.vector3d(0.0274645, -0.0144937, 0.00817937)
                                                        Node {
                                                            id: joint_552
                                                            objectName: "joint_552"
                                                            position: Qt.vector3d(3.40598e-08, 0, 6.81196e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_551
                                                        objectName: "joint_551"
                                                        position: Qt.vector3d(-5.10897e-08, -1.70299e-08, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_511
                                                    objectName: "joint_511"
                                                    position: Qt.vector3d(0.00738193, -0.0022425, -0.00334045)
                                                    Node {
                                                        id: joint_512
                                                        objectName: "joint_512"
                                                        position: Qt.vector3d(0.0242576, -0.034114, -0.00201188)
                                                        Node {
                                                            id: joint_554
                                                            objectName: "joint_554"
                                                            position: Qt.vector3d(-6.81196e-08, 3.40598e-08, -1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_553
                                                        objectName: "joint_553"
                                                        position: Qt.vector3d(-3.40598e-08, 3.40598e-08, -3.40598e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_526
                                                    objectName: "joint_526"
                                                    position: Qt.vector3d(3.40598e-08, -5.10897e-08, -3.40598e-08)
                                                }
                                            }
                                        }
                                        Node {
                                            id: joint_083
                                            objectName: "joint_083"
                                            position: Qt.vector3d(-0.0275244, -0.741774, -0.0498127)
                                        }
                                        Node {
                                            id: joint_103
                                            objectName: "joint_103"
                                            position: Qt.vector3d(-0.0386906, -0.223542, -0.0477078)
                                            Node {
                                                id: joint_448
                                                objectName: "joint_448"
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_081
                                        objectName: "joint_081"
                                        position: Qt.vector3d(-0.029276, -0.756843, 0.00694173)
                                    }
                                    Node {
                                        id: joint_105
                                        objectName: "joint_105"
                                        position: Qt.vector3d(-0.0313029, -0.458604, 0.0039325)
                                        Node {
                                            id: joint_446
                                            objectName: "joint_446"
                                        }
                                    }
                                    Node {
                                        id: joint_118
                                        objectName: "joint_118"
                                        position: Qt.vector3d(-0.0265723, -0.571216, 0.0831815)
                                        Node {
                                            id: joint_119
                                            objectName: "joint_119"
                                            position: Qt.vector3d(-0.00270372, -0.185626, -0.0762397)
                                        }
                                    }
                                    Node {
                                        id: joint_120
                                        objectName: "joint_120"
                                        position: Qt.vector3d(-0.0189664, -0.75633, -0.0242568)
                                    }
                                    Node {
                                        id: joint_487
                                        objectName: "joint_487"
                                        position: Qt.vector3d(-0.0432848, -0.308979, -0.158128)
                                        Node {
                                            id: joint_517
                                            objectName: "joint_517"
                                            position: Qt.vector3d(-0.00793157, 0.000635556, -0.00157065)
                                            Node {
                                                id: joint_518
                                                objectName: "joint_518"
                                                position: Qt.vector3d(-0.0257344, -0.01094, 0.00916135)
                                                Node {
                                                    id: joint_560
                                                    objectName: "joint_560"
                                                    position: Qt.vector3d(8.51495e-08, -5.44957e-07, 6.81196e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_559
                                                objectName: "joint_559"
                                                position: Qt.vector3d(-5.10897e-08, -5.44957e-07, 0)
                                            }
                                        }
                                        Node {
                                            id: joint_519
                                            objectName: "joint_519"
                                            position: Qt.vector3d(0.00717255, -0.00162452, -0.00416854)
                                            Node {
                                                id: joint_520
                                                objectName: "joint_520"
                                                position: Qt.vector3d(0.0238208, -0.0156585, 0.00131624)
                                                Node {
                                                    id: joint_562
                                                    objectName: "joint_562"
                                                    position: Qt.vector3d(-6.81196e-08, 0, -6.81196e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_561
                                                objectName: "joint_561"
                                                position: Qt.vector3d(0, -4.08718e-07, 3.40598e-08)
                                            }
                                        }
                                        Node {
                                            id: joint_529
                                            objectName: "joint_529"
                                            position: Qt.vector3d(-5.10897e-08, -8.17435e-07, 5.10897e-08)
                                        }
                                    }
                                    Node {
                                        id: joint_488
                                        objectName: "joint_488"
                                        position: Qt.vector3d(-0.0428678, -0.310133, 0.120763)
                                        Node {
                                            id: joint_513
                                            objectName: "joint_513"
                                            position: Qt.vector3d(-0.00996673, -0.000825882, 0.003924)
                                            Node {
                                                id: joint_514
                                                objectName: "joint_514"
                                                position: Qt.vector3d(-0.0250821, -0.0102204, -0.00946739)
                                                Node {
                                                    id: joint_556
                                                    objectName: "joint_556"
                                                    position: Qt.vector3d(-1.70299e-08, 0, -8.51495e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_555
                                                objectName: "joint_555"
                                                position: Qt.vector3d(-1.70299e-08, -1.36239e-07, 0)
                                            }
                                        }
                                        Node {
                                            id: joint_515
                                            objectName: "joint_515"
                                            position: Qt.vector3d(0.00732315, -0.00268446, 0.00640974)
                                            Node {
                                                id: joint_516
                                                objectName: "joint_516"
                                                position: Qt.vector3d(0.0243253, -0.0153448, -0.00317748)
                                                Node {
                                                    id: joint_558
                                                    objectName: "joint_558"
                                                    position: Qt.vector3d(-5.10897e-08, 0, 8.51495e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_557
                                                objectName: "joint_557"
                                                position: Qt.vector3d(-5.10897e-08, -1.36239e-07, 0)
                                            }
                                        }
                                        Node {
                                            id: joint_530
                                            objectName: "joint_530"
                                            position: Qt.vector3d(-1.70299e-08, -2.72478e-07, -8.51495e-09)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_098
                                objectName: "joint_098"
                                position: Qt.vector3d(0.144358, -0.050511, -0.169886)
                            }
                            Node {
                                id: joint_099
                                objectName: "joint_099"
                                position: Qt.vector3d(-0.144354, -0.0505114, -0.169886)
                            }
                            Node {
                                id: joint_101
                                objectName: "joint_101"
                                position: Qt.vector3d(0.151823, -0.175071, -0.180032)
                                Node {
                                    id: joint_443
                                    objectName: "joint_443"
                                }
                            }
                            Node {
                                id: joint_104
                                objectName: "joint_104"
                                position: Qt.vector3d(-0.151826, -0.175071, -0.180032)
                                Node {
                                    id: joint_445
                                    objectName: "joint_445"
                                }
                            }
                            Node {
                                id: joint_112
                                objectName: "joint_112"
                                position: Qt.vector3d(1.78571e-08, -0.224604, -0.0174398)
                                Node {
                                    id: joint_114
                                    objectName: "joint_114"
                                    position: Qt.vector3d(0, 0, -2.12874e-09)
                                }
                            }
                            Node {
                                id: joint_113
                                objectName: "joint_113"
                                position: Qt.vector3d(1.78571e-08, -0.224604, -0.0174398)
                                Node {
                                    id: joint_115
                                    objectName: "joint_115"
                                    position: Qt.vector3d(0, 0, -2.12874e-09)
                                }
                            }
                            Node {
                                id: joint_634
                                objectName: "joint_634"
                                position: Qt.vector3d(1.78571e-08, 0.00343405, -0.186588)
                                Node {
                                    id: joint_635
                                    objectName: "joint_635"
                                    position: Qt.vector3d(0, -0.136024, -0.0626804)
                                    Node {
                                        id: joint_661
                                        objectName: "joint_661"
                                        position: Qt.vector3d(0, 0, -1.70299e-08)
                                    }
                                }
                                Node {
                                    id: joint_653
                                    objectName: "joint_653"
                                    position: Qt.vector3d(0, -0.0578457, -0.0724574)
                                    Node {
                                        id: joint_654
                                        objectName: "joint_654"
                                        position: Qt.vector3d(1.60714e-07, 0.0100392, -0.0200298)
                                        Node {
                                            id: joint_655
                                            objectName: "joint_655"
                                            position: Qt.vector3d(1.07143e-07, -0.0199197, -0.0235863)
                                            Node {
                                                id: joint_681
                                                objectName: "joint_681"
                                                position: Qt.vector3d(-4.87229e-14, -6.81196e-07, 3.40598e-08)
                                            }
                                        }
                                        Node {
                                            id: joint_680
                                            objectName: "joint_680"
                                            position: Qt.vector3d(0, -2.72478e-07, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_656
                                        objectName: "joint_656"
                                        position: Qt.vector3d(-0.018751, 0.00264481, -0.00548599)
                                        Node {
                                            id: joint_657
                                            objectName: "joint_657"
                                            position: Qt.vector3d(-0.0711981, -0.111589, -0.0913985)
                                            Node {
                                                id: joint_683
                                                objectName: "joint_683"
                                                position: Qt.vector3d(0, 4.08718e-07, 3.40598e-08)
                                            }
                                        }
                                        Node {
                                            id: joint_682
                                            objectName: "joint_682"
                                            position: Qt.vector3d(0, -2.72478e-07, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_658
                                        objectName: "joint_658"
                                        position: Qt.vector3d(0.018751, 0.00264481, -0.00548606)
                                        Node {
                                            id: joint_659
                                            objectName: "joint_659"
                                            position: Qt.vector3d(0.0711986, -0.111589, -0.091398)
                                            Node {
                                                id: joint_685
                                                objectName: "joint_685"
                                                position: Qt.vector3d(0, 4.08718e-07, -6.81196e-08)
                                            }
                                        }
                                        Node {
                                            id: joint_684
                                            objectName: "joint_684"
                                            position: Qt.vector3d(0, -2.72478e-07, -3.40598e-08)
                                        }
                                    }
                                    Node {
                                        id: joint_679
                                        objectName: "joint_679"
                                        position: Qt.vector3d(0, 2.72478e-07, 3.40598e-08)
                                    }
                                }
                                Node {
                                    id: joint_660
                                    objectName: "joint_660"
                                    position: Qt.vector3d(0, 4.08718e-07, 0)
                                }
                            }
                            Node {
                                id: joint_636
                                objectName: "joint_636"
                                position: Qt.vector3d(1.78571e-08, -0.00322328, 0.153515)
                                Node {
                                    id: joint_637
                                    objectName: "joint_637"
                                    position: Qt.vector3d(-1.42857e-07, -0.104464, 0.0177579)
                                    Node {
                                        id: joint_638
                                        objectName: "joint_638"
                                        position: Qt.vector3d(-1.78571e-08, -0.104554, 0.0172295)
                                        Node {
                                            id: joint_664
                                            objectName: "joint_664"
                                            position: Qt.vector3d(0, -4.08718e-07, -5.10897e-08)
                                        }
                                    }
                                    Node {
                                        id: joint_663
                                        objectName: "joint_663"
                                        position: Qt.vector3d(0, -2.72478e-07, 5.10897e-08)
                                    }
                                }
                                Node {
                                    id: joint_662
                                    objectName: "joint_662"
                                    position: Qt.vector3d(0, 5.44957e-07, -5.10897e-08)
                                }
                            }
                            Node {
                                id: joint_639
                                objectName: "joint_639"
                                position: Qt.vector3d(0.127268, 0.0142381, 0.122918)
                                Node {
                                    id: joint_640
                                    objectName: "joint_640"
                                    position: Qt.vector3d(0.0523155, -0.117073, 0.00728574)
                                    Node {
                                        id: joint_666
                                        objectName: "joint_666"
                                        position: Qt.vector3d(-5.10897e-08, 5.44957e-07, 0)
                                    }
                                }
                                Node {
                                    id: joint_665
                                    objectName: "joint_665"
                                    position: Qt.vector3d(-8.51495e-09, 5.44957e-07, -8.51495e-09)
                                }
                            }
                            Node {
                                id: joint_641
                                objectName: "joint_641"
                                position: Qt.vector3d(0.207011, 0.0521006, -0.000352021)
                                Node {
                                    id: joint_667
                                    objectName: "joint_667"
                                    position: Qt.vector3d(0, -4.08718e-07, 0)
                                }
                            }
                            Node {
                                id: joint_642
                                objectName: "joint_642"
                                position: Qt.vector3d(0.211546, 0.0141003, -0.0387608)
                                Node {
                                    id: joint_643
                                    objectName: "joint_643"
                                    position: Qt.vector3d(0.0690415, -0.145847, -0.00109572)
                                    Node {
                                        id: joint_669
                                        objectName: "joint_669"
                                        position: Qt.vector3d(-1.02179e-07, -4.08718e-07, -4.25747e-09)
                                    }
                                }
                                Node {
                                    id: joint_668
                                    objectName: "joint_668"
                                    position: Qt.vector3d(3.40598e-08, -2.72478e-07, -4.25747e-09)
                                }
                            }
                            Node {
                                id: joint_644
                                objectName: "joint_644"
                                position: Qt.vector3d(0.156381, 0.00673662, -0.179314)
                                Node {
                                    id: joint_645
                                    objectName: "joint_645"
                                    position: Qt.vector3d(0.0434096, -0.137919, -0.0435508)
                                    Node {
                                        id: joint_671
                                        objectName: "joint_671"
                                        position: Qt.vector3d(-5.10897e-08, -4.08718e-07, -5.10897e-08)
                                    }
                                }
                                Node {
                                    id: joint_670
                                    objectName: "joint_670"
                                    position: Qt.vector3d(-5.10897e-08, 6.81196e-07, 0)
                                }
                            }
                            Node {
                                id: joint_646
                                objectName: "joint_646"
                                position: Qt.vector3d(-0.127268, 0.0142377, 0.122918)
                                Node {
                                    id: joint_647
                                    objectName: "joint_647"
                                    position: Qt.vector3d(-0.0523155, -0.117072, 0.00728591)
                                    Node {
                                        id: joint_673
                                        objectName: "joint_673"
                                        position: Qt.vector3d(-1.70299e-08, 5.44957e-07, 0)
                                    }
                                }
                                Node {
                                    id: joint_672
                                    objectName: "joint_672"
                                    position: Qt.vector3d(0, -4.08718e-07, 0)
                                }
                            }
                            Node {
                                id: joint_648
                                objectName: "joint_648"
                                position: Qt.vector3d(-0.207011, 0.0521006, -0.000351682)
                                Node {
                                    id: joint_674
                                    objectName: "joint_674"
                                    position: Qt.vector3d(0, -4.08718e-07, 0)
                                }
                            }
                            Node {
                                id: joint_649
                                objectName: "joint_649"
                                position: Qt.vector3d(-0.211546, 0.0140999, -0.0387609)
                                Node {
                                    id: joint_650
                                    objectName: "joint_650"
                                    position: Qt.vector3d(-0.0690416, -0.145847, -0.00109568)
                                    Node {
                                        id: joint_676
                                        objectName: "joint_676"
                                        position: Qt.vector3d(0, -2.72478e-07, -4.25747e-09)
                                    }
                                }
                                Node {
                                    id: joint_675
                                    objectName: "joint_675"
                                    position: Qt.vector3d(5.10897e-08, 1.36239e-07, 0)
                                }
                            }
                            Node {
                                id: joint_651
                                objectName: "joint_651"
                                position: Qt.vector3d(-0.15638, 0.00673662, -0.179315)
                                Node {
                                    id: joint_652
                                    objectName: "joint_652"
                                    position: Qt.vector3d(-0.0434094, -0.137919, -0.0435507)
                                    Node {
                                        id: joint_678
                                        objectName: "joint_678"
                                        position: Qt.vector3d(5.10897e-08, -5.44957e-07, -3.40598e-08)
                                    }
                                }
                                Node {
                                    id: joint_677
                                    objectName: "joint_677"
                                    position: Qt.vector3d(3.40598e-08, 6.81196e-07, -5.10897e-08)
                                }
                            }
                        }
                        Node {
                            id: joint_014
                            objectName: "joint_014"
                            position: Qt.vector3d(-1.78571e-08, 0.0173318, 0.0717906)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.135054, 0.0132187)
                                Node {
                                    id: joint_016
                                    objectName: "joint_016"
                                    position: Qt.vector3d(-1.25e-07, 0.153006, 0.00451821)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(-1.78572e-08, 0.36005, -0.0966459)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(4.46429e-09, 0.103441, 0.00235378)
                                            Node {
                                                id: joint_019
                                                objectName: "joint_019"
                                                position: Qt.vector3d(1.38393e-07, 0.420379, 0.0982351)
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0451154, 0.109388, 0.0367851)
                                                Node {
                                                    id: joint_021
                                                    objectName: "joint_021"
                                                    position: Qt.vector3d(0.0159024, -0.00037929, 0.087305)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.045115, 0.109391, 0.0367851)
                                                Node {
                                                    id: joint_023
                                                    objectName: "joint_023"
                                                    position: Qt.vector3d(-0.0159025, -0.000382287, 0.087305)
                                                }
                                            }
                                            Node {
                                                id: joint_024
                                                objectName: "joint_024"
                                                position: Qt.vector3d(0.022863, 0.0100694, 0.13798)
                                            }
                                            Node {
                                                id: joint_025
                                                objectName: "joint_025"
                                                position: Qt.vector3d(1.22768e-06, 0.00930187, 0.148134)
                                            }
                                            Node {
                                                id: joint_026
                                                objectName: "joint_026"
                                                position: Qt.vector3d(-0.0228627, 0.0100694, 0.13798)
                                            }
                                            Node {
                                                id: joint_154
                                                objectName: "joint_154"
                                                position: Qt.vector3d(2.99107e-07, 0.00635038, 0.131662)
                                            }
                                            Node {
                                                id: joint_155
                                                objectName: "joint_155"
                                                position: Qt.vector3d(2.99107e-07, 0.0147046, 0.132904)
                                            }
                                            Node {
                                                id: joint_156
                                                objectName: "joint_156"
                                                position: Qt.vector3d(1.20536e-07, 0.256585, -0.105376)
                                                Node {
                                                    id: joint_157
                                                    objectName: "joint_157"
                                                    position: Qt.vector3d(-5.35714e-08, -0.189681, -0.0309464)
                                                    Node {
                                                        id: joint_158
                                                        objectName: "joint_158"
                                                        position: Qt.vector3d(0.0560028, -0.149346, 0.00277557)
                                                        Node {
                                                            id: joint_159
                                                            objectName: "joint_159"
                                                            position: Qt.vector3d(0.0139114, -0.0920762, -0.00963228)
                                                            Node {
                                                                id: joint_245
                                                                objectName: "joint_245"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_160
                                                            objectName: "joint_160"
                                                            position: Qt.vector3d(-0.0312829, -0.0942759, -0.02647)
                                                            Node {
                                                                id: joint_246
                                                                objectName: "joint_246"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_161
                                                            objectName: "joint_161"
                                                            position: Qt.vector3d(0.0376794, -0.0796144, 0.0179971)
                                                            Node {
                                                                id: joint_247
                                                                objectName: "joint_247"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_244
                                                            objectName: "joint_244"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_162
                                                        objectName: "joint_162"
                                                        position: Qt.vector3d(-0.0419392, -0.140254, -0.00760242)
                                                        Node {
                                                            id: joint_163
                                                            objectName: "joint_163"
                                                            position: Qt.vector3d(-0.00865681, -0.0812514, -0.00077842)
                                                            Node {
                                                                id: joint_164
                                                                objectName: "joint_164"
                                                                position: Qt.vector3d(-0.0394298, -0.0496584, -0.0321889)
                                                                Node {
                                                                    id: joint_250
                                                                    objectName: "joint_250"
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_249
                                                                objectName: "joint_249"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_165
                                                            objectName: "joint_165"
                                                            position: Qt.vector3d(-0.0484833, -0.0706098, 0.0284753)
                                                            Node {
                                                                id: joint_251
                                                                objectName: "joint_251"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_166
                                                            objectName: "joint_166"
                                                            position: Qt.vector3d(0.0498114, -0.0987102, -0.026004)
                                                            Node {
                                                                id: joint_252
                                                                objectName: "joint_252"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_248
                                                            objectName: "joint_248"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_182
                                                        objectName: "joint_182"
                                                        position: Qt.vector3d(-0.147896, -0.0145076, 0.0539074)
                                                        Node {
                                                            id: joint_268
                                                            objectName: "joint_268"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_243
                                                        objectName: "joint_243"
                                                    }
                                                }
                                                Node {
                                                    id: joint_167
                                                    objectName: "joint_167"
                                                    position: Qt.vector3d(0.142023, -0.103639, -0.03356)
                                                    Node {
                                                        id: joint_168
                                                        objectName: "joint_168"
                                                        position: Qt.vector3d(-0.00806677, -0.116021, -0.0125691)
                                                        Node {
                                                            id: joint_254
                                                            objectName: "joint_254"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_253
                                                        objectName: "joint_253"
                                                    }
                                                }
                                                Node {
                                                    id: joint_169
                                                    objectName: "joint_169"
                                                    position: Qt.vector3d(0.0702686, -0.102093, -0.0923688)
                                                    Node {
                                                        id: joint_170
                                                        objectName: "joint_170"
                                                        position: Qt.vector3d(0.000522226, -0.0874127, 0.00111229)
                                                        Node {
                                                            id: joint_171
                                                            objectName: "joint_171"
                                                            position: Qt.vector3d(-0.0156741, -0.0801686, 0.0157983)
                                                            Node {
                                                                id: joint_257
                                                                objectName: "joint_257"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_256
                                                            objectName: "joint_256"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_172
                                                        objectName: "joint_172"
                                                        position: Qt.vector3d(-0.0221995, -0.0757329, -0.0216236)
                                                        Node {
                                                            id: joint_173
                                                            objectName: "joint_173"
                                                            position: Qt.vector3d(-0.0326118, -0.113314, 0.00786761)
                                                            Node {
                                                                id: joint_259
                                                                objectName: "joint_259"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_258
                                                            objectName: "joint_258"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_255
                                                        objectName: "joint_255"
                                                    }
                                                }
                                                Node {
                                                    id: joint_174
                                                    objectName: "joint_174"
                                                    position: Qt.vector3d(-0.0835814, -0.11328, -0.0825304)
                                                    Node {
                                                        id: joint_175
                                                        objectName: "joint_175"
                                                        position: Qt.vector3d(0.0249408, -0.112819, 0.0028913)
                                                        Node {
                                                            id: joint_176
                                                            objectName: "joint_176"
                                                            position: Qt.vector3d(0.0393903, -0.0988584, 0.0176956)
                                                            Node {
                                                                id: joint_262
                                                                objectName: "joint_262"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_261
                                                            objectName: "joint_261"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_177
                                                        objectName: "joint_177"
                                                        position: Qt.vector3d(0.0362234, -0.0249628, -0.0279823)
                                                        Node {
                                                            id: joint_178
                                                            objectName: "joint_178"
                                                            position: Qt.vector3d(0.0365577, -0.106891, 0.00324774)
                                                            Node {
                                                                id: joint_264
                                                                objectName: "joint_264"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_263
                                                            objectName: "joint_263"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_260
                                                        objectName: "joint_260"
                                                    }
                                                }
                                                Node {
                                                    id: joint_179
                                                    objectName: "joint_179"
                                                    position: Qt.vector3d(-0.142201, -0.116631, -0.0366006)
                                                    Node {
                                                        id: joint_180
                                                        objectName: "joint_180"
                                                        position: Qt.vector3d(0.0132287, -0.114383, -0.00645185)
                                                        Node {
                                                            id: joint_181
                                                            objectName: "joint_181"
                                                            position: Qt.vector3d(0.027496, -0.0346399, -0.0180287)
                                                            Node {
                                                                id: joint_267
                                                                objectName: "joint_267"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_266
                                                            objectName: "joint_266"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_265
                                                        objectName: "joint_265"
                                                    }
                                                }
                                                Node {
                                                    id: joint_242
                                                    objectName: "joint_242"
                                                }
                                            }
                                            Node {
                                                id: joint_183
                                                objectName: "joint_183"
                                                position: Qt.vector3d(3.16964e-07, -0.00956835, -0.0966429)
                                                Node {
                                                    id: joint_184
                                                    objectName: "joint_184"
                                                    position: Qt.vector3d(-1.78571e-08, -0.0788269, 0.00160084)
                                                    Node {
                                                        id: joint_185
                                                        objectName: "joint_185"
                                                        position: Qt.vector3d(0.00603784, -0.0796844, -0.010526)
                                                        Node {
                                                            id: joint_271
                                                            objectName: "joint_271"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_186
                                                        objectName: "joint_186"
                                                        position: Qt.vector3d(-0.0399551, -0.0538074, -0.00348185)
                                                        Node {
                                                            id: joint_272
                                                            objectName: "joint_272"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_187
                                                        objectName: "joint_187"
                                                        position: Qt.vector3d(0.0517513, -0.073043, -0.0135067)
                                                        Node {
                                                            id: joint_273
                                                            objectName: "joint_273"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_270
                                                        objectName: "joint_270"
                                                    }
                                                }
                                                Node {
                                                    id: joint_269
                                                    objectName: "joint_269"
                                                }
                                            }
                                            Node {
                                                id: joint_188
                                                objectName: "joint_188"
                                                position: Qt.vector3d(0.00220037, 0.302516, 0.11888)
                                                Node {
                                                    id: joint_189
                                                    objectName: "joint_189"
                                                    position: Qt.vector3d(0.0215026, -0.0345271, 0.0408678)
                                                    Node {
                                                        id: joint_190
                                                        objectName: "joint_190"
                                                        position: Qt.vector3d(0.00239203, -0.0893271, 0.0415528)
                                                        Node {
                                                            id: joint_276
                                                            objectName: "joint_276"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_275
                                                        objectName: "joint_275"
                                                    }
                                                }
                                                Node {
                                                    id: joint_191
                                                    objectName: "joint_191"
                                                    position: Qt.vector3d(0.0672273, -0.0293176, 0.0292984)
                                                    Node {
                                                        id: joint_192
                                                        objectName: "joint_192"
                                                        position: Qt.vector3d(0.027354, -0.0583638, 0.0152318)
                                                        Node {
                                                            id: joint_193
                                                            objectName: "joint_193"
                                                            position: Qt.vector3d(0.00300569, -0.0646229, -0.00377643)
                                                            Node {
                                                                id: joint_279
                                                                objectName: "joint_279"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_278
                                                            objectName: "joint_278"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_194
                                                        objectName: "joint_194"
                                                        position: Qt.vector3d(0.00637266, -0.0489655, 0.0388135)
                                                        Node {
                                                            id: joint_195
                                                            objectName: "joint_195"
                                                            position: Qt.vector3d(-0.00276212, -0.0701417, 0.00232133)
                                                            Node {
                                                                id: joint_281
                                                                objectName: "joint_281"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_280
                                                            objectName: "joint_280"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_277
                                                        objectName: "joint_277"
                                                    }
                                                }
                                                Node {
                                                    id: joint_196
                                                    objectName: "joint_196"
                                                    position: Qt.vector3d(-0.0205496, -0.0200514, 0.0352605)
                                                    Node {
                                                        id: joint_197
                                                        objectName: "joint_197"
                                                        position: Qt.vector3d(-0.00105014, -0.0598643, 0.0442613)
                                                        Node {
                                                            id: joint_198
                                                            objectName: "joint_198"
                                                            position: Qt.vector3d(0.00893248, -0.0453856, 0.0096723)
                                                            Node {
                                                                id: joint_284
                                                                objectName: "joint_284"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_199
                                                            objectName: "joint_199"
                                                            position: Qt.vector3d(0.0343063, -0.0370587, 0.0211017)
                                                            Node {
                                                                id: joint_200
                                                                objectName: "joint_200"
                                                                position: Qt.vector3d(0.0225657, -0.0421344, -0.00191379)
                                                                Node {
                                                                    id: joint_286
                                                                    objectName: "joint_286"
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_285
                                                                objectName: "joint_285"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_201
                                                            objectName: "joint_201"
                                                            position: Qt.vector3d(-0.0249777, -0.03025, -0.00161526)
                                                            Node {
                                                                id: joint_202
                                                                objectName: "joint_202"
                                                                position: Qt.vector3d(0.0183334, -0.0547128, -0.00549115)
                                                                Node {
                                                                    id: joint_288
                                                                    objectName: "joint_288"
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_287
                                                                objectName: "joint_287"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_283
                                                            objectName: "joint_283"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_282
                                                        objectName: "joint_282"
                                                    }
                                                }
                                                Node {
                                                    id: joint_274
                                                    objectName: "joint_274"
                                                }
                                            }
                                            Node {
                                                id: joint_203
                                                objectName: "joint_203"
                                                position: Qt.vector3d(0.126, 0.258045, 0.0835349)
                                                Node {
                                                    id: joint_204
                                                    objectName: "joint_204"
                                                    position: Qt.vector3d(0.0240357, -0.101731, -0.00367473)
                                                    Node {
                                                        id: joint_205
                                                        objectName: "joint_205"
                                                        position: Qt.vector3d(-0.0172937, -0.0955099, 0.0104899)
                                                        Node {
                                                            id: joint_206
                                                            objectName: "joint_206"
                                                            position: Qt.vector3d(-0.0412817, -0.0555943, 0.0254075)
                                                            Node {
                                                                id: joint_292
                                                                objectName: "joint_292"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_291
                                                            objectName: "joint_291"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_207
                                                        objectName: "joint_207"
                                                        position: Qt.vector3d(-0.0320398, -0.0715013, 0.0475516)
                                                        Node {
                                                            id: joint_293
                                                            objectName: "joint_293"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_290
                                                        objectName: "joint_290"
                                                    }
                                                }
                                                Node {
                                                    id: joint_208
                                                    objectName: "joint_208"
                                                    position: Qt.vector3d(0.0298993, -0.0581801, -0.0635343)
                                                    Node {
                                                        id: joint_209
                                                        objectName: "joint_209"
                                                        position: Qt.vector3d(0.00687785, -0.108435, -0.0112902)
                                                        Node {
                                                            id: joint_210
                                                            objectName: "joint_210"
                                                            position: Qt.vector3d(-0.0287384, -0.087989, 0.0238869)
                                                            Node {
                                                                id: joint_211
                                                                objectName: "joint_211"
                                                                position: Qt.vector3d(-0.0438267, -0.0327582, 0.0441342)
                                                                Node {
                                                                    id: joint_297
                                                                    objectName: "joint_297"
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_296
                                                                objectName: "joint_296"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_212
                                                            objectName: "joint_212"
                                                            position: Qt.vector3d(-0.0149213, -0.103579, 0.00081087)
                                                            Node {
                                                                id: joint_298
                                                                objectName: "joint_298"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_295
                                                            objectName: "joint_295"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_294
                                                        objectName: "joint_294"
                                                    }
                                                }
                                                Node {
                                                    id: joint_289
                                                    objectName: "joint_289"
                                                }
                                            }
                                            Node {
                                                id: joint_213
                                                objectName: "joint_213"
                                                position: Qt.vector3d(0.172897, 0.14152, -0.0592831)
                                                Node {
                                                    id: joint_214
                                                    objectName: "joint_214"
                                                    position: Qt.vector3d(-0.0155571, -0.12554, 0.00737146)
                                                    Node {
                                                        id: joint_215
                                                        objectName: "joint_215"
                                                        position: Qt.vector3d(-0.0598452, -0.0770427, 0.0647765)
                                                        Node {
                                                            id: joint_301
                                                            objectName: "joint_301"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_300
                                                        objectName: "joint_300"
                                                    }
                                                }
                                                Node {
                                                    id: joint_216
                                                    objectName: "joint_216"
                                                    position: Qt.vector3d(0.0268743, -0.0380456, 0.00273403)
                                                    Node {
                                                        id: joint_217
                                                        objectName: "joint_217"
                                                        position: Qt.vector3d(0.005247, -0.109546, -0.000911977)
                                                        Node {
                                                            id: joint_303
                                                            objectName: "joint_303"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_302
                                                        objectName: "joint_302"
                                                    }
                                                }
                                                Node {
                                                    id: joint_299
                                                    objectName: "joint_299"
                                                }
                                            }
                                            Node {
                                                id: joint_218
                                                objectName: "joint_218"
                                                position: Qt.vector3d(-0.126591, 0.25326, 0.0845204)
                                                Node {
                                                    id: joint_219
                                                    objectName: "joint_219"
                                                    position: Qt.vector3d(-0.011953, -0.0903418, 0.00454498)
                                                    Node {
                                                        id: joint_220
                                                        objectName: "joint_220"
                                                        position: Qt.vector3d(0.0144651, -0.0846026, 0.021552)
                                                        Node {
                                                            id: joint_221
                                                            objectName: "joint_221"
                                                            position: Qt.vector3d(0.0304854, -0.0397456, 0.0278525)
                                                            Node {
                                                                id: joint_307
                                                                objectName: "joint_307"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_306
                                                            objectName: "joint_306"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_222
                                                        objectName: "joint_222"
                                                        position: Qt.vector3d(-0.0141764, -0.0401069, -0.0627891)
                                                        Node {
                                                            id: joint_223
                                                            objectName: "joint_223"
                                                            position: Qt.vector3d(0.0278964, -0.0731599, 0.0275514)
                                                            Node {
                                                                id: joint_309
                                                                objectName: "joint_309"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_308
                                                            objectName: "joint_308"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_224
                                                        objectName: "joint_224"
                                                        position: Qt.vector3d(0.0289533, -0.0718684, 0.0501206)
                                                        Node {
                                                            id: joint_310
                                                            objectName: "joint_310"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_305
                                                        objectName: "joint_305"
                                                    }
                                                }
                                                Node {
                                                    id: joint_241
                                                    objectName: "joint_241"
                                                    position: Qt.vector3d(0.016832, -0.0880288, 0.0517263)
                                                    Node {
                                                        id: joint_327
                                                        objectName: "joint_327"
                                                    }
                                                }
                                                Node {
                                                    id: joint_304
                                                    objectName: "joint_304"
                                                }
                                            }
                                            Node {
                                                id: joint_225
                                                objectName: "joint_225"
                                                position: Qt.vector3d(-0.141094, 0.24376, -0.0330515)
                                                Node {
                                                    id: joint_226
                                                    objectName: "joint_226"
                                                    position: Qt.vector3d(-0.0280323, -0.106449, -0.0300999)
                                                    Node {
                                                        id: joint_227
                                                        objectName: "joint_227"
                                                        position: Qt.vector3d(0.00501914, -0.0971445, 0.0215508)
                                                        Node {
                                                            id: joint_228
                                                            objectName: "joint_228"
                                                            position: Qt.vector3d(0.0412612, -0.0536695, 0.0719274)
                                                            Node {
                                                                id: joint_314
                                                                objectName: "joint_314"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_229
                                                            objectName: "joint_229"
                                                            position: Qt.vector3d(0.0393187, -0.0739812, 0.0570153)
                                                            Node {
                                                                id: joint_315
                                                                objectName: "joint_315"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_230
                                                            objectName: "joint_230"
                                                            position: Qt.vector3d(0.0160757, -0.0523382, -0.000952661)
                                                            Node {
                                                                id: joint_231
                                                                objectName: "joint_231"
                                                                position: Qt.vector3d(0.0526741, -0.0585444, 0.0690652)
                                                                Node {
                                                                    id: joint_317
                                                                    objectName: "joint_317"
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_316
                                                                objectName: "joint_316"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_313
                                                            objectName: "joint_313"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_312
                                                        objectName: "joint_312"
                                                    }
                                                }
                                                Node {
                                                    id: joint_232
                                                    objectName: "joint_232"
                                                    position: Qt.vector3d(-0.0300905, -0.0409156, -0.00418672)
                                                    Node {
                                                        id: joint_233
                                                        objectName: "joint_233"
                                                        position: Qt.vector3d(-0.0279897, -0.0926399, -0.0427064)
                                                        Node {
                                                            id: joint_234
                                                            objectName: "joint_234"
                                                            position: Qt.vector3d(-0.0052043, -0.10946, -0.0178367)
                                                            Node {
                                                                id: joint_320
                                                                objectName: "joint_320"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_319
                                                            objectName: "joint_319"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_318
                                                        objectName: "joint_318"
                                                    }
                                                }
                                                Node {
                                                    id: joint_311
                                                    objectName: "joint_311"
                                                }
                                            }
                                            Node {
                                                id: joint_235
                                                objectName: "joint_235"
                                                position: Qt.vector3d(0.0123633, 0.345325, 0.11591)
                                                Node {
                                                    id: joint_236
                                                    objectName: "joint_236"
                                                    position: Qt.vector3d(0.0351367, -0.0379456, 0.0856023)
                                                    Node {
                                                        id: joint_237
                                                        objectName: "joint_237"
                                                        position: Qt.vector3d(0.0160519, -0.0873577, 0.0482355)
                                                        Node {
                                                            id: joint_323
                                                            objectName: "joint_323"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_322
                                                        objectName: "joint_322"
                                                    }
                                                }
                                                Node {
                                                    id: joint_321
                                                    objectName: "joint_321"
                                                }
                                            }
                                            Node {
                                                id: joint_238
                                                objectName: "joint_238"
                                                position: Qt.vector3d(-0.0214646, 0.341451, 0.112702)
                                                Node {
                                                    id: joint_239
                                                    objectName: "joint_239"
                                                    position: Qt.vector3d(-0.0499332, -0.0575327, 0.0513333)
                                                    Node {
                                                        id: joint_240
                                                        objectName: "joint_240"
                                                        position: Qt.vector3d(-0.0224546, -0.0826084, 0.0163423)
                                                        Node {
                                                            id: joint_326
                                                            objectName: "joint_326"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_325
                                                        objectName: "joint_325"
                                                    }
                                                }
                                                Node {
                                                    id: joint_324
                                                    objectName: "joint_324"
                                                }
                                            }
                                            Node {
                                                id: joint_603
                                                objectName: "joint_603"
                                                position: Qt.vector3d(5.3125e-07, 0.0245465, 0.162135)
                                            }
                                            Node {
                                                id: joint_604
                                                objectName: "joint_604"
                                                position: Qt.vector3d(-0.024817, -0.0100822, 0.133913)
                                            }
                                            Node {
                                                id: joint_605
                                                objectName: "joint_605"
                                                position: Qt.vector3d(0.0248179, -0.010082, 0.133913)
                                            }
                                            Node {
                                                id: joint_606
                                                objectName: "joint_606"
                                                position: Qt.vector3d(0.145593, 0.274699, -0.0743411)
                                                Node {
                                                    id: joint_607
                                                    objectName: "joint_607"
                                                    position: Qt.vector3d(0.0106691, 0.00780705, -0.00320825)
                                                    Node {
                                                        id: joint_608
                                                        objectName: "joint_608"
                                                        position: Qt.vector3d(0.00800829, -0.020695, -0.00850012)
                                                        Node {
                                                            id: joint_622
                                                            objectName: "joint_622"
                                                            position: Qt.vector3d(-3.40598e-08, -2.72478e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_621
                                                        objectName: "joint_621"
                                                        position: Qt.vector3d(-1.70299e-08, 5.44957e-07, 3.40598e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_609
                                                    objectName: "joint_609"
                                                    position: Qt.vector3d(0.00848436, 0.000497273, 0.00964843)
                                                    Node {
                                                        id: joint_610
                                                        objectName: "joint_610"
                                                        position: Qt.vector3d(0.0248803, -0.0451548, 0.0284715)
                                                        Node {
                                                            id: joint_624
                                                            objectName: "joint_624"
                                                            position: Qt.vector3d(-6.81196e-08, -5.44957e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_623
                                                        objectName: "joint_623"
                                                        position: Qt.vector3d(5.10897e-08, 2.72478e-07, 1.70299e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_611
                                                    objectName: "joint_611"
                                                    position: Qt.vector3d(-0.000514303, 0.00286783, -0.0113716)
                                                    Node {
                                                        id: joint_612
                                                        objectName: "joint_612"
                                                        position: Qt.vector3d(-0.00607844, -0.0305413, -0.0515213)
                                                        Node {
                                                            id: joint_626
                                                            objectName: "joint_626"
                                                            position: Qt.vector3d(0, -5.44957e-07, -5.10897e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_625
                                                        objectName: "joint_625"
                                                        position: Qt.vector3d(0, -2.72478e-07, -5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_620
                                                    objectName: "joint_620"
                                                    position: Qt.vector3d(-1.70299e-08, 2.72478e-07, -6.81196e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_613
                                                objectName: "joint_613"
                                                position: Qt.vector3d(-0.145593, 0.274698, -0.0743411)
                                                Node {
                                                    id: joint_614
                                                    objectName: "joint_614"
                                                    position: Qt.vector3d(-0.010669, 0.00780705, -0.00320854)
                                                    Node {
                                                        id: joint_615
                                                        objectName: "joint_615"
                                                        position: Qt.vector3d(-0.00800828, -0.020695, -0.00849957)
                                                        Node {
                                                            id: joint_629
                                                            objectName: "joint_629"
                                                            position: Qt.vector3d(6.81196e-08, 0, 6.81196e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_628
                                                        objectName: "joint_628"
                                                        position: Qt.vector3d(-6.81196e-08, -5.44957e-07, 5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_616
                                                    objectName: "joint_616"
                                                    position: Qt.vector3d(-0.00848435, 0.000497001, 0.00964839)
                                                    Node {
                                                        id: joint_617
                                                        objectName: "joint_617"
                                                        position: Qt.vector3d(-0.0248804, -0.0451548, 0.0284717)
                                                        Node {
                                                            id: joint_631
                                                            objectName: "joint_631"
                                                            position: Qt.vector3d(5.10897e-08, 0, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_630
                                                        objectName: "joint_630"
                                                        position: Qt.vector3d(-5.10897e-08, -8.17435e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_618
                                                    objectName: "joint_618"
                                                    position: Qt.vector3d(0.000514286, 0.00286783, -0.0113719)
                                                    Node {
                                                        id: joint_619
                                                        objectName: "joint_619"
                                                        position: Qt.vector3d(0.00607812, -0.0305413, -0.0515214)
                                                        Node {
                                                            id: joint_633
                                                            objectName: "joint_633"
                                                            position: Qt.vector3d(0, -2.72478e-07, -6.81196e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_632
                                                        objectName: "joint_632"
                                                        position: Qt.vector3d(3.40598e-08, 0, -1.70299e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_627
                                                    objectName: "joint_627"
                                                    position: Qt.vector3d(3.40598e-08, 5.44957e-07, -5.10897e-08)
                                                }
                                            }
                                        }
                                        Node {
                                            id: shoulder_helper_l
                                            objectName: "shoulder_helper_l"
                                            position: Qt.vector3d(0.0390237, 0.0736414, -0.00103229)
                                        }
                                        Node {
                                            id: shoulder_helper_r
                                            objectName: "shoulder_helper_r"
                                            position: Qt.vector3d(-0.0390234, 0.0736414, -0.00103229)
                                        }
                                    }
                                    Node {
                                        id: joint_027
                                        objectName: "joint_027"
                                        position: Qt.vector3d(0.0217689, 0.315163, -0.103704)
                                        Node {
                                            id: joint_028
                                            objectName: "joint_028"
                                            Node {
                                                id: joint_029
                                                objectName: "joint_029"
                                                position: Qt.vector3d(0.161802, -0.0415925, -0.0035398)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_032
                                                        objectName: "joint_032"
                                                        position: Qt.vector3d(0.188476, -0.141731, -0.00367657)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.125651, -0.0944872, -0.00493692)
                                                            Node {
                                                                id: joint_037
                                                                objectName: "joint_037"
                                                                position: Qt.vector3d(0.182525, -0.137274, 0.00699297)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.121684, -0.0915154, 0.00466199)
                                                                    Node {
                                                                        id: joint_123
                                                                        objectName: "joint_123"
                                                                        position: Qt.vector3d(0.0715435, -0.0510033, 0.00214056)
                                                                    }
                                                                    Node {
                                                                        id: joint_124
                                                                        objectName: "joint_124"
                                                                        position: Qt.vector3d(0.00871965, -0.0182116, 0.0222403)
                                                                        Node {
                                                                            id: joint_125
                                                                            objectName: "joint_125"
                                                                            position: Qt.vector3d(0.0327575, -0.0413754, 0.0336155)
                                                                            Node {
                                                                                id: joint_126
                                                                                objectName: "joint_126"
                                                                                position: Qt.vector3d(0.0250876, -0.0283218, 0.026109)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.106412, -0.0645876, 0.0328779)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0403357, -0.0343707, -0.00107199)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0285784, -0.0185554, -0.00104272)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.109628, -0.0630935, 0.00585066)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0402152, -0.0346429, -0.00133189)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0351459, -0.0221946, -0.000986159)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.101115, -0.0646903, -0.0201138)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0387548, -0.033155, -0.0024132)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0325398, -0.0192078, -0.00146177)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0835747, -0.0676956, -0.0418951)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.03448, -0.0301785, -0.00282994)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0195699, -0.0133734, -0.00129764)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_810
                                                                    objectName: "joint_810"
                                                                    position: Qt.vector3d(0.0597506, -0.0431328, 0.0405644)
                                                                    Node {
                                                                        id: joint_830
                                                                        objectName: "joint_830"
                                                                        position: Qt.vector3d(0.0309381, -0.0241716, 0.0207724)
                                                                        Node {
                                                                            id: joint_850
                                                                            objectName: "joint_850"
                                                                            position: Qt.vector3d(0.030938, -0.0241713, 0.0213373)
                                                                            Node {
                                                                                id: joint_870
                                                                                objectName: "joint_870"
                                                                                position: Qt.vector3d(0.030938, -0.0241717, 0.0239499)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_811
                                                                    objectName: "joint_811"
                                                                    position: Qt.vector3d(0.0444452, -0.0622786, 0.0377441)
                                                                    Node {
                                                                        id: joint_831
                                                                        objectName: "joint_831"
                                                                        position: Qt.vector3d(0.0268335, -0.0304042, 0.0197557)
                                                                        Node {
                                                                            id: joint_851
                                                                            objectName: "joint_851"
                                                                            position: Qt.vector3d(0.0258421, -0.0306283, 0.020293)
                                                                            Node {
                                                                                id: joint_871
                                                                                objectName: "joint_871"
                                                                                position: Qt.vector3d(0.027267, -0.0288865, 0.0227777)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_812
                                                                    objectName: "joint_812"
                                                                    position: Qt.vector3d(0.0290084, -0.0783709, 0.0295595)
                                                                    Node {
                                                                        id: joint_832
                                                                        objectName: "joint_832"
                                                                        position: Qt.vector3d(0.0239833, -0.0366328, 0.0168052)
                                                                        Node {
                                                                            id: joint_852
                                                                            objectName: "joint_852"
                                                                            position: Qt.vector3d(0.0212011, -0.0364146, 0.0172622)
                                                                            Node {
                                                                                id: joint_872
                                                                                objectName: "joint_872"
                                                                                position: Qt.vector3d(0.0239751, -0.0331504, 0.0193759)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_813
                                                                    objectName: "joint_813"
                                                                    position: Qt.vector3d(0.0156576, -0.0903455, 0.0168117)
                                                                    Node {
                                                                        id: joint_833
                                                                        objectName: "joint_833"
                                                                        position: Qt.vector3d(0.0222968, -0.0419851, 0.0122097)
                                                                        Node {
                                                                            id: joint_853
                                                                            objectName: "joint_853"
                                                                            position: Qt.vector3d(0.0174885, -0.0409802, 0.0125417)
                                                                            Node {
                                                                                id: joint_873
                                                                                objectName: "joint_873"
                                                                                position: Qt.vector3d(0.021376, -0.0365415, 0.0140774)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_814
                                                                    objectName: "joint_814"
                                                                    position: Qt.vector3d(0.00657266, -0.0976622, 0.000748413)
                                                                    Node {
                                                                        id: joint_834
                                                                        objectName: "joint_834"
                                                                        position: Qt.vector3d(0.0214825, -0.0456125, 0.00641901)
                                                                        Node {
                                                                            id: joint_854
                                                                            objectName: "joint_854"
                                                                            position: Qt.vector3d(0.0150911, -0.0438991, 0.00659359)
                                                                            Node {
                                                                                id: joint_874
                                                                                objectName: "joint_874"
                                                                                position: Qt.vector3d(0.0197135, -0.0387223, 0.00740092)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_815
                                                                    objectName: "joint_815"
                                                                    position: Qt.vector3d(0.00334924, -0.100116, -0.0170578)
                                                                    Node {
                                                                        id: joint_835
                                                                        objectName: "joint_835"
                                                                        position: Qt.vector3d(0.0212507, -0.0468969, 0)
                                                                        Node {
                                                                            id: joint_855
                                                                            objectName: "joint_855"
                                                                            position: Qt.vector3d(0.0142625, -0.0449029, 0)
                                                                            Node {
                                                                                id: joint_875
                                                                                objectName: "joint_875"
                                                                                position: Qt.vector3d(0.0191417, -0.0394742, 0)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_816
                                                                    objectName: "joint_816"
                                                                    position: Qt.vector3d(0.00657266, -0.0976622, -0.0350903)
                                                                    Node {
                                                                        id: joint_836
                                                                        objectName: "joint_836"
                                                                        position: Qt.vector3d(0.0214825, -0.0456125, -0.00641901)
                                                                        Node {
                                                                            id: joint_856
                                                                            objectName: "joint_856"
                                                                            position: Qt.vector3d(0.0150911, -0.0438991, -0.00659359)
                                                                            Node {
                                                                                id: joint_876
                                                                                objectName: "joint_876"
                                                                                position: Qt.vector3d(0.0197135, -0.0387223, -0.00740092)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_817
                                                                    objectName: "joint_817"
                                                                    position: Qt.vector3d(0.0156576, -0.0903455, -0.0513577)
                                                                    Node {
                                                                        id: joint_837
                                                                        objectName: "joint_837"
                                                                        position: Qt.vector3d(0.0222968, -0.0419851, -0.0122097)
                                                                        Node {
                                                                            id: joint_857
                                                                            objectName: "joint_857"
                                                                            position: Qt.vector3d(0.0174885, -0.0409802, -0.0125418)
                                                                            Node {
                                                                                id: joint_877
                                                                                objectName: "joint_877"
                                                                                position: Qt.vector3d(0.021376, -0.0365415, -0.0140774)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_818
                                                                    objectName: "joint_818"
                                                                    position: Qt.vector3d(0.0290084, -0.0783709, -0.0642675)
                                                                    Node {
                                                                        id: joint_838
                                                                        objectName: "joint_838"
                                                                        position: Qt.vector3d(0.0239833, -0.0366328, -0.0168052)
                                                                        Node {
                                                                            id: joint_858
                                                                            objectName: "joint_858"
                                                                            position: Qt.vector3d(0.0212011, -0.0364146, -0.0172622)
                                                                            Node {
                                                                                id: joint_878
                                                                                objectName: "joint_878"
                                                                                position: Qt.vector3d(0.0239751, -0.0331504, -0.0193759)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_819
                                                                    objectName: "joint_819"
                                                                    position: Qt.vector3d(0.0444452, -0.0622786, -0.0725561)
                                                                    Node {
                                                                        id: joint_839
                                                                        objectName: "joint_839"
                                                                        position: Qt.vector3d(0.0268335, -0.0304042, -0.0197557)
                                                                        Node {
                                                                            id: joint_859
                                                                            objectName: "joint_859"
                                                                            position: Qt.vector3d(0.0258421, -0.0306283, -0.020293)
                                                                            Node {
                                                                                id: joint_879
                                                                                objectName: "joint_879"
                                                                                position: Qt.vector3d(0.027267, -0.0288865, -0.0227777)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_820
                                                                    objectName: "joint_820"
                                                                    position: Qt.vector3d(0.0597506, -0.0431328, -0.0754122)
                                                                    Node {
                                                                        id: joint_840
                                                                        objectName: "joint_840"
                                                                        position: Qt.vector3d(0.0309381, -0.0241716, -0.0207724)
                                                                        Node {
                                                                            id: joint_860
                                                                            objectName: "joint_860"
                                                                            position: Qt.vector3d(0.030938, -0.0241713, -0.0213373)
                                                                            Node {
                                                                                id: joint_880
                                                                                objectName: "joint_880"
                                                                                position: Qt.vector3d(0.030938, -0.0241717, -0.0239499)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_821
                                                                    objectName: "joint_821"
                                                                    position: Qt.vector3d(0.0719877, -0.0242267, -0.0725561)
                                                                    Node {
                                                                        id: joint_841
                                                                        objectName: "joint_841"
                                                                        position: Qt.vector3d(0.0359168, -0.0187784, -0.0197557)
                                                                        Node {
                                                                            id: joint_861
                                                                            objectName: "joint_861"
                                                                            position: Qt.vector3d(0.0359646, -0.0176721, -0.020293)
                                                                            Node {
                                                                                id: joint_881
                                                                                objectName: "joint_881"
                                                                                position: Qt.vector3d(0.0346187, -0.0194766, -0.0227777)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_822
                                                                    objectName: "joint_822"
                                                                    position: Qt.vector3d(0.0813975, -0.00599207, -0.0642675)
                                                                    Node {
                                                                        id: joint_842
                                                                        objectName: "joint_842"
                                                                        position: Qt.vector3d(0.0412605, -0.0145189, -0.0168052)
                                                                        Node {
                                                                            id: joint_862
                                                                            objectName: "joint_862"
                                                                            position: Qt.vector3d(0.0404553, -0.0117704, -0.0172622)
                                                                            Node {
                                                                                id: joint_882
                                                                                objectName: "joint_882"
                                                                                position: Qt.vector3d(0.037959, -0.0152518, -0.0193759)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_823
                                                                    objectName: "joint_823"
                                                                    position: Qt.vector3d(0.087765, 0.00927557, -0.0513577)
                                                                    Node {
                                                                        id: joint_843
                                                                        objectName: "joint_843"
                                                                        position: Qt.vector3d(0.0460769, -0.011548, -0.0122097)
                                                                        Node {
                                                                            id: joint_863
                                                                            objectName: "joint_863"
                                                                            position: Qt.vector3d(0.0439896, -0.00706046, -0.0125417)
                                                                            Node {
                                                                                id: joint_883
                                                                                objectName: "joint_883"
                                                                                position: Qt.vector3d(0.0406231, -0.0119062, -0.0140774)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_824
                                                                    objectName: "joint_824"
                                                                    position: Qt.vector3d(0.09134, 0.0194492, -0.0350903)
                                                                    Node {
                                                                        id: joint_844
                                                                        objectName: "joint_844"
                                                                        position: Qt.vector3d(0.0494377, -0.00983143, -0.00641901)
                                                                        Node {
                                                                            id: joint_864
                                                                            objectName: "joint_864"
                                                                            position: Qt.vector3d(0.046245, -0.0040241, -0.00659359)
                                                                            Node {
                                                                                id: joint_884
                                                                                objectName: "joint_884"
                                                                                position: Qt.vector3d(0.0423398, -0.00976181, -0.00740092)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_825
                                                                    objectName: "joint_825"
                                                                    position: Qt.vector3d(0.0924789, 0.0230222, -0.0170578)
                                                                    Node {
                                                                        id: joint_845
                                                                        objectName: "joint_845"
                                                                        position: Qt.vector3d(0.0506445, -0.00927462, 0)
                                                                        Node {
                                                                            id: joint_865
                                                                            objectName: "joint_865"
                                                                            position: Qt.vector3d(0.0470196, -0.0029756, 0)
                                                                            Node {
                                                                                id: joint_885
                                                                                objectName: "joint_885"
                                                                                position: Qt.vector3d(0.0429324, -0.00902353, 0)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_826
                                                                    objectName: "joint_826"
                                                                    position: Qt.vector3d(0.09134, 0.0194492, 0.000748413)
                                                                    Node {
                                                                        id: joint_846
                                                                        objectName: "joint_846"
                                                                        position: Qt.vector3d(0.0494377, -0.00983143, 0.00641901)
                                                                        Node {
                                                                            id: joint_866
                                                                            objectName: "joint_866"
                                                                            position: Qt.vector3d(0.046245, -0.0040241, 0.00659359)
                                                                            Node {
                                                                                id: joint_886
                                                                                objectName: "joint_886"
                                                                                position: Qt.vector3d(0.0423398, -0.00976181, 0.00740092)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_827
                                                                    objectName: "joint_827"
                                                                    position: Qt.vector3d(0.087765, 0.00927557, 0.0168117)
                                                                    Node {
                                                                        id: joint_847
                                                                        objectName: "joint_847"
                                                                        position: Qt.vector3d(0.0460769, -0.011548, 0.0122097)
                                                                        Node {
                                                                            id: joint_867
                                                                            objectName: "joint_867"
                                                                            position: Qt.vector3d(0.0439896, -0.00706046, 0.0125417)
                                                                            Node {
                                                                                id: joint_887
                                                                                objectName: "joint_887"
                                                                                position: Qt.vector3d(0.0406231, -0.0119062, 0.0140774)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_828
                                                                    objectName: "joint_828"
                                                                    position: Qt.vector3d(0.0813975, -0.00599207, 0.0295595)
                                                                    Node {
                                                                        id: joint_848
                                                                        objectName: "joint_848"
                                                                        position: Qt.vector3d(0.0412605, -0.0145189, 0.0168052)
                                                                        Node {
                                                                            id: joint_868
                                                                            objectName: "joint_868"
                                                                            position: Qt.vector3d(0.0404553, -0.0117704, 0.0172622)
                                                                            Node {
                                                                                id: joint_888
                                                                                objectName: "joint_888"
                                                                                position: Qt.vector3d(0.037959, -0.0152518, 0.0193759)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_829
                                                                    objectName: "joint_829"
                                                                    position: Qt.vector3d(0.0719877, -0.0242267, 0.0377441)
                                                                    Node {
                                                                        id: joint_849
                                                                        objectName: "joint_849"
                                                                        position: Qt.vector3d(0.0359168, -0.0187784, 0.0197557)
                                                                        Node {
                                                                            id: joint_869
                                                                            objectName: "joint_869"
                                                                            position: Qt.vector3d(0.0359646, -0.0176721, 0.020293)
                                                                            Node {
                                                                                id: joint_889
                                                                                objectName: "joint_889"
                                                                                position: Qt.vector3d(0.0346187, -0.0194766, 0.0227777)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_038
                                                                objectName: "joint_038"
                                                                position: Qt.vector3d(0.0973467, -0.0732125, 0.00372958)
                                                            }
                                                            Node {
                                                                id: joint_039
                                                                objectName: "joint_039"
                                                                position: Qt.vector3d(0.158189, -0.11897, 0.00606057)
                                                            }
                                                            Node {
                                                                id: joint_040
                                                                objectName: "joint_040"
                                                                position: Qt.vector3d(0.21903, -0.164728, 0.00839157)
                                                            }
                                                            Node {
                                                                id: joint_043
                                                                objectName: "joint_043"
                                                                position: Qt.vector3d(0.304209, -0.228789, 0.011655)
                                                            }
                                                            Node {
                                                                id: joint_567
                                                                objectName: "joint_567"
                                                                position: Qt.vector3d(0.183157, -0.0784567, 0.00382692)
                                                                Node {
                                                                    id: joint_568
                                                                    objectName: "joint_568"
                                                                    position: Qt.vector3d(-6.81196e-08, 2.72478e-07, 8.51495e-09)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_569
                                                                objectName: "joint_569"
                                                                position: Qt.vector3d(0.175067, -0.0767561, 0.01292)
                                                                Node {
                                                                    id: joint_570
                                                                    objectName: "joint_570"
                                                                    position: Qt.vector3d(0.00852176, -0.00873252, 0.0198899)
                                                                    Node {
                                                                        id: joint_574
                                                                        objectName: "joint_574"
                                                                        position: Qt.vector3d(-6.81196e-08, 4.08718e-07, 0)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_573
                                                                    objectName: "joint_573"
                                                                    position: Qt.vector3d(0, 4.08718e-07, 0)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_571
                                                                objectName: "joint_571"
                                                                position: Qt.vector3d(0.175241, -0.0767175, -0.00431915)
                                                                Node {
                                                                    id: joint_572
                                                                    objectName: "joint_572"
                                                                    position: Qt.vector3d(0.00739513, -0.0067809, -0.0187488)
                                                                    Node {
                                                                        id: joint_576
                                                                        objectName: "joint_576"
                                                                        position: Qt.vector3d(6.81196e-08, -4.08718e-07, 0)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_575
                                                                    objectName: "joint_575"
                                                                    position: Qt.vector3d(0, 4.08718e-07, 8.51495e-09)
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_033
                                                        objectName: "joint_033"
                                                        position: Qt.vector3d(0.100521, -0.0755899, -0.00196084)
                                                    }
                                                    Node {
                                                        id: joint_034
                                                        objectName: "joint_034"
                                                        position: Qt.vector3d(0.163346, -0.122834, -0.00318636)
                                                    }
                                                    Node {
                                                        id: joint_035
                                                        objectName: "joint_035"
                                                        position: Qt.vector3d(0.226172, -0.170077, -0.00441188)
                                                    }
                                                    Node {
                                                        id: elbow_helper_l
                                                        objectName: "elbow_helper_l"
                                                        position: Qt.vector3d(0.314127, -0.236218, -0.00861348)
                                                    }
                                                    Node {
                                                        id: joint_587
                                                        objectName: "joint_587"
                                                        position: Qt.vector3d(0.0746432, -0.066303, -0.0670847)
                                                        Node {
                                                            id: joint_588
                                                            objectName: "joint_588"
                                                            position: Qt.vector3d(0.0563187, -0.0431382, -0.00592579)
                                                            Node {
                                                                id: joint_589
                                                                objectName: "joint_589"
                                                                position: Qt.vector3d(0.0563188, -0.0431384, -0.00592586)
                                                                Node {
                                                                    id: joint_590
                                                                    objectName: "joint_590"
                                                                    position: Qt.vector3d(0.0563186, -0.0431382, -0.00592583)
                                                                    Node {
                                                                        id: joint_598
                                                                        objectName: "joint_598"
                                                                        position: Qt.vector3d(-1.02179e-07, 6.81196e-07, 5.10897e-08)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_597
                                                                    objectName: "joint_597"
                                                                    position: Qt.vector3d(-1.02179e-07, 4.08718e-07, -5.10897e-08)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_596
                                                                objectName: "joint_596"
                                                                position: Qt.vector3d(-1.02179e-07, 2.72478e-07, -5.10897e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_595
                                                            objectName: "joint_595"
                                                            position: Qt.vector3d(-8.51495e-08, 2.72478e-07, 1.70299e-08)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_110
                                                objectName: "joint_110"
                                                position: Qt.vector3d(0.161802, -0.0415925, -0.00353983)
                                            }
                                            Node {
                                                id: joint_463
                                                objectName: "joint_463"
                                                position: Qt.vector3d(0.0364594, -0.00401933, -0.0733262)
                                                Node {
                                                    id: joint_464
                                                    objectName: "joint_464"
                                                    position: Qt.vector3d(0.0463542, -0.109908, -0.0124508)
                                                    Node {
                                                        id: joint_465
                                                        objectName: "joint_465"
                                                        position: Qt.vector3d(0.0317974, -0.111306, 0.0398941)
                                                        Node {
                                                            id: joint_473
                                                            objectName: "joint_473"
                                                            position: Qt.vector3d(0, -2.72478e-07, 1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_466
                                                        objectName: "joint_466"
                                                        position: Qt.vector3d(0.0458885, -0.00766999, 0.0124126)
                                                        Node {
                                                            id: joint_474
                                                            objectName: "joint_474"
                                                            position: Qt.vector3d(-1.70299e-08, 8.17435e-07, -6.81196e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_472
                                                        objectName: "joint_472"
                                                        position: Qt.vector3d(0, 8.17435e-07, -3.40598e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_471
                                                    objectName: "joint_471"
                                                    position: Qt.vector3d(0, -2.72478e-07, -1.70299e-08)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_056
                                        objectName: "joint_056"
                                        position: Qt.vector3d(-0.0217686, 0.315163, -0.103704)
                                        Node {
                                            id: joint_057
                                            objectName: "joint_057"
                                            Node {
                                                id: joint_058
                                                objectName: "joint_058"
                                                position: Qt.vector3d(-0.161802, -0.0415925, -0.0035398)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_061
                                                        objectName: "joint_061"
                                                        position: Qt.vector3d(-0.188476, -0.141731, -0.00367656)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.125651, -0.0944872, -0.00493693)
                                                            Node {
                                                                id: joint_066
                                                                objectName: "joint_066"
                                                                position: Qt.vector3d(-0.182525, -0.137274, 0.00699297)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.121684, -0.0915154, 0.00466199)
                                                                    Node {
                                                                        id: joint_122
                                                                        objectName: "joint_122"
                                                                        position: Qt.vector3d(-0.0715435, -0.0510033, 0.00214056)
                                                                    }
                                                                    Node {
                                                                        id: joint_139
                                                                        objectName: "joint_139"
                                                                        position: Qt.vector3d(-0.00871979, -0.0182118, 0.0222411)
                                                                        Node {
                                                                            id: joint_140
                                                                            objectName: "joint_140"
                                                                            position: Qt.vector3d(-0.0327576, -0.0413753, 0.0336156)
                                                                            Node {
                                                                                id: joint_141
                                                                                objectName: "joint_141"
                                                                                position: Qt.vector3d(-0.0250875, -0.0283219, 0.026109)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_142
                                                                        objectName: "joint_142"
                                                                        position: Qt.vector3d(-0.106412, -0.0645879, 0.032879)
                                                                        Node {
                                                                            id: joint_143
                                                                            objectName: "joint_143"
                                                                            position: Qt.vector3d(-0.0403358, -0.0343708, -0.00107192)
                                                                            Node {
                                                                                id: joint_144
                                                                                objectName: "joint_144"
                                                                                position: Qt.vector3d(-0.0285784, -0.0185551, -0.00104263)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_145
                                                                        objectName: "joint_145"
                                                                        position: Qt.vector3d(-0.109628, -0.0630937, 0.00585177)
                                                                        Node {
                                                                            id: joint_146
                                                                            objectName: "joint_146"
                                                                            position: Qt.vector3d(-0.0402151, -0.034643, -0.00133182)
                                                                            Node {
                                                                                id: joint_147
                                                                                objectName: "joint_147"
                                                                                position: Qt.vector3d(-0.0351459, -0.0221946, -0.000986065)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_148
                                                                        objectName: "joint_148"
                                                                        position: Qt.vector3d(-0.101116, -0.0646907, -0.0201127)
                                                                        Node {
                                                                            id: joint_149
                                                                            objectName: "joint_149"
                                                                            position: Qt.vector3d(-0.0387549, -0.033155, -0.00241309)
                                                                            Node {
                                                                                id: joint_150
                                                                                objectName: "joint_150"
                                                                                position: Qt.vector3d(-0.0325396, -0.0192078, -0.00146174)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_151
                                                                        objectName: "joint_151"
                                                                        position: Qt.vector3d(-0.0835752, -0.067696, -0.0418941)
                                                                        Node {
                                                                            id: joint_152
                                                                            objectName: "joint_152"
                                                                            position: Qt.vector3d(-0.03448, -0.0301785, -0.00282987)
                                                                            Node {
                                                                                id: joint_153
                                                                                objectName: "joint_153"
                                                                                position: Qt.vector3d(-0.0195699, -0.013373, -0.00129756)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_730
                                                                    objectName: "joint_730"
                                                                    position: Qt.vector3d(-0.0597506, -0.0431328, 0.0405644)
                                                                    Node {
                                                                        id: joint_750
                                                                        objectName: "joint_750"
                                                                        position: Qt.vector3d(-0.0309381, -0.0241716, 0.0207724)
                                                                        Node {
                                                                            id: joint_770
                                                                            objectName: "joint_770"
                                                                            position: Qt.vector3d(-0.030938, -0.0241713, 0.0213373)
                                                                            Node {
                                                                                id: joint_790
                                                                                objectName: "joint_790"
                                                                                position: Qt.vector3d(-0.030938, -0.0241717, 0.0239499)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_731
                                                                    objectName: "joint_731"
                                                                    position: Qt.vector3d(-0.0444452, -0.0622786, 0.0377441)
                                                                    Node {
                                                                        id: joint_751
                                                                        objectName: "joint_751"
                                                                        position: Qt.vector3d(-0.0268335, -0.0304042, 0.0197557)
                                                                        Node {
                                                                            id: joint_771
                                                                            objectName: "joint_771"
                                                                            position: Qt.vector3d(-0.0258421, -0.0306283, 0.020293)
                                                                            Node {
                                                                                id: joint_791
                                                                                objectName: "joint_791"
                                                                                position: Qt.vector3d(-0.027267, -0.0288865, 0.0227777)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_732
                                                                    objectName: "joint_732"
                                                                    position: Qt.vector3d(-0.0290084, -0.0783709, 0.0295595)
                                                                    Node {
                                                                        id: joint_752
                                                                        objectName: "joint_752"
                                                                        position: Qt.vector3d(-0.0239833, -0.0366328, 0.0168052)
                                                                        Node {
                                                                            id: joint_772
                                                                            objectName: "joint_772"
                                                                            position: Qt.vector3d(-0.0212011, -0.0364146, 0.0172622)
                                                                            Node {
                                                                                id: joint_792
                                                                                objectName: "joint_792"
                                                                                position: Qt.vector3d(-0.0239751, -0.0331504, 0.0193759)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_733
                                                                    objectName: "joint_733"
                                                                    position: Qt.vector3d(-0.0156576, -0.0903455, 0.0168117)
                                                                    Node {
                                                                        id: joint_753
                                                                        objectName: "joint_753"
                                                                        position: Qt.vector3d(-0.0222968, -0.0419851, 0.0122097)
                                                                        Node {
                                                                            id: joint_773
                                                                            objectName: "joint_773"
                                                                            position: Qt.vector3d(-0.0174885, -0.0409802, 0.0125417)
                                                                            Node {
                                                                                id: joint_793
                                                                                objectName: "joint_793"
                                                                                position: Qt.vector3d(-0.021376, -0.0365415, 0.0140774)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_734
                                                                    objectName: "joint_734"
                                                                    position: Qt.vector3d(-0.00657266, -0.0976622, 0.000748413)
                                                                    Node {
                                                                        id: joint_754
                                                                        objectName: "joint_754"
                                                                        position: Qt.vector3d(-0.0214825, -0.0456125, 0.00641901)
                                                                        Node {
                                                                            id: joint_774
                                                                            objectName: "joint_774"
                                                                            position: Qt.vector3d(-0.0150911, -0.0438991, 0.00659359)
                                                                            Node {
                                                                                id: joint_794
                                                                                objectName: "joint_794"
                                                                                position: Qt.vector3d(-0.0197135, -0.0387223, 0.00740092)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_735
                                                                    objectName: "joint_735"
                                                                    position: Qt.vector3d(-0.00334924, -0.100116, -0.0170578)
                                                                    Node {
                                                                        id: joint_755
                                                                        objectName: "joint_755"
                                                                        position: Qt.vector3d(-0.0212507, -0.0468969, 0)
                                                                        Node {
                                                                            id: joint_775
                                                                            objectName: "joint_775"
                                                                            position: Qt.vector3d(-0.0142625, -0.0449029, 0)
                                                                            Node {
                                                                                id: joint_795
                                                                                objectName: "joint_795"
                                                                                position: Qt.vector3d(-0.0191417, -0.0394742, 0)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_736
                                                                    objectName: "joint_736"
                                                                    position: Qt.vector3d(-0.00657266, -0.0976622, -0.0350903)
                                                                    Node {
                                                                        id: joint_756
                                                                        objectName: "joint_756"
                                                                        position: Qt.vector3d(-0.0214825, -0.0456125, -0.00641901)
                                                                        Node {
                                                                            id: joint_776
                                                                            objectName: "joint_776"
                                                                            position: Qt.vector3d(-0.0150911, -0.0438991, -0.00659359)
                                                                            Node {
                                                                                id: joint_796
                                                                                objectName: "joint_796"
                                                                                position: Qt.vector3d(-0.0197135, -0.0387223, -0.00740092)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_737
                                                                    objectName: "joint_737"
                                                                    position: Qt.vector3d(-0.0156576, -0.0903455, -0.0513577)
                                                                    Node {
                                                                        id: joint_757
                                                                        objectName: "joint_757"
                                                                        position: Qt.vector3d(-0.0222968, -0.0419851, -0.0122097)
                                                                        Node {
                                                                            id: joint_777
                                                                            objectName: "joint_777"
                                                                            position: Qt.vector3d(-0.0174885, -0.0409802, -0.0125418)
                                                                            Node {
                                                                                id: joint_797
                                                                                objectName: "joint_797"
                                                                                position: Qt.vector3d(-0.021376, -0.0365415, -0.0140774)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_738
                                                                    objectName: "joint_738"
                                                                    position: Qt.vector3d(-0.0290084, -0.0783709, -0.0642675)
                                                                    Node {
                                                                        id: joint_758
                                                                        objectName: "joint_758"
                                                                        position: Qt.vector3d(-0.0239833, -0.0366328, -0.0168052)
                                                                        Node {
                                                                            id: joint_778
                                                                            objectName: "joint_778"
                                                                            position: Qt.vector3d(-0.0212011, -0.0364146, -0.0172622)
                                                                            Node {
                                                                                id: joint_798
                                                                                objectName: "joint_798"
                                                                                position: Qt.vector3d(-0.0239751, -0.0331504, -0.0193759)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_739
                                                                    objectName: "joint_739"
                                                                    position: Qt.vector3d(-0.0444452, -0.0622786, -0.0725561)
                                                                    Node {
                                                                        id: joint_759
                                                                        objectName: "joint_759"
                                                                        position: Qt.vector3d(-0.0268335, -0.0304042, -0.0197557)
                                                                        Node {
                                                                            id: joint_779
                                                                            objectName: "joint_779"
                                                                            position: Qt.vector3d(-0.0258421, -0.0306283, -0.020293)
                                                                            Node {
                                                                                id: joint_799
                                                                                objectName: "joint_799"
                                                                                position: Qt.vector3d(-0.027267, -0.0288865, -0.0227777)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_740
                                                                    objectName: "joint_740"
                                                                    position: Qt.vector3d(-0.0597506, -0.0431328, -0.0754122)
                                                                    Node {
                                                                        id: joint_760
                                                                        objectName: "joint_760"
                                                                        position: Qt.vector3d(-0.0309381, -0.0241716, -0.0207724)
                                                                        Node {
                                                                            id: joint_780
                                                                            objectName: "joint_780"
                                                                            position: Qt.vector3d(-0.030938, -0.0241713, -0.0213373)
                                                                            Node {
                                                                                id: joint_800
                                                                                objectName: "joint_800"
                                                                                position: Qt.vector3d(-0.030938, -0.0241717, -0.0239499)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_741
                                                                    objectName: "joint_741"
                                                                    position: Qt.vector3d(-0.0719877, -0.0242267, -0.0725561)
                                                                    Node {
                                                                        id: joint_761
                                                                        objectName: "joint_761"
                                                                        position: Qt.vector3d(-0.0359168, -0.0187784, -0.0197557)
                                                                        Node {
                                                                            id: joint_781
                                                                            objectName: "joint_781"
                                                                            position: Qt.vector3d(-0.0359646, -0.0176721, -0.020293)
                                                                            Node {
                                                                                id: joint_801
                                                                                objectName: "joint_801"
                                                                                position: Qt.vector3d(-0.0346187, -0.0194766, -0.0227777)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_742
                                                                    objectName: "joint_742"
                                                                    position: Qt.vector3d(-0.0813975, -0.00599207, -0.0642675)
                                                                    Node {
                                                                        id: joint_762
                                                                        objectName: "joint_762"
                                                                        position: Qt.vector3d(-0.0412605, -0.0145189, -0.0168052)
                                                                        Node {
                                                                            id: joint_782
                                                                            objectName: "joint_782"
                                                                            position: Qt.vector3d(-0.0404553, -0.0117704, -0.0172622)
                                                                            Node {
                                                                                id: joint_802
                                                                                objectName: "joint_802"
                                                                                position: Qt.vector3d(-0.037959, -0.0152518, -0.0193759)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_743
                                                                    objectName: "joint_743"
                                                                    position: Qt.vector3d(-0.087765, 0.00927557, -0.0513577)
                                                                    Node {
                                                                        id: joint_763
                                                                        objectName: "joint_763"
                                                                        position: Qt.vector3d(-0.0460769, -0.011548, -0.0122097)
                                                                        Node {
                                                                            id: joint_783
                                                                            objectName: "joint_783"
                                                                            position: Qt.vector3d(-0.0439896, -0.00706046, -0.0125417)
                                                                            Node {
                                                                                id: joint_803
                                                                                objectName: "joint_803"
                                                                                position: Qt.vector3d(-0.0406231, -0.0119062, -0.0140774)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_744
                                                                    objectName: "joint_744"
                                                                    position: Qt.vector3d(-0.09134, 0.0194492, -0.0350903)
                                                                    Node {
                                                                        id: joint_764
                                                                        objectName: "joint_764"
                                                                        position: Qt.vector3d(-0.0494377, -0.00983143, -0.00641901)
                                                                        Node {
                                                                            id: joint_784
                                                                            objectName: "joint_784"
                                                                            position: Qt.vector3d(-0.046245, -0.0040241, -0.00659359)
                                                                            Node {
                                                                                id: joint_804
                                                                                objectName: "joint_804"
                                                                                position: Qt.vector3d(-0.0423398, -0.00976181, -0.00740092)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_745
                                                                    objectName: "joint_745"
                                                                    position: Qt.vector3d(-0.0924789, 0.0230222, -0.0170578)
                                                                    Node {
                                                                        id: joint_765
                                                                        objectName: "joint_765"
                                                                        position: Qt.vector3d(-0.0506445, -0.00927462, 0)
                                                                        Node {
                                                                            id: joint_785
                                                                            objectName: "joint_785"
                                                                            position: Qt.vector3d(-0.0470196, -0.0029756, 0)
                                                                            Node {
                                                                                id: joint_805
                                                                                objectName: "joint_805"
                                                                                position: Qt.vector3d(-0.0429324, -0.00902353, 0)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_746
                                                                    objectName: "joint_746"
                                                                    position: Qt.vector3d(-0.09134, 0.0194492, 0.000748413)
                                                                    Node {
                                                                        id: joint_766
                                                                        objectName: "joint_766"
                                                                        position: Qt.vector3d(-0.0494377, -0.00983143, 0.00641901)
                                                                        Node {
                                                                            id: joint_786
                                                                            objectName: "joint_786"
                                                                            position: Qt.vector3d(-0.046245, -0.0040241, 0.00659359)
                                                                            Node {
                                                                                id: joint_806
                                                                                objectName: "joint_806"
                                                                                position: Qt.vector3d(-0.0423398, -0.00976181, 0.00740092)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_747
                                                                    objectName: "joint_747"
                                                                    position: Qt.vector3d(-0.087765, 0.00927557, 0.0168117)
                                                                    Node {
                                                                        id: joint_767
                                                                        objectName: "joint_767"
                                                                        position: Qt.vector3d(-0.0460769, -0.011548, 0.0122097)
                                                                        Node {
                                                                            id: joint_787
                                                                            objectName: "joint_787"
                                                                            position: Qt.vector3d(-0.0439896, -0.00706046, 0.0125417)
                                                                            Node {
                                                                                id: joint_807
                                                                                objectName: "joint_807"
                                                                                position: Qt.vector3d(-0.0406231, -0.0119062, 0.0140774)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_748
                                                                    objectName: "joint_748"
                                                                    position: Qt.vector3d(-0.0813975, -0.00599207, 0.0295595)
                                                                    Node {
                                                                        id: joint_768
                                                                        objectName: "joint_768"
                                                                        position: Qt.vector3d(-0.0412605, -0.0145189, 0.0168052)
                                                                        Node {
                                                                            id: joint_788
                                                                            objectName: "joint_788"
                                                                            position: Qt.vector3d(-0.0404553, -0.0117704, 0.0172622)
                                                                            Node {
                                                                                id: joint_808
                                                                                objectName: "joint_808"
                                                                                position: Qt.vector3d(-0.037959, -0.0152518, 0.0193759)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_749
                                                                    objectName: "joint_749"
                                                                    position: Qt.vector3d(-0.0719877, -0.0242267, 0.0377441)
                                                                    Node {
                                                                        id: joint_769
                                                                        objectName: "joint_769"
                                                                        position: Qt.vector3d(-0.0359168, -0.0187784, 0.0197557)
                                                                        Node {
                                                                            id: joint_789
                                                                            objectName: "joint_789"
                                                                            position: Qt.vector3d(-0.0359646, -0.0176721, 0.020293)
                                                                            Node {
                                                                                id: joint_809
                                                                                objectName: "joint_809"
                                                                                position: Qt.vector3d(-0.0346187, -0.0194766, 0.0227777)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_067
                                                                objectName: "joint_067"
                                                                position: Qt.vector3d(-0.0973467, -0.0732125, 0.00372958)
                                                            }
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(-0.158189, -0.11897, 0.00606057)
                                                            }
                                                            Node {
                                                                id: joint_069
                                                                objectName: "joint_069"
                                                                position: Qt.vector3d(-0.21903, -0.164728, 0.00839157)
                                                            }
                                                            Node {
                                                                id: joint_072
                                                                objectName: "joint_072"
                                                                position: Qt.vector3d(-0.304209, -0.228789, 0.011655)
                                                            }
                                                            Node {
                                                                id: joint_577
                                                                objectName: "joint_577"
                                                                position: Qt.vector3d(-0.18318, -0.0784514, 0.00380886)
                                                                Node {
                                                                    id: joint_578
                                                                    objectName: "joint_578"
                                                                    position: Qt.vector3d(0, 2.72478e-07, 8.51495e-09)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_579
                                                                objectName: "joint_579"
                                                                position: Qt.vector3d(-0.175544, -0.0766475, -0.00458785)
                                                                Node {
                                                                    id: joint_580
                                                                    objectName: "joint_580"
                                                                    position: Qt.vector3d(-0.00840889, -0.00789656, -0.0185792)
                                                                    Node {
                                                                        id: joint_582
                                                                        objectName: "joint_582"
                                                                        position: Qt.vector3d(6.81196e-08, 4.08718e-07, -1.70299e-08)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_581
                                                                    objectName: "joint_581"
                                                                    position: Qt.vector3d(0, 4.08718e-07, 0)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_583
                                                                objectName: "joint_583"
                                                                position: Qt.vector3d(-0.174785, -0.0768216, 0.0126346)
                                                                Node {
                                                                    id: joint_584
                                                                    objectName: "joint_584"
                                                                    position: Qt.vector3d(-0.00683151, -0.00691182, 0.0192103)
                                                                    Node {
                                                                        id: joint_586
                                                                        objectName: "joint_586"
                                                                        position: Qt.vector3d(-6.81196e-08, 4.08718e-07, 0)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_585
                                                                    objectName: "joint_585"
                                                                    position: Qt.vector3d(0, 6.81196e-07, 0)
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_062
                                                        objectName: "joint_062"
                                                        position: Qt.vector3d(-0.100521, -0.0755899, -0.00196082)
                                                    }
                                                    Node {
                                                        id: joint_063
                                                        objectName: "joint_063"
                                                        position: Qt.vector3d(-0.163346, -0.122834, -0.00318635)
                                                    }
                                                    Node {
                                                        id: joint_064
                                                        objectName: "joint_064"
                                                        position: Qt.vector3d(-0.226172, -0.170077, -0.00441187)
                                                    }
                                                    Node {
                                                        id: elbow_helper_r
                                                        objectName: "elbow_helper_r"
                                                        position: Qt.vector3d(-0.314127, -0.236218, -0.00861348)
                                                    }
                                                    Node {
                                                        id: joint_591
                                                        objectName: "joint_591"
                                                        position: Qt.vector3d(-0.0746429, -0.066303, -0.0670846)
                                                        Node {
                                                            id: joint_592
                                                            objectName: "joint_592"
                                                            position: Qt.vector3d(-0.0563192, -0.0431377, -0.00592618)
                                                            Node {
                                                                id: joint_593
                                                                objectName: "joint_593"
                                                                position: Qt.vector3d(-0.0563191, -0.0431374, -0.00592618)
                                                                Node {
                                                                    id: joint_594
                                                                    objectName: "joint_594"
                                                                    position: Qt.vector3d(-0.0563191, -0.0431376, -0.00592617)
                                                                    Node {
                                                                        id: joint_602
                                                                        objectName: "joint_602"
                                                                        position: Qt.vector3d(-6.81196e-08, 0, 1.70299e-08)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_601
                                                                    objectName: "joint_601"
                                                                    position: Qt.vector3d(-2.38419e-07, -8.17435e-07, -1.70299e-08)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_600
                                                                objectName: "joint_600"
                                                                position: Qt.vector3d(1.02179e-07, 0, -5.10897e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_599
                                                            objectName: "joint_599"
                                                            position: Qt.vector3d(1.19209e-07, 2.72478e-07, 5.10897e-08)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                                position: Qt.vector3d(-0.161802, -0.0415925, -0.00353983)
                                            }
                                            Node {
                                                id: joint_467
                                                objectName: "joint_467"
                                                position: Qt.vector3d(-0.0364593, -0.00401933, -0.0733261)
                                                Node {
                                                    id: joint_468
                                                    objectName: "joint_468"
                                                    position: Qt.vector3d(-0.046354, -0.109908, -0.0124508)
                                                    Node {
                                                        id: joint_469
                                                        objectName: "joint_469"
                                                        position: Qt.vector3d(-0.0317975, -0.111307, 0.0398939)
                                                        Node {
                                                            id: joint_477
                                                            objectName: "joint_477"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_470
                                                        objectName: "joint_470"
                                                        position: Qt.vector3d(-0.0458885, -0.00767027, 0.0124125)
                                                        Node {
                                                            id: joint_478
                                                            objectName: "joint_478"
                                                            position: Qt.vector3d(5.10897e-08, -5.44957e-07, 1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_476
                                                        objectName: "joint_476"
                                                        position: Qt.vector3d(0, 8.17435e-07, 5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_475
                                                    objectName: "joint_475"
                                                    position: Qt.vector3d(0, -2.72478e-07, 0)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_085
                                        objectName: "joint_085"
                                        position: Qt.vector3d(1.26722e-07, 0.107062, -0.0463001)
                                        Node {
                                            id: joint_086
                                            objectName: "joint_086"
                                            position: Qt.vector3d(0.102586, 0.0728103, 0.0933951)
                                        }
                                        Node {
                                            id: joint_089
                                            objectName: "joint_089"
                                            position: Qt.vector3d(0.106767, -0.0715107, 0.0802604)
                                            Node {
                                                id: joint_090
                                                objectName: "joint_090"
                                                position: Qt.vector3d(0.0149609, 0.01004, 0.178342)
                                            }
                                        }
                                        Node {
                                            id: joint_091
                                            objectName: "joint_091"
                                            position: Qt.vector3d(-0.102586, 0.0728103, 0.0933951)
                                        }
                                        Node {
                                            id: joint_094
                                            objectName: "joint_094"
                                            position: Qt.vector3d(-0.106767, -0.0715107, 0.0802604)
                                            Node {
                                                id: joint_095
                                                objectName: "joint_095"
                                                position: Qt.vector3d(-0.014961, 0.01004, 0.178342)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_087
                                        objectName: "joint_087"
                                        position: Qt.vector3d(0.128806, 0.17926, 0.156818)
                                        Node {
                                            id: joint_088
                                            objectName: "joint_088"
                                            position: Qt.vector3d(-0.00752066, -0.133657, 0.0563733)
                                        }
                                        Node {
                                            id: joint_096
                                            objectName: "joint_096"
                                            position: Qt.vector3d(-0.0563589, -0.0726628, -0.12948)
                                        }
                                    }
                                    Node {
                                        id: joint_092
                                        objectName: "joint_092"
                                        position: Qt.vector3d(-0.128806, 0.17926, 0.156818)
                                        Node {
                                            id: joint_093
                                            objectName: "joint_093"
                                            position: Qt.vector3d(0.00752063, -0.133657, 0.0563733)
                                        }
                                        Node {
                                            id: joint_097
                                            objectName: "joint_097"
                                            position: Qt.vector3d(0.0563589, -0.0726628, -0.12948)
                                        }
                                    }
                                    Node {
                                        id: joint_106
                                        objectName: "joint_106"
                                        position: Qt.vector3d(0.136745, 0.21433, 0.0849553)
                                    }
                                    Node {
                                        id: joint_107
                                        objectName: "joint_107"
                                        position: Qt.vector3d(-0.136745, 0.21433, 0.0849553)
                                    }
                                    Node {
                                        id: joint_449
                                        objectName: "joint_449"
                                        position: Qt.vector3d(-0.0378464, 0.379957, -0.0400677)
                                        Node {
                                            id: joint_450
                                            objectName: "joint_450"
                                            position: Qt.vector3d(-0.0315873, -0.0664597, 0.0406341)
                                            Node {
                                                id: joint_451
                                                objectName: "joint_451"
                                                position: Qt.vector3d(-0.0104937, -0.0305508, 0.0264015)
                                                Node {
                                                    id: joint_454
                                                    objectName: "joint_454"
                                                    position: Qt.vector3d(-1.70299e-08, 0, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_453
                                                objectName: "joint_453"
                                                position: Qt.vector3d(8.51495e-09, -5.44957e-07, -2.12874e-09)
                                            }
                                        }
                                        Node {
                                            id: joint_452
                                            objectName: "joint_452"
                                            position: Qt.vector3d(-4.25747e-09, -2.72478e-07, -6.38621e-09)
                                        }
                                    }
                                    Node {
                                        id: joint_455
                                        objectName: "joint_455"
                                        position: Qt.vector3d(0.0378458, 0.379958, -0.0400676)
                                        Node {
                                            id: joint_456
                                            objectName: "joint_456"
                                            position: Qt.vector3d(0.0315874, -0.0664594, 0.0406341)
                                            Node {
                                                id: joint_457
                                                objectName: "joint_457"
                                                position: Qt.vector3d(0.0106889, -0.0299236, 0.0266089)
                                                Node {
                                                    id: joint_460
                                                    objectName: "joint_460"
                                                    position: Qt.vector3d(0, -5.44957e-07, 8.51495e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_459
                                                objectName: "joint_459"
                                                position: Qt.vector3d(-8.51495e-09, 2.72478e-07, 2.12874e-09)
                                            }
                                        }
                                        Node {
                                            id: joint_458
                                            objectName: "joint_458"
                                            position: Qt.vector3d(4.25747e-09, -5.44957e-07, -6.38621e-09)
                                        }
                                    }
                                    Node {
                                        id: joint_461
                                        objectName: "joint_461"
                                        position: Qt.vector3d(-7.14286e-08, 0.349286, -0.0146567)
                                        Node {
                                            id: joint_462
                                            objectName: "joint_462"
                                            position: Qt.vector3d(0, -8.17435e-07, 7.98277e-10)
                                        }
                                    }
                                    Node {
                                        id: joint_563
                                        objectName: "joint_563"
                                        position: Qt.vector3d(1.25e-07, 0.031523, 0.134974)
                                        Node {
                                            id: joint_565
                                            objectName: "joint_565"
                                            position: Qt.vector3d(0, -2.72478e-07, -3.40598e-08)
                                        }
                                    }
                                }
                                Node {
                                    id: joint_328
                                    objectName: "joint_328"
                                    position: Qt.vector3d(0, -1.9939, -0.0134734)
                                    Node {
                                        id: joint_329
                                        objectName: "joint_329"
                                        position: Qt.vector3d(2.71414e-07, 2.05155, -0.0603178)
                                        Node {
                                            id: joint_345
                                            objectName: "joint_345"
                                            position: Qt.vector3d(0.0278102, 0, 2.12874e-08)
                                            Node {
                                                id: joint_347
                                                objectName: "joint_347"
                                                position: Qt.vector3d(5.42828e-07, 1.49863e-06, -2.12874e-08)
                                                Node {
                                                    id: joint_348
                                                    objectName: "joint_348"
                                                    position: Qt.vector3d(0.0539715, -0.0297699, -0.08746)
                                                    Node {
                                                        id: joint_349
                                                        objectName: "joint_349"
                                                        position: Qt.vector3d(0.0539715, -0.02977, -0.0874598)
                                                        Node {
                                                            id: joint_350
                                                            objectName: "joint_350"
                                                            position: Qt.vector3d(0.0539715, -0.0297702, -0.08746)
                                                            Node {
                                                                id: joint_351
                                                                objectName: "joint_351"
                                                                position: Qt.vector3d(0.0827449, 0.0343474, -0.0523679)
                                                                Node {
                                                                    id: joint_352
                                                                    objectName: "joint_352"
                                                                    position: Qt.vector3d(0.082745, 0.0343471, -0.0523679)
                                                                    Node {
                                                                        id: joint_353
                                                                        objectName: "joint_353"
                                                                        position: Qt.vector3d(0.0827449, 0.034347, -0.0523679)
                                                                        Node {
                                                                            id: joint_354
                                                                            objectName: "joint_354"
                                                                            position: Qt.vector3d(0.0718252, 0.06629, -0.00710256)
                                                                            Node {
                                                                                id: joint_355
                                                                                objectName: "joint_355"
                                                                                position: Qt.vector3d(0.0718254, 0.0662899, -0.00710259)
                                                                                Node {
                                                                                    id: joint_356
                                                                                    objectName: "joint_356"
                                                                                    position: Qt.vector3d(0.0718252, 0.0662914, -0.00710242)
                                                                                    Node {
                                                                                        id: joint_357
                                                                                        objectName: "joint_357"
                                                                                        position: Qt.vector3d(0.120494, 0.0243532, -0.000898566)
                                                                                        Node {
                                                                                            id: joint_358
                                                                                            objectName: "joint_358"
                                                                                            position: Qt.vector3d(0.120494, 0.0243514, -0.000898702)
                                                                                            Node {
                                                                                                id: joint_359
                                                                                                objectName: "joint_359"
                                                                                                position: Qt.vector3d(0.120494, 0.0243528, -0.0008986)
                                                                                                Node {
                                                                                                    id: joint_360
                                                                                                    objectName: "joint_360"
                                                                                                    position: Qt.vector3d(0.118283, 0.00136157, 0.0272026)
                                                                                                    Node {
                                                                                                        id: joint_361
                                                                                                        objectName: "joint_361"
                                                                                                        position: Qt.vector3d(0.118284, 0.00135994, 0.0272027)
                                                                                                        Node {
                                                                                                            id: joint_362
                                                                                                            objectName: "joint_362"
                                                                                                            position: Qt.vector3d(0.118283, 0.00135994, 0.0272027)
                                                                                                            Node {
                                                                                                                id: joint_363
                                                                                                                objectName: "joint_363"
                                                                                                                position: Qt.vector3d(0.118802, 0.00529425, 0.028492)
                                                                                                                Node {
                                                                                                                    id: joint_364
                                                                                                                    objectName: "joint_364"
                                                                                                                    position: Qt.vector3d(0.118803, 0.00529289, 0.0284921)
                                                                                                                    Node {
                                                                                                                        id: joint_365
                                                                                                                        objectName: "joint_365"
                                                                                                                        position: Qt.vector3d(0.118803, 0.00529425, 0.0284921)
                                                                                                                        Node {
                                                                                                                            id: joint_366
                                                                                                                            objectName: "joint_366"
                                                                                                                            position: Qt.vector3d(0.118802, 0.00529289, 0.028492)
                                                                                                                            Node {
                                                                                                                                id: joint_367
                                                                                                                                objectName: "joint_367"
                                                                                                                                position: Qt.vector3d(0.118803, 0.00529425, 0.0284921)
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
                                                                                                id: joint_368
                                                                                                objectName: "joint_368"
                                                                                                position: Qt.vector3d(-0.208826, -0.0982888, -0.0251232)
                                                                                                Node {
                                                                                                    id: joint_369
                                                                                                    objectName: "joint_369"
                                                                                                    position: Qt.vector3d(0.0908574, -0.0245814, -0.016341)
                                                                                                    Node {
                                                                                                        id: joint_370
                                                                                                        objectName: "joint_370"
                                                                                                        position: Qt.vector3d(0.0908574, -0.0245829, -0.0163409)
                                                                                                        Node {
                                                                                                            id: joint_371
                                                                                                            objectName: "joint_371"
                                                                                                            position: Qt.vector3d(0.0908575, -0.0245814, -0.016341)
                                                                                                            Node {
                                                                                                                id: joint_372
                                                                                                                objectName: "joint_372"
                                                                                                                position: Qt.vector3d(0.0905108, -0.0257514, 3.85557e-05)
                                                                                                                Node {
                                                                                                                    id: joint_373
                                                                                                                    objectName: "joint_373"
                                                                                                                    position: Qt.vector3d(0.0905109, -0.0257515, 3.86919e-05)
                                                                                                                    Node {
                                                                                                                        id: joint_374
                                                                                                                        objectName: "joint_374"
                                                                                                                        position: Qt.vector3d(0.0905108, -0.0257514, 3.85557e-05)
                                                                                                                        Node {
                                                                                                                            id: joint_375
                                                                                                                            objectName: "joint_375"
                                                                                                                            position: Qt.vector3d(0.0905108, -0.0257515, 3.876e-05)
                                                                                                                            Node {
                                                                                                                                id: joint_376
                                                                                                                                objectName: "joint_376"
                                                                                                                                position: Qt.vector3d(0.0905109, -0.0257512, 3.86919e-05)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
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
                                                                                    id: joint_377
                                                                                    objectName: "joint_377"
                                                                                    position: Qt.vector3d(-0.0247553, -0.0814013, -0.0201988)
                                                                                    Node {
                                                                                        id: joint_378
                                                                                        objectName: "joint_378"
                                                                                        position: Qt.vector3d(0.0662431, -0.0520287, -0.0305383)
                                                                                        Node {
                                                                                            id: joint_379
                                                                                            objectName: "joint_379"
                                                                                            position: Qt.vector3d(0.066243, -0.0520272, -0.0305383)
                                                                                            Node {
                                                                                                id: joint_380
                                                                                                objectName: "joint_380"
                                                                                                position: Qt.vector3d(0.066243, -0.052027, -0.0305384)
                                                                                                Node {
                                                                                                    id: joint_381
                                                                                                    objectName: "joint_381"
                                                                                                    position: Qt.vector3d(0.0662428, -0.0520272, -0.0305385)
                                                                                                    Node {
                                                                                                        id: joint_382
                                                                                                        objectName: "joint_382"
                                                                                                        position: Qt.vector3d(0.0662432, -0.0520285, -0.0305383)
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
                                                                        id: joint_383
                                                                        objectName: "joint_383"
                                                                        position: Qt.vector3d(0.0727706, -0.0230915, -0.0629374)
                                                                        Node {
                                                                            id: joint_384
                                                                            objectName: "joint_384"
                                                                            position: Qt.vector3d(0.0355344, -0.0525758, -0.0245552)
                                                                            Node {
                                                                                id: joint_385
                                                                                objectName: "joint_385"
                                                                                position: Qt.vector3d(0.0355344, -0.0525757, -0.0245551)
                                                                                Node {
                                                                                    id: joint_386
                                                                                    objectName: "joint_386"
                                                                                    position: Qt.vector3d(0.0355346, -0.0525757, -0.0245552)
                                                                                    Node {
                                                                                        id: joint_387
                                                                                        objectName: "joint_387"
                                                                                        position: Qt.vector3d(0.0355344, -0.0525759, -0.0245551)
                                                                                        Node {
                                                                                            id: joint_388
                                                                                            objectName: "joint_388"
                                                                                            position: Qt.vector3d(0.0355346, -0.0525755, -0.0245551)
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_389
                                                                        objectName: "joint_389"
                                                                        position: Qt.vector3d(-0.0922801, -0.0874786, 0.0342457)
                                                                        Node {
                                                                            id: joint_390
                                                                            objectName: "joint_390"
                                                                            position: Qt.vector3d(0.0828232, -0.0802471, -0.0553085)
                                                                            Node {
                                                                                id: joint_391
                                                                                objectName: "joint_391"
                                                                                position: Qt.vector3d(0.0828232, -0.0802487, -0.0553086)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_392
                                                            objectName: "joint_392"
                                                            position: Qt.vector3d(-0.0201625, -0.0501871, 0.00310768)
                                                            Node {
                                                                id: joint_393
                                                                objectName: "joint_393"
                                                                position: Qt.vector3d(0.0681101, -0.0769329, -0.0772349)
                                                                Node {
                                                                    id: joint_394
                                                                    objectName: "joint_394"
                                                                    position: Qt.vector3d(0.0681101, -0.076933, -0.0772349)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: joint_346
                                            objectName: "joint_346"
                                            position: Qt.vector3d(-0.0278107, 0, 2.12874e-08)
                                            Node {
                                                id: joint_395
                                                objectName: "joint_395"
                                                Node {
                                                    id: joint_396
                                                    objectName: "joint_396"
                                                    position: Qt.vector3d(-0.0539716, -0.0297699, -0.08746)
                                                    Node {
                                                        id: joint_397
                                                        objectName: "joint_397"
                                                        position: Qt.vector3d(-0.0539716, -0.02977, -0.0874601)
                                                        Node {
                                                            id: joint_398
                                                            objectName: "joint_398"
                                                            position: Qt.vector3d(-0.0539715, -0.0297687, -0.08746)
                                                            Node {
                                                                id: joint_399
                                                                objectName: "joint_399"
                                                                position: Qt.vector3d(-0.0827451, 0.0343459, -0.0523679)
                                                                Node {
                                                                    id: joint_400
                                                                    objectName: "joint_400"
                                                                    position: Qt.vector3d(-0.082745, 0.034347, -0.0523677)
                                                                    Node {
                                                                        id: joint_401
                                                                        objectName: "joint_401"
                                                                        position: Qt.vector3d(-0.082745, 0.0343471, -0.0523679)
                                                                        Node {
                                                                            id: joint_402
                                                                            objectName: "joint_402"
                                                                            position: Qt.vector3d(-0.0718253, 0.0662915, -0.00710225)
                                                                            Node {
                                                                                id: joint_403
                                                                                objectName: "joint_403"
                                                                                position: Qt.vector3d(-0.0718254, 0.0662899, -0.00710242)
                                                                                Node {
                                                                                    id: joint_404
                                                                                    objectName: "joint_404"
                                                                                    position: Qt.vector3d(-0.0718252, 0.0662914, -0.00710232)
                                                                                    Node {
                                                                                        id: joint_405
                                                                                        objectName: "joint_405"
                                                                                        position: Qt.vector3d(-0.120494, 0.0243532, -0.0008986)
                                                                                        Node {
                                                                                            id: joint_406
                                                                                            objectName: "joint_406"
                                                                                            position: Qt.vector3d(-0.120493, 0.0243528, -0.000898532)
                                                                                            Node {
                                                                                                id: joint_407
                                                                                                objectName: "joint_407"
                                                                                                position: Qt.vector3d(-0.120494, 0.0243528, -0.0008986)
                                                                                                Node {
                                                                                                    id: joint_408
                                                                                                    objectName: "joint_408"
                                                                                                    position: Qt.vector3d(-0.118284, 0.00136021, 0.0272027)
                                                                                                    Node {
                                                                                                        id: joint_409
                                                                                                        objectName: "joint_409"
                                                                                                        position: Qt.vector3d(-0.118284, 0.0013613, 0.0272029)
                                                                                                        Node {
                                                                                                            id: joint_410
                                                                                                            objectName: "joint_410"
                                                                                                            position: Qt.vector3d(-0.118284, 0.00135994, 0.0272027)
                                                                                                            Node {
                                                                                                                id: joint_411
                                                                                                                objectName: "joint_411"
                                                                                                                position: Qt.vector3d(-0.118802, 0.00529289, 0.0284918)
                                                                                                                Node {
                                                                                                                    id: joint_412
                                                                                                                    objectName: "joint_412"
                                                                                                                    position: Qt.vector3d(-0.118803, 0.00529425, 0.0284919)
                                                                                                                    Node {
                                                                                                                        id: joint_413
                                                                                                                        objectName: "joint_413"
                                                                                                                        position: Qt.vector3d(-0.118803, 0.00529289, 0.0284917)
                                                                                                                        Node {
                                                                                                                            id: joint_414
                                                                                                                            objectName: "joint_414"
                                                                                                                            position: Qt.vector3d(-0.118803, 0.00529289, 0.0284917)
                                                                                                                            Node {
                                                                                                                                id: joint_415
                                                                                                                                objectName: "joint_415"
                                                                                                                                position: Qt.vector3d(-0.118801, 0.00529425, 0.0284919)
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
                                                                                                position: Qt.vector3d(0.208825, -0.0982902, -0.0251233)
                                                                                                Node {
                                                                                                    id: joint_417
                                                                                                    objectName: "joint_417"
                                                                                                    position: Qt.vector3d(-0.0908575, -0.0245829, -0.016341)
                                                                                                    Node {
                                                                                                        id: joint_418
                                                                                                        objectName: "joint_418"
                                                                                                        position: Qt.vector3d(-0.0908576, -0.0245814, -0.0163411)
                                                                                                        Node {
                                                                                                            id: joint_419
                                                                                                            objectName: "joint_419"
                                                                                                            position: Qt.vector3d(-0.0908574, -0.0245814, -0.0163408)
                                                                                                            Node {
                                                                                                                id: joint_420
                                                                                                                objectName: "joint_420"
                                                                                                                position: Qt.vector3d(-0.0905109, -0.0257514, 3.83513e-05)
                                                                                                                Node {
                                                                                                                    id: joint_421
                                                                                                                    objectName: "joint_421"
                                                                                                                    position: Qt.vector3d(-0.0905107, -0.0257515, 3.84194e-05)
                                                                                                                    Node {
                                                                                                                        id: joint_422
                                                                                                                        objectName: "joint_422"
                                                                                                                        position: Qt.vector3d(-0.0905108, -0.0257529, 3.85557e-05)
                                                                                                                        Node {
                                                                                                                            id: joint_423
                                                                                                                            objectName: "joint_423"
                                                                                                                            position: Qt.vector3d(-0.0905109, -0.0257512, 3.86238e-05)
                                                                                                                            Node {
                                                                                                                                id: joint_424
                                                                                                                                objectName: "joint_424"
                                                                                                                                position: Qt.vector3d(-0.0905106, -0.0257515, 3.85557e-05)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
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
                                                                                    id: joint_425
                                                                                    objectName: "joint_425"
                                                                                    position: Qt.vector3d(0.0247849, -0.0813799, -0.0202296)
                                                                                    Node {
                                                                                        id: joint_426
                                                                                        objectName: "joint_426"
                                                                                        position: Qt.vector3d(-0.06623, -0.0520315, -0.0305586)
                                                                                        Node {
                                                                                            id: joint_427
                                                                                            objectName: "joint_427"
                                                                                            position: Qt.vector3d(-0.0662303, -0.0520327, -0.0305586)
                                                                                            Node {
                                                                                                id: joint_428
                                                                                                objectName: "joint_428"
                                                                                                position: Qt.vector3d(-0.06623, -0.0520314, -0.0305585)
                                                                                                Node {
                                                                                                    id: joint_429
                                                                                                    objectName: "joint_429"
                                                                                                    position: Qt.vector3d(-0.06623, -0.052033, -0.0305586)
                                                                                                    Node {
                                                                                                        id: joint_430
                                                                                                        objectName: "joint_430"
                                                                                                        position: Qt.vector3d(-0.0662302, -0.0520312, -0.0305587)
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
                                                                        id: joint_431
                                                                        objectName: "joint_431"
                                                                        position: Qt.vector3d(-0.0727227, -0.02305, -0.0629857)
                                                                        Node {
                                                                            id: joint_432
                                                                            objectName: "joint_432"
                                                                            position: Qt.vector3d(-0.035522, -0.0525755, -0.0245727)
                                                                            Node {
                                                                                id: joint_433
                                                                                objectName: "joint_433"
                                                                                position: Qt.vector3d(-0.0355222, -0.0525758, -0.0245728)
                                                                                Node {
                                                                                    id: joint_434
                                                                                    objectName: "joint_434"
                                                                                    position: Qt.vector3d(-0.035522, -0.0525744, -0.0245728)
                                                                                    Node {
                                                                                        id: joint_435
                                                                                        objectName: "joint_435"
                                                                                        position: Qt.vector3d(-0.0355222, -0.0525755, -0.0245728)
                                                                                        Node {
                                                                                            id: joint_436
                                                                                            objectName: "joint_436"
                                                                                            position: Qt.vector3d(-0.035522, -0.0525757, -0.0245728)
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_437
                                                                        objectName: "joint_437"
                                                                        position: Qt.vector3d(0.0922804, -0.087477, 0.0342461)
                                                                        Node {
                                                                            id: joint_438
                                                                            objectName: "joint_438"
                                                                            position: Qt.vector3d(-0.0828233, -0.0802471, -0.0553085)
                                                                            Node {
                                                                                id: joint_439
                                                                                objectName: "joint_439"
                                                                                position: Qt.vector3d(-0.0828233, -0.0802487, -0.0553088)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_440
                                                            objectName: "joint_440"
                                                            position: Qt.vector3d(0.0201623, -0.0501856, 0.00310785)
                                                            Node {
                                                                id: joint_441
                                                                objectName: "joint_441"
                                                                position: Qt.vector3d(-0.0681102, -0.0769329, -0.0772349)
                                                                Node {
                                                                    id: joint_442
                                                                    objectName: "joint_442"
                                                                    position: Qt.vector3d(-0.0681101, -0.076933, -0.0772348)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_330
                                        objectName: "joint_330"
                                        position: Qt.vector3d(-1.77154, 0.714286, -0.01)
                                        Node {
                                            id: joint_331
                                            objectName: "joint_331"
                                            position: Qt.vector3d(0, 0, 0.452654)
                                        }
                                    }
                                    Node {
                                        id: joint_332
                                        objectName: "joint_332"
                                        position: Qt.vector3d(-1.77154, 0.714286, 0.442654)
                                    }
                                    Node {
                                        id: joint_333
                                        objectName: "joint_333"
                                        position: Qt.vector3d(-1.48582, 0, 0)
                                        Node {
                                            id: joint_334
                                            objectName: "joint_334"
                                            position: Qt.vector3d(0, 0, 0.142857)
                                        }
                                        Node {
                                            id: joint_335
                                            objectName: "joint_335"
                                            Node {
                                                id: joint_336
                                                objectName: "joint_336"
                                            }
                                            Node {
                                                id: joint_337
                                                objectName: "joint_337"
                                                position: Qt.vector3d(0, 0.285714, 0)
                                                Node {
                                                    id: joint_338
                                                    objectName: "joint_338"
                                                }
                                                Node {
                                                    id: joint_339
                                                    objectName: "joint_339"
                                                    position: Qt.vector3d(0, 0.285714, 0)
                                                    Node {
                                                        id: joint_340
                                                        objectName: "joint_340"
                                                        Node {
                                                            id: joint_343
                                                            objectName: "joint_343"
                                                            position: Qt.vector3d(0.571429, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_341
                                        objectName: "joint_341"
                                        position: Qt.vector3d(-0.200107, 0, 0)
                                        Node {
                                            id: joint_342
                                            objectName: "joint_342"
                                            position: Qt.vector3d(-0.377877, 0.35413, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_344
                                        objectName: "joint_344"
                                        position: Qt.vector3d(0, 0.285714, 0)
                                    }
                                }
                                Node {
                                    id: joint_564
                                    objectName: "joint_564"
                                    position: Qt.vector3d(0, 0.042857, 0.137605)
                                    Node {
                                        id: joint_566
                                        objectName: "joint_566"
                                        position: Qt.vector3d(0, 0, 3.40598e-08)
                                    }
                                }
                            }
                            Node {
                                id: joint_686
                                objectName: "joint_686"
                                position: Qt.vector3d(0.153184, 0.127666, 0.00689941)
                                Node {
                                    id: joint_687
                                    objectName: "joint_687"
                                    position: Qt.vector3d(0.00338946, 0.00361075, -0.000246589)
                                    Node {
                                        id: joint_688
                                        objectName: "joint_688"
                                        position: Qt.vector3d(0.0137341, -0.0154964, 5.32184e-08)
                                        Node {
                                            id: joint_694
                                            objectName: "joint_694"
                                            position: Qt.vector3d(-5.10897e-08, -5.44957e-07, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_693
                                        objectName: "joint_693"
                                    }
                                }
                                Node {
                                    id: joint_692
                                    objectName: "joint_692"
                                    position: Qt.vector3d(3.40598e-08, -6.81196e-07, 0)
                                }
                                Node {
                                    id: joint_698
                                    objectName: "joint_698"
                                    position: Qt.vector3d(0.00267528, 0.00260598, 0.00784532)
                                    Node {
                                        id: joint_699
                                        objectName: "joint_699"
                                        position: Qt.vector3d(-0.00134303, 0.00042602, 0.0248958)
                                        Node {
                                            id: joint_715
                                            objectName: "joint_715"
                                            position: Qt.vector3d(-6.81196e-08, 4.08718e-07, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_714
                                        objectName: "joint_714"
                                        position: Qt.vector3d(5.10897e-08, 6.81196e-07, 0)
                                    }
                                }
                                Node {
                                    id: joint_700
                                    objectName: "joint_700"
                                    position: Qt.vector3d(0.00439898, -0.00630324, 0.0144985)
                                    Node {
                                        id: joint_701
                                        objectName: "joint_701"
                                        position: Qt.vector3d(0.0123145, -0.0330722, 0.0238081)
                                        Node {
                                            id: joint_717
                                            objectName: "joint_717"
                                            position: Qt.vector3d(-3.40598e-08, 5.44957e-07, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_716
                                        objectName: "joint_716"
                                        position: Qt.vector3d(5.10897e-08, -1.36239e-07, 0)
                                    }
                                }
                                Node {
                                    id: joint_702
                                    objectName: "joint_702"
                                    position: Qt.vector3d(0.00109909, 0.00270803, -0.0083572)
                                    Node {
                                        id: joint_703
                                        objectName: "joint_703"
                                        position: Qt.vector3d(-0.00220639, -0.00206852, -0.0266376)
                                        Node {
                                            id: joint_719
                                            objectName: "joint_719"
                                            position: Qt.vector3d(5.10897e-08, 0, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_718
                                        objectName: "joint_718"
                                        position: Qt.vector3d(-5.10897e-08, 0, 0)
                                    }
                                }
                                Node {
                                    id: joint_704
                                    objectName: "joint_704"
                                    position: Qt.vector3d(0.00679094, -0.00648458, -0.014006)
                                    Node {
                                        id: joint_705
                                        objectName: "joint_705"
                                        position: Qt.vector3d(0.0212274, -0.0272046, -0.0259997)
                                        Node {
                                            id: joint_721
                                            objectName: "joint_721"
                                            position: Qt.vector3d(-3.40598e-08, 0, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_720
                                        objectName: "joint_720"
                                        position: Qt.vector3d(-6.81196e-08, -4.08718e-07, 5.32184e-10)
                                    }
                                }
                            }
                            Node {
                                id: joint_689
                                objectName: "joint_689"
                                position: Qt.vector3d(-0.153184, 0.127666, 0.00689921)
                                Node {
                                    id: joint_690
                                    objectName: "joint_690"
                                    position: Qt.vector3d(-0.00338941, 0.00361075, -0.000246876)
                                    Node {
                                        id: joint_691
                                        objectName: "joint_691"
                                        position: Qt.vector3d(-0.013734, -0.0154965, -7.13127e-08)
                                        Node {
                                            id: joint_697
                                            objectName: "joint_697"
                                            position: Qt.vector3d(-5.10897e-08, 0, -5.32184e-10)
                                        }
                                    }
                                    Node {
                                        id: joint_696
                                        objectName: "joint_696"
                                        position: Qt.vector3d(-1.70299e-08, 4.08718e-07, -1.06437e-09)
                                    }
                                }
                                Node {
                                    id: joint_695
                                    objectName: "joint_695"
                                    position: Qt.vector3d(0, -2.72478e-07, -5.32184e-10)
                                }
                                Node {
                                    id: joint_706
                                    objectName: "joint_706"
                                    position: Qt.vector3d(-0.00267506, 0.00260626, 0.0078452)
                                    Node {
                                        id: joint_707
                                        objectName: "joint_707"
                                        position: Qt.vector3d(0.00451016, -0.000431606, 0.0261683)
                                        Node {
                                            id: joint_723
                                            objectName: "joint_723"
                                            position: Qt.vector3d(3.40598e-08, -4.08718e-07, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_722
                                        objectName: "joint_722"
                                        position: Qt.vector3d(5.10897e-08, -6.81196e-07, -6.38621e-09)
                                    }
                                }
                                Node {
                                    id: joint_708
                                    objectName: "joint_708"
                                    position: Qt.vector3d(-0.00439865, -0.00630297, 0.0144986)
                                    Node {
                                        id: joint_709
                                        objectName: "joint_709"
                                        position: Qt.vector3d(-0.00650743, -0.0365241, 0.0212861)
                                        Node {
                                            id: joint_725
                                            objectName: "joint_725"
                                            position: Qt.vector3d(-6.81196e-08, -1.36239e-07, 4.25747e-09)
                                        }
                                    }
                                    Node {
                                        id: joint_724
                                        objectName: "joint_724"
                                        position: Qt.vector3d(-6.81196e-08, 0, -4.25747e-09)
                                    }
                                }
                                Node {
                                    id: joint_710
                                    objectName: "joint_710"
                                    position: Qt.vector3d(-0.00109914, 0.00270844, -0.00835732)
                                    Node {
                                        id: joint_711
                                        objectName: "joint_711"
                                        position: Qt.vector3d(0.00409685, -0.000526292, -0.0272752)
                                        Node {
                                            id: joint_727
                                            objectName: "joint_727"
                                            position: Qt.vector3d(0, 6.81196e-07, -2.12874e-09)
                                        }
                                    }
                                    Node {
                                        id: joint_726
                                        objectName: "joint_726"
                                    }
                                }
                                Node {
                                    id: joint_712
                                    objectName: "joint_712"
                                    position: Qt.vector3d(-0.00679054, -0.00648417, -0.014006)
                                    Node {
                                        id: joint_713
                                        objectName: "joint_713"
                                        position: Qt.vector3d(-0.024775, -0.0289944, -0.0220419)
                                        Node {
                                            id: joint_729
                                            objectName: "joint_729"
                                            position: Qt.vector3d(-6.81196e-08, 0, -2.12874e-09)
                                        }
                                    }
                                    Node {
                                        id: joint_728
                                        objectName: "joint_728"
                                        position: Qt.vector3d(-5.10897e-08, -4.08718e-07, -5.32184e-10)
                                    }
                                }
                            }
                            Node {
                                id: joint_890
                                objectName: "joint_890"
                                position: Qt.vector3d(-3.39286e-07, 0.12246, -0.350728)
                                Node {
                                    id: joint_891
                                    objectName: "joint_891"
                                    position: Qt.vector3d(3.57143e-07, -1.98131, 0.350474)
                                    Node {
                                        id: joint_892
                                        objectName: "joint_892"
                                        position: Qt.vector3d(-1.23467e-07, 1.95355, -0.38987)
                                        Node {
                                            id: joint_908
                                            objectName: "joint_908"
                                            position: Qt.vector3d(0.0591443, 0, 0)
                                            Node {
                                                id: joint_977
                                                objectName: "joint_977"
                                                Node {
                                                    id: joint_978
                                                    objectName: "joint_978"
                                                    position: Qt.vector3d(0.0560234, -0.0665242, -0.0411784)
                                                    Node {
                                                        id: joint_979
                                                        objectName: "joint_979"
                                                        position: Qt.vector3d(0.0560234, -0.0665245, -0.0411785)
                                                        Node {
                                                            id: joint_980
                                                            objectName: "joint_980"
                                                            position: Qt.vector3d(0.0560234, -0.0665241, -0.0411784)
                                                            Node {
                                                                id: joint_981
                                                                objectName: "joint_981"
                                                                position: Qt.vector3d(0.0700139, -0.0551769, -0.0399328)
                                                                Node {
                                                                    id: joint_982
                                                                    objectName: "joint_982"
                                                                    position: Qt.vector3d(0.0700139, -0.0551765, -0.0399328)
                                                                    Node {
                                                                        id: joint_983
                                                                        objectName: "joint_983"
                                                                        position: Qt.vector3d(0.0700139, -0.0551767, -0.0399328)
                                                                        Node {
                                                                            id: joint_984
                                                                            objectName: "joint_984"
                                                                            position: Qt.vector3d(0.0808905, -0.0426224, -0.0437519)
                                                                            Node {
                                                                                id: joint_985
                                                                                objectName: "joint_985"
                                                                                position: Qt.vector3d(0.0808905, -0.0426224, -0.0437519)
                                                                                Node {
                                                                                    id: joint_986
                                                                                    objectName: "joint_986"
                                                                                    position: Qt.vector3d(0.0808904, -0.0426224, -0.0437517)
                                                                                    Node {
                                                                                        id: joint_987
                                                                                        objectName: "joint_987"
                                                                                        position: Qt.vector3d(0.148096, -0.0613831, -0.0874284)
                                                                                        Node {
                                                                                            id: joint_988
                                                                                            objectName: "joint_988"
                                                                                            position: Qt.vector3d(0.148096, -0.0613828, -0.0874284)
                                                                                            Node {
                                                                                                id: joint_989
                                                                                                objectName: "joint_989"
                                                                                                position: Qt.vector3d(0.148096, -0.0613828, -0.0874283)
                                                                                                Node {
                                                                                                    id: joint_990
                                                                                                    objectName: "joint_990"
                                                                                                    position: Qt.vector3d(0.14978, -0.0384318, -0.0947187)
                                                                                                    Node {
                                                                                                        id: joint_991
                                                                                                        objectName: "joint_991"
                                                                                                        position: Qt.vector3d(0.14978, -0.0384317, -0.0947187)
                                                                                                        Node {
                                                                                                            id: joint_992
                                                                                                            objectName: "joint_992"
                                                                                                            position: Qt.vector3d(0.14978, -0.0384317, -0.0947187)
                                                                                                            Node {
                                                                                                                id: joint_993
                                                                                                                objectName: "joint_993"
                                                                                                                position: Qt.vector3d(0.14978, -0.0384317, -0.0947185)
                                                                                                                Node {
                                                                                                                    id: joint_994
                                                                                                                    objectName: "joint_994"
                                                                                                                    position: Qt.vector3d(0.14978, -0.0384317, -0.0947188)
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_1018
                                                                                                            objectName: "joint_1018"
                                                                                                            position: Qt.vector3d(-0.23478, 0.0193235, 0.090639)
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_1015
                                                                                                objectName: "joint_1015"
                                                                                                position: Qt.vector3d(-0.251203, 0.166006, 0.147686)
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_1016
                                                                                                objectName: "joint_1016"
                                                                                                position: Qt.vector3d(-0.118249, 0.0713485, 0.0430726)
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_1017
                                                                                                objectName: "joint_1017"
                                                                                                position: Qt.vector3d(0.0144153, -0.0184217, -0.0732561)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_1014
                                                                                    objectName: "joint_1014"
                                                                                    position: Qt.vector3d(0.0274421, -0.0151972, -0.0131118)
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_1013
                                                                                objectName: "joint_1013"
                                                                                position: Qt.vector3d(0.00443813, -0.0623989, -0.00644207)
                                                                            }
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
                                            id: joint_909
                                            objectName: "joint_909"
                                            position: Qt.vector3d(-0.0591443, 0, 0)
                                            Node {
                                                id: joint_995
                                                objectName: "joint_995"
                                                Node {
                                                    id: joint_996
                                                    objectName: "joint_996"
                                                    position: Qt.vector3d(-0.0560234, -0.0665245, -0.0411786)
                                                    Node {
                                                        id: joint_997
                                                        objectName: "joint_997"
                                                        position: Qt.vector3d(-0.0560234, -0.0665242, -0.0411786)
                                                        Node {
                                                            id: joint_998
                                                            objectName: "joint_998"
                                                            position: Qt.vector3d(-0.0560234, -0.0665241, -0.0411786)
                                                            Node {
                                                                id: joint_999
                                                                objectName: "joint_999"
                                                                position: Qt.vector3d(-0.070014, -0.0551769, -0.0399329)
                                                                Node {
                                                                    id: joint_1000
                                                                    objectName: "joint_1000"
                                                                    position: Qt.vector3d(-0.070014, -0.0551765, -0.0399329)
                                                                    Node {
                                                                        id: joint_1001
                                                                        objectName: "joint_1001"
                                                                        position: Qt.vector3d(-0.070014, -0.0551767, -0.0399329)
                                                                        Node {
                                                                            id: joint_1002
                                                                            objectName: "joint_1002"
                                                                            position: Qt.vector3d(-0.0808906, -0.0426224, -0.0437519)
                                                                            Node {
                                                                                id: joint_1003
                                                                                objectName: "joint_1003"
                                                                                position: Qt.vector3d(-0.0808905, -0.0426224, -0.0437517)
                                                                                Node {
                                                                                    id: joint_1004
                                                                                    objectName: "joint_1004"
                                                                                    position: Qt.vector3d(-0.0808905, -0.0426224, -0.0437519)
                                                                                    Node {
                                                                                        id: joint_1005
                                                                                        objectName: "joint_1005"
                                                                                        position: Qt.vector3d(-0.148096, -0.0613822, -0.0874285)
                                                                                        Node {
                                                                                            id: joint_1006
                                                                                            objectName: "joint_1006"
                                                                                            position: Qt.vector3d(-0.148096, -0.0613822, -0.0874286)
                                                                                            Node {
                                                                                                id: joint_1007
                                                                                                objectName: "joint_1007"
                                                                                                position: Qt.vector3d(-0.148096, -0.0613822, -0.0874284)
                                                                                                Node {
                                                                                                    id: joint_1008
                                                                                                    objectName: "joint_1008"
                                                                                                    position: Qt.vector3d(-0.14978, -0.0384314, -0.0947187)
                                                                                                    Node {
                                                                                                        id: joint_1009
                                                                                                        objectName: "joint_1009"
                                                                                                        position: Qt.vector3d(-0.14978, -0.0384312, -0.0947185)
                                                                                                        Node {
                                                                                                            id: joint_1010
                                                                                                            objectName: "joint_1010"
                                                                                                            position: Qt.vector3d(-0.14978, -0.0384313, -0.0947188)
                                                                                                            Node {
                                                                                                                id: joint_1011
                                                                                                                objectName: "joint_1011"
                                                                                                                position: Qt.vector3d(-0.14978, -0.0384312, -0.0947187)
                                                                                                                Node {
                                                                                                                    id: joint_1012
                                                                                                                    objectName: "joint_1012"
                                                                                                                    position: Qt.vector3d(-0.149781, -0.0384314, -0.0947187)
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_1024
                                                                                                            objectName: "joint_1024"
                                                                                                            position: Qt.vector3d(0.234784, 0.0193164, 0.0906375)
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_1021
                                                                                                objectName: "joint_1021"
                                                                                                position: Qt.vector3d(0.251206, 0.166002, 0.147685)
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_1022
                                                                                                objectName: "joint_1022"
                                                                                                position: Qt.vector3d(0.118252, 0.0713447, 0.0430718)
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_1023
                                                                                                objectName: "joint_1023"
                                                                                                position: Qt.vector3d(-0.0144114, -0.0184262, -0.0732575)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_1019
                                                                                    objectName: "joint_1019"
                                                                                    position: Qt.vector3d(0.0764545, -0.0197781, 0.037309)
                                                                                }
                                                                                Node {
                                                                                    id: joint_1020
                                                                                    objectName: "joint_1020"
                                                                                    position: Qt.vector3d(-0.0274402, -0.015199, -0.0131127)
                                                                                }
                                                                            }
                                                                        }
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
                                        id: joint_893
                                        objectName: "joint_893"
                                        position: Qt.vector3d(-1.77154, 0.714286, -0.01)
                                        Node {
                                            id: joint_894
                                            objectName: "joint_894"
                                            position: Qt.vector3d(0, 0, 0.452654)
                                        }
                                    }
                                    Node {
                                        id: joint_895
                                        objectName: "joint_895"
                                        position: Qt.vector3d(-1.77154, 0.714286, 0.442654)
                                    }
                                    Node {
                                        id: joint_896
                                        objectName: "joint_896"
                                        position: Qt.vector3d(-1.48582, 0, 0)
                                        Node {
                                            id: joint_897
                                            objectName: "joint_897"
                                            position: Qt.vector3d(0, 0, 0.142857)
                                        }
                                        Node {
                                            id: joint_898
                                            objectName: "joint_898"
                                            Node {
                                                id: joint_899
                                                objectName: "joint_899"
                                            }
                                            Node {
                                                id: joint_900
                                                objectName: "joint_900"
                                                position: Qt.vector3d(0, 0.285714, 0)
                                                Node {
                                                    id: joint_901
                                                    objectName: "joint_901"
                                                }
                                                Node {
                                                    id: joint_902
                                                    objectName: "joint_902"
                                                    position: Qt.vector3d(0, 0.285714, 0)
                                                    Node {
                                                        id: joint_903
                                                        objectName: "joint_903"
                                                        Node {
                                                            id: joint_906
                                                            objectName: "joint_906"
                                                            position: Qt.vector3d(0.05725, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_904
                                        objectName: "joint_904"
                                        position: Qt.vector3d(-0.200108, 0, 0)
                                        Node {
                                            id: joint_905
                                            objectName: "joint_905"
                                            position: Qt.vector3d(-0.94275, 0.35413, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_907
                                        objectName: "joint_907"
                                        position: Qt.vector3d(0, 0.285714, 0)
                                    }
                                }
                                Node {
                                    id: joint_910
                                    objectName: "joint_910"
                                    position: Qt.vector3d(3.57143e-07, -1.98131, 0.350474)
                                    Node {
                                        id: joint_911
                                        objectName: "joint_911"
                                        position: Qt.vector3d(-3.83173e-08, 2.1035, -0.356678)
                                        Node {
                                            id: joint_927
                                            objectName: "joint_927"
                                            position: Qt.vector3d(0.0884088, 0, 0)
                                            Node {
                                                id: joint_929
                                                objectName: "joint_929"
                                                Node {
                                                    id: joint_930
                                                    objectName: "joint_930"
                                                    position: Qt.vector3d(0.0272429, 0.0271399, -0.0779324)
                                                    Node {
                                                        id: joint_931
                                                        objectName: "joint_931"
                                                        position: Qt.vector3d(0.0272429, 0.0271398, -0.0779325)
                                                        Node {
                                                            id: joint_932
                                                            objectName: "joint_932"
                                                            position: Qt.vector3d(0.0272429, 0.0271402, -0.0779324)
                                                            Node {
                                                                id: joint_933
                                                                objectName: "joint_933"
                                                                position: Qt.vector3d(0.0698479, -0.0422531, -0.0691715)
                                                                Node {
                                                                    id: joint_934
                                                                    objectName: "joint_934"
                                                                    position: Qt.vector3d(0.0698479, -0.0422531, -0.0691714)
                                                                    Node {
                                                                        id: joint_935
                                                                        objectName: "joint_935"
                                                                        position: Qt.vector3d(0.127747, 0.060027, -0.0184932)
                                                                        Node {
                                                                            id: joint_936
                                                                            objectName: "joint_936"
                                                                            position: Qt.vector3d(0.0891476, -0.00815964, -0.0522787)
                                                                            Node {
                                                                                id: joint_937
                                                                                objectName: "joint_937"
                                                                                position: Qt.vector3d(0.0891476, -0.00815977, -0.0522787)
                                                                                Node {
                                                                                    id: joint_938
                                                                                    objectName: "joint_938"
                                                                                    position: Qt.vector3d(-0.164476, 0.0140215, 0.122792)
                                                                                    Node {
                                                                                        id: joint_939
                                                                                        objectName: "joint_939"
                                                                                        position: Qt.vector3d(0.157433, -0.0122192, -0.0452023)
                                                                                        Node {
                                                                                            id: joint_940
                                                                                            objectName: "joint_940"
                                                                                            position: Qt.vector3d(0.157432, -0.012219, -0.0452023)
                                                                                            Node {
                                                                                                id: joint_941
                                                                                                objectName: "joint_941"
                                                                                                position: Qt.vector3d(0.157432, -0.0122192, -0.0452022)
                                                                                                Node {
                                                                                                    id: joint_942
                                                                                                    objectName: "joint_942"
                                                                                                    position: Qt.vector3d(0.166985, 0.0168619, 0.00158984)
                                                                                                    Node {
                                                                                                        id: joint_943
                                                                                                        objectName: "joint_943"
                                                                                                        position: Qt.vector3d(0.166985, 0.0168618, 0.00158971)
                                                                                                        Node {
                                                                                                            id: joint_944
                                                                                                            objectName: "joint_944"
                                                                                                            position: Qt.vector3d(0.166985, 0.0168619, 0.00158978)
                                                                                                            Node {
                                                                                                                id: joint_945
                                                                                                                objectName: "joint_945"
                                                                                                                position: Qt.vector3d(-4.08718e-07, -2.72478e-07, 0.014879)
                                                                                                                Node {
                                                                                                                    id: joint_946
                                                                                                                    objectName: "joint_946"
                                                                                                                    position: Qt.vector3d(-6.81196e-07, -4.08718e-07, 0.0148789)
                                                                                                                    Node {
                                                                                                                        id: joint_947
                                                                                                                        objectName: "joint_947"
                                                                                                                        position: Qt.vector3d(-4.08718e-07, -4.08718e-07, 0.014879)
                                                                                                                        Node {
                                                                                                                            id: joint_948
                                                                                                                            objectName: "joint_948"
                                                                                                                            position: Qt.vector3d(0.348118, -0.227575, -0.0195573)
                                                                                                                            Node {
                                                                                                                                id: joint_949
                                                                                                                                objectName: "joint_949"
                                                                                                                                position: Qt.vector3d(0.348117, -0.227575, -0.0195573)
                                                                                                                                Node {
                                                                                                                                    id: joint_950
                                                                                                                                    objectName: "joint_950"
                                                                                                                                    position: Qt.vector3d(0.348118, -0.227575, -0.0195573)
                                                                                                                                    Node {
                                                                                                                                        id: joint_951
                                                                                                                                        objectName: "joint_951"
                                                                                                                                        position: Qt.vector3d(0.32524, -0.200333, -0.0551709)
                                                                                                                                        Node {
                                                                                                                                            id: joint_952
                                                                                                                                            objectName: "joint_952"
                                                                                                                                            position: Qt.vector3d(0.32524, -0.200333, -0.0551709)
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                        Node {
                                                                                                                            id: joint_1034
                                                                                                                            objectName: "joint_1034"
                                                                                                                            position: Qt.vector3d(0.24874, -0.116911, -0.00479378)
                                                                                                                            Node {
                                                                                                                                id: joint_1035
                                                                                                                                objectName: "joint_1035"
                                                                                                                                position: Qt.vector3d(0.396801, -0.638092, -0.0721998)
                                                                                                                            }
                                                                                                                        }
                                                                                                                        Node {
                                                                                                                            id: joint_1036
                                                                                                                            objectName: "joint_1036"
                                                                                                                            position: Qt.vector3d(0.0951903, -0.126262, 0.000852108)
                                                                                                                            Node {
                                                                                                                                id: joint_1037
                                                                                                                                objectName: "joint_1037"
                                                                                                                                position: Qt.vector3d(0.160259, -0.491611, -0.0605634)
                                                                                                                            }
                                                                                                                        }
                                                                                                                        Node {
                                                                                                                            id: joint_1038
                                                                                                                            objectName: "joint_1038"
                                                                                                                            position: Qt.vector3d(-0.0170358, -0.126382, 0.00516129)
                                                                                                                            Node {
                                                                                                                                id: joint_1039
                                                                                                                                objectName: "joint_1039"
                                                                                                                                position: Qt.vector3d(0.0273824, -0.364181, -0.0441857)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_1028
                                                                                                            objectName: "joint_1028"
                                                                                                            position: Qt.vector3d(-0.000818661, 0.076554, -0.0316146)
                                                                                                            Node {
                                                                                                                id: joint_1029
                                                                                                                objectName: "joint_1029"
                                                                                                                position: Qt.vector3d(-0.111734, -0.219009, -0.063017)
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_1030
                                                                                                            objectName: "joint_1030"
                                                                                                            position: Qt.vector3d(-0.0294537, 0.0932721, -0.0256566)
                                                                                                            Node {
                                                                                                                id: joint_1031
                                                                                                                objectName: "joint_1031"
                                                                                                                position: Qt.vector3d(-0.195972, -0.190824, -0.0815118)
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_1032
                                                                                                            objectName: "joint_1032"
                                                                                                            position: Qt.vector3d(-0.0458291, 0.104429, -0.0136009)
                                                                                                            Node {
                                                                                                                id: joint_1033
                                                                                                                objectName: "joint_1033"
                                                                                                                position: Qt.vector3d(-0.251035, -0.123097, -0.0611901)
                                                                                                            }
                                                                                                        }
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
                                                                        id: joint_1025
                                                                        objectName: "joint_1025"
                                                                        position: Qt.vector3d(0.128853, 0.0612244, -0.0932612)
                                                                    }
                                                                    Node {
                                                                        id: joint_1026
                                                                        objectName: "joint_1026"
                                                                        position: Qt.vector3d(0.0682497, -0.076961, -0.105207)
                                                                    }
                                                                    Node {
                                                                        id: joint_1027
                                                                        objectName: "joint_1027"
                                                                        position: Qt.vector3d(-0.0454583, -0.213303, -0.0597245)
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: joint_928
                                            objectName: "joint_928"
                                            position: Qt.vector3d(-0.0884088, 0, 1.36239e-07)
                                            Node {
                                                id: joint_953
                                                objectName: "joint_953"
                                                Node {
                                                    id: joint_954
                                                    objectName: "joint_954"
                                                    position: Qt.vector3d(-0.0272431, 0.0271399, -0.0779324)
                                                    Node {
                                                        id: joint_955
                                                        objectName: "joint_955"
                                                        position: Qt.vector3d(-0.0272431, 0.0271398, -0.0779323)
                                                        Node {
                                                            id: joint_956
                                                            objectName: "joint_956"
                                                            position: Qt.vector3d(-0.0272431, 0.0271402, -0.0779324)
                                                            Node {
                                                                id: joint_957
                                                                objectName: "joint_957"
                                                                position: Qt.vector3d(-0.0698476, -0.0422534, -0.0691716)
                                                                Node {
                                                                    id: joint_958
                                                                    objectName: "joint_958"
                                                                    position: Qt.vector3d(-0.0698476, -0.0422531, -0.0691716)
                                                                    Node {
                                                                        id: joint_959
                                                                        objectName: "joint_959"
                                                                        position: Qt.vector3d(-0.127747, 0.0600264, -0.0184934)
                                                                        Node {
                                                                            id: joint_960
                                                                            objectName: "joint_960"
                                                                            position: Qt.vector3d(-0.00460652, -0.000766209, 0.00607838)
                                                                            Node {
                                                                                id: joint_961
                                                                                objectName: "joint_961"
                                                                                position: Qt.vector3d(-0.00460655, -0.000766073, 0.00607831)
                                                                                Node {
                                                                                    id: joint_962
                                                                                    objectName: "joint_962"
                                                                                    position: Qt.vector3d(-0.00460655, -0.000766209, 0.00607838)
                                                                                    Node {
                                                                                        id: joint_963
                                                                                        objectName: "joint_963"
                                                                                        position: Qt.vector3d(-0.157433, -0.0122187, -0.045202)
                                                                                        Node {
                                                                                            id: joint_964
                                                                                            objectName: "joint_964"
                                                                                            position: Qt.vector3d(-0.157433, -0.0122185, -0.0452021)
                                                                                            Node {
                                                                                                id: joint_965
                                                                                                objectName: "joint_965"
                                                                                                position: Qt.vector3d(-0.157433, -0.0122187, -0.0452021)
                                                                                                Node {
                                                                                                    id: joint_966
                                                                                                    objectName: "joint_966"
                                                                                                    position: Qt.vector3d(-0.118896, 0.0355013, -0.00471388)
                                                                                                    Node {
                                                                                                        id: joint_967
                                                                                                        objectName: "joint_967"
                                                                                                        position: Qt.vector3d(-0.118896, 0.0355013, -0.00471401)
                                                                                                        Node {
                                                                                                            id: joint_968
                                                                                                            objectName: "joint_968"
                                                                                                            position: Qt.vector3d(-0.263161, -0.0204156, 0.0141965)
                                                                                                            Node {
                                                                                                                id: joint_969
                                                                                                                objectName: "joint_969"
                                                                                                                position: Qt.vector3d(0, -1.36239e-06, 0.0148795)
                                                                                                                Node {
                                                                                                                    id: joint_970
                                                                                                                    objectName: "joint_970"
                                                                                                                    position: Qt.vector3d(1.36239e-07, -1.22615e-06, 0.0148795)
                                                                                                                    Node {
                                                                                                                        id: joint_971
                                                                                                                        objectName: "joint_971"
                                                                                                                        position: Qt.vector3d(0, -1.49863e-06, 0.0148795)
                                                                                                                        Node {
                                                                                                                            id: joint_972
                                                                                                                            objectName: "joint_972"
                                                                                                                            position: Qt.vector3d(-0.348117, -0.227576, -0.0195569)
                                                                                                                            Node {
                                                                                                                                id: joint_973
                                                                                                                                objectName: "joint_973"
                                                                                                                                position: Qt.vector3d(-0.348117, -0.227576, -0.0195569)
                                                                                                                                Node {
                                                                                                                                    id: joint_974
                                                                                                                                    objectName: "joint_974"
                                                                                                                                    position: Qt.vector3d(-0.348117, -0.227576, -0.0195569)
                                                                                                                                    Node {
                                                                                                                                        id: joint_975
                                                                                                                                        objectName: "joint_975"
                                                                                                                                        position: Qt.vector3d(-0.32524, -0.200332, -0.0551718)
                                                                                                                                        Node {
                                                                                                                                            id: joint_976
                                                                                                                                            objectName: "joint_976"
                                                                                                                                            position: Qt.vector3d(-0.32524, -0.200332, -0.055172)
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                                Node {
                                                                                                                                    id: joint_1049
                                                                                                                                    objectName: "joint_1049"
                                                                                                                                    position: Qt.vector3d(0.447495, 0.338242, 0.0343179)
                                                                                                                                    Node {
                                                                                                                                        id: joint_1050
                                                                                                                                        objectName: "joint_1050"
                                                                                                                                        position: Qt.vector3d(-0.396802, -0.638092, -0.0721995)
                                                                                                                                    }
                                                                                                                                }
                                                                                                                                Node {
                                                                                                                                    id: joint_1051
                                                                                                                                    objectName: "joint_1051"
                                                                                                                                    position: Qt.vector3d(0.601046, 0.328893, 0.0399641)
                                                                                                                                    Node {
                                                                                                                                        id: joint_1052
                                                                                                                                        objectName: "joint_1052"
                                                                                                                                        position: Qt.vector3d(-0.16026, -0.491611, -0.0605632)
                                                                                                                                    }
                                                                                                                                }
                                                                                                                                Node {
                                                                                                                                    id: joint_1053
                                                                                                                                    objectName: "joint_1053"
                                                                                                                                    position: Qt.vector3d(0.713273, 0.328772, 0.0442729)
                                                                                                                                    Node {
                                                                                                                                        id: joint_1054
                                                                                                                                        objectName: "joint_1054"
                                                                                                                                        position: Qt.vector3d(-0.0273826, -0.364181, -0.0441853)
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_1043
                                                                                                            objectName: "joint_1043"
                                                                                                            position: Qt.vector3d(-0.0953568, 0.0392754, -0.0190082)
                                                                                                            Node {
                                                                                                                id: joint_1044
                                                                                                                objectName: "joint_1044"
                                                                                                                position: Qt.vector3d(0.111734, -0.219009, -0.0630165)
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_1045
                                                                                                            objectName: "joint_1045"
                                                                                                            position: Qt.vector3d(-0.0667221, 0.0559938, -0.0130501)
                                                                                                            Node {
                                                                                                                id: joint_1046
                                                                                                                objectName: "joint_1046"
                                                                                                                position: Qt.vector3d(0.195973, -0.190824, -0.0815116)
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_1047
                                                                                                            objectName: "joint_1047"
                                                                                                            position: Qt.vector3d(-0.0503466, 0.0671507, -0.00099441)
                                                                                                            Node {
                                                                                                                id: joint_1048
                                                                                                                objectName: "joint_1048"
                                                                                                                position: Qt.vector3d(0.251035, -0.123097, -0.0611901)
                                                                                                            }
                                                                                                        }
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
                                                                        id: joint_1040
                                                                        objectName: "joint_1040"
                                                                        position: Qt.vector3d(-0.128853, 0.0612247, -0.0932616)
                                                                    }
                                                                    Node {
                                                                        id: joint_1041
                                                                        objectName: "joint_1041"
                                                                        position: Qt.vector3d(-0.0682495, -0.0769611, -0.105207)
                                                                    }
                                                                    Node {
                                                                        id: joint_1042
                                                                        objectName: "joint_1042"
                                                                        position: Qt.vector3d(0.0454584, -0.213304, -0.0597243)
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
                                        id: joint_912
                                        objectName: "joint_912"
                                        position: Qt.vector3d(-1.77154, 0.714286, -0.01)
                                        Node {
                                            id: joint_913
                                            objectName: "joint_913"
                                            position: Qt.vector3d(0, 0, 0.452654)
                                        }
                                    }
                                    Node {
                                        id: joint_914
                                        objectName: "joint_914"
                                        position: Qt.vector3d(-1.77154, 0.714286, 0.442654)
                                    }
                                    Node {
                                        id: joint_915
                                        objectName: "joint_915"
                                        position: Qt.vector3d(-1.48582, 0, 0)
                                        Node {
                                            id: joint_916
                                            objectName: "joint_916"
                                            position: Qt.vector3d(0, 0, 0.142857)
                                        }
                                        Node {
                                            id: joint_917
                                            objectName: "joint_917"
                                            Node {
                                                id: joint_918
                                                objectName: "joint_918"
                                            }
                                            Node {
                                                id: joint_919
                                                objectName: "joint_919"
                                                position: Qt.vector3d(0, 0.285714, 0)
                                                Node {
                                                    id: joint_920
                                                    objectName: "joint_920"
                                                }
                                                Node {
                                                    id: joint_921
                                                    objectName: "joint_921"
                                                    position: Qt.vector3d(0, 0.285714, 0)
                                                    Node {
                                                        id: joint_922
                                                        objectName: "joint_922"
                                                        Node {
                                                            id: joint_925
                                                            objectName: "joint_925"
                                                            position: Qt.vector3d(0.05725, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_923
                                        objectName: "joint_923"
                                        position: Qt.vector3d(-0.200108, 0, 0)
                                        Node {
                                            id: joint_924
                                            objectName: "joint_924"
                                            position: Qt.vector3d(-0.94275, 0.35413, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_926
                                        objectName: "joint_926"
                                        position: Qt.vector3d(0, 0.285714, 0)
                                    }
                                }
                            }
                        }
                    }
                }
                Node {
                    id: joint_005
                    objectName: "joint_005"
                    position: Qt.vector3d(0, -1.36239e-07, 0)
                }
            }
            Node {
                id: joint_006
                objectName: "joint_006"
                position: Qt.vector3d(0.199584, 0, -0.0694024)
                Node {
                    id: joint_007
                    objectName: "joint_007"
                    position: Qt.vector3d(0.000943712, 0.249294, -0.0015038)
                    Node {
                        id: joint_008
                        objectName: "joint_008"
                        position: Qt.vector3d(-0.000943712, -0.234658, 0.0683763)
                    }
                }
            }
            Node {
                id: joint_009
                objectName: "joint_009"
                position: Qt.vector3d(-0.199584, 0, -0.0694024)
                Node {
                    id: joint_010
                    objectName: "joint_010"
                    position: Qt.vector3d(-0.000943712, 0.249294, -0.0015038)
                    Node {
                        id: joint_011
                        objectName: "joint_011"
                        position: Qt.vector3d(0.000943712, -0.234658, 0.0683763)
                    }
                }
            }
        }
        Model {
            id: part_0
            objectName: "part_0"
            source: "meshes/part_0_mesh.mesh"
            skin: skin1250
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget1063,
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
            skin: skin1250
            materials: [
                part_1_material
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin1250
            materials: [
                part_2_material
            ]
        }
        Model {
            id: cutout_3
            objectName: "cutout_3"
            source: "meshes/cutout_3_mesh.mesh"
            skin: skin1250
            materials: [
                cutout_3_material
            ]
        }
        Model {
            id: cutout_4
            objectName: "cutout_4"
            source: "meshes/cutout_4_mesh.mesh"
            skin: skin1250
            materials: [
                cutout_4_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget1092,
                focus_eyes_morphtarget1093,
                talk_open_morphtarget1094,
                laugh_morphtarget1095,
                smile_morphtarget1096,
                talk_wide_morphtarget1097,
                talk_round_morphtarget1098
            ]
        }
        Model {
            id: cutout_5
            objectName: "cutout_5"
            source: "meshes/cutout_5_mesh.mesh"
            skin: skin1250
            materials: [
                cutout_5_material
            ]
            morphTargets: [
                blink_morphtarget1103,
                happy_eyes_morphtarget1104,
                focus_eyes_morphtarget1105,
                talk_open_morphtarget1106,
                laugh_morphtarget1107,
                smile_morphtarget1108,
                talk_wide_morphtarget1109,
                talk_round_morphtarget1110
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin1250
            materials: [
                part_6_material
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin1250
            materials: [
                part_7_material
            ]
            morphTargets: [
                blink_morphtarget1119,
                happy_eyes_morphtarget1120,
                focus_eyes_morphtarget1121,
                talk_open_morphtarget1122,
                laugh_morphtarget1123,
                smile_morphtarget1124,
                talk_wide_morphtarget1125,
                talk_round_morphtarget1126
            ]
        }
        Model {
            id: blend_8
            objectName: "blend_8"
            source: "meshes/blend_8_mesh.mesh"
            skin: skin1250
            materials: [
                blend_8_material
            ]
        }
        Model {
            id: blend_9
            objectName: "blend_9"
            source: "meshes/blend_9_mesh.mesh"
            skin: skin1250
            materials: [
                blend_9_material
            ]
        }
        Model {
            id: blend_10
            objectName: "blend_10"
            source: "meshes/blend_10_mesh.mesh"
            skin: skin1250
            materials: [
                blend_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin1250
            materials: [
                part_11_material
            ]
            morphTargets: [
                blink_morphtarget1143,
                happy_eyes_morphtarget1144,
                focus_eyes_morphtarget1145,
                talk_open_morphtarget1146,
                laugh_morphtarget1147,
                smile_morphtarget1148,
                talk_wide_morphtarget1149,
                talk_round_morphtarget1150
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin1250
            materials: [
                part_12_material
            ]
            morphTargets: [
                blink_morphtarget1155,
                happy_eyes_morphtarget1156,
                focus_eyes_morphtarget1157,
                talk_open_morphtarget1158,
                laugh_morphtarget1159,
                smile_morphtarget1160,
                talk_wide_morphtarget1161,
                talk_round_morphtarget1162
            ]
        }
        Model {
            id: cutout_13
            objectName: "cutout_13"
            source: "meshes/cutout_13_mesh.mesh"
            skin: skin1250
            materials: [
                cutout_13_material
            ]
            morphTargets: [
                blink_morphtarget1167,
                happy_eyes_morphtarget1168,
                focus_eyes_morphtarget1169,
                talk_open_morphtarget1170,
                laugh_morphtarget1171,
                smile_morphtarget1172,
                talk_wide_morphtarget1173,
                talk_round_morphtarget1174
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin1250
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin1250
            materials: [
                part_16_material
            ]
        }
        Model {
            id: blend_17
            objectName: "blend_17"
            source: "meshes/blend_17_mesh.mesh"
            skin: skin1250
            materials: [
                blend_17_material
            ]
        }
        Model {
            id: blend_18
            objectName: "blend_18"
            source: "meshes/blend_18_mesh.mesh"
            skin: skin1250
            materials: [
                blend_18_material
            ]
        }
        Model {
            id: part_19
            objectName: "part_19"
            source: "meshes/part_19_mesh.mesh"
            skin: skin1250
            materials: [
                part_19_material
            ]
        }
        Model {
            id: part_21
            objectName: "part_21"
            source: "meshes/part_21_mesh.mesh"
            skin: skin1250
            materials: [
                part_21_material
            ]
        }
        Model {
            id: blend_22
            objectName: "blend_22"
            source: "meshes/blend_22_mesh.mesh"
            skin: skin1250
            materials: [
                blend_22_material
            ]
        }
        Model {
            id: part_23
            objectName: "part_23"
            source: "meshes/part_23_mesh.mesh"
            skin: skin1250
            materials: [
                part_23_material
            ]
        }
        Model {
            id: part_24
            objectName: "part_24"
            source: "meshes/part_24_mesh.mesh"
            skin: skin1250
            materials: [
                part_24_material
            ]
        }
        Model {
            id: part_25
            objectName: "part_25"
            source: "meshes/part_25_mesh.mesh"
            skin: skin1250
            materials: [
                part_25_material
            ]
        }
        Model {
            id: part_26
            objectName: "part_26"
            source: "meshes/part_26_mesh.mesh"
            skin: skin1250
            materials: [
                part_26_material
            ]
        }
        Model {
            id: part_27
            objectName: "part_27"
            source: "meshes/part_27_mesh.mesh"
            skin: skin1250
            materials: [
                part_27_material
            ]
        }
        Model {
            id: blend_28
            objectName: "blend_28"
            source: "meshes/blend_28_mesh.mesh"
            skin: skin1250
            materials: [
                blend_28_material
            ]
        }
        Model {
            id: part_29
            objectName: "part_29"
            source: "meshes/part_29_mesh.mesh"
            skin: skin1250
            materials: [
                part_29_material
            ]
        }
        Model {
            id: part_30
            objectName: "part_30"
            source: "meshes/part_30_mesh.mesh"
            skin: skin1250
            materials: [
                part_30_material
            ]
        }
        Model {
            id: part_31
            objectName: "part_31"
            source: "meshes/part_31_mesh.mesh"
            skin: skin1250
            materials: [
                part_31_material
            ]
        }
        Model {
            id: part_32
            objectName: "part_32"
            source: "meshes/part_32_mesh.mesh"
            skin: skin1250
            materials: [
                part_32_material
            ]
        }
        Model {
            id: blend_46
            objectName: "blend_46"
            source: "meshes/blend_46_mesh.mesh"
            skin: skin1250
            materials: [
                blend_46_material
            ]
            morphTargets: [
                blink_morphtarget1251,
                happy_eyes_morphtarget1252,
                focus_eyes_morphtarget1253,
                talk_open_morphtarget1254,
                laugh_morphtarget1255,
                smile_morphtarget1256,
                talk_wide_morphtarget1257,
                talk_round_morphtarget1258
            ]
        }
    }

    // Animations:
}
