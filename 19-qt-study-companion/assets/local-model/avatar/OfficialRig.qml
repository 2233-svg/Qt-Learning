// Generated locally from the supplied PMX. See the source model's RM.txt.
import QtQuick
import QtQuick3D

Node {
    id: node

    readonly property var rigHairChains: [[joint_301, joint_312], [joint_316, joint_327]]

    property alias rig_thumb_base_l: joint_090
    property alias rig_thumb_middle_l: joint_091
    property alias rig_thumb_tip_l: joint_092
    property alias rig_thumb_base_r: joint_105
    property alias rig_thumb_middle_r: joint_106
    property alias rig_thumb_tip_r: joint_107

    property alias rig_waist: waist
    property alias rig_lower_spine: spine
    property alias rig_clavicle_l: shoulder_l
    property alias rig_thigh_l: joint_047
    property alias rig_thigh_fk_l: joint_043
    property alias rig_knee_l: joint_049
    property alias rig_knee_fk_l: joint_044
    property alias rig_ankle_l: joint_052
    property alias rig_ankle_fk_l: joint_045
    property alias rig_knee_helper_l: joint_051
    property alias rig_ankle_helper_l: joint_053
    property alias rig_clavicle_r: shoulder_r
    property alias rig_thigh_r: joint_080
    property alias rig_thigh_fk_r: joint_076
    property alias rig_knee_r: joint_082
    property alias rig_knee_fk_r: joint_077
    property alias rig_ankle_r: joint_085
    property alias rig_ankle_fk_r: joint_078
    property alias rig_knee_helper_r: joint_084
    property alias rig_ankle_helper_r: joint_086
    property alias rig_index_base_r: joint_108
    property alias rig_index_middle_r: joint_109
    property alias rig_index_tip_r: joint_110
    property alias rig_middle_base_r: joint_111
    property alias rig_middle_middle_r: joint_112
    property alias rig_middle_tip_r: joint_113
    property alias rig_ring_base_r: joint_114
    property alias rig_ring_middle_r: joint_115
    property alias rig_ring_tip_r: joint_116
    property alias rig_pinky_base_r: joint_117
    property alias rig_pinky_middle_r: joint_118
    property alias rig_pinky_tip_r: joint_119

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
    Texture { id: skinRamp; source: "ramps/skin.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: hairRamp; source: "ramps/hair.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }
    Texture { id: clothRamp; source: "ramps/cloth.png"; tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData569: "maps/textureData569.png"
    property url textureData801: "maps/textureData801.png"
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData569
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData801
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
        id: neck_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.990, 0.955, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.020
        colorSaturation: 1.034
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.935)
        roughnessValue: 0.560
    }
    MorphTarget {
        id: blink_morphtarget585
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget586
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget587
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget588
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget589
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget590
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget591
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget592
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: upper_skin_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.990, 0.955, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.020
        colorSaturation: 1.034
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.935)
        roughnessValue: 0.560
    }
    MorphTarget {
        id: blink_morphtarget597
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget598
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget599
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget600
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget601
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget602
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget603
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget604
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: inner_skin_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.990, 0.955, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.020
        colorSaturation: 1.034
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.935)
        roughnessValue: 0.560
    }
    MorphTarget {
        id: blink_morphtarget609
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget610
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget611
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget612
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget613
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget614
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget615
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget616
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: lower_skin_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.990, 0.955, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.020
        colorSaturation: 1.034
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.935)
        roughnessValue: 0.560
    }
    MorphTarget {
        id: blink_morphtarget621
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget622
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget623
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget624
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget625
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget626
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget627
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget628
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: hair_base_material
        objectName: "look-hair"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: hairRamp
        grade: Qt.vector3d(1.105, 1.115, 1.105)
        shadowFloor: 0.778
        specularAmount: 0.097
        rimAmount: 0.067
        colorContrast: 1.077
        colorSaturation: 1.120
        brightnessLift: 0.002
        emissiveFloor: 0.060
        rimPower: 2.550
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 38.000
        specularColor: Qt.vector3d(1.000, 0.956, 0.902)
        roughnessValue: 0.420
    }
    MorphTarget {
        id: blink_morphtarget633
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget634
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget635
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget636
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget637
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget638
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget639
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget640
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: brows_material
        objectName: "brows"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget645
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget646
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget647
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget648
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget649
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget650
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget651
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget652
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: lashes_material
        objectName: "lashes"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget657
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget658
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget659
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget660
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget661
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget662
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget663
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget664
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: eyelids_material
        objectName: "eyelids"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget669
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget670
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget671
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget672
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget673
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget674
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget675
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget676
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: iris_material
        objectName: "iris"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    MorphTarget {
        id: blink_morphtarget681
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget682
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget683
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget684
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget685
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget686
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget687
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget688
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: eye_glint_material
        objectName: "eye_glint"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget693
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget694
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget695
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget696
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget697
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget698
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget699
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget700
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: eye_glint_soft_material
        objectName: "eye_glint_soft"
        baseColor: "#80ffffff"
        baseColorMap: _0_texture
        lighting: PrincipledMaterial.NoLighting
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    MorphTarget {
        id: blink_morphtarget705
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget706
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget707
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget708
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget709
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget710
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget711
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget712
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: eye_white_material
        objectName: "eye_white"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    MorphTarget {
        id: blink_morphtarget717
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget718
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget719
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget720
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget721
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget722
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget723
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget724
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: mouth_inside_material
        objectName: "mouth_inside"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    MorphTarget {
        id: blink_morphtarget729
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget730
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget731
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget732
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget733
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget734
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget735
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget736
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: tongue_material
        objectName: "tongue"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    MorphTarget {
        id: blink_morphtarget741
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget742
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget743
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget744
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget745
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget746
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget747
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget748
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: teeth_material
        objectName: "teeth"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    MorphTarget {
        id: blink_morphtarget753
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget754
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget755
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget756
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget757
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget758
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget759
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget760
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: mouth_line_material
        objectName: "mouth_line"
        baseColorMap: _0_texture
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Mask
        depthDrawMode: PrincipledMaterial.OpaquePrePassDepthDraw
    }
    MorphTarget {
        id: blink_morphtarget765
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget766
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget767
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget768
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget769
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget770
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget771
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget772
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: hair_accessories_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.048)
        shadowFloor: 0.606
        specularAmount: 0.067
        rimAmount: 0.033
        colorContrast: 1.065
        colorSaturation: 1.100
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.962)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget777
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget778
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget779
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget780
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget781
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget782
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget783
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget784
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: nails_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _1_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.048)
        shadowFloor: 0.606
        specularAmount: 0.067
        rimAmount: 0.033
        colorContrast: 1.065
        colorSaturation: 1.100
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.962)
        roughnessValue: 0.600
    }
    MorphTarget {
        id: blink_morphtarget789
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget790
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget791
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget792
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget793
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget794
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget795
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget796
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    OfficialRampMaterial {
        id: outfit_material
        objectName: "look-cloth"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _2_texture
        rampTexture: clothRamp
        grade: Qt.vector3d(1.035, 1.040, 1.048)
        shadowFloor: 0.606
        specularAmount: 0.067
        rimAmount: 0.033
        colorContrast: 1.065
        colorSaturation: 1.100
        brightnessLift: 0.003
        emissiveFloor: 0.057
        rimPower: 2.750
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 30.000
        specularColor: Qt.vector3d(1.000, 0.983, 0.962)
        roughnessValue: 0.600
    }
    OfficialRampMaterial {
        id: face_skin_material
        objectName: "look-skin"
        cullMode: CustomMaterial.NoCulling
        colorTexture: _0_texture
        rampTexture: skinRamp
        grade: Qt.vector3d(0.990, 0.955, 0.932)
        shadowFloor: 0.790
        specularAmount: 0.018
        rimAmount: 0.023
        colorContrast: 1.020
        colorSaturation: 1.034
        brightnessLift: 0.006
        emissiveFloor: 0.066
        rimPower: 2.350
        rimColor: Qt.vector3d(1.000, 0.755, 0.455)
        specularPower: 22.000
        specularColor: Qt.vector3d(1.000, 0.971, 0.935)
        roughnessValue: 0.560
    }
    MorphTarget {
        id: blink_morphtarget803
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget804
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget805
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget806
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget807
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget808
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget809
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget810
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }
    PrincipledMaterial {
        id: eye_shadow_material
        objectName: "eye_shadow"
        baseColor: "#33ffffff"
        roughness: 0.7300000190734863
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    Skin {
        id: skin814
        joints: [
            motion_root,
            joint_001,
            center,
            joint_003,
            joint_004,
            joint_005,
            joint_006,
            joint_007,
            joint_008,
            joint_009,
            waist,
            joint_011,
            spine,
            chest,
            upper_chest,
            neck,
            head,
            joint_017,
            eye_l,
            joint_019,
            eye_r,
            joint_021,
            joint_022,
            shoulder_l,
            joint_024,
            joint_025,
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
            shoulder_helper_l,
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
            shoulder_r,
            joint_057,
            joint_058,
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
            shoulder_helper_r,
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
            joint_562
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.21526, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.24383, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, 0, 0, 0, 1, -0.0159086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.162666, 0, 0, 1, -0.0159086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162938, 0, 1, 0, 0.00736469, 0, 0, 1, -0.186288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, 0, 0, 0, 1, -0.0159087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.162665, 0, 0, 1, -0.0159087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162938, 0, 1, 0, 0.00736469, 0, 0, 1, -0.186288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.42296, 0, 0, 1, 0.0295817, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.47909, 0, 0, 1, -0.0190292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -1.47909, 0, 0, 1, -0.0190292, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.60659, 0, 0, 1, -0.0257486, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.78571e-08, 0, 1, 0, -1.75357, 0, 0, 1, -0.0262375, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.0052, 0, 0, 1, 0.0354015, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 1.78571e-08, 0, 1, 0, -2.11641, 0, 0, 1, 0.0247526, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0, 0, 1, 0, -2.53739, 0, 0, 1, -0.0219345, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0470923, 0, 1, 0, -2.2237, 0, 0, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0653376, 0, 1, 0, -2.21802, 0, 0, 1, -0.0860362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0470921, 0, 1, 0, -2.2237, 0, 0, 1, 1.78571e-08, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0653376, 0, 1, 0, -2.21802, 0, 0, 1, -0.0860362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176398, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0176398, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144372, 0, 1, 0, -1.94232, 0, 0, 1, 0.0520264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0424106, 0, 1, 0, -2.07855, 0, 0, 1, 0.0309051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144372, 0, 1, 0, -1.94232, 0, 0, 1, 0.0520264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.310359, 0, 1, 0, -1.81315, 0, 0, 1, 0.0516219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.232899, 0, 1, 0, -1.87343, 0, 0, 1, 0.0518107, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.288228, 0, 1, 0, -1.83037, 0, 0, 1, 0.0516758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.343557, 0, 1, 0, -1.78732, 0, 0, 1, 0.051541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421018, 0, 1, 0, -1.72704, 0, 0, 1, 0.0513522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.560181, 0, 1, 0, -1.61893, 0, 0, 1, 0.0461271, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.495238, 0, 1, 0, -1.66938, 0, 0, 1, 0.0485655, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.541626, 0, 1, 0, -1.63335, 0, 0, 1, 0.0468238, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.588014, 0, 1, 0, -1.59731, 0, 0, 1, 0.0450821, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421018, 0, 1, 0, -1.72704, 0, 0, 1, 0.0513522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.652957, 0, 1, 0, -1.54686, 0, 0, 1, 0.0426437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.652957, 0, 1, 0, -1.54686, 0, 0, 1, 0.0426436, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.708285, 0, 1, 0, -1.51778, 0, 0, 1, 0.0351738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0969685, 0, 1, 0, -1.8654, 0, 0, 1, -0.106813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144372, 0, 1, 0, -1.94232, 0, 0, 1, 0.052026, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157425, 0, 1, 0, -0.79322, 0, 0, 1, -0.0424919, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.162666, 0, 0, 1, -0.0159086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162938, 0, 1, 0, 0.00736469, 0, 0, 1, -0.186288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.013721, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.144746, 0, 1, 0, -1.08938, 0, 0, 1, -0.0281068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157425, 0, 1, 0, -0.79322, 0, 0, 1, -0.0424919, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195444, 0, 1, 0, -0.609428, 0, 0, 1, -0.00478845, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157425, 0, 1, 0, -0.79322, 0, 0, 1, -0.0424918, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.162666, 0, 0, 1, -0.0159086, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183285, 0, 1, 0, -0.162666, 0, 0, 1, -0.0159081, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.175093, 0, 1, 0, 0.0329545, 0, 0, 1, -0.102515, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01764, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.01764, 0, 1, 0, -1.97844, 0, 0, 1, 0.0454321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144372, 0, 1, 0, -1.94232, 0, 0, 1, 0.0520263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.042402, 0, 1, 0, -2.07855, 0, 0, 1, 0.0309051, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144372, 0, 1, 0, -1.94232, 0, 0, 1, 0.0520263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.31036, 0, 1, 0, -1.81315, 0, 0, 1, 0.0516218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.232899, 0, 1, 0, -1.87343, 0, 0, 1, 0.0518106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.288228, 0, 1, 0, -1.83038, 0, 0, 1, 0.0516758, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.343557, 0, 1, 0, -1.78732, 0, 0, 1, 0.0515409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421018, 0, 1, 0, -1.72704, 0, 0, 1, 0.0513521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.560181, 0, 1, 0, -1.61893, 0, 0, 1, 0.0461214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.495239, 0, 1, 0, -1.66938, 0, 0, 1, 0.0485624, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.541626, 0, 1, 0, -1.63335, 0, 0, 1, 0.0468189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.588014, 0, 1, 0, -1.59731, 0, 0, 1, 0.0450753, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421018, 0, 1, 0, -1.72704, 0, 0, 1, 0.0513522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.652957, 0, 1, 0, -1.54686, 0, 0, 1, 0.0426343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.652957, 0, 1, 0, -1.54686, 0, 0, 1, 0.0426343, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.708285, 0, 1, 0, -1.51778, 0, 0, 1, 0.0351625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0969684, 0, 1, 0, -1.8654, 0, 0, 1, -0.106813, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144372, 0, 1, 0, -1.94232, 0, 0, 1, 0.0520264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.793219, 0, 0, 1, -0.042474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.162665, 0, 0, 1, -0.0159087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.162938, 0, 1, 0, 0.00736469, 0, 0, 1, -0.186288, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132067, 0, 1, 0, -1.38554, 0, 0, 1, -0.0137214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.144746, 0, 1, 0, -1.08938, 0, 0, 1, -0.0280976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.793219, 0, 0, 1, -0.042474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195444, 0, 1, 0, -0.609426, 0, 0, 1, -0.00477591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157424, 0, 1, 0, -0.793219, 0, 0, 1, -0.042474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.162665, 0, 0, 1, -0.0159087, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183285, 0, 1, 0, -0.162665, 0, 0, 1, -0.0159082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.175093, 0, 1, 0, 0.0329536, 0, 0, 1, -0.102521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0751675, 0, 1, 0, -1.82226, 0, 0, 1, -0.081348, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0751674, 0, 1, 0, -1.82227, 0, 0, 1, -0.0813479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.659486, 0, 1, 0, -1.53836, 0, 0, 1, 0.0210581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.682513, 0, 1, 0, -1.50317, 0, 0, 1, -0.0134314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.710302, 0, 1, 0, -1.47442, 0, 0, 1, -0.0272198, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.724187, 0, 1, 0, -1.50673, 0, 0, 1, 0.00858101, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.769011, 0, 1, 0, -1.47311, 0, 0, 1, 0.00680393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.793743, 0, 1, 0, -1.45349, 0, 0, 1, 0.00479012, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.727725, 0, 1, 0, -1.50757, 0, 0, 1, 0.0325493, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.771972, 0, 1, 0, -1.47432, 0, 0, 1, 0.0317827, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.800268, 0, 1, 0, -1.45243, 0, 0, 1, 0.0317855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.722058, 0, 1, 0, -1.50534, 0, 0, 1, 0.0533149, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.762324, 0, 1, 0, -1.47054, 0, 0, 1, 0.0534101, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.786337, 0, 1, 0, -1.45134, 0, 0, 1, 0.0523517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.706545, 0, 1, 0, -1.4999, 0, 0, 1, 0.0724503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.736683, 0, 1, 0, -1.47335, 0, 0, 1, 0.0731171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.755208, 0, 1, 0, -1.45832, 0, 0, 1, 0.0725859, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.659485, 0, 1, 0, -1.53836, 0, 0, 1, 0.0210484, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.682513, 0, 1, 0, -1.50317, 0, 0, 1, -0.0134411, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.710301, 0, 1, 0, -1.47442, 0, 0, 1, -0.0272295, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.724186, 0, 1, 0, -1.50674, 0, 0, 1, 0.00856907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.76901, 0, 1, 0, -1.47311, 0, 0, 1, 0.00679199, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.793743, 0, 1, 0, -1.4535, 0, 0, 1, 0.00477817, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.727725, 0, 1, 0, -1.50757, 0, 0, 1, 0.0325372, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.771972, 0, 1, 0, -1.47432, 0, 0, 1, 0.0317706, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.800268, 0, 1, 0, -1.45243, 0, 0, 1, 0.0317735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.722058, 0, 1, 0, -1.50534, 0, 0, 1, 0.053303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.762325, 0, 1, 0, -1.47054, 0, 0, 1, 0.0533982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.786337, 0, 1, 0, -1.45134, 0, 0, 1, 0.0523398, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.706546, 0, 1, 0, -1.4999, 0, 0, 1, 0.0724387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.736684, 0, 1, 0, -1.47335, 0, 0, 1, 0.0731055, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.755209, 0, 1, 0, -1.45832, 0, 0, 1, 0.0725743, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-08, 0, 1, 0, -2.11958, 0, 0, 1, -0.0866191, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-08, 0, 1, 0, -2.12851, 0, 0, 1, -0.088463, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0120826, 0, 1, 0, -2.12067, 0, 0, 1, -0.103556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116847, 0, 1, 0, -1.4276, 0, 0, 1, 0.0916407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127627, 0, 1, 0, -1.32635, 0, 0, 1, 0.0955214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152979, 0, 1, 0, -1.01052, 0, 0, 1, -0.0521962, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.03571e-06, 0, 1, 0, -2.12135, 0, 0, 1, -0.108099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0120826, 0, 1, 0, -2.12067, 0, 0, 1, -0.103556, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.116844, 0, 1, 0, -1.4276, 0, 0, 1, 0.0916406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127636, 0, 1, 0, -1.32635, 0, 0, 1, 0.0955226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152975, 0, 1, 0, -1.01052, 0, 0, 1, -0.0521844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 3.57143e-08, 0, 1, 0, -1.79231, 0, 0, 1, -0.159399, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.70089e-06, 0, 1, 0, -1.74873, 0, 0, 1, -0.169092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -3.4375e-06, 0, 1, 0, -1.70515, 0, 0, 1, -0.178785, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -5.17411e-06, 0, 1, 0, -1.66158, 0, 0, 1, -0.188478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -6.91071e-06, 0, 1, 0, -1.618, 0, 0, 1, -0.198171, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.64732e-06, 0, 1, 0, -1.57442, 0, 0, 1, -0.207864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.03839e-05, 0, 1, 0, -1.53084, 0, 0, 1, -0.217557, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.21205e-05, 0, 1, 0, -1.48726, 0, 0, 1, -0.22725, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.38571e-05, 0, 1, 0, -1.44369, 0, 0, 1, -0.236944, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.55937e-05, 0, 1, 0, -1.40011, 0, 0, 1, -0.246637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.73304e-05, 0, 1, 0, -1.35653, 0, 0, 1, -0.25633, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -1.9067e-05, 0, 1, 0, -1.31295, 0, 0, 1, -0.266024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.08036e-05, 0, 1, 0, -1.26937, 0, 0, 1, -0.275717, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.25402e-05, 0, 1, 0, -1.2258, 0, 0, 1, -0.28541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.42768e-05, 0, 1, 0, -1.18222, 0, 0, 1, -0.295104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -2.60134e-05, 0, 1, 0, -1.13864, 0, 0, 1, -0.304797, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0992012, 0, 1, 0, -1.78191, 0, 0, 1, -0.119246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111965, 0, 1, 0, -1.73973, 0, 0, 1, -0.126409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124728, 0, 1, 0, -1.69756, 0, 0, 1, -0.133572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.137491, 0, 1, 0, -1.65538, 0, 0, 1, -0.140735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.150254, 0, 1, 0, -1.6132, 0, 0, 1, -0.147898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.163343, 0, 1, 0, -1.57118, 0, 0, 1, -0.155338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.176431, 0, 1, 0, -1.52915, 0, 0, 1, -0.162779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.18952, 0, 1, 0, -1.48712, 0, 0, 1, -0.170219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202608, 0, 1, 0, -1.44509, 0, 0, 1, -0.17766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.215708, 0, 1, 0, -1.40307, 0, 0, 1, -0.185109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228807, 0, 1, 0, -1.36105, 0, 0, 1, -0.192559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.241906, 0, 1, 0, -1.31903, 0, 0, 1, -0.200008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.255005, 0, 1, 0, -1.277, 0, 0, 1, -0.207458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.268104, 0, 1, 0, -1.23498, 0, 0, 1, -0.214907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.281203, 0, 1, 0, -1.19296, 0, 0, 1, -0.222357, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.294302, 0, 1, 0, -1.15094, 0, 0, 1, -0.229806, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153742, 0, 1, 0, -1.6425, 0, 0, 1, -0.0249873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.171422, 0, 1, 0, -1.60181, 0, 0, 1, -0.0200323, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.189102, 0, 1, 0, -1.56112, 0, 0, 1, -0.0150773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206782, 0, 1, 0, -1.52043, 0, 0, 1, -0.0101223, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.224462, 0, 1, 0, -1.47974, 0, 0, 1, -0.00516729, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.242142, 0, 1, 0, -1.43904, 0, 0, 1, -0.000212255, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.259823, 0, 1, 0, -1.39835, 0, 0, 1, 0.00474278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.277503, 0, 1, 0, -1.35766, 0, 0, 1, 0.00969781, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.295183, 0, 1, 0, -1.31697, 0, 0, 1, 0.0146528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.312863, 0, 1, 0, -1.27628, 0, 0, 1, 0.0196079, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.330544, 0, 1, 0, -1.23558, 0, 0, 1, 0.0245629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.348224, 0, 1, 0, -1.19489, 0, 0, 1, 0.0295179, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0785635, 0, 1, 0, -1.64606, 0, 0, 1, 0.0574544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0868773, 0, 1, 0, -1.60537, 0, 0, 1, 0.0738319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0951911, 0, 1, 0, -1.56468, 0, 0, 1, 0.0902093, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103505, 0, 1, 0, -1.52399, 0, 0, 1, 0.106587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111819, 0, 1, 0, -1.4833, 0, 0, 1, 0.122964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.120133, 0, 1, 0, -1.44261, 0, 0, 1, 0.139342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128446, 0, 1, 0, -1.40192, 0, 0, 1, 0.15572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13676, 0, 1, 0, -1.36123, 0, 0, 1, 0.172098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.145074, 0, 1, 0, -1.32054, 0, 0, 1, 0.188475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.153388, 0, 1, 0, -1.27985, 0, 0, 1, 0.204853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161702, 0, 1, 0, -1.23916, 0, 0, 1, 0.221231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170016, 0, 1, 0, -1.19847, 0, 0, 1, 0.237609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0991964, 0, 1, 0, -1.78191, 0, 0, 1, -0.119246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11196, 0, 1, 0, -1.73973, 0, 0, 1, -0.126409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124723, 0, 1, 0, -1.69756, 0, 0, 1, -0.133572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.137486, 0, 1, 0, -1.65538, 0, 0, 1, -0.140735, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15025, 0, 1, 0, -1.6132, 0, 0, 1, -0.147898, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.163338, 0, 1, 0, -1.57118, 0, 0, 1, -0.155338, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.176427, 0, 1, 0, -1.52915, 0, 0, 1, -0.162779, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.189515, 0, 1, 0, -1.48712, 0, 0, 1, -0.170219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.202604, 0, 1, 0, -1.44509, 0, 0, 1, -0.17766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.215703, 0, 1, 0, -1.40307, 0, 0, 1, -0.185109, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.228802, 0, 1, 0, -1.36105, 0, 0, 1, -0.192559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.241901, 0, 1, 0, -1.31903, 0, 0, 1, -0.200008, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.255, 0, 1, 0, -1.277, 0, 0, 1, -0.207458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.268099, 0, 1, 0, -1.23498, 0, 0, 1, -0.214907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.281198, 0, 1, 0, -1.19296, 0, 0, 1, -0.222356, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.294297, 0, 1, 0, -1.15094, 0, 0, 1, -0.229806, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.15375, 0, 1, 0, -1.6425, 0, 0, 1, -0.0249873, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17143, 0, 1, 0, -1.60181, 0, 0, 1, -0.0200322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.18911, 0, 1, 0, -1.56112, 0, 0, 1, -0.0150772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.20679, 0, 1, 0, -1.52043, 0, 0, 1, -0.0101222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.22447, 0, 1, 0, -1.47974, 0, 0, 1, -0.00516713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.24215, 0, 1, 0, -1.43904, 0, 0, 1, -0.000212174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.259831, 0, 1, 0, -1.39835, 0, 0, 1, 0.00474278, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.277511, 0, 1, 0, -1.35766, 0, 0, 1, 0.00969773, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.295191, 0, 1, 0, -1.31697, 0, 0, 1, 0.0146527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.312871, 0, 1, 0, -1.27628, 0, 0, 1, 0.0196076, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.330551, 0, 1, 0, -1.23558, 0, 0, 1, 0.0245626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.348232, 0, 1, 0, -1.19489, 0, 0, 1, 0.0295175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0785609, 0, 1, 0, -1.64606, 0, 0, 1, 0.0574544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0868748, 0, 1, 0, -1.60537, 0, 0, 1, 0.0738319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0951886, 0, 1, 0, -1.56468, 0, 0, 1, 0.0902094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103502, 0, 1, 0, -1.52399, 0, 0, 1, 0.106587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111816, 0, 1, 0, -1.4833, 0, 0, 1, 0.122964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.12013, 0, 1, 0, -1.44261, 0, 0, 1, 0.139342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128444, 0, 1, 0, -1.40192, 0, 0, 1, 0.15572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136758, 0, 1, 0, -1.36123, 0, 0, 1, 0.172098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.145072, 0, 1, 0, -1.32054, 0, 0, 1, 0.188476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153386, 0, 1, 0, -1.27985, 0, 0, 1, 0.204853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.1617, 0, 1, 0, -1.23916, 0, 0, 1, 0.221231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170014, 0, 1, 0, -1.19847, 0, 0, 1, 0.237609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0081337, 0, 1, 0, -2.39648, 0, 0, 1, -0.118354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000378429, 0, 1, 0, -2.33516, 0, 0, 1, -0.153283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0280043, 0, 1, 0, -2.28369, 0, 0, 1, -0.161339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0120125, 0, 1, 0, -2.35802, 0, 0, 1, -0.123608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0370436, 0, 1, 0, -2.27259, 0, 0, 1, -0.130853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0423245, 0, 1, 0, -2.27304, 0, 0, 1, -0.128202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850228, 0, 1, 0, -2.34301, 0, 0, 1, -0.110196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126979, 0, 1, 0, -2.3142, 0, 0, 1, -0.0512451, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136239, 0, 1, 0, -2.23099, 0, 0, 1, -0.0421112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134151, 0, 1, 0, -2.1677, 0, 0, 1, -0.0305427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12574, 0, 1, 0, -2.1689, 0, 0, 1, -0.0608425, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138299, 0, 1, 0, -2.17154, 0, 0, 1, -0.000190982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116355, 0, 1, 0, -2.24846, 0, 0, 1, -0.103244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118318, 0, 1, 0, -2.32515, 0, 0, 1, -0.0917142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130591, 0, 1, 0, -2.31439, 0, 0, 1, -0.0417081, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151517, 0, 1, 0, -2.22905, 0, 0, 1, -0.0341442, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127849, 0, 1, 0, -2.2496, 0, 0, 1, -0.0795048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153343, 0, 1, 0, -2.23191, 0, 0, 1, 0.0108303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121509, 0, 1, 0, -2.23613, 0, 0, 1, -0.0318433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124713, 0, 1, 0, -2.15827, 0, 0, 1, -0.0345058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10377, 0, 1, 0, -2.09571, 0, 0, 1, -0.0345517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118321, 0, 1, 0, -2.32515, 0, 0, 1, -0.0917143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000102661, 0, 1, 0, -2.4221, 0, 0, 1, -0.0467134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000238268, 0, 1, 0, -2.42163, 0, 0, 1, -0.0462688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -2.00071, 0, 0, 1, 0.0976974, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0649916, 0, 1, 0, -1.99807, 0, 0, 1, 0.0207287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.587466, 0, 1, 0, -1.65297, 0, 0, 1, 0.0438446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.563798, 0, 1, 0, -1.62298, 0, 0, 1, 0.00457321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.539057, 0, 1, 0, -1.59178, 0, 0, 1, 0.0426452, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.564632, 0, 1, 0, -1.61927, 0, 0, 1, 0.0778915, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0649913, 0, 1, 0, -1.99807, 0, 0, 1, 0.0207287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.58747, 0, 1, 0, -1.65297, 0, 0, 1, 0.0438404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.563793, 0, 1, 0, -1.62298, 0, 0, 1, 0.00456894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.539051, 0, 1, 0, -1.59178, 0, 0, 1, 0.0426409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.563902, 0, 1, 0, -1.62081, 0, 0, 1, 0.0838174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -8.92857e-08, 0, 1, 0, -2.00071, 0, 0, 1, 0.0976974, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0649916, 0, 1, 0, -1.99807, 0, 0, 1, 0.0207287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.587466, 0, 1, 0, -1.65297, 0, 0, 1, 0.0438446, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.563798, 0, 1, 0, -1.62298, 0, 0, 1, 0.00457321, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.539057, 0, 1, 0, -1.59178, 0, 0, 1, 0.0426452, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.564632, 0, 1, 0, -1.61927, 0, 0, 1, 0.0778915, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0649913, 0, 1, 0, -1.99807, 0, 0, 1, 0.0207287, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.58747, 0, 1, 0, -1.65297, 0, 0, 1, 0.0438404, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.563793, 0, 1, 0, -1.62298, 0, 0, 1, 0.00456894, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.539051, 0, 1, 0, -1.59178, 0, 0, 1, 0.0426409, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.563902, 0, 1, 0, -1.62081, 0, 0, 1, 0.0838174, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0081337, 0, 1, 0, -2.39648, 0, 0, 1, -0.118354, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000378429, 0, 1, 0, -2.33516, 0, 0, 1, -0.153283, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0280043, 0, 1, 0, -2.28369, 0, 0, 1, -0.161339, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0120125, 0, 1, 0, -2.35802, 0, 0, 1, -0.123608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0370436, 0, 1, 0, -2.27259, 0, 0, 1, -0.130853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0423245, 0, 1, 0, -2.27304, 0, 0, 1, -0.128202, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0850228, 0, 1, 0, -2.34301, 0, 0, 1, -0.110196, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126979, 0, 1, 0, -2.3142, 0, 0, 1, -0.0512451, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136239, 0, 1, 0, -2.23099, 0, 0, 1, -0.0421112, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134151, 0, 1, 0, -2.1677, 0, 0, 1, -0.0305427, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.12574, 0, 1, 0, -2.1689, 0, 0, 1, -0.0608425, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.138299, 0, 1, 0, -2.17154, 0, 0, 1, -0.000190982, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.116355, 0, 1, 0, -2.24846, 0, 0, 1, -0.103244, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.118318, 0, 1, 0, -2.32515, 0, 0, 1, -0.0917142, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.130591, 0, 1, 0, -2.31439, 0, 0, 1, -0.0417081, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151517, 0, 1, 0, -2.22905, 0, 0, 1, -0.0341442, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127849, 0, 1, 0, -2.2496, 0, 0, 1, -0.0795048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.153343, 0, 1, 0, -2.23191, 0, 0, 1, 0.0108303, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.121509, 0, 1, 0, -2.23613, 0, 0, 1, -0.0318433, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124713, 0, 1, 0, -2.15827, 0, 0, 1, -0.0345058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.10377, 0, 1, 0, -2.09571, 0, 0, 1, -0.0345517, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118321, 0, 1, 0, -2.32515, 0, 0, 1, -0.0917143, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000102661, 0, 1, 0, -2.4221, 0, 0, 1, -0.0467134, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.000238268, 0, 1, 0, -2.42163, 0, 0, 1, -0.0462688, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127627, 0, 1, 0, -1.32635, 0, 0, 1, 0.0955214, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152979, 0, 1, 0, -1.01052, 0, 0, 1, -0.0521962, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127636, 0, 1, 0, -1.32635, 0, 0, 1, 0.0955226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152975, 0, 1, 0, -1.01052, 0, 0, 1, -0.0521844, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0410892, 0, 1, 0, -2.36843, 0, 0, 1, 0.071968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0483365, 0, 1, 0, -2.34574, 0, 0, 1, 0.0795955, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0555837, 0, 1, 0, -2.32306, 0, 0, 1, 0.0872229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.062831, 0, 1, 0, -2.30037, 0, 0, 1, 0.0948503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0700782, 0, 1, 0, -2.27768, 0, 0, 1, 0.102478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0768372, 0, 1, 0, -2.25465, 0, 0, 1, 0.109458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0833434, 0, 1, 0, -2.23143, 0, 0, 1, 0.116104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0898496, 0, 1, 0, -2.20822, 0, 0, 1, 0.122749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0963559, 0, 1, 0, -2.185, 0, 0, 1, 0.129395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102862, 0, 1, 0, -2.16179, 0, 0, 1, 0.13604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.109368, 0, 1, 0, -2.13857, 0, 0, 1, 0.142686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115875, 0, 1, 0, -2.11536, 0, 0, 1, 0.149331, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.122606, 0, 1, 0, -2.09258, 0, 0, 1, 0.157122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.129447, 0, 1, 0, -2.07002, 0, 0, 1, 0.165471, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.136288, 0, 1, 0, -2.04747, 0, 0, 1, 0.17382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0410893, 0, 1, 0, -2.36843, 0, 0, 1, 0.071968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0483365, 0, 1, 0, -2.34574, 0, 0, 1, 0.0795954, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0555837, 0, 1, 0, -2.32306, 0, 0, 1, 0.0872229, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0628309, 0, 1, 0, -2.30037, 0, 0, 1, 0.0948503, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0700781, 0, 1, 0, -2.27768, 0, 0, 1, 0.102478, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0768371, 0, 1, 0, -2.25465, 0, 0, 1, 0.109458, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0833433, 0, 1, 0, -2.23143, 0, 0, 1, 0.116104, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0898496, 0, 1, 0, -2.20822, 0, 0, 1, 0.122749, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0963559, 0, 1, 0, -2.185, 0, 0, 1, 0.129395, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102862, 0, 1, 0, -2.16179, 0, 0, 1, 0.13604, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.109368, 0, 1, 0, -2.13857, 0, 0, 1, 0.142686, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.115875, 0, 1, 0, -2.11536, 0, 0, 1, 0.149331, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.122606, 0, 1, 0, -2.09258, 0, 0, 1, 0.157122, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.129447, 0, 1, 0, -2.07002, 0, 0, 1, 0.165471, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.136289, 0, 1, 0, -2.04747, 0, 0, 1, 0.17382, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143129, 0, 1, 0, -2.02491, 0, 0, 1, 0.182169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124456, 0, 1, 0, -1.99611, 0, 0, 1, 0.219932, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132489, 0, 1, 0, -2.04133, 0, 0, 1, 0.235541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1553, 0, 1, 0, -1.99772, 0, 0, 1, 0.177137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14313, 0, 1, 0, -2.02491, 0, 0, 1, 0.182169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124456, 0, 1, 0, -1.99611, 0, 0, 1, 0.219932, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132488, 0, 1, 0, -2.04133, 0, 0, 1, 0.235541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155301, 0, 1, 0, -1.99772, 0, 0, 1, 0.177137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143129, 0, 1, 0, -2.02491, 0, 0, 1, 0.182169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.124456, 0, 1, 0, -1.99611, 0, 0, 1, 0.219932, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.132489, 0, 1, 0, -2.04133, 0, 0, 1, 0.235541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1553, 0, 1, 0, -1.99772, 0, 0, 1, 0.177137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14313, 0, 1, 0, -2.02491, 0, 0, 1, 0.182169, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.124456, 0, 1, 0, -1.99611, 0, 0, 1, 0.219932, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.132488, 0, 1, 0, -2.04133, 0, 0, 1, 0.235541, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.155301, 0, 1, 0, -1.99772, 0, 0, 1, 0.177137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0751675, 0, 1, 0, -1.89999, 0, 0, 1, -0.081348, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0751674, 0, 1, 0, -1.89999, 0, 0, 1, -0.0813479, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117381, 0, 1, 0, -1.73544, 0, 0, 1, -0.0878264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.13031, 0, 1, 0, -1.69715, 0, 0, 1, -0.091363, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143239, 0, 1, 0, -1.65886, 0, 0, 1, -0.0948996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.156168, 0, 1, 0, -1.62057, 0, 0, 1, -0.0984362, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169096, 0, 1, 0, -1.58228, 0, 0, 1, -0.101973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182242, 0, 1, 0, -1.54409, 0, 0, 1, -0.105694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195388, 0, 1, 0, -1.5059, 0, 0, 1, -0.109416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.208534, 0, 1, 0, -1.4677, 0, 0, 1, -0.113137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221679, 0, 1, 0, -1.42951, 0, 0, 1, -0.116859, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.234832, 0, 1, 0, -1.39132, 0, 0, 1, -0.120586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.247985, 0, 1, 0, -1.35314, 0, 0, 1, -0.124314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.261138, 0, 1, 0, -1.31495, 0, 0, 1, -0.128042, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.27429, 0, 1, 0, -1.27676, 0, 0, 1, -0.131769, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.287443, 0, 1, 0, -1.23857, 0, 0, 1, -0.135497, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.300596, 0, 1, 0, -1.20038, 0, 0, 1, -0.139224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.313749, 0, 1, 0, -1.1622, 0, 0, 1, -0.142952, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.326901, 0, 1, 0, -1.12401, 0, 0, 1, -0.146679, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135565, 0, 1, 0, -1.68897, 0, 0, 1, -0.0564068, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.14866, 0, 1, 0, -1.65457, 0, 0, 1, -0.056317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161754, 0, 1, 0, -1.62016, 0, 0, 1, -0.0562272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174849, 0, 1, 0, -1.58576, 0, 0, 1, -0.0561373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187943, 0, 1, 0, -1.55135, 0, 0, 1, -0.0560475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201146, 0, 1, 0, -1.517, 0, 0, 1, -0.0560501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.214349, 0, 1, 0, -1.48264, 0, 0, 1, -0.0560527, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.227552, 0, 1, 0, -1.44829, 0, 0, 1, -0.0560554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240755, 0, 1, 0, -1.41393, 0, 0, 1, -0.056058, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.253961, 0, 1, 0, -1.37958, 0, 0, 1, -0.0560637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.267168, 0, 1, 0, -1.34522, 0, 0, 1, -0.0560694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.280374, 0, 1, 0, -1.31087, 0, 0, 1, -0.0560751, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.293581, 0, 1, 0, -1.27652, 0, 0, 1, -0.0560807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.306787, 0, 1, 0, -1.24216, 0, 0, 1, -0.0560864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.319994, 0, 1, 0, -1.20781, 0, 0, 1, -0.0560921, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.3332, 0, 1, 0, -1.17346, 0, 0, 1, -0.0560978, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.346407, 0, 1, 0, -1.1391, 0, 0, 1, -0.0561035, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.128687, 0, 1, 0, -1.64369, 0, 0, 1, 0.00249327, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143245, 0, 1, 0, -1.603, 0, 0, 1, 0.0112558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.157803, 0, 1, 0, -1.56231, 0, 0, 1, 0.0200183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.172361, 0, 1, 0, -1.52161, 0, 0, 1, 0.0287808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.186919, 0, 1, 0, -1.48092, 0, 0, 1, 0.0375434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201477, 0, 1, 0, -1.44023, 0, 0, 1, 0.0463059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.216035, 0, 1, 0, -1.39954, 0, 0, 1, 0.0550685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.230593, 0, 1, 0, -1.35885, 0, 0, 1, 0.0638311, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.245151, 0, 1, 0, -1.31816, 0, 0, 1, 0.0725936, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.25971, 0, 1, 0, -1.27747, 0, 0, 1, 0.0813562, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.274268, 0, 1, 0, -1.23678, 0, 0, 1, 0.0901188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.288826, 0, 1, 0, -1.19608, 0, 0, 1, 0.0988814, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.303384, 0, 1, 0, -1.15539, 0, 0, 1, 0.107644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103624, 0, 1, 0, -1.64487, 0, 0, 1, 0.0299738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11506, 0, 1, 0, -1.60418, 0, 0, 1, 0.0425438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126496, 0, 1, 0, -1.56349, 0, 0, 1, 0.0551139, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.137932, 0, 1, 0, -1.5228, 0, 0, 1, 0.0676838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.149367, 0, 1, 0, -1.48211, 0, 0, 1, 0.0802539, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.160804, 0, 1, 0, -1.44142, 0, 0, 1, 0.0928241, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.17224, 0, 1, 0, -1.40073, 0, 0, 1, 0.105394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.183676, 0, 1, 0, -1.36004, 0, 0, 1, 0.117964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.195112, 0, 1, 0, -1.31935, 0, 0, 1, 0.130535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.206548, 0, 1, 0, -1.27866, 0, 0, 1, 0.143105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.217984, 0, 1, 0, -1.23797, 0, 0, 1, 0.155675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.22942, 0, 1, 0, -1.19728, 0, 0, 1, 0.168245, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240856, 0, 1, 0, -1.15659, 0, 0, 1, 0.180815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0261861, 0, 1, 0, -1.64606, 0, 0, 1, 0.0574544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0289574, 0, 1, 0, -1.60537, 0, 0, 1, 0.0738319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0317287, 0, 1, 0, -1.56468, 0, 0, 1, 0.0902094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0344999, 0, 1, 0, -1.52399, 0, 0, 1, 0.106587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0372712, 0, 1, 0, -1.4833, 0, 0, 1, 0.122964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0400425, 0, 1, 0, -1.44261, 0, 0, 1, 0.139342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0428138, 0, 1, 0, -1.40192, 0, 0, 1, 0.15572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0455852, 0, 1, 0, -1.36123, 0, 0, 1, 0.172098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0483565, 0, 1, 0, -1.32054, 0, 0, 1, 0.188476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0511278, 0, 1, 0, -1.27985, 0, 0, 1, 0.204853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0538991, 0, 1, 0, -1.23916, 0, 0, 1, 0.221231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0566704, 0, 1, 0, -1.19847, 0, 0, 1, 0.237609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0594417, 0, 1, 0, -1.15778, 0, 0, 1, 0.253987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0261887, 0, 1, 0, -1.64606, 0, 0, 1, 0.0574544, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.02896, 0, 1, 0, -1.60537, 0, 0, 1, 0.0738319, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0317312, 0, 1, 0, -1.56468, 0, 0, 1, 0.0902094, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0345025, 0, 1, 0, -1.52399, 0, 0, 1, 0.106587, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0372738, 0, 1, 0, -1.4833, 0, 0, 1, 0.122964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.040045, 0, 1, 0, -1.44261, 0, 0, 1, 0.139342, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0428163, 0, 1, 0, -1.40192, 0, 0, 1, 0.15572, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0455876, 0, 1, 0, -1.36123, 0, 0, 1, 0.172098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0483589, 0, 1, 0, -1.32054, 0, 0, 1, 0.188476, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0511302, 0, 1, 0, -1.27985, 0, 0, 1, 0.204853, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0539015, 0, 1, 0, -1.23916, 0, 0, 1, 0.221231, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0566727, 0, 1, 0, -1.19847, 0, 0, 1, 0.237609, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.059444, 0, 1, 0, -1.15778, 0, 0, 1, 0.253987, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103623, 0, 1, 0, -1.64487, 0, 0, 1, 0.0299738, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115059, 0, 1, 0, -1.60418, 0, 0, 1, 0.0425438, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126495, 0, 1, 0, -1.56349, 0, 0, 1, 0.0551138, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.137931, 0, 1, 0, -1.5228, 0, 0, 1, 0.0676838, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.149366, 0, 1, 0, -1.48211, 0, 0, 1, 0.0802538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.160802, 0, 1, 0, -1.44142, 0, 0, 1, 0.092824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172238, 0, 1, 0, -1.40073, 0, 0, 1, 0.105394, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.183674, 0, 1, 0, -1.36004, 0, 0, 1, 0.117964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195111, 0, 1, 0, -1.31935, 0, 0, 1, 0.130535, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.206547, 0, 1, 0, -1.27866, 0, 0, 1, 0.143105, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217983, 0, 1, 0, -1.23797, 0, 0, 1, 0.155675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.229419, 0, 1, 0, -1.19728, 0, 0, 1, 0.168245, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240855, 0, 1, 0, -1.15659, 0, 0, 1, 0.180815, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.128682, 0, 1, 0, -1.64369, 0, 0, 1, 0.00249328, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14324, 0, 1, 0, -1.603, 0, 0, 1, 0.0112558, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.157798, 0, 1, 0, -1.56231, 0, 0, 1, 0.0200183, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.172356, 0, 1, 0, -1.52161, 0, 0, 1, 0.0287807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186914, 0, 1, 0, -1.48092, 0, 0, 1, 0.0375432, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201472, 0, 1, 0, -1.44023, 0, 0, 1, 0.0463059, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.21603, 0, 1, 0, -1.39954, 0, 0, 1, 0.0550685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.230589, 0, 1, 0, -1.35885, 0, 0, 1, 0.0638311, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.245147, 0, 1, 0, -1.31816, 0, 0, 1, 0.0725937, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.259705, 0, 1, 0, -1.27747, 0, 0, 1, 0.0813563, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.274263, 0, 1, 0, -1.23678, 0, 0, 1, 0.0901189, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.288821, 0, 1, 0, -1.19608, 0, 0, 1, 0.0988816, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.303379, 0, 1, 0, -1.15539, 0, 0, 1, 0.107644, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135562, 0, 1, 0, -1.68897, 0, 0, 1, -0.0564069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.148656, 0, 1, 0, -1.65457, 0, 0, 1, -0.056317, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.16175, 0, 1, 0, -1.62016, 0, 0, 1, -0.0562272, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174845, 0, 1, 0, -1.58576, 0, 0, 1, -0.0561373, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187939, 0, 1, 0, -1.55135, 0, 0, 1, -0.0560475, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.201142, 0, 1, 0, -1.517, 0, 0, 1, -0.0560501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.214345, 0, 1, 0, -1.48264, 0, 0, 1, -0.0560528, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.227548, 0, 1, 0, -1.44829, 0, 0, 1, -0.0560554, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240751, 0, 1, 0, -1.41393, 0, 0, 1, -0.0560581, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.253958, 0, 1, 0, -1.37958, 0, 0, 1, -0.0560637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.267164, 0, 1, 0, -1.34523, 0, 0, 1, -0.0560694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.280371, 0, 1, 0, -1.31087, 0, 0, 1, -0.056075, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.293577, 0, 1, 0, -1.27652, 0, 0, 1, -0.0560807, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.306784, 0, 1, 0, -1.24216, 0, 0, 1, -0.0560863, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.31999, 0, 1, 0, -1.20781, 0, 0, 1, -0.056092, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.333196, 0, 1, 0, -1.17346, 0, 0, 1, -0.0560976, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.346403, 0, 1, 0, -1.1391, 0, 0, 1, -0.0561033, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117381, 0, 1, 0, -1.73544, 0, 0, 1, -0.0878264, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13031, 0, 1, 0, -1.69715, 0, 0, 1, -0.091363, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.143239, 0, 1, 0, -1.65886, 0, 0, 1, -0.0948996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.156168, 0, 1, 0, -1.62057, 0, 0, 1, -0.0984361, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.169097, 0, 1, 0, -1.58228, 0, 0, 1, -0.101973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.182243, 0, 1, 0, -1.54409, 0, 0, 1, -0.105694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.195388, 0, 1, 0, -1.5059, 0, 0, 1, -0.109416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.208534, 0, 1, 0, -1.46771, 0, 0, 1, -0.113137, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.22168, 0, 1, 0, -1.42951, 0, 0, 1, -0.116859, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.234833, 0, 1, 0, -1.39133, 0, 0, 1, -0.120586, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.247985, 0, 1, 0, -1.35314, 0, 0, 1, -0.124314, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.261138, 0, 1, 0, -1.31495, 0, 0, 1, -0.128042, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.274291, 0, 1, 0, -1.27676, 0, 0, 1, -0.131769, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.287444, 0, 1, 0, -1.23857, 0, 0, 1, -0.135497, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.300596, 0, 1, 0, -1.20038, 0, 0, 1, -0.139224, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.313749, 0, 1, 0, -1.1622, 0, 0, 1, -0.142952, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.326902, 0, 1, 0, -1.12401, 0, 0, 1, -0.14668, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0661341, 0, 1, 0, -1.78537, 0, 0, 1, -0.13263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0746436, 0, 1, 0, -1.74273, 0, 0, 1, -0.140636, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.083153, 0, 1, 0, -1.70009, 0, 0, 1, -0.148643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0916625, 0, 1, 0, -1.65745, 0, 0, 1, -0.156649, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100172, 0, 1, 0, -1.6148, 0, 0, 1, -0.164656, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108898, 0, 1, 0, -1.57226, 0, 0, 1, -0.172847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.117624, 0, 1, 0, -1.52971, 0, 0, 1, -0.181038, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.126351, 0, 1, 0, -1.48717, 0, 0, 1, -0.18923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135077, 0, 1, 0, -1.44463, 0, 0, 1, -0.197421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.14381, 0, 1, 0, -1.40208, 0, 0, 1, -0.205619, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.152544, 0, 1, 0, -1.35954, 0, 0, 1, -0.213816, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.161277, 0, 1, 0, -1.317, 0, 0, 1, -0.222013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.17001, 0, 1, 0, -1.27446, 0, 0, 1, -0.230211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178743, 0, 1, 0, -1.23192, 0, 0, 1, -0.238408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.187477, 0, 1, 0, -1.18938, 0, 0, 1, -0.246606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.19621, 0, 1, 0, -1.14684, 0, 0, 1, -0.254803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.204943, 0, 1, 0, -1.1043, 0, 0, 1, -0.263001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.033067, 0, 1, 0, -1.78884, 0, 0, 1, -0.146014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0373226, 0, 1, 0, -1.74573, 0, 0, 1, -0.154864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0415782, 0, 1, 0, -1.70262, 0, 0, 1, -0.163714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0458338, 0, 1, 0, -1.65951, 0, 0, 1, -0.172563, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0500894, 0, 1, 0, -1.6164, 0, 0, 1, -0.181413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0544534, 0, 1, 0, -1.57334, 0, 0, 1, -0.190355, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0588174, 0, 1, 0, -1.53028, 0, 0, 1, -0.199298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0631814, 0, 1, 0, -1.48722, 0, 0, 1, -0.20824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0675454, 0, 1, 0, -1.44416, 0, 0, 1, -0.217182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0719129, 0, 1, 0, -1.4011, 0, 0, 1, -0.226128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0762804, 0, 1, 0, -1.35804, 0, 0, 1, -0.235073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0806479, 0, 1, 0, -1.31498, 0, 0, 1, -0.244019, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0850154, 0, 1, 0, -1.27192, 0, 0, 1, -0.252964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0893829, 0, 1, 0, -1.22886, 0, 0, 1, -0.261909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0937504, 0, 1, 0, -1.1858, 0, 0, 1, -0.270855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0981179, 0, 1, 0, -1.14274, 0, 0, 1, -0.2798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.102485, 0, 1, 0, -1.09968, 0, 0, 1, -0.288745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0330655, 0, 1, 0, -1.78884, 0, 0, 1, -0.146014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0373188, 0, 1, 0, -1.74573, 0, 0, 1, -0.154864, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.041572, 0, 1, 0, -1.70262, 0, 0, 1, -0.163714, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0458253, 0, 1, 0, -1.65951, 0, 0, 1, -0.172564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0500786, 0, 1, 0, -1.6164, 0, 0, 1, -0.181413, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0544403, 0, 1, 0, -1.57334, 0, 0, 1, -0.190356, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0588019, 0, 1, 0, -1.53028, 0, 0, 1, -0.199298, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0631636, 0, 1, 0, -1.48722, 0, 0, 1, -0.20824, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0675253, 0, 1, 0, -1.44416, 0, 0, 1, -0.217182, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0718905, 0, 1, 0, -1.4011, 0, 0, 1, -0.226128, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0762557, 0, 1, 0, -1.35804, 0, 0, 1, -0.235073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0806209, 0, 1, 0, -1.31498, 0, 0, 1, -0.244018, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0849861, 0, 1, 0, -1.27192, 0, 0, 1, -0.252964, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0893513, 0, 1, 0, -1.22886, 0, 0, 1, -0.261909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0937165, 0, 1, 0, -1.1858, 0, 0, 1, -0.270855, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0980817, 0, 1, 0, -1.14274, 0, 0, 1, -0.2798, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.102447, 0, 1, 0, -1.09968, 0, 0, 1, -0.288745, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.066131, 0, 1, 0, -1.78537, 0, 0, 1, -0.13263, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0746392, 0, 1, 0, -1.74273, 0, 0, 1, -0.140637, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0831475, 0, 1, 0, -1.70009, 0, 0, 1, -0.148643, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0916558, 0, 1, 0, -1.65745, 0, 0, 1, -0.156649, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100164, 0, 1, 0, -1.6148, 0, 0, 1, -0.164656, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108889, 0, 1, 0, -1.57226, 0, 0, 1, -0.172847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.117614, 0, 1, 0, -1.52971, 0, 0, 1, -0.181038, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.126339, 0, 1, 0, -1.48717, 0, 0, 1, -0.18923, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.135065, 0, 1, 0, -1.44462, 0, 0, 1, -0.197421, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.143797, 0, 1, 0, -1.40208, 0, 0, 1, -0.205618, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.152529, 0, 1, 0, -1.35954, 0, 0, 1, -0.213816, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.161261, 0, 1, 0, -1.317, 0, 0, 1, -0.222013, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.169993, 0, 1, 0, -1.27446, 0, 0, 1, -0.230211, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.178725, 0, 1, 0, -1.23192, 0, 0, 1, -0.238408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.187457, 0, 1, 0, -1.18938, 0, 0, 1, -0.246606, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.196189, 0, 1, 0, -1.14684, 0, 0, 1, -0.254803, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.204921, 0, 1, 0, -1.1043, 0, 0, 1, -0.263, 0, 0, 0, 1)
        ]
    }
    MorphTarget {
        id: blink_morphtarget815
        objectName: "blink"
        weight: node.morph_blink
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: happy_eyes_morphtarget816
        objectName: "happy_eyes"
        weight: node.morph_happy_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: focus_eyes_morphtarget817
        objectName: "focus_eyes"
        weight: node.morph_focus_eyes
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_open_morphtarget818
        objectName: "talk_open"
        weight: node.morph_talk_open
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: laugh_morphtarget819
        objectName: "laugh"
        weight: node.morph_laugh
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: smile_morphtarget820
        objectName: "smile"
        weight: node.morph_smile
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_wide_morphtarget821
        objectName: "talk_wide"
        weight: node.morph_talk_wide
        attributes: MorphTarget.Position
    }
    MorphTarget {
        id: talk_round_morphtarget822
        objectName: "talk_round"
        weight: node.morph_talk_round
        attributes: MorphTarget.Position
    }

    // Nodes:
    Node {
        id: root
        objectName: "ROOT"
        Node {
            id: motion_root
            objectName: "motion_root"
            Node {
                id: joint_001
                objectName: "joint_001"
            }
            Node {
                id: center
                objectName: "center"
                position: Qt.vector3d(0, 1.21526, 0)
                Node {
                    id: joint_003
                    objectName: "joint_003"
                    position: Qt.vector3d(0, 0.0285713, 0)
                    Node {
                        id: waist
                        objectName: "waist"
                        position: Qt.vector3d(0, 0.179124, -0.0295817)
                        Node {
                            id: joint_011
                            objectName: "joint_011"
                            position: Qt.vector3d(0, 0.0561299, 0.0486109)
                            Node {
                                id: joint_042
                                objectName: "joint_042"
                                position: Qt.vector3d(0.132067, -0.0935497, -0.0053082)
                                Node {
                                    id: joint_043
                                    objectName: "joint_043"
                                    Node {
                                        id: joint_044
                                        objectName: "joint_044"
                                        position: Qt.vector3d(0.0253576, -0.592317, 0.0287709)
                                        Node {
                                            id: joint_045
                                            objectName: "joint_045"
                                            position: Qt.vector3d(0.0258606, -0.630554, -0.0265833)
                                            Node {
                                                id: joint_046
                                                objectName: "joint_046"
                                                position: Qt.vector3d(-0.0203475, -0.170031, 0.170379)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_047
                                    objectName: "joint_047"
                                    position: Qt.vector3d(0, 0, 2.12874e-09)
                                    Node {
                                        id: joint_048
                                        objectName: "joint_048"
                                        position: Qt.vector3d(0.0126788, -0.296158, 0.0143858)
                                        Node {
                                            id: joint_125
                                            objectName: "joint_125"
                                            position: Qt.vector3d(0.00823326, -0.0788548, 0.0240894)
                                            Node {
                                                id: joint_298
                                                objectName: "joint_298"
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_049
                                        objectName: "joint_049"
                                        position: Qt.vector3d(0.0253576, -0.592317, 0.0287709)
                                        Node {
                                            id: joint_050
                                            objectName: "joint_050"
                                            position: Qt.vector3d(0.0380189, -0.183792, -0.0377035)
                                        }
                                        Node {
                                            id: joint_052
                                            objectName: "joint_052"
                                            position: Qt.vector3d(0.0258606, -0.630554, -0.0265833)
                                            Node {
                                                id: joint_054
                                                objectName: "joint_054"
                                                position: Qt.vector3d(-0.00819182, -0.195621, 0.0866064)
                                            }
                                        }
                                        Node {
                                            id: joint_053
                                            objectName: "joint_053"
                                            position: Qt.vector3d(0.0258605, -0.630554, -0.0265838)
                                        }
                                    }
                                    Node {
                                        id: joint_051
                                        objectName: "joint_051"
                                        position: Qt.vector3d(0.0253576, -0.592317, 0.0287708)
                                    }
                                }
                            }
                            Node {
                                id: joint_075
                                objectName: "joint_075"
                                position: Qt.vector3d(-0.132067, -0.0935496, -0.00530782)
                                Node {
                                    id: joint_076
                                    objectName: "joint_076"
                                    Node {
                                        id: joint_077
                                        objectName: "joint_077"
                                        position: Qt.vector3d(-0.0253572, -0.592318, 0.0287526)
                                        Node {
                                            id: joint_078
                                            objectName: "joint_078"
                                            position: Qt.vector3d(-0.025861, -0.630554, -0.0265653)
                                            Node {
                                                id: joint_079
                                                objectName: "joint_079"
                                                position: Qt.vector3d(0.0203475, -0.170029, 0.170379)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: joint_080
                                    objectName: "joint_080"
                                    position: Qt.vector3d(0, 0, 1.06437e-09)
                                    Node {
                                        id: joint_081
                                        objectName: "joint_081"
                                        position: Qt.vector3d(-0.0126785, -0.296159, 0.0143763)
                                        Node {
                                            id: joint_130
                                            objectName: "joint_130"
                                            position: Qt.vector3d(-0.00822917, -0.0788552, 0.0240868)
                                            Node {
                                                id: joint_300
                                                objectName: "joint_300"
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_082
                                        objectName: "joint_082"
                                        position: Qt.vector3d(-0.0253572, -0.592318, 0.0287526)
                                        Node {
                                            id: joint_083
                                            objectName: "joint_083"
                                            position: Qt.vector3d(-0.0380193, -0.183793, -0.0376981)
                                        }
                                        Node {
                                            id: joint_085
                                            objectName: "joint_085"
                                            position: Qt.vector3d(-0.025861, -0.630554, -0.0265653)
                                            Node {
                                                id: joint_087
                                                objectName: "joint_087"
                                                position: Qt.vector3d(0.00819208, -0.195618, 0.086612)
                                            }
                                        }
                                        Node {
                                            id: joint_086
                                            objectName: "joint_086"
                                            position: Qt.vector3d(-0.0258609, -0.630554, -0.0265658)
                                        }
                                    }
                                    Node {
                                        id: joint_084
                                        objectName: "joint_084"
                                        position: Qt.vector3d(-0.0253572, -0.592318, 0.0287526)
                                    }
                                }
                            }
                            Node {
                                id: joint_123
                                objectName: "joint_123"
                                position: Qt.vector3d(0.116847, -0.0514909, -0.11067)
                            }
                            Node {
                                id: joint_124
                                objectName: "joint_124"
                                position: Qt.vector3d(0.127627, -0.152733, -0.114551)
                                Node {
                                    id: joint_297
                                    objectName: "joint_297"
                                }
                            }
                            Node {
                                id: joint_128
                                objectName: "joint_128"
                                position: Qt.vector3d(-0.116844, -0.0514905, -0.11067)
                            }
                            Node {
                                id: joint_129
                                objectName: "joint_129"
                                position: Qt.vector3d(-0.127636, -0.152732, -0.114552)
                                Node {
                                    id: joint_299
                                    objectName: "joint_299"
                                }
                            }
                        }
                        Node {
                            id: spine
                            objectName: "spine"
                            position: Qt.vector3d(0, 0.0561299, 0.0486109)
                            Node {
                                id: chest
                                objectName: "chest"
                                position: Qt.vector3d(1.78571e-08, 0.127501, 0.00671939)
                                Node {
                                    id: upper_chest
                                    objectName: "upper_chest"
                                    position: Qt.vector3d(0, 0.146977, 0.000488909)
                                    Node {
                                        id: neck
                                        objectName: "neck"
                                        position: Qt.vector3d(-3.57143e-08, 0.251631, -0.061639)
                                        Node {
                                            id: head
                                            objectName: "head"
                                            position: Qt.vector3d(0, 0.111211, 0.0106489)
                                            Node {
                                                id: joint_017
                                                objectName: "joint_017"
                                                position: Qt.vector3d(1.78571e-08, 0.420979, 0.0466872)
                                            }
                                            Node {
                                                id: eye_l
                                                objectName: "eye_l"
                                                position: Qt.vector3d(0.0470923, 0.107292, 0.0247526)
                                                Node {
                                                    id: joint_019
                                                    objectName: "joint_019"
                                                    position: Qt.vector3d(0.0182453, -0.00568036, 0.0860362)
                                                }
                                            }
                                            Node {
                                                id: eye_r
                                                objectName: "eye_r"
                                                position: Qt.vector3d(-0.0470921, 0.107295, 0.0247526)
                                                Node {
                                                    id: joint_021
                                                    objectName: "joint_021"
                                                    position: Qt.vector3d(-0.0182455, -0.00568349, 0.0860362)
                                                }
                                            }
                                            Node {
                                                id: joint_120
                                                objectName: "joint_120"
                                                position: Qt.vector3d(-1.78571e-08, 0.00317328, 0.111372)
                                            }
                                            Node {
                                                id: joint_121
                                                objectName: "joint_121"
                                                position: Qt.vector3d(-1.78571e-08, 0.0120999, 0.113216)
                                            }
                                            Node {
                                                id: joint_122
                                                objectName: "joint_122"
                                                position: Qt.vector3d(0.0120826, 0.00426728, 0.128309)
                                            }
                                            Node {
                                                id: joint_126
                                                objectName: "joint_126"
                                                position: Qt.vector3d(1.05357e-06, 0.00494031, 0.132851)
                                            }
                                            Node {
                                                id: joint_127
                                                objectName: "joint_127"
                                                position: Qt.vector3d(-0.0120826, 0.00426728, 0.128309)
                                            }
                                            Node {
                                                id: joint_227
                                                objectName: "joint_227"
                                                position: Qt.vector3d(-0.00813368, 0.28007, 0.143107)
                                                Node {
                                                    id: joint_228
                                                    objectName: "joint_228"
                                                    position: Qt.vector3d(0.00851213, -0.0613134, 0.0349288)
                                                    Node {
                                                        id: joint_229
                                                        objectName: "joint_229"
                                                        position: Qt.vector3d(0.0276259, -0.0514709, 0.00805635)
                                                        Node {
                                                            id: joint_275
                                                            objectName: "joint_275"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_274
                                                        objectName: "joint_274"
                                                    }
                                                }
                                                Node {
                                                    id: joint_273
                                                    objectName: "joint_273"
                                                }
                                            }
                                            Node {
                                                id: joint_230
                                                objectName: "joint_230"
                                                position: Qt.vector3d(0.0120125, 0.241615, 0.14836)
                                                Node {
                                                    id: joint_231
                                                    objectName: "joint_231"
                                                    position: Qt.vector3d(0.0250311, -0.085434, 0.00724556)
                                                    Node {
                                                        id: joint_277
                                                        objectName: "joint_277"
                                                    }
                                                }
                                                Node {
                                                    id: joint_232
                                                    objectName: "joint_232"
                                                    position: Qt.vector3d(-0.054337, -0.0849827, 0.00459419)
                                                    Node {
                                                        id: joint_278
                                                        objectName: "joint_278"
                                                    }
                                                }
                                                Node {
                                                    id: joint_276
                                                    objectName: "joint_276"
                                                }
                                            }
                                            Node {
                                                id: joint_233
                                                objectName: "joint_233"
                                                position: Qt.vector3d(-0.0850228, 0.226601, 0.134949)
                                                Node {
                                                    id: joint_279
                                                    objectName: "joint_279"
                                                }
                                            }
                                            Node {
                                                id: joint_234
                                                objectName: "joint_234"
                                                position: Qt.vector3d(0.126979, 0.197798, 0.0759978)
                                                Node {
                                                    id: joint_235
                                                    objectName: "joint_235"
                                                    position: Qt.vector3d(0.00925987, -0.083219, -0.00913395)
                                                    Node {
                                                        id: joint_236
                                                        objectName: "joint_236"
                                                        position: Qt.vector3d(-0.00208778, -0.0632834, -0.0115685)
                                                        Node {
                                                            id: joint_282
                                                            objectName: "joint_282"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_237
                                                        objectName: "joint_237"
                                                        position: Qt.vector3d(-0.0104988, -0.0620827, 0.0187313)
                                                        Node {
                                                            id: joint_283
                                                            objectName: "joint_283"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_238
                                                        objectName: "joint_238"
                                                        position: Qt.vector3d(0.00205983, -0.0594412, -0.0419202)
                                                        Node {
                                                            id: joint_284
                                                            objectName: "joint_284"
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_281
                                                        objectName: "joint_281"
                                                    }
                                                }
                                                Node {
                                                    id: joint_239
                                                    objectName: "joint_239"
                                                    position: Qt.vector3d(-0.0106236, -0.0657425, 0.0519988)
                                                    Node {
                                                        id: joint_285
                                                        objectName: "joint_285"
                                                    }
                                                }
                                                Node {
                                                    id: joint_280
                                                    objectName: "joint_280"
                                                }
                                            }
                                            Node {
                                                id: joint_240
                                                objectName: "joint_240"
                                                position: Qt.vector3d(0.118318, 0.208742, 0.116467)
                                                Node {
                                                    id: joint_286
                                                    objectName: "joint_286"
                                                }
                                            }
                                            Node {
                                                id: joint_241
                                                objectName: "joint_241"
                                                position: Qt.vector3d(-0.130591, 0.197982, 0.0664607)
                                                Node {
                                                    id: joint_242
                                                    objectName: "joint_242"
                                                    position: Qt.vector3d(-0.0209265, -0.0853417, -0.00756384)
                                                    Node {
                                                        id: joint_288
                                                        objectName: "joint_288"
                                                    }
                                                }
                                                Node {
                                                    id: joint_243
                                                    objectName: "joint_243"
                                                    position: Qt.vector3d(0.00274163, -0.0647883, 0.0377967)
                                                    Node {
                                                        id: joint_289
                                                        objectName: "joint_289"
                                                    }
                                                }
                                                Node {
                                                    id: joint_244
                                                    objectName: "joint_244"
                                                    position: Qt.vector3d(-0.0227525, -0.0824788, -0.0525384)
                                                    Node {
                                                        id: joint_290
                                                        objectName: "joint_290"
                                                    }
                                                }
                                                Node {
                                                    id: joint_287
                                                    objectName: "joint_287"
                                                }
                                            }
                                            Node {
                                                id: joint_245
                                                objectName: "joint_245"
                                                position: Qt.vector3d(-0.121509, 0.119721, 0.0565959)
                                                Node {
                                                    id: joint_246
                                                    objectName: "joint_246"
                                                    position: Qt.vector3d(-0.00320416, -0.0778607, 0.00266255)
                                                    Node {
                                                        id: joint_247
                                                        objectName: "joint_247"
                                                        position: Qt.vector3d(0.0209427, -0.0625617, 4.58573e-05)
                                                        Node {
                                                            id: joint_293
                                                            objectName: "joint_293"
                                                        }
                                                    }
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
                                                id: joint_248
                                                objectName: "joint_248"
                                                position: Qt.vector3d(-0.118321, 0.208741, 0.116467)
                                                Node {
                                                    id: joint_294
                                                    objectName: "joint_294"
                                                }
                                            }
                                            Node {
                                                id: joint_249
                                                objectName: "joint_249"
                                                position: Qt.vector3d(0.000102679, 0.305692, 0.071466)
                                                Node {
                                                    id: joint_295
                                                    objectName: "joint_295"
                                                }
                                            }
                                            Node {
                                                id: joint_250
                                                objectName: "joint_250"
                                                position: Qt.vector3d(0.000238286, 0.30522, 0.0710214)
                                                Node {
                                                    id: joint_296
                                                    objectName: "joint_296"
                                                }
                                            }
                                            Node {
                                                id: joint_301
                                                objectName: "joint_301"
                                                position: Qt.vector3d(0.0410892, 0.252023, -0.0472154)
                                                Node {
                                                    id: joint_302
                                                    objectName: "joint_302"
                                                    position: Qt.vector3d(0.00724726, -0.0226876, -0.00762744)
                                                    Node {
                                                        id: joint_303
                                                        objectName: "joint_303"
                                                        position: Qt.vector3d(0.00724726, -0.0226871, -0.00762744)
                                                        Node {
                                                            id: joint_304
                                                            objectName: "joint_304"
                                                            position: Qt.vector3d(0.00724726, -0.0226874, -0.00762744)
                                                            Node {
                                                                id: joint_305
                                                                objectName: "joint_305"
                                                                position: Qt.vector3d(0.00724726, -0.0226875, -0.00762744)
                                                                Node {
                                                                    id: joint_306
                                                                    objectName: "joint_306"
                                                                    position: Qt.vector3d(0.00675894, -0.0230349, -0.00698039)
                                                                    Node {
                                                                        id: joint_307
                                                                        objectName: "joint_307"
                                                                        position: Qt.vector3d(0.00650623, -0.0232149, -0.00664554)
                                                                        Node {
                                                                            id: joint_308
                                                                            objectName: "joint_308"
                                                                            position: Qt.vector3d(0.00650622, -0.0232143, -0.00664555)
                                                                            Node {
                                                                                id: joint_309
                                                                                objectName: "joint_309"
                                                                                position: Qt.vector3d(0.00650623, -0.0232147, -0.00664554)
                                                                                Node {
                                                                                    id: joint_310
                                                                                    objectName: "joint_310"
                                                                                    position: Qt.vector3d(0.00650623, -0.0232147, -0.00664554)
                                                                                    Node {
                                                                                        id: joint_311
                                                                                        objectName: "joint_311"
                                                                                        position: Qt.vector3d(0.00650622, -0.0232149, -0.00664554)
                                                                                        Node {
                                                                                            id: joint_312
                                                                                            objectName: "joint_312"
                                                                                            position: Qt.vector3d(0.00650623, -0.0232145, -0.00664556)
                                                                                            Node {
                                                                                                id: joint_313
                                                                                                objectName: "joint_313"
                                                                                                position: Qt.vector3d(0.00673134, -0.0227742, -0.00779051)
                                                                                                Node {
                                                                                                    id: joint_314
                                                                                                    objectName: "joint_314"
                                                                                                    position: Qt.vector3d(0.00684119, -0.0225589, -0.00834911)
                                                                                                    Node {
                                                                                                        id: joint_315
                                                                                                        objectName: "joint_315"
                                                                                                        position: Qt.vector3d(0.00684117, -0.022559, -0.00834916)
                                                                                                        Node {
                                                                                                            id: joint_331
                                                                                                            objectName: "joint_331"
                                                                                                            position: Qt.vector3d(0.00684119, -0.0225589, -0.00834915)
                                                                                                            Node {
                                                                                                                id: joint_332
                                                                                                                objectName: "joint_332"
                                                                                                                position: Qt.vector3d(-0.0186739, -0.0287982, -0.0377629)
                                                                                                                Node {
                                                                                                                    id: joint_340
                                                                                                                    objectName: "joint_340"
                                                                                                                }
                                                                                                            }
                                                                                                            Node {
                                                                                                                id: joint_333
                                                                                                                objectName: "joint_333"
                                                                                                                position: Qt.vector3d(-0.0106409, 0.0164232, -0.053372)
                                                                                                                Node {
                                                                                                                    id: joint_341
                                                                                                                    objectName: "joint_341"
                                                                                                                }
                                                                                                            }
                                                                                                            Node {
                                                                                                                id: joint_334
                                                                                                                objectName: "joint_334"
                                                                                                                position: Qt.vector3d(0.012171, -0.0271872, 0.00503242)
                                                                                                                Node {
                                                                                                                    id: joint_342
                                                                                                                    objectName: "joint_342"
                                                                                                                }
                                                                                                            }
                                                                                                            Node {
                                                                                                                id: joint_339
                                                                                                                objectName: "joint_339"
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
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
                                                id: joint_316
                                                objectName: "joint_316"
                                                position: Qt.vector3d(-0.0410893, 0.252023, -0.0472154)
                                                Node {
                                                    id: joint_317
                                                    objectName: "joint_317"
                                                    position: Qt.vector3d(-0.00724719, -0.0226876, -0.00762742)
                                                    Node {
                                                        id: joint_318
                                                        objectName: "joint_318"
                                                        position: Qt.vector3d(-0.0072472, -0.0226871, -0.00762744)
                                                        Node {
                                                            id: joint_319
                                                            objectName: "joint_319"
                                                            position: Qt.vector3d(-0.0072472, -0.0226874, -0.00762743)
                                                            Node {
                                                                id: joint_320
                                                                objectName: "joint_320"
                                                                position: Qt.vector3d(-0.0072472, -0.0226875, -0.00762743)
                                                                Node {
                                                                    id: joint_321
                                                                    objectName: "joint_321"
                                                                    position: Qt.vector3d(-0.00675895, -0.0230349, -0.00698039)
                                                                    Node {
                                                                        id: joint_322
                                                                        objectName: "joint_322"
                                                                        position: Qt.vector3d(-0.00650628, -0.0232145, -0.00664554)
                                                                        Node {
                                                                            id: joint_323
                                                                            objectName: "joint_323"
                                                                            position: Qt.vector3d(-0.00650628, -0.0232147, -0.00664554)
                                                                            Node {
                                                                                id: joint_324
                                                                                objectName: "joint_324"
                                                                                position: Qt.vector3d(-0.00650628, -0.0232147, -0.00664555)
                                                                                Node {
                                                                                    id: joint_325
                                                                                    objectName: "joint_325"
                                                                                    position: Qt.vector3d(-0.00650628, -0.0232147, -0.00664554)
                                                                                    Node {
                                                                                        id: joint_326
                                                                                        objectName: "joint_326"
                                                                                        position: Qt.vector3d(-0.00650628, -0.0232145, -0.00664554)
                                                                                        Node {
                                                                                            id: joint_327
                                                                                            objectName: "joint_327"
                                                                                            position: Qt.vector3d(-0.00650627, -0.0232147, -0.00664554)
                                                                                            Node {
                                                                                                id: joint_328
                                                                                                objectName: "joint_328"
                                                                                                position: Qt.vector3d(-0.00673137, -0.022774, -0.0077905)
                                                                                                Node {
                                                                                                    id: joint_329
                                                                                                    objectName: "joint_329"
                                                                                                    position: Qt.vector3d(-0.00684122, -0.0225589, -0.00834911)
                                                                                                    Node {
                                                                                                        id: joint_330
                                                                                                        objectName: "joint_330"
                                                                                                        position: Qt.vector3d(-0.0068412, -0.0225593, -0.00834911)
                                                                                                        Node {
                                                                                                            id: joint_335
                                                                                                            objectName: "joint_335"
                                                                                                            position: Qt.vector3d(-0.00684121, -0.0225586, -0.00834915)
                                                                                                            Node {
                                                                                                                id: joint_336
                                                                                                                objectName: "joint_336"
                                                                                                                position: Qt.vector3d(0.0186742, -0.0287986, -0.0377631)
                                                                                                                Node {
                                                                                                                    id: joint_344
                                                                                                                    objectName: "joint_344"
                                                                                                                }
                                                                                                            }
                                                                                                            Node {
                                                                                                                id: joint_337
                                                                                                                objectName: "joint_337"
                                                                                                                position: Qt.vector3d(0.0106415, 0.0164232, -0.0533721)
                                                                                                                Node {
                                                                                                                    id: joint_345
                                                                                                                    objectName: "joint_345"
                                                                                                                }
                                                                                                            }
                                                                                                            Node {
                                                                                                                id: joint_338
                                                                                                                objectName: "joint_338"
                                                                                                                position: Qt.vector3d(-0.0121709, -0.0271869, 0.0050324)
                                                                                                                Node {
                                                                                                                    id: joint_346
                                                                                                                    objectName: "joint_346"
                                                                                                                }
                                                                                                            }
                                                                                                            Node {
                                                                                                                id: joint_343
                                                                                                                objectName: "joint_343"
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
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
                                            id: joint_025
                                            objectName: "joint_025"
                                            position: Qt.vector3d(0.0424106, 0.0733523, 0.00449646)
                                        }
                                        Node {
                                            id: joint_058
                                            objectName: "joint_058"
                                            position: Qt.vector3d(-0.042402, 0.0733523, 0.00449646)
                                        }
                                    }
                                    Node {
                                        id: joint_022
                                        objectName: "joint_022"
                                        position: Qt.vector3d(0.0176398, 0.224871, -0.0716697)
                                        Node {
                                            id: shoulder_l
                                            objectName: "shoulder_l"
                                            Node {
                                                id: joint_024
                                                objectName: "joint_024"
                                                position: Qt.vector3d(0.126732, -0.0361131, -0.00659422)
                                                Node {
                                                    id: upper_arm_l
                                                    objectName: "upper_arm_l"
                                                    Node {
                                                        id: joint_027
                                                        objectName: "joint_027"
                                                        position: Qt.vector3d(0.165988, -0.129171, 0.00040452)
                                                        Node {
                                                            id: forearm_l
                                                            objectName: "forearm_l"
                                                            position: Qt.vector3d(0.110658, -0.0861139, 0.000269673)
                                                            Node {
                                                                id: joint_032
                                                                objectName: "joint_032"
                                                                position: Qt.vector3d(0.139163, -0.108107, 0.00522512)
                                                                Node {
                                                                    id: wrist_l
                                                                    objectName: "wrist_l"
                                                                    position: Qt.vector3d(0.0927757, -0.0720711, 0.00348341)
                                                                    Node {
                                                                        id: joint_039
                                                                        objectName: "joint_039"
                                                                        position: Qt.vector3d(0.0553282, -0.0290779, 0.00746987)
                                                                    }
                                                                    Node {
                                                                        id: joint_090
                                                                        objectName: "joint_090"
                                                                        position: Qt.vector3d(0.00652879, -0.00850487, 0.0215856)
                                                                        Node {
                                                                            id: joint_091
                                                                            objectName: "joint_091"
                                                                            position: Qt.vector3d(0.0230276, -0.0351895, 0.0344895)
                                                                            Node {
                                                                                id: joint_092
                                                                                objectName: "joint_092"
                                                                                position: Qt.vector3d(0.0277886, -0.0287495, 0.0137884)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: index_base_l
                                                                        objectName: "index_base_l"
                                                                        position: Qt.vector3d(0.0712302, -0.0401254, 0.0340627)
                                                                        Node {
                                                                            id: index_middle_l
                                                                            objectName: "index_middle_l"
                                                                            position: Qt.vector3d(0.0448238, -0.033629, 0.00177708)
                                                                            Node {
                                                                                id: index_tip_l
                                                                                objectName: "index_tip_l"
                                                                                position: Qt.vector3d(0.0247327, -0.0196116, 0.00201381)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: middle_base_l
                                                                        objectName: "middle_base_l"
                                                                        position: Qt.vector3d(0.0747679, -0.0392945, 0.0100944)
                                                                        Node {
                                                                            id: middle_middle_l
                                                                            objectName: "middle_middle_l"
                                                                            position: Qt.vector3d(0.0442474, -0.0332448, 0.000766609)
                                                                            Node {
                                                                                id: middle_tip_l
                                                                                objectName: "middle_tip_l"
                                                                                position: Qt.vector3d(0.0282962, -0.02189, -2.85464e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: ring_base_l
                                                                        objectName: "ring_base_l"
                                                                        position: Qt.vector3d(0.0691011, -0.0415242, -0.0106713)
                                                                        Node {
                                                                            id: ring_middle_l
                                                                            objectName: "ring_middle_l"
                                                                            position: Qt.vector3d(0.0402667, -0.0347992, -9.51503e-05)
                                                                            Node {
                                                                                id: ring_tip_l
                                                                                objectName: "ring_tip_l"
                                                                                position: Qt.vector3d(0.0240124, -0.0191983, 0.00105837)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: pinky_base_l
                                                                        objectName: "pinky_base_l"
                                                                        position: Qt.vector3d(0.0535881, -0.0469611, -0.0298067)
                                                                        Node {
                                                                            id: pinky_middle_l
                                                                            objectName: "pinky_middle_l"
                                                                            position: Qt.vector3d(0.0301379, -0.0265468, -0.000666806)
                                                                            Node {
                                                                                id: pinky_tip_l
                                                                                objectName: "pinky_tip_l"
                                                                                position: Qt.vector3d(0.0185249, -0.0150334, 0.000531205)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_038
                                                                    objectName: "joint_038"
                                                                    position: Qt.vector3d(0.0927757, -0.0720711, 0.00348347)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_033
                                                                objectName: "joint_033"
                                                                position: Qt.vector3d(0.0742205, -0.057657, 0.00278673)
                                                            }
                                                            Node {
                                                                id: joint_034
                                                                objectName: "joint_034"
                                                                position: Qt.vector3d(0.120608, -0.0936926, 0.00452844)
                                                                Node {
                                                                    id: joint_253
                                                                    objectName: "joint_253"
                                                                    position: Qt.vector3d(0.0458396, 0.0196221, 0.00297917)
                                                                    Node {
                                                                        id: joint_264
                                                                        objectName: "joint_264"
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_254
                                                                    objectName: "joint_254"
                                                                    position: Qt.vector3d(0.0221723, -0.0103644, 0.0422505)
                                                                    Node {
                                                                        id: joint_265
                                                                        objectName: "joint_265"
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_255
                                                                    objectName: "joint_255"
                                                                    position: Qt.vector3d(-0.00256896, -0.0415683, 0.00417852)
                                                                    Node {
                                                                        id: joint_266
                                                                        objectName: "joint_266"
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_256
                                                                    objectName: "joint_256"
                                                                    position: Qt.vector3d(0.0230059, -0.0140775, -0.0310677)
                                                                    Node {
                                                                        id: joint_267
                                                                        objectName: "joint_267"
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_035
                                                                objectName: "joint_035"
                                                                position: Qt.vector3d(0.166996, -0.129728, 0.00627014)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_l
                                                            objectName: "elbow_helper_l"
                                                            position: Qt.vector3d(0.110659, -0.0861147, 0.000269664)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_028
                                                        objectName: "joint_028"
                                                        position: Qt.vector3d(0.0885267, -0.0688912, 0.000215739)
                                                    }
                                                    Node {
                                                        id: joint_029
                                                        objectName: "joint_029"
                                                        position: Qt.vector3d(0.143856, -0.111949, 0.000350586)
                                                    }
                                                    Node {
                                                        id: joint_030
                                                        objectName: "joint_030"
                                                        position: Qt.vector3d(0.199185, -0.155005, 0.000485416)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_l
                                                objectName: "shoulder_helper_l"
                                                position: Qt.vector3d(0.126732, -0.0361131, -0.00659386)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_040
                                        objectName: "joint_040"
                                        position: Qt.vector3d(0.0969685, 0.111838, 0.0805757)
                                    }
                                    Node {
                                        id: joint_055
                                        objectName: "joint_055"
                                        position: Qt.vector3d(-0.01764, 0.224871, -0.0716696)
                                        Node {
                                            id: shoulder_r
                                            objectName: "shoulder_r"
                                            Node {
                                                id: joint_057
                                                objectName: "joint_057"
                                                position: Qt.vector3d(-0.126732, -0.0361131, -0.00659422)
                                                Node {
                                                    id: upper_arm_r
                                                    objectName: "upper_arm_r"
                                                    Node {
                                                        id: joint_060
                                                        objectName: "joint_060"
                                                        position: Qt.vector3d(-0.165988, -0.129171, 0.000404515)
                                                        Node {
                                                            id: forearm_r
                                                            objectName: "forearm_r"
                                                            position: Qt.vector3d(-0.110658, -0.0861142, 0.000269677)
                                                            Node {
                                                                id: joint_065
                                                                objectName: "joint_065"
                                                                position: Qt.vector3d(-0.139163, -0.108106, 0.00523071)
                                                                Node {
                                                                    id: wrist_r
                                                                    objectName: "wrist_r"
                                                                    position: Qt.vector3d(-0.0927754, -0.0720709, 0.00348714)
                                                                    Node {
                                                                        id: joint_072
                                                                        objectName: "joint_072"
                                                                        position: Qt.vector3d(-0.0553282, -0.0290778, 0.00747183)
                                                                    }
                                                                    Node {
                                                                        id: joint_105
                                                                        objectName: "joint_105"
                                                                        position: Qt.vector3d(-0.00652831, -0.00850459, 0.0215859)
                                                                        Node {
                                                                            id: joint_106
                                                                            objectName: "joint_106"
                                                                            position: Qt.vector3d(-0.0230276, -0.0351894, 0.0344896)
                                                                            Node {
                                                                                id: joint_107
                                                                                objectName: "joint_107"
                                                                                position: Qt.vector3d(-0.0277886, -0.0287493, 0.0137884)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_108
                                                                        objectName: "joint_108"
                                                                        position: Qt.vector3d(-0.0712295, -0.0401248, 0.0340652)
                                                                        Node {
                                                                            id: joint_109
                                                                            objectName: "joint_109"
                                                                            position: Qt.vector3d(-0.0448237, -0.0336289, 0.00177708)
                                                                            Node {
                                                                                id: joint_110
                                                                                objectName: "joint_110"
                                                                                position: Qt.vector3d(-0.024733, -0.0196116, 0.00201382)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_111
                                                                        objectName: "joint_111"
                                                                        position: Qt.vector3d(-0.0747678, -0.0392942, 0.0100971)
                                                                        Node {
                                                                            id: joint_112
                                                                            objectName: "joint_112"
                                                                            position: Qt.vector3d(-0.0442474, -0.0332447, 0.000766605)
                                                                            Node {
                                                                                id: joint_113
                                                                                objectName: "joint_113"
                                                                                position: Qt.vector3d(-0.0282961, -0.02189, -2.85677e-06)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_114
                                                                        objectName: "joint_114"
                                                                        position: Qt.vector3d(-0.0691015, -0.0415243, -0.0106687)
                                                                        Node {
                                                                            id: joint_115
                                                                            objectName: "joint_115"
                                                                            position: Qt.vector3d(-0.0402667, -0.0347993, -9.5146e-05)
                                                                            Node {
                                                                                id: joint_116
                                                                                objectName: "joint_116"
                                                                                position: Qt.vector3d(-0.0240124, -0.0191984, 0.00105838)
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: joint_117
                                                                        objectName: "joint_117"
                                                                        position: Qt.vector3d(-0.053589, -0.0469615, -0.0298044)
                                                                        Node {
                                                                            id: joint_118
                                                                            objectName: "joint_118"
                                                                            position: Qt.vector3d(-0.030138, -0.0265468, -0.000666806)
                                                                            Node {
                                                                                id: joint_119
                                                                                objectName: "joint_119"
                                                                                position: Qt.vector3d(-0.0185251, -0.0150337, 0.000531197)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_071
                                                                    objectName: "joint_071"
                                                                    position: Qt.vector3d(-0.0927757, -0.0720709, 0.00348712)
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_066
                                                                objectName: "joint_066"
                                                                position: Qt.vector3d(-0.0742204, -0.0576567, 0.00278971)
                                                            }
                                                            Node {
                                                                id: joint_067
                                                                objectName: "joint_067"
                                                                position: Qt.vector3d(-0.120608, -0.0936922, 0.00453329)
                                                                Node {
                                                                    id: joint_258
                                                                    objectName: "joint_258"
                                                                    position: Qt.vector3d(-0.0458439, 0.0196232, 0.00297844)
                                                                    Node {
                                                                        id: joint_269
                                                                        objectName: "joint_269"
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_259
                                                                    objectName: "joint_259"
                                                                    position: Qt.vector3d(-0.0221671, -0.0103641, 0.0422499)
                                                                    Node {
                                                                        id: joint_270
                                                                        objectName: "joint_270"
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_260
                                                                    objectName: "joint_260"
                                                                    position: Qt.vector3d(0.00257485, -0.0415689, 0.00417795)
                                                                    Node {
                                                                        id: joint_271
                                                                        objectName: "joint_271"
                                                                    }
                                                                }
                                                                Node {
                                                                    id: joint_261
                                                                    objectName: "joint_261"
                                                                    position: Qt.vector3d(-0.0222755, -0.0125408, -0.0369986)
                                                                    Node {
                                                                        id: joint_272
                                                                        objectName: "joint_272"
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: joint_068
                                                                objectName: "joint_068"
                                                                position: Qt.vector3d(-0.166996, -0.129728, 0.00627685)
                                                            }
                                                        }
                                                        Node {
                                                            id: elbow_helper_r
                                                            objectName: "elbow_helper_r"
                                                            position: Qt.vector3d(-0.110658, -0.0861142, 0.000269605)
                                                        }
                                                    }
                                                    Node {
                                                        id: joint_061
                                                        objectName: "joint_061"
                                                        position: Qt.vector3d(-0.0885267, -0.0688912, 0.000215743)
                                                    }
                                                    Node {
                                                        id: joint_062
                                                        objectName: "joint_062"
                                                        position: Qt.vector3d(-0.143856, -0.111948, 0.000350582)
                                                    }
                                                    Node {
                                                        id: joint_063
                                                        objectName: "joint_063"
                                                        position: Qt.vector3d(-0.199185, -0.155005, 0.00048542)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: shoulder_helper_r
                                                objectName: "shoulder_helper_r"
                                                position: Qt.vector3d(-0.126732, -0.0361131, -0.00659424)
                                            }
                                        }
                                    }
                                    Node {
                                        id: joint_073
                                        objectName: "joint_073"
                                        position: Qt.vector3d(-0.0969684, 0.111837, 0.0805758)
                                    }
                                    Node {
                                        id: joint_088
                                        objectName: "joint_088"
                                        position: Qt.vector3d(0.0751674, 0.0686994, 0.0551105)
                                    }
                                    Node {
                                        id: joint_089
                                        objectName: "joint_089"
                                        position: Qt.vector3d(-0.0751674, 0.0686996, 0.0551104)
                                    }
                                    Node {
                                        id: joint_251
                                        objectName: "joint_251"
                                        position: Qt.vector3d(7.14286e-08, 0.247144, -0.123935)
                                        Node {
                                            id: joint_262
                                            objectName: "joint_262"
                                        }
                                    }
                                    Node {
                                        id: joint_252
                                        objectName: "joint_252"
                                        position: Qt.vector3d(0.0649916, 0.244505, -0.0469662)
                                        Node {
                                            id: joint_263
                                            objectName: "joint_263"
                                        }
                                    }
                                    Node {
                                        id: joint_257
                                        objectName: "joint_257"
                                        position: Qt.vector3d(-0.0649914, 0.244504, -0.0469662)
                                        Node {
                                            id: joint_268
                                            objectName: "joint_268"
                                        }
                                    }
                                    Node {
                                        id: joint_347
                                        objectName: "joint_347"
                                        position: Qt.vector3d(0.0751674, 0.146426, 0.0551105)
                                    }
                                    Node {
                                        id: joint_348
                                        objectName: "joint_348"
                                        position: Qt.vector3d(-0.0751674, 0.146426, 0.0551104)
                                    }
                                }
                                Node {
                                    id: joint_131
                                    objectName: "joint_131"
                                    position: Qt.vector3d(-5.35714e-08, 0.185721, 0.13365)
                                    Node {
                                        id: joint_132
                                        objectName: "joint_132"
                                        position: Qt.vector3d(1.73661e-06, -0.0435779, 0.00969306)
                                        Node {
                                            id: joint_133
                                            objectName: "joint_133"
                                            position: Qt.vector3d(1.73661e-06, -0.0435779, 0.00969306)
                                            Node {
                                                id: joint_134
                                                objectName: "joint_134"
                                                position: Qt.vector3d(1.73661e-06, -0.0435777, 0.00969306)
                                                Node {
                                                    id: joint_135
                                                    objectName: "joint_135"
                                                    position: Qt.vector3d(1.73661e-06, -0.0435779, 0.00969306)
                                                    Node {
                                                        id: joint_136
                                                        objectName: "joint_136"
                                                        position: Qt.vector3d(1.73661e-06, -0.0435777, 0.00969323)
                                                        Node {
                                                            id: joint_137
                                                            objectName: "joint_137"
                                                            position: Qt.vector3d(1.73661e-06, -0.0435779, 0.00969323)
                                                            Node {
                                                                id: joint_138
                                                                objectName: "joint_138"
                                                                position: Qt.vector3d(1.73661e-06, -0.0435779, 0.00969323)
                                                                Node {
                                                                    id: joint_139
                                                                    objectName: "joint_139"
                                                                    position: Qt.vector3d(1.73661e-06, -0.0435777, 0.00969325)
                                                                    Node {
                                                                        id: joint_140
                                                                        objectName: "joint_140"
                                                                        position: Qt.vector3d(1.73661e-06, -0.0435777, 0.00969332)
                                                                        Node {
                                                                            id: joint_141
                                                                            objectName: "joint_141"
                                                                            position: Qt.vector3d(1.73661e-06, -0.0435779, 0.00969333)
                                                                            Node {
                                                                                id: joint_142
                                                                                objectName: "joint_142"
                                                                                position: Qt.vector3d(1.73661e-06, -0.0435779, 0.00969332)
                                                                                Node {
                                                                                    id: joint_143
                                                                                    objectName: "joint_143"
                                                                                    position: Qt.vector3d(1.73661e-06, -0.0435777, 0.00969332)
                                                                                    Node {
                                                                                        id: joint_144
                                                                                        objectName: "joint_144"
                                                                                        position: Qt.vector3d(1.73661e-06, -0.0435779, 0.00969332)
                                                                                        Node {
                                                                                            id: joint_145
                                                                                            objectName: "joint_145"
                                                                                            position: Qt.vector3d(1.7366e-06, -0.0435777, 0.00969332)
                                                                                            Node {
                                                                                                id: joint_146
                                                                                                objectName: "joint_146"
                                                                                                position: Qt.vector3d(1.7366e-06, -0.0435779, 0.00969332)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_147
                                    objectName: "joint_147"
                                    position: Qt.vector3d(0.0992012, 0.175319, 0.0934974)
                                    Node {
                                        id: joint_148
                                        objectName: "joint_148"
                                        position: Qt.vector3d(0.0127633, -0.0421756, 0.00716298)
                                        Node {
                                            id: joint_149
                                            objectName: "joint_149"
                                            position: Qt.vector3d(0.0127633, -0.0421754, 0.00716297)
                                            Node {
                                                id: joint_150
                                                objectName: "joint_150"
                                                position: Qt.vector3d(0.0127633, -0.0421754, 0.00716298)
                                                Node {
                                                    id: joint_151
                                                    objectName: "joint_151"
                                                    position: Qt.vector3d(0.0127633, -0.0421756, 0.00716296)
                                                    Node {
                                                        id: joint_152
                                                        objectName: "joint_152"
                                                        position: Qt.vector3d(0.0130885, -0.0420277, 0.00744048)
                                                        Node {
                                                            id: joint_153
                                                            objectName: "joint_153"
                                                            position: Qt.vector3d(0.0130885, -0.0420273, 0.00744047)
                                                            Node {
                                                                id: joint_154
                                                                objectName: "joint_154"
                                                                position: Qt.vector3d(0.0130885, -0.0420275, 0.00744047)
                                                                Node {
                                                                    id: joint_155
                                                                    objectName: "joint_155"
                                                                    position: Qt.vector3d(0.0130885, -0.0420277, 0.00744048)
                                                                    Node {
                                                                        id: joint_156
                                                                        objectName: "joint_156"
                                                                        position: Qt.vector3d(0.013099, -0.0420227, 0.00744951)
                                                                        Node {
                                                                            id: joint_157
                                                                            objectName: "joint_157"
                                                                            position: Qt.vector3d(0.013099, -0.0420226, 0.00744949)
                                                                            Node {
                                                                                id: joint_158
                                                                                objectName: "joint_158"
                                                                                position: Qt.vector3d(0.013099, -0.0420227, 0.00744949)
                                                                                Node {
                                                                                    id: joint_159
                                                                                    objectName: "joint_159"
                                                                                    position: Qt.vector3d(0.013099, -0.0420226, 0.00744951)
                                                                                    Node {
                                                                                        id: joint_160
                                                                                        objectName: "joint_160"
                                                                                        position: Qt.vector3d(0.013099, -0.0420227, 0.00744949)
                                                                                        Node {
                                                                                            id: joint_161
                                                                                            objectName: "joint_161"
                                                                                            position: Qt.vector3d(0.013099, -0.0420227, 0.00744951)
                                                                                            Node {
                                                                                                id: joint_162
                                                                                                objectName: "joint_162"
                                                                                                position: Qt.vector3d(0.0130991, -0.0420227, 0.00744947)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    position: Qt.vector3d(0.153742, 0.0359156, -0.000761288)
                                    Node {
                                        id: joint_164
                                        objectName: "joint_164"
                                        position: Qt.vector3d(0.0176801, -0.0406922, -0.004955)
                                        Node {
                                            id: joint_165
                                            objectName: "joint_165"
                                            position: Qt.vector3d(0.0176801, -0.0406919, -0.004955)
                                            Node {
                                                id: joint_166
                                                objectName: "joint_166"
                                                position: Qt.vector3d(0.0176801, -0.0406922, -0.004955)
                                                Node {
                                                    id: joint_167
                                                    objectName: "joint_167"
                                                    position: Qt.vector3d(0.0176801, -0.0406921, -0.004955)
                                                    Node {
                                                        id: joint_168
                                                        objectName: "joint_168"
                                                        position: Qt.vector3d(0.0176803, -0.0406919, -0.00495503)
                                                        Node {
                                                            id: joint_169
                                                            objectName: "joint_169"
                                                            position: Qt.vector3d(0.0176802, -0.0406921, -0.00495503)
                                                            Node {
                                                                id: joint_170
                                                                objectName: "joint_170"
                                                                position: Qt.vector3d(0.0176803, -0.0406919, -0.00495503)
                                                                Node {
                                                                    id: joint_171
                                                                    objectName: "joint_171"
                                                                    position: Qt.vector3d(0.0176803, -0.0406919, -0.00495503)
                                                                    Node {
                                                                        id: joint_172
                                                                        objectName: "joint_172"
                                                                        position: Qt.vector3d(0.0176802, -0.0406919, -0.00495503)
                                                                        Node {
                                                                            id: joint_173
                                                                            objectName: "joint_173"
                                                                            position: Qt.vector3d(0.0176803, -0.0406921, -0.00495503)
                                                                            Node {
                                                                                id: joint_174
                                                                                objectName: "joint_174"
                                                                                position: Qt.vector3d(0.0176803, -0.0406921, -0.00495503)
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_175
                                    objectName: "joint_175"
                                    position: Qt.vector3d(0.0785635, 0.0394677, -0.083203)
                                    Node {
                                        id: joint_176
                                        objectName: "joint_176"
                                        position: Qt.vector3d(0.00831381, -0.0406895, -0.0163775)
                                        Node {
                                            id: joint_177
                                            objectName: "joint_177"
                                            position: Qt.vector3d(0.0083138, -0.0406896, -0.0163775)
                                            Node {
                                                id: joint_178
                                                objectName: "joint_178"
                                                position: Qt.vector3d(0.00831381, -0.0406896, -0.0163775)
                                                Node {
                                                    id: joint_179
                                                    objectName: "joint_179"
                                                    position: Qt.vector3d(0.00831382, -0.0406895, -0.0163775)
                                                    Node {
                                                        id: joint_180
                                                        objectName: "joint_180"
                                                        position: Qt.vector3d(0.00831388, -0.0406895, -0.0163778)
                                                        Node {
                                                            id: joint_181
                                                            objectName: "joint_181"
                                                            position: Qt.vector3d(0.00831388, -0.0406895, -0.0163778)
                                                            Node {
                                                                id: joint_182
                                                                objectName: "joint_182"
                                                                position: Qt.vector3d(0.00831388, -0.0406895, -0.0163778)
                                                                Node {
                                                                    id: joint_183
                                                                    objectName: "joint_183"
                                                                    position: Qt.vector3d(0.00831388, -0.0406893, -0.0163778)
                                                                    Node {
                                                                        id: joint_184
                                                                        objectName: "joint_184"
                                                                        position: Qt.vector3d(0.00831388, -0.0406895, -0.0163778)
                                                                        Node {
                                                                            id: joint_185
                                                                            objectName: "joint_185"
                                                                            position: Qt.vector3d(0.00831388, -0.0406893, -0.0163778)
                                                                            Node {
                                                                                id: joint_186
                                                                                objectName: "joint_186"
                                                                                position: Qt.vector3d(0.00831388, -0.0406895, -0.0163778)
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_187
                                    objectName: "joint_187"
                                    position: Qt.vector3d(-0.0991964, 0.175319, 0.0934974)
                                    Node {
                                        id: joint_188
                                        objectName: "joint_188"
                                        position: Qt.vector3d(-0.0127633, -0.0421756, 0.00716301)
                                        Node {
                                            id: joint_189
                                            objectName: "joint_189"
                                            position: Qt.vector3d(-0.0127633, -0.0421756, 0.00716301)
                                            Node {
                                                id: joint_190
                                                objectName: "joint_190"
                                                position: Qt.vector3d(-0.0127633, -0.0421756, 0.00716301)
                                                Node {
                                                    id: joint_191
                                                    objectName: "joint_191"
                                                    position: Qt.vector3d(-0.0127633, -0.0421757, 0.00716302)
                                                    Node {
                                                        id: joint_192
                                                        objectName: "joint_192"
                                                        position: Qt.vector3d(-0.0130885, -0.0420276, 0.0074404)
                                                        Node {
                                                            id: joint_193
                                                            objectName: "joint_193"
                                                            position: Qt.vector3d(-0.0130885, -0.0420276, 0.0074404)
                                                            Node {
                                                                id: joint_194
                                                                objectName: "joint_194"
                                                                position: Qt.vector3d(-0.0130885, -0.0420275, 0.00744036)
                                                                Node {
                                                                    id: joint_195
                                                                    objectName: "joint_195"
                                                                    position: Qt.vector3d(-0.0130885, -0.0420275, 0.00744041)
                                                                    Node {
                                                                        id: joint_196
                                                                        objectName: "joint_196"
                                                                        position: Qt.vector3d(-0.0130991, -0.0420228, 0.00744947)
                                                                        Node {
                                                                            id: joint_197
                                                                            objectName: "joint_197"
                                                                            position: Qt.vector3d(-0.0130991, -0.0420228, 0.00744946)
                                                                            Node {
                                                                                id: joint_198
                                                                                objectName: "joint_198"
                                                                                position: Qt.vector3d(-0.013099, -0.0420226, 0.00744947)
                                                                                Node {
                                                                                    id: joint_199
                                                                                    objectName: "joint_199"
                                                                                    position: Qt.vector3d(-0.0130991, -0.0420228, 0.00744947)
                                                                                    Node {
                                                                                        id: joint_200
                                                                                        objectName: "joint_200"
                                                                                        position: Qt.vector3d(-0.0130991, -0.0420228, 0.00744947)
                                                                                        Node {
                                                                                            id: joint_201
                                                                                            objectName: "joint_201"
                                                                                            position: Qt.vector3d(-0.013099, -0.0420227, 0.00744946)
                                                                                            Node {
                                                                                                id: joint_202
                                                                                                objectName: "joint_202"
                                                                                                position: Qt.vector3d(-0.013099, -0.0420227, 0.00744946)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_203
                                    objectName: "joint_203"
                                    position: Qt.vector3d(-0.15375, 0.0359156, -0.000761305)
                                    Node {
                                        id: joint_204
                                        objectName: "joint_204"
                                        position: Qt.vector3d(-0.0176801, -0.0406922, -0.00495504)
                                        Node {
                                            id: joint_205
                                            objectName: "joint_205"
                                            position: Qt.vector3d(-0.0176801, -0.0406922, -0.00495504)
                                            Node {
                                                id: joint_206
                                                objectName: "joint_206"
                                                position: Qt.vector3d(-0.0176801, -0.0406922, -0.00495504)
                                                Node {
                                                    id: joint_207
                                                    objectName: "joint_207"
                                                    position: Qt.vector3d(-0.0176801, -0.0406919, -0.00495504)
                                                    Node {
                                                        id: joint_208
                                                        objectName: "joint_208"
                                                        position: Qt.vector3d(-0.0176802, -0.0406921, -0.00495495)
                                                        Node {
                                                            id: joint_209
                                                            objectName: "joint_209"
                                                            position: Qt.vector3d(-0.0176803, -0.0406922, -0.00495495)
                                                            Node {
                                                                id: joint_210
                                                                objectName: "joint_210"
                                                                position: Qt.vector3d(-0.0176802, -0.0406918, -0.00495495)
                                                                Node {
                                                                    id: joint_211
                                                                    objectName: "joint_211"
                                                                    position: Qt.vector3d(-0.0176802, -0.0406922, -0.00495495)
                                                                    Node {
                                                                        id: joint_212
                                                                        objectName: "joint_212"
                                                                        position: Qt.vector3d(-0.0176802, -0.0406919, -0.00495495)
                                                                        Node {
                                                                            id: joint_213
                                                                            objectName: "joint_213"
                                                                            position: Qt.vector3d(-0.0176802, -0.0406921, -0.00495495)
                                                                            Node {
                                                                                id: joint_214
                                                                                objectName: "joint_214"
                                                                                position: Qt.vector3d(-0.0176802, -0.0406921, -0.00495495)
                                                                            }
                                                                        }
                                                                    }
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
                                    position: Qt.vector3d(-0.078561, 0.0394677, -0.0832029)
                                    Node {
                                        id: joint_216
                                        objectName: "joint_216"
                                        position: Qt.vector3d(-0.00831381, -0.0406896, -0.0163775)
                                        Node {
                                            id: joint_217
                                            objectName: "joint_217"
                                            position: Qt.vector3d(-0.00831381, -0.0406896, -0.0163775)
                                            Node {
                                                id: joint_218
                                                objectName: "joint_218"
                                                position: Qt.vector3d(-0.00831381, -0.0406897, -0.0163775)
                                                Node {
                                                    id: joint_219
                                                    objectName: "joint_219"
                                                    position: Qt.vector3d(-0.00831381, -0.0406895, -0.0163775)
                                                    Node {
                                                        id: joint_220
                                                        objectName: "joint_220"
                                                        position: Qt.vector3d(-0.0083139, -0.0406895, -0.0163778)
                                                        Node {
                                                            id: joint_221
                                                            objectName: "joint_221"
                                                            position: Qt.vector3d(-0.00831392, -0.0406895, -0.0163778)
                                                            Node {
                                                                id: joint_222
                                                                objectName: "joint_222"
                                                                position: Qt.vector3d(-0.00831391, -0.0406893, -0.0163778)
                                                                Node {
                                                                    id: joint_223
                                                                    objectName: "joint_223"
                                                                    position: Qt.vector3d(-0.00831391, -0.0406895, -0.0163778)
                                                                    Node {
                                                                        id: joint_224
                                                                        objectName: "joint_224"
                                                                        position: Qt.vector3d(-0.00831391, -0.0406895, -0.0163778)
                                                                        Node {
                                                                            id: joint_225
                                                                            objectName: "joint_225"
                                                                            position: Qt.vector3d(-0.00831389, -0.0406893, -0.0163778)
                                                                            Node {
                                                                                id: joint_226
                                                                                objectName: "joint_226"
                                                                                position: Qt.vector3d(-0.00831391, -0.0406895, -0.0163778)
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_349
                                    objectName: "joint_349"
                                    position: Qt.vector3d(-0.117381, 0.128851, 0.0620779)
                                    Node {
                                        id: joint_350
                                        objectName: "joint_350"
                                        position: Qt.vector3d(-0.0129289, -0.03829, 0.00353658)
                                        Node {
                                            id: joint_351
                                            objectName: "joint_351"
                                            position: Qt.vector3d(-0.0129289, -0.0382902, 0.00353659)
                                            Node {
                                                id: joint_352
                                                objectName: "joint_352"
                                                position: Qt.vector3d(-0.0129289, -0.03829, 0.00353658)
                                                Node {
                                                    id: joint_353
                                                    objectName: "joint_353"
                                                    position: Qt.vector3d(-0.0129289, -0.0382902, 0.00353658)
                                                    Node {
                                                        id: joint_354
                                                        objectName: "joint_354"
                                                        position: Qt.vector3d(-0.0131457, -0.0381914, 0.0037215)
                                                        Node {
                                                            id: joint_355
                                                            objectName: "joint_355"
                                                            position: Qt.vector3d(-0.0131457, -0.0381914, 0.00372152)
                                                            Node {
                                                                id: joint_356
                                                                objectName: "joint_356"
                                                                position: Qt.vector3d(-0.0131458, -0.0381915, 0.00372152)
                                                                Node {
                                                                    id: joint_357
                                                                    objectName: "joint_357"
                                                                    position: Qt.vector3d(-0.0131458, -0.0381914, 0.00372156)
                                                                    Node {
                                                                        id: joint_358
                                                                        objectName: "joint_358"
                                                                        position: Qt.vector3d(-0.0131528, -0.0381881, 0.00372756)
                                                                        Node {
                                                                            id: joint_359
                                                                            objectName: "joint_359"
                                                                            position: Qt.vector3d(-0.0131528, -0.0381883, 0.00372756)
                                                                            Node {
                                                                                id: joint_360
                                                                                objectName: "joint_360"
                                                                                position: Qt.vector3d(-0.0131528, -0.0381881, 0.0037276)
                                                                                Node {
                                                                                    id: joint_361
                                                                                    objectName: "joint_361"
                                                                                    position: Qt.vector3d(-0.0131528, -0.0381881, 0.00372756)
                                                                                    Node {
                                                                                        id: joint_362
                                                                                        objectName: "joint_362"
                                                                                        position: Qt.vector3d(-0.0131527, -0.0381883, 0.00372756)
                                                                                        Node {
                                                                                            id: joint_363
                                                                                            objectName: "joint_363"
                                                                                            position: Qt.vector3d(-0.0131528, -0.0381881, 0.00372757)
                                                                                            Node {
                                                                                                id: joint_364
                                                                                                objectName: "joint_364"
                                                                                                position: Qt.vector3d(-0.0131527, -0.0381883, 0.00372758)
                                                                                                Node {
                                                                                                    id: joint_365
                                                                                                    objectName: "joint_365"
                                                                                                    position: Qt.vector3d(-0.0131527, -0.0381882, 0.00372756)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    position: Qt.vector3d(-0.135565, 0.0823834, 0.0306583)
                                    Node {
                                        id: joint_367
                                        objectName: "joint_367"
                                        position: Qt.vector3d(-0.0130944, -0.0344046, -8.98412e-05)
                                        Node {
                                            id: joint_368
                                            objectName: "joint_368"
                                            position: Qt.vector3d(-0.0130945, -0.0344046, -8.98412e-05)
                                            Node {
                                                id: joint_369
                                                objectName: "joint_369"
                                                position: Qt.vector3d(-0.0130945, -0.0344046, -8.98455e-05)
                                                Node {
                                                    id: joint_370
                                                    objectName: "joint_370"
                                                    position: Qt.vector3d(-0.0130945, -0.0344046, -8.98455e-05)
                                                    Node {
                                                        id: joint_371
                                                        objectName: "joint_371"
                                                        position: Qt.vector3d(-0.0132029, -0.0343552, 2.60557e-06)
                                                        Node {
                                                            id: joint_372
                                                            objectName: "joint_372"
                                                            position: Qt.vector3d(-0.0132029, -0.0343553, 2.63963e-06)
                                                            Node {
                                                                id: joint_373
                                                                objectName: "joint_373"
                                                                position: Qt.vector3d(-0.013203, -0.0343553, 2.65241e-06)
                                                                Node {
                                                                    id: joint_374
                                                                    objectName: "joint_374"
                                                                    position: Qt.vector3d(-0.013203, -0.0343552, 2.67795e-06)
                                                                    Node {
                                                                        id: joint_375
                                                                        objectName: "joint_375"
                                                                        position: Qt.vector3d(-0.0132065, -0.0343537, 5.66244e-06)
                                                                        Node {
                                                                            id: joint_376
                                                                            objectName: "joint_376"
                                                                            position: Qt.vector3d(-0.0132065, -0.0343535, 5.67096e-06)
                                                                            Node {
                                                                                id: joint_377
                                                                                objectName: "joint_377"
                                                                                position: Qt.vector3d(-0.0132065, -0.0343537, 5.69224e-06)
                                                                                Node {
                                                                                    id: joint_378
                                                                                    objectName: "joint_378"
                                                                                    position: Qt.vector3d(-0.0132065, -0.0343535, 5.6667e-06)
                                                                                    Node {
                                                                                        id: joint_379
                                                                                        objectName: "joint_379"
                                                                                        position: Qt.vector3d(-0.0132064, -0.0343537, 5.67521e-06)
                                                                                        Node {
                                                                                            id: joint_380
                                                                                            objectName: "joint_380"
                                                                                            position: Qt.vector3d(-0.0132065, -0.0343537, 5.67947e-06)
                                                                                            Node {
                                                                                                id: joint_381
                                                                                                objectName: "joint_381"
                                                                                                position: Qt.vector3d(-0.0132064, -0.0343535, 5.68373e-06)
                                                                                                Node {
                                                                                                    id: joint_382
                                                                                                    objectName: "joint_382"
                                                                                                    position: Qt.vector3d(-0.0132064, -0.0343537, 5.68799e-06)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    position: Qt.vector3d(-0.128687, 0.0370997, -0.0282418)
                                    Node {
                                        id: joint_384
                                        objectName: "joint_384"
                                        position: Qt.vector3d(-0.014558, -0.0406914, -0.00876252)
                                        Node {
                                            id: joint_385
                                            objectName: "joint_385"
                                            position: Qt.vector3d(-0.014558, -0.0406912, -0.00876252)
                                            Node {
                                                id: joint_386
                                                objectName: "joint_386"
                                                position: Qt.vector3d(-0.014558, -0.0406912, -0.00876251)
                                                Node {
                                                    id: joint_387
                                                    objectName: "joint_387"
                                                    position: Qt.vector3d(-0.014558, -0.0406912, -0.00876256)
                                                    Node {
                                                        id: joint_388
                                                        objectName: "joint_388"
                                                        position: Qt.vector3d(-0.0145581, -0.0406912, -0.00876256)
                                                        Node {
                                                            id: joint_389
                                                            objectName: "joint_389"
                                                            position: Qt.vector3d(-0.0145581, -0.0406912, -0.00876255)
                                                            Node {
                                                                id: joint_390
                                                                objectName: "joint_390"
                                                                position: Qt.vector3d(-0.0145582, -0.0406911, -0.00876259)
                                                                Node {
                                                                    id: joint_391
                                                                    objectName: "joint_391"
                                                                    position: Qt.vector3d(-0.0145581, -0.0406912, -0.00876256)
                                                                    Node {
                                                                        id: joint_392
                                                                        objectName: "joint_392"
                                                                        position: Qt.vector3d(-0.0145582, -0.0406912, -0.00876256)
                                                                        Node {
                                                                            id: joint_393
                                                                            objectName: "joint_393"
                                                                            position: Qt.vector3d(-0.0145581, -0.0406911, -0.00876258)
                                                                            Node {
                                                                                id: joint_394
                                                                                objectName: "joint_394"
                                                                                position: Qt.vector3d(-0.0145581, -0.0406912, -0.00876256)
                                                                                Node {
                                                                                    id: joint_395
                                                                                    objectName: "joint_395"
                                                                                    position: Qt.vector3d(-0.0145581, -0.0406912, -0.00876255)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_396
                                    objectName: "joint_396"
                                    position: Qt.vector3d(-0.103624, 0.0382836, -0.0557224)
                                    Node {
                                        id: joint_397
                                        objectName: "joint_397"
                                        position: Qt.vector3d(-0.0114359, -0.0406904, -0.01257)
                                        Node {
                                            id: joint_398
                                            objectName: "joint_398"
                                            position: Qt.vector3d(-0.0114359, -0.0406904, -0.01257)
                                            Node {
                                                id: joint_399
                                                objectName: "joint_399"
                                                position: Qt.vector3d(-0.0114359, -0.0406904, -0.01257)
                                                Node {
                                                    id: joint_400
                                                    objectName: "joint_400"
                                                    position: Qt.vector3d(-0.0114359, -0.0406904, -0.0125701)
                                                    Node {
                                                        id: joint_401
                                                        objectName: "joint_401"
                                                        position: Qt.vector3d(-0.011436, -0.0406903, -0.0125702)
                                                        Node {
                                                            id: joint_402
                                                            objectName: "joint_402"
                                                            position: Qt.vector3d(-0.011436, -0.0406904, -0.0125702)
                                                            Node {
                                                                id: joint_403
                                                                objectName: "joint_403"
                                                                position: Qt.vector3d(-0.0114361, -0.0406903, -0.0125702)
                                                                Node {
                                                                    id: joint_404
                                                                    objectName: "joint_404"
                                                                    position: Qt.vector3d(-0.011436, -0.0406903, -0.0125702)
                                                                    Node {
                                                                        id: joint_405
                                                                        objectName: "joint_405"
                                                                        position: Qt.vector3d(-0.011436, -0.0406903, -0.0125702)
                                                                        Node {
                                                                            id: joint_406
                                                                            objectName: "joint_406"
                                                                            position: Qt.vector3d(-0.011436, -0.0406903, -0.0125702)
                                                                            Node {
                                                                                id: joint_407
                                                                                objectName: "joint_407"
                                                                                position: Qt.vector3d(-0.011436, -0.0406904, -0.0125702)
                                                                                Node {
                                                                                    id: joint_408
                                                                                    objectName: "joint_408"
                                                                                    position: Qt.vector3d(-0.011436, -0.0406903, -0.0125702)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_409
                                    objectName: "joint_409"
                                    position: Qt.vector3d(-0.0261862, 0.0394677, -0.0832029)
                                    Node {
                                        id: joint_410
                                        objectName: "joint_410"
                                        position: Qt.vector3d(-0.00277126, -0.0406896, -0.0163775)
                                        Node {
                                            id: joint_411
                                            objectName: "joint_411"
                                            position: Qt.vector3d(-0.00277127, -0.0406896, -0.0163775)
                                            Node {
                                                id: joint_412
                                                objectName: "joint_412"
                                                position: Qt.vector3d(-0.00277125, -0.0406895, -0.0163775)
                                                Node {
                                                    id: joint_413
                                                    objectName: "joint_413"
                                                    position: Qt.vector3d(-0.00277127, -0.0406896, -0.0163775)
                                                    Node {
                                                        id: joint_414
                                                        objectName: "joint_414"
                                                        position: Qt.vector3d(-0.00277131, -0.0406895, -0.0163778)
                                                        Node {
                                                            id: joint_415
                                                            objectName: "joint_415"
                                                            position: Qt.vector3d(-0.00277132, -0.0406895, -0.0163778)
                                                            Node {
                                                                id: joint_416
                                                                objectName: "joint_416"
                                                                position: Qt.vector3d(-0.00277133, -0.0406893, -0.0163778)
                                                                Node {
                                                                    id: joint_417
                                                                    objectName: "joint_417"
                                                                    position: Qt.vector3d(-0.00277131, -0.0406895, -0.0163778)
                                                                    Node {
                                                                        id: joint_418
                                                                        objectName: "joint_418"
                                                                        position: Qt.vector3d(-0.00277131, -0.0406895, -0.0163778)
                                                                        Node {
                                                                            id: joint_419
                                                                            objectName: "joint_419"
                                                                            position: Qt.vector3d(-0.00277131, -0.0406895, -0.0163778)
                                                                            Node {
                                                                                id: joint_420
                                                                                objectName: "joint_420"
                                                                                position: Qt.vector3d(-0.00277132, -0.0406895, -0.0163778)
                                                                                Node {
                                                                                    id: joint_421
                                                                                    objectName: "joint_421"
                                                                                    position: Qt.vector3d(-0.00277131, -0.0406893, -0.0163778)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    position: Qt.vector3d(0.0261887, 0.0394677, -0.083203)
                                    Node {
                                        id: joint_423
                                        objectName: "joint_423"
                                        position: Qt.vector3d(0.00277128, -0.0406896, -0.0163775)
                                        Node {
                                            id: joint_424
                                            objectName: "joint_424"
                                            position: Qt.vector3d(0.00277126, -0.0406895, -0.0163775)
                                            Node {
                                                id: joint_425
                                                objectName: "joint_425"
                                                position: Qt.vector3d(0.00277127, -0.0406896, -0.0163775)
                                                Node {
                                                    id: joint_426
                                                    objectName: "joint_426"
                                                    position: Qt.vector3d(0.00277128, -0.0406896, -0.0163775)
                                                    Node {
                                                        id: joint_427
                                                        objectName: "joint_427"
                                                        position: Qt.vector3d(0.00277128, -0.0406895, -0.0163778)
                                                        Node {
                                                            id: joint_428
                                                            objectName: "joint_428"
                                                            position: Qt.vector3d(0.00277128, -0.0406893, -0.0163778)
                                                            Node {
                                                                id: joint_429
                                                                objectName: "joint_429"
                                                                position: Qt.vector3d(0.00277127, -0.0406895, -0.0163778)
                                                                Node {
                                                                    id: joint_430
                                                                    objectName: "joint_430"
                                                                    position: Qt.vector3d(0.00277129, -0.0406895, -0.0163778)
                                                                    Node {
                                                                        id: joint_431
                                                                        objectName: "joint_431"
                                                                        position: Qt.vector3d(0.00277128, -0.0406895, -0.0163778)
                                                                        Node {
                                                                            id: joint_432
                                                                            objectName: "joint_432"
                                                                            position: Qt.vector3d(0.00277129, -0.0406893, -0.0163778)
                                                                            Node {
                                                                                id: joint_433
                                                                                objectName: "joint_433"
                                                                                position: Qt.vector3d(0.00277128, -0.0406895, -0.0163778)
                                                                                Node {
                                                                                    id: joint_434
                                                                                    objectName: "joint_434"
                                                                                    position: Qt.vector3d(0.00277128, -0.0406895, -0.0163778)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_435
                                    objectName: "joint_435"
                                    position: Qt.vector3d(0.103623, 0.0382836, -0.0557224)
                                    Node {
                                        id: joint_436
                                        objectName: "joint_436"
                                        position: Qt.vector3d(0.0114359, -0.0406903, -0.01257)
                                        Node {
                                            id: joint_437
                                            objectName: "joint_437"
                                            position: Qt.vector3d(0.0114359, -0.0406904, -0.01257)
                                            Node {
                                                id: joint_438
                                                objectName: "joint_438"
                                                position: Qt.vector3d(0.0114359, -0.0406904, -0.01257)
                                                Node {
                                                    id: joint_439
                                                    objectName: "joint_439"
                                                    position: Qt.vector3d(0.0114359, -0.0406904, -0.01257)
                                                    Node {
                                                        id: joint_440
                                                        objectName: "joint_440"
                                                        position: Qt.vector3d(0.011436, -0.0406903, -0.0125702)
                                                        Node {
                                                            id: joint_441
                                                            objectName: "joint_441"
                                                            position: Qt.vector3d(0.011436, -0.0406903, -0.0125702)
                                                            Node {
                                                                id: joint_442
                                                                objectName: "joint_442"
                                                                position: Qt.vector3d(0.011436, -0.0406903, -0.0125702)
                                                                Node {
                                                                    id: joint_443
                                                                    objectName: "joint_443"
                                                                    position: Qt.vector3d(0.011436, -0.0406903, -0.0125702)
                                                                    Node {
                                                                        id: joint_444
                                                                        objectName: "joint_444"
                                                                        position: Qt.vector3d(0.011436, -0.0406903, -0.0125702)
                                                                        Node {
                                                                            id: joint_445
                                                                            objectName: "joint_445"
                                                                            position: Qt.vector3d(0.011436, -0.0406902, -0.0125702)
                                                                            Node {
                                                                                id: joint_446
                                                                                objectName: "joint_446"
                                                                                position: Qt.vector3d(0.011436, -0.0406903, -0.0125702)
                                                                                Node {
                                                                                    id: joint_447
                                                                                    objectName: "joint_447"
                                                                                    position: Qt.vector3d(0.011436, -0.0406903, -0.0125702)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    position: Qt.vector3d(0.128682, 0.0370997, -0.0282418)
                                    Node {
                                        id: joint_449
                                        objectName: "joint_449"
                                        position: Qt.vector3d(0.014558, -0.0406912, -0.00876249)
                                        Node {
                                            id: joint_450
                                            objectName: "joint_450"
                                            position: Qt.vector3d(0.014558, -0.0406912, -0.00876249)
                                            Node {
                                                id: joint_451
                                                objectName: "joint_451"
                                                position: Qt.vector3d(0.014558, -0.0406912, -0.00876248)
                                                Node {
                                                    id: joint_452
                                                    objectName: "joint_452"
                                                    position: Qt.vector3d(0.014558, -0.0406912, -0.0087625)
                                                    Node {
                                                        id: joint_453
                                                        objectName: "joint_453"
                                                        position: Qt.vector3d(0.0145581, -0.0406911, -0.00876261)
                                                        Node {
                                                            id: joint_454
                                                            objectName: "joint_454"
                                                            position: Qt.vector3d(0.0145581, -0.0406912, -0.00876261)
                                                            Node {
                                                                id: joint_455
                                                                objectName: "joint_455"
                                                                position: Qt.vector3d(0.0145581, -0.0406911, -0.00876261)
                                                                Node {
                                                                    id: joint_456
                                                                    objectName: "joint_456"
                                                                    position: Qt.vector3d(0.0145582, -0.0406911, -0.00876263)
                                                                    Node {
                                                                        id: joint_457
                                                                        objectName: "joint_457"
                                                                        position: Qt.vector3d(0.0145581, -0.0406911, -0.00876261)
                                                                        Node {
                                                                            id: joint_458
                                                                            objectName: "joint_458"
                                                                            position: Qt.vector3d(0.0145581, -0.0406911, -0.00876261)
                                                                            Node {
                                                                                id: joint_459
                                                                                objectName: "joint_459"
                                                                                position: Qt.vector3d(0.0145581, -0.0406912, -0.00876261)
                                                                                Node {
                                                                                    id: joint_460
                                                                                    objectName: "joint_460"
                                                                                    position: Qt.vector3d(0.0145581, -0.0406911, -0.00876261)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_461
                                    objectName: "joint_461"
                                    position: Qt.vector3d(0.135562, 0.0823834, 0.0306583)
                                    Node {
                                        id: joint_462
                                        objectName: "joint_462"
                                        position: Qt.vector3d(0.0130944, -0.0344046, -8.9837e-05)
                                        Node {
                                            id: joint_463
                                            objectName: "joint_463"
                                            position: Qt.vector3d(0.0130945, -0.0344045, -8.98412e-05)
                                            Node {
                                                id: joint_464
                                                objectName: "joint_464"
                                                position: Qt.vector3d(0.0130945, -0.0344046, -8.9837e-05)
                                                Node {
                                                    id: joint_465
                                                    objectName: "joint_465"
                                                    position: Qt.vector3d(0.0130944, -0.0344045, -8.98412e-05)
                                                    Node {
                                                        id: joint_466
                                                        objectName: "joint_466"
                                                        position: Qt.vector3d(0.0132029, -0.0343552, 2.64815e-06)
                                                        Node {
                                                            id: joint_467
                                                            objectName: "joint_467"
                                                            position: Qt.vector3d(0.013203, -0.0343553, 2.65241e-06)
                                                            Node {
                                                                id: joint_468
                                                                objectName: "joint_468"
                                                                position: Qt.vector3d(0.013203, -0.0343552, 2.64389e-06)
                                                                Node {
                                                                    id: joint_469
                                                                    objectName: "joint_469"
                                                                    position: Qt.vector3d(0.0132029, -0.0343552, 2.63538e-06)
                                                                    Node {
                                                                        id: joint_470
                                                                        objectName: "joint_470"
                                                                        position: Qt.vector3d(0.0132065, -0.0343535, 5.64967e-06)
                                                                        Node {
                                                                            id: joint_471
                                                                            objectName: "joint_471"
                                                                            position: Qt.vector3d(0.0132065, -0.0343535, 5.64967e-06)
                                                                            Node {
                                                                                id: joint_472
                                                                                objectName: "joint_472"
                                                                                position: Qt.vector3d(0.0132065, -0.0343535, 5.64115e-06)
                                                                                Node {
                                                                                    id: joint_473
                                                                                    objectName: "joint_473"
                                                                                    position: Qt.vector3d(0.0132065, -0.0343535, 5.65818e-06)
                                                                                    Node {
                                                                                        id: joint_474
                                                                                        objectName: "joint_474"
                                                                                        position: Qt.vector3d(0.0132065, -0.0343535, 5.64967e-06)
                                                                                        Node {
                                                                                            id: joint_475
                                                                                            objectName: "joint_475"
                                                                                            position: Qt.vector3d(0.0132064, -0.0343537, 5.65818e-06)
                                                                                            Node {
                                                                                                id: joint_476
                                                                                                objectName: "joint_476"
                                                                                                position: Qt.vector3d(0.0132065, -0.0343535, 5.64115e-06)
                                                                                                Node {
                                                                                                    id: joint_477
                                                                                                    objectName: "joint_477"
                                                                                                    position: Qt.vector3d(0.0132065, -0.0343535, 5.64541e-06)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_478
                                    objectName: "joint_478"
                                    position: Qt.vector3d(0.117381, 0.128851, 0.0620778)
                                    Node {
                                        id: joint_479
                                        objectName: "joint_479"
                                        position: Qt.vector3d(0.0129289, -0.03829, 0.00353657)
                                        Node {
                                            id: joint_480
                                            objectName: "joint_480"
                                            position: Qt.vector3d(0.0129289, -0.03829, 0.00353656)
                                            Node {
                                                id: joint_481
                                                objectName: "joint_481"
                                                position: Qt.vector3d(0.0129289, -0.03829, 0.00353658)
                                                Node {
                                                    id: joint_482
                                                    objectName: "joint_482"
                                                    position: Qt.vector3d(0.0129289, -0.03829, 0.00353656)
                                                    Node {
                                                        id: joint_483
                                                        objectName: "joint_483"
                                                        position: Qt.vector3d(0.0131457, -0.0381914, 0.00372155)
                                                        Node {
                                                            id: joint_484
                                                            objectName: "joint_484"
                                                            position: Qt.vector3d(0.0131458, -0.0381914, 0.00372157)
                                                            Node {
                                                                id: joint_485
                                                                objectName: "joint_485"
                                                                position: Qt.vector3d(0.0131458, -0.0381913, 0.00372156)
                                                                Node {
                                                                    id: joint_486
                                                                    objectName: "joint_486"
                                                                    position: Qt.vector3d(0.0131457, -0.0381914, 0.00372154)
                                                                    Node {
                                                                        id: joint_487
                                                                        objectName: "joint_487"
                                                                        position: Qt.vector3d(0.0131528, -0.0381881, 0.00372758)
                                                                        Node {
                                                                            id: joint_488
                                                                            objectName: "joint_488"
                                                                            position: Qt.vector3d(0.0131528, -0.0381881, 0.00372757)
                                                                            Node {
                                                                                id: joint_489
                                                                                objectName: "joint_489"
                                                                                position: Qt.vector3d(0.0131528, -0.0381881, 0.00372756)
                                                                                Node {
                                                                                    id: joint_490
                                                                                    objectName: "joint_490"
                                                                                    position: Qt.vector3d(0.0131528, -0.0381881, 0.00372759)
                                                                                    Node {
                                                                                        id: joint_491
                                                                                        objectName: "joint_491"
                                                                                        position: Qt.vector3d(0.0131528, -0.0381881, 0.00372757)
                                                                                        Node {
                                                                                            id: joint_492
                                                                                            objectName: "joint_492"
                                                                                            position: Qt.vector3d(0.0131527, -0.0381881, 0.00372757)
                                                                                            Node {
                                                                                                id: joint_493
                                                                                                objectName: "joint_493"
                                                                                                position: Qt.vector3d(0.0131528, -0.0381881, 0.00372756)
                                                                                                Node {
                                                                                                    id: joint_494
                                                                                                    objectName: "joint_494"
                                                                                                    position: Qt.vector3d(0.0131528, -0.038188, 0.00372757)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_495
                                    objectName: "joint_495"
                                    position: Qt.vector3d(0.0661341, 0.178786, 0.106882)
                                    Node {
                                        id: joint_496
                                        objectName: "joint_496"
                                        position: Qt.vector3d(0.00850944, -0.042643, 0.00800633)
                                        Node {
                                            id: joint_497
                                            objectName: "joint_497"
                                            position: Qt.vector3d(0.00850947, -0.042643, 0.00800633)
                                            Node {
                                                id: joint_498
                                                objectName: "joint_498"
                                                position: Qt.vector3d(0.00850947, -0.0426429, 0.00800637)
                                                Node {
                                                    id: joint_499
                                                    objectName: "joint_499"
                                                    position: Qt.vector3d(0.00850944, -0.042643, 0.00800632)
                                                    Node {
                                                        id: joint_500
                                                        objectName: "joint_500"
                                                        position: Qt.vector3d(0.00872621, -0.0425444, 0.00819138)
                                                        Node {
                                                            id: joint_501
                                                            objectName: "joint_501"
                                                            position: Qt.vector3d(0.00872629, -0.0425442, 0.00819142)
                                                            Node {
                                                                id: joint_502
                                                                objectName: "joint_502"
                                                                position: Qt.vector3d(0.00872627, -0.0425444, 0.00819138)
                                                                Node {
                                                                    id: joint_503
                                                                    objectName: "joint_503"
                                                                    position: Qt.vector3d(0.0087262, -0.0425442, 0.0081914)
                                                                    Node {
                                                                        id: joint_504
                                                                        objectName: "joint_504"
                                                                        position: Qt.vector3d(0.00873327, -0.0425411, 0.00819744)
                                                                        Node {
                                                                            id: joint_505
                                                                            objectName: "joint_505"
                                                                            position: Qt.vector3d(0.00873329, -0.0425411, 0.00819744)
                                                                            Node {
                                                                                id: joint_506
                                                                                objectName: "joint_506"
                                                                                position: Qt.vector3d(0.00873326, -0.042541, 0.00819741)
                                                                                Node {
                                                                                    id: joint_507
                                                                                    objectName: "joint_507"
                                                                                    position: Qt.vector3d(0.00873329, -0.0425411, 0.00819746)
                                                                                    Node {
                                                                                        id: joint_508
                                                                                        objectName: "joint_508"
                                                                                        position: Qt.vector3d(0.00873327, -0.0425411, 0.00819743)
                                                                                        Node {
                                                                                            id: joint_509
                                                                                            objectName: "joint_509"
                                                                                            position: Qt.vector3d(0.00873326, -0.042541, 0.00819744)
                                                                                            Node {
                                                                                                id: joint_510
                                                                                                objectName: "joint_510"
                                                                                                position: Qt.vector3d(0.00873329, -0.0425411, 0.00819741)
                                                                                                Node {
                                                                                                    id: joint_511
                                                                                                    objectName: "joint_511"
                                                                                                    position: Qt.vector3d(0.00873326, -0.042541, 0.00819743)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_512
                                    objectName: "joint_512"
                                    position: Qt.vector3d(0.033067, 0.182253, 0.120266)
                                    Node {
                                        id: joint_513
                                        objectName: "joint_513"
                                        position: Qt.vector3d(0.00425559, -0.0431103, 0.00884969)
                                        Node {
                                            id: joint_514
                                            objectName: "joint_514"
                                            position: Qt.vector3d(0.0042556, -0.0431104, 0.00884969)
                                            Node {
                                                id: joint_515
                                                objectName: "joint_515"
                                                position: Qt.vector3d(0.0042556, -0.0431104, 0.00884972)
                                                Node {
                                                    id: joint_516
                                                    objectName: "joint_516"
                                                    position: Qt.vector3d(0.00425559, -0.0431104, 0.00884969)
                                                    Node {
                                                        id: joint_517
                                                        objectName: "joint_517"
                                                        position: Qt.vector3d(0.00436397, -0.043061, 0.00894233)
                                                        Node {
                                                            id: joint_518
                                                            objectName: "joint_518"
                                                            position: Qt.vector3d(0.00436402, -0.0430611, 0.0089423)
                                                            Node {
                                                                id: joint_519
                                                                objectName: "joint_519"
                                                                position: Qt.vector3d(0.004364, -0.0430611, 0.00894231)
                                                                Node {
                                                                    id: joint_520
                                                                    objectName: "joint_520"
                                                                    position: Qt.vector3d(0.00436398, -0.043061, 0.00894231)
                                                                    Node {
                                                                        id: joint_521
                                                                        objectName: "joint_521"
                                                                        position: Qt.vector3d(0.0043675, -0.0430595, 0.0089454)
                                                                        Node {
                                                                            id: joint_522
                                                                            objectName: "joint_522"
                                                                            position: Qt.vector3d(0.00436751, -0.0430593, 0.00894538)
                                                                            Node {
                                                                                id: joint_523
                                                                                objectName: "joint_523"
                                                                                position: Qt.vector3d(0.0043675, -0.0430595, 0.00894536)
                                                                                Node {
                                                                                    id: joint_524
                                                                                    objectName: "joint_524"
                                                                                    position: Qt.vector3d(0.00436751, -0.0430593, 0.0089454)
                                                                                    Node {
                                                                                        id: joint_525
                                                                                        objectName: "joint_525"
                                                                                        position: Qt.vector3d(0.0043675, -0.0430595, 0.00894536)
                                                                                        Node {
                                                                                            id: joint_526
                                                                                            objectName: "joint_526"
                                                                                            position: Qt.vector3d(0.00436749, -0.0430593, 0.00894538)
                                                                                            Node {
                                                                                                id: joint_527
                                                                                                objectName: "joint_527"
                                                                                                position: Qt.vector3d(0.00436751, -0.0430595, 0.00894536)
                                                                                                Node {
                                                                                                    id: joint_528
                                                                                                    objectName: "joint_528"
                                                                                                    position: Qt.vector3d(0.0043675, -0.0430594, 0.00894536)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    id: joint_529
                                    objectName: "joint_529"
                                    position: Qt.vector3d(-0.0330655, 0.182253, 0.120266)
                                    Node {
                                        id: joint_530
                                        objectName: "joint_530"
                                        position: Qt.vector3d(-0.00425327, -0.0431104, 0.00884971)
                                        Node {
                                            id: joint_531
                                            objectName: "joint_531"
                                            position: Qt.vector3d(-0.00425328, -0.0431104, 0.00884971)
                                            Node {
                                                id: joint_532
                                                objectName: "joint_532"
                                                position: Qt.vector3d(-0.00425328, -0.0431103, 0.00884974)
                                                Node {
                                                    id: joint_533
                                                    objectName: "joint_533"
                                                    position: Qt.vector3d(-0.00425326, -0.0431104, 0.00884971)
                                                    Node {
                                                        id: joint_534
                                                        objectName: "joint_534"
                                                        position: Qt.vector3d(-0.00436168, -0.0430611, 0.0089423)
                                                        Node {
                                                            id: joint_535
                                                            objectName: "joint_535"
                                                            position: Qt.vector3d(-0.00436168, -0.0430611, 0.00894228)
                                                            Node {
                                                                id: joint_536
                                                                objectName: "joint_536"
                                                                position: Qt.vector3d(-0.0043617, -0.0430611, 0.00894226)
                                                                Node {
                                                                    id: joint_537
                                                                    objectName: "joint_537"
                                                                    position: Qt.vector3d(-0.0043617, -0.043061, 0.00894233)
                                                                    Node {
                                                                        id: joint_538
                                                                        objectName: "joint_538"
                                                                        position: Qt.vector3d(-0.00436518, -0.0430595, 0.00894536)
                                                                        Node {
                                                                            id: joint_539
                                                                            objectName: "joint_539"
                                                                            position: Qt.vector3d(-0.00436519, -0.0430595, 0.00894536)
                                                                            Node {
                                                                                id: joint_540
                                                                                objectName: "joint_540"
                                                                                position: Qt.vector3d(-0.0043652, -0.0430595, 0.00894536)
                                                                                Node {
                                                                                    id: joint_541
                                                                                    objectName: "joint_541"
                                                                                    position: Qt.vector3d(-0.00436519, -0.0430593, 0.00894538)
                                                                                    Node {
                                                                                        id: joint_542
                                                                                        objectName: "joint_542"
                                                                                        position: Qt.vector3d(-0.00436519, -0.0430595, 0.00894535)
                                                                                        Node {
                                                                                            id: joint_543
                                                                                            objectName: "joint_543"
                                                                                            position: Qt.vector3d(-0.00436519, -0.0430595, 0.00894538)
                                                                                            Node {
                                                                                                id: joint_544
                                                                                                objectName: "joint_544"
                                                                                                position: Qt.vector3d(-0.00436519, -0.0430594, 0.00894535)
                                                                                                Node {
                                                                                                    id: joint_545
                                                                                                    objectName: "joint_545"
                                                                                                    position: Qt.vector3d(-0.00436519, -0.0430594, 0.00894535)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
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
                                    position: Qt.vector3d(-0.066131, 0.178786, 0.106882)
                                    Node {
                                        id: joint_547
                                        objectName: "joint_547"
                                        position: Qt.vector3d(-0.00850828, -0.042643, 0.00800637)
                                        Node {
                                            id: joint_548
                                            objectName: "joint_548"
                                            position: Qt.vector3d(-0.00850829, -0.042643, 0.00800636)
                                            Node {
                                                id: joint_549
                                                objectName: "joint_549"
                                                position: Qt.vector3d(-0.00850828, -0.042643, 0.00800637)
                                                Node {
                                                    id: joint_550
                                                    objectName: "joint_550"
                                                    position: Qt.vector3d(-0.00850826, -0.042643, 0.00800635)
                                                    Node {
                                                        id: joint_551
                                                        objectName: "joint_551"
                                                        position: Qt.vector3d(-0.00872512, -0.0425444, 0.00819136)
                                                        Node {
                                                            id: joint_552
                                                            objectName: "joint_552"
                                                            position: Qt.vector3d(-0.0087251, -0.0425444, 0.00819133)
                                                            Node {
                                                                id: joint_553
                                                                objectName: "joint_553"
                                                                position: Qt.vector3d(-0.00872514, -0.0425444, 0.00819133)
                                                                Node {
                                                                    id: joint_554
                                                                    objectName: "joint_554"
                                                                    position: Qt.vector3d(-0.00872513, -0.0425444, 0.00819138)
                                                                    Node {
                                                                        id: joint_555
                                                                        objectName: "joint_555"
                                                                        position: Qt.vector3d(-0.00873211, -0.0425411, 0.00819741)
                                                                        Node {
                                                                            id: joint_556
                                                                            objectName: "joint_556"
                                                                            position: Qt.vector3d(-0.00873211, -0.0425411, 0.00819741)
                                                                            Node {
                                                                                id: joint_557
                                                                                objectName: "joint_557"
                                                                                position: Qt.vector3d(-0.00873213, -0.0425411, 0.00819743)
                                                                                Node {
                                                                                    id: joint_558
                                                                                    objectName: "joint_558"
                                                                                    position: Qt.vector3d(-0.00873211, -0.0425411, 0.00819741)
                                                                                    Node {
                                                                                        id: joint_559
                                                                                        objectName: "joint_559"
                                                                                        position: Qt.vector3d(-0.0087321, -0.0425411, 0.00819741)
                                                                                        Node {
                                                                                            id: joint_560
                                                                                            objectName: "joint_560"
                                                                                            position: Qt.vector3d(-0.00873211, -0.0425411, 0.00819741)
                                                                                            Node {
                                                                                                id: joint_561
                                                                                                objectName: "joint_561"
                                                                                                position: Qt.vector3d(-0.00873213, -0.0425411, 0.00819741)
                                                                                                Node {
                                                                                                    id: joint_562
                                                                                                    objectName: "joint_562"
                                                                                                    position: Qt.vector3d(-0.00873211, -0.0425411, 0.00819739)
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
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
                position: Qt.vector3d(0.183285, 0, 0.0159086)
                Node {
                    id: joint_005
                    objectName: "joint_005"
                    position: Qt.vector3d(0, 0.162666, 0)
                    Node {
                        id: joint_006
                        objectName: "joint_006"
                        position: Qt.vector3d(-0.0203475, -0.170031, 0.170379)
                    }
                }
            }
            Node {
                id: joint_007
                objectName: "joint_007"
                position: Qt.vector3d(-0.183285, 0, 0.0159087)
                Node {
                    id: joint_008
                    objectName: "joint_008"
                    position: Qt.vector3d(0, 0.162665, 0)
                    Node {
                        id: joint_009
                        objectName: "joint_009"
                        position: Qt.vector3d(0.0203475, -0.170029, 0.170379)
                    }
                }
            }
        }
        Model {
            id: face_skin
            objectName: "face_skin"
            source: "meshes/face_skin_mesh.mesh"
            skin: skin814
            materials: [
                face_skin_material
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
            id: neck579
            objectName: "neck"
            source: "meshes/neck_mesh.mesh"
            skin: skin814
            materials: [
                neck_material
            ]
            morphTargets: [
                blink_morphtarget585,
                happy_eyes_morphtarget586,
                focus_eyes_morphtarget587,
                talk_open_morphtarget588,
                laugh_morphtarget589,
                smile_morphtarget590,
                talk_wide_morphtarget591,
                talk_round_morphtarget592
            ]
        }
        Model {
            id: upper_skin
            objectName: "upper_skin"
            source: "meshes/upper_skin_mesh.mesh"
            skin: skin814
            materials: [
                upper_skin_material
            ]
            morphTargets: [
                blink_morphtarget597,
                happy_eyes_morphtarget598,
                focus_eyes_morphtarget599,
                talk_open_morphtarget600,
                laugh_morphtarget601,
                smile_morphtarget602,
                talk_wide_morphtarget603,
                talk_round_morphtarget604
            ]
        }
        Model {
            id: inner_skin
            objectName: "inner_skin"
            source: "meshes/inner_skin_mesh.mesh"
            skin: skin814
            materials: [
                inner_skin_material
            ]
            morphTargets: [
                blink_morphtarget609,
                happy_eyes_morphtarget610,
                focus_eyes_morphtarget611,
                talk_open_morphtarget612,
                laugh_morphtarget613,
                smile_morphtarget614,
                talk_wide_morphtarget615,
                talk_round_morphtarget616
            ]
        }
        Model {
            id: lower_skin
            objectName: "lower_skin"
            source: "meshes/lower_skin_mesh.mesh"
            skin: skin814
            materials: [
                lower_skin_material
            ]
            morphTargets: [
                blink_morphtarget621,
                happy_eyes_morphtarget622,
                focus_eyes_morphtarget623,
                talk_open_morphtarget624,
                laugh_morphtarget625,
                smile_morphtarget626,
                talk_wide_morphtarget627,
                talk_round_morphtarget628
            ]
        }
        Model {
            id: hair_base
            objectName: "hair_base"
            source: "meshes/hair_base_mesh.mesh"
            skin: skin814
            materials: [
                hair_base_material
            ]
            morphTargets: [
                blink_morphtarget633,
                happy_eyes_morphtarget634,
                focus_eyes_morphtarget635,
                talk_open_morphtarget636,
                laugh_morphtarget637,
                smile_morphtarget638,
                talk_wide_morphtarget639,
                talk_round_morphtarget640
            ]
        }
        Model {
            id: brows
            objectName: "brows"
            source: "meshes/brows_mesh.mesh"
            skin: skin814
            materials: [
                brows_material
            ]
            morphTargets: [
                blink_morphtarget645,
                happy_eyes_morphtarget646,
                focus_eyes_morphtarget647,
                talk_open_morphtarget648,
                laugh_morphtarget649,
                smile_morphtarget650,
                talk_wide_morphtarget651,
                talk_round_morphtarget652
            ]
        }
        Model {
            id: lashes
            objectName: "lashes"
            source: "meshes/lashes_mesh.mesh"
            skin: skin814
            materials: [
                lashes_material
            ]
            morphTargets: [
                blink_morphtarget657,
                happy_eyes_morphtarget658,
                focus_eyes_morphtarget659,
                talk_open_morphtarget660,
                laugh_morphtarget661,
                smile_morphtarget662,
                talk_wide_morphtarget663,
                talk_round_morphtarget664
            ]
        }
        Model {
            id: eyelids
            objectName: "eyelids"
            source: "meshes/eyelids_mesh.mesh"
            skin: skin814
            materials: [
                eyelids_material
            ]
            morphTargets: [
                blink_morphtarget669,
                happy_eyes_morphtarget670,
                focus_eyes_morphtarget671,
                talk_open_morphtarget672,
                laugh_morphtarget673,
                smile_morphtarget674,
                talk_wide_morphtarget675,
                talk_round_morphtarget676
            ]
        }
        Model {
            id: iris
            objectName: "iris"
            source: "meshes/iris_mesh.mesh"
            skin: skin814
            materials: [
                iris_material
            ]
            morphTargets: [
                blink_morphtarget681,
                happy_eyes_morphtarget682,
                focus_eyes_morphtarget683,
                talk_open_morphtarget684,
                laugh_morphtarget685,
                smile_morphtarget686,
                talk_wide_morphtarget687,
                talk_round_morphtarget688
            ]
        }
        Model {
            id: eye_glint
            objectName: "eye_glint"
            source: "meshes/eye_glint_mesh.mesh"
            skin: skin814
            materials: [
                eye_glint_material
            ]
            morphTargets: [
                blink_morphtarget693,
                happy_eyes_morphtarget694,
                focus_eyes_morphtarget695,
                talk_open_morphtarget696,
                laugh_morphtarget697,
                smile_morphtarget698,
                talk_wide_morphtarget699,
                talk_round_morphtarget700
            ]
        }
        Model {
            id: eye_glint_soft
            objectName: "eye_glint_soft"
            source: "meshes/eye_glint_soft_mesh.mesh"
            skin: skin814
            materials: [
                eye_glint_soft_material
            ]
            morphTargets: [
                blink_morphtarget705,
                happy_eyes_morphtarget706,
                focus_eyes_morphtarget707,
                talk_open_morphtarget708,
                laugh_morphtarget709,
                smile_morphtarget710,
                talk_wide_morphtarget711,
                talk_round_morphtarget712
            ]
        }
        Model {
            id: eye_white
            objectName: "eye_white"
            source: "meshes/eye_white_mesh.mesh"
            skin: skin814
            materials: [
                eye_white_material
            ]
            morphTargets: [
                blink_morphtarget717,
                happy_eyes_morphtarget718,
                focus_eyes_morphtarget719,
                talk_open_morphtarget720,
                laugh_morphtarget721,
                smile_morphtarget722,
                talk_wide_morphtarget723,
                talk_round_morphtarget724
            ]
        }
        Model {
            id: mouth_inside
            objectName: "mouth_inside"
            source: "meshes/mouth_inside_mesh.mesh"
            skin: skin814
            materials: [
                mouth_inside_material
            ]
            morphTargets: [
                blink_morphtarget729,
                happy_eyes_morphtarget730,
                focus_eyes_morphtarget731,
                talk_open_morphtarget732,
                laugh_morphtarget733,
                smile_morphtarget734,
                talk_wide_morphtarget735,
                talk_round_morphtarget736
            ]
        }
        Model {
            id: tongue
            objectName: "tongue"
            source: "meshes/tongue_mesh.mesh"
            skin: skin814
            materials: [
                tongue_material
            ]
            morphTargets: [
                blink_morphtarget741,
                happy_eyes_morphtarget742,
                focus_eyes_morphtarget743,
                talk_open_morphtarget744,
                laugh_morphtarget745,
                smile_morphtarget746,
                talk_wide_morphtarget747,
                talk_round_morphtarget748
            ]
        }
        Model {
            id: teeth
            objectName: "teeth"
            source: "meshes/teeth_mesh.mesh"
            skin: skin814
            materials: [
                teeth_material
            ]
            morphTargets: [
                blink_morphtarget753,
                happy_eyes_morphtarget754,
                focus_eyes_morphtarget755,
                talk_open_morphtarget756,
                laugh_morphtarget757,
                smile_morphtarget758,
                talk_wide_morphtarget759,
                talk_round_morphtarget760
            ]
        }
        Model {
            id: mouth_line
            objectName: "mouth_line"
            source: "meshes/mouth_line_mesh.mesh"
            skin: skin814
            materials: [
                mouth_line_material
            ]
            morphTargets: [
                blink_morphtarget765,
                happy_eyes_morphtarget766,
                focus_eyes_morphtarget767,
                talk_open_morphtarget768,
                laugh_morphtarget769,
                smile_morphtarget770,
                talk_wide_morphtarget771,
                talk_round_morphtarget772
            ]
        }
        Model {
            id: hair_accessories
            objectName: "hair_accessories"
            source: "meshes/hair_accessories_mesh.mesh"
            skin: skin814
            materials: [
                hair_accessories_material
            ]
            morphTargets: [
                blink_morphtarget777,
                happy_eyes_morphtarget778,
                focus_eyes_morphtarget779,
                talk_open_morphtarget780,
                laugh_morphtarget781,
                smile_morphtarget782,
                talk_wide_morphtarget783,
                talk_round_morphtarget784
            ]
        }
        Model {
            id: nails
            objectName: "nails"
            source: "meshes/nails_mesh.mesh"
            skin: skin814
            materials: [
                nails_material
            ]
            morphTargets: [
                blink_morphtarget789,
                happy_eyes_morphtarget790,
                focus_eyes_morphtarget791,
                talk_open_morphtarget792,
                laugh_morphtarget793,
                smile_morphtarget794,
                talk_wide_morphtarget795,
                talk_round_morphtarget796
            ]
        }
        Model {
            id: outfit
            objectName: "outfit"
            source: "meshes/outfit_mesh.mesh"
            skin: skin814
            materials: [
                outfit_material
            ]
            morphTargets: [
                blink_morphtarget803,
                happy_eyes_morphtarget804,
                focus_eyes_morphtarget805,
                talk_open_morphtarget806,
                laugh_morphtarget807,
                smile_morphtarget808,
                talk_wide_morphtarget809,
                talk_round_morphtarget810
            ]
        }
        Model {
            id: eye_shadow
            objectName: "eye_shadow"
            source: "meshes/eye_shadow_mesh.mesh"
            skin: skin814
            materials: [
                eye_shadow_material
            ]
            morphTargets: [
                blink_morphtarget815,
                happy_eyes_morphtarget816,
                focus_eyes_morphtarget817,
                talk_open_morphtarget818,
                laugh_morphtarget819,
                smile_morphtarget820,
                talk_wide_morphtarget821,
                talk_round_morphtarget822
            ]
        }
    }

    // Animations:
}
