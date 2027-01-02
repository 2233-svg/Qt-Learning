// Generated locally from the supplied PMX. See the source model's RM.txt.
import QtQuick
import QtQuick3D

Node {
    id: node

    readonly property var rigHairChains: [[joint_096, joint_100], [joint_048, joint_052]]

    property alias rig_thumb_base_l: joint_148
    property alias rig_thumb_middle_l: joint_149
    property alias rig_thumb_tip_l: joint_150
    property alias rig_thumb_base_r: joint_165
    property alias rig_thumb_middle_r: joint_166
    property alias rig_thumb_tip_r: joint_167

    property alias rig_waist: joint_004
    property alias rig_lower_spine: joint_006
    property alias rig_clavicle_l: joint_123
    property alias rig_thigh_l: joint_278
    property alias rig_thigh_fk_l: joint_037
    property alias rig_knee_l: joint_279
    property alias rig_knee_fk_l: joint_038
    property alias rig_ankle_l: joint_280
    property alias rig_ankle_fk_l: joint_039
    property alias rig_clavicle_r: joint_152
    property alias rig_thigh_r: joint_274
    property alias rig_thigh_fk_r: joint_033
    property alias rig_knee_r: joint_275
    property alias rig_knee_fk_r: joint_034
    property alias rig_ankle_r: joint_276
    property alias rig_ankle_fk_r: joint_035
    property alias rig_index_base_r: joint_168
    property alias rig_index_middle_r: joint_169
    property alias rig_index_tip_r: joint_170
    property alias rig_middle_base_r: joint_171
    property alias rig_middle_middle_r: joint_172
    property alias rig_middle_tip_r: joint_173
    property alias rig_ring_base_r: joint_174
    property alias rig_ring_middle_r: joint_175
    property alias rig_ring_tip_r: joint_176
    property alias rig_pinky_base_r: joint_177
    property alias rig_pinky_middle_r: joint_178
    property alias rig_pinky_tip_r: joint_179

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
    property real avatarCenter: 1.270651
    property real avatarHeight: 2.842638
    property real avatarWidth: 1.550000

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData414: "maps/textureData414.png"
    property url textureData424: "maps/textureData424.png"
    property url textureData430: "maps/textureData430.png"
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
        source: node.textureData414
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData424
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData430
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
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.739
        specularAmount: 0.058
        rimAmount: 0.050
        colorContrast: 1.075
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.955, 0.990, 0.986)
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
        id: talk_open_morphtarget309
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget310
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget311
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget312
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget313
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_2_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.739
        specularAmount: 0.058
        rimAmount: 0.050
        colorContrast: 1.075
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.955, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget318
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget319
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget320
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget321
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget322
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget323
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget324
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget325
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
        id: blink_morphtarget330
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget331
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget332
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget333
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget334
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget335
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget336
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget337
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
        id: blink_morphtarget346
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget347
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget348
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget349
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget350
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget351
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget352
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget353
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
        id: blink_morphtarget358
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget359
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget360
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget361
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget362
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget363
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget364
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget365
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
    PrincipledMaterial {
        id: part_8_material
        objectName: "part_8"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    OfficialRampMaterial {
        id: part_9_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.739
        specularAmount: 0.058
        rimAmount: 0.050
        colorContrast: 1.075
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.955, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget378
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget379
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget380
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget381
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget382
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget383
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget384
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget385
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
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.739
        specularAmount: 0.058
        rimAmount: 0.050
        colorContrast: 1.075
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.955, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget390
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget391
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget392
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget393
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget394
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget395
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget396
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget397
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
        id: blink_morphtarget402
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget403
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget404
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget405
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget406
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget407
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget408
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget409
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
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.739
        specularAmount: 0.058
        rimAmount: 0.050
        colorContrast: 1.075
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.955, 0.990, 0.986)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.953, 0.945)
        shadowFloor: 0.790
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.022
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.923, 0.983, 0.976)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.739
        specularAmount: 0.058
        rimAmount: 0.050
        colorContrast: 1.075
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.955, 0.990, 0.986)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.739
        specularAmount: 0.058
        rimAmount: 0.050
        colorContrast: 1.075
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.955, 0.990, 0.986)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget294
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.953, 0.945)
        shadowFloor: 0.790
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.022
        colorSaturation: 1.022
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.923, 0.983, 0.976)
        roughnessValue: 0.560
    }
    MorphTarget {
        id: happy_eyes_morphtarget295
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget296
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.050, 1.045)
        shadowFloor: 0.739
        specularAmount: 0.058
        rimAmount: 0.050
        colorContrast: 1.075
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.360, 0.860, 0.800)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.955, 0.990, 0.986)
        roughnessValue: 0.600
    }
    Skin {
        id: skin435
        joints: [
            joint_000,
            joint_001,
            joint_002,
            joint_003,
            joint_004,
            joint_005,
            joint_006,
            chest,
            joint_008,
            neck,
            head,
            joint_011,
            eye_l,
            eye_r,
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
            joint_116,
            joint_117,
            joint_118,
            joint_119,
            joint_120,
            joint_121,
            joint_122,
            joint_123,
            joint_124,
            upper_arm_l,
            joint_126,
            joint_127,
            joint_128,
            joint_129,
            forearm_l,
            joint_131,
            joint_132,
            joint_133,
            joint_134,
            wrist_l,
            pinky_base_l,
            pinky_middle_l,
            pinky_tip_l,
            ring_base_l,
            ring_middle_l,
            ring_tip_l,
            middle_base_l,
            middle_middle_l,
            middle_tip_l,
            index_base_l,
            index_middle_l,
            index_tip_l,
            joint_148,
            joint_149,
            joint_150,
            joint_151,
            joint_152,
            joint_153,
            upper_arm_r,
            joint_155,
            joint_156,
            joint_157,
            joint_158,
            forearm_r,
            joint_160,
            joint_161,
            joint_162,
            joint_163,
            wrist_r,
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
            joint_285
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -0.991634, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.01643, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.43368, 0, 0, 1, 0.0592427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.46357, 0, 0, 1, -0.0152258, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.47909, 0, 0, 1, -0.0190291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -1.60659, 0, 0, 1, -0.0257484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -1.75357, 0, 0, 1, -0.0262373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-08, 0, 1, 0, -2.0052, 0, 0, 1, 0.0354019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.35714e-08, 0, 1, 0, -2.11641, 0, 0, 1, 0.0247531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.51785, 0, 0, 1, -0.0242343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.041118, 0, 1, 0, -2.22325, 0, 0, 1, 0.00854946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0411179, 0, 1, 0, -2.22325, 0, 0, 1, 0.00854946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0131358, 0, 1, 0, -2.12103, 0, 0, 1, -0.0947743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.013136, 0, 1, 0, -2.12103, 0, 0, 1, -0.0947743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.14286e-06, 0, 1, 0, -2.12245, 0, 0, 1, -0.0973137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0230416, 0, 1, 0, -2.24289, 0, 0, 1, -0.115906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0716522, 0, 1, 0, -2.24932, 0, 0, 1, -0.106033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109468, 0, 1, 0, -2.24512, 0, 0, 1, -0.0888257, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0230417, 0, 1, 0, -2.24289, 0, 0, 1, -0.115906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0716522, 0, 1, 0, -2.24932, 0, 0, 1, -0.106033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109469, 0, 1, 0, -2.24512, 0, 0, 1, -0.0888256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202222, 0, 1, 0, -1.41299, 0, 0, 1, -0.0315699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202222, 0, 1, 0, -1.41299, 0, 0, 1, -0.03157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -5.35714e-08, 0, 1, 0, -1.47476, 0, 0, 1, 0.0708926, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0215305, 0, 1, 0, -1.56697, 0, 0, 1, 0.164127, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118667, 0, 1, 0, -1.56697, 0, 0, 1, 0.164126, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.093875, 0, 1, 0, -1.42547, 0, 0, 1, 0.090376, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.093875, 0, 1, 0, -1.3385, 0, 0, 1, 0.097019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0938664, 0, 1, 0, -1.42547, 0, 0, 1, 0.090376, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0938664, 0, 1, 0, -1.3385, 0, 0, 1, 0.0970214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157077, 0, 1, 0, -0.792589, 0, 0, 1, -0.0446818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18338, 0, 1, 0, -0.166227, 0, 0, 1, 0.0367047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157077, 0, 1, 0, -0.792589, 0, 0, 1, -0.0446814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18338, 0, 1, 0, -0.166227, 0, 0, 1, 0.0367047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00103398, 0, 1, 0, -2.42572, 0, 0, 1, -0.077704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00750678, 0, 1, 0, -2.37286, 0, 0, 1, -0.153106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00719277, 0, 1, 0, -2.30742, 0, 0, 1, -0.161317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0662542, 0, 1, 0, -2.37306, 0, 0, 1, -0.130031, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0729461, 0, 1, 0, -2.30589, 0, 0, 1, -0.147129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0432261, 0, 1, 0, -2.34856, 0, 0, 1, -0.156648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0583986, 0, 1, 0, -2.37228, 0, 0, 1, -0.136227, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.065847, 0, 1, 0, -2.30583, 0, 0, 1, -0.144256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143432, 0, 1, 0, -2.36147, 0, 0, 1, 0.16956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199292, 0, 1, 0, -2.30402, 0, 0, 1, 0.215016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216177, 0, 1, 0, -2.16531, 0, 0, 1, 0.230255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222519, 0, 1, 0, -2.01768, 0, 0, 1, 0.244433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.237056, 0, 1, 0, -1.86429, 0, 0, 1, 0.259517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.254103, 0, 1, 0, -1.68193, 0, 0, 1, 0.283933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258692, 0, 1, 0, -1.55853, 0, 0, 1, 0.303275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.253312, 0, 1, 0, -1.47687, 0, 0, 1, 0.347289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.274067, 0, 1, 0, -1.55483, 0, 0, 1, 0.287776, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.278888, 0, 1, 0, -1.47641, 0, 0, 1, 0.251059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.275371, 0, 1, 0, -1.55637, 0, 0, 1, 0.29367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.308122, 0, 1, 0, -1.48079, 0, 0, 1, 0.2976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.253766, 0, 1, 0, -1.55819, 0, 0, 1, 0.290611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214769, 0, 1, 0, -1.47544, 0, 0, 1, 0.290751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.26314, 0, 1, 0, -1.55688, 0, 0, 1, 0.292762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.260539, 0, 1, 0, -1.46277, 0, 0, 1, 0.287719, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.259408, 0, 1, 0, -1.55467, 0, 0, 1, 0.280853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230143, 0, 1, 0, -1.46722, 0, 0, 1, 0.240882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258903, 0, 1, 0, -1.56258, 0, 0, 1, 0.292245, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.274159, 0, 1, 0, -1.47625, 0, 0, 1, 0.32128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149811, 0, 1, 0, -2.39666, 0, 0, 1, 0.180332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240433, 0, 1, 0, -2.41194, 0, 0, 1, 0.2535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170412, 0, 1, 0, -2.37527, 0, 0, 1, 0.149117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123232, 0, 1, 0, -2.38392, 0, 0, 1, 0.210006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149222, 0, 1, 0, -2.4035, 0, 0, 1, 0.140375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120466, 0, 1, 0, -2.39224, 0, 0, 1, 0.19169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135826, 0, 1, 0, -2.23114, 0, 0, 1, -0.0129736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121016, 0, 1, 0, -2.15769, 0, 0, 1, -0.00987268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0982166, 0, 1, 0, -2.09338, 0, 0, 1, -0.0143791, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0928703, 0, 1, 0, -2.05041, 0, 0, 1, -0.0230648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0897316, 0, 1, 0, -2.00054, 0, 0, 1, -0.0296423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135215, 0, 1, 0, -2.39224, 0, 0, 1, -0.0357574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165995, 0, 1, 0, -2.28987, 0, 0, 1, -0.0379324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.166893, 0, 1, 0, -2.23035, 0, 0, 1, -0.0346941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164481, 0, 1, 0, -2.17566, 0, 0, 1, -0.0308616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140013, 0, 1, 0, -2.26379, 0, 0, 1, -0.0837576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127072, 0, 1, 0, -2.1911, 0, 0, 1, -0.0791189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135826, 0, 1, 0, -2.23114, 0, 0, 1, -0.0129737, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.121017, 0, 1, 0, -2.15769, 0, 0, 1, -0.00987265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0982167, 0, 1, 0, -2.09337, 0, 0, 1, -0.014379, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0928707, 0, 1, 0, -2.05041, 0, 0, 1, -0.0230648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0897321, 0, 1, 0, -2.00054, 0, 0, 1, -0.0296422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120466, 0, 1, 0, -2.39224, 0, 0, 1, 0.19169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149222, 0, 1, 0, -2.4035, 0, 0, 1, 0.140375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123232, 0, 1, 0, -2.38392, 0, 0, 1, 0.210006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170412, 0, 1, 0, -2.37527, 0, 0, 1, 0.149117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149811, 0, 1, 0, -2.39666, 0, 0, 1, 0.180332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240433, 0, 1, 0, -2.41194, 0, 0, 1, 0.2535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143432, 0, 1, 0, -2.36147, 0, 0, 1, 0.16956, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199292, 0, 1, 0, -2.30402, 0, 0, 1, 0.215016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216177, 0, 1, 0, -2.16531, 0, 0, 1, 0.230255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222518, 0, 1, 0, -2.01768, 0, 0, 1, 0.244433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.237056, 0, 1, 0, -1.86429, 0, 0, 1, 0.259517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.254102, 0, 1, 0, -1.68193, 0, 0, 1, 0.283933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258691, 0, 1, 0, -1.55853, 0, 0, 1, 0.303274, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253311, 0, 1, 0, -1.47687, 0, 0, 1, 0.347288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.274067, 0, 1, 0, -1.55483, 0, 0, 1, 0.287776, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.278887, 0, 1, 0, -1.47641, 0, 0, 1, 0.251059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.27537, 0, 1, 0, -1.55636, 0, 0, 1, 0.29367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.308121, 0, 1, 0, -1.48079, 0, 0, 1, 0.297599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253765, 0, 1, 0, -1.55819, 0, 0, 1, 0.29061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214768, 0, 1, 0, -1.47544, 0, 0, 1, 0.29075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.263139, 0, 1, 0, -1.55688, 0, 0, 1, 0.292761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.260538, 0, 1, 0, -1.46277, 0, 0, 1, 0.287718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.259407, 0, 1, 0, -1.55467, 0, 0, 1, 0.280853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230142, 0, 1, 0, -1.46722, 0, 0, 1, 0.240882, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258902, 0, 1, 0, -1.56258, 0, 0, 1, 0.292245, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.274158, 0, 1, 0, -1.47625, 0, 0, 1, 0.32128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135215, 0, 1, 0, -2.39224, 0, 0, 1, -0.0357574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165996, 0, 1, 0, -2.28987, 0, 0, 1, -0.0379322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.166893, 0, 1, 0, -2.23035, 0, 0, 1, -0.0346941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164482, 0, 1, 0, -2.17566, 0, 0, 1, -0.0308617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140013, 0, 1, 0, -2.26379, 0, 0, 1, -0.0837578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127072, 0, 1, 0, -2.1911, 0, 0, 1, -0.079119, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176398, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176398, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.30547, 0, 1, 0, -1.81926, 0, 0, 1, 0.0467804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.227475, 0, 1, 0, -1.88185, 0, 0, 1, 0.0472094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.283186, 0, 1, 0, -1.83714, 0, 0, 1, 0.046903, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.338897, 0, 1, 0, -1.79243, 0, 0, 1, 0.0465966, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.416892, 0, 1, 0, -1.72984, 0, 0, 1, 0.0515866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.554409, 0, 1, 0, -1.61956, 0, 0, 1, 0.0486109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.445946, 0, 1, 0, -1.70654, 0, 0, 1, 0.0509579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.506548, 0, 1, 0, -1.65794, 0, 0, 1, 0.0496466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.567149, 0, 1, 0, -1.60934, 0, 0, 1, 0.0483353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.646086, 0, 1, 0, -1.54604, 0, 0, 1, 0.0466272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.695443, 0, 1, 0, -1.49439, 0, 0, 1, 0.0772727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.725372, 0, 1, 0, -1.467, 0, 0, 1, 0.0778821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.74399, 0, 1, 0, -1.45208, 0, 0, 1, 0.0780855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.710152, 0, 1, 0, -1.49784, 0, 0, 1, 0.0579144, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.750195, 0, 1, 0, -1.46321, 0, 0, 1, 0.0592313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.775201, 0, 1, 0, -1.4453, 0, 0, 1, 0.0598823, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.716121, 0, 1, 0, -1.49963, 0, 0, 1, 0.0372758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.758588, 0, 1, 0, -1.46459, 0, 0, 1, 0.038487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.78723, 0, 1, 0, -1.44317, 0, 0, 1, 0.0392877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.711429, 0, 1, 0, -1.49698, 0, 0, 1, 0.0134289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.755076, 0, 1, 0, -1.46247, 0, 0, 1, 0.0174157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.780282, 0, 1, 0, -1.4435, 0, 0, 1, 0.0197428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.650874, 0, 1, 0, -1.53541, 0, 0, 1, 0.0238744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.67666, 0, 1, 0, -1.49803, 0, 0, 1, -0.00606029, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.698462, 0, 1, 0, -1.4703, 0, 0, 1, -0.0293941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01764, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01764, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476992, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138337, 0, 1, 0, -1.95339, 0, 0, 1, 0.0476992, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.30547, 0, 1, 0, -1.81926, 0, 0, 1, 0.0467801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.227475, 0, 1, 0, -1.88185, 0, 0, 1, 0.047209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.283186, 0, 1, 0, -1.83714, 0, 0, 1, 0.0469026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.338897, 0, 1, 0, -1.79243, 0, 0, 1, 0.0465963, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.416893, 0, 1, 0, -1.72984, 0, 0, 1, 0.0515855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.554409, 0, 1, 0, -1.61956, 0, 0, 1, 0.0486096, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.445946, 0, 1, 0, -1.70654, 0, 0, 1, 0.0509568, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.506547, 0, 1, 0, -1.65794, 0, 0, 1, 0.0496453, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.567149, 0, 1, 0, -1.60934, 0, 0, 1, 0.0483338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.646086, 0, 1, 0, -1.54604, 0, 0, 1, 0.0466256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.650874, 0, 1, 0, -1.53541, 0, 0, 1, 0.0238728, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.67666, 0, 1, 0, -1.49803, 0, 0, 1, -0.00606191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.698462, 0, 1, 0, -1.4703, 0, 0, 1, -0.0293958, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.711429, 0, 1, 0, -1.49698, 0, 0, 1, 0.0134272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.755076, 0, 1, 0, -1.46247, 0, 0, 1, 0.0174139, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.780282, 0, 1, 0, -1.4435, 0, 0, 1, 0.0197409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.716122, 0, 1, 0, -1.49963, 0, 0, 1, 0.037274, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.758588, 0, 1, 0, -1.46459, 0, 0, 1, 0.0384852, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.78723, 0, 1, 0, -1.44317, 0, 0, 1, 0.0392858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.710153, 0, 1, 0, -1.49784, 0, 0, 1, 0.0579127, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.750196, 0, 1, 0, -1.46321, 0, 0, 1, 0.0592295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.775202, 0, 1, 0, -1.4453, 0, 0, 1, 0.0598804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695443, 0, 1, 0, -1.49439, 0, 0, 1, 0.077271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.725372, 0, 1, 0, -1.467, 0, 0, 1, 0.0778804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.74399, 0, 1, 0, -1.45208, 0, 0, 1, 0.0780837, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0900738, 0, 1, 0, -1.90932, 0, 0, 1, -0.10262, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0391902, 0, 1, 0, -1.91453, 0, 0, 1, -0.132309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0831398, 0, 1, 0, -1.9256, 0, 0, 1, -0.105714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0905099, 0, 1, 0, -1.86616, 0, 0, 1, -0.167203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18338, 0, 1, 0, 0, 0, 0, 1, 0.0367047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18338, 0, 1, 0, -0.166227, 0, 0, 1, 0.0367047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171522, 0, 1, 0, -0.0509171, 0, 0, 1, -0.160541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18338, 0, 1, 0, 0, 0, 0, 1, 0.0367047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18338, 0, 1, 0, -0.166227, 0, 0, 1, 0.0367047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171522, 0, 1, 0, -0.0509171, 0, 0, 1, -0.160541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171522, 0, 1, 0, -0.0509172, 0, 0, 1, -0.160541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171522, 0, 1, 0, -0.0509172, 0, 0, 1, -0.160541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.81906, 0, 0, 1, 0.0143256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0682621, 0, 1, 0, -1.88252, 0, 0, 1, -0.0500976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0863038, 0, 1, 0, -1.87035, 0, 0, 1, -0.137284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0807046, 0, 1, 0, -1.78027, 0, 0, 1, -0.142491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0710439, 0, 1, 0, -1.76706, 0, 0, 1, -0.0395898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.080999, 0, 1, 0, -1.78026, 0, 0, 1, -0.141779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0682621, 0, 1, 0, -1.88252, 0, 0, 1, -0.0500976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0863036, 0, 1, 0, -1.87035, 0, 0, 1, -0.137284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0807046, 0, 1, 0, -1.78027, 0, 0, 1, -0.142491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0710439, 0, 1, 0, -1.76706, 0, 0, 1, -0.0395898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0809991, 0, 1, 0, -1.78026, 0, 0, 1, -0.141779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-07, 0, 1, 0, -1.75357, 0, 0, 1, -0.0262372, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105066, 0, 1, 0, -2.00649, 0, 0, 1, 0.0521646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105066, 0, 1, 0, -2.00649, 0, 0, 1, 0.0521647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.147669, 0, 1, 0, -2.14831, 0, 0, 1, -0.0327779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152683, 0, 1, 0, -2.07538, 0, 0, 1, -0.0417203, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26653, 0, 1, 0, -1.43308, 0, 0, 1, 0.306762, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230934, 0, 1, 0, -1.31797, 0, 0, 1, 0.239015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.244774, 0, 1, 0, -1.4235, 0, 0, 1, 0.260867, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.313059, 0, 1, 0, -1.30691, 0, 0, 1, 0.354132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261839, 0, 1, 0, -1.41571, 0, 0, 1, 0.29024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.267908, 0, 1, 0, -1.29023, 0, 0, 1, 0.302007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234267, 0, 1, 0, -1.43407, 0, 0, 1, 0.29068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.325261, 0, 1, 0, -1.32374, 0, 0, 1, 0.290353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.291746, 0, 1, 0, -1.443, 0, 0, 1, 0.295634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215326, 0, 1, 0, -1.34224, 0, 0, 1, 0.286467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.276477, 0, 1, 0, -1.43719, 0, 0, 1, 0.269417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265228, 0, 1, 0, -1.33263, 0, 0, 1, 0.355091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256001, 0, 1, 0, -1.43604, 0, 0, 1, 0.325281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268555, 0, 1, 0, -1.32715, 0, 0, 1, 0.222581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19085, 0, 1, 0, -2.23467, 0, 0, 1, 0.207396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0410214, 0, 1, 0, -2.1987, 0, 0, 1, 0.0862229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211553, 0, 1, 0, -2.35335, 0, 0, 1, 0.227487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0163294, 0, 1, 0, -2.36866, 0, 0, 1, 0.0461899, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155619, 0, 1, 0, -2.35672, 0, 0, 1, 0.162902, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127451, 0, 1, 0, -2.36977, 0, 0, 1, 0.184297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117126, 0, 1, 0, -2.33646, 0, 0, 1, 0.16431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118638, 0, 1, 0, -2.31658, 0, 0, 1, 0.154693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132417, 0, 1, 0, -2.12553, 0, 0, 1, -0.00761946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162977, 0, 1, 0, -2.02303, 0, 0, 1, -0.0186589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.147669, 0, 1, 0, -2.14831, 0, 0, 1, -0.0327779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152683, 0, 1, 0, -2.07538, 0, 0, 1, -0.0417202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132416, 0, 1, 0, -2.12553, 0, 0, 1, -0.00761948, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162977, 0, 1, 0, -2.02303, 0, 0, 1, -0.0186587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118638, 0, 1, 0, -2.31658, 0, 0, 1, 0.154693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117126, 0, 1, 0, -2.33646, 0, 0, 1, 0.16431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127452, 0, 1, 0, -2.36977, 0, 0, 1, 0.184297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155619, 0, 1, 0, -2.35672, 0, 0, 1, 0.162902, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211553, 0, 1, 0, -2.35335, 0, 0, 1, 0.227487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0163296, 0, 1, 0, -2.36866, 0, 0, 1, 0.0461903, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.266531, 0, 1, 0, -1.43308, 0, 0, 1, 0.306763, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230934, 0, 1, 0, -1.31797, 0, 0, 1, 0.239015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.244775, 0, 1, 0, -1.4235, 0, 0, 1, 0.260868, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31306, 0, 1, 0, -1.30691, 0, 0, 1, 0.354132, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261839, 0, 1, 0, -1.41571, 0, 0, 1, 0.29024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.267907, 0, 1, 0, -1.29023, 0, 0, 1, 0.302007, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.273265, 0, 1, 0, -1.51682, 0, 0, 1, 0.29054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291747, 0, 1, 0, -1.443, 0, 0, 1, 0.295635, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215326, 0, 1, 0, -1.34224, 0, 0, 1, 0.286467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.276478, 0, 1, 0, -1.4372, 0, 0, 1, 0.269418, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265229, 0, 1, 0, -1.33263, 0, 0, 1, 0.355091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256002, 0, 1, 0, -1.43604, 0, 0, 1, 0.325282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268555, 0, 1, 0, -1.32715, 0, 0, 1, 0.222582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19085, 0, 1, 0, -2.23467, 0, 0, 1, 0.207396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0410216, 0, 1, 0, -2.1987, 0, 0, 1, 0.0862227, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0695712, 0, 1, 0, -2.2726, 0, 0, 1, -0.152804, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0447432, 0, 1, 0, -2.18399, 0, 0, 1, -0.121509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0575118, 0, 1, 0, -2.29141, 0, 0, 1, -0.156648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.080089, 0, 1, 0, -2.27231, 0, 0, 1, -0.155678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0539856, 0, 1, 0, -2.18275, 0, 0, 1, -0.0986858, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00734978, 0, 1, 0, -2.27471, 0, 0, 1, -0.169866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00808248, 0, 1, 0, -2.18747, 0, 0, 1, -0.138051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133543, 0, 1, 0, -2.15475, 0, 0, 1, -0.0814384, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163738, 0, 1, 0, -2.05783, 0, 0, 1, -0.0922623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145245, 0, 1, 0, -2.02941, 0, 0, 1, -0.0488631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0926173, 0, 1, 0, -1.8747, 0, 0, 1, -0.0269374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133542, 0, 1, 0, -2.15475, 0, 0, 1, -0.0814383, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163738, 0, 1, 0, -2.05783, 0, 0, 1, -0.0922621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145244, 0, 1, 0, -2.02941, 0, 0, 1, -0.0488642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0926185, 0, 1, 0, -1.8747, 0, 0, 1, -0.0269366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.166508, 0, 1, 0, -1.39926, 0, 0, 1, -0.0226455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.166508, 0, 1, 0, -1.39926, 0, 0, 1, -0.0226455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157077, 0, 1, 0, -0.792589, 0, 0, 1, -0.0446818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18338, 0, 1, 0, -0.166227, 0, 0, 1, 0.0367047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175475, 0, 1, 0, -0.0425626, 0, 0, 1, -0.0947923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157077, 0, 1, 0, -0.792589, 0, 0, 1, -0.0446814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18338, 0, 1, 0, -0.166227, 0, 0, 1, 0.0367047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175475, 0, 1, 0, -0.0425626, 0, 0, 1, -0.0947923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18871, 0, 1, 0, -0.154745, 0, 0, 1, -0.0689831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169529, 0, 1, 0, -0.156537, 0, 0, 1, -0.0667575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188714, 0, 1, 0, -0.154745, 0, 0, 1, -0.0689831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169536, 0, 1, 0, -0.156537, 0, 0, 1, -0.0667576, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 0.991634, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0247909, 0)
                    Node {
                        id: joint_004
                        objectName: "joint_004"
                        position: Qt.vector3d(0, 0.417257, -0.0592427)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(0, 0.0298899, 0.0744685)
                            Node {
                                id: joint_023
                                objectName: "joint_023"
                                position: Qt.vector3d(0.202222, -0.0505819, 0.0163441)
                                Node {
                                    id: joint_273
                                    objectName: "joint_273"
                                    position: Qt.vector3d(-0.0357143, -0.0137266, -0.00892441)
                                }
                            }
                            Node {
                                id: joint_024
                                objectName: "joint_024"
                                position: Qt.vector3d(-0.202222, -0.0505819, 0.0163441)
                                Node {
                                    id: joint_272
                                    objectName: "joint_272"
                                    position: Qt.vector3d(0.0357143, -0.0137265, -0.00892443)
                                }
                            }
                            Node {
                                id: joint_025
                                objectName: "joint_025"
                                position: Qt.vector3d(5.35714e-08, 0.0111914, -0.0861185)
                                Node {
                                    id: joint_026
                                    objectName: "joint_026"
                                    position: Qt.vector3d(-0.0215306, 0.0922053, -0.0932341)
                                    Node {
                                        id: joint_027
                                        objectName: "joint_027"
                                        position: Qt.vector3d(0.140197, 0, 2.89508e-07)
                                    }
                                }
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(-0.093875, -0.0381005, -0.105602)
                            }
                            Node {
                                id: joint_029
                                objectName: "joint_029"
                                position: Qt.vector3d(-0.093875, -0.125072, -0.112245)
                            }
                            Node {
                                id: joint_030
                                objectName: "joint_030"
                                position: Qt.vector3d(0.0938664, -0.0380992, -0.105602)
                            }
                            Node {
                                id: joint_031
                                objectName: "joint_031"
                                position: Qt.vector3d(0.0938664, -0.12507, -0.112247)
                            }
                            Node {
                                id: joint_032
                                objectName: "joint_032"
                                position: Qt.vector3d(-0.132067, -0.0780349, -0.00150485)
                                Node {
                                    id: joint_033
                                    objectName: "joint_033"
                                    Node {
                                        id: joint_034
                                        objectName: "joint_034"
                                        position: Qt.vector3d(-0.0250104, -0.592948, 0.0309609)
                                        Node {
                                            id: joint_035
                                            objectName: "joint_035"
                                            position: Qt.vector3d(-0.0263022, -0.626362, -0.0813866)
                                            Node {
                                                id: joint_191
                                                objectName: "joint_191"
                                                position: Qt.vector3d(0.0118574, -0.11531, 0.197246)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_274
                                    objectName: "joint_274"
                                    Node {
                                        id: joint_275
                                        objectName: "joint_275"
                                        position: Qt.vector3d(-0.0250104, -0.592948, 0.0309609)
                                        Node {
                                            id: joint_276
                                            objectName: "joint_276"
                                            position: Qt.vector3d(-0.0263022, -0.626362, -0.0813866)
                                            Node {
                                                id: joint_277
                                                objectName: "joint_277"
                                                position: Qt.vector3d(0.0079049, -0.123664, 0.131497)
                                            }
                                            Node {
                                                id: joint_282
                                                objectName: "joint_282"
                                                position: Qt.vector3d(-0.00533039, -0.0114819, 0.105688)
                                            }
                                            Node {
                                                id: joint_283
                                                objectName: "joint_283"
                                                position: Qt.vector3d(0.0138506, -0.00968947, 0.103462)
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_036
                                objectName: "joint_036"
                                position: Qt.vector3d(0.132067, -0.0780349, -0.00150485)
                                Node {
                                    id: joint_037
                                    objectName: "joint_037"
                                    Node {
                                        id: joint_038
                                        objectName: "joint_038"
                                        position: Qt.vector3d(0.0250104, -0.592948, 0.0309604)
                                        Node {
                                            id: joint_039
                                            objectName: "joint_039"
                                            position: Qt.vector3d(0.0263022, -0.626362, -0.0813861)
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(-0.0118574, -0.11531, 0.197246)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_278
                                    objectName: "joint_278"
                                    Node {
                                        id: joint_279
                                        objectName: "joint_279"
                                        position: Qt.vector3d(0.0250104, -0.592948, 0.0309604)
                                        Node {
                                            id: joint_280
                                            objectName: "joint_280"
                                            position: Qt.vector3d(0.0263022, -0.626362, -0.0813861)
                                            Node {
                                                id: joint_281
                                                objectName: "joint_281"
                                                position: Qt.vector3d(-0.0079049, -0.123664, 0.131497)
                                            }
                                            Node {
                                                id: joint_284
                                                objectName: "joint_284"
                                                position: Qt.vector3d(0.00533467, -0.0114819, 0.105688)
                                            }
                                            Node {
                                                id: joint_285
                                                objectName: "joint_285"
                                                position: Qt.vector3d(-0.0138439, -0.00968947, 0.103462)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        Node {
                            id: joint_006
                            objectName: "joint_006"
                            position: Qt.vector3d(1.78571e-08, 0.0454044, 0.0782718)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.127502, 0.0067193)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(0, 0.146978, 0.000488824)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(-7.14286e-08, 0.251631, -0.0616392)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(-1.78571e-08, 0.111211, 0.0106488)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(5.35714e-08, 0.401447, 0.0489875)
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0411181, 0.106838, 0.0162037)
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0411178, 0.106841, 0.0162037)
                                            }
                                            Node {
                                                id: joint_014
                                                objectName: "joint_014"
                                                position: Qt.vector3d(0.0131359, 0.00462696, 0.119527)
                                            }
                                            Node {
                                                id: joint_015
                                                objectName: "joint_015"
                                                position: Qt.vector3d(-0.0131359, 0.00462696, 0.119527)
                                            }
                                            Node {
                                                id: joint_016
                                                objectName: "joint_016"
                                                position: Qt.vector3d(1.19643e-06, 0.00603894, 0.122067)
                                            }
                                            Node {
                                                id: joint_017
                                                objectName: "joint_017"
                                                position: Qt.vector3d(0.0230417, 0.126481, 0.140659)
                                            }
                                            Node {
                                                id: joint_018
                                                objectName: "joint_018"
                                                position: Qt.vector3d(0.0716522, 0.132908, 0.130786)
                                            }
                                            Node {
                                                id: joint_019
                                                objectName: "joint_019"
                                                position: Qt.vector3d(0.109468, 0.128717, 0.113579)
                                            }
                                            Node {
                                                id: joint_020
                                                objectName: "joint_020"
                                                position: Qt.vector3d(-0.0230416, 0.12648, 0.140659)
                                            }
                                            Node {
                                                id: joint_021
                                                objectName: "joint_021"
                                                position: Qt.vector3d(-0.0716522, 0.132908, 0.130786)
                                            }
                                            Node {
                                                id: joint_022
                                                objectName: "joint_022"
                                                position: Qt.vector3d(-0.109468, 0.128717, 0.113579)
                                            }
                                            Node {
                                                id: joint_040
                                                objectName: "joint_040"
                                                position: Qt.vector3d(-0.00103393, 0.309308, 0.102457)
                                                Node {
                                                    id: joint_041
                                                    objectName: "joint_041"
                                                    position: Qt.vector3d(-0.0064728, -0.05286, 0.0754018)
                                                    Node {
                                                        id: joint_042
                                                        objectName: "joint_042"
                                                        position: Qt.vector3d(0.000314017, -0.0654316, 0.0082117)
                                                        Node {
                                                            id: joint_262
                                                            objectName: "joint_262"
                                                            position: Qt.vector3d(-0.000157009, -0.0327159, 0.00854879)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_263
                                                        objectName: "joint_263"
                                                        position: Qt.vector3d(-0.000575697, -0.18539, -0.0150548)
                                                    }
                                                }
                                                Node {
                                                    id: joint_043
                                                    objectName: "joint_043"
                                                    position: Qt.vector3d(-0.0652202, -0.0526543, 0.0523274)
                                                    Node {
                                                        id: joint_044
                                                        objectName: "joint_044"
                                                        position: Qt.vector3d(-0.00669193, -0.067167, 0.0170976)
                                                        Node {
                                                            id: joint_260
                                                            objectName: "joint_260"
                                                            position: Qt.vector3d(-0.00714286, -0.0335835, 0.00854877)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_045
                                                        objectName: "joint_045"
                                                        position: Qt.vector3d(0.023028, -0.0245056, 0.0266166)
                                                        Node {
                                                            id: joint_259
                                                            objectName: "joint_259"
                                                            position: Qt.vector3d(-0.0142857, -0.0571428, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_261
                                                        objectName: "joint_261"
                                                        position: Qt.vector3d(0.0122685, -0.190307, -0.0313456)
                                                    }
                                                }
                                                Node {
                                                    id: joint_046
                                                    objectName: "joint_046"
                                                    position: Qt.vector3d(0.0594326, -0.0534363, 0.0585234)
                                                    Node {
                                                        id: joint_047
                                                        objectName: "joint_047"
                                                        position: Qt.vector3d(0.00744839, -0.0664537, 0.00802835)
                                                        Node {
                                                            id: joint_257
                                                            objectName: "joint_257"
                                                            position: Qt.vector3d(0.0037242, -0.0332266, 0.00854877)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_258
                                                        objectName: "joint_258"
                                                        position: Qt.vector3d(-0.0136554, -0.188287, -0.0147186)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_048
                                                objectName: "joint_048"
                                                position: Qt.vector3d(-0.143432, 0.24506, -0.144806)
                                                Node {
                                                    id: joint_049
                                                    objectName: "joint_049"
                                                    position: Qt.vector3d(-0.0558602, -0.0574461, -0.0454564)
                                                    Node {
                                                        id: joint_050
                                                        objectName: "joint_050"
                                                        position: Qt.vector3d(-0.0168851, -0.13871, -0.0152394)
                                                        Node {
                                                            id: joint_051
                                                            objectName: "joint_051"
                                                            position: Qt.vector3d(-0.00634125, -0.14763, -0.0141776)
                                                            Node {
                                                                id: joint_052
                                                                objectName: "joint_052"
                                                                position: Qt.vector3d(-0.0145377, -0.153392, -0.0150838)
                                                                Node {
                                                                    id: joint_053
                                                                    objectName: "joint_053"
                                                                    position: Qt.vector3d(-0.0170462, -0.182363, -0.024416)
                                                                    Node {
                                                                        id: joint_054
                                                                        objectName: "joint_054"
                                                                        position: Qt.vector3d(-0.0045892, -0.123394, -0.0193417)
                                                                        Node {
                                                                            id: joint_055
                                                                            objectName: "joint_055"
                                                                            position: Qt.vector3d(0.00538014, -0.0816634, -0.0440142)
                                                                            Node {
                                                                                id: joint_253
                                                                                objectName: "joint_253"
                                                                                position: Qt.vector3d(-0.00269006, -0.0408317, 0.0220071)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_254
                                                                            objectName: "joint_254"
                                                                            position: Qt.vector3d(-0.00986358, -0.23138, 0.0806927)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_056
                                                                        objectName: "joint_056"
                                                                        position: Qt.vector3d(-0.0199647, -0.127096, -0.00384339)
                                                                        Node {
                                                                            id: joint_057
                                                                            objectName: "joint_057"
                                                                            position: Qt.vector3d(-0.00482098, -0.0784231, 0.0367172)
                                                                            Node {
                                                                                id: joint_251
                                                                                objectName: "joint_251"
                                                                                position: Qt.vector3d(0.0024105, -0.0392117, -0.0183586)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_252
                                                                            objectName: "joint_252"
                                                                            position: Qt.vector3d(0.00883847, -0.222199, -0.0673148)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_058
                                                                        objectName: "joint_058"
                                                                        position: Qt.vector3d(-0.0212683, -0.125561, -0.00973754)
                                                                        Node {
                                                                            id: joint_059
                                                                            objectName: "joint_059"
                                                                            position: Qt.vector3d(-0.0327515, -0.0755746, -0.00392921)
                                                                            Node {
                                                                                id: joint_249
                                                                                objectName: "joint_249"
                                                                                position: Qt.vector3d(0.0163757, -0.0377872, 0.00196457)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_250
                                                                            objectName: "joint_250"
                                                                            position: Qt.vector3d(0.0600444, -0.214128, 0.00720354)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_060
                                                                        objectName: "joint_060"
                                                                        position: Qt.vector3d(0.000336477, -0.123734, -0.00667768)
                                                                        Node {
                                                                            id: joint_061
                                                                            objectName: "joint_061"
                                                                            position: Qt.vector3d(0.0389973, -0.0827481, -0.000140394)
                                                                        }
                                                                        Node {
                                                                            id: joint_248
                                                                            objectName: "joint_248"
                                                                            position: Qt.vector3d(-0.0194987, -0.0413741, 7.01972e-05)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_062
                                                                        objectName: "joint_062"
                                                                        position: Qt.vector3d(-0.00903712, -0.125048, -0.00882886)
                                                                        Node {
                                                                            id: joint_063
                                                                            objectName: "joint_063"
                                                                            position: Qt.vector3d(0.00260057, -0.0941106, 0.00504296)
                                                                            Node {
                                                                                id: joint_246
                                                                                objectName: "joint_246"
                                                                                position: Qt.vector3d(-0.00130028, -0.0470552, -0.00252148)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_247
                                                                            objectName: "joint_247"
                                                                            position: Qt.vector3d(-0.00476771, -0.266647, -0.00924543)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_064
                                                                        objectName: "joint_064"
                                                                        position: Qt.vector3d(-0.00530514, -0.127258, 0.00307986)
                                                                        Node {
                                                                            id: joint_065
                                                                            objectName: "joint_065"
                                                                            position: Qt.vector3d(0.0292648, -0.0874457, 0.0399706)
                                                                            Node {
                                                                                id: joint_244
                                                                                objectName: "joint_244"
                                                                                position: Qt.vector3d(-0.0146324, -0.0437227, -0.0199853)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_245
                                                                            objectName: "joint_245"
                                                                            position: Qt.vector3d(-0.0536521, -0.247763, -0.0732794)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_066
                                                                        objectName: "joint_066"
                                                                        position: Qt.vector3d(-0.00480051, -0.119342, -0.00831245)
                                                                        Node {
                                                                            id: joint_067
                                                                            objectName: "joint_067"
                                                                            position: Qt.vector3d(-0.0152556, -0.0863333, -0.0290347)
                                                                            Node {
                                                                                id: joint_242
                                                                                objectName: "joint_242"
                                                                                position: Qt.vector3d(0.00762781, -0.0431667, 0.0145174)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_243
                                                                            objectName: "joint_243"
                                                                            position: Qt.vector3d(0.0279686, -0.244611, 0.0532303)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_255
                                                        objectName: "joint_255"
                                                        position: Qt.vector3d(0.00844254, -0.0693549, 0.00761972)
                                                    }
                                                }
                                                Node {
                                                    id: joint_256
                                                    objectName: "joint_256"
                                                    position: Qt.vector3d(0.102411, -0.162763, 0.0833369)
                                                }
                                            }
                                            Node {
                                                id: joint_068
                                                objectName: "joint_068"
                                                position: Qt.vector3d(-0.149811, 0.280255, -0.155579)
                                                Node {
                                                    id: joint_069
                                                    objectName: "joint_069"
                                                    position: Qt.vector3d(-0.0906222, 0.0152765, -0.0731681)
                                                    Node {
                                                        id: joint_240
                                                        objectName: "joint_240"
                                                        position: Qt.vector3d(0.0288807, -0.058588, 0.026013)
                                                    }
                                                }
                                                Node {
                                                    id: joint_241
                                                    objectName: "joint_241"
                                                    position: Qt.vector3d(0.166141, -0.0280064, 0.134142)
                                                }
                                            }
                                            Node {
                                                id: joint_070
                                                objectName: "joint_070"
                                                position: Qt.vector3d(-0.170412, 0.258863, -0.124364)
                                                Node {
                                                    id: joint_239
                                                    objectName: "joint_239"
                                                    position: Qt.vector3d(0.0147932, -0.0185479, -0.0137848)
                                                }
                                            }
                                            Node {
                                                id: joint_071
                                                objectName: "joint_071"
                                                position: Qt.vector3d(-0.123232, 0.267512, -0.185253)
                                                Node {
                                                    id: joint_238
                                                    objectName: "joint_238"
                                                    position: Qt.vector3d(-0.0042196, -0.0141473, 0.0257091)
                                                }
                                            }
                                            Node {
                                                id: joint_072
                                                objectName: "joint_072"
                                                position: Qt.vector3d(-0.149222, 0.287092, -0.115621)
                                                Node {
                                                    id: joint_237
                                                    objectName: "joint_237"
                                                    position: Qt.vector3d(0.0320957, -0.0670368, -0.0239352)
                                                }
                                            }
                                            Node {
                                                id: joint_073
                                                objectName: "joint_073"
                                                position: Qt.vector3d(-0.120466, 0.275831, -0.166936)
                                                Node {
                                                    id: joint_236
                                                    objectName: "joint_236"
                                                    position: Qt.vector3d(0.00182801, -0.075658, 0.0369966)
                                                }
                                            }
                                            Node {
                                                id: joint_074
                                                objectName: "joint_074"
                                                position: Qt.vector3d(-0.135826, 0.114737, 0.0377268)
                                                Node {
                                                    id: joint_075
                                                    objectName: "joint_075"
                                                    position: Qt.vector3d(0.0148097, -0.0734523, -0.00310095)
                                                    Node {
                                                        id: joint_076
                                                        objectName: "joint_076"
                                                        position: Qt.vector3d(0.0227995, -0.0643163, 0.00450641)
                                                        Node {
                                                            id: joint_077
                                                            objectName: "joint_077"
                                                            position: Qt.vector3d(0.00534632, -0.0429679, 0.00868571)
                                                            Node {
                                                                id: joint_078
                                                                objectName: "joint_078"
                                                                position: Qt.vector3d(0.00313875, -0.0498657, 0.00657752)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_234
                                                        objectName: "joint_234"
                                                        position: Qt.vector3d(-0.0113998, -0.0321582, -0.00225321)
                                                    }
                                                }
                                                Node {
                                                    id: joint_235
                                                    objectName: "joint_235"
                                                    position: Qt.vector3d(-0.0271512, -0.208115, 0.00568507)
                                                }
                                            }
                                            Node {
                                                id: joint_079
                                                objectName: "joint_079"
                                                position: Qt.vector3d(-0.135215, 0.275835, 0.0605105)
                                                Node {
                                                    id: joint_080
                                                    objectName: "joint_080"
                                                    position: Qt.vector3d(-0.0307806, -0.102369, 0.00217498)
                                                    Node {
                                                        id: joint_081
                                                        objectName: "joint_081"
                                                        position: Qt.vector3d(-0.00089722, -0.0595243, -0.0032383)
                                                        Node {
                                                            id: joint_082
                                                            objectName: "joint_082"
                                                            position: Qt.vector3d(0.00241123, -0.0546932, -0.00383243)
                                                            Node {
                                                                id: joint_232
                                                                objectName: "joint_232"
                                                                position: Qt.vector3d(0.0168127, -0.0273466, 0.00191621)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_233
                                                            objectName: "joint_233"
                                                            position: Qt.vector3d(0.0142096, -0.154964, 0.00702612)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_083
                                                        objectName: "joint_083"
                                                        position: Qt.vector3d(0.0259826, -0.0260859, 0.0458253)
                                                        Node {
                                                            id: joint_084
                                                            objectName: "joint_084"
                                                            position: Qt.vector3d(0.0129409, -0.0726904, -0.00463877)
                                                            Node {
                                                                id: joint_268
                                                                objectName: "joint_268"
                                                                position: Qt.vector3d(-0.00647044, -0.0363452, 0.00231939)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_269
                                                            objectName: "joint_269"
                                                            position: Qt.vector3d(-0.0237249, -0.205956, 0.00850442)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_270
                                                        objectName: "joint_270"
                                                        position: Qt.vector3d(0.0207512, -0.260466, 0.0109318)
                                                    }
                                                }
                                                Node {
                                                    id: joint_271
                                                    objectName: "joint_271"
                                                    position: Qt.vector3d(0.0425963, -0.517538, -0.00882078)
                                                }
                                            }
                                            Node {
                                                id: joint_085
                                                objectName: "joint_085"
                                                position: Qt.vector3d(0.135826, 0.114737, 0.0377268)
                                                Node {
                                                    id: joint_086
                                                    objectName: "joint_086"
                                                    position: Qt.vector3d(-0.0148097, -0.0734523, -0.00310102)
                                                    Node {
                                                        id: joint_087
                                                        objectName: "joint_087"
                                                        position: Qt.vector3d(-0.0227999, -0.064317, 0.00450638)
                                                        Node {
                                                            id: joint_088
                                                            objectName: "joint_088"
                                                            position: Qt.vector3d(-0.00534598, -0.0429686, 0.00868579)
                                                            Node {
                                                                id: joint_089
                                                                objectName: "joint_089"
                                                                position: Qt.vector3d(-0.00313861, -0.0498655, 0.00657739)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_230
                                                        objectName: "joint_230"
                                                        position: Qt.vector3d(0.0113999, -0.0321584, -0.00225319)
                                                    }
                                                }
                                                Node {
                                                    id: joint_231
                                                    objectName: "joint_231"
                                                    position: Qt.vector3d(0.0271512, -0.208115, 0.0056852)
                                                }
                                            }
                                            Node {
                                                id: joint_090
                                                objectName: "joint_090"
                                                position: Qt.vector3d(0.120466, 0.275831, -0.166936)
                                                Node {
                                                    id: joint_229
                                                    objectName: "joint_229"
                                                    position: Qt.vector3d(-0.00182805, -0.075658, 0.0369966)
                                                }
                                            }
                                            Node {
                                                id: joint_091
                                                objectName: "joint_091"
                                                position: Qt.vector3d(0.149222, 0.287092, -0.115621)
                                                Node {
                                                    id: joint_228
                                                    objectName: "joint_228"
                                                    position: Qt.vector3d(-0.0320957, -0.0670351, -0.0239352)
                                                }
                                            }
                                            Node {
                                                id: joint_092
                                                objectName: "joint_092"
                                                position: Qt.vector3d(0.123232, 0.267512, -0.185253)
                                                Node {
                                                    id: joint_227
                                                    objectName: "joint_227"
                                                    position: Qt.vector3d(0.00421952, -0.0141473, 0.0257091)
                                                }
                                            }
                                            Node {
                                                id: joint_093
                                                objectName: "joint_093"
                                                position: Qt.vector3d(0.170412, 0.258863, -0.124364)
                                                Node {
                                                    id: joint_226
                                                    objectName: "joint_226"
                                                    position: Qt.vector3d(-0.0147933, -0.0185479, -0.0137847)
                                                }
                                            }
                                            Node {
                                                id: joint_094
                                                objectName: "joint_094"
                                                position: Qt.vector3d(0.149811, 0.280256, -0.155579)
                                                Node {
                                                    id: joint_095
                                                    objectName: "joint_095"
                                                    position: Qt.vector3d(0.0906221, 0.0152762, -0.0731683)
                                                    Node {
                                                        id: joint_224
                                                        objectName: "joint_224"
                                                        position: Qt.vector3d(-0.0288806, -0.0585886, 0.0260131)
                                                    }
                                                }
                                                Node {
                                                    id: joint_225
                                                    objectName: "joint_225"
                                                    position: Qt.vector3d(-0.166141, -0.0280064, 0.134142)
                                                }
                                            }
                                            Node {
                                                id: joint_096
                                                objectName: "joint_096"
                                                position: Qt.vector3d(0.143432, 0.24506, -0.144806)
                                                Node {
                                                    id: joint_097
                                                    objectName: "joint_097"
                                                    position: Qt.vector3d(0.0558603, -0.0574461, -0.0454563)
                                                    Node {
                                                        id: joint_098
                                                        objectName: "joint_098"
                                                        position: Qt.vector3d(0.0168843, -0.138709, -0.0152394)
                                                        Node {
                                                            id: joint_099
                                                            objectName: "joint_099"
                                                            position: Qt.vector3d(0.00634153, -0.147631, -0.0141776)
                                                            Node {
                                                                id: joint_100
                                                                objectName: "joint_100"
                                                                position: Qt.vector3d(0.0145378, -0.153391, -0.0150837)
                                                                Node {
                                                                    id: joint_101
                                                                    objectName: "joint_101"
                                                                    position: Qt.vector3d(0.0170458, -0.182364, -0.024416)
                                                                    Node {
                                                                        id: joint_102
                                                                        objectName: "joint_102"
                                                                        position: Qt.vector3d(0.00458922, -0.123394, -0.0193416)
                                                                        Node {
                                                                            id: joint_103
                                                                            objectName: "joint_103"
                                                                            position: Qt.vector3d(-0.00538046, -0.0816637, -0.0440142)
                                                                            Node {
                                                                                id: joint_220
                                                                                objectName: "joint_220"
                                                                                position: Qt.vector3d(0.00269023, -0.0408318, 0.0220071)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_221
                                                                            objectName: "joint_221"
                                                                            position: Qt.vector3d(0.00986418, -0.23138, 0.0806927)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_104
                                                                        objectName: "joint_104"
                                                                        position: Qt.vector3d(0.0199648, -0.127097, -0.00384326)
                                                                        Node {
                                                                            id: joint_105
                                                                            objectName: "joint_105"
                                                                            position: Qt.vector3d(0.00482082, -0.0784231, 0.0367172)
                                                                            Node {
                                                                                id: joint_218
                                                                                objectName: "joint_218"
                                                                                position: Qt.vector3d(-0.00241041, -0.0392115, -0.0183586)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_219
                                                                            objectName: "joint_219"
                                                                            position: Qt.vector3d(-0.00883818, -0.222199, -0.0673148)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_106
                                                                        objectName: "joint_106"
                                                                        position: Qt.vector3d(0.0212682, -0.125561, -0.00973751)
                                                                        Node {
                                                                            id: joint_107
                                                                            objectName: "joint_107"
                                                                            position: Qt.vector3d(0.0327515, -0.0755747, -0.0039289)
                                                                            Node {
                                                                                id: joint_216
                                                                                objectName: "joint_216"
                                                                                position: Qt.vector3d(-0.0163757, -0.0377874, 0.00196447)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_217
                                                                            objectName: "joint_217"
                                                                            position: Qt.vector3d(-0.0600444, -0.214128, 0.007203)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_108
                                                                        objectName: "joint_108"
                                                                        position: Qt.vector3d(-0.000336358, -0.123734, -0.00667758)
                                                                        Node {
                                                                            id: joint_109
                                                                            objectName: "joint_109"
                                                                            position: Qt.vector3d(-0.0389975, -0.082748, -0.000140258)
                                                                            Node {
                                                                                id: joint_214
                                                                                objectName: "joint_214"
                                                                                position: Qt.vector3d(0.0194988, -0.0413739, 7.01291e-05)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_215
                                                                            objectName: "joint_215"
                                                                            position: Qt.vector3d(0.0714955, -0.234453, 0.000257151)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_110
                                                                        objectName: "joint_110"
                                                                        position: Qt.vector3d(0.00903741, -0.125049, -0.00882876)
                                                                        Node {
                                                                            id: joint_111
                                                                            objectName: "joint_111"
                                                                            position: Qt.vector3d(-0.00260089, -0.0941106, 0.005043)
                                                                            Node {
                                                                                id: joint_212
                                                                                objectName: "joint_212"
                                                                                position: Qt.vector3d(0.00130045, -0.0470552, -0.00252151)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_213
                                                                            objectName: "joint_213"
                                                                            position: Qt.vector3d(0.0047683, -0.266647, -0.0092455)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_112
                                                                        objectName: "joint_112"
                                                                        position: Qt.vector3d(0.00530507, -0.127258, 0.00307989)
                                                                        Node {
                                                                            id: joint_113
                                                                            objectName: "joint_113"
                                                                            position: Qt.vector3d(-0.0292649, -0.0874454, 0.0399707)
                                                                            Node {
                                                                                id: joint_210
                                                                                objectName: "joint_210"
                                                                                position: Qt.vector3d(0.0146324, -0.0437227, -0.0199854)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_211
                                                                            objectName: "joint_211"
                                                                            position: Qt.vector3d(0.0536523, -0.247762, -0.0732797)
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_114
                                                                        objectName: "joint_114"
                                                                        position: Qt.vector3d(0.00480058, -0.119342, -0.00831238)
                                                                        Node {
                                                                            id: joint_115
                                                                            objectName: "joint_115"
                                                                            position: Qt.vector3d(0.0152554, -0.0863337, -0.0290348)
                                                                            Node {
                                                                                id: joint_208
                                                                                objectName: "joint_208"
                                                                                position: Qt.vector3d(-0.00762769, -0.043167, 0.0145174)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_209
                                                                            objectName: "joint_209"
                                                                            position: Qt.vector3d(-0.0279682, -0.244612, 0.0532304)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_222
                                                        objectName: "joint_222"
                                                        position: Qt.vector3d(-0.00844216, -0.0693547, 0.00761967)
                                                    }
                                                }
                                                Node {
                                                    id: joint_223
                                                    objectName: "joint_223"
                                                    position: Qt.vector3d(-0.102411, -0.162763, 0.0833367)
                                                }
                                            }
                                            Node {
                                                id: joint_116
                                                objectName: "joint_116"
                                                position: Qt.vector3d(0.135215, 0.275835, 0.0605105)
                                                Node {
                                                    id: joint_117
                                                    objectName: "joint_117"
                                                    position: Qt.vector3d(0.0307809, -0.102369, 0.00217478)
                                                    Node {
                                                        id: joint_118
                                                        objectName: "joint_118"
                                                        position: Qt.vector3d(0.000897135, -0.0595243, -0.00323801)
                                                        Node {
                                                            id: joint_119
                                                            objectName: "joint_119"
                                                            position: Qt.vector3d(-0.00241123, -0.0546931, -0.00383245)
                                                            Node {
                                                                id: joint_206
                                                                objectName: "joint_206"
                                                                position: Qt.vector3d(-0.0168127, -0.0273465, 0.00191622)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_207
                                                            objectName: "joint_207"
                                                            position: Qt.vector3d(-0.0142096, -0.154964, 0.00702615)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_120
                                                        objectName: "joint_120"
                                                        position: Qt.vector3d(-0.0259826, -0.0260859, 0.0458257)
                                                        Node {
                                                            id: joint_121
                                                            objectName: "joint_121"
                                                            position: Qt.vector3d(-0.0129408, -0.0726904, -0.00463881)
                                                            Node {
                                                                id: joint_264
                                                                objectName: "joint_264"
                                                                position: Qt.vector3d(0.00647042, -0.0363452, 0.0023194)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_265
                                                            objectName: "joint_265"
                                                            position: Qt.vector3d(0.0237249, -0.205956, 0.00850448)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_266
                                                        objectName: "joint_266"
                                                        position: Qt.vector3d(-0.0207511, -0.260467, 0.0109309)
                                                    }
                                                }
                                                Node {
                                                    id: joint_267
                                                    objectName: "joint_267"
                                                    position: Qt.vector3d(-0.0425975, -0.517538, -0.00881997)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_122
                                        objectName: "joint_122"
                                        position: Qt.vector3d(0.0176397, 0.22487, -0.0716698)
                                        Node {
                                            id: joint_123
                                            objectName: "joint_123"
                                            Node {
                                                id: joint_124
                                                objectName: "joint_124"
                                                position: Qt.vector3d(0.120697, -0.0250442, -0.00226702)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_126
                                                        objectName: "joint_126"
                                                        position: Qt.vector3d(0.167133, -0.134133, 0.000919189)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.111422, -0.0894217, -0.00480617)
                                                            Node {
                                                                id: joint_131
                                                                objectName: "joint_131"
                                                                position: Qt.vector3d(0.137516, -0.110278, 0.00297564)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.0916775, -0.073519, 0.00198376)
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.049357, -0.0516496, -0.0306455)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0299285, -0.027389, -0.000609398)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0186184, -0.0149255, -0.000203439)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0640663, -0.0482043, -0.0112873)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0400431, -0.0346278, -0.00131687)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0250058, -0.0179044, -0.000650964)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.0700353, -0.0464063, 0.00935141)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0424662, -0.0350483, -0.00121125)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0286423, -0.0214198, -0.000800716)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.0653428, -0.0490619, 0.0331983)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0436468, -0.0345124, -0.0039868)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0252066, -0.0189629, -0.00232713)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_148
                                                                        objectName: "joint_148"
                                                                        position: Qt.vector3d(0.00478765, -0.0106273, 0.0227528)
                                                                        Node {
                                                                            id: joint_149
                                                                            objectName: "joint_149"
                                                                            position: Qt.vector3d(0.0257865, -0.0373775, 0.0299347)
                                                                            Node {
                                                                                id: joint_150
                                                                                objectName: "joint_150"
                                                                                position: Qt.vector3d(0.0218023, -0.0277318, 0.0233339)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_132
                                                                objectName: "joint_132"
                                                                position: Qt.vector3d(0.0290536, -0.0232989, 0.000628676)
                                                            }
                                                            Node {
                                                                id: joint_133
                                                                objectName: "joint_133"
                                                                position: Qt.vector3d(0.0896551, -0.0718972, 0.00194)
                                                            }
                                                            Node {
                                                                id: joint_134
                                                                objectName: "joint_134"
                                                                position: Qt.vector3d(0.150257, -0.120495, 0.00325132)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_127
                                                        objectName: "joint_127"
                                                        position: Qt.vector3d(0.0891378, -0.0715374, 0.000490235)
                                                    }
                                                    Node {
                                                        id: joint_128
                                                        objectName: "joint_128"
                                                        position: Qt.vector3d(0.144849, -0.116248, 0.000796629)
                                                    }
                                                    Node {
                                                        id: joint_129
                                                        objectName: "joint_129"
                                                        position: Qt.vector3d(0.20056, -0.160959, 0.00110303)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_204
                                                objectName: "joint_204"
                                                position: Qt.vector3d(0.0874259, 0.0280585, -0.00673207)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_151
                                        objectName: "joint_151"
                                        position: Qt.vector3d(-0.01764, 0.22487, -0.0716698)
                                        Node {
                                            id: joint_152
                                            objectName: "joint_152"
                                            Node {
                                                id: joint_153
                                                objectName: "joint_153"
                                                position: Qt.vector3d(-0.120697, -0.0250442, -0.00226665)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_155
                                                        objectName: "joint_155"
                                                        position: Qt.vector3d(-0.167133, -0.134133, 0.000919087)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.111422, -0.0894222, -0.00480542)
                                                            Node {
                                                                id: joint_160
                                                                objectName: "joint_160"
                                                                position: Qt.vector3d(-0.137516, -0.110278, 0.00297593)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.0916774, -0.0735185, 0.00198395)
                                                                    Node {
                                                                        id: joint_165
                                                                        objectName: "joint_165"
                                                                        position: Qt.vector3d(-0.00478758, -0.0106275, 0.0227528)
                                                                        Node {
                                                                            id: joint_166
                                                                            objectName: "joint_166"
                                                                            position: Qt.vector3d(-0.0257865, -0.0373776, 0.0299347)
                                                                            Node {
                                                                                id: joint_167
                                                                                objectName: "joint_167"
                                                                                position: Qt.vector3d(-0.0218022, -0.0277316, 0.0233339)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_168
                                                                        objectName: "joint_168"
                                                                        position: Qt.vector3d(-0.0653427, -0.0490622, 0.0331984)
                                                                        Node {
                                                                            id: joint_169
                                                                            objectName: "joint_169"
                                                                            position: Qt.vector3d(-0.0436468, -0.0345122, -0.00398671)
                                                                            Node {
                                                                                id: joint_170
                                                                                objectName: "joint_170"
                                                                                position: Qt.vector3d(-0.0252066, -0.0189629, -0.00232705)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_171
                                                                        objectName: "joint_171"
                                                                        position: Qt.vector3d(-0.0700353, -0.0464065, 0.00935156)
                                                                        Node {
                                                                            id: joint_172
                                                                            objectName: "joint_172"
                                                                            position: Qt.vector3d(-0.0424662, -0.0350482, -0.00121114)
                                                                            Node {
                                                                                id: joint_173
                                                                                objectName: "joint_173"
                                                                                position: Qt.vector3d(-0.0286425, -0.0214198, -0.000800644)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_174
                                                                        objectName: "joint_174"
                                                                        position: Qt.vector3d(-0.0640663, -0.0482044, -0.0112871)
                                                                        Node {
                                                                            id: joint_175
                                                                            objectName: "joint_175"
                                                                            position: Qt.vector3d(-0.0400433, -0.0346278, -0.00131676)
                                                                            Node {
                                                                                id: joint_176
                                                                                objectName: "joint_176"
                                                                                position: Qt.vector3d(-0.0250058, -0.0179044, -0.000650904)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_177
                                                                        objectName: "joint_177"
                                                                        position: Qt.vector3d(-0.0493571, -0.0516498, -0.0306454)
                                                                        Node {
                                                                            id: joint_178
                                                                            objectName: "joint_178"
                                                                            position: Qt.vector3d(-0.0299284, -0.0273891, -0.000609381)
                                                                            Node {
                                                                                id: joint_179
                                                                                objectName: "joint_179"
                                                                                position: Qt.vector3d(-0.0186186, -0.0149254, -0.000203346)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_161
                                                                objectName: "joint_161"
                                                                position: Qt.vector3d(-0.029053, -0.0232983, 0.000628723)
                                                            }
                                                            Node {
                                                                id: joint_162
                                                                objectName: "joint_162"
                                                                position: Qt.vector3d(-0.0896547, -0.0718963, 0.00194018)
                                                            }
                                                            Node {
                                                                id: joint_163
                                                                objectName: "joint_163"
                                                                position: Qt.vector3d(-0.150256, -0.120494, 0.00325164)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_156
                                                        objectName: "joint_156"
                                                        position: Qt.vector3d(-0.0891379, -0.0715378, 0.00049018)
                                                    }
                                                    Node {
                                                        id: joint_157
                                                        objectName: "joint_157"
                                                        position: Qt.vector3d(-0.144849, -0.116249, 0.000796539)
                                                    }
                                                    Node {
                                                        id: joint_158
                                                        objectName: "joint_158"
                                                        position: Qt.vector3d(-0.20056, -0.16096, 0.0011029)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_205
                                                objectName: "joint_205"
                                                position: Qt.vector3d(-0.0874255, 0.0280583, -0.00673215)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_180
                                        objectName: "joint_180"
                                        position: Qt.vector3d(0.0900738, 0.155754, 0.0763831)
                                    }
                                    Node {
                                        id: joint_181
                                        objectName: "joint_181"
                                        position: Qt.vector3d(-0.0391902, 0.160969, 0.106072)
                                        Node {
                                            id: joint_182
                                            objectName: "joint_182"
                                            position: Qt.vector3d(-0.0439496, 0.0110686, -0.0265947)
                                            Node {
                                                id: joint_183
                                                objectName: "joint_183"
                                                position: Qt.vector3d(-0.00737011, -0.0594392, 0.0614889)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_192
                                        objectName: "joint_192"
                                        position: Qt.vector3d(-3.57143e-08, 0.0654962, -0.0405629)
                                        Node {
                                            id: joint_193
                                            objectName: "joint_193"
                                            position: Qt.vector3d(0.0682621, 0.0634559, 0.0644232)
                                        }
                                        Node {
                                            id: joint_196
                                            objectName: "joint_196"
                                            position: Qt.vector3d(0.0710439, -0.0520013, 0.0539154)
                                            Node {
                                                id: joint_197
                                                objectName: "joint_197"
                                                position: Qt.vector3d(0.00995517, 0.0131997, 0.102189)
                                            }
                                        }
                                        Node {
                                            id: joint_198
                                            objectName: "joint_198"
                                            position: Qt.vector3d(-0.0682621, 0.0634559, 0.0644232)
                                        }
                                        Node {
                                            id: joint_201
                                            objectName: "joint_201"
                                            position: Qt.vector3d(-0.0710439, -0.0520013, 0.0539154)
                                            Node {
                                                id: joint_202
                                                objectName: "joint_202"
                                                position: Qt.vector3d(-0.00995518, 0.0131997, 0.102189)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_194
                                        objectName: "joint_194"
                                        position: Qt.vector3d(0.0863037, 0.116786, 0.111046)
                                        Node {
                                            id: joint_195
                                            objectName: "joint_195"
                                            position: Qt.vector3d(-0.00559919, -0.0900822, 0.00520693)
                                        }
                                    }
                                    Node {
                                        id: joint_199
                                        objectName: "joint_199"
                                        position: Qt.vector3d(-0.0863037, 0.116784, 0.111046)
                                        Node {
                                            id: joint_200
                                            objectName: "joint_200"
                                            position: Qt.vector3d(0.00559904, -0.0900807, 0.00520693)
                                        }
                                    }
                                }
                                Node {
                                    id: joint_203
                                    objectName: "joint_203"
                                    position: Qt.vector3d(1.42857e-07, 0.146978, 0.000488781)
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: joint_184
                objectName: "joint_184"
                position: Qt.vector3d(-0.18338, 0, -0.0367047)
                Node {
                    id: joint_185
                    objectName: "joint_185"
                    position: Qt.vector3d(0, 0.166227, 0)
                    Node {
                        id: joint_186
                        objectName: "joint_186"
                        position: Qt.vector3d(0.0118573, -0.11531, 0.197246)
                    }
                }
            }
            Node {
                id: joint_187
                objectName: "joint_187"
                position: Qt.vector3d(0.18338, 0, -0.0367047)
                Node {
                    id: joint_188
                    objectName: "joint_188"
                    position: Qt.vector3d(0, 0.166227, 0)
                    Node {
                        id: joint_189
                        objectName: "joint_189"
                        position: Qt.vector3d(-0.0118573, -0.11531, 0.197246)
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
            skin: skin435
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget294,
                happy_eyes_morphtarget295,
                focus_eyes_morphtarget296,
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
            skin: skin435
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget309,
                laugh_morphtarget310,
                smile_morphtarget311,
                talk_wide_morphtarget312,
                talk_round_morphtarget313
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin435
            materials: [
                part_2_material
            ]
            morphTargets: [
                blink_morphtarget318,
                happy_eyes_morphtarget319,
                focus_eyes_morphtarget320,
                talk_open_morphtarget321,
                laugh_morphtarget322,
                smile_morphtarget323,
                talk_wide_morphtarget324,
                talk_round_morphtarget325
            ]
        }
        Model {
            id: cutout_3
            objectName: "cutout_3"
            source: "meshes/cutout_3_mesh.mesh"
            skin: skin435
            materials: [
                cutout_3_material
            ]
            morphTargets: [
                blink_morphtarget330,
                happy_eyes_morphtarget331,
                focus_eyes_morphtarget332,
                talk_open_morphtarget333,
                laugh_morphtarget334,
                smile_morphtarget335,
                talk_wide_morphtarget336,
                talk_round_morphtarget337
            ]
        }
        Model {
            id: cutout_4
            objectName: "cutout_4"
            source: "meshes/cutout_4_mesh.mesh"
            skin: skin435
            materials: [
                cutout_4_material
            ]
        }
        Model {
            id: cutout_5
            objectName: "cutout_5"
            source: "meshes/cutout_5_mesh.mesh"
            skin: skin435
            materials: [
                cutout_5_material
            ]
            morphTargets: [
                blink_morphtarget346,
                happy_eyes_morphtarget347,
                focus_eyes_morphtarget348,
                talk_open_morphtarget349,
                laugh_morphtarget350,
                smile_morphtarget351,
                talk_wide_morphtarget352,
                talk_round_morphtarget353
            ]
        }
        Model {
            id: cutout_6
            objectName: "cutout_6"
            source: "meshes/cutout_6_mesh.mesh"
            skin: skin435
            materials: [
                cutout_6_material
            ]
            morphTargets: [
                blink_morphtarget358,
                happy_eyes_morphtarget359,
                focus_eyes_morphtarget360,
                talk_open_morphtarget361,
                laugh_morphtarget362,
                smile_morphtarget363,
                talk_wide_morphtarget364,
                talk_round_morphtarget365
            ]
        }
        Model {
            id: blend_7
            objectName: "blend_7"
            source: "meshes/blend_7_mesh.mesh"
            skin: skin435
            materials: [
                blend_7_material
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin435
            materials: [
                part_8_material
            ]
        }
        Model {
            id: part_9
            objectName: "part_9"
            source: "meshes/part_9_mesh.mesh"
            skin: skin435
            materials: [
                part_9_material
            ]
            morphTargets: [
                blink_morphtarget378,
                happy_eyes_morphtarget379,
                focus_eyes_morphtarget380,
                talk_open_morphtarget381,
                laugh_morphtarget382,
                smile_morphtarget383,
                talk_wide_morphtarget384,
                talk_round_morphtarget385
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin435
            materials: [
                part_10_material
            ]
            morphTargets: [
                blink_morphtarget390,
                happy_eyes_morphtarget391,
                focus_eyes_morphtarget392,
                talk_open_morphtarget393,
                laugh_morphtarget394,
                smile_morphtarget395,
                talk_wide_morphtarget396,
                talk_round_morphtarget397
            ]
        }
        Model {
            id: blend_11
            objectName: "blend_11"
            source: "meshes/blend_11_mesh.mesh"
            skin: skin435
            materials: [
                blend_11_material
            ]
            morphTargets: [
                blink_morphtarget402,
                happy_eyes_morphtarget403,
                focus_eyes_morphtarget404,
                talk_open_morphtarget405,
                laugh_morphtarget406,
                smile_morphtarget407,
                talk_wide_morphtarget408,
                talk_round_morphtarget409
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin435
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin435
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin435
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin435
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin435
            materials: [
                part_16_material
            ]
        }
    }

    // Animations:
}
