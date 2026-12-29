import QtQuick
import QtQuick3D

CustomMaterial {
    id: material
    required property Texture colorTexture
    required property Texture rampTexture
    property vector3d grade: Qt.vector3d(1, 1, 1)
    property real warmth: 0
    property real shadowFloor: 0.62
    property real specularAmount: 0.055
    property real rimAmount: 0.025

    property TextureInput albedo: TextureInput { texture: material.colorTexture }
    property TextureInput toonRamp: TextureInput { texture: material.rampTexture }
    shadingMode: CustomMaterial.Shaded
    cullMode: CustomMaterial.NoCulling
    fragmentShader: "official-ramp.frag"
}
