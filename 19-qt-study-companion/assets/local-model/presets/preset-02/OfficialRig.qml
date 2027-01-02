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
    Texture { id: detail1Texture; source: "layers/detail_01.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: detail2Texture; source: "layers/detail_02.png"; generateMipmaps: true; mipFilter: Texture.Linear; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

    readonly property var rigHairChains: [[joint_519, joint_525], [joint_562, joint_568], [joint_583, joint_585]]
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
    property real avatarCenter: 1.489258
    property real avatarHeight: 3.337786
    property real avatarWidth: 3.806775

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData825: "maps/textureData825.png"
    property url textureData831: "maps/textureData831.png"
    property url textureData929: "maps/textureData929.png"
    property url textureData983: "maps/textureData983.png"
    property url textureData989: "maps/textureData989.png"
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData831
    }
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData825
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
        source: node.textureData929
    }
    Texture {
        id: _4_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData983
    }
    Texture {
        id: _5_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData989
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
        grade: Qt.vector3d(0.985, 0.950, 0.943)
        shadowFloor: 0.780
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.021
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.998, 0.960, 0.972)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_2_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.985, 0.950, 0.943)
        shadowFloor: 0.780
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.021
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.998, 0.960, 0.972)
        roughnessValue: 0.560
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
        id: talk_open_morphtarget844
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget845
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget846
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget847
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget848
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
        id: blink_morphtarget853
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget854
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget855
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget856
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget857
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget858
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget859
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget860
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
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget869
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget870
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget871
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget872
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget873
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget874
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget875
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget876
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
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget893
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget894
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget895
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget896
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget897
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget898
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget899
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget900
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_12_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget905
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget906
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget907
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget908
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget909
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget910
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget911
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget912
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
        id: blink_morphtarget917
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget918
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget919
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget920
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget921
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget922
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget923
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget924
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_14_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _3_texture
        rampTexture: clothRamp
        detailTexture: detail2Texture
        detailStrength: 1.000
        sphereTexture: sphere0Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.095, 1.095, 1.120)
        shadowFloor: 0.778
        specularAmount: 0.099
        rimAmount: 0.067
        colorContrast: 1.082
        colorSaturation: 1.110
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 38.000
        specularColor: Qt.vector3d(0.996, 0.940, 0.959)
        roughnessValue: 0.420
    }
    OfficialRampMaterial {
        id: part_0_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.985, 0.950, 0.943)
        shadowFloor: 0.780
        specularAmount: 0.019
        rimAmount: 0.023
        colorContrast: 1.021
        colorSaturation: 1.030
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 22.000
        specularColor: Qt.vector3d(0.998, 0.960, 0.972)
        roughnessValue: 0.560
    }
    OfficialRampMaterial {
        id: part_16_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_17_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_18_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_19_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_20_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_21_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_22_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_23_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_24_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_25_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_26_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_27_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_28_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _4_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget813
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_29_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _5_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: happy_eyes_morphtarget814
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget815
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: part_30_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_31_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.716
        specularAmount: 0.059
        rimAmount: 0.043
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 30.000
        specularColor: Qt.vector3d(0.999, 0.977, 0.984)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: part_32_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.686
        specularAmount: 0.140
        rimAmount: 0.060
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 46.000
        specularColor: Qt.vector3d(0.996, 0.933, 0.954)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_33_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.686
        specularAmount: 0.140
        rimAmount: 0.060
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 46.000
        specularColor: Qt.vector3d(0.996, 0.933, 0.954)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_34_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        detailTexture: detail0Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.686
        specularAmount: 0.140
        rimAmount: 0.060
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 46.000
        specularColor: Qt.vector3d(0.996, 0.933, 0.954)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_35_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.686
        specularAmount: 0.140
        rimAmount: 0.060
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 46.000
        specularColor: Qt.vector3d(0.996, 0.933, 0.954)
        roughnessValue: 0.460
    }
    OfficialRampMaterial {
        id: part_36_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        detailTexture: detail1Texture
        detailStrength: 1.000
        sphereTexture: sphere1Texture
        sphereMode: 2.0
        sphereStrength: 1.800
        grade: Qt.vector3d(1.058, 1.045, 1.042)
        shadowFloor: 0.686
        specularAmount: 0.140
        rimAmount: 0.060
        colorContrast: 1.070
        colorSaturation: 1.090
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 3.150
        rimColor: Qt.vector3d(0.980, 0.665, 0.770)
        specularPower: 46.000
        specularColor: Qt.vector3d(0.996, 0.933, 0.954)
        roughnessValue: 0.460
    }
    PrincipledMaterial {
        id: blend_45_material
        objectName: "blend_45"
        baseColor: "#80ffffff"
        roughness: 0.7300000190734863
        alphaMode: PrincipledMaterial.Blend
    }
    Skin {
        id: skin1022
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
            waist,
            joint_013,
            lower_spine,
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
            clavicle_l,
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
            thigh_fk_l,
            knee_fk_l,
            ankle_fk_l,
            joint_048,
            thigh_l,
            joint_050,
            knee_l,
            joint_052,
            knee_helper_l,
            ankle_l,
            ankle_helper_l,
            joint_056,
            joint_057,
            clavicle_r,
            joint_059,
            shoulder_helper_r,
            upper_arm_r,
            joint_062,
            joint_063,
            joint_064,
            joint_065,
            forearm_r,
            joint_067,
            joint_068,
            joint_069,
            joint_070,
            elbow_helper_r,
            wrist_r,
            joint_073,
            joint_074,
            thigh_fk_r,
            knee_fk_r,
            ankle_fk_r,
            joint_078,
            thigh_r,
            joint_080,
            knee_r,
            joint_082,
            knee_helper_r,
            ankle_r,
            ankle_helper_r,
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
            joint_804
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
            Qt.matrix4x4(1, 0, 0, -0.372047, 0, 1, 0, -2.27874, 0, 0, 1, 0.0934292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.284092, 0, 1, 0, -2.34489, 0, 0, 1, 0.0914801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.346917, 0, 1, 0, -2.29764, 0, 0, 1, 0.0928723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.409743, 0, 1, 0, -2.2504, 0, 0, 1, 0.0942645, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -0.158366, 0, 1, 0, -1.36949, 0, 0, 1, 0.0245644, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, 0.372047, 0, 1, 0, -2.27874, 0, 0, 1, 0.0914761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.284092, 0, 1, 0, -2.34489, 0, 0, 1, 0.0904384, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.346917, 0, 1, 0, -2.29764, 0, 0, 1, 0.0911796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.409743, 0, 1, 0, -2.2504, 0, 0, 1, 0.0919208, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, 0.158366, 0, 1, 0, -1.36949, 0, 0, 1, 0.0245644, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -0.136745, 0, 1, 0, -2.36124, 0, 0, 1, -0.102947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136745, 0, 1, 0, -2.36124, 0, 0, 1, -0.102947, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158366, 0, 1, 0, -1.36949, 0, 0, 1, 0.0245644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211694, 0, 1, 0, -0.684668, 0, 0, 1, 0.0688013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158366, 0, 1, 0, -1.36949, 0, 0, 1, 0.0245644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211694, 0, 1, 0, -0.684668, 0, 0, 1, 0.0688013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183571, 0, 1, 0, -2.42048, 0, 0, 1, 0.0892526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183571, 0, 1, 0, -2.42048, 0, 0, 1, 0.0892526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.810626, 0, 1, 0, -1.93726, 0, 0, 1, 0.0639708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.843384, 0, 1, 0, -1.89588, 0, 0, 1, 0.0303553, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.868472, 0, 1, 0, -1.86756, 0, 0, 1, 0.00424631, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.908319, 0, 1, 0, -1.89088, 0, 0, 1, 0.0533332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.948528, 0, 1, 0, -1.85644, 0, 0, 1, 0.0559285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.977037, 0, 1, 0, -1.83785, 0, 0, 1, 0.0578241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.911535, 0, 1, 0, -1.89238, 0, 0, 1, 0.0803604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.95175, 0, 1, 0, -1.85773, 0, 0, 1, 0.0816923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.986896, 0, 1, 0, -1.83554, 0, 0, 1, 0.0826785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.903022, 0, 1, 0, -1.89078, 0, 0, 1, 0.106325, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.941671, 0, 1, 0, -1.85743, 0, 0, 1, 0.107267, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.974149, 0, 1, 0, -1.83807, 0, 0, 1, 0.10783, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.885482, 0, 1, 0, -1.88777, 0, 0, 1, 0.128106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.919741, 0, 1, 0, -1.85722, 0, 0, 1, 0.128939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.939213, 0, 1, 0, -1.84365, 0, 0, 1, 0.129323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.810627, 0, 1, 0, -1.93726, 0, 0, 1, 0.06397, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.843384, 0, 1, 0, -1.89588, 0, 0, 1, 0.0303544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.868472, 0, 1, 0, -1.86756, 0, 0, 1, 0.00424535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.908319, 0, 1, 0, -1.89088, 0, 0, 1, 0.0533321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.948529, 0, 1, 0, -1.85644, 0, 0, 1, 0.0559274, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.977037, 0, 1, 0, -1.83785, 0, 0, 1, 0.0578228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.911535, 0, 1, 0, -1.89237, 0, 0, 1, 0.0803593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.95175, 0, 1, 0, -1.85773, 0, 0, 1, 0.0816912, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.986896, 0, 1, 0, -1.83554, 0, 0, 1, 0.0826772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.903022, 0, 1, 0, -1.89078, 0, 0, 1, 0.106324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.941671, 0, 1, 0, -1.85743, 0, 0, 1, 0.107265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.97415, 0, 1, 0, -1.83807, 0, 0, 1, 0.107829, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.885482, 0, 1, 0, -1.88777, 0, 0, 1, 0.128105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.919741, 0, 1, 0, -1.85722, 0, 0, 1, 0.128938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.939213, 0, 1, 0, -1.84365, 0, 0, 1, 0.129322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158366, 0, 1, 0, -1.36949, 0, 0, 1, 0.0245644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211694, 0, 1, 0, -0.767525, 0, 0, 1, 0.0688019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158366, 0, 1, 0, -1.36949, 0, 0, 1, 0.0245644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211694, 0, 1, 0, -0.767525, 0, 0, 1, 0.0688012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151823, 0, 1, 0, -1.68377, 0, 0, 1, 0.179777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151826, 0, 1, 0, -1.68377, 0, 0, 1, 0.179777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.158366, 0, 1, 0, -1.36949, 0, 0, 1, 0.0245644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.211694, 0, 1, 0, -0.767525, 0, 0, 1, 0.0688019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158366, 0, 1, 0, -1.36949, 0, 0, 1, 0.0245644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.211694, 0, 1, 0, -0.767525, 0, 0, 1, 0.0688012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.151823, 0, 1, 0, -1.68377, 0, 0, 1, 0.179777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151826, 0, 1, 0, -1.68377, 0, 0, 1, 0.179777, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.63424, 0, 0, 1, 0.0171851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.63424, 0, 0, 1, 0.0171851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00220023, 0, 1, 0, -2.91291, 0, 0, 1, -0.0425797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0237028, 0, 1, 0, -2.87839, 0, 0, 1, -0.0834475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0183494, 0, 1, 0, -2.89286, 0, 0, 1, -0.0778401, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0193995, 0, 1, 0, -2.833, 0, 0, 1, -0.122101, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126591, 0, 1, 0, -2.86366, 0, 0, 1, -0.0082198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.755227, 0, 1, 0, -1.98702, 0, 0, 1, 0.0884999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.769631, 0, 1, 0, -1.97238, 0, 0, 1, 0.0884999, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0391366, 0, 1, 0, -2.43731, 0, 0, 1, -0.0334909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0391369, 0, 1, 0, -2.43731, 0, 0, 1, -0.0334908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0702543, 0, 1, 0, -2.36378, 0, 0, 1, -0.14088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0849566, 0, 1, 0, -2.28489, 0, 0, 1, -0.223978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0702543, 0, 1, 0, -2.36378, 0, 0, 1, -0.14088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0849565, 0, 1, 0, -2.28489, 0, 0, 1, -0.223978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0391366, 0, 1, 0, -2.43731, 0, 0, 1, -0.0334909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0391369, 0, 1, 0, -2.43731, 0, 0, 1, -0.0334908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0702543, 0, 1, 0, -2.36378, 0, 0, 1, -0.14088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0849566, 0, 1, 0, -2.28489, 0, 0, 1, -0.223978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0702543, 0, 1, 0, -2.36378, 0, 0, 1, -0.14088, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0849565, 0, 1, 0, -2.28489, 0, 0, 1, -0.223978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -2.83758, 0, 0, 1, 0.265097, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205983, 0, 1, 0, -0.314891, 0, 0, 1, 0.122179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212024, 0, 1, 0, -0.315313, 0, 0, 1, 0.12342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205983, 0, 1, 0, -0.314891, 0, 0, 1, 0.122179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212024, 0, 1, 0, -0.315313, 0, 0, 1, 0.12342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310413, 0, 1, 0, -2.37274, 0, 0, 1, 0.1086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.315491, 0, 1, 0, -2.36936, 0, 0, 1, 0.0912256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.381723, 0, 1, 0, -2.3041, 0, 0, 1, 0.0396676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102515, 0, 1, 0, -2.65661, 0, 0, 1, 0.0567259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -2.49282, 0, 0, 1, 0.140761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205983, 0, 1, 0, -0.314891, 0, 0, 1, 0.122179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.212024, 0, 1, 0, -0.315313, 0, 0, 1, 0.12342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.205983, 0, 1, 0, -0.314891, 0, 0, 1, 0.122179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.212024, 0, 1, 0, -0.315313, 0, 0, 1, 0.12342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310413, 0, 1, 0, -2.37274, 0, 0, 1, 0.1086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.315491, 0, 1, 0, -2.36936, 0, 0, 1, 0.0912256, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.381723, 0, 1, 0, -2.3041, 0, 0, 1, 0.0396676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102515, 0, 1, 0, -2.65661, 0, 0, 1, 0.0567259, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.07143e-07, 0, 1, 0, -2.49282, 0, 0, 1, 0.140761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0517106, 0, 1, 0, -2.84965, 0, 0, 1, 0.262892, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139056, 0, 1, 0, -2.74898, 0, 0, 1, 0.261069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0517113, 0, 1, 0, -2.84965, 0, 0, 1, 0.262892, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139057, 0, 1, 0, -2.74898, 0, 0, 1, 0.26107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.25e-07, 0, 1, 0, -2.84455, 0, 0, 1, 0.267537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.85714e-07, 0, 1, 0, -2.68125, 0, 0, 1, 0.316894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0517106, 0, 1, 0, -2.84965, 0, 0, 1, 0.262892, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.139056, 0, 1, 0, -2.74898, 0, 0, 1, 0.261069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0517113, 0, 1, 0, -2.84965, 0, 0, 1, 0.262892, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139057, 0, 1, 0, -2.74898, 0, 0, 1, 0.26107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.25e-07, 0, 1, 0, -2.84455, 0, 0, 1, 0.267537, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.85714e-07, 0, 1, 0, -2.68124, 0, 0, 1, 0.316894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0120168, 0, 1, 0, -2.82941, 0, 0, 1, 0.293851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0454526, 0, 1, 0, -2.71628, 0, 0, 1, 0.343214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0913035, 0, 1, 0, -2.53782, 0, 0, 1, 0.380757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0120169, 0, 1, 0, -2.82941, 0, 0, 1, 0.29385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0454528, 0, 1, 0, -2.71628, 0, 0, 1, 0.343214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0913038, 0, 1, 0, -2.53782, 0, 0, 1, 0.380757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0120168, 0, 1, 0, -2.82941, 0, 0, 1, 0.293851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0454526, 0, 1, 0, -2.71628, 0, 0, 1, 0.343214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0913035, 0, 1, 0, -2.53782, 0, 0, 1, 0.380757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0120169, 0, 1, 0, -2.82941, 0, 0, 1, 0.29385, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0454528, 0, 1, 0, -2.71628, 0, 0, 1, 0.343214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0913038, 0, 1, 0, -2.53782, 0, 0, 1, 0.380757, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.21429e-07, 0, 1, 0, -2.7863, 0, 0, 1, 0.370405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-07, 0, 1, 0, -2.85069, 0, 0, 1, 0.298722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.14286e-08, 0, 1, 0, -2.8385, 0, 0, 1, 0.305582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -5e-07, 0, 1, 0, -2.81018, 0, 0, 1, 0.328834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -5.35714e-07, 0, 1, 0, -2.6521, 0, 0, 1, 0.372227, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.21429e-07, 0, 1, 0, -2.7863, 0, 0, 1, 0.370405, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.57143e-07, 0, 1, 0, -2.85069, 0, 0, 1, 0.298722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -7.14286e-08, 0, 1, 0, -2.8385, 0, 0, 1, 0.305582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -5e-07, 0, 1, 0, -2.81018, 0, 0, 1, 0.328834, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -5.35714e-07, 0, 1, 0, -2.6521, 0, 0, 1, 0.372227, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.78645, 0, 0, 1, -0.132249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0736113, 0, 1, 0, -1.79118, 0, 0, 1, -0.12349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140017, 0, 1, 0, -1.80422, 0, 0, 1, -0.0979014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192717, 0, 1, 0, -1.82252, 0, 0, 1, -0.0575429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226552, 0, 1, 0, -1.84206, 0, 0, 1, -0.00581555, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.238211, 0, 1, 0, -1.85915, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.226552, 0, 1, 0, -1.86869, 0, 0, 1, 0.101333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.192717, 0, 1, 0, -1.87317, 0, 0, 1, 0.146265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.140017, 0, 1, 0, -1.87394, 0, 0, 1, 0.182616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0736113, 0, 1, 0, -1.87313, 0, 0, 1, 0.206278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.87262, 0, 0, 1, 0.21449, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0736113, 0, 1, 0, -1.87313, 0, 0, 1, 0.206278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140017, 0, 1, 0, -1.87394, 0, 0, 1, 0.182616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192717, 0, 1, 0, -1.87317, 0, 0, 1, 0.146265, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226552, 0, 1, 0, -1.86869, 0, 0, 1, 0.101333, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238211, 0, 1, 0, -1.85915, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.226552, 0, 1, 0, -1.84206, 0, 0, 1, -0.00581561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.192717, 0, 1, 0, -1.82252, 0, 0, 1, -0.0575429, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.140017, 0, 1, 0, -1.80422, 0, 0, 1, -0.0979014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0736113, 0, 1, 0, -1.79118, 0, 0, 1, -0.12349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.75727, 0, 0, 1, -0.137084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0802921, 0, 1, 0, -1.76166, 0, 0, 1, -0.128044, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152725, 0, 1, 0, -1.77378, 0, 0, 1, -0.101666, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210208, 0, 1, 0, -1.79087, 0, 0, 1, -0.0601543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.247114, 0, 1, 0, -1.80929, 0, 0, 1, -0.0071065, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.259831, 0, 1, 0, -1.82565, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.247114, 0, 1, 0, -1.83591, 0, 0, 1, 0.105958, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.210208, 0, 1, 0, -1.84152, 0, 0, 1, 0.154907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152725, 0, 1, 0, -1.8435, 0, 0, 1, 0.194341, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0802921, 0, 1, 0, -1.84361, 0, 0, 1, 0.219932, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.84345, 0, 0, 1, 0.2288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0802921, 0, 1, 0, -1.84361, 0, 0, 1, 0.219932, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152725, 0, 1, 0, -1.8435, 0, 0, 1, 0.19434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210207, 0, 1, 0, -1.84152, 0, 0, 1, 0.154907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247114, 0, 1, 0, -1.83591, 0, 0, 1, 0.105958, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.259831, 0, 1, 0, -1.82565, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247114, 0, 1, 0, -1.80929, 0, 0, 1, -0.00710657, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.210207, 0, 1, 0, -1.79087, 0, 0, 1, -0.0601543, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152725, 0, 1, 0, -1.77378, 0, 0, 1, -0.101666, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0802921, 0, 1, 0, -1.76166, 0, 0, 1, -0.128044, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.7281, 0, 0, 1, -0.14248, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0851244, 0, 1, 0, -1.73211, 0, 0, 1, -0.13313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161916, 0, 1, 0, -1.74325, 0, 0, 1, -0.105877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222859, 0, 1, 0, -1.75907, 0, 0, 1, -0.0630839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261986, 0, 1, 0, -1.77639, 0, 0, 1, -0.00856054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.275468, 0, 1, 0, -1.79215, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261986, 0, 1, 0, -1.80302, 0, 0, 1, 0.109199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.222859, 0, 1, 0, -1.80972, 0, 0, 1, 0.160907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161916, 0, 1, 0, -1.81296, 0, 0, 1, 0.20242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0851244, 0, 1, 0, -1.81407, 0, 0, 1, 0.229295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.81427, 0, 0, 1, 0.238596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0851245, 0, 1, 0, -1.81407, 0, 0, 1, 0.229295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161916, 0, 1, 0, -1.81296, 0, 0, 1, 0.20242, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222859, 0, 1, 0, -1.80972, 0, 0, 1, 0.160907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261986, 0, 1, 0, -1.80302, 0, 0, 1, 0.109198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.275468, 0, 1, 0, -1.79215, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261986, 0, 1, 0, -1.77639, 0, 0, 1, -0.00856061, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.222859, 0, 1, 0, -1.75907, 0, 0, 1, -0.063084, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161916, 0, 1, 0, -1.74325, 0, 0, 1, -0.105877, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0851245, 0, 1, 0, -1.73211, 0, 0, 1, -0.13313, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.69892, 0, 0, 1, -0.148489, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.088596, 0, 1, 0, -1.70254, 0, 0, 1, -0.138797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16852, 0, 1, 0, -1.71265, 0, 0, 1, -0.110581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231947, 0, 1, 0, -1.72718, 0, 0, 1, -0.0663696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.27267, 0, 1, 0, -1.7434, 0, 0, 1, -0.0102005, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.286703, 0, 1, 0, -1.75866, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.27267, 0, 1, 0, -1.77003, 0, 0, 1, 0.111536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.231947, 0, 1, 0, -1.77783, 0, 0, 1, 0.165188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16852, 0, 1, 0, -1.78236, 0, 0, 1, 0.20813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.088596, 0, 1, 0, -1.7845, 0, 0, 1, 0.235871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.7851, 0, 0, 1, 0.24546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.088596, 0, 1, 0, -1.7845, 0, 0, 1, 0.235871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16852, 0, 1, 0, -1.78236, 0, 0, 1, 0.20813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231947, 0, 1, 0, -1.77783, 0, 0, 1, 0.165188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.27267, 0, 1, 0, -1.77003, 0, 0, 1, 0.111536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.286703, 0, 1, 0, -1.75866, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.27267, 0, 1, 0, -1.7434, 0, 0, 1, -0.0102006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.231947, 0, 1, 0, -1.72718, 0, 0, 1, -0.0663697, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.16852, 0, 1, 0, -1.71265, 0, 0, 1, -0.110581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.088596, 0, 1, 0, -1.70254, 0, 0, 1, -0.138797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.66975, 0, 0, 1, -0.155117, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0911264, 0, 1, 0, -1.67297, 0, 0, 1, -0.145055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173333, 0, 1, 0, -1.682, 0, 0, 1, -0.115789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.238572, 0, 1, 0, -1.69521, 0, 0, 1, -0.0700231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280458, 0, 1, 0, -1.71035, 0, 0, 1, -0.012035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.294891, 0, 1, 0, -1.72516, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280458, 0, 1, 0, -1.73698, 0, 0, 1, 0.113376, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.238572, 0, 1, 0, -1.74586, 0, 0, 1, 0.168523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.173333, 0, 1, 0, -1.75172, 0, 0, 1, 0.212542, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0911264, 0, 1, 0, -1.75492, 0, 0, 1, 0.240922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.75592, 0, 0, 1, 0.250722, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0911265, 0, 1, 0, -1.75492, 0, 0, 1, 0.240922, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173333, 0, 1, 0, -1.75172, 0, 0, 1, 0.212542, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238572, 0, 1, 0, -1.74586, 0, 0, 1, 0.168523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280458, 0, 1, 0, -1.73698, 0, 0, 1, 0.113376, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.294891, 0, 1, 0, -1.72516, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280458, 0, 1, 0, -1.71035, 0, 0, 1, -0.012035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.238572, 0, 1, 0, -1.69521, 0, 0, 1, -0.0700232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.173333, 0, 1, 0, -1.682, 0, 0, 1, -0.115789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0911265, 0, 1, 0, -1.67297, 0, 0, 1, -0.145055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.64058, 0, 0, 1, -0.162332, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0930677, 0, 1, 0, -1.64338, 0, 0, 1, -0.151871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243654, 0, 1, 0, -1.66321, 0, 0, 1, -0.0740298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.286433, 0, 1, 0, -1.67727, 0, 0, 1, -0.0140582, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.301173, 0, 1, 0, -1.69167, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.286433, 0, 1, 0, -1.7039, 0, 0, 1, 0.115046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.243654, 0, 1, 0, -1.71387, 0, 0, 1, 0.17154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.177025, 0, 1, 0, -1.72106, 0, 0, 1, 0.216522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0930677, 0, 1, 0, -1.72534, 0, 0, 1, 0.24547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.72675, 0, 0, 1, 0.255457, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0930677, 0, 1, 0, -1.72534, 0, 0, 1, 0.24547, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177025, 0, 1, 0, -1.72106, 0, 0, 1, 0.216522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243654, 0, 1, 0, -1.71387, 0, 0, 1, 0.17154, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.286433, 0, 1, 0, -1.7039, 0, 0, 1, 0.115046, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301173, 0, 1, 0, -1.69167, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.286433, 0, 1, 0, -1.67727, 0, 0, 1, -0.0140583, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.243654, 0, 1, 0, -1.66321, 0, 0, 1, -0.0740298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.177025, 0, 1, 0, -1.65134, 0, 0, 1, -0.121477, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0930677, 0, 1, 0, -1.64338, 0, 0, 1, -0.151871, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.6114, 0, 0, 1, -0.170056, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.291468, 0, 1, 0, -1.64418, 0, 0, 1, -0.0162504, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306467, 0, 1, 0, -1.65817, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.291468, 0, 1, 0, -1.67081, 0, 0, 1, 0.116795, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.247937, 0, 1, 0, -1.68185, 0, 0, 1, 0.174718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.180137, 0, 1, 0, -1.69038, 0, 0, 1, 0.220732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0947036, 0, 1, 0, -1.69575, 0, 0, 1, 0.250296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.69758, 0, 0, 1, 0.260487, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0947036, 0, 1, 0, -1.69575, 0, 0, 1, 0.250296, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.180137, 0, 1, 0, -1.69038, 0, 0, 1, 0.220732, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247937, 0, 1, 0, -1.68185, 0, 0, 1, 0.174718, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291468, 0, 1, 0, -1.67081, 0, 0, 1, 0.116795, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306467, 0, 1, 0, -1.65817, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291468, 0, 1, 0, -1.64418, 0, 0, 1, -0.0162505, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247937, 0, 1, 0, -1.6312, 0, 0, 1, -0.078349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.180137, 0, 1, 0, -1.62067, 0, 0, 1, -0.127585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0947036, 0, 1, 0, -1.61379, 0, 0, 1, -0.159175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.1147e-09, 0, 1, 0, -1.58223, 0, 0, 1, -0.178171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.296227, 0, 1, 0, -1.61109, 0, 0, 1, -0.0185773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.311472, 0, 1, 0, -1.62468, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.296227, 0, 1, 0, -1.63772, 0, 0, 1, 0.118796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251986, 0, 1, 0, -1.64984, 0, 0, 1, 0.178386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183078, 0, 1, 0, -1.65971, 0, 0, 1, 0.225629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.09625, 0, 1, 0, -1.66616, 0, 0, 1, 0.255938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.6684, 0, 0, 1, 0.266378, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.09625, 0, 1, 0, -1.66616, 0, 0, 1, 0.255938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183078, 0, 1, 0, -1.65971, 0, 0, 1, 0.225629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251986, 0, 1, 0, -1.64984, 0, 0, 1, 0.178386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.296227, 0, 1, 0, -1.63772, 0, 0, 1, 0.118796, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.311472, 0, 1, 0, -1.62468, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.296227, 0, 1, 0, -1.61109, 0, 0, 1, -0.0185773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251986, 0, 1, 0, -1.59919, 0, 0, 1, -0.0829137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183078, 0, 1, 0, -1.59, 0, 0, 1, -0.134019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.09625, 0, 1, 0, -1.5842, 0, 0, 1, -0.166853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.301166, 0, 1, 0, -1.57802, 0, 0, 1, -0.0209903, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.316665, 0, 1, 0, -1.59118, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.301166, 0, 1, 0, -1.60465, 0, 0, 1, 0.121146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.256187, 0, 1, 0, -1.61785, 0, 0, 1, 0.182728, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186131, 0, 1, 0, -1.62905, 0, 0, 1, 0.231466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0978549, 0, 1, 0, -1.63658, 0, 0, 1, 0.262696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.63923, 0, 0, 1, 0.273445, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0978549, 0, 1, 0, -1.63658, 0, 0, 1, 0.262696, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186131, 0, 1, 0, -1.62905, 0, 0, 1, 0.231466, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256187, 0, 1, 0, -1.61785, 0, 0, 1, 0.182728, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301166, 0, 1, 0, -1.60465, 0, 0, 1, 0.121146, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.316665, 0, 1, 0, -1.59118, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.301166, 0, 1, 0, -1.57802, 0, 0, 1, -0.0209904, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.256187, 0, 1, 0, -1.5672, 0, 0, 1, -0.0876308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306532, 0, 1, 0, -1.54497, 0, 0, 1, -0.0234269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.322306, 0, 1, 0, -1.55768, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306532, 0, 1, 0, -1.5716, 0, 0, 1, 0.123862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.260751, 0, 1, 0, -1.58589, 0, 0, 1, 0.187779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189447, 0, 1, 0, -1.59841, 0, 0, 1, 0.238292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0995981, 0, 1, 0, -1.607, 0, 0, 1, 0.270624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.61006, 0, 0, 1, 0.281748, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0995982, 0, 1, 0, -1.607, 0, 0, 1, 0.270624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189447, 0, 1, 0, -1.59841, 0, 0, 1, 0.238292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.260751, 0, 1, 0, -1.58589, 0, 0, 1, 0.187779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306532, 0, 1, 0, -1.5716, 0, 0, 1, 0.123862, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.322306, 0, 1, 0, -1.55768, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306532, 0, 1, 0, -1.54497, 0, 0, 1, -0.0234269, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31236, 0, 1, 0, -1.51194, 0, 0, 1, -0.02581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.328434, 0, 1, 0, -1.52419, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31236, 0, 1, 0, -1.53857, 0, 0, 1, 0.126886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.265709, 0, 1, 0, -1.55395, 0, 0, 1, 0.193426, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.193049, 0, 1, 0, -1.56778, 0, 0, 1, 0.245949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.101492, 0, 1, 0, -1.57742, 0, 0, 1, 0.27954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.58088, 0, 0, 1, 0.291091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.101492, 0, 1, 0, -1.57742, 0, 0, 1, 0.27954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.193049, 0, 1, 0, -1.56778, 0, 0, 1, 0.245949, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.265709, 0, 1, 0, -1.55395, 0, 0, 1, 0.193426, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31236, 0, 1, 0, -1.53857, 0, 0, 1, 0.126886, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.328434, 0, 1, 0, -1.52419, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31236, 0, 1, 0, -1.51194, 0, 0, 1, -0.02581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.318478, 0, 1, 0, -1.47893, 0, 0, 1, -0.0280483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.334868, 0, 1, 0, -1.49069, 0, 0, 1, 0.0526617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.270914, 0, 1, 0, -1.52203, 0, 0, 1, 0.199408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19683, 0, 1, 0, -1.53717, 0, 0, 1, 0.254078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10348, 0, 1, 0, -1.54785, 0, 0, 1, 0.289017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.55171, 0, 0, 1, 0.301026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10348, 0, 1, 0, -1.54785, 0, 0, 1, 0.289017, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196831, 0, 1, 0, -1.53717, 0, 0, 1, 0.254078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.270914, 0, 1, 0, -1.52203, 0, 0, 1, 0.199408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.334868, 0, 1, 0, -1.49069, 0, 0, 1, 0.0526616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.318478, 0, 1, 0, -1.47893, 0, 0, 1, -0.0280484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.276042, 0, 1, 0, -1.49013, 0, 0, 1, 0.205317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.200556, 0, 1, 0, -1.50657, 0, 0, 1, 0.262113, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.105439, 0, 1, 0, -1.51829, 0, 0, 1, 0.298387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.52254, 0, 0, 1, 0.310852, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.105439, 0, 1, 0, -1.51829, 0, 0, 1, 0.298387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.200556, 0, 1, 0, -1.50657, 0, 0, 1, 0.262113, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.276042, 0, 1, 0, -1.49013, 0, 0, 1, 0.205317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.28059, 0, 1, 0, -1.45822, 0, 0, 1, 0.210596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.203861, 0, 1, 0, -1.47596, 0, 0, 1, 0.269283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107176, 0, 1, 0, -1.48872, 0, 0, 1, 0.306744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.14171e-08, 0, 1, 0, -1.49336, 0, 0, 1, 0.319612, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107176, 0, 1, 0, -1.48872, 0, 0, 1, 0.306744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.203861, 0, 1, 0, -1.47596, 0, 0, 1, 0.269283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.28059, 0, 1, 0, -1.45822, 0, 0, 1, 0.210596, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.20625, 0, 1, 0, -1.44534, 0, 0, 1, 0.274614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108432, 0, 1, 0, -1.45914, 0, 0, 1, 0.312937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108432, 0, 1, 0, -1.45914, 0, 0, 1, 0.312937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20625, 0, 1, 0, -1.44534, 0, 0, 1, 0.274614, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.285049, 0, 1, 0, -1.3943, 0, 0, 1, 0.2163, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.2071, 0, 1, 0, -1.41468, 0, 0, 1, 0.276927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108879, 0, 1, 0, -1.42956, 0, 0, 1, 0.315575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 8.51495e-09, 0, 1, 0, -1.43501, 0, 0, 1, 0.328842, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108879, 0, 1, 0, -1.42956, 0, 0, 1, 0.315575, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.2071, 0, 1, 0, -1.41468, 0, 0, 1, 0.276927, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.285049, 0, 1, 0, -1.3943, 0, 0, 1, 0.2163, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.291587, 0, 1, 0, -1.42403, 0, 0, 1, 0.313059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.363831, 0, 1, 0, -1.24413, 0, 0, 1, 0.395634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.443915, 0, 1, 0, -1.06056, 0, 0, 1, 0.490227, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527131, 0, 1, 0, -0.87463, 0, 0, 1, 0.589455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.615405, 0, 1, 0, -0.680502, 0, 0, 1, 0.69531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291587, 0, 1, 0, -1.42403, 0, 0, 1, 0.313059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.363831, 0, 1, 0, -1.24413, 0, 0, 1, 0.395634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.443915, 0, 1, 0, -1.06056, 0, 0, 1, 0.490228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527131, 0, 1, 0, -0.874629, 0, 0, 1, 0.589455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.615405, 0, 1, 0, -0.680502, 0, 0, 1, 0.69531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.291587, 0, 1, 0, -1.42403, 0, 0, 1, 0.313059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.363831, 0, 1, 0, -1.24413, 0, 0, 1, 0.395634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.443915, 0, 1, 0, -1.06056, 0, 0, 1, 0.490227, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.527131, 0, 1, 0, -0.87463, 0, 0, 1, 0.589455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.615405, 0, 1, 0, -0.680502, 0, 0, 1, 0.69531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.291587, 0, 1, 0, -1.42403, 0, 0, 1, 0.313059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.363831, 0, 1, 0, -1.24413, 0, 0, 1, 0.395634, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.443915, 0, 1, 0, -1.06056, 0, 0, 1, 0.490228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.527131, 0, 1, 0, -0.874629, 0, 0, 1, 0.589455, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.615405, 0, 1, 0, -0.680502, 0, 0, 1, 0.69531, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000858043, 0, 1, 0, -1.80443, 0, 0, 1, 0.258444, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000858204, 0, 1, 0, -1.81447, 0, 0, 1, 0.278474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000858293, 0, 1, 0, -1.79455, 0, 0, 1, 0.30206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000858204, 0, 1, 0, -1.81447, 0, 0, 1, 0.278474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000858293, 0, 1, 0, -1.79455, 0, 0, 1, 0.30206, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0187509, 0, 1, 0, -1.80708, 0, 0, 1, 0.264277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0899489, 0, 1, 0, -1.69549, 0, 0, 1, 0.355676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0187511, 0, 1, 0, -1.80708, 0, 0, 1, 0.264277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0899496, 0, 1, 0, -1.69549, 0, 0, 1, 0.355675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0187509, 0, 1, 0, -1.80708, 0, 0, 1, 0.264277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0899489, 0, 1, 0, -1.69549, 0, 0, 1, 0.355676, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0187511, 0, 1, 0, -1.80708, 0, 0, 1, 0.264277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0899496, 0, 1, 0, -1.69549, 0, 0, 1, 0.355675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129377, 0, 1, 0, -1.821, 0, 0, 1, -0.10876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0697786, 0, 1, 0, -1.84407, 0, 0, 1, -0.143438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150995, 0, 1, 0, -1.81966, 0, 0, 1, -0.103066, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131916, 0, 1, 0, -1.77706, 0, 0, 1, -0.117071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115414, 0, 1, 0, -1.61545, 0, 0, 1, -0.128525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108063, 0, 1, 0, -1.45439, 0, 0, 1, -0.115393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155573, 0, 1, 0, -1.77757, 0, 0, 1, -0.109349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197327, 0, 1, 0, -1.66113, 0, 0, 1, -0.123278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129377, 0, 1, 0, -1.821, 0, 0, 1, -0.10876, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0697786, 0, 1, 0, -1.84407, 0, 0, 1, -0.143438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150995, 0, 1, 0, -1.81966, 0, 0, 1, -0.103066, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.131916, 0, 1, 0, -1.77706, 0, 0, 1, -0.117071, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115414, 0, 1, 0, -1.61545, 0, 0, 1, -0.128525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108063, 0, 1, 0, -1.45439, 0, 0, 1, -0.115393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.155573, 0, 1, 0, -1.77757, 0, 0, 1, -0.109349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.197327, 0, 1, 0, -1.66113, 0, 0, 1, -0.123278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.801907, 0, 1, 0, -1.95547, 0, 0, 1, 0.0862111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.801907, 0, 1, 0, -1.95547, 0, 0, 1, 0.0862111, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.893559, 0, 1, 0, -1.83924, 0, 0, 1, -0.0218627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00555, 0, 1, 0, -1.81925, 0, 0, 1, 0.0597196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.02204, 0, 1, 0, -1.81334, 0, 0, 1, 0.0836646, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.00663, 0, 1, 0, -1.81871, 0, 0, 1, 0.108394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.958685, 0, 1, 0, -1.83008, 0, 0, 1, 0.129706, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.893559, 0, 1, 0, -1.83924, 0, 0, 1, -0.0218637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00555, 0, 1, 0, -1.81925, 0, 0, 1, 0.0597182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.02204, 0, 1, 0, -1.81334, 0, 0, 1, 0.0836633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.00663, 0, 1, 0, -1.81871, 0, 0, 1, 0.108393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.958685, 0, 1, 0, -1.83008, 0, 0, 1, 0.129705, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60714e-07, 0, 1, 0, -2.61675, 0, 0, 1, -0.0553617, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60714e-07, 0, 1, 0, -2.6251, 0, 0, 1, -0.0566037, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.86228, 0, 0, 1, 0.186333, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -0.0260948, 0, 1, 0, -2.78906, 0, 0, 1, -0.125, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0694275, 0, 1, 0, -2.8836, 0, 0, 1, -0.0718781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0967815, 0, 1, 0, -2.82523, 0, 0, 1, -0.0871099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0997872, 0, 1, 0, -2.76061, 0, 0, 1, -0.0833334, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0758002, 0, 1, 0, -2.83463, 0, 0, 1, -0.110692, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0730381, 0, 1, 0, -2.76449, 0, 0, 1, -0.113013, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -0.0974947, 0, 1, 0, -2.54934, 0, 0, 1, 0.0634357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.199771, 0, 1, 0, -2.71387, 0, 0, 1, 0.13285, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205018, 0, 1, 0, -2.60433, 0, 0, 1, 0.133762, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, 0.571429, 0, 1, 0, -0.35413, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.914393, 0, 1, 0, -0.571429, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -0.285714, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.027811, 0, 1, 0, -2.05155, 0, 0, 1, 0.0603178, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, -1.48857, 0, 1, 0, -2.34659, 0, 0, 1, 0.393704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.60737, 0, 1, 0, -2.35188, 0, 0, 1, 0.365212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.72618, 0, 1, 0, -2.35717, 0, 0, 1, 0.33672, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.84498, 0, 1, 0, -2.36247, 0, 0, 1, 0.308228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.96378, 0, 1, 0, -2.36776, 0, 0, 1, 0.279736, 0, 0, 0, 1),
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
            Qt.matrix4x4(1, 0, 0, 1.84498, 0, 1, 0, -2.36247, 0, 0, 1, 0.308228, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.96378, 0, 1, 0, -2.36776, 0, 0, 1, 0.279737, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.685598, 0, 1, 0, -2.21457, 0, 0, 1, 0.526417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.776455, 0, 1, 0, -2.18999, 0, 0, 1, 0.542386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.867313, 0, 1, 0, -2.1654, 0, 0, 1, 0.558355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.95817, 0, 1, 0, -2.14082, 0, 0, 1, 0.574324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.04868, 0, 1, 0, -2.11507, 0, 0, 1, 0.574287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.13919, 0, 1, 0, -2.08932, 0, 0, 1, 0.574249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.2297, 0, 1, 0, -2.06357, 0, 0, 1, 0.574211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.32021, 0, 1, 0, -2.03782, 0, 0, 1, 0.574173, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.41072, 0, 1, 0, -2.01207, 0, 0, 1, 0.574135, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.556855, 0, 1, 0, -2.11646, 0, 0, 1, 0.512908, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.623098, 0, 1, 0, -2.06443, 0, 0, 1, 0.542751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.689342, 0, 1, 0, -2.0124, 0, 0, 1, 0.572594, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.755585, 0, 1, 0, -1.96038, 0, 0, 1, 0.602438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.821827, 0, 1, 0, -1.90835, 0, 0, 1, 0.632281, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.888071, 0, 1, 0, -1.85632, 0, 0, 1, 0.662124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.427986, 0, 1, 0, -2.00784, 0, 0, 1, 0.489616, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46352, 0, 1, 0, -1.95527, 0, 0, 1, 0.513612, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.499055, 0, 1, 0, -1.90269, 0, 0, 1, 0.537609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.534589, 0, 1, 0, -1.85012, 0, 0, 1, 0.561605, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.570124, 0, 1, 0, -1.79754, 0, 0, 1, 0.585601, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.605658, 0, 1, 0, -1.74496, 0, 0, 1, 0.609597, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.262935, 0, 1, 0, -1.94346, 0, 0, 1, 0.394645, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.345758, 0, 1, 0, -1.86321, 0, 0, 1, 0.448695, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.428582, 0, 1, 0, -1.78296, 0, 0, 1, 0.502744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115591, 0, 1, 0, -1.94182, 0, 0, 1, 0.237253, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183702, 0, 1, 0, -1.86489, 0, 0, 1, 0.31273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.251812, 0, 1, 0, -1.78796, 0, 0, 1, 0.388207, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.685598, 0, 1, 0, -2.21457, 0, 0, 1, 0.526417, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.776456, 0, 1, 0, -2.18999, 0, 0, 1, 0.542386, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.867314, 0, 1, 0, -2.1654, 0, 0, 1, 0.558355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.958171, 0, 1, 0, -2.14082, 0, 0, 1, 0.574324, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.04868, 0, 1, 0, -2.11507, 0, 0, 1, 0.574286, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.13919, 0, 1, 0, -2.08932, 0, 0, 1, 0.574249, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.2297, 0, 1, 0, -2.06357, 0, 0, 1, 0.576936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.32021, 0, 1, 0, -2.03782, 0, 0, 1, 0.576898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.41072, 0, 1, 0, -2.01206, 0, 0, 1, 0.576859, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.556826, 0, 1, 0, -2.11648, 0, 0, 1, 0.512938, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.623056, 0, 1, 0, -2.06445, 0, 0, 1, 0.542801, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.689286, 0, 1, 0, -2.01242, 0, 0, 1, 0.572664, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.755516, 0, 1, 0, -1.96039, 0, 0, 1, 0.602527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.821747, 0, 1, 0, -1.90835, 0, 0, 1, 0.63239, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.887977, 0, 1, 0, -1.85632, 0, 0, 1, 0.662253, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.427938, 0, 1, 0, -2.00788, 0, 0, 1, 0.489663, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.46346, 0, 1, 0, -1.95531, 0, 0, 1, 0.513677, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.498982, 0, 1, 0, -1.90273, 0, 0, 1, 0.53769, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.534504, 0, 1, 0, -1.85016, 0, 0, 1, 0.561704, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.570026, 0, 1, 0, -1.79758, 0, 0, 1, 0.585717, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.605548, 0, 1, 0, -1.74501, 0, 0, 1, 0.609731, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.262935, 0, 1, 0, -1.94346, 0, 0, 1, 0.394645, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.345758, 0, 1, 0, -1.86321, 0, 0, 1, 0.448694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.428581, 0, 1, 0, -1.78296, 0, 0, 1, 0.502744, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115591, 0, 1, 0, -1.94182, 0, 0, 1, 0.237254, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183702, 0, 1, 0, -1.86489, 0, 0, 1, 0.31273, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.251812, 0, 1, 0, -1.78796, 0, 0, 1, 0.388207, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198221, 0, 1, 0, -0.0475647, 0, 0, 1, -0.0744301, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198221, 0, 1, 0, -0.0475647, 0, 0, 1, -0.0744301, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.198221, 0, 1, 0, -0.0475647, 0, 0, 1, -0.0744301, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198221, 0, 1, 0, -0.0475647, 0, 0, 1, -0.0744301, 0, 0, 0, 1)
        ]
    }
    MorphTarget {
        id: blink_morphtarget1023
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget1024
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget1025
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget1026
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget1027
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget1028
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget1029
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget1030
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
                        id: waist
                        objectName: "waist"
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
                                    id: thigh_fk_l
                                    objectName: "thigh_fk_l"
                                    Node {
                                        id: knee_fk_l
                                        objectName: "knee_fk_l"
                                        position: Qt.vector3d(0.029276, -0.756843, 0.00694173)
                                        Node {
                                            id: ankle_fk_l
                                            objectName: "ankle_fk_l"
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
                                    id: thigh_l
                                    objectName: "thigh_l"
                                    Node {
                                        id: joint_050
                                        objectName: "joint_050"
                                        position: Qt.vector3d(0.0146381, -0.378422, 0.00347078)
                                    }
                                    Node {
                                        id: knee_l
                                        objectName: "knee_l"
                                        position: Qt.vector3d(0.029276, -0.756843, 0.00694173)
                                        Node {
                                            id: joint_052
                                            objectName: "joint_052"
                                            position: Qt.vector3d(0.0386906, -0.306399, -0.0477078)
                                            Node {
                                                id: joint_105
                                                objectName: "joint_105"
                                            }
                                        }
                                        Node {
                                            id: ankle_l
                                            objectName: "ankle_l"
                                            position: Qt.vector3d(0.0275244, -0.741774, -0.0498127)
                                            Node {
                                                id: joint_056
                                                objectName: "joint_056"
                                                position: Qt.vector3d(-0.000943712, -0.234658, 0.0683763)
                                                Node {
                                                    id: joint_801
                                                    objectName: "joint_801"
                                                    position: Qt.vector3d(-0.0013635, 0.0329285, 0.07696)
                                                    Node {
                                                        id: joint_803
                                                        objectName: "joint_803"
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_l
                                            objectName: "ankle_helper_l"
                                            position: Qt.vector3d(0.0275244, -0.741774, -0.0498127)
                                        }
                                        Node {
                                            id: joint_141
                                            objectName: "joint_141"
                                            position: Qt.vector3d(0.0386906, -0.223542, -0.0477084)
                                            Node {
                                                id: joint_147
                                                objectName: "joint_147"
                                            }
                                        }
                                        Node {
                                            id: joint_174
                                            objectName: "joint_174"
                                            position: Qt.vector3d(0.032979, -0.676176, -0.101085)
                                            Node {
                                                id: joint_183
                                                objectName: "joint_183"
                                            }
                                        }
                                        Node {
                                            id: joint_175
                                            objectName: "joint_175"
                                            position: Qt.vector3d(0.0390203, -0.675755, -0.102327)
                                            Node {
                                                id: joint_184
                                                objectName: "joint_184"
                                                position: Qt.vector3d(0, -6.81196e-08, 0)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_l
                                        objectName: "knee_helper_l"
                                        position: Qt.vector3d(0.029276, -0.756843, 0.00694173)
                                    }
                                    Node {
                                        id: joint_140
                                        objectName: "joint_140"
                                        position: Qt.vector3d(0.0146381, -0.378422, 0.00347078)
                                        Node {
                                            id: joint_104
                                            objectName: "joint_104"
                                            position: Qt.vector3d(0, 0, 4.25747e-09)
                                        }
                                        Node {
                                            id: joint_146
                                            objectName: "joint_146"
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_074
                                objectName: "joint_074"
                                position: Qt.vector3d(-0.143728, -0.110936, -0.0282899)
                                Node {
                                    id: thigh_fk_r
                                    objectName: "thigh_fk_r"
                                    Node {
                                        id: knee_fk_r
                                        objectName: "knee_fk_r"
                                        position: Qt.vector3d(-0.029276, -0.756843, 0.00694173)
                                        Node {
                                            id: ankle_fk_r
                                            objectName: "ankle_fk_r"
                                            position: Qt.vector3d(-0.0275244, -0.741774, -0.0498127)
                                            Node {
                                                id: joint_078
                                                objectName: "joint_078"
                                                position: Qt.vector3d(0.000943712, -0.234658, 0.0683763)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: thigh_r
                                    objectName: "thigh_r"
                                    Node {
                                        id: joint_080
                                        objectName: "joint_080"
                                        position: Qt.vector3d(-0.0146381, -0.378422, 0.00347078)
                                    }
                                    Node {
                                        id: knee_r
                                        objectName: "knee_r"
                                        position: Qt.vector3d(-0.029276, -0.756843, 0.00694173)
                                        Node {
                                            id: joint_082
                                            objectName: "joint_082"
                                            position: Qt.vector3d(-0.0386906, -0.306399, -0.0477078)
                                            Node {
                                                id: joint_107
                                                objectName: "joint_107"
                                            }
                                        }
                                        Node {
                                            id: ankle_r
                                            objectName: "ankle_r"
                                            position: Qt.vector3d(-0.0275244, -0.741774, -0.0498127)
                                            Node {
                                                id: joint_086
                                                objectName: "joint_086"
                                                position: Qt.vector3d(0.000943712, -0.234658, 0.0683763)
                                                Node {
                                                    id: joint_802
                                                    objectName: "joint_802"
                                                    position: Qt.vector3d(0.00136346, 0.0329285, 0.07696)
                                                    Node {
                                                        id: joint_804
                                                        objectName: "joint_804"
                                                        position: Qt.vector3d(-3.40598e-08, 4.25747e-09, 0)
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: ankle_helper_r
                                            objectName: "ankle_helper_r"
                                            position: Qt.vector3d(-0.0275244, -0.741774, -0.0498127)
                                        }
                                        Node {
                                            id: joint_143
                                            objectName: "joint_143"
                                            position: Qt.vector3d(-0.0386906, -0.223542, -0.0477077)
                                            Node {
                                                id: joint_149
                                                objectName: "joint_149"
                                            }
                                        }
                                        Node {
                                            id: joint_176
                                            objectName: "joint_176"
                                            position: Qt.vector3d(-0.0329789, -0.676176, -0.101085)
                                            Node {
                                                id: joint_185
                                                objectName: "joint_185"
                                                position: Qt.vector3d(-3.40598e-08, 0, 1.70299e-08)
                                            }
                                        }
                                        Node {
                                            id: joint_177
                                            objectName: "joint_177"
                                            position: Qt.vector3d(-0.0390202, -0.675755, -0.102327)
                                            Node {
                                                id: joint_186
                                                objectName: "joint_186"
                                                position: Qt.vector3d(-6.81196e-08, 0, 0)
                                            }
                                        }
                                    }
                                    Node {
                                        id: knee_helper_r
                                        objectName: "knee_helper_r"
                                        position: Qt.vector3d(-0.029276, -0.756843, 0.00694173)
                                    }
                                    Node {
                                        id: joint_142
                                        objectName: "joint_142"
                                        position: Qt.vector3d(-0.0146381, -0.378422, 0.00347078)
                                        Node {
                                            id: joint_106
                                            objectName: "joint_106"
                                            position: Qt.vector3d(0, 0, 4.25747e-09)
                                        }
                                        Node {
                                            id: joint_148
                                            objectName: "joint_148"
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_100
                                objectName: "joint_100"
                                position: Qt.vector3d(0.144358, -0.050511, -0.169886)
                            }
                            Node {
                                id: joint_101
                                objectName: "joint_101"
                                position: Qt.vector3d(-0.144354, -0.0505114, -0.169886)
                            }
                            Node {
                                id: joint_144
                                objectName: "joint_144"
                                position: Qt.vector3d(0.151823, -0.175071, -0.180032)
                                Node {
                                    id: joint_150
                                    objectName: "joint_150"
                                }
                            }
                            Node {
                                id: joint_145
                                objectName: "joint_145"
                                position: Qt.vector3d(-0.151826, -0.175071, -0.180032)
                                Node {
                                    id: joint_151
                                    objectName: "joint_151"
                                }
                            }
                            Node {
                                id: joint_152
                                objectName: "joint_152"
                                position: Qt.vector3d(1.78571e-08, -0.224604, -0.0174398)
                            }
                            Node {
                                id: joint_153
                                objectName: "joint_153"
                                position: Qt.vector3d(1.78571e-08, -0.224604, -0.0174398)
                            }
                            Node {
                                id: joint_226
                                objectName: "joint_226"
                                position: Qt.vector3d(2.09718e-08, -0.0723998, 0.131994)
                                Node {
                                    id: joint_246
                                    objectName: "joint_246"
                                    position: Qt.vector3d(-2.53765e-16, -0.0291739, 0.00483491)
                                    Node {
                                        id: joint_266
                                        objectName: "joint_266"
                                        position: Qt.vector3d(0, -0.0291737, 0.00539653)
                                        Node {
                                            id: joint_286
                                            objectName: "joint_286"
                                            position: Qt.vector3d(0, -0.0291739, 0.00600845)
                                            Node {
                                                id: joint_306
                                                objectName: "joint_306"
                                                position: Qt.vector3d(2.53765e-16, -0.0291737, 0.00662851)
                                                Node {
                                                    id: joint_326
                                                    objectName: "joint_326"
                                                    position: Qt.vector3d(0, -0.0291734, 0.00721446)
                                                    Node {
                                                        id: joint_345
                                                        objectName: "joint_345"
                                                        position: Qt.vector3d(5.07531e-16, -0.0291736, 0.00772405)
                                                        Node {
                                                            id: joint_362
                                                            objectName: "joint_362"
                                                            position: Qt.vector3d(0, -0.0291736, 0.00811507)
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
                                position: Qt.vector3d(0.0736113, -0.0676692, 0.123235)
                                Node {
                                    id: joint_247
                                    objectName: "joint_247"
                                    position: Qt.vector3d(0.00668085, -0.0295189, 0.00455398)
                                    Node {
                                        id: joint_267
                                        objectName: "joint_267"
                                        position: Qt.vector3d(0.00483232, -0.0295465, 0.00508583)
                                        Node {
                                            id: joint_287
                                            objectName: "joint_287"
                                            position: Qt.vector3d(0.00347152, -0.0295661, 0.00566714)
                                            Node {
                                                id: joint_307
                                                objectName: "joint_307"
                                                position: Qt.vector3d(0.00253049, -0.0295786, 0.00625747)
                                                Node {
                                                    id: joint_327
                                                    objectName: "joint_327"
                                                    position: Qt.vector3d(0.00194126, -0.0295857, 0.00681642)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_228
                                objectName: "joint_228"
                                position: Qt.vector3d(0.140017, -0.0546232, 0.0976467)
                                Node {
                                    id: joint_248
                                    objectName: "joint_248"
                                    position: Qt.vector3d(0.0127077, -0.0304431, 0.00376453)
                                    Node {
                                        id: joint_268
                                        objectName: "joint_268"
                                        position: Qt.vector3d(0.0091916, -0.0305339, 0.00421131)
                                        Node {
                                            id: joint_288
                                            objectName: "joint_288"
                                            position: Qt.vector3d(0.00660322, -0.030599, 0.00470411)
                                            Node {
                                                id: joint_308
                                                objectName: "joint_308"
                                                position: Qt.vector3d(0.00481328, -0.0306416, 0.00520782)
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_229
                                objectName: "joint_229"
                                position: Qt.vector3d(0.192717, -0.0363282, 0.0572882)
                                Node {
                                    id: joint_249
                                    objectName: "joint_249"
                                    position: Qt.vector3d(0.0174907, -0.0316514, 0.00261141)
                                    Node {
                                        id: joint_269
                                        objectName: "joint_269"
                                        position: Qt.vector3d(0.0126512, -0.0317941, 0.00292964)
                                        Node {
                                            id: joint_289
                                            objectName: "joint_289"
                                            position: Qt.vector3d(0.00908853, -0.0318959, 0.00328573)
                                            Node {
                                                id: joint_309
                                                objectName: "joint_309"
                                                position: Qt.vector3d(0.00662492, -0.0319627, 0.00365347)
                                                Node {
                                                    id: joint_328
                                                    objectName: "joint_328"
                                                    position: Qt.vector3d(0.00508228, -0.0319997, 0.00400668)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_230
                                objectName: "joint_230"
                                position: Qt.vector3d(0.226552, -0.0167862, 0.00556085)
                                Node {
                                    id: joint_250
                                    objectName: "joint_250"
                                    position: Qt.vector3d(0.0205616, -0.0327736, 0.00129095)
                                    Node {
                                        id: joint_270
                                        objectName: "joint_270"
                                        position: Qt.vector3d(0.0148723, -0.0328994, 0.00145404)
                                        Node {
                                            id: joint_290
                                            objectName: "joint_290"
                                            position: Qt.vector3d(0.0106842, -0.0329892, 0.00163996)
                                            Node {
                                                id: joint_310
                                                objectName: "joint_310"
                                                position: Qt.vector3d(0.00778801, -0.0330479, 0.00183446)
                                                Node {
                                                    id: joint_329
                                                    objectName: "joint_329"
                                                    position: Qt.vector3d(0.00597463, -0.0330806, 0.00202329)
                                                    Node {
                                                        id: joint_346
                                                        objectName: "joint_346"
                                                        position: Qt.vector3d(0.00503475, -0.0330921, 0.00219216)
                                                        Node {
                                                            id: joint_363
                                                            objectName: "joint_363"
                                                            position: Qt.vector3d(0.00475938, -0.0330877, 0.00232684)
                                                            Node {
                                                                id: joint_379
                                                                objectName: "joint_379"
                                                                position: Qt.vector3d(0.00493925, -0.0330721, 0.00241306)
                                                                Node {
                                                                    id: joint_393
                                                                    objectName: "joint_393"
                                                                    position: Qt.vector3d(0.00536517, -0.0330503, 0.00243656)
                                                                    Node {
                                                                        id: joint_406
                                                                        objectName: "joint_406"
                                                                        position: Qt.vector3d(0.00582814, -0.0330271, 0.00238308)
                                                                        Node {
                                                                            id: joint_419
                                                                            objectName: "joint_419"
                                                                            position: Qt.vector3d(0.00611881, -0.0330079, 0.00223836)
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_231
                                objectName: "joint_231"
                                position: Qt.vector3d(0.238211, 0.000300952, -0.0529164)
                                Node {
                                    id: joint_251
                                    objectName: "joint_251"
                                    position: Qt.vector3d(0.0216197, -0.0334959, 8.51495e-09)
                                    Node {
                                        id: joint_271
                                        objectName: "joint_271"
                                        position: Qt.vector3d(0.0156377, -0.033496, 0)
                                        Node {
                                            id: joint_291
                                            objectName: "joint_291"
                                            position: Qt.vector3d(0.011234, -0.0334959, 0)
                                            Node {
                                                id: joint_311
                                                objectName: "joint_311"
                                                position: Qt.vector3d(0.00818883, -0.0334958, -4.25747e-09)
                                                Node {
                                                    id: joint_330
                                                    objectName: "joint_330"
                                                    position: Qt.vector3d(0.00628209, -0.0334958, -4.25747e-09)
                                                    Node {
                                                        id: joint_347
                                                        objectName: "joint_347"
                                                        position: Qt.vector3d(0.00529388, -0.0334959, 4.25747e-09)
                                                        Node {
                                                            id: joint_364
                                                            objectName: "joint_364"
                                                            position: Qt.vector3d(0.0050043, -0.0334956, 0)
                                                            Node {
                                                                id: joint_380
                                                                objectName: "joint_380"
                                                                position: Qt.vector3d(0.0051934, -0.0334958, 8.51495e-09)
                                                                Node {
                                                                    id: joint_394
                                                                    objectName: "joint_394"
                                                                    position: Qt.vector3d(0.00564129, -0.0334958, 8.51495e-09)
                                                                    Node {
                                                                        id: joint_407
                                                                        objectName: "joint_407"
                                                                        position: Qt.vector3d(0.00612807, -0.0334958, 4.25747e-09)
                                                                        Node {
                                                                            id: joint_420
                                                                            objectName: "joint_420"
                                                                            position: Qt.vector3d(0.00643366, -0.0334959, 1.27724e-08)
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_232
                                objectName: "joint_232"
                                position: Qt.vector3d(0.226552, 0.00984301, -0.101587)
                                Node {
                                    id: joint_252
                                    objectName: "joint_252"
                                    position: Qt.vector3d(0.0205615, -0.0327738, -0.00462521)
                                    Node {
                                        id: joint_272
                                        objectName: "joint_272"
                                        position: Qt.vector3d(0.0148723, -0.0328993, -0.0032406)
                                        Node {
                                            id: joint_292
                                            objectName: "joint_292"
                                            position: Qt.vector3d(0.0106842, -0.0329891, -0.00233791)
                                            Node {
                                                id: joint_312
                                                objectName: "joint_312"
                                                position: Qt.vector3d(0.00778804, -0.0330479, -0.00183991)
                                                Node {
                                                    id: joint_331
                                                    objectName: "joint_331"
                                                    position: Qt.vector3d(0.0059746, -0.0330805, -0.00166933)
                                                    Node {
                                                        id: joint_348
                                                        objectName: "joint_348"
                                                        position: Qt.vector3d(0.00503479, -0.0330921, -0.00174893)
                                                        Node {
                                                            id: joint_365
                                                            objectName: "joint_365"
                                                            position: Qt.vector3d(0.00475935, -0.0330879, -0.00200146)
                                                            Node {
                                                                id: joint_381
                                                                objectName: "joint_381"
                                                                position: Qt.vector3d(0.00493925, -0.0330719, -0.00234963)
                                                                Node {
                                                                    id: joint_395
                                                                    objectName: "joint_395"
                                                                    position: Qt.vector3d(0.0053652, -0.0330504, -0.00271622)
                                                                    Node {
                                                                        id: joint_408
                                                                        objectName: "joint_408"
                                                                        position: Qt.vector3d(0.00582811, -0.0330272, -0.00302397)
                                                                    }
                                                                }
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
                                id: joint_233
                                objectName: "joint_233"
                                position: Qt.vector3d(0.192717, 0.0143236, -0.14652)
                                Node {
                                    id: joint_253
                                    objectName: "joint_253"
                                    position: Qt.vector3d(0.0174907, -0.0316516, -0.00864182)
                                    Node {
                                        id: joint_273
                                        objectName: "joint_273"
                                        position: Qt.vector3d(0.0126512, -0.0317941, -0.00600009)
                                        Node {
                                            id: joint_293
                                            objectName: "joint_293"
                                            position: Qt.vector3d(0.00908853, -0.0318958, -0.00428062)
                                            Node {
                                                id: joint_313
                                                objectName: "joint_313"
                                                position: Qt.vector3d(0.00662492, -0.0319627, -0.00333561)
                                                Node {
                                                    id: joint_332
                                                    objectName: "joint_332"
                                                    position: Qt.vector3d(0.00508228, -0.0319997, -0.00301708)
                                                    Node {
                                                        id: joint_349
                                                        objectName: "joint_349"
                                                        position: Qt.vector3d(0.00428283, -0.0320129, -0.00317723)
                                                        Node {
                                                            id: joint_366
                                                            objectName: "joint_366"
                                                            position: Qt.vector3d(0.00404859, -0.0320078, -0.00366821)
                                                            Node {
                                                                id: joint_382
                                                                objectName: "joint_382"
                                                                position: Qt.vector3d(0.00420155, -0.0319899, -0.00434205)
                                                                Node {
                                                                    id: joint_396
                                                                    objectName: "joint_396"
                                                                    position: Qt.vector3d(0.00456393, -0.0319653, -0.00505091)
                                                                    Node {
                                                                        id: joint_409
                                                                        objectName: "joint_409"
                                                                        position: Qt.vector3d(0.00495768, -0.0319391, -0.00564691)
                                                                        Node {
                                                                            id: joint_421
                                                                            objectName: "joint_421"
                                                                            position: Qt.vector3d(0.00520495, -0.0319172, -0.00598225)
                                                                            Node {
                                                                                id: joint_430
                                                                                objectName: "joint_430"
                                                                                position: Qt.vector3d(0.0051278, -0.0319052, -0.00590891)
                                                                                Node {
                                                                                    id: joint_437
                                                                                    objectName: "joint_437"
                                                                                    position: Qt.vector3d(0.00454831, -0.0319087, -0.00527912)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_234
                                objectName: "joint_234"
                                position: Qt.vector3d(0.140017, 0.015093, -0.182871)
                                Node {
                                    id: joint_254
                                    objectName: "joint_254"
                                    position: Qt.vector3d(0.0127078, -0.0304431, -0.0117242)
                                    Node {
                                        id: joint_274
                                        objectName: "joint_274"
                                        position: Qt.vector3d(0.0091916, -0.0305342, -0.00807939)
                                        Node {
                                            id: joint_294
                                            objectName: "joint_294"
                                            position: Qt.vector3d(0.00660322, -0.0305989, -0.00571009)
                                            Node {
                                                id: joint_314
                                                objectName: "joint_314"
                                                position: Qt.vector3d(0.00481328, -0.0306416, -0.00441178)
                                                Node {
                                                    id: joint_333
                                                    objectName: "joint_333"
                                                    position: Qt.vector3d(0.00369252, -0.030665, -0.00397992)
                                                    Node {
                                                        id: joint_350
                                                        objectName: "joint_350"
                                                        position: Qt.vector3d(0.00311165, -0.0306737, -0.00420991)
                                                        Node {
                                                            id: joint_367
                                                            objectName: "joint_367"
                                                            position: Qt.vector3d(0.00294146, -0.03067, -0.00489722)
                                                            Node {
                                                                id: joint_383
                                                                objectName: "joint_383"
                                                                position: Qt.vector3d(0.00305261, -0.030659, -0.00583736)
                                                                Node {
                                                                    id: joint_397
                                                                    objectName: "joint_397"
                                                                    position: Qt.vector3d(0.00331587, -0.0306432, -0.00682565)
                                                                    Node {
                                                                        id: joint_410
                                                                        objectName: "joint_410"
                                                                        position: Qt.vector3d(0.00360198, -0.0306263, -0.00765763)
                                                                        Node {
                                                                            id: joint_422
                                                                            objectName: "joint_422"
                                                                            position: Qt.vector3d(0.00378161, -0.0306124, -0.00812875)
                                                                            Node {
                                                                                id: joint_431
                                                                                objectName: "joint_431"
                                                                                position: Qt.vector3d(0.00372558, -0.0306048, -0.00803442)
                                                                                Node {
                                                                                    id: joint_438
                                                                                    objectName: "joint_438"
                                                                                    position: Qt.vector3d(0.00330452, -0.0306071, -0.00717015)
                                                                                    Node {
                                                                                        id: joint_444
                                                                                        objectName: "joint_444"
                                                                                        position: Qt.vector3d(0.00238924, -0.0306229, -0.00533126)
                                                                                        Node {
                                                                                            id: joint_448
                                                                                            objectName: "joint_448"
                                                                                            position: Qt.vector3d(0.0787992, -0.0510353, 0.0583145)
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_449
                                                                                            objectName: "joint_449"
                                                                                            position: Qt.vector3d(0.000850422, -0.0306557, -0.00231332)
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_455
                                                                                            objectName: "joint_455"
                                                                                            position: Qt.vector3d(0.0853372, -0.0213086, -0.0384447)
                                                                                            Node {
                                                                                                id: joint_456
                                                                                                objectName: "joint_456"
                                                                                                position: Qt.vector3d(0.0722439, -0.179894, -0.0825751)
                                                                                                Node {
                                                                                                    id: joint_457
                                                                                                    objectName: "joint_457"
                                                                                                    position: Qt.vector3d(0.0800836, -0.183577, -0.0945935)
                                                                                                    Node {
                                                                                                        id: joint_458
                                                                                                        objectName: "joint_458"
                                                                                                        position: Qt.vector3d(0.0832168, -0.185927, -0.0992274)
                                                                                                        Node {
                                                                                                            id: joint_459
                                                                                                            objectName: "joint_459"
                                                                                                            position: Qt.vector3d(0.0882737, -0.194127, -0.105855)
                                                                                                            Node {
                                                                                                                id: joint_469
                                                                                                                objectName: "joint_469"
                                                                                                                position: Qt.vector3d(6.81196e-08, -6.81196e-08, 6.81196e-08)
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_468
                                                                                                            objectName: "joint_468"
                                                                                                            position: Qt.vector3d(-6.81196e-08, 0, 0)
                                                                                                        }
                                                                                                    }
                                                                                                    Node {
                                                                                                        id: joint_467
                                                                                                        objectName: "joint_467"
                                                                                                        position: Qt.vector3d(6.81196e-08, 0, 0)
                                                                                                    }
                                                                                                }
                                                                                                Node {
                                                                                                    id: joint_466
                                                                                                    objectName: "joint_466"
                                                                                                    position: Qt.vector3d(0, 0, -6.81196e-08)
                                                                                                }
                                                                                            }
                                                                                            Node {
                                                                                                id: joint_465
                                                                                                objectName: "joint_465"
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_235
                                objectName: "joint_235"
                                position: Qt.vector3d(0.0736113, 0.014287, -0.206533)
                                Node {
                                    id: joint_255
                                    objectName: "joint_255"
                                    position: Qt.vector3d(0.00668085, -0.0295189, -0.0136541)
                                    Node {
                                        id: joint_275
                                        objectName: "joint_275"
                                        position: Qt.vector3d(0.00483232, -0.0295465, -0.00936275)
                                        Node {
                                            id: joint_295
                                            objectName: "joint_295"
                                            position: Qt.vector3d(0.00347152, -0.0295659, -0.0065755)
                                            Node {
                                                id: joint_315
                                                objectName: "joint_315"
                                                position: Qt.vector3d(0.00253049, -0.0295788, -0.00505107)
                                                Node {
                                                    id: joint_334
                                                    objectName: "joint_334"
                                                    position: Qt.vector3d(0.00194126, -0.0295857, -0.00454826)
                                                    Node {
                                                        id: joint_351
                                                        objectName: "joint_351"
                                                        position: Qt.vector3d(0.0016359, -0.0295884, -0.00482588)
                                                        Node {
                                                            id: joint_368
                                                            objectName: "joint_368"
                                                            position: Qt.vector3d(0.00154641, -0.0295873, -0.00564264)
                                                            Node {
                                                                id: joint_384
                                                                objectName: "joint_384"
                                                                position: Qt.vector3d(0.00160486, -0.0295841, -0.00675731)
                                                                Node {
                                                                    id: joint_398
                                                                    objectName: "joint_398"
                                                                    position: Qt.vector3d(0.00174327, -0.029579, -0.00792869)
                                                                    Node {
                                                                        id: joint_411
                                                                        objectName: "joint_411"
                                                                        position: Qt.vector3d(0.00189367, -0.0295741, -0.00891554)
                                                                        Node {
                                                                            id: joint_423
                                                                            objectName: "joint_423"
                                                                            position: Qt.vector3d(0.00198812, -0.0295699, -0.00947664)
                                                                            Node {
                                                                                id: joint_432
                                                                                objectName: "joint_432"
                                                                                position: Qt.vector3d(0.00195863, -0.0295677, -0.0093707)
                                                                                Node {
                                                                                    id: joint_439
                                                                                    objectName: "joint_439"
                                                                                    position: Qt.vector3d(0.00173731, -0.0295684, -0.00835654)
                                                                                    Node {
                                                                                        id: joint_445
                                                                                        objectName: "joint_445"
                                                                                        position: Qt.vector3d(0.00125609, -0.029573, -0.00619285)
                                                                                        Node {
                                                                                            id: joint_450
                                                                                            objectName: "joint_450"
                                                                                            position: Qt.vector3d(0.000447111, -0.0295831, -0.00263868)
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_451
                                                                                            objectName: "joint_451"
                                                                                            position: Qt.vector3d(-0.108432, -0.0241301, -0.0159056)
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_236
                                objectName: "joint_236"
                                position: Qt.vector3d(6.44002e-09, 0.0137741, -0.214745)
                                Node {
                                    id: joint_256
                                    objectName: "joint_256"
                                    position: Qt.vector3d(0, -0.029174, -0.0143102)
                                    Node {
                                        id: joint_276
                                        objectName: "joint_276"
                                        position: Qt.vector3d(0, -0.0291737, -0.00979565)
                                        Node {
                                            id: joint_296
                                            objectName: "joint_296"
                                            position: Qt.vector3d(0, -0.0291736, -0.00686419)
                                            Node {
                                                id: joint_316
                                                objectName: "joint_316"
                                                position: Qt.vector3d(0, -0.0291737, -0.005262)
                                                Node {
                                                    id: joint_335
                                                    objectName: "joint_335"
                                                    position: Qt.vector3d(0, -0.0291736, -0.00473511)
                                                    Node {
                                                        id: joint_352
                                                        objectName: "joint_352"
                                                        position: Qt.vector3d(0, -0.0291736, -0.00502959)
                                                        Node {
                                                            id: joint_369
                                                            objectName: "joint_369"
                                                            position: Qt.vector3d(0, -0.0291736, -0.00589154)
                                                            Node {
                                                                id: joint_385
                                                                objectName: "joint_385"
                                                                position: Qt.vector3d(0, -0.0291737, -0.00706707)
                                                                Node {
                                                                    id: joint_399
                                                                    objectName: "joint_399"
                                                                    position: Qt.vector3d(0, -0.0291737, -0.00830218)
                                                                    Node {
                                                                        id: joint_412
                                                                        objectName: "joint_412"
                                                                        position: Qt.vector3d(0, -0.0291734, -0.00934298)
                                                                        Node {
                                                                            id: joint_424
                                                                            objectName: "joint_424"
                                                                            position: Qt.vector3d(0, -0.0291736, -0.00993555)
                                                                            Node {
                                                                                id: joint_433
                                                                                objectName: "joint_433"
                                                                                position: Qt.vector3d(0, -0.0291737, -0.00982601)
                                                                                Node {
                                                                                    id: joint_440
                                                                                    objectName: "joint_440"
                                                                                    position: Qt.vector3d(0, -0.0291737, -0.00876028)
                                                                                }
                                                                            }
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
                                            id: joint_475
                                            objectName: "joint_475"
                                            position: Qt.vector3d(0.000858054, -0.0098377, -0.0198482)
                                            Node {
                                                id: joint_476
                                                objectName: "joint_476"
                                                position: Qt.vector3d(1.60853e-07, 0.0100391, -0.0200299)
                                                Node {
                                                    id: joint_477
                                                    objectName: "joint_477"
                                                    position: Qt.vector3d(8.92739e-08, -0.0199197, -0.0235863)
                                                    Node {
                                                        id: joint_479
                                                        objectName: "joint_479"
                                                        position: Qt.vector3d(0, 6.81196e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_478
                                                    objectName: "joint_478"
                                                    position: Qt.vector3d(0, -4.08718e-07, -1.70299e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_480
                                                objectName: "joint_480"
                                                position: Qt.vector3d(-0.019609, 0.00264454, -0.00583301)
                                                Node {
                                                    id: joint_481
                                                    objectName: "joint_481"
                                                    position: Qt.vector3d(-0.071198, -0.111589, -0.0913986)
                                                    Node {
                                                        id: joint_485
                                                        objectName: "joint_485"
                                                        position: Qt.vector3d(0, 4.08718e-07, 6.81196e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_484
                                                    objectName: "joint_484"
                                                    position: Qt.vector3d(0, -2.72478e-07, 3.40598e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_482
                                                objectName: "joint_482"
                                                position: Qt.vector3d(0.017893, 0.00264454, -0.0058331)
                                                Node {
                                                    id: joint_483
                                                    objectName: "joint_483"
                                                    position: Qt.vector3d(0.0711986, -0.111589, -0.0913981)
                                                    Node {
                                                        id: joint_487
                                                        objectName: "joint_487"
                                                        position: Qt.vector3d(0, 4.08718e-07, -1.02179e-07)
                                                    }
                                                }
                                                Node {
                                                    id: joint_486
                                                    objectName: "joint_486"
                                                    position: Qt.vector3d(0, -2.72478e-07, -1.70299e-08)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_237
                                objectName: "joint_237"
                                position: Qt.vector3d(-0.0736113, 0.014287, -0.206533)
                                Node {
                                    id: joint_257
                                    objectName: "joint_257"
                                    position: Qt.vector3d(-0.00668085, -0.0295189, -0.0136541)
                                    Node {
                                        id: joint_277
                                        objectName: "joint_277"
                                        position: Qt.vector3d(-0.00483233, -0.0295465, -0.00936277)
                                        Node {
                                            id: joint_297
                                            objectName: "joint_297"
                                            position: Qt.vector3d(-0.00347152, -0.0295659, -0.0065755)
                                            Node {
                                                id: joint_317
                                                objectName: "joint_317"
                                                position: Qt.vector3d(-0.00253049, -0.0295788, -0.00505107)
                                                Node {
                                                    id: joint_336
                                                    objectName: "joint_336"
                                                    position: Qt.vector3d(-0.00194126, -0.0295857, -0.00454826)
                                                    Node {
                                                        id: joint_353
                                                        objectName: "joint_353"
                                                        position: Qt.vector3d(-0.0016359, -0.0295884, -0.0048259)
                                                        Node {
                                                            id: joint_370
                                                            objectName: "joint_370"
                                                            position: Qt.vector3d(-0.00154641, -0.0295873, -0.00564262)
                                                            Node {
                                                                id: joint_386
                                                                objectName: "joint_386"
                                                                position: Qt.vector3d(-0.00160486, -0.0295841, -0.00675731)
                                                                Node {
                                                                    id: joint_400
                                                                    objectName: "joint_400"
                                                                    position: Qt.vector3d(-0.00174326, -0.029579, -0.00792869)
                                                                    Node {
                                                                        id: joint_413
                                                                        objectName: "joint_413"
                                                                        position: Qt.vector3d(-0.00189367, -0.0295741, -0.00891554)
                                                                        Node {
                                                                            id: joint_425
                                                                            objectName: "joint_425"
                                                                            position: Qt.vector3d(-0.00198813, -0.0295699, -0.00947661)
                                                                            Node {
                                                                                id: joint_434
                                                                                objectName: "joint_434"
                                                                                position: Qt.vector3d(-0.00195863, -0.0295677, -0.00937067)
                                                                                Node {
                                                                                    id: joint_441
                                                                                    objectName: "joint_441"
                                                                                    position: Qt.vector3d(-0.0017373, -0.0295684, -0.00835654)
                                                                                    Node {
                                                                                        id: joint_446
                                                                                        objectName: "joint_446"
                                                                                        position: Qt.vector3d(-0.00125611, -0.029573, -0.00619292)
                                                                                        Node {
                                                                                            id: joint_452
                                                                                            objectName: "joint_452"
                                                                                            position: Qt.vector3d(-0.000447094, -0.0295831, -0.00263865)
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_238
                                objectName: "joint_238"
                                position: Qt.vector3d(-0.140017, 0.015093, -0.182871)
                                Node {
                                    id: joint_258
                                    objectName: "joint_258"
                                    position: Qt.vector3d(-0.0127077, -0.0304433, -0.0117242)
                                    Node {
                                        id: joint_278
                                        objectName: "joint_278"
                                        position: Qt.vector3d(-0.00919163, -0.0305339, -0.00807939)
                                        Node {
                                            id: joint_298
                                            objectName: "joint_298"
                                            position: Qt.vector3d(-0.00660321, -0.0305989, -0.00571009)
                                            Node {
                                                id: joint_318
                                                objectName: "joint_318"
                                                position: Qt.vector3d(-0.00481326, -0.0306416, -0.0044118)
                                                Node {
                                                    id: joint_337
                                                    objectName: "joint_337"
                                                    position: Qt.vector3d(-0.00369251, -0.030665, -0.00397992)
                                                    Node {
                                                        id: joint_354
                                                        objectName: "joint_354"
                                                        position: Qt.vector3d(-0.00311167, -0.0306737, -0.00420991)
                                                        Node {
                                                            id: joint_371
                                                            objectName: "joint_371"
                                                            position: Qt.vector3d(-0.00294147, -0.03067, -0.00489724)
                                                            Node {
                                                                id: joint_387
                                                                objectName: "joint_387"
                                                                position: Qt.vector3d(-0.00305261, -0.030659, -0.00583734)
                                                                Node {
                                                                    id: joint_401
                                                                    objectName: "joint_401"
                                                                    position: Qt.vector3d(-0.00331589, -0.0306432, -0.00682563)
                                                                    Node {
                                                                        id: joint_414
                                                                        objectName: "joint_414"
                                                                        position: Qt.vector3d(-0.00360196, -0.0306263, -0.00765766)
                                                                        Node {
                                                                            id: joint_426
                                                                            objectName: "joint_426"
                                                                            position: Qt.vector3d(-0.00378163, -0.0306127, -0.00812875)
                                                                            Node {
                                                                                id: joint_435
                                                                                objectName: "joint_435"
                                                                                position: Qt.vector3d(-0.00372558, -0.0306048, -0.0080344)
                                                                                Node {
                                                                                    id: joint_442
                                                                                    objectName: "joint_442"
                                                                                    position: Qt.vector3d(-0.00330452, -0.030607, -0.00717013)
                                                                                    Node {
                                                                                        id: joint_447
                                                                                        objectName: "joint_447"
                                                                                        position: Qt.vector3d(-0.00238924, -0.0306229, -0.00533128)
                                                                                        Node {
                                                                                            id: joint_453
                                                                                            objectName: "joint_453"
                                                                                            position: Qt.vector3d(-0.000850422, -0.0306556, -0.00231332)
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_454
                                                                                            objectName: "joint_454"
                                                                                            position: Qt.vector3d(-0.0787991, -0.0510352, 0.0583145)
                                                                                        }
                                                                                        Node {
                                                                                            id: joint_460
                                                                                            objectName: "joint_460"
                                                                                            position: Qt.vector3d(-0.0853374, -0.0213092, -0.0384447)
                                                                                            Node {
                                                                                                id: joint_461
                                                                                                objectName: "joint_461"
                                                                                                position: Qt.vector3d(-0.0722439, -0.179894, -0.0825753)
                                                                                                Node {
                                                                                                    id: joint_462
                                                                                                    objectName: "joint_462"
                                                                                                    position: Qt.vector3d(-0.0800834, -0.183577, -0.0945936)
                                                                                                    Node {
                                                                                                        id: joint_463
                                                                                                        objectName: "joint_463"
                                                                                                        position: Qt.vector3d(-0.0832169, -0.185927, -0.0992274)
                                                                                                        Node {
                                                                                                            id: joint_464
                                                                                                            objectName: "joint_464"
                                                                                                            position: Qt.vector3d(-0.0882739, -0.194127, -0.105855)
                                                                                                            Node {
                                                                                                                id: joint_474
                                                                                                                objectName: "joint_474"
                                                                                                                position: Qt.vector3d(6.81196e-08, 0, 6.81196e-08)
                                                                                                            }
                                                                                                        }
                                                                                                        Node {
                                                                                                            id: joint_473
                                                                                                            objectName: "joint_473"
                                                                                                            position: Qt.vector3d(6.81196e-08, 0, 6.81196e-08)
                                                                                                        }
                                                                                                    }
                                                                                                    Node {
                                                                                                        id: joint_472
                                                                                                        objectName: "joint_472"
                                                                                                        position: Qt.vector3d(-6.81196e-08, 0, 0)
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
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_239
                                objectName: "joint_239"
                                position: Qt.vector3d(-0.192717, 0.0143236, -0.14652)
                                Node {
                                    id: joint_259
                                    objectName: "joint_259"
                                    position: Qt.vector3d(-0.0174907, -0.0316516, -0.00864182)
                                    Node {
                                        id: joint_279
                                        objectName: "joint_279"
                                        position: Qt.vector3d(-0.0126512, -0.0317941, -0.00600008)
                                        Node {
                                            id: joint_299
                                            objectName: "joint_299"
                                            position: Qt.vector3d(-0.00908855, -0.0318958, -0.00428064)
                                            Node {
                                                id: joint_319
                                                objectName: "joint_319"
                                                position: Qt.vector3d(-0.0066249, -0.0319627, -0.0033356)
                                                Node {
                                                    id: joint_338
                                                    objectName: "joint_338"
                                                    position: Qt.vector3d(-0.0050823, -0.0319997, -0.00301708)
                                                    Node {
                                                        id: joint_355
                                                        objectName: "joint_355"
                                                        position: Qt.vector3d(-0.00428283, -0.0320129, -0.00317727)
                                                        Node {
                                                            id: joint_372
                                                            objectName: "joint_372"
                                                            position: Qt.vector3d(-0.00404857, -0.0320078, -0.00366817)
                                                            Node {
                                                                id: joint_388
                                                                objectName: "joint_388"
                                                                position: Qt.vector3d(-0.00420157, -0.0319899, -0.00434206)
                                                                Node {
                                                                    id: joint_402
                                                                    objectName: "joint_402"
                                                                    position: Qt.vector3d(-0.00456391, -0.0319653, -0.00505091)
                                                                    Node {
                                                                        id: joint_415
                                                                        objectName: "joint_415"
                                                                        position: Qt.vector3d(-0.00495764, -0.0319391, -0.00564693)
                                                                        Node {
                                                                            id: joint_427
                                                                            objectName: "joint_427"
                                                                            position: Qt.vector3d(-0.00520497, -0.0319172, -0.00598225)
                                                                            Node {
                                                                                id: joint_436
                                                                                objectName: "joint_436"
                                                                                position: Qt.vector3d(-0.00512782, -0.0319052, -0.00590891)
                                                                                Node {
                                                                                    id: joint_443
                                                                                    objectName: "joint_443"
                                                                                    position: Qt.vector3d(-0.00454828, -0.0319087, -0.00527912)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_240
                                objectName: "joint_240"
                                position: Qt.vector3d(-0.226552, 0.00984301, -0.101587)
                                Node {
                                    id: joint_260
                                    objectName: "joint_260"
                                    position: Qt.vector3d(-0.0205616, -0.0327738, -0.00462523)
                                    Node {
                                        id: joint_280
                                        objectName: "joint_280"
                                        position: Qt.vector3d(-0.0148723, -0.0328993, -0.00324058)
                                        Node {
                                            id: joint_300
                                            objectName: "joint_300"
                                            position: Qt.vector3d(-0.0106842, -0.0329891, -0.00233792)
                                            Node {
                                                id: joint_320
                                                objectName: "joint_320"
                                                position: Qt.vector3d(-0.00778804, -0.0330479, -0.00183991)
                                                Node {
                                                    id: joint_339
                                                    objectName: "joint_339"
                                                    position: Qt.vector3d(-0.0059746, -0.0330805, -0.00166933)
                                                    Node {
                                                        id: joint_356
                                                        objectName: "joint_356"
                                                        position: Qt.vector3d(-0.00503479, -0.0330921, -0.00174893)
                                                        Node {
                                                            id: joint_373
                                                            objectName: "joint_373"
                                                            position: Qt.vector3d(-0.00475935, -0.0330879, -0.00200144)
                                                            Node {
                                                                id: joint_389
                                                                objectName: "joint_389"
                                                                position: Qt.vector3d(-0.00493925, -0.0330719, -0.00234963)
                                                                Node {
                                                                    id: joint_403
                                                                    objectName: "joint_403"
                                                                    position: Qt.vector3d(-0.0053652, -0.0330504, -0.00271623)
                                                                    Node {
                                                                        id: joint_416
                                                                        objectName: "joint_416"
                                                                        position: Qt.vector3d(-0.00582811, -0.0330272, -0.00302397)
                                                                    }
                                                                }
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
                                position: Qt.vector3d(-0.238211, 0.000300952, -0.0529164)
                                Node {
                                    id: joint_261
                                    objectName: "joint_261"
                                    position: Qt.vector3d(-0.0216197, -0.033496, 1.27724e-08)
                                    Node {
                                        id: joint_281
                                        objectName: "joint_281"
                                        position: Qt.vector3d(-0.0156377, -0.0334959, 8.51495e-09)
                                        Node {
                                            id: joint_301
                                            objectName: "joint_301"
                                            position: Qt.vector3d(-0.011234, -0.0334959, 0)
                                            Node {
                                                id: joint_321
                                                objectName: "joint_321"
                                                position: Qt.vector3d(-0.00818883, -0.0334958, 0)
                                                Node {
                                                    id: joint_340
                                                    objectName: "joint_340"
                                                    position: Qt.vector3d(-0.00628209, -0.0334958, 0)
                                                    Node {
                                                        id: joint_357
                                                        objectName: "joint_357"
                                                        position: Qt.vector3d(-0.00529388, -0.0334959, 0)
                                                        Node {
                                                            id: joint_374
                                                            objectName: "joint_374"
                                                            position: Qt.vector3d(-0.0050043, -0.0334956, 4.25747e-09)
                                                            Node {
                                                                id: joint_390
                                                                objectName: "joint_390"
                                                                position: Qt.vector3d(-0.0051934, -0.0334958, 4.25747e-09)
                                                                Node {
                                                                    id: joint_404
                                                                    objectName: "joint_404"
                                                                    position: Qt.vector3d(-0.00564129, -0.0334959, 8.51495e-09)
                                                                    Node {
                                                                        id: joint_417
                                                                        objectName: "joint_417"
                                                                        position: Qt.vector3d(-0.00612807, -0.0334958, 0)
                                                                        Node {
                                                                            id: joint_428
                                                                            objectName: "joint_428"
                                                                            position: Qt.vector3d(-0.00643366, -0.0334959, 4.25747e-09)
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_242
                                objectName: "joint_242"
                                position: Qt.vector3d(-0.226552, -0.0167862, 0.00556091)
                                Node {
                                    id: joint_262
                                    objectName: "joint_262"
                                    position: Qt.vector3d(-0.0205616, -0.0327736, 0.00129096)
                                    Node {
                                        id: joint_282
                                        objectName: "joint_282"
                                        position: Qt.vector3d(-0.0148723, -0.0328994, 0.00145404)
                                        Node {
                                            id: joint_302
                                            objectName: "joint_302"
                                            position: Qt.vector3d(-0.0106842, -0.0329892, 0.00163996)
                                            Node {
                                                id: joint_322
                                                objectName: "joint_322"
                                                position: Qt.vector3d(-0.00778804, -0.0330479, 0.00183446)
                                                Node {
                                                    id: joint_341
                                                    objectName: "joint_341"
                                                    position: Qt.vector3d(-0.0059746, -0.0330806, 0.00202328)
                                                    Node {
                                                        id: joint_358
                                                        objectName: "joint_358"
                                                        position: Qt.vector3d(-0.00503479, -0.0330921, 0.00219216)
                                                        Node {
                                                            id: joint_375
                                                            objectName: "joint_375"
                                                            position: Qt.vector3d(-0.00475935, -0.0330877, 0.00232684)
                                                            Node {
                                                                id: joint_391
                                                                objectName: "joint_391"
                                                                position: Qt.vector3d(-0.00493925, -0.0330721, 0.00241306)
                                                                Node {
                                                                    id: joint_405
                                                                    objectName: "joint_405"
                                                                    position: Qt.vector3d(-0.0053652, -0.0330503, 0.00243656)
                                                                    Node {
                                                                        id: joint_418
                                                                        objectName: "joint_418"
                                                                        position: Qt.vector3d(-0.00582811, -0.0330272, 0.00238308)
                                                                        Node {
                                                                            id: joint_429
                                                                            objectName: "joint_429"
                                                                            position: Qt.vector3d(-0.00611881, -0.0330079, 0.00223837)
                                                                        }
                                                                    }
                                                                }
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
                                id: joint_243
                                objectName: "joint_243"
                                position: Qt.vector3d(-0.192717, -0.0363282, 0.0572882)
                                Node {
                                    id: joint_263
                                    objectName: "joint_263"
                                    position: Qt.vector3d(-0.0174907, -0.0316514, 0.0026114)
                                    Node {
                                        id: joint_283
                                        objectName: "joint_283"
                                        position: Qt.vector3d(-0.0126512, -0.0317941, 0.00292964)
                                        Node {
                                            id: joint_303
                                            objectName: "joint_303"
                                            position: Qt.vector3d(-0.00908855, -0.0318959, 0.00328572)
                                            Node {
                                                id: joint_323
                                                objectName: "joint_323"
                                                position: Qt.vector3d(-0.0066249, -0.0319627, 0.00365347)
                                                Node {
                                                    id: joint_342
                                                    objectName: "joint_342"
                                                    position: Qt.vector3d(-0.0050823, -0.0319997, 0.00400669)
                                                    Node {
                                                        id: joint_359
                                                        objectName: "joint_359"
                                                        position: Qt.vector3d(-0.00428285, -0.0320128, 0.00431915)
                                                        Node {
                                                            id: joint_376
                                                            objectName: "joint_376"
                                                            position: Qt.vector3d(-0.00404855, -0.0320079, 0.0045647)
                                                            Node {
                                                                id: joint_392
                                                                objectName: "joint_392"
                                                                position: Qt.vector3d(-0.00420158, -0.0319901, 0.00471715)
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
                                id: joint_244
                                objectName: "joint_244"
                                position: Qt.vector3d(-0.140017, -0.0546232, 0.0976467)
                                Node {
                                    id: joint_264
                                    objectName: "joint_264"
                                    position: Qt.vector3d(-0.0127077, -0.0304431, 0.00376454)
                                    Node {
                                        id: joint_284
                                        objectName: "joint_284"
                                        position: Qt.vector3d(-0.00919163, -0.0305339, 0.00421132)
                                        Node {
                                            id: joint_304
                                            objectName: "joint_304"
                                            position: Qt.vector3d(-0.00660321, -0.030599, 0.0047041)
                                            Node {
                                                id: joint_324
                                                objectName: "joint_324"
                                                position: Qt.vector3d(-0.00481328, -0.0306416, 0.00520784)
                                                Node {
                                                    id: joint_343
                                                    objectName: "joint_343"
                                                    position: Qt.vector3d(-0.00369251, -0.0306651, 0.00568748)
                                                    Node {
                                                        id: joint_360
                                                        objectName: "joint_360"
                                                        position: Qt.vector3d(-0.00311167, -0.0306736, 0.00610799)
                                                        Node {
                                                            id: joint_377
                                                            objectName: "joint_377"
                                                            position: Qt.vector3d(-0.00294146, -0.0306702, 0.00643437)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_245
                                objectName: "joint_245"
                                position: Qt.vector3d(-0.0736113, -0.0676692, 0.123235)
                                Node {
                                    id: joint_265
                                    objectName: "joint_265"
                                    position: Qt.vector3d(-0.00668085, -0.0295189, 0.00455399)
                                    Node {
                                        id: joint_285
                                        objectName: "joint_285"
                                        position: Qt.vector3d(-0.00483234, -0.0295465, 0.00508583)
                                        Node {
                                            id: joint_305
                                            objectName: "joint_305"
                                            position: Qt.vector3d(-0.00347152, -0.0295661, 0.00566714)
                                            Node {
                                                id: joint_325
                                                objectName: "joint_325"
                                                position: Qt.vector3d(-0.00253049, -0.0295786, 0.00625747)
                                                Node {
                                                    id: joint_344
                                                    objectName: "joint_344"
                                                    position: Qt.vector3d(-0.00194126, -0.0295857, 0.00681642)
                                                    Node {
                                                        id: joint_361
                                                        objectName: "joint_361"
                                                        position: Qt.vector3d(-0.0016359, -0.0295883, 0.00730356)
                                                        Node {
                                                            id: joint_378
                                                            objectName: "joint_378"
                                                            position: Qt.vector3d(-0.00154641, -0.0295875, 0.00767849)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: joint_488
                                objectName: "joint_488"
                                position: Qt.vector3d(0.129377, -0.0378464, 0.108506)
                                Node {
                                    id: joint_489
                                    objectName: "joint_489"
                                    position: Qt.vector3d(-0.059598, 0.0230725, 0.0346776)
                                    Node {
                                        id: joint_497
                                        objectName: "joint_497"
                                        position: Qt.vector3d(-8.51495e-09, -4.08718e-07, 0)
                                    }
                                }
                                Node {
                                    id: joint_496
                                    objectName: "joint_496"
                                    position: Qt.vector3d(1.70299e-08, -4.08718e-07, 0)
                                }
                            }
                            Node {
                                id: joint_490
                                objectName: "joint_490"
                                position: Qt.vector3d(0.150995, -0.0391869, 0.102811)
                                Node {
                                    id: joint_498
                                    objectName: "joint_498"
                                    position: Qt.vector3d(5.10897e-08, 0, 0)
                                }
                            }
                            Node {
                                id: joint_491
                                objectName: "joint_491"
                                position: Qt.vector3d(0.131916, -0.0817852, 0.116817)
                                Node {
                                    id: joint_492
                                    objectName: "joint_492"
                                    position: Qt.vector3d(-0.0165028, -0.161606, 0.0114532)
                                    Node {
                                        id: joint_493
                                        objectName: "joint_493"
                                        position: Qt.vector3d(-0.0073502, -0.161064, -0.0131313)
                                        Node {
                                            id: joint_501
                                            objectName: "joint_501"
                                            position: Qt.vector3d(0, -4.08718e-07, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_500
                                        objectName: "joint_500"
                                        position: Qt.vector3d(0, -2.72478e-07, 0)
                                    }
                                }
                                Node {
                                    id: joint_499
                                    objectName: "joint_499"
                                    position: Qt.vector3d(-1.70299e-08, -4.08718e-07, 0)
                                }
                            }
                            Node {
                                id: joint_494
                                objectName: "joint_494"
                                position: Qt.vector3d(0.155573, -0.0812738, 0.109094)
                                Node {
                                    id: joint_495
                                    objectName: "joint_495"
                                    position: Qt.vector3d(0.0417546, -0.116445, 0.0139287)
                                    Node {
                                        id: joint_503
                                        objectName: "joint_503"
                                        position: Qt.vector3d(-3.40598e-08, 1.36239e-07, 0)
                                    }
                                }
                                Node {
                                    id: joint_502
                                    objectName: "joint_502"
                                    position: Qt.vector3d(-5.10897e-08, -5.44957e-07, 0)
                                }
                            }
                            Node {
                                id: joint_518
                                objectName: "joint_518"
                                position: Qt.vector3d(1.78571e-08, 0.00343405, -0.186588)
                            }
                        }
                        Node {
                            id: lower_spine
                            objectName: "lower_spine"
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
                                                position: Qt.vector3d(0.00220037, 0.302516, 0.11888)
                                                Node {
                                                    id: joint_155
                                                    objectName: "joint_155"
                                                    position: Qt.vector3d(0.0215026, -0.0345271, 0.0408678)
                                                    Node {
                                                        id: joint_551
                                                        objectName: "joint_551"
                                                        position: Qt.vector3d(0.00239202, -0.0893271, 0.0415528)
                                                        Node {
                                                            id: joint_634
                                                            objectName: "joint_634"
                                                            position: Qt.vector3d(4.25747e-09, -2.72478e-07, 8.51495e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_633
                                                        objectName: "joint_633"
                                                        position: Qt.vector3d(-2.12874e-09, -2.72478e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_156
                                                    objectName: "joint_156"
                                                    position: Qt.vector3d(-0.0205496, -0.0200517, 0.0352604)
                                                    Node {
                                                        id: joint_157
                                                        objectName: "joint_157"
                                                        position: Qt.vector3d(-0.00105014, -0.059864, 0.0442613)
                                                        Node {
                                                            id: joint_557
                                                            objectName: "joint_557"
                                                            position: Qt.vector3d(0.00893248, -0.0453856, 0.0096723)
                                                            Node {
                                                                id: joint_642
                                                                objectName: "joint_642"
                                                                position: Qt.vector3d(0, -2.72478e-07, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_558
                                                            objectName: "joint_558"
                                                            position: Qt.vector3d(0.0343063, -0.0370584, 0.0211017)
                                                            Node {
                                                                id: joint_559
                                                                objectName: "joint_559"
                                                                position: Qt.vector3d(0.0225657, -0.042135, -0.00191384)
                                                                Node {
                                                                    id: joint_644
                                                                    objectName: "joint_644"
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_643
                                                                objectName: "joint_643"
                                                                position: Qt.vector3d(4.25747e-09, -5.44957e-07, -3.40598e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_560
                                                            objectName: "joint_560"
                                                            position: Qt.vector3d(-0.0249777, -0.0302505, -0.00161528)
                                                            Node {
                                                                id: joint_561
                                                                objectName: "joint_561"
                                                                position: Qt.vector3d(0.0183334, -0.0547126, -0.00549115)
                                                                Node {
                                                                    id: joint_646
                                                                    objectName: "joint_646"
                                                                    position: Qt.vector3d(-4.25747e-09, 0, 0)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_645
                                                                objectName: "joint_645"
                                                                position: Qt.vector3d(4.25747e-09, 2.72478e-07, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_641
                                                            objectName: "joint_641"
                                                            position: Qt.vector3d(4.25747e-09, -2.72478e-07, -1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_640
                                                        objectName: "joint_640"
                                                        position: Qt.vector3d(4.25747e-09, 0, 8.51495e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_552
                                                    objectName: "joint_552"
                                                    position: Qt.vector3d(0.0672273, -0.0293168, 0.0292984)
                                                    Node {
                                                        id: joint_553
                                                        objectName: "joint_553"
                                                        position: Qt.vector3d(0.027354, -0.0583654, 0.0152318)
                                                        Node {
                                                            id: joint_554
                                                            objectName: "joint_554"
                                                            position: Qt.vector3d(0.00300568, -0.0646221, -0.00377642)
                                                            Node {
                                                                id: joint_637
                                                                objectName: "joint_637"
                                                                position: Qt.vector3d(0, -2.72478e-07, -8.51495e-09)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_636
                                                            objectName: "joint_636"
                                                            position: Qt.vector3d(-8.51495e-09, 5.44957e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_555
                                                        objectName: "joint_555"
                                                        position: Qt.vector3d(0.00637266, -0.0489657, 0.0388135)
                                                        Node {
                                                            id: joint_556
                                                            objectName: "joint_556"
                                                            position: Qt.vector3d(-0.00276212, -0.0701419, 0.00232133)
                                                            Node {
                                                                id: joint_639
                                                                objectName: "joint_639"
                                                                position: Qt.vector3d(0, -5.44957e-07, -1.70299e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_638
                                                            objectName: "joint_638"
                                                            position: Qt.vector3d(0, -8.17435e-07, -1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_635
                                                        objectName: "joint_635"
                                                        position: Qt.vector3d(0, -1.08991e-06, 8.51495e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_632
                                                    objectName: "joint_632"
                                                    position: Qt.vector3d(3.99138e-10, -2.72478e-07, -4.25747e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_158
                                                objectName: "joint_158"
                                                position: Qt.vector3d(-0.126591, 0.25326, 0.0845204)
                                                Node {
                                                    id: joint_577
                                                    objectName: "joint_577"
                                                    position: Qt.vector3d(-0.011953, -0.0903407, 0.00454498)
                                                    Node {
                                                        id: joint_578
                                                        objectName: "joint_578"
                                                        position: Qt.vector3d(0.0144651, -0.0846026, 0.0215521)
                                                        Node {
                                                            id: joint_579
                                                            objectName: "joint_579"
                                                            position: Qt.vector3d(0.0304854, -0.0397456, 0.0278525)
                                                            Node {
                                                                id: joint_665
                                                                objectName: "joint_665"
                                                                position: Qt.vector3d(0, -5.44957e-07, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_664
                                                            objectName: "joint_664"
                                                            position: Qt.vector3d(0, -5.44957e-07, -4.25747e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_580
                                                        objectName: "joint_580"
                                                        position: Qt.vector3d(-0.0141764, -0.0401075, -0.0627891)
                                                        Node {
                                                            id: joint_581
                                                            objectName: "joint_581"
                                                            position: Qt.vector3d(0.0278965, -0.0731599, 0.0275514)
                                                            Node {
                                                                id: joint_667
                                                                objectName: "joint_667"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_666
                                                            objectName: "joint_666"
                                                            position: Qt.vector3d(5.10897e-08, 0, -8.51495e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_582
                                                        objectName: "joint_582"
                                                        position: Qt.vector3d(0.0289533, -0.0718686, 0.0501206)
                                                        Node {
                                                            id: joint_668
                                                            objectName: "joint_668"
                                                            position: Qt.vector3d(0, -2.72478e-07, 8.51495e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_663
                                                        objectName: "joint_663"
                                                        position: Qt.vector3d(1.70299e-08, -5.44957e-07, -1.06437e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_599
                                                    objectName: "joint_599"
                                                    position: Qt.vector3d(0.016832, -0.088028, 0.0517263)
                                                    Node {
                                                        id: joint_685
                                                        objectName: "joint_685"
                                                        position: Qt.vector3d(8.51495e-09, -2.72478e-07, -1.27724e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_662
                                                    objectName: "joint_662"
                                                    position: Qt.vector3d(0, 5.44957e-07, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_173
                                                objectName: "joint_173"
                                                position: Qt.vector3d(2.27679e-07, 0.227183, -0.188797)
                                                Node {
                                                    id: joint_192
                                                    objectName: "joint_192"
                                                    position: Qt.vector3d(-0.0517107, 0.0120702, 0.00220524)
                                                    Node {
                                                        id: joint_193
                                                        objectName: "joint_193"
                                                        position: Qt.vector3d(-0.0873451, -0.100674, 0.00182308)
                                                        Node {
                                                            id: joint_199
                                                            objectName: "joint_199"
                                                            position: Qt.vector3d(0, 0, -3.40598e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_198
                                                        objectName: "joint_198"
                                                        position: Qt.vector3d(8.51495e-09, -2.72478e-07, 5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_194
                                                    objectName: "joint_194"
                                                    position: Qt.vector3d(0.0517112, 0.0120702, 0.00220503)
                                                    Node {
                                                        id: joint_195
                                                        objectName: "joint_195"
                                                        position: Qt.vector3d(0.0873454, -0.100674, 0.00182244)
                                                        Node {
                                                            id: joint_201
                                                            objectName: "joint_201"
                                                            position: Qt.vector3d(0, -2.72478e-07, -3.40598e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_200
                                                        objectName: "joint_200"
                                                        position: Qt.vector3d(-8.51495e-09, -2.72478e-07, -3.40598e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_196
                                                    objectName: "joint_196"
                                                    position: Qt.vector3d(5.35714e-07, 0.00696891, -0.00243957)
                                                    Node {
                                                        id: joint_197
                                                        objectName: "joint_197"
                                                        position: Qt.vector3d(-3.39286e-07, -0.163304, -0.0493568)
                                                        Node {
                                                            id: joint_203
                                                            objectName: "joint_203"
                                                            position: Qt.vector3d(0, -8.17435e-07, 3.40598e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_202
                                                        objectName: "joint_202"
                                                        position: Qt.vector3d(0, -2.72478e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_204
                                                    objectName: "joint_204"
                                                    position: Qt.vector3d(-0.0120169, -0.00816563, -0.0287536)
                                                    Node {
                                                        id: joint_205
                                                        objectName: "joint_205"
                                                        position: Qt.vector3d(-0.0334358, -0.113131, -0.0493626)
                                                        Node {
                                                            id: joint_206
                                                            objectName: "joint_206"
                                                            position: Qt.vector3d(-0.0458509, -0.178464, -0.0375434)
                                                            Node {
                                                                id: joint_212
                                                                objectName: "joint_212"
                                                                position: Qt.vector3d(0, 2.72478e-07, -3.40598e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_211
                                                            objectName: "joint_211"
                                                            position: Qt.vector3d(-8.51495e-09, 5.44957e-07, -3.40598e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_210
                                                        objectName: "joint_210"
                                                        position: Qt.vector3d(-1.06437e-09, 0, 3.40598e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_207
                                                    objectName: "joint_207"
                                                    position: Qt.vector3d(0.0120168, -0.0081659, -0.0287531)
                                                    Node {
                                                        id: joint_208
                                                        objectName: "joint_208"
                                                        position: Qt.vector3d(0.0334359, -0.11313, -0.0493632)
                                                        Node {
                                                            id: joint_209
                                                            objectName: "joint_209"
                                                            position: Qt.vector3d(0.045851, -0.178464, -0.0375437)
                                                            Node {
                                                                id: joint_215
                                                                objectName: "joint_215"
                                                                position: Qt.vector3d(0, 2.72478e-07, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_214
                                                            objectName: "joint_214"
                                                            position: Qt.vector3d(-4.25747e-09, 5.44957e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_213
                                                        objectName: "joint_213"
                                                        position: Qt.vector3d(0, 2.72478e-07, 6.81196e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_216
                                                    objectName: "joint_216"
                                                    position: Qt.vector3d(2.32143e-07, -0.0512761, -0.105308)
                                                    Node {
                                                        id: joint_220
                                                        objectName: "joint_220"
                                                        position: Qt.vector3d(2.14285e-07, -0.134206, -0.00182203)
                                                        Node {
                                                            id: joint_225
                                                            objectName: "joint_225"
                                                            position: Qt.vector3d(-6.49639e-14, -5.44957e-07, 3.40598e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_221
                                                        objectName: "joint_221"
                                                    }
                                                }
                                                Node {
                                                    id: joint_217
                                                    objectName: "joint_217"
                                                    position: Qt.vector3d(2.67857e-07, 0.0131081, -0.0336247)
                                                    Node {
                                                        id: joint_218
                                                        objectName: "joint_218"
                                                        position: Qt.vector3d(-2.85714e-07, -0.012185, -0.00685998)
                                                        Node {
                                                            id: joint_219
                                                            objectName: "joint_219"
                                                            position: Qt.vector3d(4.28571e-07, -0.0283258, -0.0232517)
                                                            Node {
                                                                id: joint_224
                                                                objectName: "joint_224"
                                                                position: Qt.vector3d(0, -2.72478e-07, 6.81196e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_223
                                                            objectName: "joint_223"
                                                            position: Qt.vector3d(-8.12049e-15, -2.72478e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_222
                                                        objectName: "joint_222"
                                                        position: Qt.vector3d(0, 5.44957e-07, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_181
                                                objectName: "joint_181"
                                                position: Qt.vector3d(-0.102515, 0.0462172, 0.0195747)
                                                Node {
                                                    id: joint_190
                                                    objectName: "joint_190"
                                                }
                                            }
                                            Node {
                                                id: joint_516
                                                objectName: "joint_516"
                                                position: Qt.vector3d(2.99107e-07, 0.00635038, 0.131662)
                                            }
                                            Node {
                                                id: joint_517
                                                objectName: "joint_517"
                                                position: Qt.vector3d(2.99107e-07, 0.014704, 0.132904)
                                            }
                                            Node {
                                                id: joint_519
                                                objectName: "joint_519"
                                                position: Qt.vector3d(1.20536e-07, 0.256585, -0.105376)
                                                Node {
                                                    id: joint_520
                                                    objectName: "joint_520"
                                                    position: Qt.vector3d(-5.35714e-08, -0.189682, -0.0309465)
                                                    Node {
                                                        id: joint_521
                                                        objectName: "joint_521"
                                                        position: Qt.vector3d(0.0560028, -0.149345, 0.00277558)
                                                        Node {
                                                            id: joint_522
                                                            objectName: "joint_522"
                                                            position: Qt.vector3d(0.0139114, -0.0920767, -0.0096323)
                                                            Node {
                                                                id: joint_603
                                                                objectName: "joint_603"
                                                                position: Qt.vector3d(0, 0, 5.10897e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_523
                                                            objectName: "joint_523"
                                                            position: Qt.vector3d(-0.0312829, -0.0942767, -0.02647)
                                                            Node {
                                                                id: joint_604
                                                                objectName: "joint_604"
                                                                position: Qt.vector3d(0, 2.72478e-07, 5.10897e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_524
                                                            objectName: "joint_524"
                                                            position: Qt.vector3d(0.0376794, -0.0796146, 0.0179972)
                                                            Node {
                                                                id: joint_605
                                                                objectName: "joint_605"
                                                                position: Qt.vector3d(0, -2.72478e-07, -1.70299e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_602
                                                            objectName: "joint_602"
                                                            position: Qt.vector3d(4.25747e-09, -5.44957e-07, 3.40598e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_525
                                                        objectName: "joint_525"
                                                        position: Qt.vector3d(-0.0419392, -0.140254, -0.00760233)
                                                        Node {
                                                            id: joint_526
                                                            objectName: "joint_526"
                                                            position: Qt.vector3d(-0.00865682, -0.0812517, -0.000778454)
                                                            Node {
                                                                id: joint_527
                                                                objectName: "joint_527"
                                                                position: Qt.vector3d(-0.0394298, -0.0496592, -0.0321889)
                                                                Node {
                                                                    id: joint_608
                                                                    objectName: "joint_608"
                                                                    position: Qt.vector3d(0, 5.44957e-07, 6.81196e-08)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_607
                                                                objectName: "joint_607"
                                                                position: Qt.vector3d(0, -2.72478e-07, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_528
                                                            objectName: "joint_528"
                                                            position: Qt.vector3d(-0.0484833, -0.07061, 0.0284752)
                                                            Node {
                                                                id: joint_609
                                                                objectName: "joint_609"
                                                                position: Qt.vector3d(-8.51495e-09, -2.72478e-07, 6.81196e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_529
                                                            objectName: "joint_529"
                                                            position: Qt.vector3d(0.0498114, -0.0987102, -0.0260041)
                                                            Node {
                                                                id: joint_610
                                                                objectName: "joint_610"
                                                                position: Qt.vector3d(0, -5.44957e-07, 1.70299e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_606
                                                            objectName: "joint_606"
                                                            position: Qt.vector3d(-8.51495e-09, -5.44957e-07, -3.40598e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_545
                                                        objectName: "joint_545"
                                                        position: Qt.vector3d(-0.147896, -0.0145076, 0.0539075)
                                                        Node {
                                                            id: joint_626
                                                            objectName: "joint_626"
                                                            position: Qt.vector3d(-5.10897e-08, 0, -1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_601
                                                        objectName: "joint_601"
                                                        position: Qt.vector3d(-8.12049e-15, 0, 5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_530
                                                    objectName: "joint_530"
                                                    position: Qt.vector3d(0.142023, -0.103639, -0.03356)
                                                    Node {
                                                        id: joint_531
                                                        objectName: "joint_531"
                                                        position: Qt.vector3d(-0.00806677, -0.116022, -0.0125691)
                                                        Node {
                                                            id: joint_612
                                                            objectName: "joint_612"
                                                            position: Qt.vector3d(0, 0, -5.10897e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_611
                                                        objectName: "joint_611"
                                                        position: Qt.vector3d(0, -5.44957e-07, -5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_532
                                                    objectName: "joint_532"
                                                    position: Qt.vector3d(0.0702686, -0.102093, -0.0923689)
                                                    Node {
                                                        id: joint_533
                                                        objectName: "joint_533"
                                                        position: Qt.vector3d(0.000522226, -0.0874132, 0.00111221)
                                                        Node {
                                                            id: joint_534
                                                            objectName: "joint_534"
                                                            position: Qt.vector3d(-0.0156741, -0.0801675, 0.0157984)
                                                            Node {
                                                                id: joint_615
                                                                objectName: "joint_615"
                                                                position: Qt.vector3d(8.51495e-09, -5.44957e-07, -1.70299e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_614
                                                            objectName: "joint_614"
                                                            position: Qt.vector3d(0, 5.44957e-07, 8.51495e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_535
                                                        objectName: "joint_535"
                                                        position: Qt.vector3d(-0.0221995, -0.0757321, -0.0216236)
                                                        Node {
                                                            id: joint_536
                                                            objectName: "joint_536"
                                                            position: Qt.vector3d(-0.0326118, -0.113315, 0.00786751)
                                                            Node {
                                                                id: joint_617
                                                                objectName: "joint_617"
                                                                position: Qt.vector3d(3.19311e-09, 2.72478e-07, 1.02179e-07)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_616
                                                            objectName: "joint_616"
                                                            position: Qt.vector3d(-8.51495e-09, -8.17435e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_613
                                                        objectName: "joint_613"
                                                    }
                                                }
                                                Node {
                                                    id: joint_537
                                                    objectName: "joint_537"
                                                    position: Qt.vector3d(-0.0835814, -0.11328, -0.0825305)
                                                    Node {
                                                        id: joint_538
                                                        objectName: "joint_538"
                                                        position: Qt.vector3d(0.0249408, -0.112819, 0.0028913)
                                                        Node {
                                                            id: joint_539
                                                            objectName: "joint_539"
                                                            position: Qt.vector3d(0.0393903, -0.0988584, 0.0176956)
                                                            Node {
                                                                id: joint_620
                                                                objectName: "joint_620"
                                                                position: Qt.vector3d(-6.38621e-09, 5.44957e-07, -3.40598e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_619
                                                            objectName: "joint_619"
                                                            position: Qt.vector3d(-4.25747e-09, 5.44957e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_540
                                                        objectName: "joint_540"
                                                        position: Qt.vector3d(0.0362234, -0.0249631, -0.0279823)
                                                        Node {
                                                            id: joint_541
                                                            objectName: "joint_541"
                                                            position: Qt.vector3d(0.0365577, -0.106892, 0.00324777)
                                                            Node {
                                                                id: joint_622
                                                                objectName: "joint_622"
                                                                position: Qt.vector3d(0, 2.72478e-07, -3.40598e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_621
                                                            objectName: "joint_621"
                                                            position: Qt.vector3d(-4.25747e-09, 0, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_618
                                                        objectName: "joint_618"
                                                        position: Qt.vector3d(8.51495e-09, -2.72478e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_542
                                                    objectName: "joint_542"
                                                    position: Qt.vector3d(-0.142201, -0.116632, -0.0366007)
                                                    Node {
                                                        id: joint_543
                                                        objectName: "joint_543"
                                                        position: Qt.vector3d(0.0132287, -0.114383, -0.00645179)
                                                        Node {
                                                            id: joint_544
                                                            objectName: "joint_544"
                                                            position: Qt.vector3d(0.027496, -0.0346391, -0.0180287)
                                                            Node {
                                                                id: joint_625
                                                                objectName: "joint_625"
                                                                position: Qt.vector3d(0, -5.44957e-07, -1.70299e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_624
                                                            objectName: "joint_624"
                                                            position: Qt.vector3d(0, 2.72478e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_623
                                                        objectName: "joint_623"
                                                        position: Qt.vector3d(2.55448e-08, 8.17435e-07, 5.10897e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_600
                                                    objectName: "joint_600"
                                                    position: Qt.vector3d(6.09037e-15, -2.72478e-07, -6.81196e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_546
                                                objectName: "joint_546"
                                                position: Qt.vector3d(3.16964e-07, -0.00956808, -0.0966429)
                                                Node {
                                                    id: joint_547
                                                    objectName: "joint_547"
                                                    position: Qt.vector3d(-1.78571e-08, -0.0788274, 0.00160095)
                                                    Node {
                                                        id: joint_548
                                                        objectName: "joint_548"
                                                        position: Qt.vector3d(0.00603784, -0.0796841, -0.0105261)
                                                        Node {
                                                            id: joint_629
                                                            objectName: "joint_629"
                                                            position: Qt.vector3d(0, 0, 5.10897e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_549
                                                        objectName: "joint_549"
                                                        position: Qt.vector3d(-0.0399551, -0.0538066, -0.00348197)
                                                        Node {
                                                            id: joint_630
                                                            objectName: "joint_630"
                                                            position: Qt.vector3d(4.25747e-09, -5.44957e-07, 5.10897e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_550
                                                        objectName: "joint_550"
                                                        position: Qt.vector3d(0.0517513, -0.0730433, -0.0135068)
                                                        Node {
                                                            id: joint_631
                                                            objectName: "joint_631"
                                                            position: Qt.vector3d(0, 5.44957e-07, 1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_628
                                                        objectName: "joint_628"
                                                        position: Qt.vector3d(0, 2.72478e-07, -6.81196e-08)
                                                    }
                                                }
                                                Node {
                                                    id: joint_627
                                                    objectName: "joint_627"
                                                    position: Qt.vector3d(0, -2.72478e-07, 3.40598e-08)
                                                }
                                            }
                                            Node {
                                                id: joint_562
                                                objectName: "joint_562"
                                                position: Qt.vector3d(0.126, 0.258044, 0.0835349)
                                                Node {
                                                    id: joint_563
                                                    objectName: "joint_563"
                                                    position: Qt.vector3d(0.0240357, -0.101731, -0.00367473)
                                                    Node {
                                                        id: joint_564
                                                        objectName: "joint_564"
                                                        position: Qt.vector3d(-0.0172937, -0.0955094, 0.0104899)
                                                        Node {
                                                            id: joint_565
                                                            objectName: "joint_565"
                                                            position: Qt.vector3d(-0.0412817, -0.0555943, 0.0254075)
                                                            Node {
                                                                id: joint_650
                                                                objectName: "joint_650"
                                                                position: Qt.vector3d(0, -2.72478e-07, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_649
                                                            objectName: "joint_649"
                                                            position: Qt.vector3d(8.51495e-09, -2.72478e-07, -1.06437e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_566
                                                        objectName: "joint_566"
                                                        position: Qt.vector3d(-0.0320398, -0.0715013, 0.0475516)
                                                        Node {
                                                            id: joint_651
                                                            objectName: "joint_651"
                                                            position: Qt.vector3d(0, 2.72478e-07, -4.25747e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_648
                                                        objectName: "joint_648"
                                                        position: Qt.vector3d(3.40598e-08, 2.72478e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_567
                                                    objectName: "joint_567"
                                                    position: Qt.vector3d(0.0298993, -0.0581804, -0.0635343)
                                                    Node {
                                                        id: joint_568
                                                        objectName: "joint_568"
                                                        position: Qt.vector3d(0.00687788, -0.108435, -0.0112902)
                                                        Node {
                                                            id: joint_569
                                                            objectName: "joint_569"
                                                            position: Qt.vector3d(-0.0287385, -0.0879893, 0.0238869)
                                                            Node {
                                                                id: joint_570
                                                                objectName: "joint_570"
                                                                position: Qt.vector3d(-0.0438267, -0.0327587, 0.0441342)
                                                                Node {
                                                                    id: joint_655
                                                                    objectName: "joint_655"
                                                                    position: Qt.vector3d(0, 5.44957e-07, 0)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_654
                                                                objectName: "joint_654"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_571
                                                            objectName: "joint_571"
                                                            position: Qt.vector3d(-0.0149214, -0.103579, 0.000810874)
                                                            Node {
                                                                id: joint_656
                                                                objectName: "joint_656"
                                                                position: Qt.vector3d(3.40598e-08, 0, -4.25747e-09)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_653
                                                            objectName: "joint_653"
                                                            position: Qt.vector3d(-6.81196e-08, -2.72478e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_652
                                                        objectName: "joint_652"
                                                        position: Qt.vector3d(-3.40598e-08, 5.44957e-07, 8.51495e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_647
                                                    objectName: "joint_647"
                                                    position: Qt.vector3d(0, 2.72478e-07, -1.06437e-09)
                                                }
                                            }
                                            Node {
                                                id: joint_572
                                                objectName: "joint_572"
                                                position: Qt.vector3d(0.172897, 0.14152, -0.0592831)
                                                Node {
                                                    id: joint_573
                                                    objectName: "joint_573"
                                                    position: Qt.vector3d(-0.0155572, -0.12554, 0.00737146)
                                                    Node {
                                                        id: joint_574
                                                        objectName: "joint_574"
                                                        position: Qt.vector3d(-0.0598451, -0.0770419, 0.0647765)
                                                        Node {
                                                            id: joint_659
                                                            objectName: "joint_659"
                                                            position: Qt.vector3d(8.51495e-09, -5.44957e-07, -4.25747e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_658
                                                        objectName: "joint_658"
                                                        position: Qt.vector3d(5.10897e-08, 2.72478e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_575
                                                    objectName: "joint_575"
                                                    position: Qt.vector3d(0.0268743, -0.0380445, 0.00273403)
                                                    Node {
                                                        id: joint_576
                                                        objectName: "joint_576"
                                                        position: Qt.vector3d(0.00524705, -0.109546, -0.000911977)
                                                        Node {
                                                            id: joint_661
                                                            objectName: "joint_661"
                                                            position: Qt.vector3d(-1.70299e-08, -5.44957e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_660
                                                        objectName: "joint_660"
                                                        position: Qt.vector3d(3.40598e-08, -5.44957e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_657
                                                    objectName: "joint_657"
                                                    position: Qt.vector3d(1.70299e-08, 5.44957e-07, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_583
                                                objectName: "joint_583"
                                                position: Qt.vector3d(-0.141094, 0.243761, -0.0330515)
                                                Node {
                                                    id: joint_584
                                                    objectName: "joint_584"
                                                    position: Qt.vector3d(-0.0280322, -0.10645, -0.0300999)
                                                    Node {
                                                        id: joint_585
                                                        objectName: "joint_585"
                                                        position: Qt.vector3d(0.00501909, -0.0971443, 0.0215508)
                                                        Node {
                                                            id: joint_586
                                                            objectName: "joint_586"
                                                            position: Qt.vector3d(0.0412613, -0.053669, 0.0719274)
                                                            Node {
                                                                id: joint_672
                                                                objectName: "joint_672"
                                                                position: Qt.vector3d(-8.51495e-09, -2.72478e-07, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_587
                                                            objectName: "joint_587"
                                                            position: Qt.vector3d(0.0393187, -0.0739809, 0.0570153)
                                                            Node {
                                                                id: joint_673
                                                                objectName: "joint_673"
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_588
                                                            objectName: "joint_588"
                                                            position: Qt.vector3d(0.0160758, -0.0523385, -0.000952653)
                                                            Node {
                                                                id: joint_589
                                                                objectName: "joint_589"
                                                                position: Qt.vector3d(0.0526741, -0.0585442, 0.0690652)
                                                                Node {
                                                                    id: joint_675
                                                                    objectName: "joint_675"
                                                                    position: Qt.vector3d(0, 2.72478e-07, 0)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_674
                                                                objectName: "joint_674"
                                                                position: Qt.vector3d(-3.40598e-08, 5.44957e-07, 0)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_671
                                                            objectName: "joint_671"
                                                            position: Qt.vector3d(1.70299e-08, 2.72478e-07, 8.51495e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_670
                                                        objectName: "joint_670"
                                                        position: Qt.vector3d(-3.40598e-08, 5.44957e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_590
                                                    objectName: "joint_590"
                                                    position: Qt.vector3d(-0.0300906, -0.0409167, -0.00418672)
                                                    Node {
                                                        id: joint_591
                                                        objectName: "joint_591"
                                                        position: Qt.vector3d(-0.0279897, -0.0926394, -0.0427064)
                                                        Node {
                                                            id: joint_592
                                                            objectName: "joint_592"
                                                            position: Qt.vector3d(-0.00520422, -0.109459, -0.0178368)
                                                            Node {
                                                                id: joint_678
                                                                objectName: "joint_678"
                                                                position: Qt.vector3d(-1.70299e-08, -8.17435e-07, 6.81196e-08)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_677
                                                            objectName: "joint_677"
                                                            position: Qt.vector3d(6.81196e-08, 0, -1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_676
                                                        objectName: "joint_676"
                                                        position: Qt.vector3d(5.10897e-08, 5.44957e-07, 0)
                                                    }
                                                }
                                                Node {
                                                    id: joint_669
                                                    objectName: "joint_669"
                                                    position: Qt.vector3d(0, -5.44957e-07, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_593
                                                objectName: "joint_593"
                                                position: Qt.vector3d(0.0123633, 0.345325, 0.11591)
                                                Node {
                                                    id: joint_594
                                                    objectName: "joint_594"
                                                    position: Qt.vector3d(0.0351367, -0.0379464, 0.0856024)
                                                    Node {
                                                        id: joint_595
                                                        objectName: "joint_595"
                                                        position: Qt.vector3d(0.0160519, -0.0873574, 0.0482355)
                                                        Node {
                                                            id: joint_681
                                                            objectName: "joint_681"
                                                            position: Qt.vector3d(0, 2.72478e-07, -1.70299e-08)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_680
                                                        objectName: "joint_680"
                                                        position: Qt.vector3d(0, 5.44957e-07, -8.51495e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_679
                                                    objectName: "joint_679"
                                                    position: Qt.vector3d(1.06437e-09, -2.72478e-07, 0)
                                                }
                                            }
                                            Node {
                                                id: joint_596
                                                objectName: "joint_596"
                                                position: Qt.vector3d(-0.0214646, 0.341451, 0.112702)
                                                Node {
                                                    id: joint_597
                                                    objectName: "joint_597"
                                                    position: Qt.vector3d(-0.0499332, -0.0575316, 0.0513333)
                                                    Node {
                                                        id: joint_598
                                                        objectName: "joint_598"
                                                        position: Qt.vector3d(-0.0224546, -0.0826086, 0.0163423)
                                                        Node {
                                                            id: joint_684
                                                            objectName: "joint_684"
                                                            position: Qt.vector3d(0, -5.44957e-07, -8.51495e-09)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_683
                                                        objectName: "joint_683"
                                                        position: Qt.vector3d(-4.25747e-09, -8.17435e-07, -8.51495e-09)
                                                    }
                                                }
                                                Node {
                                                    id: joint_682
                                                    objectName: "joint_682"
                                                    position: Qt.vector3d(0, 2.72478e-07, -8.51495e-09)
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
                                            id: clavicle_l
                                            objectName: "clavicle_l"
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
                                                        position: Qt.vector3d(0.188476, -0.141731, -0.00417659)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.125651, -0.0944872, -0.00443689)
                                                            Node {
                                                                id: joint_037
                                                                objectName: "joint_037"
                                                                position: Qt.vector3d(0.182525, -0.137274, 0.00699297)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.121684, -0.0915154, 0.00466199)
                                                                    Node {
                                                                        id: thumb_base_l
                                                                        objectName: "thumb_base_l"
                                                                        position: Qt.vector3d(0.00871951, -0.0182116, 0.0222403)
                                                                        Node {
                                                                            id: thumb_middle_l
                                                                            objectName: "thumb_middle_l"
                                                                            position: Qt.vector3d(0.0327575, -0.0413756, 0.0336155)
                                                                            Node {
                                                                                id: thumb_tip_l
                                                                                objectName: "thumb_tip_l"
                                                                                position: Qt.vector3d(0.0250876, -0.0283214, 0.026109)
                                                                                Node {
                                                                                    id: joint_506
                                                                                    objectName: "joint_506"
                                                                                    position: Qt.vector3d(0.0250876, -0.0283218, 0.026109)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.106412, -0.0645872, 0.0328779)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0402098, -0.0344373, -0.00259539)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0285085, -0.0185956, -0.00189552)
                                                                                Node {
                                                                                    id: joint_507
                                                                                    objectName: "joint_507"
                                                                                    position: Qt.vector3d(0.0285083, -0.0185956, -0.0018955)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.109628, -0.0630929, 0.00585066)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0402152, -0.0346428, -0.00133188)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0351459, -0.022196, -0.000986159)
                                                                                Node {
                                                                                    id: joint_508
                                                                                    objectName: "joint_508"
                                                                                    position: Qt.vector3d(0.0351459, -0.0221945, -0.000986159)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.101115, -0.06469, -0.0201138)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0386485, -0.0333529, -0.000941711)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0324783, -0.0193585, -0.000563673)
                                                                                Node {
                                                                                    id: joint_509
                                                                                    objectName: "joint_509"
                                                                                    position: Qt.vector3d(0.0324784, -0.0193588, -0.000563656)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0835746, -0.067696, -0.0418951)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0342592, -0.0305482, -0.00083329)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0194723, -0.0135716, -0.000383369)
                                                                                Node {
                                                                                    id: joint_510
                                                                                    objectName: "joint_510"
                                                                                    position: Qt.vector3d(0.0194722, -0.0135717, -0.000383369)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_504
                                                                        objectName: "joint_504"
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
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.125651, -0.0944876, -0.00443689)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_033
                                                        objectName: "joint_033"
                                                        position: Qt.vector3d(0.100521, -0.0755899, -0.00222752)
                                                    }
                                                    Node {
                                                        id: joint_034
                                                        objectName: "joint_034"
                                                        position: Qt.vector3d(0.163346, -0.122834, -0.00361971)
                                                    }
                                                    Node {
                                                        id: joint_035
                                                        objectName: "joint_035"
                                                        position: Qt.vector3d(0.226172, -0.170077, -0.00501191)
                                                    }
                                                    Node {
                                                        id: joint_178
                                                        objectName: "joint_178"
                                                        position: Qt.vector3d(0.126842, -0.0477377, -0.0193478)
                                                        Node {
                                                            id: joint_187
                                                            objectName: "joint_187"
                                                            position: Qt.vector3d(3.40598e-08, 5.44957e-07, 0)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_179
                                                        objectName: "joint_179"
                                                        position: Qt.vector3d(0.13192, -0.0511161, -0.00197305)
                                                        Node {
                                                            id: joint_180
                                                            objectName: "joint_180"
                                                            position: Qt.vector3d(0.0662325, -0.0652558, 0.051558)
                                                            Node {
                                                                id: joint_189
                                                                objectName: "joint_189"
                                                                position: Qt.vector3d(-6.81196e-08, 5.44957e-07, 4.25747e-09)
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_188
                                                            objectName: "joint_188"
                                                            position: Qt.vector3d(-6.81196e-08, 2.72478e-07, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_108
                                                objectName: "joint_108"
                                                position: Qt.vector3d(0.161802, -0.0415925, -0.00353983)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_057
                                        objectName: "joint_057"
                                        position: Qt.vector3d(-0.0217686, 0.315163, -0.103704)
                                        Node {
                                            id: clavicle_r
                                            objectName: "clavicle_r"
                                            Node {
                                                id: joint_059
                                                objectName: "joint_059"
                                                position: Qt.vector3d(-0.161802, -0.0415925, -0.0035398)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_062
                                                        objectName: "joint_062"
                                                        position: Qt.vector3d(-0.188476, -0.141731, -0.00222351)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.125651, -0.0944872, -0.00638998)
                                                            Node {
                                                                id: joint_067
                                                                objectName: "joint_067"
                                                                position: Qt.vector3d(-0.182525, -0.137274, 0.00699297)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.121684, -0.0915154, 0.00466199)
                                                                    Node {
                                                                        id: thumb_base_r
                                                                        objectName: "thumb_base_r"
                                                                        position: Qt.vector3d(-0.00871979, -0.0182116, 0.0222411)
                                                                        Node {
                                                                            id: thumb_middle_r
                                                                            objectName: "thumb_middle_r"
                                                                            position: Qt.vector3d(-0.0327574, -0.0413756, 0.0336156)
                                                                            Node {
                                                                                id: thumb_tip_r
                                                                                objectName: "thumb_tip_r"
                                                                                position: Qt.vector3d(-0.0250874, -0.0283214, 0.026109)
                                                                                Node {
                                                                                    id: joint_511
                                                                                    objectName: "joint_511"
                                                                                    position: Qt.vector3d(-0.0250874, -0.0283218, 0.026109)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_r
                                                                        objectName: "index_base_r"
                                                                        position: Qt.vector3d(-0.106412, -0.0645872, 0.032879)
                                                                        Node {
                                                                            id: index_middle_r
                                                                            objectName: "index_middle_r"
                                                                            position: Qt.vector3d(-0.0402099, -0.0344373, -0.00259533)
                                                                            Node {
                                                                                id: index_tip_r
                                                                                objectName: "index_tip_r"
                                                                                position: Qt.vector3d(-0.0285084, -0.0185956, -0.00189541)
                                                                                Node {
                                                                                    id: joint_512
                                                                                    objectName: "joint_512"
                                                                                    position: Qt.vector3d(-0.0285084, -0.0185956, -0.00189542)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_r
                                                                        objectName: "middle_base_r"
                                                                        position: Qt.vector3d(-0.109628, -0.0630943, 0.00585177)
                                                                        Node {
                                                                            id: middle_middle_r
                                                                            objectName: "middle_middle_r"
                                                                            position: Qt.vector3d(-0.0402151, -0.0346429, -0.00133182)
                                                                            Node {
                                                                                id: middle_tip_r
                                                                                objectName: "middle_tip_r"
                                                                                position: Qt.vector3d(-0.0351458, -0.0221945, -0.000986057)
                                                                                Node {
                                                                                    id: joint_513
                                                                                    objectName: "joint_513"
                                                                                    position: Qt.vector3d(-0.0351459, -0.0221945, -0.000986065)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_r
                                                                        objectName: "ring_base_r"
                                                                        position: Qt.vector3d(-0.101116, -0.06469, -0.0201127)
                                                                        Node {
                                                                            id: ring_middle_r
                                                                            objectName: "ring_middle_r"
                                                                            position: Qt.vector3d(-0.0386487, -0.0333529, -0.000941566)
                                                                            Node {
                                                                                id: ring_tip_r
                                                                                objectName: "ring_tip_r"
                                                                                position: Qt.vector3d(-0.0324783, -0.0193585, -0.000563596)
                                                                                Node {
                                                                                    id: joint_514
                                                                                    objectName: "joint_514"
                                                                                    position: Qt.vector3d(-0.0324783, -0.0193588, -0.000563622)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_r
                                                                        objectName: "pinky_base_r"
                                                                        position: Qt.vector3d(-0.0835749, -0.067696, -0.0418941)
                                                                        Node {
                                                                            id: pinky_middle_r
                                                                            objectName: "pinky_middle_r"
                                                                            position: Qt.vector3d(-0.0342593, -0.0305482, -0.000833188)
                                                                            Node {
                                                                                id: pinky_tip_r
                                                                                objectName: "pinky_tip_r"
                                                                                position: Qt.vector3d(-0.0194721, -0.0135716, -0.00038336)
                                                                                Node {
                                                                                    id: joint_515
                                                                                    objectName: "joint_515"
                                                                                    position: Qt.vector3d(-0.0194722, -0.0135717, -0.0003833)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_505
                                                                        objectName: "joint_505"
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(-0.0973467, -0.0732125, 0.00372958)
                                                            }
                                                            Node {
                                                                id: joint_069
                                                                objectName: "joint_069"
                                                                position: Qt.vector3d(-0.158189, -0.11897, 0.00606057)
                                                            }
                                                            Node {
                                                                id: joint_070
                                                                objectName: "joint_070"
                                                                position: Qt.vector3d(-0.21903, -0.164728, 0.00839157)
                                                            }
                                                            Node {
                                                                id: joint_073
                                                                objectName: "joint_073"
                                                                position: Qt.vector3d(-0.304209, -0.228789, 0.011655)
                                                            }
                                                            Node {
                                                                id: joint_159
                                                                objectName: "joint_159"
                                                                position: Qt.vector3d(-0.257529, -0.197239, 0.0093662)
                                                            }
                                                            Node {
                                                                id: joint_160
                                                                objectName: "joint_160"
                                                                position: Qt.vector3d(-0.271933, -0.211879, 0.00936616)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.125651, -0.0944876, -0.00638998)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_063
                                                        objectName: "joint_063"
                                                        position: Qt.vector3d(-0.100521, -0.0755899, -0.00118588)
                                                    }
                                                    Node {
                                                        id: joint_064
                                                        objectName: "joint_064"
                                                        position: Qt.vector3d(-0.163346, -0.122834, -0.00192705)
                                                    }
                                                    Node {
                                                        id: joint_065
                                                        objectName: "joint_065"
                                                        position: Qt.vector3d(-0.226172, -0.170077, -0.00266822)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_109
                                                objectName: "joint_109"
                                                position: Qt.vector3d(-0.161802, -0.0415925, -0.00353983)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_087
                                        objectName: "joint_087"
                                        position: Qt.vector3d(1.26722e-07, 0.107062, -0.0463001)
                                        Node {
                                            id: joint_088
                                            objectName: "joint_088"
                                            position: Qt.vector3d(0.102586, 0.0728103, 0.0933951)
                                        }
                                        Node {
                                            id: joint_091
                                            objectName: "joint_091"
                                            position: Qt.vector3d(0.106767, -0.0715107, 0.0802604)
                                            Node {
                                                id: joint_092
                                                objectName: "joint_092"
                                                position: Qt.vector3d(0.0149609, 0.01004, 0.178342)
                                            }
                                        }
                                        Node {
                                            id: joint_093
                                            objectName: "joint_093"
                                            position: Qt.vector3d(-0.102586, 0.0728103, 0.0933951)
                                        }
                                        Node {
                                            id: joint_096
                                            objectName: "joint_096"
                                            position: Qt.vector3d(-0.106767, -0.0715107, 0.0802604)
                                            Node {
                                                id: joint_097
                                                objectName: "joint_097"
                                                position: Qt.vector3d(-0.014961, 0.01004, 0.178342)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_089
                                        objectName: "joint_089"
                                        position: Qt.vector3d(0.128806, 0.17926, 0.156818)
                                        Node {
                                            id: joint_090
                                            objectName: "joint_090"
                                            position: Qt.vector3d(-0.00752066, -0.133657, 0.0563733)
                                        }
                                        Node {
                                            id: joint_098
                                            objectName: "joint_098"
                                            position: Qt.vector3d(-0.0563589, -0.0726628, -0.12948)
                                            Node {
                                                id: joint_163
                                                objectName: "joint_163"
                                                position: Qt.vector3d(-0.00219273, 0.110274, 0.0955502)
                                                Node {
                                                    id: joint_169
                                                    objectName: "joint_169"
                                                }
                                            }
                                            Node {
                                                id: joint_164
                                                objectName: "joint_164"
                                                position: Qt.vector3d(0.0125095, 0.0313843, 0.178648)
                                                Node {
                                                    id: joint_170
                                                    objectName: "joint_170"
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_094
                                        objectName: "joint_094"
                                        position: Qt.vector3d(-0.128806, 0.17926, 0.156818)
                                        Node {
                                            id: joint_095
                                            objectName: "joint_095"
                                            position: Qt.vector3d(0.00752063, -0.133657, 0.0563733)
                                        }
                                        Node {
                                            id: joint_099
                                            objectName: "joint_099"
                                            position: Qt.vector3d(0.0563589, -0.0726628, -0.12948)
                                            Node {
                                                id: joint_165
                                                objectName: "joint_165"
                                                position: Qt.vector3d(0.0021928, 0.110274, 0.0955499)
                                                Node {
                                                    id: joint_171
                                                    objectName: "joint_171"
                                                }
                                            }
                                            Node {
                                                id: joint_166
                                                objectName: "joint_166"
                                                position: Qt.vector3d(-0.0125094, 0.0313857, 0.178648)
                                                Node {
                                                    id: joint_172
                                                    objectName: "joint_172"
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_102
                                        objectName: "joint_102"
                                        position: Qt.vector3d(0.136745, 0.21433, 0.0849553)
                                    }
                                    Node {
                                        id: joint_103
                                        objectName: "joint_103"
                                        position: Qt.vector3d(-0.136745, 0.21433, 0.0849553)
                                    }
                                    Node {
                                        id: joint_161
                                        objectName: "joint_161"
                                        position: Qt.vector3d(0.0391368, 0.2904, 0.0154993)
                                        Node {
                                            id: joint_167
                                            objectName: "joint_167"
                                        }
                                    }
                                    Node {
                                        id: joint_162
                                        objectName: "joint_162"
                                        position: Qt.vector3d(-0.0391367, 0.2904, 0.0154993)
                                        Node {
                                            id: joint_168
                                            objectName: "joint_168"
                                        }
                                    }
                                    Node {
                                        id: joint_182
                                        objectName: "joint_182"
                                        position: Qt.vector3d(1.78571e-08, 0.345913, -0.158753)
                                        Node {
                                            id: joint_191
                                            objectName: "joint_191"
                                        }
                                    }
                                }
                                Node {
                                    id: joint_686
                                    objectName: "joint_686"
                                    position: Qt.vector3d(0, -1.9939, -0.0134734)
                                    Node {
                                        id: joint_687
                                        objectName: "joint_687"
                                        position: Qt.vector3d(2.71414e-07, 2.05155, -0.0603178)
                                        Node {
                                            id: joint_703
                                            objectName: "joint_703"
                                            position: Qt.vector3d(0.0278107, 0, 0)
                                            Node {
                                                id: joint_705
                                                objectName: "joint_705"
                                                position: Qt.vector3d(6.38621e-09, 0, 0)
                                                Node {
                                                    id: joint_706
                                                    objectName: "joint_706"
                                                    position: Qt.vector3d(0.0539715, -0.02977, -0.08746)
                                                    Node {
                                                        id: joint_707
                                                        objectName: "joint_707"
                                                        position: Qt.vector3d(0.0539715, -0.0297702, -0.0874599)
                                                        Node {
                                                            id: joint_708
                                                            objectName: "joint_708"
                                                            position: Qt.vector3d(0.0539715, -0.02977, -0.0874599)
                                                            Node {
                                                                id: joint_709
                                                                objectName: "joint_709"
                                                                position: Qt.vector3d(0.0827449, 0.034347, -0.0523679)
                                                                Node {
                                                                    id: joint_710
                                                                    objectName: "joint_710"
                                                                    position: Qt.vector3d(0.0827449, 0.0343474, -0.0523679)
                                                                    Node {
                                                                        id: joint_711
                                                                        objectName: "joint_711"
                                                                        position: Qt.vector3d(0.0827449, 0.0343471, -0.0523679)
                                                                        Node {
                                                                            id: joint_712
                                                                            objectName: "joint_712"
                                                                            position: Qt.vector3d(0.0718253, 0.0662906, -0.00710256)
                                                                            Node {
                                                                                id: joint_713
                                                                                objectName: "joint_713"
                                                                                position: Qt.vector3d(0.0718253, 0.0662904, -0.00710246)
                                                                                Node {
                                                                                    id: joint_714
                                                                                    objectName: "joint_714"
                                                                                    position: Qt.vector3d(0.0718252, 0.0662903, -0.00710256)
                                                                                    Node {
                                                                                        id: joint_715
                                                                                        objectName: "joint_715"
                                                                                        position: Qt.vector3d(0.120494, 0.0243523, -0.000898634)
                                                                                        Node {
                                                                                            id: joint_716
                                                                                            objectName: "joint_716"
                                                                                            position: Qt.vector3d(0.120494, 0.0243522, -0.0008986)
                                                                                            Node {
                                                                                                id: joint_717
                                                                                                objectName: "joint_717"
                                                                                                position: Qt.vector3d(0.120494, 0.0243528, -0.000898634)
                                                                                                Node {
                                                                                                    id: joint_718
                                                                                                    objectName: "joint_718"
                                                                                                    position: Qt.vector3d(0.118283, 0.00136048, 0.0272027)
                                                                                                    Node {
                                                                                                        id: joint_719
                                                                                                        objectName: "joint_719"
                                                                                                        position: Qt.vector3d(0.118284, 0.00136048, 0.0272026)
                                                                                                        Node {
                                                                                                            id: joint_720
                                                                                                            objectName: "joint_720"
                                                                                                            position: Qt.vector3d(0.118283, 0.00136048, 0.0272027)
                                                                                                            Node {
                                                                                                                id: joint_721
                                                                                                                objectName: "joint_721"
                                                                                                                position: Qt.vector3d(0.118802, 0.00529371, 0.0284921)
                                                                                                                Node {
                                                                                                                    id: joint_722
                                                                                                                    objectName: "joint_722"
                                                                                                                    position: Qt.vector3d(0.118802, 0.00529371, 0.028492)
                                                                                                                    Node {
                                                                                                                        id: joint_723
                                                                                                                        objectName: "joint_723"
                                                                                                                        position: Qt.vector3d(0.118802, 0.00529371, 0.0284921)
                                                                                                                        Node {
                                                                                                                            id: joint_724
                                                                                                                            objectName: "joint_724"
                                                                                                                            position: Qt.vector3d(0.118802, 0.00529344, 0.0284921)
                                                                                                                            Node {
                                                                                                                                id: joint_725
                                                                                                                                objectName: "joint_725"
                                                                                                                                position: Qt.vector3d(0.118802, 0.00529371, 0.0284921)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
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
                                                                                    position: Qt.vector3d(0.103987, 0.0167061, -0.0324112)
                                                                                    Node {
                                                                                        id: joint_748
                                                                                        objectName: "joint_748"
                                                                                        position: Qt.vector3d(0.0908575, -0.0245818, -0.015969)
                                                                                        Node {
                                                                                            id: joint_749
                                                                                            objectName: "joint_749"
                                                                                            position: Qt.vector3d(0.0908573, -0.0245818, -0.015969)
                                                                                            Node {
                                                                                                id: joint_750
                                                                                                objectName: "joint_750"
                                                                                                position: Qt.vector3d(0.0908574, -0.0245819, -0.015969)
                                                                                                Node {
                                                                                                    id: joint_751
                                                                                                    objectName: "joint_751"
                                                                                                    position: Qt.vector3d(0.090511, -0.0257517, 3.77383e-05)
                                                                                                    Node {
                                                                                                        id: joint_752
                                                                                                        objectName: "joint_752"
                                                                                                        position: Qt.vector3d(0.0905108, -0.0257517, 3.78064e-05)
                                                                                                        Node {
                                                                                                            id: joint_753
                                                                                                            objectName: "joint_753"
                                                                                                            position: Qt.vector3d(0.0905108, -0.0257515, 3.77383e-05)
                                                                                                            Node {
                                                                                                                id: joint_754
                                                                                                                objectName: "joint_754"
                                                                                                                position: Qt.vector3d(0.0905108, -0.0257515, 3.78064e-05)
                                                                                                                Node {
                                                                                                                    id: joint_755
                                                                                                                    objectName: "joint_755"
                                                                                                                    position: Qt.vector3d(0.0905109, -0.0257515, 3.78745e-05)
                                                                                                                }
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
                                                                                id: joint_756
                                                                                objectName: "joint_756"
                                                                                position: Qt.vector3d(0.04707, -0.0151119, -0.0260043)
                                                                                Node {
                                                                                    id: joint_757
                                                                                    objectName: "joint_757"
                                                                                    position: Qt.vector3d(0.0662431, -0.052028, -0.0298432)
                                                                                    Node {
                                                                                        id: joint_758
                                                                                        objectName: "joint_758"
                                                                                        position: Qt.vector3d(0.066243, -0.0520274, -0.0298432)
                                                                                        Node {
                                                                                            id: joint_759
                                                                                            objectName: "joint_759"
                                                                                            position: Qt.vector3d(0.066243, -0.0520276, -0.0298433)
                                                                                            Node {
                                                                                                id: joint_760
                                                                                                objectName: "joint_760"
                                                                                                position: Qt.vector3d(0.0662429, -0.0520274, -0.0298432)
                                                                                                Node {
                                                                                                    id: joint_761
                                                                                                    objectName: "joint_761"
                                                                                                    position: Qt.vector3d(0.0662432, -0.0520278, -0.0298432)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_762
                                                                        objectName: "joint_762"
                                                                        position: Qt.vector3d(0.0727706, -0.0230917, -0.0621828)
                                                                        Node {
                                                                            id: joint_763
                                                                            objectName: "joint_763"
                                                                            position: Qt.vector3d(0.0355344, -0.0525755, -0.0239963)
                                                                            Node {
                                                                                id: joint_764
                                                                                objectName: "joint_764"
                                                                                position: Qt.vector3d(0.0355344, -0.0525758, -0.0239962)
                                                                                Node {
                                                                                    id: joint_765
                                                                                    objectName: "joint_765"
                                                                                    position: Qt.vector3d(0.0355345, -0.0525754, -0.0239963)
                                                                                    Node {
                                                                                        id: joint_766
                                                                                        objectName: "joint_766"
                                                                                        position: Qt.vector3d(0.0355345, -0.0525755, -0.0239963)
                                                                                        Node {
                                                                                            id: joint_767
                                                                                            objectName: "joint_767"
                                                                                            position: Qt.vector3d(0.0355345, -0.0525758, -0.0239962)
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_768
                                                                    objectName: "joint_768"
                                                                    position: Qt.vector3d(-0.00953519, -0.0531311, -0.0195796)
                                                                    Node {
                                                                        id: joint_769
                                                                        objectName: "joint_769"
                                                                        position: Qt.vector3d(0.0828232, -0.0802477, -0.0540496)
                                                                        Node {
                                                                            id: joint_770
                                                                            objectName: "joint_770"
                                                                            position: Qt.vector3d(0.0828232, -0.0802476, -0.0540495)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_771
                                                            objectName: "joint_771"
                                                            position: Qt.vector3d(-0.0201625, -0.0501874, -0.00201583)
                                                            Node {
                                                                id: joint_772
                                                                objectName: "joint_772"
                                                                position: Qt.vector3d(0.0681101, -0.0769328, -0.0754768)
                                                                Node {
                                                                    id: joint_773
                                                                    objectName: "joint_773"
                                                                    position: Qt.vector3d(0.0681101, -0.076933, -0.0754768)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: joint_704
                                            objectName: "joint_704"
                                            position: Qt.vector3d(-0.0278107, -1.49863e-06, 1.70299e-08)
                                            Node {
                                                id: joint_726
                                                objectName: "joint_726"
                                                Node {
                                                    id: joint_727
                                                    objectName: "joint_727"
                                                    position: Qt.vector3d(-0.0539716, -0.0297696, -0.08746)
                                                    Node {
                                                        id: joint_728
                                                        objectName: "joint_728"
                                                        position: Qt.vector3d(-0.0539716, -0.0297698, -0.0874601)
                                                        Node {
                                                            id: joint_729
                                                            objectName: "joint_729"
                                                            position: Qt.vector3d(-0.0539716, -0.0297694, -0.08746)
                                                            Node {
                                                                id: joint_730
                                                                objectName: "joint_730"
                                                                position: Qt.vector3d(-0.082745, 0.0343467, -0.0523678)
                                                                Node {
                                                                    id: joint_731
                                                                    objectName: "joint_731"
                                                                    position: Qt.vector3d(-0.082745, 0.0343466, -0.0523678)
                                                                    Node {
                                                                        id: joint_732
                                                                        objectName: "joint_732"
                                                                        position: Qt.vector3d(-0.0827451, 0.0343467, -0.0523678)
                                                                        Node {
                                                                            id: joint_733
                                                                            objectName: "joint_733"
                                                                            position: Qt.vector3d(-0.0718253, 0.0662909, -0.00710235)
                                                                            Node {
                                                                                id: joint_734
                                                                                objectName: "joint_734"
                                                                                position: Qt.vector3d(-0.0718253, 0.066291, -0.00710232)
                                                                                Node {
                                                                                    id: joint_735
                                                                                    objectName: "joint_735"
                                                                                    position: Qt.vector3d(-0.0718254, 0.066291, -0.00710232)
                                                                                    Node {
                                                                                        id: joint_736
                                                                                        objectName: "joint_736"
                                                                                        position: Qt.vector3d(-0.120494, 0.0243529, -0.0008986)
                                                                                        Node {
                                                                                            id: joint_737
                                                                                            objectName: "joint_737"
                                                                                            position: Qt.vector3d(-0.120494, 0.024353, -0.0008986)
                                                                                            Node {
                                                                                                id: joint_738
                                                                                                objectName: "joint_738"
                                                                                                position: Qt.vector3d(-0.120494, 0.0243528, -0.000898532)
                                                                                                Node {
                                                                                                    id: joint_739
                                                                                                    objectName: "joint_739"
                                                                                                    position: Qt.vector3d(-0.118284, 0.00136048, 0.0272028)
                                                                                                    Node {
                                                                                                        id: joint_740
                                                                                                        objectName: "joint_740"
                                                                                                        position: Qt.vector3d(-0.118284, 0.00136048, 0.0272027)
                                                                                                        Node {
                                                                                                            id: joint_741
                                                                                                            objectName: "joint_741"
                                                                                                            position: Qt.vector3d(-0.118284, 0.00136048, 0.0272028)
                                                                                                            Node {
                                                                                                                id: joint_742
                                                                                                                objectName: "joint_742"
                                                                                                                position: Qt.vector3d(-0.118802, 0.00529344, 0.0284918)
                                                                                                                Node {
                                                                                                                    id: joint_743
                                                                                                                    objectName: "joint_743"
                                                                                                                    position: Qt.vector3d(-0.118803, 0.00529316, 0.0284918)
                                                                                                                    Node {
                                                                                                                        id: joint_744
                                                                                                                        objectName: "joint_744"
                                                                                                                        position: Qt.vector3d(-0.118802, 0.00529344, 0.0284918)
                                                                                                                        Node {
                                                                                                                            id: joint_745
                                                                                                                            objectName: "joint_745"
                                                                                                                            position: Qt.vector3d(-0.118803, 0.00529316, 0.0284918)
                                                                                                                            Node {
                                                                                                                                id: joint_746
                                                                                                                                objectName: "joint_746"
                                                                                                                                position: Qt.vector3d(-0.118802, 0.00529316, 0.0284918)
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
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
                                                                                    id: joint_774
                                                                                    objectName: "joint_774"
                                                                                    position: Qt.vector3d(-0.103988, 0.0167067, -0.0324109)
                                                                                    Node {
                                                                                        id: joint_775
                                                                                        objectName: "joint_775"
                                                                                        position: Qt.vector3d(-0.0908575, -0.0245822, -0.0159691)
                                                                                        Node {
                                                                                            id: joint_776
                                                                                            objectName: "joint_776"
                                                                                            position: Qt.vector3d(-0.0908576, -0.0245818, -0.015969)
                                                                                            Node {
                                                                                                id: joint_777
                                                                                                objectName: "joint_777"
                                                                                                position: Qt.vector3d(-0.0908574, -0.0245816, -0.015969)
                                                                                                Node {
                                                                                                    id: joint_778
                                                                                                    objectName: "joint_778"
                                                                                                    position: Qt.vector3d(-0.0905108, -0.0257515, 3.76701e-05)
                                                                                                    Node {
                                                                                                        id: joint_779
                                                                                                        objectName: "joint_779"
                                                                                                        position: Qt.vector3d(-0.0905107, -0.0257518, 3.75339e-05)
                                                                                                        Node {
                                                                                                            id: joint_780
                                                                                                            objectName: "joint_780"
                                                                                                            position: Qt.vector3d(-0.0905108, -0.0257518, -0.00268739)
                                                                                                            Node {
                                                                                                                id: joint_781
                                                                                                                objectName: "joint_781"
                                                                                                                position: Qt.vector3d(-0.0905108, -0.0257518, 3.85557e-05)
                                                                                                                Node {
                                                                                                                    id: joint_782
                                                                                                                    objectName: "joint_782"
                                                                                                                    position: Qt.vector3d(-0.0905108, -0.0257515, 3.84876e-05)
                                                                                                                }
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
                                                                                id: joint_783
                                                                                objectName: "joint_783"
                                                                                position: Qt.vector3d(-0.0470405, -0.0150893, -0.0260341)
                                                                                Node {
                                                                                    id: joint_784
                                                                                    objectName: "joint_784"
                                                                                    position: Qt.vector3d(-0.0662301, -0.0520319, -0.0298629)
                                                                                    Node {
                                                                                        id: joint_785
                                                                                        objectName: "joint_785"
                                                                                        position: Qt.vector3d(-0.0662302, -0.0520321, -0.0298631)
                                                                                        Node {
                                                                                            id: joint_786
                                                                                            objectName: "joint_786"
                                                                                            position: Qt.vector3d(-0.06623, -0.0520321, -0.0298629)
                                                                                            Node {
                                                                                                id: joint_787
                                                                                                objectName: "joint_787"
                                                                                                position: Qt.vector3d(-0.0662302, -0.0520322, -0.029863)
                                                                                                Node {
                                                                                                    id: joint_788
                                                                                                    objectName: "joint_788"
                                                                                                    position: Qt.vector3d(-0.0662301, -0.0520321, -0.029863)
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
                                                                        position: Qt.vector3d(-0.0727228, -0.0230498, -0.0622298)
                                                                        Node {
                                                                            id: joint_790
                                                                            objectName: "joint_790"
                                                                            position: Qt.vector3d(-0.035522, -0.0525755, -0.0240135)
                                                                            Node {
                                                                                id: joint_791
                                                                                objectName: "joint_791"
                                                                                position: Qt.vector3d(-0.0355221, -0.0525758, -0.0240135)
                                                                                Node {
                                                                                    id: joint_792
                                                                                    objectName: "joint_792"
                                                                                    position: Qt.vector3d(-0.035522, -0.0525755, -0.0240135)
                                                                                    Node {
                                                                                        id: joint_793
                                                                                        objectName: "joint_793"
                                                                                        position: Qt.vector3d(-0.0355221, -0.0525758, -0.0240134)
                                                                                        Node {
                                                                                            id: joint_794
                                                                                            objectName: "joint_794"
                                                                                            position: Qt.vector3d(-0.0355221, -0.0525755, -0.0240135)
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_795
                                                                objectName: "joint_795"
                                                                position: Qt.vector3d(-0.0732097, -0.0187841, -0.071947)
                                                                Node {
                                                                    id: joint_796
                                                                    objectName: "joint_796"
                                                                    position: Qt.vector3d(-0.0828233, -0.0802477, -0.0540496)
                                                                    Node {
                                                                        id: joint_797
                                                                        objectName: "joint_797"
                                                                        position: Qt.vector3d(-0.0828232, -0.0802476, -0.0540496)
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: joint_798
                                                            objectName: "joint_798"
                                                            position: Qt.vector3d(0.0201622, -0.0501867, -0.00201578)
                                                            Node {
                                                                id: joint_799
                                                                objectName: "joint_799"
                                                                position: Qt.vector3d(-0.0681102, -0.0769328, -0.0754768)
                                                                Node {
                                                                    id: joint_800
                                                                    objectName: "joint_800"
                                                                    position: Qt.vector3d(-0.0681102, -0.076933, -0.0754768)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_688
                                        objectName: "joint_688"
                                        position: Qt.vector3d(-1.77154, 0.714286, -0.01)
                                        Node {
                                            id: joint_689
                                            objectName: "joint_689"
                                            position: Qt.vector3d(0, 0, 0.452654)
                                        }
                                    }
                                    Node {
                                        id: joint_690
                                        objectName: "joint_690"
                                        position: Qt.vector3d(-1.77154, 0.714286, 0.442654)
                                    }
                                    Node {
                                        id: joint_691
                                        objectName: "joint_691"
                                        position: Qt.vector3d(-1.48582, 0, 0)
                                        Node {
                                            id: joint_692
                                            objectName: "joint_692"
                                            position: Qt.vector3d(0, 0, 0.142857)
                                        }
                                        Node {
                                            id: joint_693
                                            objectName: "joint_693"
                                            Node {
                                                id: joint_694
                                                objectName: "joint_694"
                                            }
                                            Node {
                                                id: joint_695
                                                objectName: "joint_695"
                                                position: Qt.vector3d(0, 0.285714, 0)
                                                Node {
                                                    id: joint_696
                                                    objectName: "joint_696"
                                                }
                                                Node {
                                                    id: joint_697
                                                    objectName: "joint_697"
                                                    position: Qt.vector3d(0, 0.285714, 0)
                                                    Node {
                                                        id: joint_698
                                                        objectName: "joint_698"
                                                        Node {
                                                            id: joint_701
                                                            objectName: "joint_701"
                                                            position: Qt.vector3d(0.571429, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_699
                                        objectName: "joint_699"
                                        position: Qt.vector3d(-0.200107, 0, 0)
                                        Node {
                                            id: joint_700
                                            objectName: "joint_700"
                                            position: Qt.vector3d(-0.371321, 0.35413, 0)
                                        }
                                    }
                                    Node {
                                        id: joint_702
                                        objectName: "joint_702"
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
            skin: skin1022
            materials: [
                part_0_material
            ]
            morphTargets: [
                blink_morphtarget813,
                happy_eyes_morphtarget814,
                focus_eyes_morphtarget815,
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
            skin: skin1022
            materials: [
                part_1_material
            ]
        }
        Model {
            id: part_2
            objectName: "part_2"
            source: "meshes/part_2_mesh.mesh"
            skin: skin1022
            materials: [
                part_2_material
            ]
        }
        Model {
            id: cutout_3
            objectName: "cutout_3"
            source: "meshes/cutout_3_mesh.mesh"
            skin: skin1022
            materials: [
                cutout_3_material
            ]
        }
        Model {
            id: cutout_4
            objectName: "cutout_4"
            source: "meshes/cutout_4_mesh.mesh"
            skin: skin1022
            materials: [
                cutout_4_material
            ]
            morphTargets: [
                blink_morphtarget,
                happy_eyes_morphtarget,
                focus_eyes_morphtarget,
                talk_open_morphtarget844,
                laugh_morphtarget845,
                smile_morphtarget846,
                talk_wide_morphtarget847,
                talk_round_morphtarget848
            ]
        }
        Model {
            id: cutout_5
            objectName: "cutout_5"
            source: "meshes/cutout_5_mesh.mesh"
            skin: skin1022
            materials: [
                cutout_5_material
            ]
            morphTargets: [
                blink_morphtarget853,
                happy_eyes_morphtarget854,
                focus_eyes_morphtarget855,
                talk_open_morphtarget856,
                laugh_morphtarget857,
                smile_morphtarget858,
                talk_wide_morphtarget859,
                talk_round_morphtarget860
            ]
        }
        Model {
            id: part_6
            objectName: "part_6"
            source: "meshes/part_6_mesh.mesh"
            skin: skin1022
            materials: [
                part_6_material
            ]
        }
        Model {
            id: part_7
            objectName: "part_7"
            source: "meshes/part_7_mesh.mesh"
            skin: skin1022
            materials: [
                part_7_material
            ]
            morphTargets: [
                blink_morphtarget869,
                happy_eyes_morphtarget870,
                focus_eyes_morphtarget871,
                talk_open_morphtarget872,
                laugh_morphtarget873,
                smile_morphtarget874,
                talk_wide_morphtarget875,
                talk_round_morphtarget876
            ]
        }
        Model {
            id: blend_8
            objectName: "blend_8"
            source: "meshes/blend_8_mesh.mesh"
            skin: skin1022
            materials: [
                blend_8_material
            ]
        }
        Model {
            id: blend_9
            objectName: "blend_9"
            source: "meshes/blend_9_mesh.mesh"
            skin: skin1022
            materials: [
                blend_9_material
            ]
        }
        Model {
            id: blend_10
            objectName: "blend_10"
            source: "meshes/blend_10_mesh.mesh"
            skin: skin1022
            materials: [
                blend_10_material
            ]
        }
        Model {
            id: part_11
            objectName: "part_11"
            source: "meshes/part_11_mesh.mesh"
            skin: skin1022
            materials: [
                part_11_material
            ]
            morphTargets: [
                blink_morphtarget893,
                happy_eyes_morphtarget894,
                focus_eyes_morphtarget895,
                talk_open_morphtarget896,
                laugh_morphtarget897,
                smile_morphtarget898,
                talk_wide_morphtarget899,
                talk_round_morphtarget900
            ]
        }
        Model {
            id: part_12
            objectName: "part_12"
            source: "meshes/part_12_mesh.mesh"
            skin: skin1022
            materials: [
                part_12_material
            ]
            morphTargets: [
                blink_morphtarget905,
                happy_eyes_morphtarget906,
                focus_eyes_morphtarget907,
                talk_open_morphtarget908,
                laugh_morphtarget909,
                smile_morphtarget910,
                talk_wide_morphtarget911,
                talk_round_morphtarget912
            ]
        }
        Model {
            id: cutout_13
            objectName: "cutout_13"
            source: "meshes/cutout_13_mesh.mesh"
            skin: skin1022
            materials: [
                cutout_13_material
            ]
            morphTargets: [
                blink_morphtarget917,
                happy_eyes_morphtarget918,
                focus_eyes_morphtarget919,
                talk_open_morphtarget920,
                laugh_morphtarget921,
                smile_morphtarget922,
                talk_wide_morphtarget923,
                talk_round_morphtarget924
            ]
        }
        Model {
            id: part_14
            objectName: "part_14"
            source: "meshes/part_14_mesh.mesh"
            skin: skin1022
            materials: [
                part_14_material
            ]
        }
        Model {
            id: part_16
            objectName: "part_16"
            source: "meshes/part_16_mesh.mesh"
            skin: skin1022
            materials: [
                part_16_material
            ]
        }
        Model {
            id: part_17
            objectName: "part_17"
            source: "meshes/part_17_mesh.mesh"
            skin: skin1022
            materials: [
                part_17_material
            ]
        }
        Model {
            id: part_18
            objectName: "part_18"
            source: "meshes/part_18_mesh.mesh"
            skin: skin1022
            materials: [
                part_18_material
            ]
        }
        Model {
            id: part_19
            objectName: "part_19"
            source: "meshes/part_19_mesh.mesh"
            skin: skin1022
            materials: [
                part_19_material
            ]
        }
        Model {
            id: part_20
            objectName: "part_20"
            source: "meshes/part_20_mesh.mesh"
            skin: skin1022
            materials: [
                part_20_material
            ]
        }
        Model {
            id: part_21
            objectName: "part_21"
            source: "meshes/part_21_mesh.mesh"
            skin: skin1022
            materials: [
                part_21_material
            ]
        }
        Model {
            id: part_22
            objectName: "part_22"
            source: "meshes/part_22_mesh.mesh"
            skin: skin1022
            materials: [
                part_22_material
            ]
        }
        Model {
            id: part_23
            objectName: "part_23"
            source: "meshes/part_23_mesh.mesh"
            skin: skin1022
            materials: [
                part_23_material
            ]
        }
        Model {
            id: part_24
            objectName: "part_24"
            source: "meshes/part_24_mesh.mesh"
            skin: skin1022
            materials: [
                part_24_material
            ]
        }
        Model {
            id: part_25
            objectName: "part_25"
            source: "meshes/part_25_mesh.mesh"
            skin: skin1022
            materials: [
                part_25_material
            ]
        }
        Model {
            id: part_26
            objectName: "part_26"
            source: "meshes/part_26_mesh.mesh"
            skin: skin1022
            materials: [
                part_26_material
            ]
        }
        Model {
            id: part_27
            objectName: "part_27"
            source: "meshes/part_27_mesh.mesh"
            skin: skin1022
            materials: [
                part_27_material
            ]
        }
        Model {
            id: part_28
            objectName: "part_28"
            source: "meshes/part_28_mesh.mesh"
            skin: skin1022
            materials: [
                part_28_material
            ]
        }
        Model {
            id: part_29
            objectName: "part_29"
            source: "meshes/part_29_mesh.mesh"
            skin: skin1022
            materials: [
                part_29_material
            ]
        }
        Model {
            id: part_30
            objectName: "part_30"
            source: "meshes/part_30_mesh.mesh"
            skin: skin1022
            materials: [
                part_30_material
            ]
        }
        Model {
            id: part_31
            objectName: "part_31"
            source: "meshes/part_31_mesh.mesh"
            skin: skin1022
            materials: [
                part_31_material
            ]
        }
        Model {
            id: part_32
            objectName: "part_32"
            source: "meshes/part_32_mesh.mesh"
            skin: skin1022
            materials: [
                part_32_material
            ]
        }
        Model {
            id: part_33
            objectName: "part_33"
            source: "meshes/part_33_mesh.mesh"
            skin: skin1022
            materials: [
                part_33_material
            ]
        }
        Model {
            id: part_34
            objectName: "part_34"
            source: "meshes/part_34_mesh.mesh"
            skin: skin1022
            materials: [
                part_34_material
            ]
        }
        Model {
            id: part_35
            objectName: "part_35"
            source: "meshes/part_35_mesh.mesh"
            skin: skin1022
            materials: [
                part_35_material
            ]
        }
        Model {
            id: part_36
            objectName: "part_36"
            source: "meshes/part_36_mesh.mesh"
            skin: skin1022
            materials: [
                part_36_material
            ]
        }
        Model {
            id: blend_45
            objectName: "blend_45"
            source: "meshes/blend_45_mesh.mesh"
            skin: skin1022
            materials: [
                blend_45_material
            ]
            morphTargets: [
                blink_morphtarget1023,
                happy_eyes_morphtarget1024,
                focus_eyes_morphtarget1025,
                talk_open_morphtarget1026,
                laugh_morphtarget1027,
                smile_morphtarget1028,
                talk_wide_morphtarget1029,
                talk_round_morphtarget1030
            ]
        }
    }

    // Animations:
}
