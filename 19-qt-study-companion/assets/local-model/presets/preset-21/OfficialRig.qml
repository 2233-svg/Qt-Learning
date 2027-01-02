// Generated locally from the supplied PMX. See the source model's notices.
import QtQuick
import QtQuick3D

Node {
    id: node

    Texture { id: skinRamp; source: "ramps/skin.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hairRamp; source: "ramps/hair.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: clothRamp; source: "ramps/cloth.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere0Texture; source: "layers/sphere_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere1Texture; source: "layers/sphere_01.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail0Texture; source: "layers/detail_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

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
    property real avatarCenter: 1.442123
    property real avatarHeight: 3.221713
    property real avatarWidth: 1.777494

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData469: "maps/textureData469.png"
    property url textureData475: "maps/textureData475.png"
    property url textureData497: "maps/textureData497.png"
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
        source: node.textureData469
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData475
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData497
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
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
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
        id: talk_open_morphtarget392
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget393
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget394
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget395
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget396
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
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget401
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget402
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget403
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget404
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget405
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget406
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget407
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget408
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget413
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget414
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget415
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget416
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget417
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget418
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget419
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget420
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_4_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget425
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget426
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget427
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget428
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget429
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget430
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget431
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget432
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
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget437
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget438
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget439
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget440
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget441
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget442
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget443
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget444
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
        baseColor: "#4dffffff"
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
        id: blink_morphtarget457
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget458
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget459
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget460
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget461
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget462
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget463
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget464
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_9_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.956, 0.955)
        shadowFloor: 0.785
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.026
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.966, 0.976, 1.000)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_10_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: blink_morphtarget377
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_11_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        sphereTexture: sphere1Texture
        sphereMode: 1.0
        sphereStrength: 0.600
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.988, 0.956, 0.955)
        shadowFloor: 0.785
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.026
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.966, 0.976, 1.000)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_15_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.045, 1.045, 1.060)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.085
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.980, 0.986, 1.000)
        roughnessValue: 0.599
    }
    MorphTarget {
        id: happy_eyes_morphtarget378
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget379
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.100, 1.100, 1.125)
        shadowFloor: 0.778
        specularAmount: 0.101
        rimAmount: 0.067
        colorContrast: 1.097
        colorSaturation: 1.110
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.950, 0.964, 1.000)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: hairRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.100, 1.100, 1.125)
        shadowFloor: 0.778
        specularAmount: 0.101
        rimAmount: 0.067
        colorContrast: 1.097
        colorSaturation: 1.110
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(0.720, 0.800, 1.000)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.950, 0.964, 1.000)
        roughnessValue: 0.420
    }
    Skin {
        id: skin506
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
            clavicle_r,
            joint_069,
            upper_arm_r,
            joint_071,
            joint_072,
            joint_073,
            joint_074,
            forearm_r,
            joint_076,
            joint_077,
            joint_078,
            joint_079,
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
            shoulder_helper_r,
            joint_097,
            elbow_helper_r,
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
            joint_143,
            joint_144,
            joint_145,
            joint_146,
            clavicle_l,
            joint_148,
            upper_arm_l,
            joint_150,
            joint_151,
            joint_152,
            joint_153,
            forearm_l,
            joint_155,
            joint_156,
            joint_157,
            joint_158,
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
            shoulder_helper_l,
            joint_176,
            elbow_helper_l,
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
            thigh_r,
            knee_r,
            ankle_r,
            joint_352,
            thigh_l,
            knee_l,
            ankle_l,
            joint_356,
            joint_357,
            joint_358,
            ankle_helper_l,
            knee_helper_l,
            joint_361,
            joint_362,
            ankle_helper_r,
            knee_helper_r,
            joint_365,
            joint_366,
            joint_367,
            joint_368
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.38477, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.41294, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.61758, 0, 0, 1, 0.0673212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.62936, 0, 0, 1, -0.0307058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.64121, 0, 0, 1, -0.0337464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.79819, 0, 0, 1, -0.0491196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.96506, 0, 0, 1, -0.0540982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.30309, 0, 0, 1, 0.0414375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.413, 0, 0, 1, 0.0354571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.8496, 0, 0, 1, -0.027539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 9.74103e-07, 0, 1, 0, -2.84943, 0, 0, 1, -0.140453, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0456804, 0, 1, 0, -2.51591, 0, 0, 1, -0.011854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0629518, 0, 1, 0, -2.52276, 0, 0, 1, -0.0838286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0456804, 0, 1, 0, -2.51591, 0, 0, 1, -0.011854, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0629518, 0, 1, 0, -2.52276, 0, 0, 1, -0.0838286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13673, 0, 1, 0, -1.54388, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13673, 0, 1, 0, -1.54388, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17345, 0, 1, 0, -0.883146, 0, 0, 1, -0.0449554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2105, 0, 1, 0, -0.198492, 0, 0, 1, 0.0156008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211266, 0, 1, 0, -0.053166, 0, 0, 1, -0.148338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13673, 0, 1, 0, -1.54388, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13673, 0, 1, 0, -1.54388, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17345, 0, 1, 0, -0.883146, 0, 0, 1, -0.0449571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2105, 0, 1, 0, -0.198492, 0, 0, 1, 0.0156008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211266, 0, 1, 0, -0.053166, 0, 0, 1, -0.148338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132679, 0, 1, 0, -1.59516, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132673, 0, 1, 0, -1.59516, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13925, 0, 1, 0, -1.46439, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13925, 0, 1, 0, -1.46439, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131823, 0, 1, 0, -1.80726, 0, 0, 1, -0.136586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195275, 0, 1, 0, -1.75304, 0, 0, 1, -0.0964036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0965625, 0, 1, 0, -1.81879, 0, 0, 1, 0.0631768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161505, 0, 1, 0, -1.74751, 0, 0, 1, 0.0600393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219102, 0, 1, 0, -1.72359, 0, 0, 1, -0.00399246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131823, 0, 1, 0, -1.80726, 0, 0, 1, -0.136586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195275, 0, 1, 0, -1.75304, 0, 0, 1, -0.0964036, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0965625, 0, 1, 0, -1.81879, 0, 0, 1, 0.0631768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161505, 0, 1, 0, -1.74751, 0, 0, 1, 0.0600393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219102, 0, 1, 0, -1.72359, 0, 0, 1, -0.00399246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.70608, 0, 0, 1, 0.131771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00999286, 0, 1, 0, -1.75152, 0, 0, 1, 0.223423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00999286, 0, 1, 0, -1.80452, 0, 0, 1, 0.299853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.84555, 0, 0, 1, -0.186839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.78854, 0, 0, 1, -0.190759, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.70633, 0, 0, 1, -0.194386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.57642, 0, 0, 1, -0.199595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.44652, 0, 0, 1, -0.205207, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.31661, 0, 0, 1, -0.21033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.8732, 0, 0, 1, 0.0992411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.93118, 0, 0, 1, 0.152909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.05892, 0, 0, 1, 0.175336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1164, 0, 1, 0, -1.89691, 0, 0, 1, 0.0931232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161407, 0, 1, 0, -1.82502, 0, 0, 1, 0.129104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161407, 0, 1, 0, -1.82502, 0, 0, 1, 0.188612, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187848, 0, 1, 0, -1.89839, 0, 0, 1, 0.188612, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187848, 0, 1, 0, -1.89839, 0, 0, 1, 0.129104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100248, 0, 1, 0, -1.77785, 0, 0, 1, 0.144857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122716, 0, 1, 0, -1.6685, 0, 0, 1, 0.210941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1164, 0, 1, 0, -1.89691, 0, 0, 1, 0.0931232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161407, 0, 1, 0, -1.82502, 0, 0, 1, 0.129104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161407, 0, 1, 0, -1.82502, 0, 0, 1, 0.188612, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187848, 0, 1, 0, -1.89839, 0, 0, 1, 0.188612, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187848, 0, 1, 0, -1.89839, 0, 0, 1, 0.129104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100248, 0, 1, 0, -1.77785, 0, 0, 1, 0.144857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.122716, 0, 1, 0, -1.6685, 0, 0, 1, 0.210939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.25187, 0, 0, 1, 0.0494107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.25187, 0, 0, 1, 0.0494107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.20886, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.20886, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.353846, 0, 1, 0, -2.06194, 0, 0, 1, 0.0546834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.269819, 0, 1, 0, -2.1305, 0, 0, 1, 0.0531686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.329838, 0, 1, 0, -2.08153, 0, 0, 1, 0.0542506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.389857, 0, 1, 0, -2.03255, 0, 0, 1, 0.0553325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473883, 0, 1, 0, -1.96399, 0, 0, 1, 0.0550607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.641643, 0, 1, 0, -1.8271, 0, 0, 1, 0.0518207, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.57113, 0, 1, 0, -1.88464, 0, 0, 1, 0.0531826, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.634824, 0, 1, 0, -1.83266, 0, 0, 1, 0.0519524, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.698518, 0, 1, 0, -1.78069, 0, 0, 1, 0.0507223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753483, 0, 1, 0, -1.73583, 0, 0, 1, 0.0496607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.758937, 0, 1, 0, -1.71865, 0, 0, 1, 0.0319339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.790719, 0, 1, 0, -1.67362, 0, 0, 1, -0.00445535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.814955, 0, 1, 0, -1.64098, 0, 0, 1, -0.025272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.856961, 0, 1, 0, -1.66775, 0, 0, 1, 0.0177196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.89543, 0, 1, 0, -1.63035, 0, 0, 1, 0.0210214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.922556, 0, 1, 0, -1.61114, 0, 0, 1, 0.0228034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.858743, 0, 1, 0, -1.67217, 0, 0, 1, 0.0453089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.897797, 0, 1, 0, -1.63126, 0, 0, 1, 0.0463232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.932755, 0, 1, 0, -1.60876, 0, 0, 1, 0.0470143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.850437, 0, 1, 0, -1.67084, 0, 0, 1, 0.0714286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.88726, 0, 1, 0, -1.63293, 0, 0, 1, 0.0710844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.919423, 0, 1, 0, -1.61211, 0, 0, 1, 0.0711794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.832063, 0, 1, 0, -1.66646, 0, 0, 1, 0.0932625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.861258, 0, 1, 0, -1.63609, 0, 0, 1, 0.0928641, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.881554, 0, 1, 0, -1.62041, 0, 0, 1, 0.0927724, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.20886, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473883, 0, 1, 0, -1.96399, 0, 0, 1, 0.0550607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473882, 0, 1, 0, -1.96399, 0, 0, 1, 0.0550607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753483, 0, 1, 0, -1.73583, 0, 0, 1, 0.0496607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.22487, 0, 0, 1, -0.0769107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.035075, 0, 1, 0, -2.21041, 0, 0, 1, -0.110891, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.035075, 0, 1, 0, -2.21041, 0, 0, 1, -0.110893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.148048, 0, 1, 0, -2.68906, 0, 0, 1, 0.10572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130533, 0, 1, 0, -2.72178, 0, 0, 1, 0.0761455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113018, 0, 1, 0, -2.7545, 0, 0, 1, 0.0465714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0918902, 0, 1, 0, -2.78753, 0, 0, 1, 0.0201179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0707625, 0, 1, 0, -2.82056, 0, 0, 1, -0.00633571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.012025, 0, 1, 0, -2.73725, 0, 0, 1, -0.0660071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0391375, 0, 1, 0, -2.70408, 0, 0, 1, -0.139604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0345179, 0, 1, 0, -2.63064, 0, 0, 1, -0.175479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.71879, 0, 0, 1, -0.0897946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00265536, 0, 1, 0, -2.66965, 0, 0, 1, -0.140337, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00340714, 0, 1, 0, -2.60739, 0, 0, 1, -0.155191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0597464, 0, 1, 0, -2.62452, 0, 0, 1, -0.130248, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0677125, 0, 1, 0, -2.59138, 0, 0, 1, -0.121223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.05615, 0, 1, 0, -2.59074, 0, 0, 1, -0.134396, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0464357, 0, 1, 0, -2.66192, 0, 0, 1, -0.130341, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0590571, 0, 1, 0, -2.60661, 0, 0, 1, -0.135302, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0471964, 0, 1, 0, -2.60641, 0, 0, 1, -0.146787, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0579179, 0, 1, 0, -2.53913, 0, 0, 1, 0.113255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10655, 0, 1, 0, -2.45965, 0, 0, 1, 0.166814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170718, 0, 1, 0, -2.37791, 0, 0, 1, 0.21528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232088, 0, 1, 0, -2.37438, 0, 0, 1, 0.250566, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0579179, 0, 1, 0, -2.53913, 0, 0, 1, 0.113255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10655, 0, 1, 0, -2.45965, 0, 0, 1, 0.166814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17072, 0, 1, 0, -2.37791, 0, 0, 1, 0.21528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232088, 0, 1, 0, -2.37438, 0, 0, 1, 0.250564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115889, 0, 1, 0, -2.47901, 0, 0, 1, -0.0118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115889, 0, 1, 0, -2.47901, 0, 0, 1, -0.0118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0119911, 0, 1, 0, -2.41679, 0, 0, 1, -0.104414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0119911, 0, 1, 0, -2.41679, 0, 0, 1, -0.104414, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-06, 0, 1, 0, -2.41828, 0, 0, 1, -0.108027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.41354, 0, 0, 1, -0.0854571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.42541, 0, 0, 1, -0.0874054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0350179, 0, 1, 0, -2.55862, 0, 0, 1, -0.116346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0688, 0, 1, 0, -2.56202, 0, 0, 1, -0.107946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100318, 0, 1, 0, -2.54859, 0, 0, 1, -0.0915857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0350179, 0, 1, 0, -2.55862, 0, 0, 1, -0.116346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0688, 0, 1, 0, -2.56202, 0, 0, 1, -0.107946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100316, 0, 1, 0, -2.54859, 0, 0, 1, -0.0915857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14805, 0, 1, 0, -2.68906, 0, 0, 1, 0.105718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130534, 0, 1, 0, -2.72178, 0, 0, 1, 0.0761446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113018, 0, 1, 0, -2.7545, 0, 0, 1, 0.0465714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0918902, 0, 1, 0, -2.78753, 0, 0, 1, 0.0201179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0707625, 0, 1, 0, -2.82056, 0, 0, 1, -0.00633571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277339, 0, 1, 0, -2.25187, 0, 0, 1, 0.0494107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277339, 0, 1, 0, -2.25187, 0, 0, 1, 0.0494107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173789, 0, 1, 0, -2.20886, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173789, 0, 1, 0, -2.20886, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.353844, 0, 1, 0, -2.06194, 0, 0, 1, 0.0546869, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.269819, 0, 1, 0, -2.1305, 0, 0, 1, 0.0531705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.329837, 0, 1, 0, -2.08153, 0, 0, 1, 0.0542536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.389855, 0, 1, 0, -2.03256, 0, 0, 1, 0.0553367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473881, 0, 1, 0, -1.96399, 0, 0, 1, 0.0550839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.641642, 0, 1, 0, -1.8271, 0, 0, 1, 0.0518246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.571127, 0, 1, 0, -1.88464, 0, 0, 1, 0.0531946, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.634822, 0, 1, 0, -1.83266, 0, 0, 1, 0.0519571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.698516, 0, 1, 0, -1.78069, 0, 0, 1, 0.0507197, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753483, 0, 1, 0, -1.73583, 0, 0, 1, 0.0496518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.758935, 0, 1, 0, -1.71865, 0, 0, 1, 0.031925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.790715, 0, 1, 0, -1.67362, 0, 0, 1, -0.00446964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.814951, 0, 1, 0, -1.64099, 0, 0, 1, -0.0252905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.856959, 0, 1, 0, -1.66775, 0, 0, 1, 0.0177018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.895429, 0, 1, 0, -1.63036, 0, 0, 1, 0.0209983, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.922553, 0, 1, 0, -1.61114, 0, 0, 1, 0.0227764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.858743, 0, 1, 0, -1.67218, 0, 0, 1, 0.0452893, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.897797, 0, 1, 0, -1.63126, 0, 0, 1, 0.0462982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.932755, 0, 1, 0, -1.60876, 0, 0, 1, 0.0469875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.850437, 0, 1, 0, -1.67084, 0, 0, 1, 0.0714107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.887259, 0, 1, 0, -1.63293, 0, 0, 1, 0.0710613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.919423, 0, 1, 0, -1.61211, 0, 0, 1, 0.0711524, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.832065, 0, 1, 0, -1.66645, 0, 0, 1, 0.0932464, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.861259, 0, 1, 0, -1.63608, 0, 0, 1, 0.0928428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.881555, 0, 1, 0, -1.62041, 0, 0, 1, 0.092749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173789, 0, 1, 0, -2.20886, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473883, 0, 1, 0, -1.96399, 0, 0, 1, 0.0550839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473881, 0, 1, 0, -1.96399, 0, 0, 1, 0.0550839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753483, 0, 1, 0, -1.73583, 0, 0, 1, 0.0496518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2105, 0, 1, 0, 0, 0, 0, 1, 0.0156008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2105, 0, 1, 0, -0.198492, 0, 0, 1, 0.0156008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211266, 0, 1, 0, -0.0531659, 0, 0, 1, -0.148338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2105, 0, 1, 0, 0, 0, 0, 1, 0.0156008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2105, 0, 1, 0, -0.198492, 0, 0, 1, 0.0156008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211266, 0, 1, 0, -0.0531659, 0, 0, 1, -0.148338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.05552, 0, 0, 1, 0.0162791, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0775706, 0, 1, 0, -2.12763, 0, 0, 1, -0.0569291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0981439, 0, 1, 0, -2.13686, 0, 0, 1, -0.15403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0917097, 0, 1, 0, -2.01143, 0, 0, 1, -0.181874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0807317, 0, 1, 0, -1.99642, 0, 0, 1, -0.0449884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0920444, 0, 1, 0, -2.01142, 0, 0, 1, -0.181065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0775706, 0, 1, 0, -2.12763, 0, 0, 1, -0.0569291, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0981439, 0, 1, 0, -2.13686, 0, 0, 1, -0.15403, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0917098, 0, 1, 0, -2.01143, 0, 0, 1, -0.181874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0807317, 0, 1, 0, -1.99642, 0, 0, 1, -0.0449884, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0920444, 0, 1, 0, -2.01142, 0, 0, 1, -0.181065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81421e-09, 0, 1, 0, -1.72855, 0, 0, 1, -0.18801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.092046, 0, 1, 0, -1.73188, 0, 0, 1, -0.170927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163005, 0, 1, 0, -1.74086, 0, 0, 1, -0.123547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196622, 0, 1, 0, -1.75284, 0, 0, 1, -0.0566241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.185195, 0, 1, 0, -1.76323, 0, 0, 1, 0.0059554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131342, 0, 1, 0, -1.77075, 0, 0, 1, 0.0555213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0474, 0, 1, 0, -1.77473, 0, 0, 1, 0.0835561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0474007, 0, 1, 0, -1.77473, 0, 0, 1, 0.083556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131342, 0, 1, 0, -1.77075, 0, 0, 1, 0.055521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.185195, 0, 1, 0, -1.76323, 0, 0, 1, 0.00595518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196622, 0, 1, 0, -1.75284, 0, 0, 1, -0.0566242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163005, 0, 1, 0, -1.74086, 0, 0, 1, -0.123547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0920458, 0, 1, 0, -1.73188, 0, 0, 1, -0.170928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81421e-09, 0, 1, 0, -1.65728, 0, 0, 1, -0.189254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10283, 0, 1, 0, -1.66135, 0, 0, 1, -0.170583, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182102, 0, 1, 0, -1.67216, 0, 0, 1, -0.118766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219657, 0, 1, 0, -1.68622, 0, 0, 1, -0.0454939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206892, 0, 1, 0, -1.69843, 0, 0, 1, 0.025648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146729, 0, 1, 0, -1.70703, 0, 0, 1, 0.082885, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0529532, 0, 1, 0, -1.71141, 0, 0, 1, 0.115289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0529539, 0, 1, 0, -1.71141, 0, 0, 1, 0.115289, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14673, 0, 1, 0, -1.70703, 0, 0, 1, 0.0828848, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206892, 0, 1, 0, -1.69843, 0, 0, 1, 0.0256477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219657, 0, 1, 0, -1.68622, 0, 0, 1, -0.0454941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182102, 0, 1, 0, -1.67216, 0, 0, 1, -0.118766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10283, 0, 1, 0, -1.66135, 0, 0, 1, -0.170584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81421e-09, 0, 1, 0, -1.58602, 0, 0, 1, -0.190498, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113613, 0, 1, 0, -1.59087, 0, 0, 1, -0.170249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201199, 0, 1, 0, -1.60359, 0, 0, 1, -0.114008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.242693, 0, 1, 0, -1.61966, 0, 0, 1, -0.0343739, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228588, 0, 1, 0, -1.63339, 0, 0, 1, 0.0451774, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162117, 0, 1, 0, -1.64265, 0, 0, 1, 0.109933, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0585064, 0, 1, 0, -1.64714, 0, 0, 1, 0.146632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0585071, 0, 1, 0, -1.64714, 0, 0, 1, 0.146632, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162117, 0, 1, 0, -1.64265, 0, 0, 1, 0.109932, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228588, 0, 1, 0, -1.63339, 0, 0, 1, 0.0451772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.242693, 0, 1, 0, -1.61966, 0, 0, 1, -0.034374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201199, 0, 1, 0, -1.60359, 0, 0, 1, -0.114008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113613, 0, 1, 0, -1.59087, 0, 0, 1, -0.170249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81421e-09, 0, 1, 0, -1.51476, 0, 0, 1, -0.191742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124397, 0, 1, 0, -1.52044, 0, 0, 1, -0.169921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220296, 0, 1, 0, -1.53511, 0, 0, 1, -0.109266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265728, 0, 1, 0, -1.55314, 0, 0, 1, -0.0232607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.250285, 0, 1, 0, -1.56797, 0, 0, 1, 0.0635601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177504, 0, 1, 0, -1.57734, 0, 0, 1, 0.134578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0640596, 0, 1, 0, -1.58157, 0, 0, 1, 0.174873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0640603, 0, 1, 0, -1.58157, 0, 0, 1, 0.174873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177505, 0, 1, 0, -1.57734, 0, 0, 1, 0.134578, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.250285, 0, 1, 0, -1.56797, 0, 0, 1, 0.0635599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265728, 0, 1, 0, -1.55314, 0, 0, 1, -0.0232608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220296, 0, 1, 0, -1.53511, 0, 0, 1, -0.109266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124397, 0, 1, 0, -1.52044, 0, 0, 1, -0.169921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81421e-09, 0, 1, 0, -1.44349, 0, 0, 1, -0.192986, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135181, 0, 1, 0, -1.45002, 0, 0, 1, -0.169597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239393, 0, 1, 0, -1.4667, 0, 0, 1, -0.104533, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.288763, 0, 1, 0, -1.48665, 0, 0, 1, -0.0121513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.271981, 0, 1, 0, -1.50219, 0, 0, 1, 0.0806174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192892, 0, 1, 0, -1.5112, 0, 0, 1, 0.156437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0696128, 0, 1, 0, -1.51487, 0, 0, 1, 0.199507, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0696136, 0, 1, 0, -1.51487, 0, 0, 1, 0.199507, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192892, 0, 1, 0, -1.5112, 0, 0, 1, 0.156437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.271982, 0, 1, 0, -1.50219, 0, 0, 1, 0.0806171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.288763, 0, 1, 0, -1.48665, 0, 0, 1, -0.0121514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239393, 0, 1, 0, -1.4667, 0, 0, 1, -0.104533, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135181, 0, 1, 0, -1.45002, 0, 0, 1, -0.169597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81421e-09, 0, 1, 0, -1.37223, 0, 0, 1, -0.19423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145964, 0, 1, 0, -1.37962, 0, 0, 1, -0.169274, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.25849, 0, 1, 0, -1.39831, 0, 0, 1, -0.0998027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.311799, 0, 1, 0, -1.42017, 0, 0, 1, -0.00104298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.293678, 0, 1, 0, -1.43623, 0, 0, 1, 0.096976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.208279, 0, 1, 0, -1.44467, 0, 0, 1, 0.176824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.075166, 0, 1, 0, -1.44763, 0, 0, 1, 0.222235, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0751668, 0, 1, 0, -1.44763, 0, 0, 1, 0.222234, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20828, 0, 1, 0, -1.44467, 0, 0, 1, 0.176824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.293678, 0, 1, 0, -1.43623, 0, 0, 1, 0.0969757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.311799, 0, 1, 0, -1.42017, 0, 0, 1, -0.00104313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25849, 0, 1, 0, -1.39831, 0, 0, 1, -0.099803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145964, 0, 1, 0, -1.37962, 0, 0, 1, -0.169274, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.81421e-09, 0, 1, 0, -1.30097, 0, 0, 1, -0.195474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156748, 0, 1, 0, -1.30921, 0, 0, 1, -0.168949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.277587, 0, 1, 0, -1.3299, 0, 0, 1, -0.0950685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.334834, 0, 1, 0, -1.35368, 0, 0, 1, 0.0100669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.315375, 0, 1, 0, -1.37046, 0, 0, 1, 0.114068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.223667, 0, 1, 0, -1.37854, 0, 0, 1, 0.198755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0807192, 0, 1, 0, -1.38094, 0, 0, 1, 0.246961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.08072, 0, 1, 0, -1.38094, 0, 0, 1, 0.246961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.223667, 0, 1, 0, -1.37854, 0, 0, 1, 0.198754, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.315375, 0, 1, 0, -1.37046, 0, 0, 1, 0.114068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.334834, 0, 1, 0, -1.35368, 0, 0, 1, 0.0100668, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.277587, 0, 1, 0, -1.3299, 0, 0, 1, -0.0950688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156748, 0, 1, 0, -1.30921, 0, 0, 1, -0.16895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00227946, 0, 1, 0, -2.63852, 0, 0, 1, -0.132911, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0430902, 0, 1, 0, -2.63422, 0, 0, 1, -0.124989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0597464, 0, 1, 0, -2.59952, 0, 0, 1, -0.131467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00303125, 0, 1, 0, -2.57626, 0, 0, 1, -0.158749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112916, 0, 1, 0, -2.45046, 0, 0, 1, -0.00366377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112916, 0, 1, 0, -2.45046, 0, 0, 1, -0.00366377, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0545552, 0, 1, 0, -2.57866, 0, 0, 1, -0.150688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0643356, 0, 1, 0, -2.57895, 0, 0, 1, -0.144945, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0635372, 0, 1, 0, -2.56854, 0, 0, 1, -0.140615, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0718741, 0, 1, 0, -2.56878, 0, 0, 1, -0.126977, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0452321, 0, 1, 0, -2.59392, 0, 0, 1, -0.17905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0476068, 0, 1, 0, -2.496, 0, 0, 1, -0.0738328, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0918902, 0, 1, 0, -2.78753, 0, 0, 1, 0.0201179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130624, 0, 1, 0, -2.72697, 0, 0, 1, 0.0686161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170532, 0, 1, 0, -2.66458, 0, 0, 1, 0.118584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188593, 0, 1, 0, -2.61331, 0, 0, 1, 0.174178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213027, 0, 1, 0, -2.56767, 0, 0, 1, 0.215436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0918902, 0, 1, 0, -2.78753, 0, 0, 1, 0.0201179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.130624, 0, 1, 0, -2.72697, 0, 0, 1, 0.0686161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170532, 0, 1, 0, -2.66458, 0, 0, 1, 0.118584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188596, 0, 1, 0, -2.61331, 0, 0, 1, 0.174174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213032, 0, 1, 0, -2.56767, 0, 0, 1, 0.215431, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143231, 0, 1, 0, -2.37155, 0, 0, 1, 0.209742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.168636, 0, 1, 0, -2.32418, 0, 0, 1, 0.238732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194041, 0, 1, 0, -2.27682, 0, 0, 1, 0.267722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219446, 0, 1, 0, -2.22945, 0, 0, 1, 0.296713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.244851, 0, 1, 0, -2.18209, 0, 0, 1, 0.325703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.270256, 0, 1, 0, -2.13472, 0, 0, 1, 0.354693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295661, 0, 1, 0, -2.08736, 0, 0, 1, 0.383683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.321066, 0, 1, 0, -2.03999, 0, 0, 1, 0.412673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.346471, 0, 1, 0, -1.99263, 0, 0, 1, 0.441663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.371876, 0, 1, 0, -1.94527, 0, 0, 1, 0.470653, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.397281, 0, 1, 0, -1.8979, 0, 0, 1, 0.499643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.422686, 0, 1, 0, -1.85054, 0, 0, 1, 0.528633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448091, 0, 1, 0, -1.80317, 0, 0, 1, 0.557623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.473496, 0, 1, 0, -1.75581, 0, 0, 1, 0.586613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.498901, 0, 1, 0, -1.70844, 0, 0, 1, 0.615603, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.524306, 0, 1, 0, -1.66108, 0, 0, 1, 0.644594, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.549711, 0, 1, 0, -1.61372, 0, 0, 1, 0.673584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.575116, 0, 1, 0, -1.56635, 0, 0, 1, 0.702574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.600521, 0, 1, 0, -1.51899, 0, 0, 1, 0.731564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143231, 0, 1, 0, -2.37155, 0, 0, 1, 0.209742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.168636, 0, 1, 0, -2.32418, 0, 0, 1, 0.238732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194041, 0, 1, 0, -2.27682, 0, 0, 1, 0.267722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219446, 0, 1, 0, -2.22945, 0, 0, 1, 0.296713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.244851, 0, 1, 0, -2.18209, 0, 0, 1, 0.325703, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.270256, 0, 1, 0, -2.13472, 0, 0, 1, 0.354693, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295661, 0, 1, 0, -2.08736, 0, 0, 1, 0.383683, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.321066, 0, 1, 0, -2.03999, 0, 0, 1, 0.412673, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.346471, 0, 1, 0, -1.99263, 0, 0, 1, 0.441663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.371876, 0, 1, 0, -1.94527, 0, 0, 1, 0.470653, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.397281, 0, 1, 0, -1.8979, 0, 0, 1, 0.499643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.422686, 0, 1, 0, -1.85054, 0, 0, 1, 0.528633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.448091, 0, 1, 0, -1.80317, 0, 0, 1, 0.557623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.473496, 0, 1, 0, -1.75581, 0, 0, 1, 0.586613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.498901, 0, 1, 0, -1.70844, 0, 0, 1, 0.615603, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.524306, 0, 1, 0, -1.66108, 0, 0, 1, 0.644594, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.549711, 0, 1, 0, -1.61372, 0, 0, 1, 0.673584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.575116, 0, 1, 0, -1.56635, 0, 0, 1, 0.702574, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.600521, 0, 1, 0, -1.51899, 0, 0, 1, 0.731564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00999286, 0, 1, 0, -1.72501, 0, 0, 1, 0.185208, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0183202, 0, 1, 0, -1.62277, 0, 0, 1, -0.0362572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13673, 0, 1, 0, -1.54388, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17345, 0, 1, 0, -0.883146, 0, 0, 1, -0.0449571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2105, 0, 1, 0, -0.198492, 0, 0, 1, 0.0156008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.21101, 0, 1, 0, -0.029485, 0, 0, 1, -0.111306, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13673, 0, 1, 0, -1.54388, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17345, 0, 1, 0, -0.883146, 0, 0, 1, -0.0449554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2105, 0, 1, 0, -0.198492, 0, 0, 1, 0.0156008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21101, 0, 1, 0, -0.029485, 0, 0, 1, -0.111306, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175314, 0, 1, 0, -1.094, 0, 0, 1, -0.0347571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215998, 0, 1, 0, -0.661343, 0, 0, 1, 0.00736214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210502, 0, 1, 0, -0.198492, 0, 0, 1, 0.015599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17345, 0, 1, 0, -0.883146, 0, 0, 1, -0.0449554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175307, 0, 1, 0, -1.094, 0, 0, 1, -0.0347589, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215998, 0, 1, 0, -0.661343, 0, 0, 1, 0.00736214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210502, 0, 1, 0, -0.198492, 0, 0, 1, 0.015599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17345, 0, 1, 0, -0.883145, 0, 0, 1, -0.0449571, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215998, 0, 1, 0, -0.640318, 0, 0, 1, -0.000892411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175307, 0, 1, 0, -1.07257, 0, 0, 1, -0.0419018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215998, 0, 1, 0, -0.640317, 0, 0, 1, -0.000892409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175314, 0, 1, 0, -1.07257, 0, 0, 1, -0.0419, 0, 0, 0, 1)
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
                position: Qt.vector3d(0, 1.38477, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0281715, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.204641, -0.0673212)
                        Node {
                            id: joint_005
                            objectName: "joint_005"
                            position: Qt.vector3d(0, 0.0117769, 0.098027)
                            Node {
                                id: joint_017
                                objectName: "joint_017"
                                position: Qt.vector3d(0.13673, -0.0854846, -0.0169844)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0367196, -0.660731, 0.0312339)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.03705, -0.684655, -0.0605561)
                                            Node {
                                                id: joint_021
                                                objectName: "joint_021"
                                                position: Qt.vector3d(0.000765647, -0.145326, 0.163939)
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
                                        position: Qt.vector3d(0.0367196, -0.660731, 0.0312339)
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.03705, -0.684655, -0.0605561)
                                            Node {
                                                id: joint_356
                                                objectName: "joint_356"
                                                position: Qt.vector3d(0.000510437, -0.169007, 0.126907)
                                            }
                                        }
                                        Node {
                                            id: joint_358
                                            objectName: "joint_358"
                                            position: Qt.vector3d(0.0425481, -0.221804, -0.0523175)
                                            Node {
                                                id: joint_367
                                                objectName: "joint_367"
                                                position: Qt.vector3d(0, -0.0210253, 0.00825455)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0370519, -0.684655, -0.0605543)
                                        }
                                    }
                                    Node {
                                        id: joint_357
                                        objectName: "joint_357"
                                        position: Qt.vector3d(0.0385839, -0.449879, 0.0210357)
                                        Node {
                                            id: joint_368
                                            objectName: "joint_368"
                                            position: Qt.vector3d(0, -0.0214285, 0.00714286)
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0367196, -0.660731, 0.0312339)
                                    }
                                }
                            }
                            Node {
                                id: joint_022
                                objectName: "joint_022"
                                position: Qt.vector3d(-0.13673, -0.0854846, -0.0169844)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0367196, -0.660731, 0.0312357)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.03705, -0.684655, -0.0605579)
                                            Node {
                                                id: joint_026
                                                objectName: "joint_026"
                                                position: Qt.vector3d(-0.000765647, -0.145326, 0.163939)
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
                                        position: Qt.vector3d(-0.0367196, -0.660731, 0.0312357)
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.03705, -0.684655, -0.0605579)
                                            Node {
                                                id: joint_352
                                                objectName: "joint_352"
                                                position: Qt.vector3d(-0.000510437, -0.169007, 0.126907)
                                            }
                                        }
                                        Node {
                                            id: joint_362
                                            objectName: "joint_362"
                                            position: Qt.vector3d(-0.0425481, -0.221803, -0.0523193)
                                            Node {
                                                id: joint_365
                                                objectName: "joint_365"
                                                position: Qt.vector3d(0, -0.0210254, 0.00825455)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0370519, -0.684655, -0.0605561)
                                        }
                                        Node {
                                            id: knee_helper_r
                                            objectName: "knee_helper_r"
                                            position: Qt.vector3d(0, -1.70299e-06, -8.9407e-08)
                                        }
                                    }
                                    Node {
                                        id: joint_361
                                        objectName: "joint_361"
                                        position: Qt.vector3d(-0.0385768, -0.449879, 0.0210375)
                                        Node {
                                            id: joint_366
                                            objectName: "joint_366"
                                            position: Qt.vector3d(0, -0.0214285, 0.00714286)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_027
                                objectName: "joint_027"
                                position: Qt.vector3d(0.132679, -0.0342065, -0.151979)
                            }
                            Node {
                                id: joint_028
                                objectName: "joint_028"
                                position: Qt.vector3d(-0.132673, -0.0342065, -0.151979)
                            }
                            Node {
                                id: joint_029
                                objectName: "joint_029"
                                position: Qt.vector3d(0.13925, -0.164969, -0.155327)
                            }
                            Node {
                                id: joint_030
                                objectName: "joint_030"
                                position: Qt.vector3d(-0.13925, -0.164969, -0.155327)
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
                            position: Qt.vector3d(0, 0.0236236, 0.101068)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(0, 0.156986, 0.0153732)
                                Node {
                                    id: joint_008
                                    objectName: "joint_008"
                                    position: Qt.vector3d(0, 0.166863, 0.00497857)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(0, 0.338034, -0.0955357)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(0, 0.109913, 0.00598036)
                                            Node {
                                                id: joint_011
                                                objectName: "joint_011"
                                                position: Qt.vector3d(0, 0.436595, 0.0629961)
                                                Node {
                                                    id: joint_012
                                                    objectName: "joint_012"
                                                    position: Qt.vector3d(-9.74103e-07, -0.000167574, 0.112914)
                                                }
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0456804, 0.102903, 0.0473111)
                                                Node {
                                                    id: joint_014
                                                    objectName: "joint_014"
                                                    position: Qt.vector3d(0.0172714, 0.00684983, 0.0719746)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0456804, 0.102907, 0.0473111)
                                                Node {
                                                    id: joint_016
                                                    objectName: "joint_016"
                                                    position: Qt.vector3d(-0.0172714, 0.00684629, 0.0719746)
                                                }
                                            }
                                            Node {
                                                id: joint_103
                                                objectName: "joint_103"
                                                position: Qt.vector3d(-0.148048, 0.276051, -0.0702625)
                                                Node {
                                                    id: joint_104
                                                    objectName: "joint_104"
                                                    position: Qt.vector3d(0.0175152, 0.0327206, 0.0295741)
                                                    Node {
                                                        id: joint_105
                                                        objectName: "joint_105"
                                                        position: Qt.vector3d(0.0175152, 0.0327203, 0.0295741)
                                                        Node {
                                                            id: joint_106
                                                            objectName: "joint_106"
                                                            position: Qt.vector3d(0.0211277, 0.0330304, 0.0264536)
                                                            Node {
                                                                id: joint_107
                                                                objectName: "joint_107"
                                                                position: Qt.vector3d(0.0211277, 0.0330304, 0.0264536)
                                                                Node {
                                                                    id: joint_299
                                                                    objectName: "joint_299"
                                                                    position: Qt.vector3d(-0.0211277, -0.0330304, -0.0264536)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_300
                                                                objectName: "joint_300"
                                                                position: Qt.vector3d(-0.0387341, -0.0605556, -0.0484982)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_301
                                                            objectName: "joint_301"
                                                            position: Qt.vector3d(-0.0575142, -0.089916, -0.0720125)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_302
                                                        objectName: "joint_302"
                                                        position: Qt.vector3d(-0.0580596, -0.108462, -0.0980327)
                                                    }
                                                }
                                                Node {
                                                    id: joint_303
                                                    objectName: "joint_303"
                                                    position: Qt.vector3d(-0.0649792, -0.121389, -0.109716)
                                                }
                                            }
                                            Node {
                                                id: joint_108
                                                objectName: "joint_108"
                                                position: Qt.vector3d(-0.012025, 0.324246, 0.101464)
                                                Node {
                                                    id: joint_109
                                                    objectName: "joint_109"
                                                    position: Qt.vector3d(-0.0271125, -0.0331699, 0.0735964)
                                                    Node {
                                                        id: joint_110
                                                        objectName: "joint_110"
                                                        position: Qt.vector3d(0.00461964, -0.0734389, 0.035875)
                                                        Node {
                                                            id: joint_297
                                                            objectName: "joint_297"
                                                            position: Qt.vector3d(-0.0107143, -0.0367197, 0.00357144)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_298
                                                        objectName: "joint_298"
                                                        position: Qt.vector3d(-0.00846935, -0.208076, -0.0657707)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                                position: Qt.vector3d(0, 0.30579, 0.125252)
                                                Node {
                                                    id: joint_112
                                                    objectName: "joint_112"
                                                    position: Qt.vector3d(-0.00265536, -0.0491434, 0.0505428)
                                                    Node {
                                                        id: joint_113
                                                        objectName: "joint_113"
                                                        position: Qt.vector3d(-0.000751786, -0.0622635, 0.0148536)
                                                        Node {
                                                            id: joint_290
                                                            objectName: "joint_290"
                                                            position: Qt.vector3d(0.000375893, -0.0311317, 0.00355833)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_114
                                                        objectName: "joint_114"
                                                        position: Qt.vector3d(-0.0570911, -0.0451268, -0.0100893)
                                                        Node {
                                                            id: joint_115
                                                            objectName: "joint_115"
                                                            position: Qt.vector3d(-0.00796607, -0.0331473, -0.00902499)
                                                            Node {
                                                                id: joint_296
                                                                objectName: "joint_296"
                                                                position: Qt.vector3d(-0.00416161, -0.0225977, 0.00575387)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_116
                                                            objectName: "joint_116"
                                                            position: Qt.vector3d(0.00359643, -0.0337813, 0.00414823)
                                                            Node {
                                                                id: joint_295
                                                                objectName: "joint_295"
                                                                position: Qt.vector3d(-0.00738724, -0.0222026, 0.00621825)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_289
                                                            objectName: "joint_289"
                                                            position: Qt.vector3d(0, -0.0249999, 0.0012192)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_287
                                                        objectName: "joint_287"
                                                        position: Qt.vector3d(0.000375893, -0.0311309, -0.00742684)
                                                    }
                                                }
                                                Node {
                                                    id: joint_117
                                                    objectName: "joint_117"
                                                    position: Qt.vector3d(0.0464357, -0.0568728, 0.0405464)
                                                    Node {
                                                        id: joint_118
                                                        objectName: "joint_118"
                                                        position: Qt.vector3d(0.0126214, -0.0553161, 0.00496072)
                                                        Node {
                                                            id: joint_294
                                                            objectName: "joint_294"
                                                            position: Qt.vector3d(0.00527846, -0.0276582, 0.0096429)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_119
                                                        objectName: "joint_119"
                                                        position: Qt.vector3d(0.000760713, -0.055509, 0.0164464)
                                                        Node {
                                                            id: joint_293
                                                            objectName: "joint_293"
                                                            position: Qt.vector3d(0.00735874, -0.0277546, 0.00390005)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_288
                                                        objectName: "joint_288"
                                                        position: Qt.vector3d(-0.00334555, -0.0277059, -0.00535177)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_120
                                                objectName: "joint_120"
                                                position: Qt.vector3d(-0.0579179, 0.126126, -0.0777982)
                                                Node {
                                                    id: joint_121
                                                    objectName: "joint_121"
                                                    position: Qt.vector3d(-0.0486321, -0.0794814, -0.0535589)
                                                    Node {
                                                        id: joint_122
                                                        objectName: "joint_122"
                                                        position: Qt.vector3d(-0.0641678, -0.0817397, -0.0484661)
                                                        Node {
                                                            id: joint_123
                                                            objectName: "joint_123"
                                                            position: Qt.vector3d(-0.0613697, -0.0035305, -0.0352857)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_328
                                                        objectName: "joint_328"
                                                        position: Qt.vector3d(-0.036681, -0.0881015, -0.042928)
                                                        Node {
                                                            id: joint_329
                                                            objectName: "joint_329"
                                                            position: Qt.vector3d(-0.0254049, -0.0473649, -0.0289901)
                                                            Node {
                                                                id: joint_330
                                                                objectName: "joint_330"
                                                                position: Qt.vector3d(-0.025405, -0.0473646, -0.0289901)
                                                                Node {
                                                                    id: joint_331
                                                                    objectName: "joint_331"
                                                                    position: Qt.vector3d(-0.025405, -0.0473646, -0.0289901)
                                                                    Node {
                                                                        id: joint_332
                                                                        objectName: "joint_332"
                                                                        position: Qt.vector3d(-0.025405, -0.0473646, -0.0289901)
                                                                        Node {
                                                                            id: joint_333
                                                                            objectName: "joint_333"
                                                                            position: Qt.vector3d(-0.025405, -0.0473645, -0.0289901)
                                                                            Node {
                                                                                id: joint_334
                                                                                objectName: "joint_334"
                                                                                position: Qt.vector3d(-0.025405, -0.0473645, -0.0289901)
                                                                                Node {
                                                                                    id: joint_335
                                                                                    objectName: "joint_335"
                                                                                    position: Qt.vector3d(-0.025405, -0.0473645, -0.0289901)
                                                                                    Node {
                                                                                        id: joint_336
                                                                                        objectName: "joint_336"
                                                                                        position: Qt.vector3d(-0.025405, -0.0473645, -0.0289901)
                                                                                        Node {
                                                                                            id: joint_337
                                                                                            objectName: "joint_337"
                                                                                            position: Qt.vector3d(-0.025405, -0.0473646, -0.0289901)
                                                                                            Node {
                                                                                                id: joint_338
                                                                                                objectName: "joint_338"
                                                                                                position: Qt.vector3d(-0.025405, -0.0473644, -0.0289901)
                                                                                                Node {
                                                                                                    id: joint_339
                                                                                                    objectName: "joint_339"
                                                                                                    position: Qt.vector3d(-0.0254049, -0.0473644, -0.02899)
                                                                                                    Node {
                                                                                                        id: joint_340
                                                                                                        objectName: "joint_340"
                                                                                                        position: Qt.vector3d(-0.025405, -0.0473642, -0.0289901)
                                                                                                        Node {
                                                                                                            id: joint_341
                                                                                                            objectName: "joint_341"
                                                                                                            position: Qt.vector3d(-0.0254049, -0.0473644, -0.02899)
                                                                                                            Node {
                                                                                                                id: joint_342
                                                                                                                objectName: "joint_342"
                                                                                                                position: Qt.vector3d(-0.0254049, -0.0473644, -0.02899)
                                                                                                                Node {
                                                                                                                    id: joint_343
                                                                                                                    objectName: "joint_343"
                                                                                                                    position: Qt.vector3d(-0.0254049, -0.0473644, -0.0289901)
                                                                                                                    Node {
                                                                                                                        id: joint_344
                                                                                                                        objectName: "joint_344"
                                                                                                                        position: Qt.vector3d(-0.025405, -0.0473644, -0.0289901)
                                                                                                                        Node {
                                                                                                                            id: joint_345
                                                                                                                            objectName: "joint_345"
                                                                                                                            position: Qt.vector3d(-0.025405, -0.0473645, -0.02899)
                                                                                                                            Node {
                                                                                                                                id: joint_346
                                                                                                                                objectName: "joint_346"
                                                                                                                                position: Qt.vector3d(-0.0254049, -0.0473648, -0.0289901)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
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
                                                id: joint_124
                                                objectName: "joint_124"
                                                position: Qt.vector3d(0.0579179, 0.126126, -0.0777982)
                                                Node {
                                                    id: joint_125
                                                    objectName: "joint_125"
                                                    position: Qt.vector3d(0.0486321, -0.0794814, -0.0535589)
                                                    Node {
                                                        id: joint_126
                                                        objectName: "joint_126"
                                                        position: Qt.vector3d(0.0641696, -0.0817381, -0.0484661)
                                                        Node {
                                                            id: joint_127
                                                            objectName: "joint_127"
                                                            position: Qt.vector3d(0.0613679, -0.00353023, -0.0352839)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_309
                                                        objectName: "joint_309"
                                                        position: Qt.vector3d(0.036681, -0.0881021, -0.042928)
                                                        Node {
                                                            id: joint_310
                                                            objectName: "joint_310"
                                                            position: Qt.vector3d(0.025405, -0.0473644, -0.0289901)
                                                            Node {
                                                                id: joint_311
                                                                objectName: "joint_311"
                                                                position: Qt.vector3d(0.025405, -0.0473646, -0.0289901)
                                                                Node {
                                                                    id: joint_312
                                                                    objectName: "joint_312"
                                                                    position: Qt.vector3d(0.025405, -0.0473646, -0.0289901)
                                                                    Node {
                                                                        id: joint_313
                                                                        objectName: "joint_313"
                                                                        position: Qt.vector3d(0.025405, -0.0473646, -0.0289901)
                                                                        Node {
                                                                            id: joint_314
                                                                            objectName: "joint_314"
                                                                            position: Qt.vector3d(0.025405, -0.0473645, -0.0289901)
                                                                            Node {
                                                                                id: joint_315
                                                                                objectName: "joint_315"
                                                                                position: Qt.vector3d(0.025405, -0.0473645, -0.0289901)
                                                                                Node {
                                                                                    id: joint_316
                                                                                    objectName: "joint_316"
                                                                                    position: Qt.vector3d(0.025405, -0.0473645, -0.0289901)
                                                                                    Node {
                                                                                        id: joint_317
                                                                                        objectName: "joint_317"
                                                                                        position: Qt.vector3d(0.025405, -0.0473645, -0.0289901)
                                                                                        Node {
                                                                                            id: joint_318
                                                                                            objectName: "joint_318"
                                                                                            position: Qt.vector3d(0.025405, -0.0473646, -0.0289901)
                                                                                            Node {
                                                                                                id: joint_319
                                                                                                objectName: "joint_319"
                                                                                                position: Qt.vector3d(0.025405, -0.0473644, -0.0289901)
                                                                                                Node {
                                                                                                    id: joint_320
                                                                                                    objectName: "joint_320"
                                                                                                    position: Qt.vector3d(0.0254049, -0.0473644, -0.02899)
                                                                                                    Node {
                                                                                                        id: joint_321
                                                                                                        objectName: "joint_321"
                                                                                                        position: Qt.vector3d(0.025405, -0.0473642, -0.0289901)
                                                                                                        Node {
                                                                                                            id: joint_322
                                                                                                            objectName: "joint_322"
                                                                                                            position: Qt.vector3d(0.0254049, -0.0473644, -0.02899)
                                                                                                            Node {
                                                                                                                id: joint_323
                                                                                                                objectName: "joint_323"
                                                                                                                position: Qt.vector3d(0.0254049, -0.0473644, -0.02899)
                                                                                                                Node {
                                                                                                                    id: joint_324
                                                                                                                    objectName: "joint_324"
                                                                                                                    position: Qt.vector3d(0.0254049, -0.0473644, -0.0289901)
                                                                                                                    Node {
                                                                                                                        id: joint_325
                                                                                                                        objectName: "joint_325"
                                                                                                                        position: Qt.vector3d(0.025405, -0.0473644, -0.0289901)
                                                                                                                        Node {
                                                                                                                            id: joint_326
                                                                                                                            objectName: "joint_326"
                                                                                                                            position: Qt.vector3d(0.025405, -0.0473645, -0.02899)
                                                                                                                            Node {
                                                                                                                                id: joint_327
                                                                                                                                objectName: "joint_327"
                                                                                                                                position: Qt.vector3d(0.0254049, -0.0473648, -0.0289901)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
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
                                                id: joint_128
                                                objectName: "joint_128"
                                                position: Qt.vector3d(0.115889, 0.0660084, 0.0472571)
                                                Node {
                                                    id: joint_292
                                                    objectName: "joint_292"
                                                    position: Qt.vector3d(-0.00297299, -0.0285533, -0.00813623)
                                                }
                                            }
                                            Node {
                                                id: joint_129
                                                objectName: "joint_129"
                                                position: Qt.vector3d(-0.115889, 0.0660084, 0.0472571)
                                                Node {
                                                    id: joint_291
                                                    objectName: "joint_291"
                                                    position: Qt.vector3d(0.00297299, -0.0285533, -0.00813623)
                                                }
                                            }
                                            Node {
                                                id: joint_130
                                                objectName: "joint_130"
                                                position: Qt.vector3d(0.0119911, 0.00379045, 0.139871)
                                            }
                                            Node {
                                                id: joint_131
                                                objectName: "joint_131"
                                                position: Qt.vector3d(-0.0119911, 0.00379045, 0.139871)
                                            }
                                            Node {
                                                id: joint_132
                                                objectName: "joint_132"
                                                position: Qt.vector3d(1.78571e-06, 0.00527082, 0.143484)
                                            }
                                            Node {
                                                id: joint_133
                                                objectName: "joint_133"
                                                position: Qt.vector3d(0, 0.00053869, 0.120914)
                                            }
                                            Node {
                                                id: joint_134
                                                objectName: "joint_134"
                                                position: Qt.vector3d(0, 0.0124013, 0.122863)
                                            }
                                            Node {
                                                id: joint_135
                                                objectName: "joint_135"
                                                position: Qt.vector3d(0.0350179, 0.145614, 0.151804)
                                            }
                                            Node {
                                                id: joint_136
                                                objectName: "joint_136"
                                                position: Qt.vector3d(0.0688, 0.149017, 0.143404)
                                            }
                                            Node {
                                                id: joint_137
                                                objectName: "joint_137"
                                                position: Qt.vector3d(0.100318, 0.13559, 0.127043)
                                            }
                                            Node {
                                                id: joint_138
                                                objectName: "joint_138"
                                                position: Qt.vector3d(-0.0350179, 0.145614, 0.151804)
                                            }
                                            Node {
                                                id: joint_139
                                                objectName: "joint_139"
                                                position: Qt.vector3d(-0.0688, 0.149019, 0.143404)
                                            }
                                            Node {
                                                id: joint_140
                                                objectName: "joint_140"
                                                position: Qt.vector3d(-0.100316, 0.13559, 0.127043)
                                            }
                                            Node {
                                                id: joint_141
                                                objectName: "joint_141"
                                                position: Qt.vector3d(0.14805, 0.276051, -0.0702607)
                                                Node {
                                                    id: joint_142
                                                    objectName: "joint_142"
                                                    position: Qt.vector3d(-0.0175161, 0.0327206, 0.0295732)
                                                    Node {
                                                        id: joint_143
                                                        objectName: "joint_143"
                                                        position: Qt.vector3d(-0.0175161, 0.0327203, 0.0295732)
                                                        Node {
                                                            id: joint_144
                                                            objectName: "joint_144"
                                                            position: Qt.vector3d(-0.0211277, 0.0330304, 0.0264536)
                                                            Node {
                                                                id: joint_145
                                                                objectName: "joint_145"
                                                                position: Qt.vector3d(-0.0211277, 0.0330304, 0.0264536)
                                                                Node {
                                                                    id: joint_304
                                                                    objectName: "joint_304"
                                                                    position: Qt.vector3d(0.0211277, -0.0330304, -0.0264536)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_305
                                                                objectName: "joint_305"
                                                                position: Qt.vector3d(0.0387341, -0.0605556, -0.0484982)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_306
                                                            objectName: "joint_306"
                                                            position: Qt.vector3d(0.0575142, -0.089916, -0.0720125)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_307
                                                        objectName: "joint_307"
                                                        position: Qt.vector3d(0.0580626, -0.108462, -0.0980297)
                                                    }
                                                }
                                                Node {
                                                    id: joint_308
                                                    objectName: "joint_308"
                                                    position: Qt.vector3d(0.0649825, -0.121389, -0.109713)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_067
                                        objectName: "joint_067"
                                        position: Qt.vector3d(-0.0277339, 0.286818, -0.103509)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_069
                                                objectName: "joint_069"
                                                position: Qt.vector3d(-0.146055, -0.0430164, -0.00202679)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_071
                                                        objectName: "joint_071"
                                                        position: Qt.vector3d(-0.180056, -0.14692, -0.00324586)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.120038, -0.0979466, -0.000377348)
                                                            Node {
                                                                id: joint_076
                                                                objectName: "joint_076"
                                                                position: Qt.vector3d(-0.16776, -0.136895, 0.00324001)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.11184, -0.0912632, 0.00216)
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00545461, -0.0171853, 0.0177268)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0317821, -0.0450277, 0.0363893)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0242361, -0.0326372, 0.0208167)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.103479, -0.0680834, 0.0319411)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0384692, -0.0373952, -0.00330171)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0271256, -0.0192193, -0.00178202)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.10526, -0.0636587, 0.00435178)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0390541, -0.0409185, -0.00101428)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0349578, -0.0224999, -0.000691069)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.0969543, -0.0649982, -0.0217679)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0368231, -0.0379057, 0.000344132)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0321631, -0.0208153, -9.49417e-05)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0785805, -0.0693783, -0.0436018)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.029195, -0.0303679, 0.000398363)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0202957, -0.0156781, 9.17401e-05)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_099
                                                                    objectName: "joint_099"
                                                                    position: Qt.vector3d(-0.11184, -0.0912638, 0.00216)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_077
                                                                objectName: "joint_077"
                                                                position: Qt.vector3d(-0.0972463, -0.0793551, 0.00187815)
                                                            }
                                                            Node {
                                                                id: joint_078
                                                                objectName: "joint_078"
                                                                position: Qt.vector3d(-0.160941, -0.131331, 0.00310831)
                                                            }
                                                            Node {
                                                                id: joint_079
                                                                objectName: "joint_079"
                                                                position: Qt.vector3d(-0.224635, -0.183307, 0.00433846)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_097
                                                            objectName: "joint_097"
                                                            position: Qt.vector3d(-0.120038, -0.0979462, -0.000377348)
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.120036, -0.0979466, -0.000377348)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_072
                                                        objectName: "joint_072"
                                                        position: Qt.vector3d(-0.09603, -0.0783573, -0.00173112)
                                                    }
                                                    Node {
                                                        id: joint_073
                                                        objectName: "joint_073"
                                                        position: Qt.vector3d(-0.156049, -0.127331, -0.00281308)
                                                    }
                                                    Node {
                                                        id: joint_074
                                                        objectName: "joint_074"
                                                        position: Qt.vector3d(-0.216068, -0.176304, -0.00389504)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.146055, -0.0430164, -0.00202679)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_100
                                        objectName: "joint_100"
                                        position: Qt.vector3d(0, 0.259817, 0.0228125)
                                        Node {
                                            id: joint_101
                                            objectName: "joint_101"
                                            position: Qt.vector3d(0.035075, -0.0144618, 0.0339804)
                                        }
                                        Node {
                                            id: joint_102
                                            objectName: "joint_102"
                                            position: Qt.vector3d(-0.035075, -0.0144618, 0.0339821)
                                        }
                                    }
                                    Node {
                                        id: joint_146
                                        objectName: "joint_146"
                                        position: Qt.vector3d(0.0277339, 0.286818, -0.103509)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            Node {
                                                id: joint_148
                                                objectName: "joint_148"
                                                position: Qt.vector3d(0.146055, -0.0430164, -0.00202679)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_150
                                                        objectName: "joint_150"
                                                        position: Qt.vector3d(0.180055, -0.146918, -0.00324935)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.120037, -0.0979453, -0.000397082)
                                                            Node {
                                                                id: joint_155
                                                                objectName: "joint_155"
                                                                position: Qt.vector3d(0.167761, -0.136897, 0.00325929)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.111841, -0.0912643, 0.00217286)
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00545209, -0.0171822, 0.0177268)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0317804, -0.0450277, 0.0363946)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0242355, -0.0326345, 0.0208208)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.103476, -0.0680802, 0.03195)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0384705, -0.0373971, -0.0032965)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0271241, -0.0192175, -0.00177814)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.10526, -0.0636584, 0.00436249)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0390541, -0.0409185, -0.00100893)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0349578, -0.0225002, -0.000689285)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0969543, -0.0649979, -0.0217589)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0368221, -0.037906, 0.000349407)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0321644, -0.0208168, -9.10759e-05)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0785826, -0.0693798, -0.0435947)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0291939, -0.0303696, 0.000403626)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0202964, -0.0156758, 9.38177e-05)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_178
                                                                    objectName: "joint_178"
                                                                    position: Qt.vector3d(0.111841, -0.0912649, 0.00217286)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_156
                                                                objectName: "joint_156"
                                                                position: Qt.vector3d(0.0972464, -0.0793555, 0.00188932)
                                                            }
                                                            Node {
                                                                id: joint_157
                                                                objectName: "joint_157"
                                                                position: Qt.vector3d(0.160941, -0.131331, 0.00312679)
                                                            }
                                                            Node {
                                                                id: joint_158
                                                                objectName: "joint_158"
                                                                position: Qt.vector3d(0.224635, -0.183307, 0.00436425)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_176
                                                            objectName: "joint_176"
                                                            position: Qt.vector3d(0.120039, -0.0979477, -0.000397082)
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.120037, -0.0979462, -0.000397082)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_151
                                                        objectName: "joint_151"
                                                        position: Qt.vector3d(0.0960293, -0.0783565, -0.00173298)
                                                    }
                                                    Node {
                                                        id: joint_152
                                                        objectName: "joint_152"
                                                        position: Qt.vector3d(0.156048, -0.127329, -0.0028161)
                                                    }
                                                    Node {
                                                        id: joint_153
                                                        objectName: "joint_153"
                                                        position: Qt.vector3d(0.216066, -0.176302, -0.00389922)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.146055, -0.0430164, -0.00202679)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_185
                                        objectName: "joint_185"
                                        position: Qt.vector3d(0, 0.0904594, -0.0703773)
                                        Node {
                                            id: joint_186
                                            objectName: "joint_186"
                                            position: Qt.vector3d(0.0775706, 0.0721091, 0.0732082)
                                        }
                                        Node {
                                            id: joint_189
                                            objectName: "joint_189"
                                            position: Qt.vector3d(0.0807317, -0.0590922, 0.0612675)
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(0.0113127, 0.0149998, 0.136077)
                                            }
                                        }
                                        Node {
                                            id: joint_191
                                            objectName: "joint_191"
                                            position: Qt.vector3d(-0.0775706, 0.0721091, 0.0732082)
                                        }
                                        Node {
                                            id: joint_194
                                            objectName: "joint_194"
                                            position: Qt.vector3d(-0.0807317, -0.0590922, 0.0612675)
                                            Node {
                                                id: joint_195
                                                objectName: "joint_195"
                                                position: Qt.vector3d(-0.0113127, 0.0149998, 0.136077)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_187
                                        objectName: "joint_187"
                                        position: Qt.vector3d(0.0981439, 0.171801, 0.0999316)
                                        Node {
                                            id: joint_188
                                            objectName: "joint_188"
                                            position: Qt.vector3d(-0.00643419, -0.125425, 0.0278442)
                                        }
                                    }
                                    Node {
                                        id: joint_192
                                        objectName: "joint_192"
                                        position: Qt.vector3d(-0.0981439, 0.171801, 0.0999316)
                                        Node {
                                            id: joint_193
                                            objectName: "joint_193"
                                            position: Qt.vector3d(0.00643415, -0.125425, 0.0278442)
                                        }
                                    }
                                }
                                Node {
                                    id: joint_044
                                    objectName: "joint_044"
                                    position: Qt.vector3d(0, 0.047354, 0.13772)
                                    Node {
                                        id: joint_045
                                        objectName: "joint_045"
                                        position: Qt.vector3d(0, -0.0570089, 0.00391962)
                                        Node {
                                            id: joint_046
                                            objectName: "joint_046"
                                            position: Qt.vector3d(0, -0.082211, 0.00362681)
                                            Node {
                                                id: joint_047
                                                objectName: "joint_047"
                                                position: Qt.vector3d(0, -0.129912, 0.00520892)
                                                Node {
                                                    id: joint_048
                                                    objectName: "joint_048"
                                                    position: Qt.vector3d(0, -0.129891, 0.00561251)
                                                    Node {
                                                        id: joint_049
                                                        objectName: "joint_049"
                                                        position: Qt.vector3d(0, -0.129911, 0.00512321)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_050
                                    objectName: "joint_050"
                                    position: Qt.vector3d(0, 0.0750029, -0.148361)
                                    Node {
                                        id: joint_051
                                        objectName: "joint_051"
                                        position: Qt.vector3d(0, 0.0579797, -0.0536679)
                                        Node {
                                            id: joint_052
                                            objectName: "joint_052"
                                            position: Qt.vector3d(0, 0.127748, -0.0224268)
                                        }
                                    }
                                    Node {
                                        id: joint_053
                                        objectName: "joint_053"
                                        position: Qt.vector3d(0.1164, 0.0237081, 0.00611785)
                                        Node {
                                            id: joint_054
                                            objectName: "joint_054"
                                            position: Qt.vector3d(0.0450072, -0.0718837, -0.0359804)
                                        }
                                        Node {
                                            id: joint_055
                                            objectName: "joint_055"
                                            position: Qt.vector3d(0.0450072, -0.0718837, -0.0954893)
                                        }
                                        Node {
                                            id: joint_056
                                            objectName: "joint_056"
                                            position: Qt.vector3d(0.0714482, 0.00148038, -0.0954893)
                                        }
                                        Node {
                                            id: joint_057
                                            objectName: "joint_057"
                                            position: Qt.vector3d(0.0714482, 0.00148038, -0.0359804)
                                        }
                                        Node {
                                            id: joint_058
                                            objectName: "joint_058"
                                            position: Qt.vector3d(-0.0161518, -0.119053, -0.0517339)
                                            Node {
                                                id: joint_059
                                                objectName: "joint_059"
                                                position: Qt.vector3d(0.0224679, -0.109352, -0.066084)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_060
                                        objectName: "joint_060"
                                        position: Qt.vector3d(-0.1164, 0.0237081, 0.00611785)
                                        Node {
                                            id: joint_061
                                            objectName: "joint_061"
                                            position: Qt.vector3d(-0.0450072, -0.0718837, -0.0359804)
                                        }
                                        Node {
                                            id: joint_062
                                            objectName: "joint_062"
                                            position: Qt.vector3d(-0.0450072, -0.0718837, -0.0954893)
                                        }
                                        Node {
                                            id: joint_063
                                            objectName: "joint_063"
                                            position: Qt.vector3d(-0.0714482, 0.00148038, -0.0954893)
                                        }
                                        Node {
                                            id: joint_064
                                            objectName: "joint_064"
                                            position: Qt.vector3d(-0.0714482, 0.00148038, -0.0359804)
                                        }
                                        Node {
                                            id: joint_065
                                            objectName: "joint_065"
                                            position: Qt.vector3d(0.0161518, -0.119053, -0.0517339)
                                            Node {
                                                id: joint_066
                                                objectName: "joint_066"
                                                position: Qt.vector3d(-0.0224679, -0.109352, -0.0660822)
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_031
                                objectName: "joint_031"
                                position: Qt.vector3d(0.131823, 0.166047, 0.102839)
                                Node {
                                    id: joint_032
                                    objectName: "joint_032"
                                    position: Qt.vector3d(0.0634518, -0.0542123, -0.0401822)
                                    Node {
                                        id: joint_035
                                        objectName: "joint_035"
                                        position: Qt.vector3d(0.0238271, -0.0294544, -0.0924111)
                                    }
                                }
                            }
                            Node {
                                id: joint_033
                                objectName: "joint_033"
                                position: Qt.vector3d(0.0965625, 0.177584, -0.0969232)
                                Node {
                                    id: joint_034
                                    objectName: "joint_034"
                                    position: Qt.vector3d(0.0649429, -0.0712843, 0.0031375)
                                }
                            }
                            Node {
                                id: joint_036
                                objectName: "joint_036"
                                position: Qt.vector3d(-0.131823, 0.166047, 0.102839)
                                Node {
                                    id: joint_037
                                    objectName: "joint_037"
                                    position: Qt.vector3d(-0.0634518, -0.0542123, -0.0401822)
                                    Node {
                                        id: joint_040
                                        objectName: "joint_040"
                                        position: Qt.vector3d(-0.0238271, -0.0294544, -0.0924111)
                                    }
                                }
                            }
                            Node {
                                id: joint_038
                                objectName: "joint_038"
                                position: Qt.vector3d(-0.0965625, 0.177584, -0.0969232)
                                Node {
                                    id: joint_039
                                    objectName: "joint_039"
                                    position: Qt.vector3d(-0.0649429, -0.0712843, 0.0031375)
                                }
                            }
                            Node {
                                id: joint_041
                                objectName: "joint_041"
                                position: Qt.vector3d(0, 0.0648687, -0.165518)
                                Node {
                                    id: joint_042
                                    objectName: "joint_042"
                                    position: Qt.vector3d(-0.00999286, 0.0454384, -0.0916519)
                                    Node {
                                        id: joint_043
                                        objectName: "joint_043"
                                        position: Qt.vector3d(0, 0.0530088, -0.0764297)
                                    }
                                    Node {
                                        id: joint_347
                                        objectName: "joint_347"
                                        position: Qt.vector3d(0, -0.0265042, 0.0382148)
                                    }
                                }
                                Node {
                                    id: joint_348
                                    objectName: "joint_348"
                                    position: Qt.vector3d(0.0183202, -0.0833047, 0.168029)
                                }
                            }
                            Node {
                                id: joint_196
                                objectName: "joint_196"
                                position: Qt.vector3d(6.81421e-09, 0.0873371, 0.154264)
                                Node {
                                    id: joint_209
                                    objectName: "joint_209"
                                    position: Qt.vector3d(0, -0.0712629, 0.0012439)
                                    Node {
                                        id: joint_222
                                        objectName: "joint_222"
                                        position: Qt.vector3d(0, -0.0712632, 0.00124388)
                                        Node {
                                            id: joint_235
                                            objectName: "joint_235"
                                            position: Qt.vector3d(0, -0.071263, 0.00124391)
                                            Node {
                                                id: joint_248
                                                objectName: "joint_248"
                                                position: Qt.vector3d(0, -0.071263, 0.00124391)
                                                Node {
                                                    id: joint_261
                                                    objectName: "joint_261"
                                                    position: Qt.vector3d(0, -0.0712632, 0.0012439)
                                                    Node {
                                                        id: joint_274
                                                        objectName: "joint_274"
                                                        position: Qt.vector3d(0, -0.071263, 0.0012439)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_197
                                objectName: "joint_197"
                                position: Qt.vector3d(0.092046, 0.090674, 0.137181)
                                Node {
                                    id: joint_210
                                    objectName: "joint_210"
                                    position: Qt.vector3d(0.0107837, -0.0705302, -0.00034397)
                                    Node {
                                        id: joint_223
                                        objectName: "joint_223"
                                        position: Qt.vector3d(0.0107836, -0.0704784, -0.000334331)
                                        Node {
                                            id: joint_236
                                            objectName: "joint_236"
                                            position: Qt.vector3d(0.0107837, -0.0704381, -0.000327774)
                                            Node {
                                                id: joint_249
                                                objectName: "joint_249"
                                                position: Qt.vector3d(0.0107837, -0.0704117, -0.000324079)
                                                Node {
                                                    id: joint_262
                                                    objectName: "joint_262"
                                                    position: Qt.vector3d(0.0107837, -0.0704017, -0.000323091)
                                                    Node {
                                                        id: joint_275
                                                        objectName: "joint_275"
                                                        position: Qt.vector3d(0.0107837, -0.0704111, -0.000324607)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_198
                                objectName: "joint_198"
                                position: Qt.vector3d(0.163005, 0.0996497, 0.0898001)
                                Node {
                                    id: joint_211
                                    objectName: "joint_211"
                                    position: Qt.vector3d(0.019097, -0.068699, -0.00478095)
                                    Node {
                                        id: joint_224
                                        objectName: "joint_224"
                                        position: Qt.vector3d(0.0190969, -0.0685741, -0.00475769)
                                        Node {
                                            id: joint_237
                                            objectName: "joint_237"
                                            position: Qt.vector3d(0.0190969, -0.068476, -0.00474182)
                                            Node {
                                                id: joint_250
                                                objectName: "joint_250"
                                                position: Qt.vector3d(0.019097, -0.0684118, -0.00473291)
                                                Node {
                                                    id: joint_263
                                                    objectName: "joint_263"
                                                    position: Qt.vector3d(0.019097, -0.0683879, -0.0047305)
                                                    Node {
                                                        id: joint_276
                                                        objectName: "joint_276"
                                                        position: Qt.vector3d(0.0190969, -0.068411, -0.00473414)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_199
                                objectName: "joint_199"
                                position: Qt.vector3d(0.196622, 0.111629, 0.0228776)
                                Node {
                                    id: joint_212
                                    objectName: "joint_212"
                                    position: Qt.vector3d(0.0230354, -0.0666146, -0.0111301)
                                    Node {
                                        id: joint_225
                                        objectName: "joint_225"
                                        position: Qt.vector3d(0.0230353, -0.0665606, -0.0111201)
                                        Node {
                                            id: joint_238
                                            objectName: "joint_238"
                                            position: Qt.vector3d(0.0230353, -0.0665182, -0.0111132)
                                            Node {
                                                id: joint_251
                                                objectName: "joint_251"
                                                position: Qt.vector3d(0.0230354, -0.0664904, -0.0111094)
                                                Node {
                                                    id: joint_264
                                                    objectName: "joint_264"
                                                    position: Qt.vector3d(0.0230353, -0.0664801, -0.0111083)
                                                    Node {
                                                        id: joint_277
                                                        objectName: "joint_277"
                                                        position: Qt.vector3d(0.0230353, -0.0664902, -0.0111099)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_200
                                objectName: "joint_200"
                                position: Qt.vector3d(0.185195, 0.12202, -0.0397018)
                                Node {
                                    id: joint_213
                                    objectName: "joint_213"
                                    position: Qt.vector3d(0.0216966, -0.0648003, -0.0196926)
                                    Node {
                                        id: joint_226
                                        objectName: "joint_226"
                                        position: Qt.vector3d(0.0216966, -0.0650384, -0.0195295)
                                        Node {
                                            id: joint_239
                                            objectName: "joint_239"
                                            position: Qt.vector3d(0.0216966, -0.0654208, -0.0183826)
                                            Node {
                                                id: joint_252
                                                objectName: "joint_252"
                                                position: Qt.vector3d(0.0216966, -0.0657813, -0.0170573)
                                                Node {
                                                    id: joint_265
                                                    objectName: "joint_265"
                                                    position: Qt.vector3d(0.0216966, -0.0659542, -0.0163586)
                                                    Node {
                                                        id: joint_278
                                                        objectName: "joint_278"
                                                        position: Qt.vector3d(0.0216966, -0.0657731, -0.017092)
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
                                position: Qt.vector3d(0.131342, 0.129545, -0.0892677)
                                Node {
                                    id: joint_214
                                    objectName: "joint_214"
                                    position: Qt.vector3d(0.0153875, -0.0637264, -0.0273637)
                                    Node {
                                        id: joint_227
                                        objectName: "joint_227"
                                        position: Qt.vector3d(0.0153874, -0.0643797, -0.0270475)
                                        Node {
                                            id: joint_240
                                            objectName: "joint_240"
                                            position: Qt.vector3d(0.0153874, -0.0653045, -0.0246458)
                                            Node {
                                                id: joint_253
                                                objectName: "joint_253"
                                                position: Qt.vector3d(0.0153875, -0.0661426, -0.0218588)
                                                Node {
                                                    id: joint_266
                                                    objectName: "joint_266"
                                                    position: Qt.vector3d(0.0153875, -0.0665357, -0.020387)
                                                    Node {
                                                        id: joint_279
                                                        objectName: "joint_279"
                                                        position: Qt.vector3d(0.0153874, -0.0661267, -0.0219306)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_202
                                objectName: "joint_202"
                                position: Qt.vector3d(0.0474, 0.133524, -0.117303)
                                Node {
                                    id: joint_215
                                    objectName: "joint_215"
                                    position: Qt.vector3d(0.00555322, -0.0633193, -0.0317327)
                                    Node {
                                        id: joint_228
                                        objectName: "joint_228"
                                        position: Qt.vector3d(0.00555319, -0.0642771, -0.031343)
                                        Node {
                                            id: joint_241
                                            objectName: "joint_241"
                                            position: Qt.vector3d(0.00555321, -0.0655624, -0.0282415)
                                            Node {
                                                id: joint_254
                                                objectName: "joint_254"
                                                position: Qt.vector3d(0.00555322, -0.0667061, -0.0246342)
                                                Node {
                                                    id: joint_267
                                                    objectName: "joint_267"
                                                    position: Qt.vector3d(0.00555321, -0.0672373, -0.0227271)
                                                    Node {
                                                        id: joint_280
                                                        objectName: "joint_280"
                                                        position: Qt.vector3d(0.00555319, -0.0666866, -0.0247263)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_203
                                objectName: "joint_203"
                                position: Qt.vector3d(-0.0474007, 0.133524, -0.117302)
                                Node {
                                    id: joint_216
                                    objectName: "joint_216"
                                    position: Qt.vector3d(-0.00555322, -0.0633193, -0.0317327)
                                    Node {
                                        id: joint_229
                                        objectName: "joint_229"
                                        position: Qt.vector3d(-0.00555321, -0.0642771, -0.031343)
                                        Node {
                                            id: joint_242
                                            objectName: "joint_242"
                                            position: Qt.vector3d(-0.0055532, -0.0655624, -0.0282415)
                                            Node {
                                                id: joint_255
                                                objectName: "joint_255"
                                                position: Qt.vector3d(-0.00555321, -0.0667061, -0.0246342)
                                                Node {
                                                    id: joint_268
                                                    objectName: "joint_268"
                                                    position: Qt.vector3d(-0.00555321, -0.0672373, -0.0227271)
                                                    Node {
                                                        id: joint_281
                                                        objectName: "joint_281"
                                                        position: Qt.vector3d(-0.0055532, -0.0666866, -0.0247263)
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
                                position: Qt.vector3d(-0.131342, 0.129545, -0.0892675)
                                Node {
                                    id: joint_217
                                    objectName: "joint_217"
                                    position: Qt.vector3d(-0.0153875, -0.0637263, -0.0273637)
                                    Node {
                                        id: joint_230
                                        objectName: "joint_230"
                                        position: Qt.vector3d(-0.0153874, -0.0643797, -0.0270475)
                                        Node {
                                            id: joint_243
                                            objectName: "joint_243"
                                            position: Qt.vector3d(-0.0153874, -0.0653045, -0.0246457)
                                            Node {
                                                id: joint_256
                                                objectName: "joint_256"
                                                position: Qt.vector3d(-0.0153875, -0.0661425, -0.0218588)
                                                Node {
                                                    id: joint_269
                                                    objectName: "joint_269"
                                                    position: Qt.vector3d(-0.0153875, -0.0665359, -0.020387)
                                                    Node {
                                                        id: joint_282
                                                        objectName: "joint_282"
                                                        position: Qt.vector3d(-0.0153874, -0.0661267, -0.0219306)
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
                                position: Qt.vector3d(-0.185195, 0.12202, -0.0397016)
                                Node {
                                    id: joint_218
                                    objectName: "joint_218"
                                    position: Qt.vector3d(-0.0216967, -0.0648, -0.0196925)
                                    Node {
                                        id: joint_231
                                        objectName: "joint_231"
                                        position: Qt.vector3d(-0.0216966, -0.0650385, -0.0195295)
                                        Node {
                                            id: joint_244
                                            objectName: "joint_244"
                                            position: Qt.vector3d(-0.0216966, -0.065421, -0.0183826)
                                            Node {
                                                id: joint_257
                                                objectName: "joint_257"
                                                position: Qt.vector3d(-0.0216966, -0.0657813, -0.0170573)
                                                Node {
                                                    id: joint_270
                                                    objectName: "joint_270"
                                                    position: Qt.vector3d(-0.0216966, -0.0659542, -0.0163586)
                                                    Node {
                                                        id: joint_283
                                                        objectName: "joint_283"
                                                        position: Qt.vector3d(-0.0216965, -0.0657731, -0.017092)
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
                                position: Qt.vector3d(-0.196622, 0.111629, 0.0228778)
                                Node {
                                    id: joint_219
                                    objectName: "joint_219"
                                    position: Qt.vector3d(-0.0230354, -0.0666146, -0.0111301)
                                    Node {
                                        id: joint_232
                                        objectName: "joint_232"
                                        position: Qt.vector3d(-0.0230353, -0.0665606, -0.0111201)
                                        Node {
                                            id: joint_245
                                            objectName: "joint_245"
                                            position: Qt.vector3d(-0.0230353, -0.0665184, -0.0111132)
                                            Node {
                                                id: joint_258
                                                objectName: "joint_258"
                                                position: Qt.vector3d(-0.0230354, -0.0664903, -0.0111094)
                                                Node {
                                                    id: joint_271
                                                    objectName: "joint_271"
                                                    position: Qt.vector3d(-0.0230354, -0.0664801, -0.0111083)
                                                    Node {
                                                        id: joint_284
                                                        objectName: "joint_284"
                                                        position: Qt.vector3d(-0.0230353, -0.0664902, -0.0111099)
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
                                position: Qt.vector3d(-0.163005, 0.09965, 0.0898004)
                                Node {
                                    id: joint_220
                                    objectName: "joint_220"
                                    position: Qt.vector3d(-0.019097, -0.068699, -0.00478095)
                                    Node {
                                        id: joint_233
                                        objectName: "joint_233"
                                        position: Qt.vector3d(-0.0190969, -0.0685744, -0.00475767)
                                        Node {
                                            id: joint_246
                                            objectName: "joint_246"
                                            position: Qt.vector3d(-0.0190969, -0.068476, -0.00474182)
                                            Node {
                                                id: joint_259
                                                objectName: "joint_259"
                                                position: Qt.vector3d(-0.019097, -0.0684118, -0.00473292)
                                                Node {
                                                    id: joint_272
                                                    objectName: "joint_272"
                                                    position: Qt.vector3d(-0.019097, -0.0683879, -0.00473049)
                                                    Node {
                                                        id: joint_285
                                                        objectName: "joint_285"
                                                        position: Qt.vector3d(-0.0190969, -0.068411, -0.00473413)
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
                                position: Qt.vector3d(-0.0920458, 0.090674, 0.137181)
                                Node {
                                    id: joint_221
                                    objectName: "joint_221"
                                    position: Qt.vector3d(-0.0107837, -0.0705302, -0.000343936)
                                    Node {
                                        id: joint_234
                                        objectName: "joint_234"
                                        position: Qt.vector3d(-0.0107837, -0.0704784, -0.000334365)
                                        Node {
                                            id: joint_247
                                            objectName: "joint_247"
                                            position: Qt.vector3d(-0.0107837, -0.0704381, -0.000327774)
                                            Node {
                                                id: joint_260
                                                objectName: "joint_260"
                                                position: Qt.vector3d(-0.0107837, -0.0704117, -0.000324079)
                                                Node {
                                                    id: joint_273
                                                    objectName: "joint_273"
                                                    position: Qt.vector3d(-0.0107837, -0.0704017, -0.000323108)
                                                    Node {
                                                        id: joint_286
                                                        objectName: "joint_286"
                                                        position: Qt.vector3d(-0.0107837, -0.070411, -0.000324573)
                                                    }
                                                }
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
                id: joint_179
                objectName: "joint_179"
                position: Qt.vector3d(-0.2105, 0, -0.0156008)
                Node {
                    id: joint_180
                    objectName: "joint_180"
                    position: Qt.vector3d(0, 0.198492, 0)
                    Node {
                        id: joint_181
                        objectName: "joint_181"
                        position: Qt.vector3d(-0.000765647, -0.145326, 0.163938)
                    }
                }
            }
            Node {
                id: joint_182
                objectName: "joint_182"
                position: Qt.vector3d(0.2105, 0, -0.0156008)
                Node {
                    id: joint_183
                    objectName: "joint_183"
                    position: Qt.vector3d(0, 0.198492, 0)
                    Node {
                        id: joint_184
                        objectName: "joint_184"
                        position: Qt.vector3d(0.000765647, -0.145326, 0.163938)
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
            skin: skin506
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget377,
                happy_eyes_morphtarget378,
                focus_eyes_morphtarget379,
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
            skin: skin506
            materials: [
                part_1_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget392,
                laugh_morphtarget393,
                smile_morphtarget394,
                talk_wide_morphtarget395,
                talk_round_morphtarget396
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin506
            materials: [
                part_2_material
            ]
            morphTargets: [
                blink_morphtarget401,
                happy_eyes_morphtarget402,
                focus_eyes_morphtarget403,
                talk_open_morphtarget404,
                laugh_morphtarget405,
                smile_morphtarget406,
                talk_wide_morphtarget407,
                talk_round_morphtarget408
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin506
            materials: [
                part_3_material
            ]
            morphTargets: [
                blink_morphtarget413,
                happy_eyes_morphtarget414,
                focus_eyes_morphtarget415,
                talk_open_morphtarget416,
                laugh_morphtarget417,
                smile_morphtarget418,
                talk_wide_morphtarget419,
                talk_round_morphtarget420
            ]
        }
        Model {
            id: part_4
            objectName: "part_4"
            source: "meshes/part_4_mesh.mesh"
            skin: skin506
            materials: [
                part_4_material
            ]
            morphTargets: [
                blink_morphtarget425,
                happy_eyes_morphtarget426,
                focus_eyes_morphtarget427,
                talk_open_morphtarget428,
                laugh_morphtarget429,
                smile_morphtarget430,
                talk_wide_morphtarget431,
                talk_round_morphtarget432
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin506
            materials: [
                part_5_material
            ]
            morphTargets: [
                blink_morphtarget437,
                happy_eyes_morphtarget438,
                focus_eyes_morphtarget439,
                talk_open_morphtarget440,
                laugh_morphtarget441,
                smile_morphtarget442,
                talk_wide_morphtarget443,
                talk_round_morphtarget444
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin506
            materials: [
                part_6_material
            ]
        }
        Model {
            id: blend_7
            objectName: "blend_7"
            source: "meshes/blend_7_mesh.mesh"
            skin: skin506
            materials: [
                blend_7_material
            ]
        }
        Model {
            id: blend_8
            objectName: "blend_8"
            source: "meshes/blend_8_mesh.mesh"
            skin: skin506
            materials: [
                blend_8_material
            ]
            morphTargets: [
                blink_morphtarget457,
                happy_eyes_morphtarget458,
                focus_eyes_morphtarget459,
                talk_open_morphtarget460,
                laugh_morphtarget461,
                smile_morphtarget462,
                talk_wide_morphtarget463,
                talk_round_morphtarget464
            ]
        }
        Model {
            id: part_9
            objectName: "part_9"
            source: "meshes/part_9_mesh.mesh"
            skin: skin506
            materials: [
                part_9_material
            ]
        }
        Model {
            id: part_10
            objectName: "part_10"
            source: "meshes/part_10_mesh.mesh"
            skin: skin506
            materials: [
                part_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin506
            materials: [
                part_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin506
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin506
            materials: [
                part_13_material
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin506
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_15
            objectName: "part_15"
            source: "meshes/part_15_mesh.mesh"
            skin: skin506
            materials: [
                part_15_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin506
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin506
            materials: [
                part_17_material
            ]
        }
    }

    // Animations:
}
