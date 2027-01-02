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

    readonly property var rigHairChains: [[joint_182, joint_192]]
    property alias rig_chest: chest
    property alias rig_neck: neck
    property alias rig_head: head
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
    property real morph_talk_open: 0
    property real morph_laugh: 0
    property real morph_smile: 0
    property real morph_talk_wide: 0
    property real morph_talk_round: 0
    property real avatarCenter: 1.510133
    property real avatarHeight: 3.462049
    property real avatarWidth: 1.921573

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData356: "maps/textureData356.png"
    property url textureData378: "maps/textureData378.png"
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
        source: node.textureData356
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData378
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
        grade: Qt.vector3d(1.030, 1.040, 1.055)
        shadowFloor: 0.714
        specularAmount: 0.069
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.963, 0.978, 0.996)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: talk_open_morphtarget
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget321
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget322
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget323
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget324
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
        id: morphTarget
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget330
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget331
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget332
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget333
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.030, 1.040, 1.055)
        shadowFloor: 0.714
        specularAmount: 0.069
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.963, 0.978, 0.996)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: morphTarget338
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget339
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget340
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget341
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: morphTarget342
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_4_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.030, 1.040, 1.055)
        shadowFloor: 0.714
        specularAmount: 0.069
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.963, 0.978, 0.996)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: talk_open_morphtarget347
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget348
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget349
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget350
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget351
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_5_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.090, 1.095, 1.100)
        shadowFloor: 0.778
        specularAmount: 0.107
        rimAmount: 0.066
        colorContrast: 1.112
        colorSaturation: 1.090
        brightnessLift: 0.002
        emissiveFloor: 0.059
        rimPower: 2.550
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.905, 0.942, 0.989)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.982, 0.947, 0.932)
        shadowFloor: 0.770
        specularAmount: 0.020
        rimAmount: 0.023
        colorContrast: 1.030
        colorSaturation: 1.022
        brightnessLift: 0.006
        emissiveFloor: 0.065
        rimPower: 2.350
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.936, 0.962, 0.993)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_7_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.030, 1.040, 1.055)
        shadowFloor: 0.714
        specularAmount: 0.069
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.963, 0.978, 0.996)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_8_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.030, 1.040, 1.055)
        shadowFloor: 0.714
        specularAmount: 0.069
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.963, 0.978, 0.996)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_9_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.030, 1.040, 1.055)
        shadowFloor: 0.714
        specularAmount: 0.069
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.963, 0.978, 0.996)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_10_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.982, 0.947, 0.932)
        shadowFloor: 0.770
        specularAmount: 0.020
        rimAmount: 0.023
        colorContrast: 1.030
        colorSaturation: 1.022
        brightnessLift: 0.006
        emissiveFloor: 0.065
        rimPower: 2.350
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.936, 0.962, 0.993)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.030, 1.040, 1.055)
        shadowFloor: 0.714
        specularAmount: 0.069
        rimAmount: 0.042
        colorContrast: 1.100
        colorSaturation: 1.070
        brightnessLift: 0.003
        emissiveFloor: 0.056
        rimPower: 2.750
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.963, 0.978, 0.996)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: talk_open_morphtarget311
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.982, 0.947, 0.932)
        shadowFloor: 0.770
        specularAmount: 0.020
        rimAmount: 0.023
        colorContrast: 1.030
        colorSaturation: 1.022
        brightnessLift: 0.006
        emissiveFloor: 0.065
        rimPower: 2.350
        rimColor: Qt.vector3d(0.470, 0.680, 0.940)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.936, 0.962, 0.993)
        roughnessValue: 0.560
    }
    Skin {
        id: skin383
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
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_015,
            joint_016,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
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
            clavicle_l,
            joint_059,
            upper_arm_l,
            joint_061,
            joint_062,
            joint_063,
            joint_064,
            forearm_l,
            joint_066,
            joint_067,
            joint_068,
            joint_069,
            wrist_l,
            joint_071,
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
            joint_087,
            joint_088,
            elbow_helper_l,
            shoulder_helper_l,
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
            clavicle_r,
            joint_119,
            upper_arm_r,
            joint_121,
            joint_122,
            joint_123,
            joint_124,
            forearm_r,
            joint_126,
            joint_127,
            joint_128,
            joint_129,
            wrist_r,
            joint_131,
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
            shoulder_helper_r,
            joint_148,
            elbow_helper_r,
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
            thigh_r,
            knee_r,
            ankle_r,
            joint_283,
            thigh_l,
            knee_l,
            ankle_l,
            joint_287,
            joint_288,
            joint_289,
            knee_helper_l,
            joint_291,
            joint_292,
            joint_293,
            knee_helper_r,
            joint_295,
            joint_296,
            joint_297,
            joint_298,
            joint_299,
            joint_300,
            joint_301,
            joint_302
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.53601, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.567, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.7921, 0, 0, 1, 0.0740534, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.81644, 0, 0, 1, 0.0200673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.82445, 0, 0, 1, 0.0178989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.99408, 0, 0, 1, -0.0214606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -2.16771, 0, 0, 1, -0.0359724, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -2.54605, 0, 0, 1, 0.0840174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.07143e-07, 0, 1, 0, -2.66793, 0, 0, 1, 0.0736753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.71569, 0, 0, 1, 0.0200675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.71569, 0, 0, 1, 0.0200675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192174, 0, 1, 0, -0.97511, 0, 0, 1, -0.013876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226353, 0, 1, 0, -0.185436, 0, 0, 1, 0.0565123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232392, 0, 1, 0, -0.0317137, 0, 0, 1, -0.164913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.71569, 0, 0, 1, 0.0200675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.71569, 0, 0, 1, 0.0200675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192174, 0, 1, 0, -0.97511, 0, 0, 1, -0.0138765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226353, 0, 1, 0, -0.185436, 0, 0, 1, 0.0565123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232392, 0, 1, 0, -0.0317137, 0, 0, 1, -0.164913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159633, 0, 1, 0, -1.77437, 0, 0, 1, 0.174106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167885, 0, 1, 0, -1.64167, 0, 0, 1, 0.185914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159628, 0, 1, 0, -1.77437, 0, 0, 1, 0.174106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167887, 0, 1, 0, -1.64166, 0, 0, 1, 0.185914, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.7607, 0, 0, 1, -0.127125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.74612, 0, 0, 1, -0.127055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.21429e-07, 0, 1, 0, -1.7971, 0, 0, 1, 0.223526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108747, 0, 1, 0, -1.93242, 0, 0, 1, -0.105699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129375, 0, 1, 0, -1.93735, 0, 0, 1, -0.153157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143459, 0, 1, 0, -1.89353, 0, 0, 1, 0.173123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160169, 0, 1, 0, -1.92458, 0, 0, 1, 0.211748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14346, 0, 1, 0, -1.89353, 0, 0, 1, 0.173123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16017, 0, 1, 0, -1.92458, 0, 0, 1, 0.211748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108747, 0, 1, 0, -1.93242, 0, 0, 1, -0.105699, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12938, 0, 1, 0, -1.93735, 0, 0, 1, -0.153157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143131, 0, 1, 0, -2.47985, 0, 0, 1, -0.0348614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.35714e-08, 0, 1, 0, -2.50175, 0, 0, 1, -0.0675567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.14286e-07, 0, 1, 0, -2.49926, 0, 0, 1, -0.101583, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134249, 0, 1, 0, -2.41717, 0, 0, 1, -0.112272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.180898, 0, 1, 0, -2.29091, 0, 0, 1, -0.190981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.166185, 0, 1, 0, -2.4522, 0, 0, 1, -0.0674615, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144444, 0, 1, 0, -2.25092, 0, 0, 1, -0.0193566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144437, 0, 1, 0, -2.25092, 0, 0, 1, -0.0193554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188898, 0, 1, 0, -2.3189, 0, 0, 1, 0.103025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20386, 0, 1, 0, -2.35878, 0, 0, 1, 0.00828247, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20386, 0, 1, 0, -2.35878, 0, 0, 1, 0.00828248, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188898, 0, 1, 0, -2.3189, 0, 0, 1, 0.103025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.96429e-07, 0, 1, 0, -2.4848, 0, 0, 1, -0.0466161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.96429e-07, 0, 1, 0, -2.65357, 0, 0, 1, 0.170289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.96429e-07, 0, 1, 0, -2.50262, 0, 0, 1, 0.229429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108308, 0, 1, 0, -2.54116, 0, 0, 1, 0.186547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108308, 0, 1, 0, -2.54116, 0, 0, 1, 0.186547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.14286e-07, 0, 1, 0, -2.52336, 0, 0, 1, -0.0306652, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12181, 0, 1, 0, -2.56066, 0, 0, 1, 0.0539272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12181, 0, 1, 0, -2.56066, 0, 0, 1, 0.0539273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0275581, 0, 1, 0, -2.14004, 0, 0, 1, -0.0367677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0336932, 0, 1, 0, -2.49287, 0, 0, 1, 0.0847309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0336932, 0, 1, 0, -2.49287, 0, 0, 1, 0.0847309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188229, 0, 1, 0, -2.45269, 0, 0, 1, 0.081185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188229, 0, 1, 0, -2.45269, 0, 0, 1, 0.081185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.384804, 0, 1, 0, -2.29178, 0, 0, 1, 0.0874953, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.293069, 0, 1, 0, -2.36687, 0, 0, 1, 0.0845505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.358594, 0, 1, 0, -2.31323, 0, 0, 1, 0.0866539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.424119, 0, 1, 0, -2.2596, 0, 0, 1, 0.0887574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.515853, 0, 1, 0, -2.1845, 0, 0, 1, 0.099138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.695219, 0, 1, 0, -2.03766, 0, 0, 1, 0.0951353, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.611515, 0, 1, 0, -2.10619, 0, 0, 1, 0.0970032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.671303, 0, 1, 0, -2.05724, 0, 0, 1, 0.095669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.731092, 0, 1, 0, -2.00829, 0, 0, 1, 0.0943348, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814796, 0, 1, 0, -1.93977, 0, 0, 1, 0.0924669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.852354, 0, 1, 0, -1.87348, 0, 0, 1, 0.0924669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.824586, 0, 1, 0, -1.92107, 0, 0, 1, 0.0661733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.860106, 0, 1, 0, -1.87129, 0, 0, 1, 0.0253458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.882553, 0, 1, 0, -1.84148, 0, 0, 1, 0.00899897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.924688, 0, 1, 0, -1.86679, 0, 0, 1, 0.0567357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.966164, 0, 1, 0, -1.828, 0, 0, 1, 0.0608088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.994537, 0, 1, 0, -1.80667, 0, 0, 1, 0.0636795, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.928303, 0, 1, 0, -1.86742, 0, 0, 1, 0.0845702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.968889, 0, 1, 0, -1.82855, 0, 0, 1, 0.0867326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00605, 0, 1, 0, -1.80456, 0, 0, 1, 0.0881511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.918444, 0, 1, 0, -1.8684, 0, 0, 1, 0.113151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.958652, 0, 1, 0, -1.82885, 0, 0, 1, 0.111377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.993533, 0, 1, 0, -1.80777, 0, 0, 1, 0.109842, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.900996, 0, 1, 0, -1.86372, 0, 0, 1, 0.13668, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.935057, 0, 1, 0, -1.82985, 0, 0, 1, 0.132698, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.954814, 0, 1, 0, -1.81522, 0, 0, 1, 0.130625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814796, 0, 1, 0, -1.93977, 0, 0, 1, 0.0924672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.51585, 0, 1, 0, -2.1845, 0, 0, 1, 0.0991367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.515854, 0, 1, 0, -2.1845, 0, 0, 1, 0.099138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18823, 0, 1, 0, -2.45269, 0, 0, 1, 0.0811845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0194744, 0, 1, 0, -2.95979, 0, 0, 1, 0.320587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131475, 0, 1, 0, -2.92294, 0, 0, 1, -0.0123373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161198, 0, 1, 0, -2.8575, 0, 0, 1, 0.0289961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105888, 0, 1, 0, -2.90866, 0, 0, 1, -0.0637427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12151, 0, 1, 0, -2.82325, 0, 0, 1, -0.0485127, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15802, 0, 1, 0, -2.80423, 0, 0, 1, -0.020576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144918, 0, 1, 0, -2.77166, 0, 0, 1, 0.0181476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144793, 0, 1, 0, -2.71391, 0, 0, 1, 0.044962, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138577, 0, 1, 0, -2.74263, 0, 0, 1, -0.0221539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129349, 0, 1, 0, -2.67009, 0, 0, 1, -0.0141597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113334, 0, 1, 0, -2.73701, 0, 0, 1, -0.0706106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0971322, 0, 1, 0, -2.65635, 0, 0, 1, -0.0511567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105888, 0, 1, 0, -2.90866, 0, 0, 1, -0.0637427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120809, 0, 1, 0, -2.82325, 0, 0, 1, -0.0558941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138576, 0, 1, 0, -2.74263, 0, 0, 1, -0.0221538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127101, 0, 1, 0, -2.67021, 0, 0, 1, -0.0111862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113333, 0, 1, 0, -2.73701, 0, 0, 1, -0.0706106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0971318, 0, 1, 0, -2.65635, 0, 0, 1, -0.0511567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151371, 0, 1, 0, -2.83712, 0, 0, 1, -0.000434394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150914, 0, 1, 0, -2.77251, 0, 0, 1, 0.0085715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157511, 0, 1, 0, -2.71702, 0, 0, 1, 0.0396429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165809, 0, 1, 0, -2.79438, 0, 0, 1, 0.0340767, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0029763, 0, 1, 0, -3.04782, 0, 0, 1, 0.143169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0239584, 0, 1, 0, -3.02879, 0, 0, 1, 0.197404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129571, 0, 1, 0, -2.76124, 0, 0, 1, 0.167642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129572, 0, 1, 0, -2.76124, 0, 0, 1, 0.167642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0336935, 0, 1, 0, -2.49287, 0, 0, 1, 0.0847308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0336935, 0, 1, 0, -2.49287, 0, 0, 1, 0.0847308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188229, 0, 1, 0, -2.45269, 0, 0, 1, 0.0811845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188229, 0, 1, 0, -2.45269, 0, 0, 1, 0.0811845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.384804, 0, 1, 0, -2.29178, 0, 0, 1, 0.0880625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.293069, 0, 1, 0, -2.36687, 0, 0, 1, 0.0848528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.358594, 0, 1, 0, -2.31323, 0, 0, 1, 0.0871455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.424119, 0, 1, 0, -2.2596, 0, 0, 1, 0.0894381, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.1845, 0, 0, 1, 0.0991366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695219, 0, 1, 0, -2.03766, 0, 0, 1, 0.0951336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.611515, 0, 1, 0, -2.10619, 0, 0, 1, 0.0970016, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.671304, 0, 1, 0, -2.05724, 0, 0, 1, 0.0956673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.731092, 0, 1, 0, -2.00829, 0, 0, 1, 0.0943329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814796, 0, 1, 0, -1.93977, 0, 0, 1, 0.0924648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.852354, 0, 1, 0, -1.87348, 0, 0, 1, 0.0924648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.824586, 0, 1, 0, -1.92107, 0, 0, 1, 0.0661712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.860106, 0, 1, 0, -1.87129, 0, 0, 1, 0.0253437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.882553, 0, 1, 0, -1.84148, 0, 0, 1, 0.00899675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.924688, 0, 1, 0, -1.86679, 0, 0, 1, 0.0567333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.966165, 0, 1, 0, -1.828, 0, 0, 1, 0.0608065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.994537, 0, 1, 0, -1.80667, 0, 0, 1, 0.063677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.928303, 0, 1, 0, -1.86742, 0, 0, 1, 0.0845678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.968889, 0, 1, 0, -1.82855, 0, 0, 1, 0.0867302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00605, 0, 1, 0, -1.80456, 0, 0, 1, 0.0881485, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.918444, 0, 1, 0, -1.8684, 0, 0, 1, 0.113148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.958652, 0, 1, 0, -1.82885, 0, 0, 1, 0.111374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.993533, 0, 1, 0, -1.80777, 0, 0, 1, 0.10984, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.900997, 0, 1, 0, -1.86372, 0, 0, 1, 0.136677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.935057, 0, 1, 0, -1.82985, 0, 0, 1, 0.132696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.954815, 0, 1, 0, -1.81522, 0, 0, 1, 0.130623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188229, 0, 1, 0, -2.45269, 0, 0, 1, 0.0811845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.1845, 0, 0, 1, 0.0991367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.515854, 0, 1, 0, -2.1845, 0, 0, 1, 0.0991366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814796, 0, 1, 0, -1.93977, 0, 0, 1, 0.0924647, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226353, 0, 1, 0, 0, 0, 0, 1, 0.0565123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226353, 0, 1, 0, -0.185436, 0, 0, 1, 0.0565123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232392, 0, 1, 0, -0.0317137, 0, 0, 1, -0.164913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226353, 0, 1, 0, 0, 0, 0, 1, 0.0565123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226353, 0, 1, 0, -0.185436, 0, 0, 1, 0.0565123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232392, 0, 1, 0, -0.0317137, 0, 0, 1, -0.164913, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169625, 0, 1, 0, -2.69047, 0, 0, 1, 0.0241072, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138819, 0, 1, 0, -2.6153, 0, 0, 1, -0.0483928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.137377, 0, 1, 0, -2.634, 0, 0, 1, -0.00849939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159614, 0, 1, 0, -2.53743, 0, 0, 1, -0.042261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143161, 0, 1, 0, -2.63604, 0, 0, 1, -0.00998616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155495, 0, 1, 0, -2.5371, 0, 0, 1, -0.0368099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144856, 0, 1, 0, -2.68503, 0, 0, 1, 0.0315548, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145147, 0, 1, 0, -2.60802, 0, 0, 1, -0.031012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139415, 0, 1, 0, -2.77208, 0, 0, 1, -0.045576, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15825, 0, 1, 0, -2.82615, 0, 0, 1, 0.00832939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0769841, 0, 1, 0, -2.73751, 0, 0, 1, -0.0881151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15859, 0, 1, 0, -2.77302, 0, 0, 1, 0.0168211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130738, 0, 1, 0, -2.62502, 0, 0, 1, -0.0646631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0146965, 0, 1, 0, -2.13302, 0, 0, 1, -0.127171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111645, 0, 1, 0, -2.61601, 0, 0, 1, -0.0608836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143036, 0, 1, 0, -2.50846, 0, 0, 1, -0.106276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103914, 0, 1, 0, -2.39495, 0, 0, 1, -0.0871214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111645, 0, 1, 0, -2.61601, 0, 0, 1, -0.0608836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143037, 0, 1, 0, -2.50846, 0, 0, 1, -0.106276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104775, 0, 1, 0, -2.48896, 0, 0, 1, -0.0652481, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0543773, 0, 1, 0, -2.54163, 0, 0, 1, -0.113962, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102573, 0, 1, 0, -2.72365, 0, 0, 1, 0.135229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102573, 0, 1, 0, -2.72365, 0, 0, 1, 0.135228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00119822, 0, 1, 0, -3.01256, 0, 0, 1, 0.184812, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0523566, 0, 1, 0, -2.99389, 0, 0, 1, 0.0437385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00137875, 0, 1, 0, -2.9348, 0, 0, 1, 0.332792, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.014786, 0, 1, 0, -2.89743, 0, 0, 1, 0.37311, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.022189, 0, 1, 0, -2.85407, 0, 0, 1, 0.397623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0249274, 0, 1, 0, -2.80528, 0, 0, 1, 0.410415, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0241946, 0, 1, 0, -2.75169, 0, 0, 1, 0.415128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0210379, 0, 1, 0, -2.69395, 0, 0, 1, 0.414959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0163582, 0, 1, 0, -2.63272, 0, 0, 1, 0.412663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0109106, 0, 1, 0, -2.5687, 0, 0, 1, 0.410549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00530365, 0, 1, 0, -2.50261, 0, 0, 1, 0.410486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.66092e-10, 0, 1, 0, -2.4352, 0, 0, 1, 0.413898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.004684, 0, 1, 0, -2.36725, 0, 0, 1, 0.421764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00857814, 0, 1, 0, -2.29956, 0, 0, 1, 0.434623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0116584, 0, 1, 0, -2.23296, 0, 0, 1, 0.452567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0140469, 0, 1, 0, -2.16832, 0, 0, 1, 0.475248, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.016012, 0, 1, 0, -2.10651, 0, 0, 1, 0.501871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0179681, 0, 1, 0, -2.04845, 0, 0, 1, 0.5312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.020476, 0, 1, 0, -1.99507, 0, 0, 1, 0.561556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0242424, 0, 1, 0, -1.94735, 0, 0, 1, 0.590815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0301204, 0, 1, 0, -1.90626, 0, 0, 1, 0.61641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0110845, 0, 1, 0, -2.87575, 0, 0, 1, 0.360853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0232012, 0, 1, 0, -2.82893, 0, 0, 1, 0.258875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17978, 0, 1, 0, -2.4946, 0, 0, 1, 0.177679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13685, 0, 1, 0, -2.48353, 0, 0, 1, 0.186184, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0581653, 0, 1, 0, -2.47651, 0, 0, 1, 0.19401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.47904, 0, 0, 1, 0.194923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0581653, 0, 1, 0, -2.47651, 0, 0, 1, 0.19401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13685, 0, 1, 0, -2.48353, 0, 0, 1, 0.186184, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17978, 0, 1, 0, -2.4946, 0, 0, 1, 0.177679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.223941, 0, 1, 0, -2.40952, 0, 0, 1, 0.200305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168917, 0, 1, 0, -2.40597, 0, 0, 1, 0.215133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0706049, 0, 1, 0, -2.40166, 0, 0, 1, 0.223337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.39986, 0, 0, 1, 0.219129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0706049, 0, 1, 0, -2.40166, 0, 0, 1, 0.223337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168917, 0, 1, 0, -2.40597, 0, 0, 1, 0.215133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.223941, 0, 1, 0, -2.40952, 0, 0, 1, 0.200305, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268102, 0, 1, 0, -2.32444, 0, 0, 1, 0.219133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201049, 0, 1, 0, -2.32681, 0, 0, 1, 0.23753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0830876, 0, 1, 0, -2.32515, 0, 0, 1, 0.248178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.32069, 0, 0, 1, 0.243335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0830876, 0, 1, 0, -2.32515, 0, 0, 1, 0.248178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201049, 0, 1, 0, -2.32681, 0, 0, 1, 0.23753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268102, 0, 1, 0, -2.32444, 0, 0, 1, 0.219133, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.312263, 0, 1, 0, -2.23936, 0, 0, 1, 0.235998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.233259, 0, 1, 0, -2.247, 0, 0, 1, 0.25714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0956232, 0, 1, 0, -2.24795, 0, 0, 1, 0.27123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.24151, 0, 0, 1, 0.267542, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0956232, 0, 1, 0, -2.24795, 0, 0, 1, 0.27123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.233259, 0, 1, 0, -2.247, 0, 0, 1, 0.25714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.312263, 0, 1, 0, -2.23936, 0, 0, 1, 0.235998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.356424, 0, 1, 0, -2.15428, 0, 0, 1, 0.252209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265552, 0, 1, 0, -2.16718, 0, 0, 1, 0.276526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108214, 0, 1, 0, -2.17073, 0, 0, 1, 0.294309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.16234, 0, 0, 1, 0.291748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108214, 0, 1, 0, -2.17073, 0, 0, 1, 0.294309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265552, 0, 1, 0, -2.16718, 0, 0, 1, 0.276526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.356424, 0, 1, 0, -2.15428, 0, 0, 1, 0.252209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.400585, 0, 1, 0, -2.0692, 0, 0, 1, 0.26855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.297919, 0, 1, 0, -2.08767, 0, 0, 1, 0.297058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120853, 0, 1, 0, -2.09384, 0, 0, 1, 0.318354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.08316, 0, 0, 1, 0.315954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120853, 0, 1, 0, -2.09384, 0, 0, 1, 0.318354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.297919, 0, 1, 0, -2.08767, 0, 0, 1, 0.297058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.400585, 0, 1, 0, -2.0692, 0, 0, 1, 0.26855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444746, 0, 1, 0, -1.98413, 0, 0, 1, 0.285284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330339, 0, 1, 0, -2.00852, 0, 0, 1, 0.318905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133528, 0, 1, 0, -2.01732, 0, 0, 1, 0.343426, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133528, 0, 1, 0, -2.01732, 0, 0, 1, 0.343426, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330339, 0, 1, 0, -2.00852, 0, 0, 1, 0.318905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444746, 0, 1, 0, -1.98413, 0, 0, 1, 0.285284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.488907, 0, 1, 0, -1.89905, 0, 0, 1, 0.302149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362781, 0, 1, 0, -1.92943, 0, 0, 1, 0.34104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.146217, 0, 1, 0, -1.94087, 0, 0, 1, 0.368707, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146218, 0, 1, 0, -1.94087, 0, 0, 1, 0.368707, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.362781, 0, 1, 0, -1.92943, 0, 0, 1, 0.34104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.488907, 0, 1, 0, -1.89905, 0, 0, 1, 0.302149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.533068, 0, 1, 0, -1.81397, 0, 0, 1, 0.318359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.395201, 0, 1, 0, -1.84984, 0, 0, 1, 0.361238, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158892, 0, 1, 0, -1.86388, 0, 0, 1, 0.392501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158892, 0, 1, 0, -1.86388, 0, 0, 1, 0.392501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.395201, 0, 1, 0, -1.84984, 0, 0, 1, 0.361238, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.533068, 0, 1, 0, -1.81397, 0, 0, 1, 0.318359, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196717, 0, 1, 0, -2.30164, 0, 0, 1, 0.00482917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188898, 0, 1, 0, -2.27604, 0, 0, 1, 0.0958826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0367278, 0, 1, 0, -2.09719, 0, 0, 1, -0.0439106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196717, 0, 1, 0, -2.30164, 0, 0, 1, 0.00113961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188898, 0, 1, 0, -2.27604, 0, 0, 1, 0.0958826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123009, 0, 1, 0, -2.22949, 0, 0, 1, -0.0193554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123015, 0, 1, 0, -2.22949, 0, 0, 1, -0.0193566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.166185, 0, 1, 0, -2.43997, 0, 0, 1, -0.0424537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110925, 0, 1, 0, -2.35226, 0, 0, 1, -0.111988, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135988, 0, 1, 0, -2.44413, 0, 0, 1, 0.000852755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.21429e-07, 0, 1, 0, -1.76139, 0, 0, 1, 0.224992, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.71397, 0, 0, 1, -0.127055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.71938, 0, 0, 1, -0.127255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167887, 0, 1, 0, -1.62738, 0, 0, 1, 0.164487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159628, 0, 1, 0, -1.76009, 0, 0, 1, 0.152678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167885, 0, 1, 0, -1.62738, 0, 0, 1, 0.164484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159633, 0, 1, 0, -1.76009, 0, 0, 1, 0.152677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.159016, 0, 1, 0, -1.71569, 0, 0, 1, 0.0200675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192174, 0, 1, 0, -0.97511, 0, 0, 1, -0.0138765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226353, 0, 1, 0, -0.185436, 0, 0, 1, 0.0565123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230379, 0, 1, 0, -0.0320536, 0, 0, 1, -0.0472151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.159016, 0, 1, 0, -1.71569, 0, 0, 1, 0.0200675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192174, 0, 1, 0, -0.97511, 0, 0, 1, -0.013876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226353, 0, 1, 0, -0.185436, 0, 0, 1, 0.0565123, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230379, 0, 1, 0, -0.0320536, 0, 0, 1, -0.0472151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232297, 0, 1, 0, -0.7529, 0, 0, 1, 0.0386288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228277, 0, 1, 0, -0.412753, 0, 0, 1, 0.0179354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192174, 0, 1, 0, -0.97511, 0, 0, 1, -0.013876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192751, 0, 1, 0, -1.26539, 0, 0, 1, -0.000330642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232297, 0, 1, 0, -0.7529, 0, 0, 1, 0.0386282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228277, 0, 1, 0, -0.412753, 0, 0, 1, 0.0179354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192174, 0, 1, 0, -0.97511, 0, 0, 1, -0.0138766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192744, 0, 1, 0, -1.26539, 0, 0, 1, -0.000331768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192744, 0, 1, 0, -1.22968, 0, 0, 1, -0.0146172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232297, 0, 1, 0, -0.717983, 0, 0, 1, 0.0224929, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192751, 0, 1, 0, -1.22968, 0, 0, 1, -0.0146166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232297, 0, 1, 0, -0.717983, 0, 0, 1, 0.0224935, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.000392428, 0, 1, 0, -2.9261, 0, 0, 1, 0.315485, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228277, 0, 1, 0, -0.3724, 0, 0, 1, 0.0372785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228277, 0, 1, 0, -0.3724, 0, 0, 1, 0.0372785, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 1.53601, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0309886, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.225106, -0.0740534)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(0, 0.0243353, 0.0539861)
                            Node {
                                id: joint_011
                                objectName: "joint_011"
                                position: Qt.vector3d(0.159016, -0.100747, -1.59655e-07)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0331581, -0.740581, 0.0339434)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0341786, -0.789675, -0.0703883)
                                            Node {
                                                id: joint_015
                                                objectName: "joint_015"
                                                position: Qt.vector3d(0.00603952, -0.153722, 0.221425)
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
                                        position: Qt.vector3d(0.0331581, -0.740581, 0.0339434)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0341786, -0.789675, -0.0703883)
                                            Node {
                                                id: joint_287
                                                objectName: "joint_287"
                                                position: Qt.vector3d(0.00402634, -0.153382, 0.103727)
                                            }
                                        }
                                        Node {
                                            id: joint_288
                                            objectName: "joint_288"
                                            position: Qt.vector3d(0.0401231, -0.22221, -0.0525048)
                                            Node {
                                                id: joint_299
                                                objectName: "joint_299"
                                                position: Qt.vector3d(0, -0.0349176, 0.0161353)
                                            }
                                        }
                                        Node {
                                            id: joint_289
                                            objectName: "joint_289"
                                            position: Qt.vector3d(0.0361027, -0.562357, -0.0318114)
                                            Node {
                                                id: joint_302
                                                objectName: "joint_302"
                                                position: Qt.vector3d(0, -0.0403534, -0.0193431)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0331581, -0.740581, 0.0339435)
                                    }
                                    Node {
                                        id: joint_291
                                        objectName: "joint_291"
                                        position: Qt.vector3d(0.033735, -0.450298, 0.0203981)
                                        Node {
                                            id: joint_298
                                            objectName: "joint_298"
                                            position: Qt.vector3d(0, -0.0357143, 0.014286)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_016
                                objectName: "joint_016"
                                position: Qt.vector3d(-0.159016, -0.100747, -1.59655e-07)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0331583, -0.740581, 0.033944)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0341784, -0.789675, -0.0703888)
                                            Node {
                                                id: joint_020
                                                objectName: "joint_020"
                                                position: Qt.vector3d(-0.00603952, -0.153722, 0.221425)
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
                                        position: Qt.vector3d(-0.0331583, -0.740581, 0.033944)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0341784, -0.789675, -0.0703888)
                                            Node {
                                                id: joint_283
                                                objectName: "joint_283"
                                                position: Qt.vector3d(-0.00402634, -0.153382, 0.103727)
                                            }
                                        }
                                        Node {
                                            id: joint_292
                                            objectName: "joint_292"
                                            position: Qt.vector3d(-0.040123, -0.22221, -0.0525047)
                                            Node {
                                                id: joint_297
                                                objectName: "joint_297"
                                                position: Qt.vector3d(0, -0.0349176, 0.0161352)
                                            }
                                        }
                                        Node {
                                            id: joint_293
                                            objectName: "joint_293"
                                            position: Qt.vector3d(-0.0361024, -0.562357, -0.0318119)
                                            Node {
                                                id: joint_301
                                                objectName: "joint_301"
                                                position: Qt.vector3d(0, -0.0403534, -0.0193432)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0331581, -0.740581, 0.033944)
                                    }
                                    Node {
                                        id: joint_295
                                        objectName: "joint_295"
                                        position: Qt.vector3d(-0.0337281, -0.450299, 0.0203992)
                                        Node {
                                            id: joint_296
                                            objectName: "joint_296"
                                            position: Qt.vector3d(0, -0.0357144, 0.0142854)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_021
                                objectName: "joint_021"
                                position: Qt.vector3d(0.159633, -0.0420664, -0.154039)
                                Node {
                                    id: joint_279
                                    objectName: "joint_279"
                                    position: Qt.vector3d(0, -0.0142856, 0.0214289)
                                }
                            }
                            Node {
                                id: joint_022
                                objectName: "joint_022"
                                position: Qt.vector3d(0.167885, -0.174773, -0.165847)
                                Node {
                                    id: joint_278
                                    objectName: "joint_278"
                                    position: Qt.vector3d(-1.36239e-07, -0.0142858, 0.0214297)
                                }
                            }
                            Node {
                                id: joint_023
                                objectName: "joint_023"
                                position: Qt.vector3d(-0.159628, -0.042067, -0.154039)
                                Node {
                                    id: joint_277
                                    objectName: "joint_277"
                                    position: Qt.vector3d(1.02179e-07, -0.0142856, 0.0214285)
                                }
                            }
                            Node {
                                id: joint_024
                                objectName: "joint_024"
                                position: Qt.vector3d(-0.167887, -0.174773, -0.165847)
                                Node {
                                    id: joint_276
                                    objectName: "joint_276"
                                    position: Qt.vector3d(1.36239e-07, -0.0142858, 0.0214275)
                                }
                            }
                            Node {
                                id: joint_025
                                objectName: "joint_025"
                                position: Qt.vector3d(0, -0.0557367, 0.147193)
                                Node {
                                    id: joint_026
                                    objectName: "joint_026"
                                    position: Qt.vector3d(0, -0.0145858, -7.06656e-05)
                                    Node {
                                        id: joint_274
                                        objectName: "joint_274"
                                        position: Qt.vector3d(0, -0.032143, 0)
                                    }
                                }
                                Node {
                                    id: joint_275
                                    objectName: "joint_275"
                                    position: Qt.vector3d(0, -0.0413264, 0.000129546)
                                }
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(3.21429e-07, -0.0193368, -0.203459)
                                Node {
                                    id: joint_273
                                    objectName: "joint_273"
                                    position: Qt.vector3d(0, -0.0357143, -0.00146619)
                                }
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0323428, 0.0561545)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.169636, 0.0393595)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(1.78571e-08, 0.17363, 0.0145118)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(5.35714e-08, 0.378337, -0.11999)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(1.78571e-08, 0.121881, 0.0103422)
                                            Node {
                                                id: joint_091
                                                objectName: "joint_091"
                                                position: Qt.vector3d(-0.0194745, 0.29186, -0.246911)
                                                Node {
                                                    id: joint_300
                                                    objectName: "joint_300"
                                                    position: Qt.vector3d(0.019082, -0.0336898, 0.00510168)
                                                }
                                            }
                                            Node {
                                                id: joint_092
                                                objectName: "joint_092"
                                                position: Qt.vector3d(0.131475, 0.255014, 0.0860126)
                                                Node {
                                                    id: joint_093
                                                    objectName: "joint_093"
                                                    position: Qt.vector3d(0.0297225, -0.0654482, -0.0413334)
                                                    Node {
                                                        id: joint_166
                                                        objectName: "joint_166"
                                                        position: Qt.vector3d(-0.00294801, -0.0313446, 0.0206667)
                                                    }
                                                }
                                                Node {
                                                    id: joint_167
                                                    objectName: "joint_167"
                                                    position: Qt.vector3d(-0.0544912, -0.185437, 0.0757778)
                                                }
                                            }
                                            Node {
                                                id: joint_094
                                                objectName: "joint_094"
                                                position: Qt.vector3d(0.105888, 0.240731, 0.137418)
                                                Node {
                                                    id: joint_095
                                                    objectName: "joint_095"
                                                    position: Qt.vector3d(0.0156218, -0.0854086, -0.01523)
                                                    Node {
                                                        id: joint_096
                                                        objectName: "joint_096"
                                                        position: Qt.vector3d(0.0365099, -0.0190272, -0.0279368)
                                                        Node {
                                                            id: joint_165
                                                            objectName: "joint_165"
                                                            position: Qt.vector3d(-0.0186052, -0.0321429, 0.025)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_097
                                                        objectName: "joint_097"
                                                        position: Qt.vector3d(0.023408, -0.0515889, -0.0666603)
                                                        Node {
                                                            id: joint_098
                                                            objectName: "joint_098"
                                                            position: Qt.vector3d(-0.000124727, -0.0577556, -0.0268144)
                                                            Node {
                                                                id: joint_163
                                                                objectName: "joint_163"
                                                                position: Qt.vector3d(6.23805e-05, -0.0288778, 0.0134072)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_164
                                                            objectName: "joint_164"
                                                            position: Qt.vector3d(0.00022866, -0.163641, 0.0491596)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_099
                                                        objectName: "joint_099"
                                                        position: Qt.vector3d(0.0170669, -0.0806206, -0.0263589)
                                                        Node {
                                                            id: joint_100
                                                            objectName: "joint_100"
                                                            position: Qt.vector3d(-0.00922779, -0.0725425, -0.00799418)
                                                            Node {
                                                                id: joint_161
                                                                objectName: "joint_161"
                                                                position: Qt.vector3d(0.0138117, -0.0340478, -0.00417352)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_162
                                                            objectName: "joint_162"
                                                            position: Qt.vector3d(0.0169176, -0.205537, 0.014656)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_101
                                                        objectName: "joint_101"
                                                        position: Qt.vector3d(-0.00817634, -0.0862435, 0.0220978)
                                                        Node {
                                                            id: joint_102
                                                            objectName: "joint_102"
                                                            position: Qt.vector3d(-0.0162016, -0.080664, -0.0194539)
                                                            Node {
                                                                id: joint_174
                                                                objectName: "joint_174"
                                                                position: Qt.vector3d(0.014513, -0.0403317, 0.00972694)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_175
                                                            objectName: "joint_175"
                                                            position: Qt.vector3d(0.0297029, -0.228548, 0.0356654)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_176
                                                        objectName: "joint_176"
                                                        position: Qt.vector3d(-0.0167354, -0.334296, 0.0167354)
                                                    }
                                                }
                                                Node {
                                                    id: joint_177
                                                    objectName: "joint_177"
                                                    position: Qt.vector3d(-0.0515111, -0.367034, 0.0502192)
                                                }
                                            }
                                            Node {
                                                id: joint_103
                                                objectName: "joint_103"
                                                position: Qt.vector3d(-0.105888, 0.240731, 0.137418)
                                                Node {
                                                    id: joint_104
                                                    objectName: "joint_104"
                                                    position: Qt.vector3d(-0.014921, -0.0854086, -0.00784861)
                                                    Node {
                                                        id: joint_105
                                                        objectName: "joint_105"
                                                        position: Qt.vector3d(-0.0177677, -0.0806204, -0.0337403)
                                                        Node {
                                                            id: joint_106
                                                            objectName: "joint_106"
                                                            position: Qt.vector3d(0.0114749, -0.0724228, -0.0109676)
                                                            Node {
                                                                id: joint_159
                                                                objectName: "joint_159"
                                                                position: Qt.vector3d(-0.0102752, -0.0362116, -0.00268682)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_160
                                                            objectName: "joint_160"
                                                            position: Qt.vector3d(-0.0210373, -0.205199, 0.0201072)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_107
                                                        objectName: "joint_107"
                                                        position: Qt.vector3d(0.00747535, -0.0862432, 0.0147165)
                                                        Node {
                                                            id: joint_108
                                                            objectName: "joint_108"
                                                            position: Qt.vector3d(0.0162014, -0.0806637, -0.019454)
                                                            Node {
                                                                id: joint_171
                                                                objectName: "joint_171"
                                                                position: Qt.vector3d(-0.0145129, -0.0403317, 0.00972699)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_172
                                                            objectName: "joint_172"
                                                            position: Qt.vector3d(-0.0297025, -0.228547, 0.0356656)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_173
                                                        objectName: "joint_173"
                                                        position: Qt.vector3d(0.0168947, -0.428298, 0.0312273)
                                                    }
                                                }
                                                Node {
                                                    id: joint_109
                                                    objectName: "joint_109"
                                                    position: Qt.vector3d(-0.0454839, -0.0715463, -0.0633083)
                                                    Node {
                                                        id: joint_110
                                                        objectName: "joint_110"
                                                        position: Qt.vector3d(0.000457491, -0.064606, -0.00900589)
                                                        Node {
                                                            id: joint_111
                                                            objectName: "joint_111"
                                                            position: Qt.vector3d(-0.00659747, -0.0554867, -0.0310714)
                                                            Node {
                                                                id: joint_157
                                                                objectName: "joint_157"
                                                                position: Qt.vector3d(-0.0121137, -0.026556, 0.0155357)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_158
                                                            objectName: "joint_158"
                                                            position: Qt.vector3d(0.0120954, -0.157213, 0.0569643)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_112
                                                        objectName: "joint_112"
                                                        position: Qt.vector3d(-0.0144374, -0.0427309, -0.0345111)
                                                        Node {
                                                            id: joint_168
                                                            objectName: "joint_168"
                                                            position: Qt.vector3d(0.00721867, -0.0213656, 0.0172555)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_169
                                                        objectName: "joint_169"
                                                        position: Qt.vector3d(0.0206335, -0.212092, 0.0642288)
                                                    }
                                                }
                                                Node {
                                                    id: joint_170
                                                    objectName: "joint_170"
                                                    position: Qt.vector3d(0.120584, -0.775639, 0.0634284)
                                                }
                                            }
                                            Node {
                                                id: joint_113
                                                objectName: "joint_113"
                                                position: Qt.vector3d(0.0029762, 0.379895, -0.0694936)
                                                Node {
                                                    id: joint_114
                                                    objectName: "joint_114"
                                                    position: Qt.vector3d(-0.0269347, -0.0190353, -0.0542348)
                                                    Node {
                                                        id: joint_180
                                                        objectName: "joint_180"
                                                        position: Qt.vector3d(0.0227602, -0.016234, 0.0125912)
                                                    }
                                                }
                                                Node {
                                                    id: joint_181
                                                    objectName: "joint_181"
                                                    position: Qt.vector3d(0.0493803, -0.053933, 0.0994303)
                                                }
                                            }
                                            Node {
                                                id: joint_115
                                                objectName: "joint_115"
                                                position: Qt.vector3d(-0.129571, 0.0933075, -0.0939671)
                                                Node {
                                                    id: joint_179
                                                    objectName: "joint_179"
                                                    position: Qt.vector3d(0.0269985, -0.0375857, 0.032414)
                                                }
                                            }
                                            Node {
                                                id: joint_116
                                                objectName: "joint_116"
                                                position: Qt.vector3d(0.129572, 0.0933072, -0.0939671)
                                                Node {
                                                    id: joint_178
                                                    objectName: "joint_178"
                                                    position: Qt.vector3d(-0.0269982, -0.0375857, 0.0324137)
                                                }
                                            }
                                            Node {
                                                id: joint_182
                                                objectName: "joint_182"
                                                position: Qt.vector3d(-0.00137886, 0.26687, -0.259116)
                                                Node {
                                                    id: joint_183
                                                    objectName: "joint_183"
                                                    position: Qt.vector3d(-0.0134072, -0.037365, -0.0403182)
                                                    Node {
                                                        id: joint_184
                                                        objectName: "joint_184"
                                                        position: Qt.vector3d(-0.00740303, -0.0433696, -0.0245131)
                                                        Node {
                                                            id: joint_185
                                                            objectName: "joint_185"
                                                            position: Qt.vector3d(-0.00273841, -0.0487856, -0.0127925)
                                                            Node {
                                                                id: joint_186
                                                                objectName: "joint_186"
                                                                position: Qt.vector3d(0.000732794, -0.0535853, -0.00471299)
                                                                Node {
                                                                    id: joint_187
                                                                    objectName: "joint_187"
                                                                    position: Qt.vector3d(0.00315676, -0.0577431, 0.000168971)
                                                                    Node {
                                                                        id: joint_188
                                                                        objectName: "joint_188"
                                                                        position: Qt.vector3d(0.00467965, -0.0612308, 0.00229658)
                                                                        Node {
                                                                            id: joint_189
                                                                            objectName: "joint_189"
                                                                            position: Qt.vector3d(0.00544765, -0.0640226, 0.00211351)
                                                                            Node {
                                                                                id: joint_190
                                                                                objectName: "joint_190"
                                                                                position: Qt.vector3d(0.00560692, -0.0660907, 6.30106e-05)
                                                                                Node {
                                                                                    id: joint_191
                                                                                    objectName: "joint_191"
                                                                                    position: Qt.vector3d(0.00530365, -0.0674092, -0.00341153)
                                                                                    Node {
                                                                                        id: joint_192
                                                                                        objectName: "joint_192"
                                                                                        position: Qt.vector3d(0.004684, -0.0679504, -0.00786649)
                                                                                        Node {
                                                                                            id: joint_193
                                                                                            objectName: "joint_193"
                                                                                            position: Qt.vector3d(0.00389414, -0.067688, -0.0128586)
                                                                                            Node {
                                                                                                id: joint_194
                                                                                                objectName: "joint_194"
                                                                                                position: Qt.vector3d(0.00308026, -0.0665945, -0.0179443)
                                                                                                Node {
                                                                                                    id: joint_195
                                                                                                    objectName: "joint_195"
                                                                                                    position: Qt.vector3d(0.00238851, -0.0646437, -0.0226804)
                                                                                                    Node {
                                                                                                        id: joint_196
                                                                                                        objectName: "joint_196"
                                                                                                        position: Qt.vector3d(0.00196509, -0.0618083, -0.0266233)
                                                                                                        Node {
                                                                                                            id: joint_197
                                                                                                            objectName: "joint_197"
                                                                                                            position: Qt.vector3d(0.00195614, -0.0580616, -0.0293295)
                                                                                                            Node {
                                                                                                                id: joint_198
                                                                                                                objectName: "joint_198"
                                                                                                                position: Qt.vector3d(0.00250787, -0.0533763, -0.0303559)
                                                                                                                Node {
                                                                                                                    id: joint_199
                                                                                                                    objectName: "joint_199"
                                                                                                                    position: Qt.vector3d(0.00376642, -0.0477265, -0.0292588)
                                                                                                                    Node {
                                                                                                                        id: joint_200
                                                                                                                        objectName: "joint_200"
                                                                                                                        position: Qt.vector3d(0.00587798, -0.0410842, -0.0255948)
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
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
                                                        id: joint_201
                                                        objectName: "joint_201"
                                                        position: Qt.vector3d(0.00370152, -0.0216849, 0.0122565)
                                                    }
                                                }
                                                Node {
                                                    id: joint_202
                                                    objectName: "joint_202"
                                                    position: Qt.vector3d(0.0245799, -0.105869, 0.0739169)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_036
                                        objectName: "joint_036"
                                        position: Qt.vector3d(-0.143131, 0.312136, -0.00111108)
                                        Node {
                                            id: joint_272
                                            objectName: "joint_272"
                                            position: Qt.vector3d(0.00714287, -0.0357143, -0.0357141)
                                        }
                                    }
                                    Node {
                                        id: joint_037
                                        objectName: "joint_037"
                                        position: Qt.vector3d(-8.92857e-08, 0.334039, 0.0315843)
                                        Node {
                                            id: joint_038
                                            objectName: "joint_038"
                                            position: Qt.vector3d(2.67857e-07, -0.00249018, 0.0340267)
                                        }
                                    }
                                    Node {
                                        id: joint_039
                                        objectName: "joint_039"
                                        position: Qt.vector3d(0.134249, 0.249456, 0.0762996)
                                        Node {
                                            id: joint_040
                                            objectName: "joint_040"
                                            position: Qt.vector3d(0.0466492, -0.126259, 0.0787092)
                                        }
                                        Node {
                                            id: joint_271
                                            objectName: "joint_271"
                                            position: Qt.vector3d(-0.0233247, -0.0649109, -0.000284289)
                                        }
                                    }
                                    Node {
                                        id: joint_041
                                        objectName: "joint_041"
                                        position: Qt.vector3d(0.166185, 0.284493, 0.031489)
                                        Node {
                                            id: joint_270
                                            objectName: "joint_270"
                                            position: Qt.vector3d(1.02179e-07, -0.012237, -0.0250078)
                                        }
                                    }
                                    Node {
                                        id: joint_042
                                        objectName: "joint_042"
                                        position: Qt.vector3d(-0.144444, 0.0832088, -0.0166159)
                                        Node {
                                            id: joint_269
                                            objectName: "joint_269"
                                            position: Qt.vector3d(0.0214286, -0.0214287, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_043
                                        objectName: "joint_043"
                                        position: Qt.vector3d(0.144437, 0.0832088, -0.0166171)
                                        Node {
                                            id: joint_268
                                            objectName: "joint_268"
                                            position: Qt.vector3d(-0.0214289, -0.0214287, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_044
                                        objectName: "joint_044"
                                        position: Qt.vector3d(-0.188898, 0.151187, -0.138998)
                                        Node {
                                            id: joint_267
                                            objectName: "joint_267"
                                            position: Qt.vector3d(0, -0.0428572, 0.00714286)
                                        }
                                    }
                                    Node {
                                        id: joint_045
                                        objectName: "joint_045"
                                        position: Qt.vector3d(-0.20386, 0.19107, -0.0442549)
                                        Node {
                                            id: joint_266
                                            objectName: "joint_266"
                                            position: Qt.vector3d(0.00714285, -0.0571431, 0.00714286)
                                        }
                                    }
                                    Node {
                                        id: joint_046
                                        objectName: "joint_046"
                                        position: Qt.vector3d(0.20386, 0.19107, -0.0442549)
                                        Node {
                                            id: joint_263
                                            objectName: "joint_263"
                                            position: Qt.vector3d(-0.00714285, -0.0571431, 0.00345331)
                                        }
                                    }
                                    Node {
                                        id: joint_047
                                        objectName: "joint_047"
                                        position: Qt.vector3d(0.188898, 0.151187, -0.138998)
                                        Node {
                                            id: joint_264
                                            objectName: "joint_264"
                                            position: Qt.vector3d(0, -0.0428572, 0.00714285)
                                        }
                                    }
                                    Node {
                                        id: joint_048
                                        objectName: "joint_048"
                                        position: Qt.vector3d(1.60714e-07, 0.317084, 0.0106436)
                                    }
                                    Node {
                                        id: joint_049
                                        objectName: "joint_049"
                                        position: Qt.vector3d(1.60714e-07, 0.485861, -0.206262)
                                        Node {
                                            id: joint_050
                                            objectName: "joint_050"
                                            position: Qt.vector3d(0, -0.150949, -0.0591403)
                                        }
                                        Node {
                                            id: joint_051
                                            objectName: "joint_051"
                                            position: Qt.vector3d(-0.108308, -0.112415, -0.0162577)
                                        }
                                        Node {
                                            id: joint_052
                                            objectName: "joint_052"
                                            position: Qt.vector3d(0.108308, -0.112415, -0.0162578)
                                        }
                                    }
                                    Node {
                                        id: joint_053
                                        objectName: "joint_053"
                                        position: Qt.vector3d(1.78571e-07, 0.355652, -0.0053072)
                                    }
                                    Node {
                                        id: joint_054
                                        objectName: "joint_054"
                                        position: Qt.vector3d(-0.12181, 0.392952, -0.0898997)
                                    }
                                    Node {
                                        id: joint_055
                                        objectName: "joint_055"
                                        position: Qt.vector3d(0.12181, 0.392953, -0.0898997)
                                    }
                                    Node {
                                        id: joint_056
                                        objectName: "joint_056"
                                        position: Qt.vector3d(0.0275581, -0.0276684, 0.000795258)
                                        Node {
                                            id: joint_265
                                            objectName: "joint_265"
                                            position: Qt.vector3d(-0.0642859, -0.0428572, 0.00714285)
                                        }
                                    }
                                    Node {
                                        id: joint_057
                                        objectName: "joint_057"
                                        position: Qt.vector3d(0.0336931, 0.325156, -0.120703)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_059
                                                objectName: "joint_059"
                                                position: Qt.vector3d(0.154536, -0.0401799, 0.00354591)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_061
                                                        objectName: "joint_061"
                                                        position: Qt.vector3d(0.196575, -0.16091, -0.00631028)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.13105, -0.107273, -0.0116426)
                                                            Node {
                                                                id: joint_066
                                                                objectName: "joint_066"
                                                                position: Qt.vector3d(0.179365, -0.146843, 0.00400262)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.119577, -0.0978949, 0.00266841)
                                                                    Node {
                                                                        id: joint_071
                                                                        objectName: "joint_071"
                                                                        position: Qt.vector3d(0.0375583, -0.0662889, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00979001, -0.0186962, 0.0262936)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0355206, -0.0497763, 0.0408275)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0224472, -0.0298164, 0.0163469)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.109892, -0.0729738, 0.0357312)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0414765, -0.0387904, -0.00407317)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0283726, -0.0213312, -0.00287065)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.113507, -0.0723433, 0.00789674)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0405865, -0.0388756, -0.00216247)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0371589, -0.0239871, -0.00141843)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.103648, -0.0713667, -0.0206837)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0402085, -0.0395524, 0.00177382)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0348805, -0.0210819, 0.00153472)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0862004, -0.0760479, -0.0442126)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0340608, -0.0338657, 0.00398138)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0197575, -0.0146284, 0.00207325)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_087
                                                                        objectName: "joint_087"
                                                                        position: Qt.vector3d(6.81196e-08, 0, -2.72478e-07)
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_067
                                                                objectName: "joint_067"
                                                                position: Qt.vector3d(0.0956615, -0.078316, 0.00213473)
                                                            }
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(0.15545, -0.127263, 0.00346894)
                                                            }
                                                            Node {
                                                                id: joint_069
                                                                objectName: "joint_069"
                                                                position: Qt.vector3d(0.215238, -0.176211, 0.00480315)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_088
                                                            objectName: "joint_088"
                                                            position: Qt.vector3d(0.131047, -0.107273, -0.0116414)
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.13105, -0.107273, -0.0116427)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_062
                                                        objectName: "joint_062"
                                                        position: Qt.vector3d(0.10484, -0.0858184, -0.00336548)
                                                    }
                                                    Node {
                                                        id: joint_063
                                                        objectName: "joint_063"
                                                        position: Qt.vector3d(0.170365, -0.139455, -0.00546891)
                                                    }
                                                    Node {
                                                        id: joint_064
                                                        objectName: "joint_064"
                                                        position: Qt.vector3d(0.235889, -0.193092, -0.00757234)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.154536, -0.0401799, 0.0035464)
                                            }
                                            Node {
                                                id: joint_209
                                                objectName: "joint_209"
                                                position: Qt.vector3d(0.146087, 0.00172833, -0.0929476)
                                                Node {
                                                    id: joint_216
                                                    objectName: "joint_216"
                                                    position: Qt.vector3d(0.0441609, -0.0850778, -0.022626)
                                                    Node {
                                                        id: joint_223
                                                        objectName: "joint_223"
                                                        position: Qt.vector3d(0.0441609, -0.0850784, -0.0188289)
                                                        Node {
                                                            id: joint_230
                                                            objectName: "joint_230"
                                                            position: Qt.vector3d(0.0441609, -0.0850782, -0.0168649)
                                                            Node {
                                                                id: joint_237
                                                                objectName: "joint_237"
                                                                position: Qt.vector3d(0.0441609, -0.0850784, -0.0162102)
                                                                Node {
                                                                    id: joint_244
                                                                    objectName: "joint_244"
                                                                    position: Qt.vector3d(0.044161, -0.0850784, -0.0163412)
                                                                    Node {
                                                                        id: joint_250
                                                                        objectName: "joint_250"
                                                                        position: Qt.vector3d(0.044161, -0.0850786, -0.016734)
                                                                        Node {
                                                                            id: joint_256
                                                                            objectName: "joint_256"
                                                                            position: Qt.vector3d(0.044161, -0.0850784, -0.0168649)
                                                                            Node {
                                                                                id: joint_262
                                                                                objectName: "joint_262"
                                                                                position: Qt.vector3d(0.044161, -0.0850781, -0.0162102)
                                                                            }
                                                                        }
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
                                        id: joint_117
                                        objectName: "joint_117"
                                        position: Qt.vector3d(-0.0336935, 0.325156, -0.120703)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_119
                                                objectName: "joint_119"
                                                position: Qt.vector3d(-0.154536, -0.0401799, 0.00354632)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_121
                                                        objectName: "joint_121"
                                                        position: Qt.vector3d(-0.196575, -0.16091, -0.00687804)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.13105, -0.107273, -0.0110741)
                                                            Node {
                                                                id: joint_126
                                                                objectName: "joint_126"
                                                                position: Qt.vector3d(-0.179365, -0.146843, 0.00400307)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.119577, -0.0978949, 0.00266871)
                                                                    Node {
                                                                        id: joint_131
                                                                        objectName: "joint_131"
                                                                        position: Qt.vector3d(-0.0375583, -0.0662889, 0)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00979001, -0.0186962, 0.0262936)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0355205, -0.0497763, 0.0408276)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0224471, -0.0298164, 0.0163469)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.109892, -0.0729738, 0.0357315)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0414766, -0.0387907, -0.00407313)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0283727, -0.0213312, -0.00287057)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.113507, -0.0723433, 0.00789699)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0405865, -0.0388756, -0.00216235)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0371589, -0.0239871, -0.00141834)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.103648, -0.0713667, -0.0206834)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0402083, -0.0395524, 0.00177393)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0348806, -0.0210819, 0.00153481)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0862006, -0.0760479, -0.0442124)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0340608, -0.0338657, 0.00398143)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0197575, -0.0146284, 0.00207331)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_150
                                                                        objectName: "joint_150"
                                                                        position: Qt.vector3d(-2.04359e-07, 0, 1.36239e-07)
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_127
                                                                objectName: "joint_127"
                                                                position: Qt.vector3d(-0.0956615, -0.078316, 0.00213497)
                                                            }
                                                            Node {
                                                                id: joint_128
                                                                objectName: "joint_128"
                                                                position: Qt.vector3d(-0.15545, -0.127263, 0.00346932)
                                                            }
                                                            Node {
                                                                id: joint_129
                                                                objectName: "joint_129"
                                                                position: Qt.vector3d(-0.215238, -0.176211, 0.00480367)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_148
                                                            objectName: "joint_148"
                                                            position: Qt.vector3d(-0.13105, -0.107274, -0.0110742)
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.13105, -0.107273, -0.011074)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_122
                                                        objectName: "joint_122"
                                                        position: Qt.vector3d(-0.10484, -0.0858184, -0.00366829)
                                                    }
                                                    Node {
                                                        id: joint_123
                                                        objectName: "joint_123"
                                                        position: Qt.vector3d(-0.170365, -0.139455, -0.00596097)
                                                    }
                                                    Node {
                                                        id: joint_124
                                                        objectName: "joint_124"
                                                        position: Qt.vector3d(-0.23589, -0.193092, -0.00825364)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.154536, -0.0401799, 0.00354628)
                                            }
                                            Node {
                                                id: joint_203
                                                objectName: "joint_203"
                                                position: Qt.vector3d(-0.146087, 0.00172833, -0.0929477)
                                                Node {
                                                    id: joint_210
                                                    objectName: "joint_210"
                                                    position: Qt.vector3d(-0.0441609, -0.0850778, -0.022626)
                                                    Node {
                                                        id: joint_217
                                                        objectName: "joint_217"
                                                        position: Qt.vector3d(-0.0441609, -0.0850784, -0.0188289)
                                                        Node {
                                                            id: joint_224
                                                            objectName: "joint_224"
                                                            position: Qt.vector3d(-0.0441609, -0.0850782, -0.0168649)
                                                            Node {
                                                                id: joint_231
                                                                objectName: "joint_231"
                                                                position: Qt.vector3d(-0.0441609, -0.0850784, -0.0162102)
                                                                Node {
                                                                    id: joint_238
                                                                    objectName: "joint_238"
                                                                    position: Qt.vector3d(-0.044161, -0.0850784, -0.0163412)
                                                                    Node {
                                                                        id: joint_245
                                                                        objectName: "joint_245"
                                                                        position: Qt.vector3d(-0.044161, -0.0850786, -0.016734)
                                                                        Node {
                                                                            id: joint_251
                                                                            objectName: "joint_251"
                                                                            position: Qt.vector3d(-0.044161, -0.0850784, -0.0168649)
                                                                            Node {
                                                                                id: joint_257
                                                                                objectName: "joint_257"
                                                                                position: Qt.vector3d(-0.044161, -0.0850781, -0.0162102)
                                                                            }
                                                                        }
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
                                        id: joint_204
                                        objectName: "joint_204"
                                        position: Qt.vector3d(-0.13685, 0.315816, -0.222157)
                                        Node {
                                            id: joint_211
                                            objectName: "joint_211"
                                            position: Qt.vector3d(-0.0320669, -0.0775585, -0.0289484)
                                            Node {
                                                id: joint_218
                                                objectName: "joint_218"
                                                position: Qt.vector3d(-0.0321316, -0.0791558, -0.0223975)
                                                Node {
                                                    id: joint_225
                                                    objectName: "joint_225"
                                                    position: Qt.vector3d(-0.0322109, -0.0798097, -0.0196094)
                                                    Node {
                                                        id: joint_232
                                                        objectName: "joint_232"
                                                        position: Qt.vector3d(-0.0322931, -0.0798247, -0.0193866)
                                                        Node {
                                                            id: joint_239
                                                            objectName: "joint_239"
                                                            position: Qt.vector3d(-0.0323667, -0.0795058, -0.0205317)
                                                            Node {
                                                                id: joint_246
                                                                objectName: "joint_246"
                                                                position: Qt.vector3d(-0.0324201, -0.0791569, -0.021847)
                                                                Node {
                                                                    id: joint_252
                                                                    objectName: "joint_252"
                                                                    position: Qt.vector3d(-0.0324417, -0.079083, -0.0221351)
                                                                    Node {
                                                                        id: joint_258
                                                                        objectName: "joint_258"
                                                                        position: Qt.vector3d(-0.0324199, -0.0795886, -0.0201985)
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
                                        id: joint_205
                                        objectName: "joint_205"
                                        position: Qt.vector3d(-0.0581654, 0.308798, -0.229982)
                                        Node {
                                            id: joint_212
                                            objectName: "joint_212"
                                            position: Qt.vector3d(-0.0124395, -0.0748471, -0.029327)
                                            Node {
                                                id: joint_219
                                                objectName: "joint_219"
                                                position: Qt.vector3d(-0.0124827, -0.0765166, -0.0248414)
                                                Node {
                                                    id: joint_226
                                                    objectName: "joint_226"
                                                    position: Qt.vector3d(-0.0125356, -0.0772001, -0.0230515)
                                                    Node {
                                                        id: joint_233
                                                        objectName: "joint_233"
                                                        position: Qt.vector3d(-0.0125904, -0.077217, -0.0230788)
                                                        Node {
                                                            id: joint_240
                                                            objectName: "joint_240"
                                                            position: Qt.vector3d(-0.0126394, -0.0768859, -0.0240451)
                                                            Node {
                                                                id: joint_247
                                                                objectName: "joint_247"
                                                                position: Qt.vector3d(-0.012675, -0.0765247, -0.025072)
                                                                Node {
                                                                    id: joint_253
                                                                    objectName: "joint_253"
                                                                    position: Qt.vector3d(-0.0126894, -0.0764523, -0.025281)
                                                                    Node {
                                                                        id: joint_259
                                                                        objectName: "joint_259"
                                                                        position: Qt.vector3d(-0.0126749, -0.0769873, -0.0237939)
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
                                        id: joint_206
                                        objectName: "joint_206"
                                        position: Qt.vector3d(-3.57143e-08, 0.311328, -0.230895)
                                        Node {
                                            id: joint_213
                                            objectName: "joint_213"
                                            position: Qt.vector3d(0, -0.0791746, -0.0242062)
                                            Node {
                                                id: joint_220
                                                objectName: "joint_220"
                                                position: Qt.vector3d(0, -0.0791751, -0.0242062)
                                                Node {
                                                    id: joint_227
                                                    objectName: "joint_227"
                                                    position: Qt.vector3d(0, -0.0791751, -0.0242062)
                                                    Node {
                                                        id: joint_234
                                                        objectName: "joint_234"
                                                        position: Qt.vector3d(0, -0.0791751, -0.0242062)
                                                        Node {
                                                            id: joint_241
                                                            objectName: "joint_241"
                                                            position: Qt.vector3d(0, -0.079175, -0.0242063)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_207
                                        objectName: "joint_207"
                                        position: Qt.vector3d(0.0581653, 0.308799, -0.229982)
                                        Node {
                                            id: joint_214
                                            objectName: "joint_214"
                                            position: Qt.vector3d(0.0124396, -0.0748474, -0.029327)
                                            Node {
                                                id: joint_221
                                                objectName: "joint_221"
                                                position: Qt.vector3d(0.0124827, -0.0765168, -0.0248415)
                                                Node {
                                                    id: joint_228
                                                    objectName: "joint_228"
                                                    position: Qt.vector3d(0.0125356, -0.0772001, -0.0230515)
                                                    Node {
                                                        id: joint_235
                                                        objectName: "joint_235"
                                                        position: Qt.vector3d(0.0125904, -0.077217, -0.0230788)
                                                        Node {
                                                            id: joint_242
                                                            objectName: "joint_242"
                                                            position: Qt.vector3d(0.0126394, -0.0768859, -0.0240451)
                                                            Node {
                                                                id: joint_248
                                                                objectName: "joint_248"
                                                                position: Qt.vector3d(0.012675, -0.0765247, -0.0250719)
                                                                Node {
                                                                    id: joint_254
                                                                    objectName: "joint_254"
                                                                    position: Qt.vector3d(0.0126894, -0.0764525, -0.0252811)
                                                                    Node {
                                                                        id: joint_260
                                                                        objectName: "joint_260"
                                                                        position: Qt.vector3d(0.0126749, -0.076987, -0.023794)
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
                                        position: Qt.vector3d(0.13685, 0.315816, -0.222157)
                                        Node {
                                            id: joint_215
                                            objectName: "joint_215"
                                            position: Qt.vector3d(0.0320668, -0.0775585, -0.0289484)
                                            Node {
                                                id: joint_222
                                                objectName: "joint_222"
                                                position: Qt.vector3d(0.0321316, -0.0791558, -0.0223975)
                                                Node {
                                                    id: joint_229
                                                    objectName: "joint_229"
                                                    position: Qt.vector3d(0.0322108, -0.0798097, -0.0196094)
                                                    Node {
                                                        id: joint_236
                                                        objectName: "joint_236"
                                                        position: Qt.vector3d(0.0322931, -0.0798247, -0.0193866)
                                                        Node {
                                                            id: joint_243
                                                            objectName: "joint_243"
                                                            position: Qt.vector3d(0.0323667, -0.0795058, -0.0205317)
                                                            Node {
                                                                id: joint_249
                                                                objectName: "joint_249"
                                                                position: Qt.vector3d(0.0324201, -0.0791569, -0.021847)
                                                                Node {
                                                                    id: joint_255
                                                                    objectName: "joint_255"
                                                                    position: Qt.vector3d(0.0324416, -0.079083, -0.0221351)
                                                                    Node {
                                                                        id: joint_261
                                                                        objectName: "joint_261"
                                                                        position: Qt.vector3d(0.0324199, -0.0795886, -0.0201984)
                                                                    }
                                                                }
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
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(0.108747, 0.107971, 0.123598)
                                Node {
                                    id: joint_029
                                    objectName: "joint_029"
                                    position: Qt.vector3d(0.0206278, 0.00493268, 0.0474579)
                                }
                            }
                            Node {
                                id: joint_030
                                objectName: "joint_030"
                                position: Qt.vector3d(0.143459, 0.0690888, -0.155225)
                                Node {
                                    id: joint_031
                                    objectName: "joint_031"
                                    position: Qt.vector3d(0.0167103, 0.0310493, -0.0386245)
                                }
                            }
                            Node {
                                id: joint_032
                                objectName: "joint_032"
                                position: Qt.vector3d(-0.14346, 0.0690888, -0.155225)
                                Node {
                                    id: joint_033
                                    objectName: "joint_033"
                                    position: Qt.vector3d(-0.0167099, 0.0310493, -0.0386245)
                                }
                            }
                            Node {
                                id: joint_034
                                objectName: "joint_034"
                                position: Qt.vector3d(-0.108747, 0.107971, 0.123598)
                                Node {
                                    id: joint_035
                                    objectName: "joint_035"
                                    position: Qt.vector3d(-0.020633, 0.0049324, 0.0474581)
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: joint_151
                objectName: "joint_151"
                position: Qt.vector3d(-0.226353, 0, -0.0565123)
                Node {
                    id: joint_152
                    objectName: "joint_152"
                    position: Qt.vector3d(0, 0.185436, 0)
                    Node {
                        id: joint_153
                        objectName: "joint_153"
                        position: Qt.vector3d(-0.00603952, -0.153722, 0.221425)
                    }
                }
            }
            Node {
                id: joint_154
                objectName: "joint_154"
                position: Qt.vector3d(0.226353, 0, -0.0565123)
                Node {
                    id: joint_155
                    objectName: "joint_155"
                    position: Qt.vector3d(0, 0.185436, 0)
                    Node {
                        id: joint_156
                        objectName: "joint_156"
                        position: Qt.vector3d(0.00603952, -0.153722, 0.221425)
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
            skin: skin383
            materials: [
                part_0_material
            ]
            morphTargets: [
                talk_open_morphtarget311,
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
            skin: skin383
            materials: [
                part_1_material
            ]
            morphTargets: [
                talk_open_morphtarget,
                laugh_morphtarget321,
                smile_morphtarget322,
                talk_wide_morphtarget323,
                talk_round_morphtarget324
            ]
        }
        Model {
            id: cutout_2
            objectName: "cutout_2"
            source: "meshes/cutout_2_mesh.mesh"
            skin: skin383
            materials: [
                cutout_2_material
            ]
            morphTargets: [
                morphTarget,
                morphTarget330,
                morphTarget331,
                morphTarget332,
                morphTarget333
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin383
            materials: [
                part_3_material
            ]
            morphTargets: [
                morphTarget338,
                morphTarget339,
                morphTarget340,
                morphTarget341,
                morphTarget342
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin383
            materials: [
                part_4_material
            ]
            morphTargets: [
                talk_open_morphtarget347,
                laugh_morphtarget348,
                smile_morphtarget349,
                talk_wide_morphtarget350,
                talk_round_morphtarget351
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin383
            materials: [
                part_5_material
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin383
            materials: [
                part_7_material
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin383
            materials: [
                part_8_material
            ]
        }
        Model {
            id: part_9
            objectName: "part_9"
            source: "meshes/part_9_mesh.mesh"
            skin: skin383
            materials: [
                part_9_material
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin383
            materials: [
                part_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin383
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin383
            materials: [
                part_12_material
            ]
        }
    }

    // Animations:
}
