import QtQuick
import QtQuick3D

CustomMaterial {
    id: material
    required property Texture colorTexture
    required property Texture rampTexture
    property Texture detailTexture: material.colorTexture
    property Texture sphereTexture: material.colorTexture
    property real detailStrength: 0.0
    property real sphereStrength: 0.0
    property real sphereMode: 2.0
    property vector3d grade: Qt.vector3d(1, 1, 1)
    property vector3d detailGrade: Qt.vector3d(1, 1, 1)
    property real shadowFloor: 0.62
    property real specularAmount: 0.055
    property real rimAmount: 0.025
    property real colorContrast: 1.0
    property real colorSaturation: 1.0
    property real brightnessLift: 0.0
    property real emissiveFloor: 0.07
    property real rimPower: 3.0
    property vector3d rimColor: Qt.vector3d(0.55, 0.8, 1.0)
    property real specularPower: 27.0
    property vector3d specularColor: Qt.vector3d(1.0, 1.0, 1.0)
    property real roughnessValue: 0.65

    property TextureInput albedo: TextureInput { texture: material.colorTexture }
    property TextureInput toonRamp: TextureInput { texture: material.rampTexture }
    property TextureInput detailMap: TextureInput { texture: material.detailTexture }
    property TextureInput sphereMap: TextureInput { texture: material.sphereTexture }
    shadingMode: CustomMaterial.Shaded
    cullMode: CustomMaterial.NoCulling
    fragmentShader: "official-ramp.frag"
}
