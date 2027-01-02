// Generated locally from the supplied PMX. See the source model's notices.
import QtQuick
import QtQuick3D

Node {
    id: node

    Texture { id: skinRamp; source: "ramps/skin.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hairRamp; source: "ramps/hair.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: clothRamp; source: "ramps/cloth.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hair2Ramp; source: "ramps/hair2.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere0Texture; source: "layers/sphere_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: sphere1Texture; source: "layers/sphere_01.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail0Texture; source: "layers/detail_00.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail1Texture; source: "layers/detail_01.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail2Texture; source: "layers/detail_02.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail3Texture; source: "layers/detail_03.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail4Texture; source: "layers/detail_04.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

    readonly property var rigHairChains: [[joint_167, joint_169], [joint_187, joint_189]]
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
    property real avatarCenter: 1.453890
    property real avatarHeight: 3.271477
    property real avatarWidth: 1.843272

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData866: "maps/textureData866.png"
    property url textureData872: "maps/textureData872.png"
    property url textureData994: "maps/textureData994.png"
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData872
    }
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData866
    }
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData994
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
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.996, 0.951, 0.928)
        shadowFloor: 0.785
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.027
        colorSaturation: 1.048
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.940, 0.914)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_2_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.996, 0.951, 0.928)
        shadowFloor: 0.785
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.027
        colorSaturation: 1.048
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.940, 0.914)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_3_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget878
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget879
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget880
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget881
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget882
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget883
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget884
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget885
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
    MorphTarget {
        id: blink_morphtarget890
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget891
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget892
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget893
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget894
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget895
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget896
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget897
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
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget902
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget903
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget904
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget905
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget906
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget907
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget908
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget909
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
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget914
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget915
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget916
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget917
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget918
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget919
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget920
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget921
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: cutout_7_material
        objectName: "cutout_7"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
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
        id: blink_morphtarget930
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget931
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget932
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget933
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget934
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget935
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget936
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget937
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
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
    PrincipledMaterial {
        id: blend_11_material
        objectName: "blend_11"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_13_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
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
        id: cutout_14_material
        objectName: "cutout_14"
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
        id: blink_morphtarget982
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget983
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget984
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget985
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget986
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget987
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget988
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget989
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: hairRamp
        detailTexture: detail3Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.120, 1.085, 1.055)
        shadowFloor: 0.780
        specularAmount: 0.100
        rimAmount: 0.068
        colorContrast: 1.102
        colorSaturation: 1.155
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.910, 0.870)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.996, 0.951, 0.928)
        shadowFloor: 0.785
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.027
        colorSaturation: 1.048
        brightnessLift: 0.006
        emissiveFloor: 0.067
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.940, 0.914)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: hair2Ramp
        detailTexture: detail3Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.120, 1.085, 1.055)
        shadowFloor: 0.780
        specularAmount: 0.100
        rimAmount: 0.068
        colorContrast: 1.102
        colorSaturation: 1.155
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.910, 0.870)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_18_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: hairRamp
        detailTexture: detail3Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.120, 1.085, 1.055)
        shadowFloor: 0.780
        specularAmount: 0.100
        rimAmount: 0.068
        colorContrast: 1.102
        colorSaturation: 1.155
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.910, 0.870)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_20_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_21_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_22_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_23_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail4Texture
        detailStrength: 1.000
        detailGrade: Qt.vector3d(1.450, 1.200, 1.050)
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_24_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_26_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_27_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_28_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_29_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_30_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_31_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_32_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_34_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.686
        specularAmount: 0.144
        rimAmount: 0.060
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 46.000
        specularColor: Qt.vector3d(1.000, 0.900, 0.856)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_35_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        detailTexture: detail2Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.686
        specularAmount: 0.144
        rimAmount: 0.060
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 46.000
        specularColor: Qt.vector3d(1.000, 0.900, 0.856)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_36_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        detailTexture: detail2Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.686
        specularAmount: 0.144
        rimAmount: 0.060
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 46.000
        specularColor: Qt.vector3d(1.000, 0.900, 0.856)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_37_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        detailTexture: detail2Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.686
        specularAmount: 0.144
        rimAmount: 0.060
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 46.000
        specularColor: Qt.vector3d(1.000, 0.900, 0.856)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_38_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        detailTexture: detail2Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.686
        specularAmount: 0.144
        rimAmount: 0.060
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 46.000
        specularColor: Qt.vector3d(1.000, 0.900, 0.856)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_44_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.050, 1.025, 1.025)
        shadowFloor: 0.716
        specularAmount: 0.061
        rimAmount: 0.043
        colorContrast: 1.090
        colorSaturation: 1.135
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.500, 0.280)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.965, 0.950)
        roughnessValue: 0.600
    }
    PrincipledMaterial {
        id: blend_45_material
        objectName: "blend_45"
        baseColor: "#66ffffff"
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    Skin {
        id: skin1079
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
            joint_023,
            joint_024,
            joint_025,
            clavicle_l,
            joint_027,
            shoulder_helper_l,
            upper_arm_l,
            joint_030,
            joint_031,
            joint_032,
            joint_033,
            forearm_l,
            joint_035,
            joint_036,
            joint_037,
            joint_038,
            elbow_helper_l,
            wrist_l,
            joint_041,
            joint_042,
            joint_043,
            joint_044,
            joint_045,
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_049,
            thigh_l,
            joint_051,
            knee_l,
            joint_053,
            knee_helper_l,
            ankle_l,
            ankle_helper_l,
            joint_057,
            joint_058,
            clavicle_r,
            joint_060,
            shoulder_helper_r,
            upper_arm_r,
            joint_063,
            joint_064,
            joint_065,
            joint_066,
            forearm_r,
            joint_068,
            joint_069,
            joint_070,
            joint_071,
            elbow_helper_r,
            wrist_r,
            joint_074,
            joint_075,
            joint_076,
            joint_077,
            joint_078,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
            joint_082,
            thigh_r,
            joint_084,
            knee_r,
            joint_086,
            knee_helper_r,
            ankle_r,
            ankle_helper_r,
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
            joint_845
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.6395, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.6395, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, 0, 0, 0, 1, -0.000750027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.313404, 0, 0, 1, -0.000750027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199584, 0, 1, 0, -0.0146362, 0, 0, 1, -0.178467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, 0, 0, 0, 1, -0.000750027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.313404, 0, 0, 1, -0.000750027, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199584, 0, 1, 0, -0.0146362, 0, 0, 1, -0.178467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.69639, 0, 0, 1, 0.0731266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 2.36337e-23, 0, 1, 0, -1.75835, 0, 0, 1, -0.0337459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.75835, 0, 0, 1, -0.0337459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -1.91534, 0, 0, 1, -0.0491198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 5.35714e-08, 0, 1, 0, -2.0822, 0, 0, 1, -0.0540989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 7.14285e-08, 0, 1, 0, -2.42023, 0, 0, 1, 0.0414367, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42857e-07, 0, 1, 0, -2.53015, 0, 0, 1, 0.0354569, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.31538e-10, 0, 1, 0, -2.91072, 0, 0, 1, -0.0219345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0453435, 0, 1, 0, -2.63431, 0, 0, 1, 4.94186e-05, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0627223, 0, 1, 0, -2.63257, 0, 0, 1, -0.0837593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0453433, 0, 1, 0, -2.63431, 0, 0, 1, 4.94165e-05, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0627222, 0, 1, 0, -2.63257, 0, 0, 1, -0.0837594, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0164352, 0, 1, 0, -2.5327, 0, 0, 1, -0.102917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.16124e-06, 0, 1, 0, -2.5332, 0, 0, 1, -0.108595, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0164351, 0, 1, 0, -2.5327, 0, 0, 1, -0.102917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277337, 0, 1, 0, -2.36902, 0, 0, 1, 0.0494104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0277337, 0, 1, 0, -2.36902, 0, 0, 1, 0.0494104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173788, 0, 1, 0, -2.326, 0, 0, 1, 0.0514371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0418335, 0, 1, 0, -2.48089, 0, 0, 1, 0.0442637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173788, 0, 1, 0, -2.326, 0, 0, 1, 0.0514371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.361287, 0, 1, 0, -2.18871, 0, 0, 1, 0.0540436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.273788, 0, 1, 0, -2.25278, 0, 0, 1, 0.0528272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.336287, 0, 1, 0, -2.20701, 0, 0, 1, 0.053696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.398787, 0, 1, 0, -2.16125, 0, 0, 1, 0.0545648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.486286, 0, 1, 0, -2.09718, 0, 0, 1, 0.0550517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.660981, 0, 1, 0, -1.96925, 0, 0, 1, 0.051818, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.579457, 0, 1, 0, -2.02895, 0, 0, 1, 0.053327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.637689, 0, 1, 0, -1.98631, 0, 0, 1, 0.0522492, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.69592, 0, 1, 0, -1.94366, 0, 0, 1, 0.0511713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.486286, 0, 1, 0, -2.09718, 0, 0, 1, 0.0550517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.777445, 0, 1, 0, -1.88396, 0, 0, 1, 0.0496622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.777445, 0, 1, 0, -1.88396, 0, 0, 1, 0.0496622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.860553, 0, 1, 0, -1.83947, 0, 0, 1, 0.0463284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135276, 0, 1, 0, -2.27946, 0, 0, 1, -0.0938232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173789, 0, 1, 0, -2.326, 0, 0, 1, 0.0514374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.66102, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.66102, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -1.00029, 0, 0, 1, -0.0596052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.313404, 0, 0, 1, -0.000750014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199584, 0, 1, 0, -0.0146364, 0, 0, 1, -0.178467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136731, 0, 1, 0, -1.66102, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155091, 0, 1, 0, -1.33065, 0, 0, 1, -0.0293386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -1.00029, 0, 0, 1, -0.0596053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215999, 0, 1, 0, -0.776052, 0, 0, 1, -0.00431716, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173451, 0, 1, 0, -1.00029, 0, 0, 1, -0.0596052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210501, 0, 1, 0, -0.313404, 0, 0, 1, -0.000750035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210435, 0, 1, 0, -0.313429, 0, 0, 1, -0.000868584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.196247, 0, 1, 0, -0.0176912, 0, 0, 1, -0.116678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.36902, 0, 0, 1, 0.0494104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0277339, 0, 1, 0, -2.36902, 0, 0, 1, 0.0494105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.326, 0, 0, 1, 0.0514374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0418334, 0, 1, 0, -2.48089, 0, 0, 1, 0.0442637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.326, 0, 0, 1, 0.0514374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.361288, 0, 1, 0, -2.18871, 0, 0, 1, 0.0540436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.273788, 0, 1, 0, -2.25278, 0, 0, 1, 0.0528274, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.336288, 0, 1, 0, -2.20701, 0, 0, 1, 0.0536961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.398787, 0, 1, 0, -2.16125, 0, 0, 1, 0.0545649, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.486287, 0, 1, 0, -2.09718, 0, 0, 1, 0.0550513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.660982, 0, 1, 0, -1.96925, 0, 0, 1, 0.0518172, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.579457, 0, 1, 0, -2.02895, 0, 0, 1, 0.0533264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.637689, 0, 1, 0, -1.98631, 0, 0, 1, 0.0522484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.695921, 0, 1, 0, -1.94366, 0, 0, 1, 0.0511704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.486286, 0, 1, 0, -2.09718, 0, 0, 1, 0.0550513, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.777445, 0, 1, 0, -1.88396, 0, 0, 1, 0.0496611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.777445, 0, 1, 0, -1.88396, 0, 0, 1, 0.0496611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.860553, 0, 1, 0, -1.83947, 0, 0, 1, 0.0463284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135276, 0, 1, 0, -2.27946, 0, 0, 1, -0.0938233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173789, 0, 1, 0, -2.326, 0, 0, 1, 0.0514375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.66102, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.66102, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -1.00029, 0, 0, 1, -0.0596057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.313404, 0, 0, 1, -0.000750648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199584, 0, 1, 0, -0.0146364, 0, 0, 1, -0.178467, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136731, 0, 1, 0, -1.66102, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155091, 0, 1, 0, -1.33065, 0, 0, 1, -0.029339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -1.00029, 0, 0, 1, -0.0596057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215999, 0, 1, 0, -0.776052, 0, 0, 1, -0.0043177, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173451, 0, 1, 0, -1.00029, 0, 0, 1, -0.0596057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210501, 0, 1, 0, -0.313404, 0, 0, 1, -0.000750627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210435, 0, 1, 0, -0.313429, 0, 0, 1, -0.000869185, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196247, 0, 1, 0, -0.0176912, 0, 0, 1, -0.116679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0781999, 0, 1, 0, -2.18044, 0, 0, 1, -0.0955846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0843943, 0, 1, 0, -2.19557, 0, 0, 1, -0.0998951, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100798, 0, 1, 0, -2.19783, 0, 0, 1, -0.171458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0889423, 0, 1, 0, -2.20805, 0, 0, 1, -0.243979, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103722, 0, 1, 0, -2.276, 0, 0, 1, -0.168323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171787, 0, 1, 0, -2.20212, 0, 0, 1, -0.155053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0781999, 0, 1, 0, -2.18044, 0, 0, 1, -0.0955846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0843951, 0, 1, 0, -2.19557, 0, 0, 1, -0.0998949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100791, 0, 1, 0, -2.19782, 0, 0, 1, -0.171457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0889423, 0, 1, 0, -2.20805, 0, 0, 1, -0.243978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103721, 0, 1, 0, -2.276, 0, 0, 1, -0.168323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.171794, 0, 1, 0, -2.20212, 0, 0, 1, -0.155054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132678, 0, 1, 0, -1.7123, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132673, 0, 1, 0, -1.7123, 0, 0, 1, 0.121273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13925, 0, 1, 0, -1.58154, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13925, 0, 1, 0, -1.58153, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175314, 0, 1, 0, -1.21114, 0, 0, 1, -0.0347579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175307, 0, 1, 0, -1.21114, 0, 0, 1, -0.0347588, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13925, 0, 1, 0, -1.58154, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13925, 0, 1, 0, -1.58153, 0, 0, 1, 0.124621, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175314, 0, 1, 0, -1.21114, 0, 0, 1, -0.0347579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175307, 0, 1, 0, -1.21114, 0, 0, 1, -0.0347588, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.783791, 0, 1, 0, -1.86709, 0, 0, 1, 0.0319365, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.817888, 0, 1, 0, -1.82378, 0, 0, 1, -0.004452, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.843585, 0, 1, 0, -1.79656, 0, 0, 1, -0.0306188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.884345, 0, 1, 0, -1.82139, 0, 0, 1, 0.0177253, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.924823, 0, 1, 0, -1.78608, 0, 0, 1, 0.0197999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.95297, 0, 1, 0, -1.76834, 0, 0, 1, 0.020931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.885892, 0, 1, 0, -1.8259, 0, 0, 1, 0.0453136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.927035, 0, 1, 0, -1.78708, 0, 0, 1, 0.0463296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.963122, 0, 1, 0, -1.76644, 0, 0, 1, 0.0470225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.877667, 0, 1, 0, -1.82413, 0, 0, 1, 0.0714336, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.916517, 0, 1, 0, -1.78831, 0, 0, 1, 0.0723294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.949775, 0, 1, 0, -1.76931, 0, 0, 1, 0.073137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.859546, 0, 1, 0, -1.81879, 0, 0, 1, 0.0932682, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.890459, 0, 1, 0, -1.79019, 0, 0, 1, 0.0943459, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.911632, 0, 1, 0, -1.77574, 0, 0, 1, 0.0950362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.783791, 0, 1, 0, -1.86709, 0, 0, 1, 0.0319355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.817888, 0, 1, 0, -1.82378, 0, 0, 1, -0.00445316, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.843584, 0, 1, 0, -1.79656, 0, 0, 1, -0.03062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.884346, 0, 1, 0, -1.82139, 0, 0, 1, 0.0177239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.924824, 0, 1, 0, -1.78608, 0, 0, 1, 0.0197985, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.95297, 0, 1, 0, -1.76834, 0, 0, 1, 0.0209295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.885893, 0, 1, 0, -1.8259, 0, 0, 1, 0.0453122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.927035, 0, 1, 0, -1.78708, 0, 0, 1, 0.0463282, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.963123, 0, 1, 0, -1.76644, 0, 0, 1, 0.0470209, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.877667, 0, 1, 0, -1.82413, 0, 0, 1, 0.0714322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.916517, 0, 1, 0, -1.78831, 0, 0, 1, 0.0723281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.949775, 0, 1, 0, -1.76931, 0, 0, 1, 0.0731355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.859547, 0, 1, 0, -1.81879, 0, 0, 1, 0.0932669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.89046, 0, 1, 0, -1.79019, 0, 0, 1, 0.0943445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.911632, 0, 1, 0, -1.77574, 0, 0, 1, 0.0950348, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.85425e-07, 0, 1, 0, -2.61372, 0, 0, 1, -0.0608892, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.704177, 0, 1, 0, -1.93614, 0, 0, 1, 0.0524461, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.737825, 0, 1, 0, -1.90356, 0, 0, 1, 0.0542314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.771473, 0, 1, 0, -1.87098, 0, 0, 1, 0.0560166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.704177, 0, 1, 0, -1.93615, 0, 0, 1, 0.0524462, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.738521, 0, 1, 0, -1.90748, 0, 0, 1, 0.0507728, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.772866, 0, 1, 0, -1.87882, 0, 0, 1, 0.0490994, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 4.15769e-10, 0, 1, 0, -2.8231, 0, 0, 1, -0.110199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.30511e-07, 0, 1, 0, -2.75761, 0, 0, 1, -0.149277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.05527e-07, 0, 1, 0, -2.68558, 0, 0, 1, -0.149996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0689662, 0, 1, 0, -2.74839, 0, 0, 1, -0.11509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0976472, 0, 1, 0, -2.67826, 0, 0, 1, -0.0996865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0942838, 0, 1, 0, -2.61583, 0, 0, 1, -0.0909168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0689659, 0, 1, 0, -2.74839, 0, 0, 1, -0.11509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.097647, 0, 1, 0, -2.67826, 0, 0, 1, -0.0996866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0942837, 0, 1, 0, -2.61584, 0, 0, 1, -0.090917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00262859, 0, 1, 0, -2.83393, 0, 0, 1, -0.108479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0197257, 0, 1, 0, -2.77095, 0, 0, 1, -0.155151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0105073, 0, 1, 0, -2.70259, 0, 0, 1, -0.173989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.017476, 0, 1, 0, -2.64896, 0, 0, 1, -0.160259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0531529, 0, 1, 0, -2.70318, 0, 0, 1, -0.138784, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0517336, 0, 1, 0, -2.65734, 0, 0, 1, -0.12714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0446905, 0, 1, 0, -2.70349, 0, 0, 1, -0.14555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0430004, 0, 1, 0, -2.6566, 0, 0, 1, -0.135726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108251, 0, 1, 0, -2.76957, 0, 0, 1, -0.0572863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134059, 0, 1, 0, -2.68546, 0, 0, 1, -0.0468466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135836, 0, 1, 0, -2.60521, 0, 0, 1, -0.0495764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0953274, 0, 1, 0, -2.54857, 0, 0, 1, -0.0760328, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15798, 0, 1, 0, -2.62666, 0, 0, 1, -0.0121428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132643, 0, 1, 0, -2.54955, 0, 0, 1, -0.0319189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107633, 0, 1, 0, -2.58886, 0, 0, 1, -0.0819567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.137446, 0, 1, 0, -2.73615, 0, 0, 1, -0.00875169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169919, 0, 1, 0, -2.6579, 0, 0, 1, 0.0209157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134223, 0, 1, 0, -2.71788, 0, 0, 1, 0.000544084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143602, 0, 1, 0, -2.61548, 0, 0, 1, 0.00975176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110348, 0, 1, 0, -2.53383, 0, 0, 1, -0.0188395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15899, 0, 1, 0, -2.65846, 0, 0, 1, 0.0105437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162902, 0, 1, 0, -2.58094, 0, 0, 1, 0.0208794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131139, 0, 1, 0, -2.64947, 0, 0, 1, -0.019857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112396, 0, 1, 0, -2.56164, 0, 0, 1, -0.0140648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0724507, 0, 1, 0, -2.49845, 0, 0, 1, -0.0255897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1114, 0, 1, 0, -2.53896, 0, 0, 1, 0.0117221, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150904, 0, 1, 0, -2.67324, 0, 0, 1, 0.0217043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167656, 0, 1, 0, -2.60762, 0, 0, 1, 0.0522201, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108252, 0, 1, 0, -2.76957, 0, 0, 1, -0.0572864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134059, 0, 1, 0, -2.68546, 0, 0, 1, -0.0468469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135836, 0, 1, 0, -2.60521, 0, 0, 1, -0.0495765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0953273, 0, 1, 0, -2.54857, 0, 0, 1, -0.0760329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15798, 0, 1, 0, -2.62666, 0, 0, 1, -0.0121432, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132643, 0, 1, 0, -2.54955, 0, 0, 1, -0.0319194, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107633, 0, 1, 0, -2.58886, 0, 0, 1, -0.0819565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.137446, 0, 1, 0, -2.73615, 0, 0, 1, -0.00875157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169919, 0, 1, 0, -2.6579, 0, 0, 1, 0.0209158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134223, 0, 1, 0, -2.71788, 0, 0, 1, 0.00054408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143603, 0, 1, 0, -2.61548, 0, 0, 1, 0.00975178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.110349, 0, 1, 0, -2.53383, 0, 0, 1, -0.0188392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15899, 0, 1, 0, -2.65846, 0, 0, 1, 0.0105437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162902, 0, 1, 0, -2.58094, 0, 0, 1, 0.0208793, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131139, 0, 1, 0, -2.64947, 0, 0, 1, -0.019857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112396, 0, 1, 0, -2.56164, 0, 0, 1, -0.014065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0724506, 0, 1, 0, -2.49845, 0, 0, 1, -0.0255896, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1114, 0, 1, 0, -2.53896, 0, 0, 1, 0.0117224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150904, 0, 1, 0, -2.67324, 0, 0, 1, 0.0217043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167656, 0, 1, 0, -2.60762, 0, 0, 1, 0.0522204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0267907, 0, 1, 0, -2.54497, 0, 0, 1, 0.1084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0470449, 0, 1, 0, -2.48782, 0, 0, 1, 0.106732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0103099, 0, 1, 0, -2.49984, 0, 0, 1, 0.106319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0582962, 0, 1, 0, -2.51414, 0, 0, 1, 0.0817511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0267902, 0, 1, 0, -2.54497, 0, 0, 1, 0.1084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0470443, 0, 1, 0, -2.48782, 0, 0, 1, 0.106732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.010309, 0, 1, 0, -2.49984, 0, 0, 1, 0.106319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0582956, 0, 1, 0, -2.51414, 0, 0, 1, 0.0817512, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.63181e-09, 0, 1, 0, -2.8231, 0, 0, 1, -0.110199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.30376e-07, 0, 1, 0, -2.75761, 0, 0, 1, -0.149277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.06783e-07, 0, 1, 0, -2.68558, 0, 0, 1, -0.149996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0689662, 0, 1, 0, -2.74839, 0, 0, 1, -0.11509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0976472, 0, 1, 0, -2.67826, 0, 0, 1, -0.0996865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0942838, 0, 1, 0, -2.61583, 0, 0, 1, -0.0909168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0689659, 0, 1, 0, -2.74839, 0, 0, 1, -0.11509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.097647, 0, 1, 0, -2.67826, 0, 0, 1, -0.0996866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0942837, 0, 1, 0, -2.61584, 0, 0, 1, -0.090917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.00262859, 0, 1, 0, -2.83393, 0, 0, 1, -0.108479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0197257, 0, 1, 0, -2.77095, 0, 0, 1, -0.155151, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0105073, 0, 1, 0, -2.70259, 0, 0, 1, -0.173989, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.017476, 0, 1, 0, -2.64896, 0, 0, 1, -0.160259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0531529, 0, 1, 0, -2.70318, 0, 0, 1, -0.138784, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0517336, 0, 1, 0, -2.65734, 0, 0, 1, -0.12714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0446905, 0, 1, 0, -2.70349, 0, 0, 1, -0.14555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0430004, 0, 1, 0, -2.6566, 0, 0, 1, -0.135726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108251, 0, 1, 0, -2.76957, 0, 0, 1, -0.0572863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134059, 0, 1, 0, -2.68546, 0, 0, 1, -0.0468466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135836, 0, 1, 0, -2.60521, 0, 0, 1, -0.0495764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0953274, 0, 1, 0, -2.54857, 0, 0, 1, -0.0760328, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15798, 0, 1, 0, -2.62666, 0, 0, 1, -0.0121428, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132643, 0, 1, 0, -2.54955, 0, 0, 1, -0.0319189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107633, 0, 1, 0, -2.58886, 0, 0, 1, -0.0819567, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.137446, 0, 1, 0, -2.73615, 0, 0, 1, -0.00875168, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169919, 0, 1, 0, -2.6579, 0, 0, 1, 0.0209158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134223, 0, 1, 0, -2.71788, 0, 0, 1, 0.000544084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143602, 0, 1, 0, -2.61548, 0, 0, 1, 0.00975175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.110348, 0, 1, 0, -2.53383, 0, 0, 1, -0.0188395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.15899, 0, 1, 0, -2.65846, 0, 0, 1, 0.0105437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162902, 0, 1, 0, -2.58094, 0, 0, 1, 0.0208794, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131139, 0, 1, 0, -2.64947, 0, 0, 1, -0.019857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.112396, 0, 1, 0, -2.56164, 0, 0, 1, -0.0140648, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0724507, 0, 1, 0, -2.49845, 0, 0, 1, -0.0255897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1114, 0, 1, 0, -2.53896, 0, 0, 1, 0.0117221, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150904, 0, 1, 0, -2.67324, 0, 0, 1, 0.0217043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.167656, 0, 1, 0, -2.60762, 0, 0, 1, 0.0522201, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108252, 0, 1, 0, -2.76957, 0, 0, 1, -0.0572864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134059, 0, 1, 0, -2.68546, 0, 0, 1, -0.0468469, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135836, 0, 1, 0, -2.60521, 0, 0, 1, -0.0495765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0953273, 0, 1, 0, -2.54857, 0, 0, 1, -0.0760329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15798, 0, 1, 0, -2.62666, 0, 0, 1, -0.0121432, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132643, 0, 1, 0, -2.54955, 0, 0, 1, -0.0319194, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107633, 0, 1, 0, -2.58886, 0, 0, 1, -0.0819565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.137446, 0, 1, 0, -2.73615, 0, 0, 1, -0.00875157, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169919, 0, 1, 0, -2.6579, 0, 0, 1, 0.0209158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134223, 0, 1, 0, -2.71788, 0, 0, 1, 0.000544088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143603, 0, 1, 0, -2.61548, 0, 0, 1, 0.00975178, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.110349, 0, 1, 0, -2.53383, 0, 0, 1, -0.0188392, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15899, 0, 1, 0, -2.65846, 0, 0, 1, 0.0105437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162902, 0, 1, 0, -2.58094, 0, 0, 1, 0.0208793, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131139, 0, 1, 0, -2.64947, 0, 0, 1, -0.019857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.112396, 0, 1, 0, -2.56164, 0, 0, 1, -0.014065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0724506, 0, 1, 0, -2.49845, 0, 0, 1, -0.0255896, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1114, 0, 1, 0, -2.53896, 0, 0, 1, 0.0117224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150904, 0, 1, 0, -2.67324, 0, 0, 1, 0.0217043, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.167656, 0, 1, 0, -2.60762, 0, 0, 1, 0.0522204, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0267907, 0, 1, 0, -2.54497, 0, 0, 1, 0.1084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0470449, 0, 1, 0, -2.48782, 0, 0, 1, 0.106732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0103099, 0, 1, 0, -2.49984, 0, 0, 1, 0.106319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0582962, 0, 1, 0, -2.51414, 0, 0, 1, 0.0817511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0267902, 0, 1, 0, -2.54497, 0, 0, 1, 0.1084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0470443, 0, 1, 0, -2.48782, 0, 0, 1, 0.106732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.010309, 0, 1, 0, -2.49984, 0, 0, 1, 0.106319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0582957, 0, 1, 0, -2.51414, 0, 0, 1, 0.0817511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120134, 0, 1, 0, -2.79382, 0, 0, 1, 0.124397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120134, 0, 1, 0, -2.79382, 0, 0, 1, 0.124397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120134, 0, 1, 0, -2.79382, 0, 0, 1, 0.124397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.120134, 0, 1, 0, -2.79382, 0, 0, 1, 0.124397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151781, 0, 1, 0, -2.83687, 0, 0, 1, 0.181352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16099, 0, 1, 0, -2.80693, 0, 0, 1, 0.193193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170198, 0, 1, 0, -2.77698, 0, 0, 1, 0.205034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179407, 0, 1, 0, -2.74703, 0, 0, 1, 0.216874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188616, 0, 1, 0, -2.71709, 0, 0, 1, 0.228715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197825, 0, 1, 0, -2.68714, 0, 0, 1, 0.240556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207033, 0, 1, 0, -2.65719, 0, 0, 1, 0.252397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21178, 0, 1, 0, -2.62274, 0, 0, 1, 0.259845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.216526, 0, 1, 0, -2.58829, 0, 0, 1, 0.267294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221272, 0, 1, 0, -2.55384, 0, 0, 1, 0.274742, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226018, 0, 1, 0, -2.51939, 0, 0, 1, 0.282191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230764, 0, 1, 0, -2.48495, 0, 0, 1, 0.289639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.23551, 0, 1, 0, -2.4505, 0, 0, 1, 0.297088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240814, 0, 1, 0, -2.41756, 0, 0, 1, 0.308192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246117, 0, 1, 0, -2.38463, 0, 0, 1, 0.319295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251421, 0, 1, 0, -2.3517, 0, 0, 1, 0.330399, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256724, 0, 1, 0, -2.31877, 0, 0, 1, 0.341502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262028, 0, 1, 0, -2.28583, 0, 0, 1, 0.352606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.267331, 0, 1, 0, -2.2529, 0, 0, 1, 0.36371, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268524, 0, 1, 0, -2.22953, 0, 0, 1, 0.379405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.269716, 0, 1, 0, -2.20615, 0, 0, 1, 0.395101, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151781, 0, 1, 0, -2.83687, 0, 0, 1, 0.181352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16099, 0, 1, 0, -2.80692, 0, 0, 1, 0.193193, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170199, 0, 1, 0, -2.77698, 0, 0, 1, 0.205034, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179407, 0, 1, 0, -2.74703, 0, 0, 1, 0.216875, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188616, 0, 1, 0, -2.71708, 0, 0, 1, 0.228715, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197825, 0, 1, 0, -2.68714, 0, 0, 1, 0.240556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207033, 0, 1, 0, -2.65719, 0, 0, 1, 0.252397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.21178, 0, 1, 0, -2.62274, 0, 0, 1, 0.259846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216526, 0, 1, 0, -2.58829, 0, 0, 1, 0.267294, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221272, 0, 1, 0, -2.55384, 0, 0, 1, 0.274743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226018, 0, 1, 0, -2.51939, 0, 0, 1, 0.282192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230764, 0, 1, 0, -2.48495, 0, 0, 1, 0.28964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.235511, 0, 1, 0, -2.4505, 0, 0, 1, 0.297089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240814, 0, 1, 0, -2.41756, 0, 0, 1, 0.308192, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246118, 0, 1, 0, -2.38463, 0, 0, 1, 0.319296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251421, 0, 1, 0, -2.3517, 0, 0, 1, 0.3304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256725, 0, 1, 0, -2.31877, 0, 0, 1, 0.341503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.262028, 0, 1, 0, -2.28583, 0, 0, 1, 0.352607, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.267331, 0, 1, 0, -2.2529, 0, 0, 1, 0.363711, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268524, 0, 1, 0, -2.22953, 0, 0, 1, 0.379406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.269717, 0, 1, 0, -2.20615, 0, 0, 1, 0.395101, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198328, 0, 1, 0, -2.79445, 0, 0, 1, 0.225995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207977, 0, 1, 0, -2.7851, 0, 0, 1, 0.237361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217627, 0, 1, 0, -2.77575, 0, 0, 1, 0.248726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.227277, 0, 1, 0, -2.7664, 0, 0, 1, 0.260092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.236926, 0, 1, 0, -2.75706, 0, 0, 1, 0.271457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246576, 0, 1, 0, -2.74771, 0, 0, 1, 0.282822, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256226, 0, 1, 0, -2.73836, 0, 0, 1, 0.294188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261524, 0, 1, 0, -2.72367, 0, 0, 1, 0.295071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.266823, 0, 1, 0, -2.70897, 0, 0, 1, 0.295954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.272121, 0, 1, 0, -2.69427, 0, 0, 1, 0.296838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.27742, 0, 1, 0, -2.67957, 0, 0, 1, 0.297721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.282719, 0, 1, 0, -2.66488, 0, 0, 1, 0.298604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.323735, 0, 1, 0, -2.14484, 0, 0, 1, 0.453931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.338728, 0, 1, 0, -2.1264, 0, 0, 1, 0.473995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.35372, 0, 1, 0, -2.10796, 0, 0, 1, 0.49406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.368713, 0, 1, 0, -2.08953, 0, 0, 1, 0.514124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.383706, 0, 1, 0, -2.07109, 0, 0, 1, 0.534188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.398699, 0, 1, 0, -2.05266, 0, 0, 1, 0.554253, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.413692, 0, 1, 0, -2.03422, 0, 0, 1, 0.574317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.428685, 0, 1, 0, -2.01578, 0, 0, 1, 0.594382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219427, 0, 1, 0, -2.13187, 0, 0, 1, 0.498364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228325, 0, 1, 0, -2.11181, 0, 0, 1, 0.510356, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.237223, 0, 1, 0, -2.09174, 0, 0, 1, 0.522348, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.246121, 0, 1, 0, -2.07167, 0, 0, 1, 0.53434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.255019, 0, 1, 0, -2.05161, 0, 0, 1, 0.546332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.263917, 0, 1, 0, -2.03154, 0, 0, 1, 0.558325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.272815, 0, 1, 0, -2.01148, 0, 0, 1, 0.570317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.281713, 0, 1, 0, -1.99141, 0, 0, 1, 0.582309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280298, 0, 1, 0, -2.06125, 0, 0, 1, 0.421354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295545, 0, 1, 0, -2.04427, 0, 0, 1, 0.442486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310793, 0, 1, 0, -2.02729, 0, 0, 1, 0.463618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.326041, 0, 1, 0, -2.01032, 0, 0, 1, 0.484751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.341289, 0, 1, 0, -1.99334, 0, 0, 1, 0.505883, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.344673, 0, 1, 0, -2.18564, 0, 0, 1, 0.324726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.357142, 0, 1, 0, -2.1599, 0, 0, 1, 0.336287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.369611, 0, 1, 0, -2.13415, 0, 0, 1, 0.347849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.38208, 0, 1, 0, -2.1084, 0, 0, 1, 0.359411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.394549, 0, 1, 0, -2.08265, 0, 0, 1, 0.370973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.415503, 0, 1, 0, -2.0648, 0, 0, 1, 0.390025, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.436457, 0, 1, 0, -2.04694, 0, 0, 1, 0.409077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.457412, 0, 1, 0, -2.02909, 0, 0, 1, 0.428129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179726, 0, 1, 0, -2.16381, 0, 0, 1, 0.375084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.164182, 0, 1, 0, -2.13886, 0, 0, 1, 0.407964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.148638, 0, 1, 0, -2.1139, 0, 0, 1, 0.440845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.133094, 0, 1, 0, -2.08895, 0, 0, 1, 0.473726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0983562, 0, 1, 0, -2.83742, 0, 0, 1, 0.135277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103467, 0, 1, 0, -2.85024, 0, 0, 1, 0.139538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108577, 0, 1, 0, -2.86307, 0, 0, 1, 0.143799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.113688, 0, 1, 0, -2.87589, 0, 0, 1, 0.14806, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118798, 0, 1, 0, -2.88872, 0, 0, 1, 0.152321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123909, 0, 1, 0, -2.90155, 0, 0, 1, 0.156582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.179748, 0, 1, 0, -2.8359, 0, 0, 1, 0.196231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189686, 0, 1, 0, -2.83672, 0, 0, 1, 0.212213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199624, 0, 1, 0, -2.83754, 0, 0, 1, 0.228194, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.209563, 0, 1, 0, -2.83836, 0, 0, 1, 0.244176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.219501, 0, 1, 0, -2.83918, 0, 0, 1, 0.260158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.22944, 0, 1, 0, -2.84, 0, 0, 1, 0.27614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198328, 0, 1, 0, -2.79445, 0, 0, 1, 0.225995, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207977, 0, 1, 0, -2.7851, 0, 0, 1, 0.237361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.217627, 0, 1, 0, -2.77575, 0, 0, 1, 0.248726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.227277, 0, 1, 0, -2.7664, 0, 0, 1, 0.260092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236926, 0, 1, 0, -2.75706, 0, 0, 1, 0.271457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246576, 0, 1, 0, -2.74771, 0, 0, 1, 0.282823, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256226, 0, 1, 0, -2.73836, 0, 0, 1, 0.294188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261524, 0, 1, 0, -2.72367, 0, 0, 1, 0.295071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.266823, 0, 1, 0, -2.70897, 0, 0, 1, 0.295954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.272121, 0, 1, 0, -2.69427, 0, 0, 1, 0.296838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.27742, 0, 1, 0, -2.67957, 0, 0, 1, 0.297721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.282719, 0, 1, 0, -2.66488, 0, 0, 1, 0.298604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.323735, 0, 1, 0, -2.14484, 0, 0, 1, 0.453931, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.338728, 0, 1, 0, -2.1264, 0, 0, 1, 0.473996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.353721, 0, 1, 0, -2.10796, 0, 0, 1, 0.49406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.368714, 0, 1, 0, -2.08953, 0, 0, 1, 0.514124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.383707, 0, 1, 0, -2.07109, 0, 0, 1, 0.534189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.3987, 0, 1, 0, -2.05265, 0, 0, 1, 0.554253, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.413693, 0, 1, 0, -2.03422, 0, 0, 1, 0.574317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.428686, 0, 1, 0, -2.01578, 0, 0, 1, 0.594382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219428, 0, 1, 0, -2.13187, 0, 0, 1, 0.498364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228326, 0, 1, 0, -2.11181, 0, 0, 1, 0.510356, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.237224, 0, 1, 0, -2.09174, 0, 0, 1, 0.522349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.246122, 0, 1, 0, -2.07167, 0, 0, 1, 0.534341, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25502, 0, 1, 0, -2.05161, 0, 0, 1, 0.546333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.263918, 0, 1, 0, -2.03154, 0, 0, 1, 0.558325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.272816, 0, 1, 0, -2.01148, 0, 0, 1, 0.570317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.281713, 0, 1, 0, -1.99141, 0, 0, 1, 0.58231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280298, 0, 1, 0, -2.06125, 0, 0, 1, 0.421355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295546, 0, 1, 0, -2.04427, 0, 0, 1, 0.442487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.310793, 0, 1, 0, -2.02729, 0, 0, 1, 0.463619, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326041, 0, 1, 0, -2.01032, 0, 0, 1, 0.484751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.341289, 0, 1, 0, -1.99334, 0, 0, 1, 0.505883, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.356536, 0, 1, 0, -1.97636, 0, 0, 1, 0.527015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.371784, 0, 1, 0, -1.95939, 0, 0, 1, 0.548147, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.387032, 0, 1, 0, -1.94241, 0, 0, 1, 0.56928, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.344674, 0, 1, 0, -2.18564, 0, 0, 1, 0.324726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.357143, 0, 1, 0, -2.1599, 0, 0, 1, 0.336288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.369612, 0, 1, 0, -2.13415, 0, 0, 1, 0.34785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.382081, 0, 1, 0, -2.1084, 0, 0, 1, 0.359412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.394549, 0, 1, 0, -2.08265, 0, 0, 1, 0.370974, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.415503, 0, 1, 0, -2.0648, 0, 0, 1, 0.390026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.436458, 0, 1, 0, -2.04694, 0, 0, 1, 0.409077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.457412, 0, 1, 0, -2.02909, 0, 0, 1, 0.428129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179727, 0, 1, 0, -2.16381, 0, 0, 1, 0.375084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.164182, 0, 1, 0, -2.13886, 0, 0, 1, 0.407965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.148638, 0, 1, 0, -2.1139, 0, 0, 1, 0.440846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.133094, 0, 1, 0, -2.08895, 0, 0, 1, 0.473726, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0983564, 0, 1, 0, -2.83742, 0, 0, 1, 0.135277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103467, 0, 1, 0, -2.85024, 0, 0, 1, 0.139538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108577, 0, 1, 0, -2.86307, 0, 0, 1, 0.143799, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.113688, 0, 1, 0, -2.87589, 0, 0, 1, 0.14806, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118798, 0, 1, 0, -2.88872, 0, 0, 1, 0.152321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123909, 0, 1, 0, -2.90155, 0, 0, 1, 0.156582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.179747, 0, 1, 0, -2.8359, 0, 0, 1, 0.196231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189686, 0, 1, 0, -2.83672, 0, 0, 1, 0.212213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199624, 0, 1, 0, -2.83754, 0, 0, 1, 0.228194, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.209563, 0, 1, 0, -2.83836, 0, 0, 1, 0.244176, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.219501, 0, 1, 0, -2.83918, 0, 0, 1, 0.260158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.22944, 0, 1, 0, -2.84, 0, 0, 1, 0.27614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239635, 0, 1, 0, -2.59697, 0, 0, 1, 0.188361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258515, 0, 1, 0, -2.39967, 0, 0, 1, 0.189387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.307144, 0, 1, 0, -2.21068, 0, 0, 1, 0.218312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268101, 0, 1, 0, -2.67156, 0, 0, 1, 0.241327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.354083, 0, 1, 0, -2.47945, 0, 0, 1, 0.290628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.408695, 0, 1, 0, -2.27382, 0, 0, 1, 0.326384, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.242212, 0, 1, 0, -2.64727, 0, 0, 1, 0.329557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.271233, 0, 1, 0, -2.45335, 0, 0, 1, 0.401825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303175, 0, 1, 0, -2.2587, 0, 0, 1, 0.469174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153767, 0, 1, 0, -2.6506, 0, 0, 1, 0.317143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155806, 0, 1, 0, -2.47129, 0, 0, 1, 0.337564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116552, 0, 1, 0, -2.29564, 0, 0, 1, 0.328923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239635, 0, 1, 0, -2.59697, 0, 0, 1, 0.188361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258515, 0, 1, 0, -2.39967, 0, 0, 1, 0.189387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.307213, 0, 1, 0, -2.21054, 0, 0, 1, 0.218357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268101, 0, 1, 0, -2.67156, 0, 0, 1, 0.241326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.354072, 0, 1, 0, -2.47948, 0, 0, 1, 0.290622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.408629, 0, 1, 0, -2.27398, 0, 0, 1, 0.326318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.242212, 0, 1, 0, -2.64727, 0, 0, 1, 0.329557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.271229, 0, 1, 0, -2.45337, 0, 0, 1, 0.401819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.303143, 0, 1, 0, -2.25882, 0, 0, 1, 0.469106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153767, 0, 1, 0, -2.65061, 0, 0, 1, 0.317143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15581, 0, 1, 0, -2.47133, 0, 0, 1, 0.337563, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116563, 0, 1, 0, -2.29578, 0, 0, 1, 0.328896, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.239635, 0, 1, 0, -2.59697, 0, 0, 1, 0.188361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258515, 0, 1, 0, -2.39967, 0, 0, 1, 0.189387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.307144, 0, 1, 0, -2.21068, 0, 0, 1, 0.218312, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268101, 0, 1, 0, -2.67156, 0, 0, 1, 0.241327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.354083, 0, 1, 0, -2.47945, 0, 0, 1, 0.290628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.408695, 0, 1, 0, -2.27382, 0, 0, 1, 0.326384, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.242212, 0, 1, 0, -2.64727, 0, 0, 1, 0.329557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.271233, 0, 1, 0, -2.45335, 0, 0, 1, 0.401825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303175, 0, 1, 0, -2.2587, 0, 0, 1, 0.469174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153767, 0, 1, 0, -2.6506, 0, 0, 1, 0.317143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155806, 0, 1, 0, -2.47129, 0, 0, 1, 0.337564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116552, 0, 1, 0, -2.29564, 0, 0, 1, 0.328923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.239635, 0, 1, 0, -2.59697, 0, 0, 1, 0.188361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258515, 0, 1, 0, -2.39967, 0, 0, 1, 0.189387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.307213, 0, 1, 0, -2.21054, 0, 0, 1, 0.218357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268101, 0, 1, 0, -2.67156, 0, 0, 1, 0.241326, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.354072, 0, 1, 0, -2.47948, 0, 0, 1, 0.290622, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.408629, 0, 1, 0, -2.27398, 0, 0, 1, 0.326318, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.242212, 0, 1, 0, -2.64727, 0, 0, 1, 0.329557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.271229, 0, 1, 0, -2.45337, 0, 0, 1, 0.401819, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.303143, 0, 1, 0, -2.25882, 0, 0, 1, 0.469106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153767, 0, 1, 0, -2.65061, 0, 0, 1, 0.317143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15581, 0, 1, 0, -2.47133, 0, 0, 1, 0.337563, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116563, 0, 1, 0, -2.29578, 0, 0, 1, 0.328896, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-07, 0, 1, 0, -2.44807, 0, 0, 1, 0.0970293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -2.45336, 0, 0, 1, -0.0181089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.269422, 0, 1, 0, -0.711119, 0, 0, 1, -0.0427173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.305319, 0, 1, 0, -0.530437, 0, 0, 1, -0.0370031, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165474, 0, 1, 0, -0.708604, 0, 0, 1, -0.0336354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151234, 0, 1, 0, -0.54191, 0, 0, 1, -0.0283028, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.218157, 0, 1, 0, -0.695833, 0, 0, 1, -0.0604239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.218157, 0, 1, 0, -0.615509, 0, 0, 1, -0.0604239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378606, 0, 1, 0, -2.23645, 0, 0, 1, 0.0592223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351638, 0, 1, 0, -2.18981, 0, 0, 1, 0.00647045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.327201, 0, 1, 0, -2.15281, 0, 0, 1, 0.0573468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351639, 0, 1, 0, -2.18981, 0, 0, 1, 0.115908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330438, 0, 1, 0, -2.31721, 0, 0, 1, 0.0497412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.336974, 0, 1, 0, -2.31178, 0, 0, 1, 0.0475304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330438, 0, 1, 0, -2.31721, 0, 0, 1, 0.0669764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.336974, 0, 1, 0, -2.31179, 0, 0, 1, 0.0691874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.269422, 0, 1, 0, -0.711119, 0, 0, 1, -0.0427074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.305319, 0, 1, 0, -0.530436, 0, 0, 1, -0.0369969, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165474, 0, 1, 0, -0.708603, 0, 0, 1, -0.0336254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151234, 0, 1, 0, -0.541909, 0, 0, 1, -0.0282961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.218157, 0, 1, 0, -0.695833, 0, 0, 1, -0.0604239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.218157, 0, 1, 0, -0.615509, 0, 0, 1, -0.0604239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378607, 0, 1, 0, -2.23645, 0, 0, 1, 0.0592223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.351639, 0, 1, 0, -2.18981, 0, 0, 1, 0.00647047, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.327201, 0, 1, 0, -2.15281, 0, 0, 1, 0.0573468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.351639, 0, 1, 0, -2.18981, 0, 0, 1, 0.115908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330438, 0, 1, 0, -2.31721, 0, 0, 1, 0.0497558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.336975, 0, 1, 0, -2.31178, 0, 0, 1, 0.0475457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330437, 0, 1, 0, -2.31721, 0, 0, 1, 0.066991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.336973, 0, 1, 0, -2.31179, 0, 0, 1, 0.0692028, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-07, 0, 1, 0, -2.44807, 0, 0, 1, 0.0970293, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-08, 0, 1, 0, -2.45336, 0, 0, 1, -0.0181089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.269422, 0, 1, 0, -0.711119, 0, 0, 1, -0.0427173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.305319, 0, 1, 0, -0.530437, 0, 0, 1, -0.0370031, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.165474, 0, 1, 0, -0.708604, 0, 0, 1, -0.0336354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151234, 0, 1, 0, -0.54191, 0, 0, 1, -0.0283028, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.218157, 0, 1, 0, -0.695833, 0, 0, 1, -0.0604239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.218157, 0, 1, 0, -0.615509, 0, 0, 1, -0.0604239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378606, 0, 1, 0, -2.23645, 0, 0, 1, 0.0592223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330438, 0, 1, 0, -2.31721, 0, 0, 1, 0.0497412, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351638, 0, 1, 0, -2.18981, 0, 0, 1, 0.00647045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.327201, 0, 1, 0, -2.15281, 0, 0, 1, 0.0573468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351639, 0, 1, 0, -2.18981, 0, 0, 1, 0.115908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.336974, 0, 1, 0, -2.31178, 0, 0, 1, 0.0475304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330438, 0, 1, 0, -2.31721, 0, 0, 1, 0.0669764, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.336974, 0, 1, 0, -2.31179, 0, 0, 1, 0.0691874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.269422, 0, 1, 0, -0.711119, 0, 0, 1, -0.0427074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.305319, 0, 1, 0, -0.530436, 0, 0, 1, -0.0369969, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165474, 0, 1, 0, -0.708603, 0, 0, 1, -0.0336254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151234, 0, 1, 0, -0.541909, 0, 0, 1, -0.0282961, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.218157, 0, 1, 0, -0.695833, 0, 0, 1, -0.0604239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.218157, 0, 1, 0, -0.615509, 0, 0, 1, -0.0604239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378607, 0, 1, 0, -2.23645, 0, 0, 1, 0.0592223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330438, 0, 1, 0, -2.31721, 0, 0, 1, 0.0497558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.351639, 0, 1, 0, -2.18981, 0, 0, 1, 0.00647046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.327201, 0, 1, 0, -2.15281, 0, 0, 1, 0.0573468, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.351639, 0, 1, 0, -2.18981, 0, 0, 1, 0.115908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.336975, 0, 1, 0, -2.31178, 0, 0, 1, 0.0475457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330437, 0, 1, 0, -2.31721, 0, 0, 1, 0.066991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.336973, 0, 1, 0, -2.31179, 0, 0, 1, 0.0692028, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.71261, 0, 0, 1, -0.164802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0719357, 0, 1, 0, -1.71529, 0, 0, 1, -0.156842, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13683, 0, 1, 0, -1.72266, 0, 0, 1, -0.13368, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18833, 0, 1, 0, -1.73304, 0, 0, 1, -0.0974216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221395, 0, 1, 0, -1.7442, 0, 0, 1, -0.0514144, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232789, 0, 1, 0, -1.75405, 0, 0, 1, 2.12874e-09, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.221395, 0, 1, 0, -1.76002, 0, 0, 1, 0.0443261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18833, 0, 1, 0, -1.76314, 0, 0, 1, 0.0846876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13683, 0, 1, 0, -1.76408, 0, 0, 1, 0.116971, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0719357, 0, 1, 0, -1.76398, 0, 0, 1, 0.137817, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.76381, 0, 0, 1, 0.145021, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0719357, 0, 1, 0, -1.76398, 0, 0, 1, 0.137817, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13683, 0, 1, 0, -1.76408, 0, 0, 1, 0.116971, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18833, 0, 1, 0, -1.76314, 0, 0, 1, 0.0846876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221395, 0, 1, 0, -1.76002, 0, 0, 1, 0.0443261, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232789, 0, 1, 0, -1.75405, 0, 0, 1, -2.12874e-08, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221395, 0, 1, 0, -1.7442, 0, 0, 1, -0.0514144, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18833, 0, 1, 0, -1.73304, 0, 0, 1, -0.0974216, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13683, 0, 1, 0, -1.72266, 0, 0, 1, -0.13368, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0719357, 0, 1, 0, -1.71529, 0, 0, 1, -0.156842, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.4282e-09, 0, 1, 0, -1.66846, 0, 0, 1, -0.164802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0791762, 0, 1, 0, -1.67116, 0, 0, 1, -0.156454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150602, 0, 1, 0, -1.67861, 0, 0, 1, -0.132167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207286, 0, 1, 0, -1.68905, 0, 0, 1, -0.0941597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243679, 0, 1, 0, -1.70019, 0, 0, 1, -0.0459562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.25622, 0, 1, 0, -1.70989, 0, 0, 1, 0.00788374, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243679, 0, 1, 0, -1.71601, 0, 0, 1, 0.0569213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.207286, 0, 1, 0, -1.71915, 0, 0, 1, 0.101525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150602, 0, 1, 0, -1.72003, 0, 0, 1, 0.13717, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0791762, 0, 1, 0, -1.71985, 0, 0, 1, 0.16017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.25663e-08, 0, 1, 0, -1.71966, 0, 0, 1, 0.168117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0791762, 0, 1, 0, -1.71985, 0, 0, 1, 0.16017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150602, 0, 1, 0, -1.72003, 0, 0, 1, 0.13717, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207286, 0, 1, 0, -1.71915, 0, 0, 1, 0.101525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243679, 0, 1, 0, -1.71601, 0, 0, 1, 0.0569213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25622, 0, 1, 0, -1.70989, 0, 0, 1, 0.00788373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243679, 0, 1, 0, -1.70019, 0, 0, 1, -0.0459562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.207286, 0, 1, 0, -1.68905, 0, 0, 1, -0.0941597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.150602, 0, 1, 0, -1.67861, 0, 0, 1, -0.132167, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0791762, 0, 1, 0, -1.67116, 0, 0, 1, -0.156454, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.68252e-09, 0, 1, 0, -1.6243, 0, 0, 1, -0.164802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0850499, 0, 1, 0, -1.62703, 0, 0, 1, -0.156126, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161774, 0, 1, 0, -1.63454, 0, 0, 1, -0.13089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222663, 0, 1, 0, -1.64503, 0, 0, 1, -0.0914077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261757, 0, 1, 0, -1.65615, 0, 0, 1, -0.041352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.275227, 0, 1, 0, -1.66574, 0, 0, 1, 0.0145327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261757, 0, 1, 0, -1.67197, 0, 0, 1, 0.0675502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222663, 0, 1, 0, -1.67512, 0, 0, 1, 0.115736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161774, 0, 1, 0, -1.67596, 0, 0, 1, 0.154219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0850499, 0, 1, 0, -1.67572, 0, 0, 1, 0.17904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.34985e-08, 0, 1, 0, -1.6755, 0, 0, 1, 0.187613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850499, 0, 1, 0, -1.67572, 0, 0, 1, 0.17904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161774, 0, 1, 0, -1.67596, 0, 0, 1, 0.154219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222663, 0, 1, 0, -1.67512, 0, 0, 1, 0.115736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261756, 0, 1, 0, -1.67197, 0, 0, 1, 0.0675502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.275227, 0, 1, 0, -1.66574, 0, 0, 1, 0.0145328, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261756, 0, 1, 0, -1.65615, 0, 0, 1, -0.041352, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222663, 0, 1, 0, -1.64503, 0, 0, 1, -0.0914077, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161774, 0, 1, 0, -1.63454, 0, 0, 1, -0.13089, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850499, 0, 1, 0, -1.62703, 0, 0, 1, -0.156126, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.88688e-09, 0, 1, 0, -1.58015, 0, 0, 1, -0.164802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0897696, 0, 1, 0, -1.58289, 0, 0, 1, -0.155839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170752, 0, 1, 0, -1.59045, 0, 0, 1, -0.129768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.23502, 0, 1, 0, -1.60097, 0, 0, 1, -0.0889897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.276283, 0, 1, 0, -1.61208, 0, 0, 1, -0.0373071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290501, 0, 1, 0, -1.62158, 0, 0, 1, 0.0203729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.276283, 0, 1, 0, -1.6279, 0, 0, 1, 0.0768161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.23502, 0, 1, 0, -1.63107, 0, 0, 1, 0.128086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170752, 0, 1, 0, -1.63187, 0, 0, 1, 0.169011, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0897696, 0, 1, 0, -1.63159, 0, 0, 1, 0.195397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.42476e-08, 0, 1, 0, -1.63134, 0, 0, 1, 0.204509, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0897697, 0, 1, 0, -1.63159, 0, 0, 1, 0.195397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170752, 0, 1, 0, -1.63187, 0, 0, 1, 0.169011, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.23502, 0, 1, 0, -1.63107, 0, 0, 1, 0.128086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.276283, 0, 1, 0, -1.6279, 0, 0, 1, 0.0768161, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.290501, 0, 1, 0, -1.62158, 0, 0, 1, 0.0203729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.276283, 0, 1, 0, -1.61208, 0, 0, 1, -0.0373071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.23502, 0, 1, 0, -1.60097, 0, 0, 1, -0.0889897, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170752, 0, 1, 0, -1.59045, 0, 0, 1, -0.129768, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0897697, 0, 1, 0, -1.58289, 0, 0, 1, -0.155839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.04979e-09, 0, 1, 0, -1.53599, 0, 0, 1, -0.164802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0935321, 0, 1, 0, -1.53875, 0, 0, 1, -0.155573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177909, 0, 1, 0, -1.54634, 0, 0, 1, -0.128734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.24487, 0, 1, 0, -1.55689, 0, 0, 1, -0.0867613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287862, 0, 1, 0, -1.56799, 0, 0, 1, -0.03358, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.302676, 0, 1, 0, -1.57743, 0, 0, 1, 0.0257535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287862, 0, 1, 0, -1.58381, 0, 0, 1, 0.085228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.24487, 0, 1, 0, -1.58699, 0, 0, 1, 0.139225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177909, 0, 1, 0, -1.58776, 0, 0, 1, 0.18231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0935321, 0, 1, 0, -1.58744, 0, 0, 1, 0.21008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.48448e-08, 0, 1, 0, -1.58719, 0, 0, 1, 0.219669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0935321, 0, 1, 0, -1.58744, 0, 0, 1, 0.21008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177909, 0, 1, 0, -1.58776, 0, 0, 1, 0.18231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.24487, 0, 1, 0, -1.58699, 0, 0, 1, 0.139225, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287862, 0, 1, 0, -1.58381, 0, 0, 1, 0.085228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.302676, 0, 1, 0, -1.57743, 0, 0, 1, 0.0257535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287862, 0, 1, 0, -1.56799, 0, 0, 1, -0.0335801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.24487, 0, 1, 0, -1.55689, 0, 0, 1, -0.0867613, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177909, 0, 1, 0, -1.54634, 0, 0, 1, -0.128734, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0935321, 0, 1, 0, -1.53875, 0, 0, 1, -0.155573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.17904e-09, 0, 1, 0, -1.49183, 0, 0, 1, -0.164802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0965173, 0, 1, 0, -1.49461, 0, 0, 1, -0.155317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183587, 0, 1, 0, -1.50223, 0, 0, 1, -0.127735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252685, 0, 1, 0, -1.5128, 0, 0, 1, -0.0846099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29705, 0, 1, 0, -1.52389, 0, 0, 1, -0.029982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.312336, 0, 1, 0, -1.53327, 0, 0, 1, 0.0309474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.29705, 0, 1, 0, -1.53971, 0, 0, 1, 0.0931996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252685, 0, 1, 0, -1.54289, 0, 0, 1, 0.149695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183587, 0, 1, 0, -1.54365, 0, 0, 1, 0.194758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0965173, 0, 1, 0, -1.5433, 0, 0, 1, 0.223797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.53185e-08, 0, 1, 0, -1.54303, 0, 0, 1, 0.233822, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0965173, 0, 1, 0, -1.5433, 0, 0, 1, 0.223797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183587, 0, 1, 0, -1.54365, 0, 0, 1, 0.194758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252685, 0, 1, 0, -1.54289, 0, 0, 1, 0.149695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.29705, 0, 1, 0, -1.53971, 0, 0, 1, 0.0931996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.312336, 0, 1, 0, -1.53327, 0, 0, 1, 0.0309474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.29705, 0, 1, 0, -1.52389, 0, 0, 1, -0.029982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.252685, 0, 1, 0, -1.5128, 0, 0, 1, -0.0846099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183587, 0, 1, 0, -1.50223, 0, 0, 1, -0.127735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0965173, 0, 1, 0, -1.49461, 0, 0, 1, -0.155317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -4.28172e-09, 0, 1, 0, -1.44768, 0, 0, 1, -0.164802, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0988886, 0, 1, 0, -1.45046, 0, 0, 1, -0.15506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188097, 0, 1, 0, -1.4581, 0, 0, 1, -0.126735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258894, 0, 1, 0, -1.46869, 0, 0, 1, -0.0824544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.304348, 0, 1, 0, -1.47978, 0, 0, 1, -0.0263771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.32001, 0, 1, 0, -1.48911, 0, 0, 1, 0.0361511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.304348, 0, 1, 0, -1.4956, 0, 0, 1, 0.10105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.258894, 0, 1, 0, -1.49879, 0, 0, 1, 0.159927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.188097, 0, 1, 0, -1.49952, 0, 0, 1, 0.206874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0988886, 0, 1, 0, -1.49915, 0, 0, 1, 0.23712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.56949e-08, 0, 1, 0, -1.49888, 0, 0, 1, 0.247561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0988887, 0, 1, 0, -1.49915, 0, 0, 1, 0.23712, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188097, 0, 1, 0, -1.49952, 0, 0, 1, 0.206874, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258894, 0, 1, 0, -1.49879, 0, 0, 1, 0.159927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.304348, 0, 1, 0, -1.4956, 0, 0, 1, 0.10105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.32001, 0, 1, 0, -1.48911, 0, 0, 1, 0.0361511, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.304348, 0, 1, 0, -1.47978, 0, 0, 1, -0.0263771, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.258894, 0, 1, 0, -1.46869, 0, 0, 1, -0.0824544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.188097, 0, 1, 0, -1.4581, 0, 0, 1, -0.126735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0988887, 0, 1, 0, -1.45046, 0, 0, 1, -0.15506, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31021, 0, 1, 0, -1.45148, 0, 0, 1, 0.109004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.26388, 0, 1, 0, -1.45467, 0, 0, 1, 0.170238, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19172, 0, 1, 0, -1.45539, 0, 0, 1, 0.219051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100793, 0, 1, 0, -1.45501, 0, 0, 1, 0.250493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.59972e-08, 0, 1, 0, -1.45472, 0, 0, 1, 0.261346, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100793, 0, 1, 0, -1.45501, 0, 0, 1, 0.250493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.19172, 0, 1, 0, -1.45539, 0, 0, 1, 0.219051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.26388, 0, 1, 0, -1.45467, 0, 0, 1, 0.170238, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31021, 0, 1, 0, -1.45148, 0, 0, 1, 0.109004, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.194703, 0, 1, 0, -1.41126, 0, 0, 1, 0.231559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102361, 0, 1, 0, -1.41086, 0, 0, 1, 0.264224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.62461e-08, 0, 1, 0, -1.41056, 0, 0, 1, 0.275498, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102361, 0, 1, 0, -1.41086, 0, 0, 1, 0.264224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.194703, 0, 1, 0, -1.41126, 0, 0, 1, 0.231559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197265, 0, 1, 0, -1.36713, 0, 0, 1, 0.244546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103707, 0, 1, 0, -1.36671, 0, 0, 1, 0.278489, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.64597e-08, 0, 1, 0, -1.36641, 0, 0, 1, 0.290205, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103707, 0, 1, 0, -1.36671, 0, 0, 1, 0.278489, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.197263, 0, 1, 0, -1.36713, 0, 0, 1, 0.244542, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199585, 0, 1, 0, -1.323, 0, 0, 1, 0.258022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.104928, 0, 1, 0, -1.32256, 0, 0, 1, 0.293334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.66535e-08, 0, 1, 0, -1.32225, 0, 0, 1, 0.305519, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104928, 0, 1, 0, -1.32256, 0, 0, 1, 0.293334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199586, 0, 1, 0, -1.323, 0, 0, 1, 0.258022, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201824, 0, 1, 0, -1.27888, 0, 0, 1, 0.271895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.106105, 0, 1, 0, -1.27842, 0, 0, 1, 0.308669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.68403e-08, 0, 1, 0, -1.2781, 0, 0, 1, 0.321357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.106105, 0, 1, 0, -1.27842, 0, 0, 1, 0.308669, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201824, 0, 1, 0, -1.27888, 0, 0, 1, 0.271895, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204102, 0, 1, 0, -1.23477, 0, 0, 1, 0.285936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107303, 0, 1, 0, -1.23427, 0, 0, 1, 0.324275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.70304e-08, 0, 1, 0, -1.23394, 0, 0, 1, 0.337502, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107303, 0, 1, 0, -1.23427, 0, 0, 1, 0.324275, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204102, 0, 1, 0, -1.23477, 0, 0, 1, 0.285936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20651, 0, 1, 0, -1.19066, 0, 0, 1, 0.299792, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108569, 0, 1, 0, -1.19013, 0, 0, 1, 0.339797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.72313e-08, 0, 1, 0, -1.18978, 0, 0, 1, 0.353598, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108569, 0, 1, 0, -1.19013, 0, 0, 1, 0.339797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20651, 0, 1, 0, -1.19066, 0, 0, 1, 0.299792, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.190963, 0, 1, 0, -1.06929, 0, 0, 1, 0.420427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117524, 0, 1, 0, -1.06929, 0, 0, 1, 0.420427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.220264, 0, 1, 0, -0.991438, 0, 0, 1, 0.446611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155408, 0, 1, 0, -0.989002, 0, 0, 1, 0.446611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.255045, 0, 1, 0, -0.912712, 0, 0, 1, 0.471514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.199273, 0, 1, 0, -0.909084, 0, 0, 1, 0.471514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295876, 0, 1, 0, -0.83232, 0, 0, 1, 0.495649, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.249771, 0, 1, 0, -0.828485, 0, 0, 1, 0.495649, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.343328, 0, 1, 0, -0.749473, 0, 0, 1, 0.519527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.307554, 0, 1, 0, -0.746156, 0, 0, 1, 0.519527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.397974, 0, 1, 0, -0.663382, 0, 0, 1, 0.543662, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.373272, 0, 1, 0, -0.66105, 0, 0, 1, 0.543662, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.460383, 0, 1, 0, -0.573259, 0, 0, 1, 0.568565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.447579, 0, 1, 0, -0.572119, 0, 0, 1, 0.568565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.531127, 0, 1, 0, -0.478315, 0, 0, 1, 0.59475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.531126, 0, 1, 0, -0.478315, 0, 0, 1, 0.59475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.190963, 0, 1, 0, -1.06929, 0, 0, 1, 0.420427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117524, 0, 1, 0, -1.06929, 0, 0, 1, 0.420427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.220264, 0, 1, 0, -0.991438, 0, 0, 1, 0.446611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155408, 0, 1, 0, -0.989002, 0, 0, 1, 0.446611, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.255045, 0, 1, 0, -0.912712, 0, 0, 1, 0.471514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199273, 0, 1, 0, -0.909084, 0, 0, 1, 0.471514, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295876, 0, 1, 0, -0.83232, 0, 0, 1, 0.495649, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.249771, 0, 1, 0, -0.828485, 0, 0, 1, 0.495649, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.343328, 0, 1, 0, -0.749473, 0, 0, 1, 0.519527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.307554, 0, 1, 0, -0.746156, 0, 0, 1, 0.519527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.397974, 0, 1, 0, -0.663382, 0, 0, 1, 0.543662, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.373272, 0, 1, 0, -0.66105, 0, 0, 1, 0.543662, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460383, 0, 1, 0, -0.573259, 0, 0, 1, 0.568565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.447579, 0, 1, 0, -0.572119, 0, 0, 1, 0.568565, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.531127, 0, 1, 0, -0.478315, 0, 0, 1, 0.59475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.531126, 0, 1, 0, -0.478315, 0, 0, 1, 0.59475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290584, 0, 1, 0, -1.715, 0, 0, 1, -0.0673448, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.290584, 0, 1, 0, -1.715, 0, 0, 1, -0.0673448, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0941725, 0, 1, 0, -1.91249, 0, 0, 1, 0.0527364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10964, 0, 1, 0, -1.81866, 0, 0, 1, 0.12917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.138597, 0, 1, 0, -1.72483, 0, 0, 1, 0.186628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17805, 0, 1, 0, -1.63101, 0, 0, 1, 0.228498, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225246, 0, 1, 0, -1.53718, 0, 0, 1, 0.257965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.277675, 0, 1, 0, -1.44335, 0, 0, 1, 0.278011, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.333068, 0, 1, 0, -1.34953, 0, 0, 1, 0.291417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.389396, 0, 1, 0, -1.2557, 0, 0, 1, 0.30076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444873, 0, 1, 0, -1.16187, 0, 0, 1, 0.308417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.497954, 0, 1, 0, -1.06804, 0, 0, 1, 0.316562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.547336, 0, 1, 0, -0.974217, 0, 0, 1, 0.327166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.591958, 0, 1, 0, -0.88039, 0, 0, 1, 0.341997, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.630999, 0, 1, 0, -0.786563, 0, 0, 1, 0.362623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.66388, 0, 1, 0, -0.692736, 0, 0, 1, 0.390408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.690264, 0, 1, 0, -0.598909, 0, 0, 1, 0.426515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.710056, 0, 1, 0, -0.505081, 0, 0, 1, 0.471904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.723401, 0, 1, 0, -0.411254, 0, 0, 1, 0.527332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.730686, 0, 1, 0, -0.317427, 0, 0, 1, 0.593356, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.732541, 0, 1, 0, -0.2236, 0, 0, 1, 0.670328, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.729835, 0, 1, 0, -0.129773, 0, 0, 1, 0.7584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0941725, 0, 1, 0, -1.91249, 0, 0, 1, 0.0527364, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10964, 0, 1, 0, -1.81866, 0, 0, 1, 0.12917, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138597, 0, 1, 0, -1.72483, 0, 0, 1, 0.186628, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17805, 0, 1, 0, -1.63101, 0, 0, 1, 0.228498, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225246, 0, 1, 0, -1.53718, 0, 0, 1, 0.257965, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.277675, 0, 1, 0, -1.44335, 0, 0, 1, 0.278011, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.333068, 0, 1, 0, -1.34953, 0, 0, 1, 0.291417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.389396, 0, 1, 0, -1.2557, 0, 0, 1, 0.30076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444873, 0, 1, 0, -1.16187, 0, 0, 1, 0.308417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.497954, 0, 1, 0, -1.06804, 0, 0, 1, 0.316562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.547336, 0, 1, 0, -0.974217, 0, 0, 1, 0.327166, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.591958, 0, 1, 0, -0.88039, 0, 0, 1, 0.341997, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.630999, 0, 1, 0, -0.786563, 0, 0, 1, 0.362623, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.66388, 0, 1, 0, -0.692736, 0, 0, 1, 0.390408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.690264, 0, 1, 0, -0.598909, 0, 0, 1, 0.426515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.710056, 0, 1, 0, -0.505081, 0, 0, 1, 0.471904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.723401, 0, 1, 0, -0.411254, 0, 0, 1, 0.527332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.730686, 0, 1, 0, -0.317427, 0, 0, 1, 0.593356, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.732541, 0, 1, 0, -0.2236, 0, 0, 1, 0.670328, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.729835, 0, 1, 0, -0.129773, 0, 0, 1, 0.7584, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.753414, 0, 1, 0, -1.91019, 0, 0, 1, 0.142694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.748729, 0, 1, 0, -1.93444, 0, 0, 1, 0.194148, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.744044, 0, 1, 0, -1.9587, 0, 0, 1, 0.245602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.739359, 0, 1, 0, -1.98295, 0, 0, 1, 0.297055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.736762, 0, 1, 0, -1.8871, 0, 0, 1, 0.140032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.711264, 0, 1, 0, -1.88417, 0, 0, 1, 0.191012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.685767, 0, 1, 0, -1.88124, 0, 0, 1, 0.241991, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.66027, 0, 1, 0, -1.87831, 0, 0, 1, 0.29297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.753427, 0, 1, 0, -1.91018, 0, 0, 1, 0.142656, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.748749, 0, 1, 0, -1.93443, 0, 0, 1, 0.194112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.744071, 0, 1, 0, -1.95868, 0, 0, 1, 0.245569, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.739393, 0, 1, 0, -1.98292, 0, 0, 1, 0.297026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.736774, 0, 1, 0, -1.88709, 0, 0, 1, 0.139994, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.711283, 0, 1, 0, -1.88416, 0, 0, 1, 0.190976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.685793, 0, 1, 0, -1.88122, 0, 0, 1, 0.241959, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.660303, 0, 1, 0, -1.87829, 0, 0, 1, 0.292941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527691, 0, 1, 0, -0.0205215, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527691, 0, 1, 0, -0.0205216, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527691, 0, 1, 0, -0.0205216, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527691, 0, 1, 0, -0.0205217, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527691, 0, 1, 0, -0.0205215, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527691, 0, 1, 0, -0.0205215, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527691, 0, 1, 0, -0.0205214, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527691, 0, 1, 0, -0.0205214, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527691, 0, 1, 0, -0.0205214, 0, 0, 1, 1.70299e-08, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527691, 0, 1, 0, -0.0205214, 0, 0, 1, 1.70299e-08, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527691, 0, 1, 0, -0.0205213, 0, 0, 1, 1.70299e-08, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527691, 0, 1, 0, -0.0205212, 0, 0, 1, 3.40598e-08, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527691, 0, 1, 0, -0.0205214, 0, 0, 1, 8.51495e-09, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527691, 0, 1, 0, -0.0205214, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527691, 0, 1, 0, -0.0205214, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527691, 0, 1, 0, -0.0205214, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.869281, 0, 1, 0, -1.76935, 0, 0, 1, -0.0567857, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.981116, 0, 1, 0, -1.7506, 0, 0, 1, 0.022062, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.99921, 0, 1, 0, -1.7458, 0, 0, 1, 0.0477153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.983033, 0, 1, 0, -1.75031, 0, 0, 1, 0.0739445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.932804, 0, 1, 0, -1.76128, 0, 0, 1, 0.0957266, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.869281, 0, 1, 0, -1.76935, 0, 0, 1, -0.0567869, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.981116, 0, 1, 0, -1.7506, 0, 0, 1, 0.0220604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.99921, 0, 1, 0, -1.7458, 0, 0, 1, 0.0477136, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.983033, 0, 1, 0, -1.75031, 0, 0, 1, 0.0739429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.932804, 0, 1, 0, -1.76128, 0, 0, 1, 0.0957252, 0, 0, 0, 1)
        ]
    }
    MorphTarget {
        id: blink_morphtarget1080
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1081
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1082
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1083
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1084
        objectName: "laugh"
        weight: node.morph_laugh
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
                position: Qt.vector3d(0, 1.6395, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.0568819, -0.0731266)
                        Node {
                            id: joint_011
                            objectName: "joint_011"
                            position: Qt.vector3d(-2.36337e-23, 0.0619646, 0.106872)
                            Node {
                                id: joint_045
                                objectName: "joint_045"
                                position: Qt.vector3d(0.136731, -0.0973315, -0.0200249)
                                Node {
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    position: Qt.vector3d(0, 0, 1.38368e-08)
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.0367202, -0.660731, 0.0458843)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
                                            position: Qt.vector3d(0.0370498, -0.686884, -0.0588552)
                                            Node {
                                                id: joint_049
                                                objectName: "joint_049"
                                                position: Qt.vector3d(-0.0109164, -0.298768, 0.177717)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_l
                                    objectName: "thigh_l"
                                    position: Qt.vector3d(0, 0, 1.49012e-08)
                                    Node {
                                        id: joint_051
                                        objectName: "joint_051"
                                        position: Qt.vector3d(0.0183604, -0.330365, 0.0156176)
                                        Node {
                                            id: joint_107
                                            objectName: "joint_107"
                                            position: Qt.vector3d(0.0202231, -0.119514, 0.00541927)
                                            Node {
                                                id: joint_111
                                                objectName: "joint_111"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.0367202, -0.660731, 0.0458843)
                                        Node {
                                            id: joint_053
                                            objectName: "joint_053"
                                            position: Qt.vector3d(0.0425479, -0.224237, -0.0552881)
                                        }
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0370498, -0.686884, -0.0588552)
                                            Node {
                                                id: joint_057
                                                objectName: "joint_057"
                                                position: Qt.vector3d(-0.0142535, -0.295713, 0.115928)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0369843, -0.686859, -0.0587367)
                                        }
                                        Node {
                                            id: joint_493
                                            objectName: "joint_493"
                                            position: Qt.vector3d(0.0959711, -0.289169, -0.0168879)
                                            Node {
                                                id: joint_494
                                                objectName: "joint_494"
                                                position: Qt.vector3d(0.0358976, -0.180682, -0.0057142)
                                                Node {
                                                    id: joint_524
                                                    objectName: "joint_524"
                                                    position: Qt.vector3d(-3.40598e-08, 0, -8.51495e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_523
                                                objectName: "joint_523"
                                                position: Qt.vector3d(0, 6.81196e-08, 0)
                                            }
                                        }
                                        Node {
                                            id: joint_495
                                            objectName: "joint_495"
                                            position: Qt.vector3d(-0.00797643, -0.291684, -0.0259699)
                                            Node {
                                                id: joint_496
                                                objectName: "joint_496"
                                                position: Qt.vector3d(-0.0142408, -0.166694, -0.00533258)
                                                Node {
                                                    id: joint_526
                                                    objectName: "joint_526"
                                                    position: Qt.vector3d(0, 0, 1.27724e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_525
                                                objectName: "joint_525"
                                                position: Qt.vector3d(0, 0, -2.12874e-09)
                                            }
                                        }
                                        Node {
                                            id: joint_497
                                            objectName: "joint_497"
                                            position: Qt.vector3d(0.0447063, -0.304455, 0.000818657)
                                            Node {
                                                id: joint_498
                                                objectName: "joint_498"
                                                position: Qt.vector3d(8.51495e-08, -0.0803243, 8.51495e-09)
                                                Node {
                                                    id: joint_528
                                                    objectName: "joint_528"
                                                }
                                            }
                                            Node {
                                                id: joint_527
                                                objectName: "joint_527"
                                                position: Qt.vector3d(1.70299e-08, 0, 8.51495e-09)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.0367202, -0.660731, 0.0458842)
                                    }
                                }
                            }
                            Node {
                                id: joint_078
                                objectName: "joint_078"
                                position: Qt.vector3d(-0.136731, -0.0973313, -0.0200245)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    position: Qt.vector3d(0, 0, 7.45058e-09)
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0458843)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0370501, -0.686884, -0.058855)
                                            Node {
                                                id: joint_082
                                                objectName: "joint_082"
                                                position: Qt.vector3d(0.0109165, -0.298768, 0.177717)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_r
                                    objectName: "thigh_r"
                                    position: Qt.vector3d(0, 0, 7.45058e-09)
                                    Node {
                                        id: joint_084
                                        objectName: "joint_084"
                                        position: Qt.vector3d(-0.01836, -0.330366, 0.0156177)
                                        Node {
                                            id: joint_108
                                            objectName: "joint_108"
                                            position: Qt.vector3d(-0.0202161, -0.119514, 0.00541975)
                                            Node {
                                                id: joint_112
                                                objectName: "joint_112"
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_r
                                        objectName: "knee_r"
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0458843)
                                        Node {
                                            id: joint_086
                                            objectName: "joint_086"
                                            position: Qt.vector3d(-0.0425483, -0.224237, -0.055288)
                                        }
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0370501, -0.686884, -0.058855)
                                            Node {
                                                id: joint_090
                                                objectName: "joint_090"
                                                position: Qt.vector3d(0.0142538, -0.295713, 0.115928)
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0369846, -0.686859, -0.0587365)
                                        }
                                        Node {
                                            id: joint_507
                                            objectName: "joint_507"
                                            position: Qt.vector3d(-0.0959709, -0.28917, -0.0168983)
                                            Node {
                                                id: joint_508
                                                objectName: "joint_508"
                                                position: Qt.vector3d(-0.0358975, -0.180682, -0.00571053)
                                                Node {
                                                    id: joint_538
                                                    objectName: "joint_538"
                                                    position: Qt.vector3d(-3.40598e-08, 0, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_537
                                                objectName: "joint_537"
                                                position: Qt.vector3d(0, 1.36239e-07, 0)
                                            }
                                        }
                                        Node {
                                            id: joint_509
                                            objectName: "joint_509"
                                            position: Qt.vector3d(0.00797645, -0.291685, -0.0259803)
                                            Node {
                                                id: joint_510
                                                objectName: "joint_510"
                                                position: Qt.vector3d(0.0142407, -0.166694, -0.00532926)
                                                Node {
                                                    id: joint_540
                                                    objectName: "joint_540"
                                                    position: Qt.vector3d(0, 0, 6.38621e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_539
                                                objectName: "joint_539"
                                            }
                                        }
                                        Node {
                                            id: joint_511
                                            objectName: "joint_511"
                                            position: Qt.vector3d(-0.0447064, -0.304455, 0.000818236)
                                            Node {
                                                id: joint_512
                                                objectName: "joint_512"
                                                position: Qt.vector3d(-1.36239e-07, -0.0803243, -2.98023e-08)
                                                Node {
                                                    id: joint_542
                                                    objectName: "joint_542"
                                                }
                                            }
                                            Node {
                                                id: joint_541
                                                objectName: "joint_541"
                                                position: Qt.vector3d(-5.10897e-08, 0, 0)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.0367201, -0.660732, 0.0458843)
                                    }
                                }
                            }
                            Node {
                                id: joint_103
                                objectName: "joint_103"
                                position: Qt.vector3d(0.132678, -0.0460529, -0.155019)
                            }
                            Node {
                                id: joint_104
                                objectName: "joint_104"
                                position: Qt.vector3d(-0.132673, -0.0460527, -0.155019)
                            }
                            Node {
                                id: joint_105
                                objectName: "joint_105"
                                position: Qt.vector3d(0.13925, -0.176816, -0.158367)
                                Node {
                                    id: joint_109
                                    objectName: "joint_109"
                                    position: Qt.vector3d(-2.55448e-08, 0, -4.25747e-08)
                                }
                            }
                            Node {
                                id: joint_106
                                objectName: "joint_106"
                                position: Qt.vector3d(-0.13925, -0.176817, -0.158367)
                                Node {
                                    id: joint_110
                                    objectName: "joint_110"
                                    position: Qt.vector3d(-2.55448e-08, 0, 0)
                                }
                            }
                            Node {
                                id: joint_551
                                objectName: "joint_551"
                                position: Qt.vector3d(3.1147e-09, -0.0457367, 0.131056)
                                Node {
                                    id: joint_571
                                    objectName: "joint_571"
                                    position: Qt.vector3d(3.13502e-10, -0.0441561, 0)
                                    Node {
                                        id: joint_591
                                        objectName: "joint_591"
                                        position: Qt.vector3d(2.54319e-10, -0.0441561, 0)
                                        Node {
                                            id: joint_611
                                            objectName: "joint_611"
                                            position: Qt.vector3d(2.04359e-10, -0.0441563, 0)
                                            Node {
                                                id: joint_631
                                                objectName: "joint_631"
                                                position: Qt.vector3d(1.62909e-10, -0.0441561, 0)
                                                Node {
                                                    id: joint_651
                                                    objectName: "joint_651"
                                                    position: Qt.vector3d(1.29253e-10, -0.0441561, 0)
                                                    Node {
                                                        id: joint_671
                                                        objectName: "joint_671"
                                                        position: Qt.vector3d(1.02677e-10, -0.0441559, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_552
                                objectName: "joint_552"
                                position: Qt.vector3d(0.0719357, -0.0430652, 0.123096)
                                Node {
                                    id: joint_572
                                    objectName: "joint_572"
                                    position: Qt.vector3d(0.00724054, -0.0441245, -0.000388162)
                                    Node {
                                        id: joint_592
                                        objectName: "joint_592"
                                        position: Qt.vector3d(0.00587364, -0.0441313, -0.000327587)
                                        Node {
                                            id: joint_612
                                            objectName: "joint_612"
                                            position: Qt.vector3d(0.00471978, -0.0441366, -0.000287873)
                                            Node {
                                                id: joint_632
                                                objectName: "joint_632"
                                                position: Qt.vector3d(0.00376248, -0.044141, -0.000265343)
                                                Node {
                                                    id: joint_652
                                                    objectName: "joint_652"
                                                    position: Qt.vector3d(0.00298516, -0.0441442, -0.000256198)
                                                    Node {
                                                        id: joint_672
                                                        objectName: "joint_672"
                                                        position: Qt.vector3d(0.00237136, -0.0441465, -0.000256709)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_553
                                objectName: "joint_553"
                                position: Qt.vector3d(0.13683, -0.0356873, 0.0999346)
                                Node {
                                    id: joint_573
                                    objectName: "joint_573"
                                    position: Qt.vector3d(0.0137723, -0.044051, -0.00151339)
                                    Node {
                                        id: joint_593
                                        objectName: "joint_593"
                                        position: Qt.vector3d(0.0111723, -0.0440731, -0.00127698)
                                        Node {
                                            id: joint_613
                                            objectName: "joint_613"
                                            position: Qt.vector3d(0.00897757, -0.0440916, -0.00112218)
                                            Node {
                                                id: joint_633
                                                objectName: "joint_633"
                                                position: Qt.vector3d(0.00715664, -0.0441058, -0.00103424)
                                                Node {
                                                    id: joint_653
                                                    objectName: "joint_653"
                                                    position: Qt.vector3d(0.00567811, -0.0441168, -0.000998582)
                                                    Node {
                                                        id: joint_673
                                                        objectName: "joint_673"
                                                        position: Qt.vector3d(0.00451061, -0.0441245, -0.00100046)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_554
                                objectName: "joint_554"
                                position: Qt.vector3d(0.18833, -0.0253066, 0.0636758)
                                Node {
                                    id: joint_574
                                    objectName: "joint_574"
                                    position: Qt.vector3d(0.0189559, -0.0439915, -0.0032619)
                                    Node {
                                        id: joint_594
                                        objectName: "joint_594"
                                        position: Qt.vector3d(0.0153774, -0.0440262, -0.00275201)
                                        Node {
                                            id: joint_614
                                            objectName: "joint_614"
                                            position: Qt.vector3d(0.0123566, -0.0440548, -0.00241804)
                                            Node {
                                                id: joint_634
                                                objectName: "joint_634"
                                                position: Qt.vector3d(0.00985028, -0.0440775, -0.00222839)
                                                Node {
                                                    id: joint_654
                                                    objectName: "joint_654"
                                                    position: Qt.vector3d(0.00781526, -0.0440945, -0.0021514)
                                                    Node {
                                                        id: joint_674
                                                        objectName: "joint_674"
                                                        position: Qt.vector3d(0.0062083, -0.0441065, -0.00215547)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_555
                                objectName: "joint_555"
                                position: Qt.vector3d(0.221395, -0.0141533, 0.0176685)
                                Node {
                                    id: joint_575
                                    objectName: "joint_575"
                                    position: Qt.vector3d(0.022284, -0.044011, -0.00545821)
                                    Node {
                                        id: joint_595
                                        objectName: "joint_595"
                                        position: Qt.vector3d(0.0180772, -0.0440415, -0.00460421)
                                        Node {
                                            id: joint_615
                                            objectName: "joint_615"
                                            position: Qt.vector3d(0.014526, -0.044067, -0.00404482)
                                            Node {
                                                id: joint_635
                                                objectName: "joint_635"
                                                position: Qt.vector3d(0.0115797, -0.0440869, -0.00372709)
                                                Node {
                                                    id: joint_655
                                                    objectName: "joint_655"
                                                    position: Qt.vector3d(0.00918736, -0.0441019, -0.00359808)
                                                    Node {
                                                        id: joint_675
                                                        objectName: "joint_675"
                                                        position: Qt.vector3d(0.00729833, -0.0441123, -0.00360485)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_762
                                    objectName: "joint_762"
                                    position: Qt.vector3d(0.069189, -0.0291951, 0.0159304)
                                    Node {
                                        id: joint_763
                                        objectName: "joint_763"
                                    }
                                }
                            }
                            Node {
                                id: joint_556
                                objectName: "joint_556"
                                position: Qt.vector3d(0.232789, -0.00430093, -0.0337459)
                                Node {
                                    id: joint_576
                                    objectName: "joint_576"
                                    position: Qt.vector3d(0.0234309, -0.0441561, -0.00788374)
                                    Node {
                                        id: joint_596
                                        objectName: "joint_596"
                                        position: Qt.vector3d(0.0190075, -0.0441561, -0.00664901)
                                        Node {
                                            id: joint_616
                                            objectName: "joint_616"
                                            position: Qt.vector3d(0.0152736, -0.0441562, -0.00584013)
                                            Node {
                                                id: joint_636
                                                objectName: "joint_636"
                                                position: Qt.vector3d(0.0121756, -0.0441561, -0.00538061)
                                                Node {
                                                    id: joint_656
                                                    objectName: "joint_656"
                                                    position: Qt.vector3d(0.00966024, -0.0441561, -0.00519394)
                                                    Node {
                                                        id: joint_676
                                                        objectName: "joint_676"
                                                        position: Qt.vector3d(0.00767388, -0.0441561, -0.00520366)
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
                                position: Qt.vector3d(0.221395, 0.00166757, -0.0780719)
                                Node {
                                    id: joint_577
                                    objectName: "joint_577"
                                    position: Qt.vector3d(0.022284, -0.0440108, -0.0125952)
                                    Node {
                                        id: joint_597
                                        objectName: "joint_597"
                                        position: Qt.vector3d(0.0180772, -0.0440416, -0.0106289)
                                        Node {
                                            id: joint_617
                                            objectName: "joint_617"
                                            position: Qt.vector3d(0.014526, -0.044067, -0.00926598)
                                            Node {
                                                id: joint_637
                                                objectName: "joint_637"
                                                position: Qt.vector3d(0.0115797, -0.0440867, -0.00841181)
                                                Node {
                                                    id: joint_657
                                                    objectName: "joint_657"
                                                    position: Qt.vector3d(0.00918739, -0.044102, -0.0079716)
                                                    Node {
                                                        id: joint_677
                                                        objectName: "joint_677"
                                                        position: Qt.vector3d(0.00729833, -0.0441123, -0.0078506)
                                                        Node {
                                                            id: joint_691
                                                            objectName: "joint_691"
                                                            position: Qt.vector3d(0.00586159, -0.0441186, -0.00795403)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_558
                                objectName: "joint_558"
                                position: Qt.vector3d(0.18833, 0.00478663, -0.118433)
                                Node {
                                    id: joint_578
                                    objectName: "joint_578"
                                    position: Qt.vector3d(0.0189559, -0.0439914, -0.0168373)
                                    Node {
                                        id: joint_598
                                        objectName: "joint_598"
                                        position: Qt.vector3d(0.0153774, -0.0440264, -0.0142116)
                                        Node {
                                            id: joint_618
                                            objectName: "joint_618"
                                            position: Qt.vector3d(0.0123566, -0.0440548, -0.0123493)
                                            Node {
                                                id: joint_638
                                                objectName: "joint_638"
                                                position: Qt.vector3d(0.00985028, -0.0440776, -0.0111393)
                                                Node {
                                                    id: joint_658
                                                    objectName: "joint_658"
                                                    position: Qt.vector3d(0.00781526, -0.0440944, -0.0104703)
                                                    Node {
                                                        id: joint_678
                                                        objectName: "joint_678"
                                                        position: Qt.vector3d(0.0062083, -0.0441065, -0.0102314)
                                                        Node {
                                                            id: joint_692
                                                            objectName: "joint_692"
                                                            position: Qt.vector3d(0.0049862, -0.0441134, -0.0103111)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_559
                                objectName: "joint_559"
                                position: Qt.vector3d(0.13683, 0.00573254, -0.150717)
                                Node {
                                    id: joint_579
                                    objectName: "joint_579"
                                    position: Qt.vector3d(0.0137723, -0.044051, -0.0201983)
                                    Node {
                                        id: joint_599
                                        objectName: "joint_599"
                                        position: Qt.vector3d(0.0111723, -0.0440732, -0.0170497)
                                        Node {
                                            id: joint_619
                                            objectName: "joint_619"
                                            position: Qt.vector3d(0.00897757, -0.0440915, -0.0147913)
                                            Node {
                                                id: joint_639
                                                objectName: "joint_639"
                                                position: Qt.vector3d(0.00715664, -0.0441059, -0.013299)
                                                Node {
                                                    id: joint_659
                                                    objectName: "joint_659"
                                                    position: Qt.vector3d(0.00567811, -0.044117, -0.0124486)
                                                    Node {
                                                        id: joint_679
                                                        objectName: "joint_679"
                                                        position: Qt.vector3d(0.00451057, -0.0441245, -0.012116)
                                                        Node {
                                                            id: joint_693
                                                            objectName: "joint_693"
                                                            position: Qt.vector3d(0.00362269, -0.0441288, -0.0121769)
                                                            Node {
                                                                id: joint_700
                                                                objectName: "joint_700"
                                                                position: Qt.vector3d(0.00298297, -0.0441307, -0.0125074)
                                                                Node {
                                                                    id: joint_705
                                                                    objectName: "joint_705"
                                                                    position: Qt.vector3d(0.00256184, -0.0441313, -0.0129874)
                                                                    Node {
                                                                        id: joint_710
                                                                        objectName: "joint_710"
                                                                        position: Qt.vector3d(0.00232063, -0.0441253, -0.0134757)
                                                                        Node {
                                                                            id: joint_715
                                                                            objectName: "joint_715"
                                                                            position: Qt.vector3d(0.0022389, -0.0441215, -0.0138738)
                                                                            Node {
                                                                                id: joint_720
                                                                                objectName: "joint_720"
                                                                                position: Qt.vector3d(0.00227785, -0.0441145, -0.0140405)
                                                                                Node {
                                                                                    id: joint_725
                                                                                    objectName: "joint_725"
                                                                                    position: Qt.vector3d(0.00240801, -0.0441059, -0.0138559)
                                                                                    Node {
                                                                                        id: joint_746
                                                                                        objectName: "joint_746"
                                                                                        position: Qt.vector3d(-0.0155468, -0.121377, -0.120635)
                                                                                        Node {
                                                                                            id: joint_748
                                                                                            objectName: "joint_748"
                                                                                            position: Qt.vector3d(0.029301, -0.0778473, -0.0261846)
                                                                                            Node {
                                                                                                id: joint_750
                                                                                                objectName: "joint_750"
                                                                                                position: Qt.vector3d(0.0347804, -0.0787256, -0.0249033)
                                                                                                Node {
                                                                                                    id: joint_752
                                                                                                    objectName: "joint_752"
                                                                                                    position: Qt.vector3d(0.040831, -0.0803924, -0.0241345)
                                                                                                    Node {
                                                                                                        id: joint_754
                                                                                                        objectName: "joint_754"
                                                                                                        position: Qt.vector3d(0.0474527, -0.0828473, -0.0238784)
                                                                                                        Node {
                                                                                                            id: joint_756
                                                                                                            objectName: "joint_756"
                                                                                                            position: Qt.vector3d(0.0546453, -0.0860908, -0.0241346)
                                                                                                            Node {
                                                                                                                id: joint_758
                                                                                                                objectName: "joint_758"
                                                                                                                position: Qt.vector3d(0.0624092, -0.0901231, -0.0249033)
                                                                                                                Node {
                                                                                                                    id: joint_760
                                                                                                                    objectName: "joint_760"
                                                                                                                    position: Qt.vector3d(0.0707441, -0.0949434, -0.0261847)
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
                                                                                        position: Qt.vector3d(-0.0889866, -0.121377, -0.120635)
                                                                                        Node {
                                                                                            id: joint_749
                                                                                            objectName: "joint_749"
                                                                                            position: Qt.vector3d(0.0378845, -0.0802834, -0.0261846)
                                                                                            Node {
                                                                                                id: joint_751
                                                                                                objectName: "joint_751"
                                                                                                position: Qt.vector3d(0.0438653, -0.0799174, -0.0249033)
                                                                                                Node {
                                                                                                    id: joint_753
                                                                                                    objectName: "joint_753"
                                                                                                    position: Qt.vector3d(0.0504979, -0.0805994, -0.0241345)
                                                                                                    Node {
                                                                                                        id: joint_755
                                                                                                        objectName: "joint_755"
                                                                                                        position: Qt.vector3d(0.0577824, -0.0823287, -0.0238784)
                                                                                                        Node {
                                                                                                            id: joint_757
                                                                                                            objectName: "joint_757"
                                                                                                            position: Qt.vector3d(0.0657187, -0.085106, -0.0241346)
                                                                                                            Node {
                                                                                                                id: joint_759
                                                                                                                objectName: "joint_759"
                                                                                                                position: Qt.vector3d(0.0743068, -0.0889312, -0.0249033)
                                                                                                                Node {
                                                                                                                    id: joint_761
                                                                                                                    objectName: "joint_761"
                                                                                                                    position: Qt.vector3d(0.0835467, -0.0938038, -0.0261847)
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_560
                                objectName: "joint_560"
                                position: Qt.vector3d(0.0719357, 0.00562654, -0.171563)
                                Node {
                                    id: joint_580
                                    objectName: "joint_580"
                                    position: Qt.vector3d(0.00724054, -0.0441243, -0.0223536)
                                    Node {
                                        id: joint_600
                                        objectName: "joint_600"
                                        position: Qt.vector3d(0.00587364, -0.0441313, -0.0188695)
                                        Node {
                                            id: joint_620
                                            objectName: "joint_620"
                                            position: Qt.vector3d(0.00471978, -0.0441366, -0.0163569)
                                            Node {
                                                id: joint_640
                                                objectName: "joint_640"
                                                position: Qt.vector3d(0.00376248, -0.044141, -0.0146834)
                                                Node {
                                                    id: joint_660
                                                    objectName: "joint_660"
                                                    position: Qt.vector3d(0.00298516, -0.0441445, -0.0137165)
                                                    Node {
                                                        id: joint_680
                                                        objectName: "joint_680"
                                                        position: Qt.vector3d(0.00237136, -0.0441464, -0.0133237)
                                                        Node {
                                                            id: joint_694
                                                            objectName: "joint_694"
                                                            position: Qt.vector3d(0.00190456, -0.044148, -0.0133727)
                                                            Node {
                                                                id: joint_701
                                                                objectName: "joint_701"
                                                                position: Qt.vector3d(0.00156823, -0.0441484, -0.0137307)
                                                                Node {
                                                                    id: joint_706
                                                                    objectName: "joint_706"
                                                                    position: Qt.vector3d(0.00134588, -0.0441482, -0.0142655)
                                                                    Node {
                                                                        id: joint_711
                                                                        objectName: "joint_711"
                                                                        position: Qt.vector3d(0.00122099, -0.0441472, -0.0148446)
                                                                        Node {
                                                                            id: joint_716
                                                                            objectName: "joint_716"
                                                                            position: Qt.vector3d(0.00117706, -0.0441457, -0.0153354)
                                                                            Node {
                                                                                id: joint_721
                                                                                objectName: "joint_721"
                                                                                position: Qt.vector3d(0.00119754, -0.0441434, -0.0156055)
                                                                                Node {
                                                                                    id: joint_726
                                                                                    objectName: "joint_726"
                                                                                    position: Qt.vector3d(0.00126596, -0.0441411, -0.0155224)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_561
                                objectName: "joint_561"
                                position: Qt.vector3d(-1.14171e-08, 0.00546088, -0.178767)
                                Node {
                                    id: joint_581
                                    objectName: "joint_581"
                                    position: Qt.vector3d(-1.14916e-09, -0.0441562, -0.0230959)
                                    Node {
                                        id: joint_601
                                        objectName: "joint_601"
                                        position: Qt.vector3d(-9.32222e-10, -0.0441561, -0.0194961)
                                        Node {
                                            id: joint_621
                                            objectName: "joint_621"
                                            position: Qt.vector3d(-7.49093e-10, -0.0441561, -0.016896)
                                            Node {
                                                id: joint_641
                                                objectName: "joint_641"
                                                position: Qt.vector3d(-5.97153e-10, -0.0441561, -0.0151601)
                                                Node {
                                                    id: joint_661
                                                    objectName: "joint_661"
                                                    position: Qt.vector3d(-4.73784e-10, -0.0441561, -0.014153)
                                                    Node {
                                                        id: joint_681
                                                        objectName: "joint_681"
                                                        position: Qt.vector3d(-3.76366e-10, -0.0441561, -0.0137395)
                                                        Node {
                                                            id: joint_695
                                                            objectName: "joint_695"
                                                            position: Qt.vector3d(-3.02278e-10, -0.0441561, -0.0137842)
                                                            Node {
                                                                id: joint_702
                                                                objectName: "joint_702"
                                                                position: Qt.vector3d(-2.489e-10, -0.0441562, -0.0141518)
                                                                Node {
                                                                    id: joint_707
                                                                    objectName: "joint_707"
                                                                    position: Qt.vector3d(-2.13609e-10, -0.0441561, -0.014707)
                                                                    Node {
                                                                        id: joint_712
                                                                        objectName: "joint_712"
                                                                        position: Qt.vector3d(-1.93786e-10, -0.0441561, -0.0153143)
                                                                        Node {
                                                                            id: joint_717
                                                                            objectName: "joint_717"
                                                                            position: Qt.vector3d(-1.86813e-10, -0.0441561, -0.0158386)
                                                                            Node {
                                                                                id: joint_722
                                                                                objectName: "joint_722"
                                                                                position: Qt.vector3d(-1.90065e-10, -0.0441561, -0.0161444)
                                                                                Node {
                                                                                    id: joint_727
                                                                                    objectName: "joint_727"
                                                                                    position: Qt.vector3d(-2.00923e-10, -0.0441562, -0.0160965)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_562
                                objectName: "joint_562"
                                position: Qt.vector3d(-0.0719357, 0.00562654, -0.171563)
                                Node {
                                    id: joint_582
                                    objectName: "joint_582"
                                    position: Qt.vector3d(-0.00724054, -0.0441243, -0.0223536)
                                    Node {
                                        id: joint_602
                                        objectName: "joint_602"
                                        position: Qt.vector3d(-0.00587365, -0.0441313, -0.0188695)
                                        Node {
                                            id: joint_622
                                            objectName: "joint_622"
                                            position: Qt.vector3d(-0.00471979, -0.0441366, -0.0163569)
                                            Node {
                                                id: joint_642
                                                objectName: "joint_642"
                                                position: Qt.vector3d(-0.00376247, -0.044141, -0.0146834)
                                                Node {
                                                    id: joint_662
                                                    objectName: "joint_662"
                                                    position: Qt.vector3d(-0.00298516, -0.0441445, -0.0137165)
                                                    Node {
                                                        id: joint_682
                                                        objectName: "joint_682"
                                                        position: Qt.vector3d(-0.00237137, -0.0441464, -0.0133237)
                                                        Node {
                                                            id: joint_696
                                                            objectName: "joint_696"
                                                            position: Qt.vector3d(-0.00190456, -0.044148, -0.0133727)
                                                            Node {
                                                                id: joint_703
                                                                objectName: "joint_703"
                                                                position: Qt.vector3d(-0.00156823, -0.0441484, -0.0137307)
                                                                Node {
                                                                    id: joint_708
                                                                    objectName: "joint_708"
                                                                    position: Qt.vector3d(-0.00134588, -0.0441482, -0.0142655)
                                                                    Node {
                                                                        id: joint_713
                                                                        objectName: "joint_713"
                                                                        position: Qt.vector3d(-0.001221, -0.0441472, -0.0148446)
                                                                        Node {
                                                                            id: joint_718
                                                                            objectName: "joint_718"
                                                                            position: Qt.vector3d(-0.00117705, -0.0441457, -0.0153354)
                                                                            Node {
                                                                                id: joint_723
                                                                                objectName: "joint_723"
                                                                                position: Qt.vector3d(-0.00119753, -0.0441434, -0.0156055)
                                                                                Node {
                                                                                    id: joint_728
                                                                                    objectName: "joint_728"
                                                                                    position: Qt.vector3d(-0.00126596, -0.0441411, -0.0155224)
                                                                                    Node {
                                                                                        id: joint_731
                                                                                        objectName: "joint_731"
                                                                                        position: Qt.vector3d(-0.0089547, -0.120847, -0.0806295)
                                                                                        Node {
                                                                                            id: joint_733
                                                                                            objectName: "joint_733"
                                                                                            position: Qt.vector3d(-0.0378845, -0.0802834, -0.0261846)
                                                                                            Node {
                                                                                                id: joint_735
                                                                                                objectName: "joint_735"
                                                                                                position: Qt.vector3d(-0.0438653, -0.0799174, -0.0249033)
                                                                                                Node {
                                                                                                    id: joint_737
                                                                                                    objectName: "joint_737"
                                                                                                    position: Qt.vector3d(-0.0504979, -0.0805994, -0.0241345)
                                                                                                    Node {
                                                                                                        id: joint_739
                                                                                                        objectName: "joint_739"
                                                                                                        position: Qt.vector3d(-0.0577824, -0.0823287, -0.0238784)
                                                                                                        Node {
                                                                                                            id: joint_741
                                                                                                            objectName: "joint_741"
                                                                                                            position: Qt.vector3d(-0.0657187, -0.085106, -0.0241346)
                                                                                                            Node {
                                                                                                                id: joint_743
                                                                                                                objectName: "joint_743"
                                                                                                                position: Qt.vector3d(-0.0743068, -0.0889312, -0.0249033)
                                                                                                                Node {
                                                                                                                    id: joint_745
                                                                                                                    objectName: "joint_745"
                                                                                                                    position: Qt.vector3d(-0.0835467, -0.0938038, -0.0261847)
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_563
                                objectName: "joint_563"
                                position: Qt.vector3d(-0.13683, 0.00573254, -0.150717)
                                Node {
                                    id: joint_583
                                    objectName: "joint_583"
                                    position: Qt.vector3d(-0.0137723, -0.044051, -0.0201983)
                                    Node {
                                        id: joint_603
                                        objectName: "joint_603"
                                        position: Qt.vector3d(-0.0111723, -0.0440732, -0.0170497)
                                        Node {
                                            id: joint_623
                                            objectName: "joint_623"
                                            position: Qt.vector3d(-0.00897758, -0.0440915, -0.0147913)
                                            Node {
                                                id: joint_643
                                                objectName: "joint_643"
                                                position: Qt.vector3d(-0.00715664, -0.0441059, -0.013299)
                                                Node {
                                                    id: joint_663
                                                    objectName: "joint_663"
                                                    position: Qt.vector3d(-0.00567811, -0.044117, -0.0124486)
                                                    Node {
                                                        id: joint_683
                                                        objectName: "joint_683"
                                                        position: Qt.vector3d(-0.00451061, -0.0441245, -0.012116)
                                                        Node {
                                                            id: joint_697
                                                            objectName: "joint_697"
                                                            position: Qt.vector3d(-0.00362269, -0.0441288, -0.0121769)
                                                            Node {
                                                                id: joint_704
                                                                objectName: "joint_704"
                                                                position: Qt.vector3d(-0.00298294, -0.0441307, -0.0125074)
                                                                Node {
                                                                    id: joint_709
                                                                    objectName: "joint_709"
                                                                    position: Qt.vector3d(-0.00256005, -0.0441298, -0.0129831)
                                                                    Node {
                                                                        id: joint_714
                                                                        objectName: "joint_714"
                                                                        position: Qt.vector3d(-0.00232247, -0.0441268, -0.01348)
                                                                        Node {
                                                                            id: joint_719
                                                                            objectName: "joint_719"
                                                                            position: Qt.vector3d(-0.00223887, -0.0441215, -0.0138738)
                                                                            Node {
                                                                                id: joint_724
                                                                                objectName: "joint_724"
                                                                                position: Qt.vector3d(-0.00227785, -0.0441145, -0.0140405)
                                                                                Node {
                                                                                    id: joint_729
                                                                                    objectName: "joint_729"
                                                                                    position: Qt.vector3d(-0.00240799, -0.0441059, -0.0138559)
                                                                                    Node {
                                                                                        id: joint_730
                                                                                        objectName: "joint_730"
                                                                                        position: Qt.vector3d(0.0155468, -0.121377, -0.120635)
                                                                                        Node {
                                                                                            id: joint_732
                                                                                            objectName: "joint_732"
                                                                                            position: Qt.vector3d(-0.029301, -0.0778473, -0.0261846)
                                                                                            Node {
                                                                                                id: joint_734
                                                                                                objectName: "joint_734"
                                                                                                position: Qt.vector3d(-0.0347804, -0.0787256, -0.0249033)
                                                                                                Node {
                                                                                                    id: joint_736
                                                                                                    objectName: "joint_736"
                                                                                                    position: Qt.vector3d(-0.040831, -0.0803924, -0.0241345)
                                                                                                    Node {
                                                                                                        id: joint_738
                                                                                                        objectName: "joint_738"
                                                                                                        position: Qt.vector3d(-0.0474527, -0.0828473, -0.0238784)
                                                                                                        Node {
                                                                                                            id: joint_740
                                                                                                            objectName: "joint_740"
                                                                                                            position: Qt.vector3d(-0.0546453, -0.0860908, -0.0241346)
                                                                                                            Node {
                                                                                                                id: joint_742
                                                                                                                objectName: "joint_742"
                                                                                                                position: Qt.vector3d(-0.0624092, -0.0901231, -0.0249033)
                                                                                                                Node {
                                                                                                                    id: joint_744
                                                                                                                    objectName: "joint_744"
                                                                                                                    position: Qt.vector3d(-0.0707441, -0.0949434, -0.0261847)
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_564
                                objectName: "joint_564"
                                position: Qt.vector3d(-0.18833, 0.00478663, -0.118433)
                                Node {
                                    id: joint_584
                                    objectName: "joint_584"
                                    position: Qt.vector3d(-0.018956, -0.0439914, -0.0168373)
                                    Node {
                                        id: joint_604
                                        objectName: "joint_604"
                                        position: Qt.vector3d(-0.0153774, -0.0440264, -0.0142116)
                                        Node {
                                            id: joint_624
                                            objectName: "joint_624"
                                            position: Qt.vector3d(-0.0123566, -0.0440548, -0.0123493)
                                            Node {
                                                id: joint_644
                                                objectName: "joint_644"
                                                position: Qt.vector3d(-0.00985026, -0.0440776, -0.0111393)
                                                Node {
                                                    id: joint_664
                                                    objectName: "joint_664"
                                                    position: Qt.vector3d(-0.00781526, -0.0440944, -0.0104703)
                                                    Node {
                                                        id: joint_684
                                                        objectName: "joint_684"
                                                        position: Qt.vector3d(-0.00620832, -0.0441065, -0.0102314)
                                                        Node {
                                                            id: joint_698
                                                            objectName: "joint_698"
                                                            position: Qt.vector3d(-0.0049862, -0.0441134, -0.0103111)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_565
                                objectName: "joint_565"
                                position: Qt.vector3d(-0.221395, 0.00166757, -0.0780719)
                                Node {
                                    id: joint_585
                                    objectName: "joint_585"
                                    position: Qt.vector3d(-0.022284, -0.0440108, -0.0125952)
                                    Node {
                                        id: joint_605
                                        objectName: "joint_605"
                                        position: Qt.vector3d(-0.0180772, -0.0440416, -0.0106289)
                                        Node {
                                            id: joint_625
                                            objectName: "joint_625"
                                            position: Qt.vector3d(-0.014526, -0.044067, -0.00926598)
                                            Node {
                                                id: joint_645
                                                objectName: "joint_645"
                                                position: Qt.vector3d(-0.0115797, -0.0440867, -0.00841181)
                                                Node {
                                                    id: joint_665
                                                    objectName: "joint_665"
                                                    position: Qt.vector3d(-0.00918739, -0.044102, -0.0079716)
                                                    Node {
                                                        id: joint_685
                                                        objectName: "joint_685"
                                                        position: Qt.vector3d(-0.00729833, -0.0441123, -0.0078506)
                                                        Node {
                                                            id: joint_699
                                                            objectName: "joint_699"
                                                            position: Qt.vector3d(-0.00586159, -0.0441186, -0.00795403)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_566
                                objectName: "joint_566"
                                position: Qt.vector3d(-0.232789, -0.00430093, -0.0337458)
                                Node {
                                    id: joint_586
                                    objectName: "joint_586"
                                    position: Qt.vector3d(-0.0234309, -0.0441561, -0.00788376)
                                    Node {
                                        id: joint_606
                                        objectName: "joint_606"
                                        position: Qt.vector3d(-0.0190075, -0.0441561, -0.00664902)
                                        Node {
                                            id: joint_626
                                            objectName: "joint_626"
                                            position: Qt.vector3d(-0.0152736, -0.0441562, -0.00584013)
                                            Node {
                                                id: joint_646
                                                objectName: "joint_646"
                                                position: Qt.vector3d(-0.0121756, -0.0441561, -0.0053806)
                                                Node {
                                                    id: joint_666
                                                    objectName: "joint_666"
                                                    position: Qt.vector3d(-0.00966024, -0.0441561, -0.00519394)
                                                    Node {
                                                        id: joint_686
                                                        objectName: "joint_686"
                                                        position: Qt.vector3d(-0.00767388, -0.0441561, -0.00520366)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_567
                                objectName: "joint_567"
                                position: Qt.vector3d(-0.221395, -0.0141533, 0.0176685)
                                Node {
                                    id: joint_587
                                    objectName: "joint_587"
                                    position: Qt.vector3d(-0.022284, -0.044011, -0.00545821)
                                    Node {
                                        id: joint_607
                                        objectName: "joint_607"
                                        position: Qt.vector3d(-0.0180772, -0.0440415, -0.00460422)
                                        Node {
                                            id: joint_627
                                            objectName: "joint_627"
                                            position: Qt.vector3d(-0.014526, -0.044067, -0.00404483)
                                            Node {
                                                id: joint_647
                                                objectName: "joint_647"
                                                position: Qt.vector3d(-0.0115797, -0.0440869, -0.00372709)
                                                Node {
                                                    id: joint_667
                                                    objectName: "joint_667"
                                                    position: Qt.vector3d(-0.00918739, -0.0441019, -0.00359807)
                                                    Node {
                                                        id: joint_687
                                                        objectName: "joint_687"
                                                        position: Qt.vector3d(-0.00729833, -0.0441123, -0.00360484)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_568
                                objectName: "joint_568"
                                position: Qt.vector3d(-0.18833, -0.0253066, 0.0636758)
                                Node {
                                    id: joint_588
                                    objectName: "joint_588"
                                    position: Qt.vector3d(-0.0189559, -0.0439915, -0.0032619)
                                    Node {
                                        id: joint_608
                                        objectName: "joint_608"
                                        position: Qt.vector3d(-0.0153774, -0.0440262, -0.00275201)
                                        Node {
                                            id: joint_628
                                            objectName: "joint_628"
                                            position: Qt.vector3d(-0.0123566, -0.0440548, -0.00241805)
                                            Node {
                                                id: joint_648
                                                objectName: "joint_648"
                                                position: Qt.vector3d(-0.00985025, -0.0440775, -0.00222839)
                                                Node {
                                                    id: joint_668
                                                    objectName: "joint_668"
                                                    position: Qt.vector3d(-0.00781526, -0.0440945, -0.0021514)
                                                    Node {
                                                        id: joint_688
                                                        objectName: "joint_688"
                                                        position: Qt.vector3d(-0.00620833, -0.0441065, -0.00215547)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_569
                                objectName: "joint_569"
                                position: Qt.vector3d(-0.13683, -0.0356873, 0.0999346)
                                Node {
                                    id: joint_589
                                    objectName: "joint_589"
                                    position: Qt.vector3d(-0.0137723, -0.044051, -0.00151339)
                                    Node {
                                        id: joint_609
                                        objectName: "joint_609"
                                        position: Qt.vector3d(-0.0111723, -0.0440731, -0.00127698)
                                        Node {
                                            id: joint_629
                                            objectName: "joint_629"
                                            position: Qt.vector3d(-0.00897758, -0.0440916, -0.00112218)
                                            Node {
                                                id: joint_649
                                                objectName: "joint_649"
                                                position: Qt.vector3d(-0.00715664, -0.0441058, -0.00103424)
                                                Node {
                                                    id: joint_669
                                                    objectName: "joint_669"
                                                    position: Qt.vector3d(-0.00567809, -0.0441168, -0.000998582)
                                                    Node {
                                                        id: joint_689
                                                        objectName: "joint_689"
                                                        position: Qt.vector3d(-0.00451062, -0.0441245, -0.00100046)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_570
                                objectName: "joint_570"
                                position: Qt.vector3d(-0.0719357, -0.0430652, 0.123096)
                                Node {
                                    id: joint_590
                                    objectName: "joint_590"
                                    position: Qt.vector3d(-0.00724053, -0.0441245, -0.000388179)
                                    Node {
                                        id: joint_610
                                        objectName: "joint_610"
                                        position: Qt.vector3d(-0.00587365, -0.0441313, -0.00032757)
                                        Node {
                                            id: joint_630
                                            objectName: "joint_630"
                                            position: Qt.vector3d(-0.00471979, -0.0441366, -0.00028789)
                                            Node {
                                                id: joint_650
                                                objectName: "joint_650"
                                                position: Qt.vector3d(-0.00376247, -0.044141, -0.000265343)
                                                Node {
                                                    id: joint_670
                                                    objectName: "joint_670"
                                                    position: Qt.vector3d(-0.00298516, -0.0441442, -0.000256198)
                                                    Node {
                                                        id: joint_690
                                                        objectName: "joint_690"
                                                        position: Qt.vector3d(-0.00237136, -0.0441465, -0.000256692)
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
                            position: Qt.vector3d(0, 0.0619651, 0.106872)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(3.57143e-08, 0.156985, 0.0153739)
                                Node {
                                    id: joint_014
                                    objectName: "joint_014"
                                    position: Qt.vector3d(-8.92857e-08, 0.166862, 0.00497907)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(-1.78571e-08, 0.338035, -0.0955356)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(-7.14286e-08, 0.109912, 0.00597982)
                                            Node {
                                                id: joint_017
                                                objectName: "joint_017"
                                                position: Qt.vector3d(1.42026e-07, 0.380578, 0.0573914)
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0453436, 0.104161, 0.0354075)
                                                Node {
                                                    id: joint_019
                                                    objectName: "joint_019"
                                                    position: Qt.vector3d(0.0173788, -0.00173405, 0.0838087)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0453432, 0.104164, 0.0354075)
                                                Node {
                                                    id: joint_021
                                                    objectName: "joint_021"
                                                    position: Qt.vector3d(-0.0173789, -0.00173678, 0.0838088)
                                                }
                                            }
                                            Node {
                                                id: joint_022
                                                objectName: "joint_022"
                                                position: Qt.vector3d(0.0164353, 0.00255557, 0.138374)
                                            }
                                            Node {
                                                id: joint_023
                                                objectName: "joint_023"
                                                position: Qt.vector3d(1.3041e-06, 0.00305285, 0.144052)
                                            }
                                            Node {
                                                id: joint_024
                                                objectName: "joint_024"
                                                position: Qt.vector3d(-0.0164349, 0.00255557, 0.138374)
                                            }
                                            Node {
                                                id: joint_143
                                                objectName: "joint_143"
                                                position: Qt.vector3d(4.28283e-07, 0.0835697, 0.0963461)
                                            }
                                            Node {
                                                id: joint_150
                                                objectName: "joint_150"
                                                position: Qt.vector3d(1.42441e-07, 0.292955, 0.145656)
                                                Node {
                                                    id: joint_151
                                                    objectName: "joint_151"
                                                    position: Qt.vector3d(2.30927e-07, -0.0654869, 0.039078)
                                                    Node {
                                                        id: joint_152
                                                        objectName: "joint_152"
                                                        position: Qt.vector3d(-1.24984e-07, -0.0720346, 0.000718764)
                                                        Node {
                                                            id: joint_217
                                                            objectName: "joint_217"
                                                            position: Qt.vector3d(1.25521e-09, 0, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_163
                                                        objectName: "joint_163"
                                                        position: Qt.vector3d(0.0531527, -0.0544355, -0.0104927)
                                                        Node {
                                                            id: joint_164
                                                            objectName: "joint_164"
                                                            position: Qt.vector3d(-0.00141926, -0.0458344, -0.0116442)
                                                            Node {
                                                                id: joint_229
                                                                objectName: "joint_229"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_228
                                                            objectName: "joint_228"
                                                            position: Qt.vector3d(8.51495e-09, 0, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_165
                                                        objectName: "joint_165"
                                                        position: Qt.vector3d(-0.0446907, -0.0541202, -0.00372665)
                                                        Node {
                                                            id: joint_166
                                                            objectName: "joint_166"
                                                            position: Qt.vector3d(0.00169011, -0.0468965, -0.00982474)
                                                            Node {
                                                                id: joint_231
                                                                objectName: "joint_231"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_230
                                                            objectName: "joint_230"
                                                            position: Qt.vector3d(-4.25747e-09, 0, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_216
                                                        objectName: "joint_216"
                                                        position: Qt.vector3d(-1.35498e-10, 0, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_215
                                                    objectName: "joint_215"
                                                    position: Qt.vector3d(-1.21605e-09, 0, 2.55448e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_153
                                                objectName: "joint_153"
                                                position: Qt.vector3d(0.0689663, 0.218247, 0.150547)
                                                Node {
                                                    id: joint_154
                                                    objectName: "joint_154"
                                                    position: Qt.vector3d(0.028681, -0.0701338, -0.0154037)
                                                    Node {
                                                        id: joint_155
                                                        objectName: "joint_155"
                                                        position: Qt.vector3d(-0.00336336, -0.0624245, -0.0087697)
                                                        Node {
                                                            id: joint_220
                                                            objectName: "joint_220"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_219
                                                        objectName: "joint_219"
                                                    }
                                                }
                                                Node {
                                                    id: joint_218
                                                    objectName: "joint_218"
                                                    position: Qt.vector3d(1.27724e-08, 0, -1.70299e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_156
                                                objectName: "joint_156"
                                                position: Qt.vector3d(-0.0689658, 0.218247, 0.150547)
                                                Node {
                                                    id: joint_157
                                                    objectName: "joint_157"
                                                    position: Qt.vector3d(-0.0286811, -0.0701335, -0.0154037)
                                                    Node {
                                                        id: joint_158
                                                        objectName: "joint_158"
                                                        position: Qt.vector3d(0.0033633, -0.0624237, -0.00876957)
                                                        Node {
                                                            id: joint_223
                                                            objectName: "joint_223"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_222
                                                        objectName: "joint_222"
                                                    }
                                                }
                                                Node {
                                                    id: joint_221
                                                    objectName: "joint_221"
                                                }
                                            }
                                            Node {
                                                id: joint_159
                                                objectName: "joint_159"
                                                position: Qt.vector3d(-0.00262845, 0.303785, 0.143936)
                                                Node {
                                                    id: joint_160
                                                    objectName: "joint_160"
                                                    position: Qt.vector3d(-0.0170971, -0.0629853, 0.0466721)
                                                    Node {
                                                        id: joint_161
                                                        objectName: "joint_161"
                                                        position: Qt.vector3d(0.00921835, -0.0683531, 0.0188377)
                                                        Node {
                                                            id: joint_162
                                                            objectName: "joint_162"
                                                            position: Qt.vector3d(0.0279833, -0.0536311, -0.0137303)
                                                            Node {
                                                                id: joint_227
                                                                objectName: "joint_227"
                                                                position: Qt.vector3d(-8.51495e-09, 0, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_226
                                                            objectName: "joint_226"
                                                            position: Qt.vector3d(-3.19311e-09, 0, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_225
                                                        objectName: "joint_225"
                                                        position: Qt.vector3d(-2.12874e-09, 0, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_224
                                                    objectName: "joint_224"
                                                    position: Qt.vector3d(-5.58794e-09, 0, 3.40598e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_167
                                                objectName: "joint_167"
                                                position: Qt.vector3d(0.108252, 0.239425, 0.0927432)
                                                Node {
                                                    id: joint_168
                                                    objectName: "joint_168"
                                                    position: Qt.vector3d(0.0258074, -0.0841154, -0.0104397)
                                                    Node {
                                                        id: joint_169
                                                        objectName: "joint_169"
                                                        position: Qt.vector3d(0.00177717, -0.0802492, 0.00272977)
                                                        Node {
                                                            id: joint_170
                                                            objectName: "joint_170"
                                                            position: Qt.vector3d(-0.0405085, -0.0566379, 0.0264564)
                                                            Node {
                                                                id: joint_235
                                                                objectName: "joint_235"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_173
                                                            objectName: "joint_173"
                                                            position: Qt.vector3d(-0.0282025, -0.0163498, 0.0323803)
                                                            Node {
                                                                id: joint_238
                                                                objectName: "joint_238"
                                                                position: Qt.vector3d(1.70299e-08, 0, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_234
                                                            objectName: "joint_234"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_171
                                                        objectName: "joint_171"
                                                        position: Qt.vector3d(0.0239208, -0.0587921, -0.0347038)
                                                        Node {
                                                            id: joint_172
                                                            objectName: "joint_172"
                                                            position: Qt.vector3d(-0.025337, -0.0771114, 0.0197761)
                                                            Node {
                                                                id: joint_237
                                                                objectName: "joint_237"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_236
                                                            objectName: "joint_236"
                                                            position: Qt.vector3d(0, 0, -5.32184e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_233
                                                        objectName: "joint_233"
                                                        position: Qt.vector3d(0, 0, -1.70299e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_174
                                                    objectName: "joint_174"
                                                    position: Qt.vector3d(0.0291942, -0.0334192, -0.0485346)
                                                    Node {
                                                        id: joint_175
                                                        objectName: "joint_175"
                                                        position: Qt.vector3d(0.0324732, -0.0782487, -0.0296674)
                                                        Node {
                                                            id: joint_240
                                                            objectName: "joint_240"
                                                            position: Qt.vector3d(0, 0, -1.27724e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_239
                                                        objectName: "joint_239"
                                                        position: Qt.vector3d(0, 0, -2.66092e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_232
                                                    objectName: "joint_232"
                                                    position: Qt.vector3d(-3.40598e-08, 0, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_176
                                                objectName: "joint_176"
                                                position: Qt.vector3d(0.134223, 0.187729, 0.0349128)
                                                Node {
                                                    id: joint_177
                                                    objectName: "joint_177"
                                                    position: Qt.vector3d(0.00937925, -0.102393, -0.00920768)
                                                    Node {
                                                        id: joint_178
                                                        objectName: "joint_178"
                                                        position: Qt.vector3d(-0.033254, -0.0816522, 0.0285912)
                                                        Node {
                                                            id: joint_243
                                                            objectName: "joint_243"
                                                            position: Qt.vector3d(-8.51495e-09, 0, 2.12874e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_242
                                                        objectName: "joint_242"
                                                        position: Qt.vector3d(-1.70299e-08, 0, 7.45058e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_179
                                                    objectName: "joint_179"
                                                    position: Qt.vector3d(0.024767, -0.0594112, -0.00999957)
                                                    Node {
                                                        id: joint_180
                                                        objectName: "joint_180"
                                                        position: Qt.vector3d(0.0039123, -0.0775245, -0.0103358)
                                                        Node {
                                                            id: joint_245
                                                            objectName: "joint_245"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_244
                                                        objectName: "joint_244"
                                                        position: Qt.vector3d(0, 0, -3.19311e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_241
                                                    objectName: "joint_241"
                                                    position: Qt.vector3d(0, 0, -3.32615e-10)
                                                }
                                            }
                                            Node {
                                                id: joint_181
                                                objectName: "joint_181"
                                                position: Qt.vector3d(0.131139, 0.119326, 0.0553139)
                                                Node {
                                                    id: joint_182
                                                    objectName: "joint_182"
                                                    position: Qt.vector3d(-0.0187431, -0.0878361, -0.00579222)
                                                    Node {
                                                        id: joint_183
                                                        objectName: "joint_183"
                                                        position: Qt.vector3d(-0.0399452, -0.0631834, 0.0115249)
                                                        Node {
                                                            id: joint_248
                                                            objectName: "joint_248"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_184
                                                        objectName: "joint_184"
                                                        position: Qt.vector3d(-0.000996028, -0.0226786, -0.0257869)
                                                        Node {
                                                            id: joint_249
                                                            objectName: "joint_249"
                                                            position: Qt.vector3d(0, 0, 3.19311e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_247
                                                        objectName: "joint_247"
                                                        position: Qt.vector3d(0, 0, 5.32184e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_246
                                                    objectName: "joint_246"
                                                    position: Qt.vector3d(0, 0, -1.06437e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_185
                                                objectName: "joint_185"
                                                position: Qt.vector3d(0.150904, 0.143091, 0.0137526)
                                                Node {
                                                    id: joint_186
                                                    objectName: "joint_186"
                                                    position: Qt.vector3d(0.0167517, -0.0656177, -0.0305158)
                                                    Node {
                                                        id: joint_251
                                                        objectName: "joint_251"
                                                    }
                                                }
                                                Node {
                                                    id: joint_250
                                                    objectName: "joint_250"
                                                    position: Qt.vector3d(0, 0, 6.38621e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_187
                                                objectName: "joint_187"
                                                position: Qt.vector3d(-0.108251, 0.239425, 0.0927432)
                                                Node {
                                                    id: joint_188
                                                    objectName: "joint_188"
                                                    position: Qt.vector3d(-0.0258071, -0.0841149, -0.0104394)
                                                    Node {
                                                        id: joint_189
                                                        objectName: "joint_189"
                                                        position: Qt.vector3d(-0.00177728, -0.0802498, 0.00272954)
                                                        Node {
                                                            id: joint_190
                                                            objectName: "joint_190"
                                                            position: Qt.vector3d(0.0405087, -0.0566384, 0.0264565)
                                                            Node {
                                                                id: joint_255
                                                                objectName: "joint_255"
                                                                position: Qt.vector3d(1.70299e-08, 0, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_193
                                                            objectName: "joint_193"
                                                            position: Qt.vector3d(0.0282028, -0.0163501, 0.03238)
                                                            Node {
                                                                id: joint_258
                                                                objectName: "joint_258"
                                                                position: Qt.vector3d(1.70299e-08, 0, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_254
                                                            objectName: "joint_254"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_191
                                                        objectName: "joint_191"
                                                        position: Qt.vector3d(-0.0239209, -0.0587927, -0.0347038)
                                                        Node {
                                                            id: joint_192
                                                            objectName: "joint_192"
                                                            position: Qt.vector3d(0.0253365, -0.0771114, 0.0197762)
                                                            Node {
                                                                id: joint_257
                                                                objectName: "joint_257"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_256
                                                            objectName: "joint_256"
                                                            position: Qt.vector3d(1.70299e-08, 0, 4.25747e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_253
                                                        objectName: "joint_253"
                                                    }
                                                }
                                                Node {
                                                    id: joint_194
                                                    objectName: "joint_194"
                                                    position: Qt.vector3d(-0.0291942, -0.0334195, -0.0485348)
                                                    Node {
                                                        id: joint_195
                                                        objectName: "joint_195"
                                                        position: Qt.vector3d(-0.0324733, -0.0782484, -0.0296674)
                                                        Node {
                                                            id: joint_260
                                                            objectName: "joint_260"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_259
                                                        objectName: "joint_259"
                                                    }
                                                }
                                                Node {
                                                    id: joint_252
                                                    objectName: "joint_252"
                                                    position: Qt.vector3d(1.70299e-08, 0, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_196
                                                objectName: "joint_196"
                                                position: Qt.vector3d(-0.134223, 0.187729, 0.0349128)
                                                Node {
                                                    id: joint_197
                                                    objectName: "joint_197"
                                                    position: Qt.vector3d(-0.00937934, -0.102393, -0.0092077)
                                                    Node {
                                                        id: joint_198
                                                        objectName: "joint_198"
                                                        position: Qt.vector3d(0.033254, -0.081652, 0.028591)
                                                        Node {
                                                            id: joint_263
                                                            objectName: "joint_263"
                                                            position: Qt.vector3d(-2.55448e-08, 0, -4.25747e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_262
                                                        objectName: "joint_262"
                                                        position: Qt.vector3d(0, 0, 5.32184e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_199
                                                    objectName: "joint_199"
                                                    position: Qt.vector3d(-0.0247667, -0.0594112, -0.0099996)
                                                    Node {
                                                        id: joint_200
                                                        objectName: "joint_200"
                                                        position: Qt.vector3d(-0.00391228, -0.0775234, -0.0103356)
                                                        Node {
                                                            id: joint_265
                                                            objectName: "joint_265"
                                                            position: Qt.vector3d(0, 0, 2.12874e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_264
                                                        objectName: "joint_264"
                                                    }
                                                }
                                                Node {
                                                    id: joint_261
                                                    objectName: "joint_261"
                                                    position: Qt.vector3d(4.25747e-08, 0, -8.01603e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_201
                                                objectName: "joint_201"
                                                position: Qt.vector3d(-0.131139, 0.119326, 0.0553139)
                                                Node {
                                                    id: joint_202
                                                    objectName: "joint_202"
                                                    position: Qt.vector3d(0.0187431, -0.0878361, -0.00579194)
                                                    Node {
                                                        id: joint_203
                                                        objectName: "joint_203"
                                                        position: Qt.vector3d(0.0399452, -0.0631834, 0.0115245)
                                                        Node {
                                                            id: joint_268
                                                            objectName: "joint_268"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_204
                                                        objectName: "joint_204"
                                                        position: Qt.vector3d(0.000995883, -0.0226786, -0.0257875)
                                                        Node {
                                                            id: joint_269
                                                            objectName: "joint_269"
                                                            position: Qt.vector3d(0, 0, 1.06437e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_267
                                                        objectName: "joint_267"
                                                        position: Qt.vector3d(0, 0, -1.06437e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_266
                                                    objectName: "joint_266"
                                                    position: Qt.vector3d(-5.96046e-08, 0, -1.49012e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_205
                                                objectName: "joint_205"
                                                position: Qt.vector3d(-0.150904, 0.143091, 0.0137526)
                                                Node {
                                                    id: joint_206
                                                    objectName: "joint_206"
                                                    position: Qt.vector3d(-0.0167517, -0.065618, -0.0305161)
                                                    Node {
                                                        id: joint_271
                                                        objectName: "joint_271"
                                                        position: Qt.vector3d(0, 0, -2.12874e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_270
                                                    objectName: "joint_270"
                                                    position: Qt.vector3d(-1.70299e-08, 0, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_280
                                                objectName: "joint_280"
                                                position: Qt.vector3d(0.120134, 0.263674, -0.0889401)
                                                Node {
                                                    id: joint_282
                                                    objectName: "joint_282"
                                                    position: Qt.vector3d(0, 0, 2.55448e-08)
                                                }
                                                Node {
                                                    id: joint_284
                                                    objectName: "joint_284"
                                                    position: Qt.vector3d(0.0316472, 0.0430529, -0.0569551)
                                                    Node {
                                                        id: joint_285
                                                        objectName: "joint_285"
                                                        position: Qt.vector3d(0.00920873, -0.0299473, -0.0118408)
                                                        Node {
                                                            id: joint_286
                                                            objectName: "joint_286"
                                                            position: Qt.vector3d(0.00920875, -0.0299467, -0.0118407)
                                                            Node {
                                                                id: joint_287
                                                                objectName: "joint_287"
                                                                position: Qt.vector3d(0.00920875, -0.0299467, -0.0118408)
                                                                Node {
                                                                    id: joint_288
                                                                    objectName: "joint_288"
                                                                    position: Qt.vector3d(0.00920873, -0.029947, -0.0118407)
                                                                    Node {
                                                                        id: joint_289
                                                                        objectName: "joint_289"
                                                                        position: Qt.vector3d(0.00920873, -0.0299467, -0.0118408)
                                                                        Node {
                                                                            id: joint_290
                                                                            objectName: "joint_290"
                                                                            position: Qt.vector3d(0.00920873, -0.029947, -0.0118407)
                                                                            Node {
                                                                                id: joint_291
                                                                                objectName: "joint_291"
                                                                                position: Qt.vector3d(0.00474618, -0.0344494, -0.00744861)
                                                                                Node {
                                                                                    id: joint_292
                                                                                    objectName: "joint_292"
                                                                                    position: Qt.vector3d(0.00474616, -0.0344489, -0.00744859)
                                                                                    Node {
                                                                                        id: joint_293
                                                                                        objectName: "joint_293"
                                                                                        position: Qt.vector3d(0.00474618, -0.0344492, -0.00744859)
                                                                                        Node {
                                                                                            id: joint_294
                                                                                            objectName: "joint_294"
                                                                                            position: Qt.vector3d(0.00474616, -0.0344492, -0.00744855)
                                                                                            Node {
                                                                                                id: joint_295
                                                                                                objectName: "joint_295"
                                                                                                position: Qt.vector3d(0.00474618, -0.0344492, -0.00744861)
                                                                                                Node {
                                                                                                    id: joint_296
                                                                                                    objectName: "joint_296"
                                                                                                    position: Qt.vector3d(0.00474616, -0.0344492, -0.00744861)
                                                                                                    Node {
                                                                                                        id: joint_297
                                                                                                        objectName: "joint_297"
                                                                                                        position: Qt.vector3d(0.00530348, -0.0329326, -0.0111036)
                                                                                                        Node {
                                                                                                            id: joint_298
                                                                                                            objectName: "joint_298"
                                                                                                            position: Qt.vector3d(0.00530347, -0.0329323, -0.0111035)
                                                                                                            Node {
                                                                                                                id: joint_299
                                                                                                                objectName: "joint_299"
                                                                                                                position: Qt.vector3d(0.00530345, -0.0329326, -0.0111037)
                                                                                                                Node {
                                                                                                                    id: joint_300
                                                                                                                    objectName: "joint_300"
                                                                                                                    position: Qt.vector3d(0.00530348, -0.0329326, -0.0111036)
                                                                                                                    Node {
                                                                                                                        id: joint_301
                                                                                                                        objectName: "joint_301"
                                                                                                                        position: Qt.vector3d(0.00530348, -0.0329323, -0.0111037)
                                                                                                                        Node {
                                                                                                                            id: joint_302
                                                                                                                            objectName: "joint_302"
                                                                                                                            position: Qt.vector3d(0.00530345, -0.0329326, -0.0111036)
                                                                                                                            Node {
                                                                                                                                id: joint_303
                                                                                                                                objectName: "joint_303"
                                                                                                                                position: Qt.vector3d(0.00119255, -0.023375, -0.0156955)
                                                                                                                                Node {
                                                                                                                                    id: joint_304
                                                                                                                                    objectName: "joint_304"
                                                                                                                                    position: Qt.vector3d(0.00119257, -0.0233748, -0.0156956)
                                                                                                                                    Node {
                                                                                                                                        id: joint_338
                                                                                                                                        objectName: "joint_338"
                                                                                                                                        position: Qt.vector3d(0.0540182, -0.0613138, -0.0588298)
                                                                                                                                        Node {
                                                                                                                                            id: joint_339
                                                                                                                                            objectName: "joint_339"
                                                                                                                                            position: Qt.vector3d(0.0149929, -0.0184366, -0.0200645)
                                                                                                                                            Node {
                                                                                                                                                id: joint_340
                                                                                                                                                objectName: "joint_340"
                                                                                                                                                position: Qt.vector3d(0.0149929, -0.0184366, -0.0200644)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_341
                                                                                                                                                    objectName: "joint_341"
                                                                                                                                                    position: Qt.vector3d(0.0149929, -0.0184366, -0.0200645)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_342
                                                                                                                                                        objectName: "joint_342"
                                                                                                                                                        position: Qt.vector3d(0.0149929, -0.0184366, -0.0200644)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_343
                                                                                                                                                            objectName: "joint_343"
                                                                                                                                                            position: Qt.vector3d(0.0149929, -0.0184366, -0.0200645)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_344
                                                                                                                                                                objectName: "joint_344"
                                                                                                                                                                position: Qt.vector3d(0.0149929, -0.0184366, -0.0200644)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_345
                                                                                                                                                                    objectName: "joint_345"
                                                                                                                                                                    position: Qt.vector3d(0.0149929, -0.0184366, -0.0200644)
                                                                                                                                                                }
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
                                                                                                                                        position: Qt.vector3d(-0.050289, -0.0742807, -0.103263)
                                                                                                                                        Node {
                                                                                                                                            id: joint_347
                                                                                                                                            objectName: "joint_347"
                                                                                                                                            position: Qt.vector3d(0.0088979, -0.0200656, -0.0119921)
                                                                                                                                            Node {
                                                                                                                                                id: joint_348
                                                                                                                                                objectName: "joint_348"
                                                                                                                                                position: Qt.vector3d(0.00889788, -0.0200656, -0.0119923)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_349
                                                                                                                                                    objectName: "joint_349"
                                                                                                                                                    position: Qt.vector3d(0.0088979, -0.0200656, -0.0119921)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_350
                                                                                                                                                        objectName: "joint_350"
                                                                                                                                                        position: Qt.vector3d(0.00889792, -0.0200654, -0.0119923)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_351
                                                                                                                                                            objectName: "joint_351"
                                                                                                                                                            position: Qt.vector3d(0.0088979, -0.0200654, -0.0119922)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_352
                                                                                                                                                                objectName: "joint_352"
                                                                                                                                                                position: Qt.vector3d(0.00889788, -0.0200657, -0.0119923)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_353
                                                                                                                                                                    objectName: "joint_353"
                                                                                                                                                                    position: Qt.vector3d(0.00889788, -0.0200654, -0.0119923)
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                    Node {
                                                                                                                                        id: joint_354
                                                                                                                                        objectName: "joint_354"
                                                                                                                                        position: Qt.vector3d(0.0105813, -0.144905, -0.0262534)
                                                                                                                                        Node {
                                                                                                                                            id: joint_355
                                                                                                                                            objectName: "joint_355"
                                                                                                                                            position: Qt.vector3d(0.0152477, -0.0169769, -0.0211322)
                                                                                                                                            Node {
                                                                                                                                                id: joint_356
                                                                                                                                                objectName: "joint_356"
                                                                                                                                                position: Qt.vector3d(0.0152478, -0.0169766, -0.0211322)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_357
                                                                                                                                                    objectName: "joint_357"
                                                                                                                                                    position: Qt.vector3d(0.0152477, -0.0169769, -0.0211321)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_358
                                                                                                                                                        objectName: "joint_358"
                                                                                                                                                        position: Qt.vector3d(0.0152478, -0.016977, -0.0211321)
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                    Node {
                                                                                                                                        id: joint_359
                                                                                                                                        objectName: "joint_359"
                                                                                                                                        position: Qt.vector3d(0.0749571, -0.0205078, 0.0703752)
                                                                                                                                        Node {
                                                                                                                                            id: joint_360
                                                                                                                                            objectName: "joint_360"
                                                                                                                                            position: Qt.vector3d(0.0124688, -0.0257481, -0.0115619)
                                                                                                                                            Node {
                                                                                                                                                id: joint_361
                                                                                                                                                objectName: "joint_361"
                                                                                                                                                position: Qt.vector3d(0.0124688, -0.0257487, -0.0115618)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_362
                                                                                                                                                    objectName: "joint_362"
                                                                                                                                                    position: Qt.vector3d(0.0124688, -0.0257483, -0.0115618)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_363
                                                                                                                                                        objectName: "joint_363"
                                                                                                                                                        position: Qt.vector3d(0.0124688, -0.0257484, -0.011562)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_364
                                                                                                                                                            objectName: "joint_364"
                                                                                                                                                            position: Qt.vector3d(0.0209543, -0.0178548, -0.019052)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_365
                                                                                                                                                                objectName: "joint_365"
                                                                                                                                                                position: Qt.vector3d(0.0209543, -0.0178546, -0.019052)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_366
                                                                                                                                                                    objectName: "joint_366"
                                                                                                                                                                    position: Qt.vector3d(0.0209543, -0.0178548, -0.019052)
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                    Node {
                                                                                                                                        id: joint_367
                                                                                                                                        objectName: "joint_367"
                                                                                                                                        position: Qt.vector3d(-0.0899901, -0.042337, 0.0200171)
                                                                                                                                        Node {
                                                                                                                                            id: joint_368
                                                                                                                                            objectName: "joint_368"
                                                                                                                                            position: Qt.vector3d(-0.0155442, -0.0249549, -0.0328808)
                                                                                                                                            Node {
                                                                                                                                                id: joint_369
                                                                                                                                                objectName: "joint_369"
                                                                                                                                                position: Qt.vector3d(-0.0155441, -0.0249552, -0.0328808)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_370
                                                                                                                                                    objectName: "joint_370"
                                                                                                                                                    position: Qt.vector3d(-0.0155442, -0.0249552, -0.0328809)
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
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
                                                                                position: Qt.vector3d(0.0326016, -0.0602191, 0.0640356)
                                                                                Node {
                                                                                    id: joint_444
                                                                                    objectName: "joint_444"
                                                                                    position: Qt.vector3d(0.0188795, -0.197298, -0.00102563)
                                                                                    Node {
                                                                                        id: joint_445
                                                                                        objectName: "joint_445"
                                                                                        position: Qt.vector3d(0.0486295, -0.188999, -0.0289257)
                                                                                        Node {
                                                                                            id: joint_469
                                                                                            objectName: "joint_469"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_468
                                                                                        objectName: "joint_468"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_467
                                                                                    objectName: "joint_467"
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_446
                                                                                objectName: "joint_446"
                                                                                position: Qt.vector3d(0.0610677, 0.0143691, 0.0110698)
                                                                                Node {
                                                                                    id: joint_447
                                                                                    objectName: "joint_447"
                                                                                    position: Qt.vector3d(0.085982, -0.192111, -0.0493014)
                                                                                    Node {
                                                                                        id: joint_448
                                                                                        objectName: "joint_448"
                                                                                        position: Qt.vector3d(0.0546123, -0.205634, -0.0357562)
                                                                                        Node {
                                                                                            id: joint_472
                                                                                            objectName: "joint_472"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_471
                                                                                        objectName: "joint_471"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_470
                                                                                    objectName: "joint_470"
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_449
                                                                                objectName: "joint_449"
                                                                                position: Qt.vector3d(0.0351783, -0.00991903, -0.0771605)
                                                                                Node {
                                                                                    id: joint_450
                                                                                    objectName: "joint_450"
                                                                                    position: Qt.vector3d(0.0290209, -0.193922, -0.0722681)
                                                                                    Node {
                                                                                        id: joint_451
                                                                                        objectName: "joint_451"
                                                                                        position: Qt.vector3d(0.0319428, -0.194648, -0.0673489)
                                                                                        Node {
                                                                                            id: joint_475
                                                                                            objectName: "joint_475"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_474
                                                                                        objectName: "joint_474"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_473
                                                                                    objectName: "joint_473"
                                                                                    position: Qt.vector3d(0, 0, -3.40598e-08)
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_452
                                                                                objectName: "joint_452"
                                                                                position: Qt.vector3d(-0.0532665, -0.00658689, -0.0647465)
                                                                                Node {
                                                                                    id: joint_453
                                                                                    objectName: "joint_453"
                                                                                    position: Qt.vector3d(0.00203923, -0.179318, -0.0204212)
                                                                                    Node {
                                                                                        id: joint_454
                                                                                        objectName: "joint_454"
                                                                                        position: Qt.vector3d(-0.0392545, -0.17565, 0.0086409)
                                                                                        Node {
                                                                                            id: joint_478
                                                                                            objectName: "joint_478"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_477
                                                                                        objectName: "joint_477"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_476
                                                                                    objectName: "joint_476"
                                                                                    position: Qt.vector3d(1.70299e-08, 0, 0)
                                                                                }
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_326
                                                                            objectName: "joint_326"
                                                                            position: Qt.vector3d(0.000503165, 0.107307, 0.0145604)
                                                                            Node {
                                                                                id: joint_327
                                                                                objectName: "joint_327"
                                                                                position: Qt.vector3d(0.00964963, -0.0093471, -0.0113654)
                                                                                Node {
                                                                                    id: joint_328
                                                                                    objectName: "joint_328"
                                                                                    position: Qt.vector3d(0.00964962, -0.0093471, -0.0113654)
                                                                                    Node {
                                                                                        id: joint_329
                                                                                        objectName: "joint_329"
                                                                                        position: Qt.vector3d(0.00964963, -0.00934683, -0.0113655)
                                                                                        Node {
                                                                                            id: joint_330
                                                                                            objectName: "joint_330"
                                                                                            position: Qt.vector3d(0.00964963, -0.00934737, -0.0113654)
                                                                                            Node {
                                                                                                id: joint_331
                                                                                                objectName: "joint_331"
                                                                                                position: Qt.vector3d(0.00964962, -0.0093471, -0.0113654)
                                                                                                Node {
                                                                                                    id: joint_332
                                                                                                    objectName: "joint_332"
                                                                                                    position: Qt.vector3d(0.00964963, -0.00934683, -0.0113655)
                                                                                                    Node {
                                                                                                        id: joint_333
                                                                                                        objectName: "joint_333"
                                                                                                        position: Qt.vector3d(0.0052986, -0.0146975, -0.000883171)
                                                                                                        Node {
                                                                                                            id: joint_334
                                                                                                            objectName: "joint_334"
                                                                                                            position: Qt.vector3d(0.00529858, -0.0146972, -0.000883205)
                                                                                                            Node {
                                                                                                                id: joint_335
                                                                                                                objectName: "joint_335"
                                                                                                                position: Qt.vector3d(0.0052986, -0.0146972, -0.000883171)
                                                                                                                Node {
                                                                                                                    id: joint_336
                                                                                                                    objectName: "joint_336"
                                                                                                                    position: Qt.vector3d(0.00529858, -0.0146975, -0.000883171)
                                                                                                                    Node {
                                                                                                                        id: joint_337
                                                                                                                        objectName: "joint_337"
                                                                                                                        position: Qt.vector3d(0.00529858, -0.0146972, -0.000883171)
                                                                                                                    }
                                                                                                                }
                                                                                                            }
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
                                                                            position: Qt.vector3d(-0.0180772, 0.14876, 0.0443248)
                                                                            Node {
                                                                                id: joint_378
                                                                                objectName: "joint_378"
                                                                                position: Qt.vector3d(0.00993841, 0.000820705, -0.0159817)
                                                                                Node {
                                                                                    id: joint_379
                                                                                    objectName: "joint_379"
                                                                                    position: Qt.vector3d(0.00993838, 0.000820977, -0.0159817)
                                                                                    Node {
                                                                                        id: joint_380
                                                                                        objectName: "joint_380"
                                                                                        position: Qt.vector3d(0.00993841, 0.000820705, -0.0159817)
                                                                                        Node {
                                                                                            id: joint_381
                                                                                            objectName: "joint_381"
                                                                                            position: Qt.vector3d(0.00993839, 0.000820977, -0.0159818)
                                                                                            Node {
                                                                                                id: joint_382
                                                                                                objectName: "joint_382"
                                                                                                position: Qt.vector3d(0.00993841, 0.000820705, -0.0159817)
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    id: joint_371
                                                    objectName: "joint_371"
                                                    position: Qt.vector3d(-0.0217776, 0.043599, -0.0108802)
                                                    Node {
                                                        id: joint_372
                                                        objectName: "joint_372"
                                                        position: Qt.vector3d(0.00511055, 0.012825, -0.00426086)
                                                        Node {
                                                            id: joint_373
                                                            objectName: "joint_373"
                                                            position: Qt.vector3d(0.00511053, 0.0128256, -0.00426088)
                                                            Node {
                                                                id: joint_374
                                                                objectName: "joint_374"
                                                                position: Qt.vector3d(0.00511055, 0.0128253, -0.00426088)
                                                                Node {
                                                                    id: joint_375
                                                                    objectName: "joint_375"
                                                                    position: Qt.vector3d(0.00511054, 0.0128256, -0.00426085)
                                                                    Node {
                                                                        id: joint_376
                                                                        objectName: "joint_376"
                                                                        position: Qt.vector3d(0.00511054, 0.0128256, -0.00426088)
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_281
                                                objectName: "joint_281"
                                                position: Qt.vector3d(-0.120134, 0.263674, -0.0889401)
                                                Node {
                                                    id: joint_283
                                                    objectName: "joint_283"
                                                }
                                                Node {
                                                    id: joint_305
                                                    objectName: "joint_305"
                                                    position: Qt.vector3d(-0.0316474, 0.0430516, -0.0569553)
                                                    Node {
                                                        id: joint_306
                                                        objectName: "joint_306"
                                                        position: Qt.vector3d(-0.0092087, -0.0299467, -0.0118408)
                                                        Node {
                                                            id: joint_307
                                                            objectName: "joint_307"
                                                            position: Qt.vector3d(-0.00920868, -0.0299467, -0.0118408)
                                                            Node {
                                                                id: joint_308
                                                                objectName: "joint_308"
                                                                position: Qt.vector3d(-0.00920868, -0.0299465, -0.0118408)
                                                                Node {
                                                                    id: joint_309
                                                                    objectName: "joint_309"
                                                                    position: Qt.vector3d(-0.00920866, -0.0299467, -0.0118408)
                                                                    Node {
                                                                        id: joint_310
                                                                        objectName: "joint_310"
                                                                        position: Qt.vector3d(-0.00920873, -0.0299467, -0.0118408)
                                                                        Node {
                                                                            id: joint_311
                                                                            objectName: "joint_311"
                                                                            position: Qt.vector3d(-0.00920868, -0.0299467, -0.0118408)
                                                                            Node {
                                                                                id: joint_312
                                                                                objectName: "joint_312"
                                                                                position: Qt.vector3d(-0.00474623, -0.0344494, -0.00744869)
                                                                                Node {
                                                                                    id: joint_313
                                                                                    objectName: "joint_313"
                                                                                    position: Qt.vector3d(-0.00474623, -0.0344489, -0.00744866)
                                                                                    Node {
                                                                                        id: joint_314
                                                                                        objectName: "joint_314"
                                                                                        position: Qt.vector3d(-0.00474623, -0.0344492, -0.00744864)
                                                                                        Node {
                                                                                            id: joint_315
                                                                                            objectName: "joint_315"
                                                                                            position: Qt.vector3d(-0.00474622, -0.0344492, -0.00744867)
                                                                                            Node {
                                                                                                id: joint_316
                                                                                                objectName: "joint_316"
                                                                                                position: Qt.vector3d(-0.00474623, -0.0344494, -0.00744867)
                                                                                                Node {
                                                                                                    id: joint_317
                                                                                                    objectName: "joint_317"
                                                                                                    position: Qt.vector3d(-0.00474623, -0.0344492, -0.00744864)
                                                                                                    Node {
                                                                                                        id: joint_318
                                                                                                        objectName: "joint_318"
                                                                                                        position: Qt.vector3d(-0.00530345, -0.0329326, -0.0111036)
                                                                                                        Node {
                                                                                                            id: joint_319
                                                                                                            objectName: "joint_319"
                                                                                                            position: Qt.vector3d(-0.00530348, -0.0329326, -0.0111036)
                                                                                                            Node {
                                                                                                                id: joint_320
                                                                                                                objectName: "joint_320"
                                                                                                                position: Qt.vector3d(-0.00530345, -0.0329323, -0.0111036)
                                                                                                                Node {
                                                                                                                    id: joint_321
                                                                                                                    objectName: "joint_321"
                                                                                                                    position: Qt.vector3d(-0.00530347, -0.0329326, -0.0111036)
                                                                                                                    Node {
                                                                                                                        id: joint_322
                                                                                                                        objectName: "joint_322"
                                                                                                                        position: Qt.vector3d(-0.00530348, -0.0329323, -0.0111037)
                                                                                                                        Node {
                                                                                                                            id: joint_323
                                                                                                                            objectName: "joint_323"
                                                                                                                            position: Qt.vector3d(-0.00530345, -0.0329324, -0.0111036)
                                                                                                                            Node {
                                                                                                                                id: joint_324
                                                                                                                                objectName: "joint_324"
                                                                                                                                position: Qt.vector3d(-0.00119252, -0.0233751, -0.0156954)
                                                                                                                                Node {
                                                                                                                                    id: joint_325
                                                                                                                                    objectName: "joint_325"
                                                                                                                                    position: Qt.vector3d(-0.00119262, -0.0233746, -0.0156955)
                                                                                                                                    Node {
                                                                                                                                        id: joint_395
                                                                                                                                        objectName: "joint_395"
                                                                                                                                        position: Qt.vector3d(-0.0540184, -0.0613142, -0.0588297)
                                                                                                                                        Node {
                                                                                                                                            id: joint_396
                                                                                                                                            objectName: "joint_396"
                                                                                                                                            position: Qt.vector3d(-0.0149929, -0.0184364, -0.0200644)
                                                                                                                                            Node {
                                                                                                                                                id: joint_397
                                                                                                                                                objectName: "joint_397"
                                                                                                                                                position: Qt.vector3d(-0.014993, -0.0184366, -0.0200643)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_398
                                                                                                                                                    objectName: "joint_398"
                                                                                                                                                    position: Qt.vector3d(-0.014993, -0.0184366, -0.0200645)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_399
                                                                                                                                                        objectName: "joint_399"
                                                                                                                                                        position: Qt.vector3d(-0.0149929, -0.0184366, -0.0200643)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_400
                                                                                                                                                            objectName: "joint_400"
                                                                                                                                                            position: Qt.vector3d(-0.014993, -0.0184366, -0.0200644)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_401
                                                                                                                                                                objectName: "joint_401"
                                                                                                                                                                position: Qt.vector3d(-0.0149929, -0.0184366, -0.0200643)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_402
                                                                                                                                                                    objectName: "joint_402"
                                                                                                                                                                    position: Qt.vector3d(-0.014993, -0.0184366, -0.0200644)
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                    Node {
                                                                                                                                        id: joint_403
                                                                                                                                        objectName: "joint_403"
                                                                                                                                        position: Qt.vector3d(0.0502889, -0.0742807, -0.103263)
                                                                                                                                        Node {
                                                                                                                                            id: joint_404
                                                                                                                                            objectName: "joint_404"
                                                                                                                                            position: Qt.vector3d(-0.00889799, -0.0200657, -0.0119923)
                                                                                                                                            Node {
                                                                                                                                                id: joint_405
                                                                                                                                                objectName: "joint_405"
                                                                                                                                                position: Qt.vector3d(-0.00889795, -0.0200654, -0.0119922)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_406
                                                                                                                                                    objectName: "joint_406"
                                                                                                                                                    position: Qt.vector3d(-0.00889797, -0.0200657, -0.0119921)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_407
                                                                                                                                                        objectName: "joint_407"
                                                                                                                                                        position: Qt.vector3d(-0.00889797, -0.0200656, -0.0119923)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_408
                                                                                                                                                            objectName: "joint_408"
                                                                                                                                                            position: Qt.vector3d(-0.00889795, -0.0200656, -0.0119921)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_409
                                                                                                                                                                objectName: "joint_409"
                                                                                                                                                                position: Qt.vector3d(-0.00889797, -0.0200656, -0.0119924)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_410
                                                                                                                                                                    objectName: "joint_410"
                                                                                                                                                                    position: Qt.vector3d(-0.00889797, -0.0200654, -0.0119923)
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                    Node {
                                                                                                                                        id: joint_411
                                                                                                                                        objectName: "joint_411"
                                                                                                                                        position: Qt.vector3d(-0.0105812, -0.144905, -0.0262533)
                                                                                                                                        Node {
                                                                                                                                            id: joint_412
                                                                                                                                            objectName: "joint_412"
                                                                                                                                            position: Qt.vector3d(-0.0152477, -0.0169769, -0.0211321)
                                                                                                                                            Node {
                                                                                                                                                id: joint_413
                                                                                                                                                objectName: "joint_413"
                                                                                                                                                position: Qt.vector3d(-0.0152477, -0.016977, -0.021132)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_414
                                                                                                                                                    objectName: "joint_414"
                                                                                                                                                    position: Qt.vector3d(-0.0152477, -0.0169769, -0.0211322)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_415
                                                                                                                                                        objectName: "joint_415"
                                                                                                                                                        position: Qt.vector3d(-0.0152477, -0.0169769, -0.0211321)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_416
                                                                                                                                                            objectName: "joint_416"
                                                                                                                                                            position: Qt.vector3d(-0.0152477, -0.0169769, -0.0211321)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_417
                                                                                                                                                                objectName: "joint_417"
                                                                                                                                                                position: Qt.vector3d(-0.0152477, -0.0169769, -0.0211321)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_418
                                                                                                                                                                    objectName: "joint_418"
                                                                                                                                                                    position: Qt.vector3d(-0.0152477, -0.016977, -0.0211321)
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
                                                                                                                                        position: Qt.vector3d(-0.0749576, -0.0205078, 0.0703751)
                                                                                                                                        Node {
                                                                                                                                            id: joint_420
                                                                                                                                            objectName: "joint_420"
                                                                                                                                            position: Qt.vector3d(-0.0124687, -0.0257484, -0.011562)
                                                                                                                                            Node {
                                                                                                                                                id: joint_421
                                                                                                                                                objectName: "joint_421"
                                                                                                                                                position: Qt.vector3d(-0.0124688, -0.0257485, -0.0115618)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_422
                                                                                                                                                    objectName: "joint_422"
                                                                                                                                                    position: Qt.vector3d(-0.0124688, -0.0257488, -0.0115619)
                                                                                                                                                    Node {
                                                                                                                                                        id: joint_423
                                                                                                                                                        objectName: "joint_423"
                                                                                                                                                        position: Qt.vector3d(-0.0124688, -0.025748, -0.0115619)
                                                                                                                                                        Node {
                                                                                                                                                            id: joint_424
                                                                                                                                                            objectName: "joint_424"
                                                                                                                                                            position: Qt.vector3d(-0.0209541, -0.0178543, -0.0190517)
                                                                                                                                                            Node {
                                                                                                                                                                id: joint_425
                                                                                                                                                                objectName: "joint_425"
                                                                                                                                                                position: Qt.vector3d(-0.0209542, -0.0178546, -0.0190517)
                                                                                                                                                                Node {
                                                                                                                                                                    id: joint_426
                                                                                                                                                                    objectName: "joint_426"
                                                                                                                                                                    position: Qt.vector3d(-0.0209542, -0.0178548, -0.0190517)
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                    Node {
                                                                                                                                        id: joint_427
                                                                                                                                        objectName: "joint_427"
                                                                                                                                        position: Qt.vector3d(0.08999, -0.042337, 0.0200172)
                                                                                                                                        Node {
                                                                                                                                            id: joint_428
                                                                                                                                            objectName: "joint_428"
                                                                                                                                            position: Qt.vector3d(0.0155442, -0.0249549, -0.0328806)
                                                                                                                                            Node {
                                                                                                                                                id: joint_429
                                                                                                                                                objectName: "joint_429"
                                                                                                                                                position: Qt.vector3d(0.0155442, -0.0249552, -0.0328807)
                                                                                                                                                Node {
                                                                                                                                                    id: joint_430
                                                                                                                                                    objectName: "joint_430"
                                                                                                                                                    position: Qt.vector3d(0.0155443, -0.0249552, -0.0328807)
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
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
                                                                                position: Qt.vector3d(-0.0326016, -0.0602185, 0.0640358)
                                                                                Node {
                                                                                    id: joint_456
                                                                                    objectName: "joint_456"
                                                                                    position: Qt.vector3d(-0.0188797, -0.197302, -0.00102607)
                                                                                    Node {
                                                                                        id: joint_457
                                                                                        objectName: "joint_457"
                                                                                        position: Qt.vector3d(-0.0486982, -0.189129, -0.02897)
                                                                                        Node {
                                                                                            id: joint_481
                                                                                            objectName: "joint_481"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_480
                                                                                        objectName: "joint_480"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_479
                                                                                    objectName: "joint_479"
                                                                                    position: Qt.vector3d(0, 0, 1.70299e-08)
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_458
                                                                                objectName: "joint_458"
                                                                                position: Qt.vector3d(-0.0610676, 0.0143697, 0.0110704)
                                                                                Node {
                                                                                    id: joint_459
                                                                                    objectName: "joint_459"
                                                                                    position: Qt.vector3d(-0.085971, -0.19208, -0.0492957)
                                                                                    Node {
                                                                                        id: joint_460
                                                                                        objectName: "joint_460"
                                                                                        position: Qt.vector3d(-0.0545573, -0.205506, -0.0356958)
                                                                                        Node {
                                                                                            id: joint_484
                                                                                            objectName: "joint_484"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_483
                                                                                        objectName: "joint_483"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_482
                                                                                    objectName: "joint_482"
                                                                                    position: Qt.vector3d(1.70299e-08, 0, 0)
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_461
                                                                                objectName: "joint_461"
                                                                                position: Qt.vector3d(-0.0351784, -0.00991849, -0.0771602)
                                                                                Node {
                                                                                    id: joint_462
                                                                                    objectName: "joint_462"
                                                                                    position: Qt.vector3d(-0.0290176, -0.193903, -0.0722617)
                                                                                    Node {
                                                                                        id: joint_463
                                                                                        objectName: "joint_463"
                                                                                        position: Qt.vector3d(-0.0319138, -0.19455, -0.067287)
                                                                                        Node {
                                                                                            id: joint_487
                                                                                            objectName: "joint_487"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_486
                                                                                        objectName: "joint_486"
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_485
                                                                                    objectName: "joint_485"
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_464
                                                                                objectName: "joint_464"
                                                                                position: Qt.vector3d(0.0532666, -0.00658607, -0.0647464)
                                                                                Node {
                                                                                    id: joint_465
                                                                                    objectName: "joint_465"
                                                                                    position: Qt.vector3d(-0.00204286, -0.179279, -0.0204201)
                                                                                    Node {
                                                                                        id: joint_466
                                                                                        objectName: "joint_466"
                                                                                        position: Qt.vector3d(0.0392468, -0.17555, 0.00866727)
                                                                                        Node {
                                                                                            id: joint_490
                                                                                            objectName: "joint_490"
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_489
                                                                                        objectName: "joint_489"
                                                                                        position: Qt.vector3d(-1.70299e-08, 0, 0)
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_488
                                                                                    objectName: "joint_488"
                                                                                    position: Qt.vector3d(1.70299e-08, 0, 0)
                                                                                }
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: joint_383
                                                                            objectName: "joint_383"
                                                                            position: Qt.vector3d(-0.000503234, 0.107308, 0.0145606)
                                                                            Node {
                                                                                id: joint_384
                                                                                objectName: "joint_384"
                                                                                position: Qt.vector3d(-0.00964962, -0.0093471, -0.0113654)
                                                                                Node {
                                                                                    id: joint_385
                                                                                    objectName: "joint_385"
                                                                                    position: Qt.vector3d(-0.00964958, -0.00934737, -0.0113654)
                                                                                    Node {
                                                                                        id: joint_386
                                                                                        objectName: "joint_386"
                                                                                        position: Qt.vector3d(-0.00964963, -0.00934683, -0.0113654)
                                                                                        Node {
                                                                                            id: joint_387
                                                                                            objectName: "joint_387"
                                                                                            position: Qt.vector3d(-0.00964962, -0.00934737, -0.0113654)
                                                                                            Node {
                                                                                                id: joint_388
                                                                                                objectName: "joint_388"
                                                                                                position: Qt.vector3d(-0.0096496, -0.0093471, -0.0113654)
                                                                                                Node {
                                                                                                    id: joint_389
                                                                                                    objectName: "joint_389"
                                                                                                    position: Qt.vector3d(-0.00964962, -0.00934655, -0.0113654)
                                                                                                    Node {
                                                                                                        id: joint_390
                                                                                                        objectName: "joint_390"
                                                                                                        position: Qt.vector3d(-0.00529856, -0.0146972, -0.000883171)
                                                                                                        Node {
                                                                                                            id: joint_391
                                                                                                            objectName: "joint_391"
                                                                                                            position: Qt.vector3d(-0.00529861, -0.0146972, -0.000883171)
                                                                                                            Node {
                                                                                                                id: joint_392
                                                                                                                objectName: "joint_392"
                                                                                                                position: Qt.vector3d(-0.00529863, -0.0146972, -0.000883171)
                                                                                                                Node {
                                                                                                                    id: joint_393
                                                                                                                    objectName: "joint_393"
                                                                                                                    position: Qt.vector3d(-0.00529861, -0.0146975, -0.000883205)
                                                                                                                    Node {
                                                                                                                        id: joint_394
                                                                                                                        objectName: "joint_394"
                                                                                                                        position: Qt.vector3d(-0.0052986, -0.0146972, -0.000883136)
                                                                                                                    }
                                                                                                                }
                                                                                                            }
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
                                                                            id: joint_437
                                                                            objectName: "joint_437"
                                                                            position: Qt.vector3d(0.0180774, 0.148761, 0.0443251)
                                                                            Node {
                                                                                id: joint_438
                                                                                objectName: "joint_438"
                                                                                position: Qt.vector3d(-0.00993844, 0.00082016, -0.0159817)
                                                                                Node {
                                                                                    id: joint_439
                                                                                    objectName: "joint_439"
                                                                                    position: Qt.vector3d(-0.00993846, 0.00082125, -0.0159817)
                                                                                    Node {
                                                                                        id: joint_440
                                                                                        objectName: "joint_440"
                                                                                        position: Qt.vector3d(-0.00993848, 0.000820432, -0.0159818)
                                                                                        Node {
                                                                                            id: joint_441
                                                                                            objectName: "joint_441"
                                                                                            position: Qt.vector3d(-0.00993839, 0.000820432, -0.0159817)
                                                                                            Node {
                                                                                                id: joint_442
                                                                                                objectName: "joint_442"
                                                                                                position: Qt.vector3d(-0.00993851, 0.00082125, -0.0159817)
                                                                                            }
                                                                                        }
                                                                                    }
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
                                                    position: Qt.vector3d(0.0217774, 0.0435984, -0.0108805)
                                                    Node {
                                                        id: joint_432
                                                        objectName: "joint_432"
                                                        position: Qt.vector3d(-0.0051105, 0.0128256, -0.00426084)
                                                        Node {
                                                            id: joint_433
                                                            objectName: "joint_433"
                                                            position: Qt.vector3d(-0.00511053, 0.012825, -0.00426084)
                                                            Node {
                                                                id: joint_434
                                                                objectName: "joint_434"
                                                                position: Qt.vector3d(-0.00511051, 0.0128258, -0.00426081)
                                                                Node {
                                                                    id: joint_435
                                                                    objectName: "joint_435"
                                                                    position: Qt.vector3d(-0.00511051, 0.0128256, -0.00426081)
                                                                    Node {
                                                                        id: joint_436
                                                                        objectName: "joint_436"
                                                                        position: Qt.vector3d(-0.0051105, 0.0128253, -0.00426085)
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: shoulder_helper_l
                                            objectName: "shoulder_helper_l"
                                            position: Qt.vector3d(0.0418336, 0.0606586, -0.00282699)
                                        }
                                        Node {
                                            id: shoulder_helper_r
                                            objectName: "shoulder_helper_r"
                                            position: Qt.vector3d(-0.0418334, 0.0606586, -0.00282704)
                                        }
                                        Node {
                                            id: joint_207
                                            objectName: "joint_207"
                                            position: Qt.vector3d(0.0267908, 0.124738, -0.0669634)
                                            Node {
                                                id: joint_208
                                                objectName: "joint_208"
                                                position: Qt.vector3d(0.0202542, -0.057154, 0.00166766)
                                                Node {
                                                    id: joint_273
                                                    objectName: "joint_273"
                                                    position: Qt.vector3d(-8.51495e-09, 0, -8.51495e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_209
                                                objectName: "joint_209"
                                                position: Qt.vector3d(-0.0164809, -0.0451366, 0.00208129)
                                                Node {
                                                    id: joint_274
                                                    objectName: "joint_274"
                                                    position: Qt.vector3d(2.12874e-09, 0, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_210
                                                objectName: "joint_210"
                                                position: Qt.vector3d(0.0315055, -0.0308317, 0.026649)
                                                Node {
                                                    id: joint_275
                                                    objectName: "joint_275"
                                                    position: Qt.vector3d(0, 0, -8.51495e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_272
                                                objectName: "joint_272"
                                            }
                                        }
                                        Node {
                                            id: joint_211
                                            objectName: "joint_211"
                                            position: Qt.vector3d(-0.0267901, 0.124738, -0.0669634)
                                            Node {
                                                id: joint_212
                                                objectName: "joint_212"
                                                position: Qt.vector3d(-0.0202541, -0.0571542, 0.00166774)
                                                Node {
                                                    id: joint_277
                                                    objectName: "joint_277"
                                                }
                                            }
                                            Node {
                                                id: joint_213
                                                objectName: "joint_213"
                                                position: Qt.vector3d(0.0164812, -0.0451363, 0.00208141)
                                                Node {
                                                    id: joint_278
                                                    objectName: "joint_278"
                                                    position: Qt.vector3d(7.45058e-09, 0, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_214
                                                objectName: "joint_214"
                                                position: Qt.vector3d(-0.0315055, -0.0308317, 0.0266489)
                                                Node {
                                                    id: joint_279
                                                    objectName: "joint_279"
                                                    position: Qt.vector3d(-8.51495e-09, 0, 1.70299e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_276
                                                objectName: "joint_276"
                                                position: Qt.vector3d(-4.25747e-09, 0, -1.70299e-08)
                                            }
                                        }
                                        Node {
                                            id: joint_491
                                            objectName: "joint_491"
                                            position: Qt.vector3d(4.28571e-07, 0.0278386, -0.0555926)
                                            Node {
                                                id: joint_521
                                                objectName: "joint_521"
                                                position: Qt.vector3d(-6.49639e-14, 0, 0)
                                            }
                                        }
                                        Node {
                                            id: joint_492
                                            objectName: "joint_492"
                                            position: Qt.vector3d(1.07143e-07, 0.0331301, 0.0595456)
                                            Node {
                                                id: joint_522
                                                objectName: "joint_522"
                                                position: Qt.vector3d(-1.21807e-14, 0, 6.38621e-09)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_025
                                        objectName: "joint_025"
                                        position: Qt.vector3d(0.0277337, 0.286818, -0.103509)
                                        Node {
                                            id: clavicle_l
                                            objectName: "clavicle_l"
                                            position: Qt.vector3d(-4.25747e-09, 0, -1.70299e-08)
                                            Node {
                                                id: joint_027
                                                objectName: "joint_027"
                                                position: Qt.vector3d(0.146055, -0.0430151, -0.00202671)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_030
                                                        objectName: "joint_030"
                                                        position: Qt.vector3d(0.187499, -0.137295, -0.00260647)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.124999, -0.09153, -0.00100813)
                                                            Node {
                                                                id: joint_035
                                                                objectName: "joint_035"
                                                                position: Qt.vector3d(0.174695, -0.127928, 0.00323369)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.116463, -0.0852855, 0.00215578)
                                                                    Node {
                                                                        id: joint_042
                                                                        objectName: "joint_042"
                                                                        position: Qt.vector3d(0.0831087, -0.0444963, 0.00333383)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00634589, -0.0168758, 0.0177257)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0340973, -0.0433043, 0.0363885)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0256965, -0.0272187, 0.0261668)
                                                                                Node {
                                                                                    id: joint_836
                                                                                    objectName: "joint_836"
                                                                                    position: Qt.vector3d(0.0256964, -0.0272179, 0.0261668)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.106901, -0.0625743, 0.0319369)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0404779, -0.0353062, -0.00207462)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0281463, -0.0177419, -0.00113108)
                                                                                Node {
                                                                                    id: joint_837
                                                                                    objectName: "joint_837"
                                                                                    position: Qt.vector3d(0.0281462, -0.0177422, -0.00113103)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.108447, -0.0580631, 0.00434863)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0411426, -0.0388184, -0.00101608)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0360877, -0.0206397, -0.000692815)
                                                                                Node {
                                                                                    id: joint_838
                                                                                    objectName: "joint_838"
                                                                                    position: Qt.vector3d(0.0360877, -0.0206398, -0.00069281)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.100222, -0.0598342, -0.0217714)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0388501, -0.0358159, -0.000895866)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.033258, -0.0190025, -0.000807541)
                                                                                Node {
                                                                                    id: joint_839
                                                                                    objectName: "joint_839"
                                                                                    position: Qt.vector3d(0.0332579, -0.019002, -0.000807532)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0821013, -0.0651696, -0.043606)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0309133, -0.0286018, -0.00107769)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0211723, -0.0144543, -0.000690375)
                                                                                Node {
                                                                                    id: joint_840
                                                                                    objectName: "joint_840"
                                                                                    position: Qt.vector3d(0.0211723, -0.0144546, -0.000690349)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_036
                                                                objectName: "joint_036"
                                                                position: Qt.vector3d(0.0931707, -0.0682286, 0.00172463)
                                                            }
                                                            Node {
                                                                id: joint_037
                                                                objectName: "joint_037"
                                                                position: Qt.vector3d(0.151402, -0.110871, 0.00280253)
                                                            }
                                                            Node {
                                                                id: joint_038
                                                                objectName: "joint_038"
                                                                position: Qt.vector3d(0.209634, -0.153514, 0.00388042)
                                                                Node {
                                                                    id: joint_144
                                                                    objectName: "joint_144"
                                                                    position: Qt.vector3d(0.00825684, -0.00751863, -0.00127489)
                                                                    Node {
                                                                        id: joint_145
                                                                        objectName: "joint_145"
                                                                        position: Qt.vector3d(0.0336477, -0.0325843, -0.00178524)
                                                                        Node {
                                                                            id: joint_146
                                                                            objectName: "joint_146"
                                                                            position: Qt.vector3d(0.033648, -0.0325828, -0.00178524)
                                                                            Node {
                                                                                id: joint_804
                                                                                objectName: "joint_804"
                                                                                position: Qt.vector3d(-0.0180586, 0.0392155, -0.0866774)
                                                                                Node {
                                                                                    id: joint_805
                                                                                    objectName: "joint_805"
                                                                                    position: Qt.vector3d(-0.0046852, 0.0242517, -0.0514538)
                                                                                    Node {
                                                                                        id: joint_806
                                                                                        objectName: "joint_806"
                                                                                        position: Qt.vector3d(-0.00468493, 0.0242518, -0.0514537)
                                                                                        Node {
                                                                                            id: joint_807
                                                                                            objectName: "joint_807"
                                                                                            position: Qt.vector3d(-0.00468499, 0.0242517, -0.0514537)
                                                                                            Node {
                                                                                                id: joint_823
                                                                                                objectName: "joint_823"
                                                                                                position: Qt.vector3d(-0.211668, -1.96243, 0.297055)
                                                                                            }
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_822
                                                                                            objectName: "joint_822"
                                                                                            position: Qt.vector3d(-0.216353, -1.93817, 0.245602)
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_821
                                                                                        objectName: "joint_821"
                                                                                        position: Qt.vector3d(-0.221038, -1.91392, 0.194148)
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_820
                                                                                    objectName: "joint_820"
                                                                                    position: Qt.vector3d(-0.225723, -1.88967, 0.142694)
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_808
                                                                                objectName: "joint_808"
                                                                                position: Qt.vector3d(-0.0347112, 0.0161236, -0.0840158)
                                                                                Node {
                                                                                    id: joint_809
                                                                                    objectName: "joint_809"
                                                                                    position: Qt.vector3d(-0.0254972, -0.00292914, -0.0509792)
                                                                                    Node {
                                                                                        id: joint_810
                                                                                        objectName: "joint_810"
                                                                                        position: Qt.vector3d(-0.0254972, -0.00292901, -0.0509792)
                                                                                        Node {
                                                                                            id: joint_811
                                                                                            objectName: "joint_811"
                                                                                            position: Qt.vector3d(-0.0254973, -0.00292914, -0.0509792)
                                                                                            Node {
                                                                                                id: joint_827
                                                                                                objectName: "joint_827"
                                                                                                position: Qt.vector3d(-0.132579, -1.85779, 0.29297)
                                                                                            }
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_826
                                                                                            objectName: "joint_826"
                                                                                            position: Qt.vector3d(-0.158076, -1.86072, 0.241991)
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_825
                                                                                        objectName: "joint_825"
                                                                                        position: Qt.vector3d(-0.183574, -1.86365, 0.191012)
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_824
                                                                                    objectName: "joint_824"
                                                                                    position: Qt.vector3d(-0.209071, -1.86658, 0.140032)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_041
                                                                objectName: "joint_041"
                                                                position: Qt.vector3d(0.291158, -0.213214, 0.00538946)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_031
                                                        objectName: "joint_031"
                                                        position: Qt.vector3d(0.0999993, -0.0732246, -0.00139011)
                                                    }
                                                    Node {
                                                        id: joint_032
                                                        objectName: "joint_032"
                                                        position: Qt.vector3d(0.162499, -0.118989, -0.00225894)
                                                    }
                                                    Node {
                                                        id: joint_033
                                                        objectName: "joint_033"
                                                        position: Qt.vector3d(0.224999, -0.164754, -0.00312777)
                                                    }
                                                    Node {
                                                        id: elbow_helper_l
                                                        objectName: "elbow_helper_l"
                                                        position: Qt.vector3d(0.312498, -0.228826, -0.0036146)
                                                    }
                                                    Node {
                                                        id: joint_499
                                                        objectName: "joint_499"
                                                        position: Qt.vector3d(0.204818, -0.089548, -0.00778518)
                                                        Node {
                                                            id: joint_503
                                                            objectName: "joint_503"
                                                            position: Qt.vector3d(-0.0481681, 0.0807589, 0.00948109)
                                                            Node {
                                                                id: joint_530
                                                                objectName: "joint_530"
                                                                position: Qt.vector3d(0, 0, 4.25747e-09)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_504
                                                            objectName: "joint_504"
                                                            position: Qt.vector3d(-0.0416315, 0.0753306, 0.0116919)
                                                            Node {
                                                                id: joint_534
                                                                objectName: "joint_534"
                                                                position: Qt.vector3d(0, 0, -8.51495e-09)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_505
                                                            objectName: "joint_505"
                                                            position: Qt.vector3d(-0.0481679, 0.0807589, -0.00775415)
                                                            Node {
                                                                id: joint_535
                                                                objectName: "joint_535"
                                                                position: Qt.vector3d(0, 0, -4.25747e-09)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_506
                                                            objectName: "joint_506"
                                                            position: Qt.vector3d(-0.0416316, 0.0753309, -0.00996509)
                                                            Node {
                                                                id: joint_536
                                                                objectName: "joint_536"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_529
                                                            objectName: "joint_529"
                                                            position: Qt.vector3d(0, 0, 8.51495e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_500
                                                        objectName: "joint_500"
                                                        position: Qt.vector3d(0.17785, -0.136193, 0.0449666)
                                                        Node {
                                                            id: joint_531
                                                            objectName: "joint_531"
                                                            position: Qt.vector3d(0, 0, 3.19311e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_501
                                                        objectName: "joint_501"
                                                        position: Qt.vector3d(0.153413, -0.173189, -0.00590974)
                                                        Node {
                                                            id: joint_532
                                                            objectName: "joint_532"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_502
                                                        objectName: "joint_502"
                                                        position: Qt.vector3d(0.17785, -0.136193, -0.0644705)
                                                        Node {
                                                            id: joint_533
                                                            objectName: "joint_533"
                                                            position: Qt.vector3d(-3.40598e-08, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_044
                                                objectName: "joint_044"
                                                position: Qt.vector3d(0.146055, -0.0430156, -0.00202706)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_043
                                        objectName: "joint_043"
                                        position: Qt.vector3d(0.135276, 0.197265, 0.0397243)
                                    }
                                    Node {
                                        id: joint_058
                                        objectName: "joint_058"
                                        position: Qt.vector3d(-0.0277339, 0.286818, -0.103509)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            position: Qt.vector3d(-2.12874e-09, 0, -1.70299e-08)
                                            Node {
                                                id: joint_060
                                                objectName: "joint_060"
                                                position: Qt.vector3d(-0.146055, -0.0430153, -0.00202698)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_063
                                                        objectName: "joint_063"
                                                        position: Qt.vector3d(-0.187499, -0.137295, -0.0026062)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.124999, -0.09153, -0.00100765)
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(-0.174695, -0.127928, 0.0032341)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.116463, -0.0852855, 0.00215606)
                                                                    Node {
                                                                        id: joint_075
                                                                        objectName: "joint_075"
                                                                        position: Qt.vector3d(-0.0831086, -0.044496, 0.00333275)
                                                                    }
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00634582, -0.0168759, 0.0177257)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0340973, -0.0433043, 0.0363886)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0256964, -0.027218, 0.0261669)
                                                                                Node {
                                                                                    id: joint_841
                                                                                    objectName: "joint_841"
                                                                                    position: Qt.vector3d(-0.0256964, -0.0272183, 0.0261669)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.106901, -0.0625743, 0.0319372)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0404779, -0.035306, -0.00207454)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0281464, -0.017742, -0.00113102)
                                                                                Node {
                                                                                    id: joint_842
                                                                                    objectName: "joint_842"
                                                                                    position: Qt.vector3d(-0.0281461, -0.0177426, -0.00113095)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.108448, -0.0580628, 0.00434889)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0411424, -0.0388184, -0.00101599)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0360877, -0.02064, -0.000692704)
                                                                                Node {
                                                                                    id: joint_843
                                                                                    objectName: "joint_843"
                                                                                    position: Qt.vector3d(-0.0360877, -0.0206397, -0.000692708)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.100222, -0.0598343, -0.0217711)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0388498, -0.0358161, -0.000895807)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0332581, -0.019002, -0.000807422)
                                                                                Node {
                                                                                    id: joint_844
                                                                                    objectName: "joint_844"
                                                                                    position: Qt.vector3d(-0.0332579, -0.0190021, -0.000807464)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0821016, -0.0651696, -0.0436058)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0309131, -0.0286015, -0.00107763)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0211723, -0.0144543, -0.000690298)
                                                                                Node {
                                                                                    id: joint_845
                                                                                    objectName: "joint_845"
                                                                                    position: Qt.vector3d(-0.0211723, -0.0144546, -0.000690315)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_069
                                                                objectName: "joint_069"
                                                                position: Qt.vector3d(-0.0931705, -0.0682284, 0.00172486)
                                                            }
                                                            Node {
                                                                id: joint_070
                                                                objectName: "joint_070"
                                                                position: Qt.vector3d(-0.151402, -0.110871, 0.00280289)
                                                            }
                                                            Node {
                                                                id: joint_071
                                                                objectName: "joint_071"
                                                                position: Qt.vector3d(-0.209634, -0.153514, 0.00388092)
                                                                Node {
                                                                    id: joint_147
                                                                    objectName: "joint_147"
                                                                    position: Qt.vector3d(-0.00825616, -0.00751727, -0.00127579)
                                                                    Node {
                                                                        id: joint_148
                                                                        objectName: "joint_148"
                                                                        position: Qt.vector3d(-0.0343446, -0.0286642, 0.0016734)
                                                                        Node {
                                                                            id: joint_149
                                                                            objectName: "joint_149"
                                                                            position: Qt.vector3d(-0.0343444, -0.0286643, 0.00167339)
                                                                            Node {
                                                                                id: joint_812
                                                                                objectName: "joint_812"
                                                                                position: Qt.vector3d(0.0194392, 0.0313668, -0.0935562)
                                                                                Node {
                                                                                    id: joint_813
                                                                                    objectName: "joint_813"
                                                                                    position: Qt.vector3d(0.00467791, 0.0242465, -0.0514569)
                                                                                    Node {
                                                                                        id: joint_814
                                                                                        objectName: "joint_814"
                                                                                        position: Qt.vector3d(0.00467784, 0.0242464, -0.0514569)
                                                                                        Node {
                                                                                            id: joint_815
                                                                                            objectName: "joint_815"
                                                                                            position: Qt.vector3d(0.00467784, 0.0242461, -0.0514569)
                                                                                            Node {
                                                                                                id: joint_831
                                                                                                objectName: "joint_831"
                                                                                                position: Qt.vector3d(0.211702, -1.9624, 0.297026)
                                                                                            }
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_830
                                                                                            objectName: "joint_830"
                                                                                            position: Qt.vector3d(0.21638, -1.93816, 0.245569)
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_829
                                                                                        objectName: "joint_829"
                                                                                        position: Qt.vector3d(0.221058, -1.91391, 0.194112)
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_828
                                                                                    objectName: "joint_828"
                                                                                    position: Qt.vector3d(0.225736, -1.88966, 0.142656)
                                                                                }
                                                                            }
                                                                            Node {
                                                                                id: joint_816
                                                                                objectName: "joint_816"
                                                                                position: Qt.vector3d(0.0360923, 0.00827462, -0.0908944)
                                                                                Node {
                                                                                    id: joint_817
                                                                                    objectName: "joint_817"
                                                                                    position: Qt.vector3d(0.0254902, -0.00293405, -0.0509825)
                                                                                    Node {
                                                                                        id: joint_818
                                                                                        objectName: "joint_818"
                                                                                        position: Qt.vector3d(0.0254901, -0.00293364, -0.0509825)
                                                                                        Node {
                                                                                            id: joint_819
                                                                                            objectName: "joint_819"
                                                                                            position: Qt.vector3d(0.0254903, -0.00293446, -0.0509825)
                                                                                            Node {
                                                                                                id: joint_835
                                                                                                objectName: "joint_835"
                                                                                                position: Qt.vector3d(0.132612, -1.85777, 0.292941)
                                                                                            }
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_834
                                                                                            objectName: "joint_834"
                                                                                            position: Qt.vector3d(0.158102, -1.8607, 0.241959)
                                                                                        }
                                                                                    }
                                                                                    Node {
                                                                                        id: joint_833
                                                                                        objectName: "joint_833"
                                                                                        position: Qt.vector3d(0.183593, -1.86364, 0.190976)
                                                                                    }
                                                                                }
                                                                                Node {
                                                                                    id: joint_832
                                                                                    objectName: "joint_832"
                                                                                    position: Qt.vector3d(0.209083, -1.86657, 0.139994)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_074
                                                                objectName: "joint_074"
                                                                position: Qt.vector3d(-0.291158, -0.213214, 0.00539015)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_064
                                                        objectName: "joint_064"
                                                        position: Qt.vector3d(-0.0999994, -0.0732243, -0.00138997)
                                                    }
                                                    Node {
                                                        id: joint_065
                                                        objectName: "joint_065"
                                                        position: Qt.vector3d(-0.162499, -0.118989, -0.00225871)
                                                    }
                                                    Node {
                                                        id: joint_066
                                                        objectName: "joint_066"
                                                        position: Qt.vector3d(-0.224999, -0.164754, -0.00312744)
                                                    }
                                                    Node {
                                                        id: elbow_helper_r
                                                        objectName: "elbow_helper_r"
                                                        position: Qt.vector3d(-0.312498, -0.228825, -0.00361383)
                                                    }
                                                    Node {
                                                        id: joint_513
                                                        objectName: "joint_513"
                                                        position: Qt.vector3d(-0.204818, -0.0895473, -0.00778488)
                                                        Node {
                                                            id: joint_517
                                                            objectName: "joint_517"
                                                            position: Qt.vector3d(0.0481684, 0.0807582, 0.00946652)
                                                            Node {
                                                                id: joint_544
                                                                objectName: "joint_544"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_518
                                                            objectName: "joint_518"
                                                            position: Qt.vector3d(0.0416318, 0.0753299, 0.0116766)
                                                            Node {
                                                                id: joint_548
                                                                objectName: "joint_548"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_519
                                                            objectName: "joint_519"
                                                            position: Qt.vector3d(0.04817, 0.080759, -0.00776869)
                                                            Node {
                                                                id: joint_549
                                                                objectName: "joint_549"
                                                                position: Qt.vector3d(0, 0, 4.25747e-09)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_520
                                                            objectName: "joint_520"
                                                            position: Qt.vector3d(0.0416339, 0.0753316, -0.00998047)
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
                                                        id: joint_514
                                                        objectName: "joint_514"
                                                        position: Qt.vector3d(-0.17785, -0.136193, 0.044967)
                                                        Node {
                                                            id: joint_545
                                                            objectName: "joint_545"
                                                            position: Qt.vector3d(0, 0, 6.9184e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_515
                                                        objectName: "joint_515"
                                                        position: Qt.vector3d(-0.153412, -0.173188, -0.00590939)
                                                        Node {
                                                            id: joint_546
                                                            objectName: "joint_546"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_516
                                                        objectName: "joint_516"
                                                        position: Qt.vector3d(-0.17785, -0.136193, -0.0644701)
                                                        Node {
                                                            id: joint_547
                                                            objectName: "joint_547"
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_077
                                                objectName: "joint_077"
                                                position: Qt.vector3d(-0.146055, -0.0430156, -0.002027)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_076
                                        objectName: "joint_076"
                                        position: Qt.vector3d(-0.135276, 0.197265, 0.0397244)
                                    }
                                    Node {
                                        id: joint_091
                                        objectName: "joint_091"
                                        position: Qt.vector3d(0.0782, 0.0982364, 0.0414858)
                                        Node {
                                            id: joint_092
                                            objectName: "joint_092"
                                            position: Qt.vector3d(0.00619432, 0.0151351, 0.00431051)
                                        }
                                        Node {
                                            id: joint_093
                                            objectName: "joint_093"
                                            position: Qt.vector3d(0.0225986, 0.0173898, 0.0758734)
                                            Node {
                                                id: joint_094
                                                objectName: "joint_094"
                                                position: Qt.vector3d(-0.0118562, 0.0102231, 0.0725205)
                                            }
                                        }
                                        Node {
                                            id: joint_095
                                            objectName: "joint_095"
                                            position: Qt.vector3d(0.0255221, 0.0955595, 0.072738)
                                        }
                                        Node {
                                            id: joint_096
                                            objectName: "joint_096"
                                            position: Qt.vector3d(0.0935874, 0.0216882, 0.0594679)
                                        }
                                    }
                                    Node {
                                        id: joint_097
                                        objectName: "joint_097"
                                        position: Qt.vector3d(-0.0781999, 0.0982364, 0.0414858)
                                        Node {
                                            id: joint_098
                                            objectName: "joint_098"
                                            position: Qt.vector3d(-0.00619511, 0.0151345, 0.00431029)
                                        }
                                        Node {
                                            id: joint_099
                                            objectName: "joint_099"
                                            position: Qt.vector3d(-0.0225907, 0.0173889, 0.0758725)
                                            Node {
                                                id: joint_100
                                                objectName: "joint_100"
                                                position: Qt.vector3d(0.0118483, 0.0102241, 0.0725214)
                                            }
                                        }
                                        Node {
                                            id: joint_101
                                            objectName: "joint_101"
                                            position: Qt.vector3d(-0.0255214, 0.0955605, 0.072738)
                                        }
                                        Node {
                                            id: joint_102
                                            objectName: "joint_102"
                                            position: Qt.vector3d(-0.093594, 0.0216889, 0.0594693)
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_764
                                objectName: "joint_764"
                                position: Qt.vector3d(-0.0941725, 0.154136, -0.0864823)
                                Node {
                                    id: joint_765
                                    objectName: "joint_765"
                                    position: Qt.vector3d(-0.0154674, -0.0938272, -0.0764337)
                                    Node {
                                        id: joint_766
                                        objectName: "joint_766"
                                        position: Qt.vector3d(-0.0289571, -0.0938274, -0.0574583)
                                        Node {
                                            id: joint_767
                                            objectName: "joint_767"
                                            position: Qt.vector3d(-0.0394529, -0.093827, -0.04187)
                                            Node {
                                                id: joint_768
                                                objectName: "joint_768"
                                                position: Qt.vector3d(-0.0471964, -0.0938271, -0.0294667)
                                                Node {
                                                    id: joint_769
                                                    objectName: "joint_769"
                                                    position: Qt.vector3d(-0.052429, -0.0938271, -0.0200459)
                                                    Node {
                                                        id: joint_770
                                                        objectName: "joint_770"
                                                        position: Qt.vector3d(-0.0553923, -0.093827, -0.0134057)
                                                        Node {
                                                            id: joint_771
                                                            objectName: "joint_771"
                                                            position: Qt.vector3d(-0.0563278, -0.0938271, -0.00934349)
                                                            Node {
                                                                id: joint_772
                                                                objectName: "joint_772"
                                                                position: Qt.vector3d(-0.055477, -0.093827, -0.00765726)
                                                                Node {
                                                                    id: joint_773
                                                                    objectName: "joint_773"
                                                                    position: Qt.vector3d(-0.0530813, -0.0938271, -0.00814465)
                                                                    Node {
                                                                        id: joint_774
                                                                        objectName: "joint_774"
                                                                        position: Qt.vector3d(-0.0493824, -0.0938271, -0.0106034)
                                                                        Node {
                                                                            id: joint_775
                                                                            objectName: "joint_775"
                                                                            position: Qt.vector3d(-0.0446217, -0.0938271, -0.0148312)
                                                                            Node {
                                                                                id: joint_776
                                                                                objectName: "joint_776"
                                                                                position: Qt.vector3d(-0.0390408, -0.093827, -0.020626)
                                                                                Node {
                                                                                    id: joint_777
                                                                                    objectName: "joint_777"
                                                                                    position: Qt.vector3d(-0.0328811, -0.0938272, -0.0277854)
                                                                                    Node {
                                                                                        id: joint_778
                                                                                        objectName: "joint_778"
                                                                                        position: Qt.vector3d(-0.0263843, -0.0938271, -0.036107)
                                                                                        Node {
                                                                                            id: joint_779
                                                                                            objectName: "joint_779"
                                                                                            position: Qt.vector3d(-0.0197915, -0.0938272, -0.0453888)
                                                                                            Node {
                                                                                                id: joint_780
                                                                                                objectName: "joint_780"
                                                                                                position: Qt.vector3d(-0.0133449, -0.0938271, -0.0554284)
                                                                                                Node {
                                                                                                    id: joint_781
                                                                                                    objectName: "joint_781"
                                                                                                    position: Qt.vector3d(-0.00728539, -0.0938271, -0.0660237)
                                                                                                    Node {
                                                                                                        id: joint_782
                                                                                                        objectName: "joint_782"
                                                                                                        position: Qt.vector3d(-0.00185476, -0.0938271, -0.0769724)
                                                                                                        Node {
                                                                                                            id: joint_783
                                                                                                            objectName: "joint_783"
                                                                                                            position: Qt.vector3d(0.00270557, -0.093827, -0.0880718)
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_784
                                objectName: "joint_784"
                                position: Qt.vector3d(0.0941725, 0.154136, -0.0864823)
                                Node {
                                    id: joint_785
                                    objectName: "joint_785"
                                    position: Qt.vector3d(0.0154674, -0.0938272, -0.0764337)
                                    Node {
                                        id: joint_786
                                        objectName: "joint_786"
                                        position: Qt.vector3d(0.0289571, -0.0938274, -0.0574583)
                                        Node {
                                            id: joint_787
                                            objectName: "joint_787"
                                            position: Qt.vector3d(0.0394529, -0.093827, -0.04187)
                                            Node {
                                                id: joint_788
                                                objectName: "joint_788"
                                                position: Qt.vector3d(0.0471964, -0.0938271, -0.0294667)
                                                Node {
                                                    id: joint_789
                                                    objectName: "joint_789"
                                                    position: Qt.vector3d(0.052429, -0.0938271, -0.0200459)
                                                    Node {
                                                        id: joint_790
                                                        objectName: "joint_790"
                                                        position: Qt.vector3d(0.0553923, -0.093827, -0.0134057)
                                                        Node {
                                                            id: joint_791
                                                            objectName: "joint_791"
                                                            position: Qt.vector3d(0.0563278, -0.0938271, -0.00934349)
                                                            Node {
                                                                id: joint_792
                                                                objectName: "joint_792"
                                                                position: Qt.vector3d(0.055477, -0.093827, -0.00765726)
                                                                Node {
                                                                    id: joint_793
                                                                    objectName: "joint_793"
                                                                    position: Qt.vector3d(0.0530813, -0.0938271, -0.00814465)
                                                                    Node {
                                                                        id: joint_794
                                                                        objectName: "joint_794"
                                                                        position: Qt.vector3d(0.0493824, -0.0938271, -0.0106034)
                                                                        Node {
                                                                            id: joint_795
                                                                            objectName: "joint_795"
                                                                            position: Qt.vector3d(0.0446217, -0.0938271, -0.0148312)
                                                                            Node {
                                                                                id: joint_796
                                                                                objectName: "joint_796"
                                                                                position: Qt.vector3d(0.0390408, -0.093827, -0.020626)
                                                                                Node {
                                                                                    id: joint_797
                                                                                    objectName: "joint_797"
                                                                                    position: Qt.vector3d(0.0328811, -0.0938272, -0.0277854)
                                                                                    Node {
                                                                                        id: joint_798
                                                                                        objectName: "joint_798"
                                                                                        position: Qt.vector3d(0.0263843, -0.0938271, -0.036107)
                                                                                        Node {
                                                                                            id: joint_799
                                                                                            objectName: "joint_799"
                                                                                            position: Qt.vector3d(0.0197915, -0.0938272, -0.0453888)
                                                                                            Node {
                                                                                                id: joint_800
                                                                                                objectName: "joint_800"
                                                                                                position: Qt.vector3d(0.0133449, -0.0938271, -0.0554284)
                                                                                                Node {
                                                                                                    id: joint_801
                                                                                                    objectName: "joint_801"
                                                                                                    position: Qt.vector3d(0.00728539, -0.0938271, -0.0660237)
                                                                                                    Node {
                                                                                                        id: joint_802
                                                                                                        objectName: "joint_802"
                                                                                                        position: Qt.vector3d(0.00185476, -0.0938271, -0.0769724)
                                                                                                        Node {
                                                                                                            id: joint_803
                                                                                                            objectName: "joint_803"
                                                                                                            position: Qt.vector3d(-0.00270557, -0.093827, -0.0880718)
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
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
                position: Qt.vector3d(0.210501, 0, 0.000750027)
                Node {
                    id: joint_005
                    objectName: "joint_005"
                    position: Qt.vector3d(-5.10897e-08, 0.313404, -6.6523e-11)
                    Node {
                        id: joint_006
                        objectName: "joint_006"
                        position: Qt.vector3d(-0.0109164, -0.298768, 0.177717)
                    }
                }
            }
            Node {
                id: joint_007
                objectName: "joint_007"
                position: Qt.vector3d(-0.210501, 0, 0.000750027)
                Node {
                    id: joint_008
                    objectName: "joint_008"
                    position: Qt.vector3d(5.10897e-08, 0.313404, -6.6523e-11)
                    Node {
                        id: joint_009
                        objectName: "joint_009"
                        position: Qt.vector3d(0.0109164, -0.298768, 0.177717)
                    }
                }
            }
        }
        Model {
            id: part_0
            objectName: "part_0"
            source: "meshes/part_0_mesh.mesh"
            skin: skin1079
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
            skin: skin1079
            materials: [
                part_1_material
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin1079
            materials: [
                part_2_material
            ]
        }
        Model {
            id: part_3
            objectName: "part_3"
            source: "meshes/part_3_mesh.mesh"
            skin: skin1079
            materials: [
                part_3_material
            ]
            morphTargets: [
                blink_morphtarget878,
                happy_eyes_morphtarget879,
                focus_eyes_morphtarget880,
                talk_open_morphtarget881,
                laugh_morphtarget882,
                smile_morphtarget883,
                talk_wide_morphtarget884,
                talk_round_morphtarget885
            ]
        }
        Model {
            id: cutout_4
            objectName: "cutout_4"
            source: "meshes/cutout_4_mesh.mesh"
            skin: skin1079
            materials: [
                cutout_4_material
            ]
            morphTargets: [
                blink_morphtarget890,
                happy_eyes_morphtarget891,
                focus_eyes_morphtarget892,
                talk_open_morphtarget893,
                laugh_morphtarget894,
                smile_morphtarget895,
                talk_wide_morphtarget896,
                talk_round_morphtarget897
            ]
        }
        Model {
            id: part_5
            objectName: "part_5"
            source: "meshes/part_5_mesh.mesh"
            skin: skin1079
            materials: [
                part_5_material
            ]
            morphTargets: [
                blink_morphtarget902,
                happy_eyes_morphtarget903,
                focus_eyes_morphtarget904,
                talk_open_morphtarget905,
                laugh_morphtarget906,
                smile_morphtarget907,
                talk_wide_morphtarget908,
                talk_round_morphtarget909
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin1079
            materials: [
                part_6_material
            ]
            morphTargets: [
                blink_morphtarget914,
                happy_eyes_morphtarget915,
                focus_eyes_morphtarget916,
                talk_open_morphtarget917,
                laugh_morphtarget918,
                smile_morphtarget919,
                talk_wide_morphtarget920,
                talk_round_morphtarget921
            ]
        }
        Model {
            id: cutout_7
            objectName: "cutout_7"
            source: "meshes/cutout_7_mesh.mesh"
            skin: skin1079
            materials: [
                cutout_7_material
            ]
        }
        Model {
            id: part_8
            objectName: "part_8"
            source: "meshes/part_8_mesh.mesh"
            skin: skin1079
            materials: [
                part_8_material
            ]
            morphTargets: [
                blink_morphtarget930,
                happy_eyes_morphtarget931,
                focus_eyes_morphtarget932,
                talk_open_morphtarget933,
                laugh_morphtarget934,
                smile_morphtarget935,
                talk_wide_morphtarget936,
                talk_round_morphtarget937
            ]
        }
        Model {
            id: blend_9
            objectName: "blend_9"
            source: "meshes/blend_9_mesh.mesh"
            skin: skin1079
            materials: [
                blend_9_material
            ]
        }
        Model {
            id: blend_10
            objectName: "blend_10"
            source: "meshes/blend_10_mesh.mesh"
            skin: skin1079
            materials: [
                blend_10_material
            ]
        }
        Model {
            id: blend_11
            objectName: "blend_11"
            source: "meshes/blend_11_mesh.mesh"
            skin: skin1079
            materials: [
                blend_11_material
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin1079
            materials: [
                part_12_material
            ]
        }
        Model {
            id: part_13
            objectName: "part_13"
            source: "meshes/part_13_mesh.mesh"
            skin: skin1079
            materials: [
                part_13_material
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
            id: cutout_14
            objectName: "cutout_14"
            source: "meshes/cutout_14_mesh.mesh"
            skin: skin1079
            materials: [
                cutout_14_material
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
            id: cutout_15
            objectName: "cutout_15"
            source: "meshes/cutout_15_mesh.mesh"
            skin: skin1079
            materials: [
                cutout_15_material
            ]
            morphTargets: [
                blink_morphtarget982,
                happy_eyes_morphtarget983,
                focus_eyes_morphtarget984,
                talk_open_morphtarget985,
                laugh_morphtarget986,
                smile_morphtarget987,
                talk_wide_morphtarget988,
                talk_round_morphtarget989
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin1079
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin1079
            materials: [
                part_17_material
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin1079
            materials: [
                part_18_material
            ]
        }
        Model {
            id: part_20
            objectName: "part_20"
            source: "meshes/part_20_mesh.mesh"
            skin: skin1079
            materials: [
                part_20_material
            ]
        }
        Model {
            id: part_21
            objectName: "part_21"
            source: "meshes/part_21_mesh.mesh"
            skin: skin1079
            materials: [
                part_21_material
            ]
        }
        Model {
            id: part_22
            objectName: "part_22"
            source: "meshes/part_22_mesh.mesh"
            skin: skin1079
            materials: [
                part_22_material
            ]
        }
        Model {
            id: part_23
            objectName: "part_23"
            source: "meshes/part_23_mesh.mesh"
            skin: skin1079
            materials: [
                part_23_material
            ]
        }
        Model {
            id: part_24
            objectName: "part_24"
            source: "meshes/part_24_mesh.mesh"
            skin: skin1079
            materials: [
                part_24_material
            ]
        }
        Model {
            id: part_26
            objectName: "part_26"
            source: "meshes/part_26_mesh.mesh"
            skin: skin1079
            materials: [
                part_26_material
            ]
        }
        Model {
            id: part_27
            objectName: "part_27"
            source: "meshes/part_27_mesh.mesh"
            skin: skin1079
            materials: [
                part_27_material
            ]
        }
        Model {
            id: part_28
            objectName: "part_28"
            source: "meshes/part_28_mesh.mesh"
            skin: skin1079
            materials: [
                part_28_material
            ]
        }
        Model {
            id: part_29
            objectName: "part_29"
            source: "meshes/part_29_mesh.mesh"
            skin: skin1079
            materials: [
                part_29_material
            ]
        }
        Model {
            id: part_30
            objectName: "part_30"
            source: "meshes/part_30_mesh.mesh"
            skin: skin1079
            materials: [
                part_30_material
            ]
        }
        Model {
            id: part_31
            objectName: "part_31"
            source: "meshes/part_31_mesh.mesh"
            skin: skin1079
            materials: [
                part_31_material
            ]
        }
        Model {
            id: part_32
            objectName: "part_32"
            source: "meshes/part_32_mesh.mesh"
            skin: skin1079
            materials: [
                part_32_material
            ]
        }
        Model {
            id: part_34
            objectName: "part_34"
            source: "meshes/part_34_mesh.mesh"
            skin: skin1079
            materials: [
                part_34_material
            ]
        }
        Model {
            id: part_35
            objectName: "part_35"
            source: "meshes/part_35_mesh.mesh"
            skin: skin1079
            materials: [
                part_35_material
            ]
        }
        Model {
            id: part_36
            objectName: "part_36"
            source: "meshes/part_36_mesh.mesh"
            skin: skin1079
            materials: [
                part_36_material
            ]
        }
        Model {
            id: part_37
            objectName: "part_37"
            source: "meshes/part_37_mesh.mesh"
            skin: skin1079
            materials: [
                part_37_material
            ]
        }
        Model {
            id: part_38
            objectName: "part_38"
            source: "meshes/part_38_mesh.mesh"
            skin: skin1079
            materials: [
                part_38_material
            ]
        }
        Model {
            id: part_44
            objectName: "part_44"
            source: "meshes/part_44_mesh.mesh"
            skin: skin1079
            materials: [
                part_44_material
            ]
        }
        Model {
            id: blend_45
            objectName: "blend_45"
            source: "meshes/blend_45_mesh.mesh"
            skin: skin1079
            materials: [
                blend_45_material
            ]
            morphTargets: [
                blink_morphtarget1080,
                happy_eyes_morphtarget1081,
                focus_eyes_morphtarget1082,
                talk_open_morphtarget1083,
                laugh_morphtarget1084,
                smile_morphtarget1085,
                talk_wide_morphtarget1086,
                talk_round_morphtarget1087
            ]
        }
    }

    // Animations:
}
