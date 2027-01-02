"""Prepare a locally supplied PMX character for StudyCompanion."""
import argparse
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

try:
    from PIL import Image
    from pmx_local import PmxInputError
    from pmx_to_qt import IncompatibleModel, convert, normalized, open_texture, qml_hair_chains, texture_path
except ModuleNotFoundError as error:
    if error.name == "PIL":
        sys.exit(5)
    raise


BONES = (
    "chest", "neck", "head", "eye_l", "eye_r", "upper_arm_l", "upper_arm_r",
    "forearm_l", "forearm_r", "wrist_l", "wrist_r", "shoulder_helper_l",
    "shoulder_helper_r", "elbow_helper_l", "elbow_helper_r",
    "index_base_l", "index_middle_l", "index_tip_l",
    "middle_base_l", "middle_middle_l", "middle_tip_l",
    "ring_base_l", "ring_middle_l", "ring_tip_l",
    "pinky_base_l", "pinky_middle_l", "pinky_tip_l",
    "index_base_r", "index_middle_r", "index_tip_r",
    "middle_base_r", "middle_middle_r", "middle_tip_r",
    "ring_base_r", "ring_middle_r", "ring_tip_r",
    "pinky_base_r", "pinky_middle_r", "pinky_tip_r",
    "thumb_base_l", "thumb_middle_l", "thumb_tip_l",
    "thumb_base_r", "thumb_middle_r", "thumb_tip_r",
    "waist", "lower_spine", "clavicle_l", "clavicle_r",
    "thigh_l", "knee_l", "ankle_l", "thigh_r", "knee_r", "ankle_r",
    "thigh_fk_l", "knee_fk_l", "ankle_fk_l", "thigh_fk_r", "knee_fk_r", "ankle_fk_r",
    "knee_helper_l", "knee_helper_r", "ankle_helper_l", "ankle_helper_r",
)
MORPHS = ("blink", "happy_eyes", "focus_eyes", "talk_open", "laugh", "smile", "talk_wide", "talk_round")
SKIN_MATERIALS = {"face_skin", "neck", "upper_skin", "inner_skin", "lower_skin"}
BASE_MATERIALS = SKIN_MATERIALS | {"hair_base", "hair_accessories", "outfit", "nails"}
RAMP_FILES = {"skin": "skin.bmp", "hair": "hair.bmp", "cloth": "toon_defo.bmp"}
RAMP_ALIASES = {"skin": "skin", "hair": "hair", "hair2": "hair2", "toon_defo": "cloth"}
DEFAULT_RAMP_COLORS = {
    "skin": ((255, 255, 255), (253, 226, 220)),
    "hair": ((255, 255, 255), (235, 202, 213)),
    "hair2": ((255, 255, 255), (235, 202, 213)),
    "cloth": ((255, 255, 255), (218, 220, 234)),
}
MATERIAL_BLOCK = re.compile(r"(?ms)^    PrincipledMaterial \{\n.*?^    \}")
LAYER_LINES = (
    "detailTexture", "detailStrength", "sphereTexture", "sphereMode", "sphereStrength",
)


def patch_scene(qml, profile, layer_assets=None):
    original, bones, morphs, lower, upper, width, materials, hair_chains = profile
    # Balsam emits a separate Skin instance for each mesh even with one glTF skin.
    skin_blocks = list(re.finditer(r"(?ms)^    Skin \{\n.*?^    \}\n", qml))
    skin_ids = {}
    for match in reversed(skin_blocks):
        block = match[0]
        match_id = re.search(r"(?m)^        id: (\w+)", block)
        ident = match_id[1]
        signature = block[:match_id.start(1)] + block[match_id.end(1):]
        if signature in skin_ids:
            qml = qml[:match.start()] + qml[match.end():]
            qml = re.sub(rf"(?m)^(\s*skin: ){ident}$", rf"\g<1>{skin_ids[signature]}", qml)
        else:
            skin_ids[signature] = ident

    extra = qml_hair_chains(hair_chains)
    extra += "".join(f"    property alias rig_{bone}: {bone}\n" for bone in BONES if bone in bones)
    extra += "".join(f"    property real morph_{morph}: 0\n" for morph in MORPHS if morph in morphs)
    if not original:
        extra += f"    property real avatarCenter: {(lower + upper) / 2:.6f}\n"
        extra += f"    property real avatarHeight: {max(0.5, upper - lower) * 1.12:.6f}\n"
        extra += f"    property real avatarWidth: {max(1.55, width * 0.92):.6f}\n"
    qml = qml.replace("    id: node\n", "    id: node\n\n" + extra, 1)

    def apply_morph(match):
        name = match[1]
        return match[0].replace("        attributes:", f"        weight: node.morph_{name}\n        attributes:")

    qml = re.sub(r'(?ms)^    MorphTarget \{\n        id: \w+\n        objectName: "('
                 + "|".join(MORPHS) + r')"\n.*?^    \}', apply_morph, qml)
    return ("// Generated locally from the supplied PMX. See the source model's notices.\n"
            + shade_scene(qml, original, materials, layer_assets or {}))


def ramp_name(texture):
    stem = Path(str(texture).replace("\\", "/")).stem.lower()
    if stem in RAMP_ALIASES:
        return RAMP_ALIASES[stem]
    return stem if re.fullmatch(r"toon_\d+", stem) else ""


def ramp_ids(materials):
    names = list(RAMP_FILES)
    for style in materials.values():
        name = ramp_name(style.get("toon", ""))
        if name and name not in names:
            names.append(name)
    return names


def shade_scene(qml, original, materials, layer_assets):
    extra = "".join(f'    Texture {{ id: {name}Ramp; source: "ramps/{name}.png"; '
                    'tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }\n'
                    for name in ramp_ids(materials))
    for _, asset in sorted(layer_assets.items()):
        extra += (f'    Texture {{ id: {asset["id"]}Texture; source: "{asset["path"]}"; '
                  'generateMipmaps: true; mipFilter: Texture.Linear; '
                  'tilingModeHorizontal: Texture.ClampToEdge; tilingModeVertical: Texture.ClampToEdge }\n')
    qml = qml.replace("    id: node\n", "    id: node\n\n" + extra, 1)

    is_norma = not original and any(
        normalized(style.get("name", "")) == "\u8d34\u8eab\u8863\u7269"
        for style in materials.values()
    )

    def material(match):
        block = match[0]
        ident = re.search(r'objectName: "([^"]+)"', block)
        if not ident:
            return block
        mat = ident[1]
        style = materials.get(mat, {"name": "", "toon": "", "detail": "", "sphere": "", "sphere_mode": 0})
        name = normalized(style["name"])
        toon = style["toon"]
        eye = mat in {"iris", "eye_glint", "eye_glint_soft"} if original else (
            name in {"目", "眼", "眼睛", "眼白", "虹膜", "iris"} or name.startswith(("目光", "眼光")))
        if eye or name in {"头发高光", "发光", "hair_highlight"}:
            return block.replace("        roughness:", "        lighting: PrincipledMaterial.NoLighting\n        roughness:")
        texture_id = re.search(r"baseColorMap: (\w+)", block)
        if not texture_id or (original and mat not in BASE_MATERIALS):
            return block
        if not original and not (mat.startswith("part_") and "alphaMode: PrincipledMaterial.Opaque" in block):
            return block

        tint = "Qt.vector3d(1, 1, 1)"
        ramp, floor, specular, rim = "cloth", .56, .065, .025
        skin = mat in SKIN_MATERIALS if original else (
            # Remielle's exposed lower-body skin is still named "\u4f53\u4e0b" in the
            # source PMX, so classify it with the other skin materials.
            name in {"\u989c", "\u9854", "\u8138", "\u9762", "\u9996", "\u9888", "\u624b", "\u624b2", "\u808c", "\u808c2", "\u808c\u4e0b", "\u4f53\u4e0b", "body_skin", "face", "skin"}
            or name.startswith(("\u808c_", "\u76ae\u80a4"))
            or (is_norma and name == "\u8d34\u8eab\u8863\u7269"))
        hair = mat == "hair_base" if original else (
            name in {"发", "髮", "髪", "头发", "前发", "后发", "发呆毛", "hair"}
            or name.startswith(("前发", "后发", "前髪", "前髮", "后髪", "后髮", "头发", "髮")))
        if skin:
            ramp, floor, specular, rim = "skin", .76, .018, .012
            tint = "Qt.vector3d(0.95, 0.98, 1.0)"
            if is_norma:
                ramp = "toon_01"
                floor = .76
                tint = "Qt.vector3d(1.035, 0.99, 0.96)"
        elif hair:
            ramp, floor, specular, rim = "hair", .75, .085, .062
            tint = "Qt.vector3d(1.13, 1.13, 1.10)" if original else "Qt.vector3d(1.08, 1.08, 1.08)"
        elif not original and any(term in name for term in ("金属", "metal", "合金")):
            floor, specular, rim = .64, .13, .045
        elif not original:
            floor, specular, rim = .67, .055, .032
        toon_ramp = ramp_name(toon)
        if toon_ramp and not (is_norma and skin):
            ramp = toon_ramp
        material_id = re.search(r"id: (\w+)", block)[1]
        culling = "CustomMaterial.NoCulling" if "PrincipledMaterial.NoCulling" in block else "CustomMaterial.BackFaceCulling"
        kind = "skin" if skin else ("hair" if hair else "cloth")
        lines = [
            "    OfficialRampMaterial {",
            f"        id: {material_id}",
            f'        objectName: "look-{kind}"',
            f"        cullMode: {culling}",
            f"        colorTexture: {texture_id[1]}",
            f"        rampTexture: {ramp}Ramp",
        ]
        detail_asset = layer_assets.get(style.get("detail", ""))
        sphere_asset = layer_assets.get(style.get("sphere", ""))
        if detail_asset:
            lines.append(f"        detailTexture: {detail_asset['id']}Texture")
            lines.append("        detailStrength: 1.000")
            in_skin_tone = any(term in style.get("detail_name", "") for term in ("\u808c", "\u76ae\u80a4"))
            if in_skin_tone and kind != "skin":
                # Skin artwork painted over a cloth-graded atlas needs its own
                # warm, brighter grade to match the skin surfaces beside it.
                lines.append("        detailGrade: Qt.vector3d(1.450, 1.200, 1.050)")
        if sphere_asset:
            mode = style.get("sphere_mode", 2)
            if mode == 1:
                strength = 0.600
            elif detail_asset:
                strength = 1.800
            else:
                strength = 1.000
            lines.append(f"        sphereTexture: {sphere_asset['id']}Texture")
            lines.append(f"        sphereMode: {float(mode):.1f}")
            lines.append(f"        sphereStrength: {strength:.3f}")
        lines.extend([
            f"        grade: {tint}",
            f"        shadowFloor: {floor}",
            f"        specularAmount: {specular}",
            f"        rimAmount: {rim}",
            "    }",
        ])
        return "\n".join(lines)

    return MATERIAL_BLOCK.sub(material, qml)


def default_ramp(kind):
    top, bottom = DEFAULT_RAMP_COLORS.get(kind, DEFAULT_RAMP_COLORS["cloth"])
    image = Image.new("RGBA", (1, 64))
    for y in range(64):
        amount = min(1.0, max(0.0, (y / 63 - 0.72) / 0.16))
        color = tuple(round(a + (b - a) * amount) for a, b in zip(top, bottom))
        image.putpixel((0, y), color + (255,))
    return image


def prepare_layer_assets(pmx, output, materials):
    assets = {}
    layers = output / "layers"
    if layers.exists():
        shutil.rmtree(layers)
    details = sorted({style["detail"] for style in materials.values() if style.get("detail")})
    spheres = sorted({style["sphere"] for style in materials.values() if style.get("sphere")})
    layers.mkdir(exist_ok=True)
    for kind, sources in (("detail", details), ("sphere", spheres)):
        for index, relative in enumerate(sources):
            path = texture_path(pmx.parent, relative)
            if not path.is_file():
                continue
            destination = f"layers/{kind}_{index:02d}.png"
            with open_texture(path) as image:
                image.convert("RGBA").save(output / destination, format="PNG")
            assets[relative] = dict(id=f"{kind}{index}", path=destination)
    return assets


def prepare_materials(pmx, output, original, materials):
    tools = Path(__file__).resolve().parent
    ramps = output / "ramps"
    ramps.mkdir(exist_ok=True)
    discovered = {}
    for style in materials.values():
        name = ramp_name(style.get("toon", ""))
        if name:
            discovered.setdefault(name, style["toon"])
    for name, filename in RAMP_FILES.items():
        sources = []
        if name in discovered:
            sources.append(discovered[name])
        sources.extend((f"tex/{filename}", filename) if original else (filename, f"tex/{filename}"))
        path = next((path for source in sources if (path := texture_path(pmx.parent, source)).is_file()), None)
        if path:
            with open_texture(path) as image:
                image.convert("RGBA").save(ramps / f"{name}.png", format="PNG")
        else:
            default_ramp(name).save(ramps / f"{name}.png", format="PNG")
    for name, filename in discovered.items():
        if name in RAMP_FILES:
            continue
        path = texture_path(pmx.parent, filename)
        if path.is_file():
            with open_texture(path) as image:
                if image.width > 64 and image.width == image.height:
                    middle = image.width // 2
                    image.convert("RGBA").crop((middle, 0, middle + 1, image.height)).save(
                        ramps / f"{name}.png", format="PNG")
                else:
                    image.convert("RGBA").save(ramps / f"{name}.png", format="PNG")
        else:
            default_ramp(name).save(ramps / f"{name}.png", format="PNG")
    for filename in ("OfficialRampMaterial.qml", "official-ramp.frag"):
        shutil.copyfile(tools / filename, output / filename)


def prepare(pmx, balsam, output):
    output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="study-companion-pmx-") as staging:
        stage = Path(staging)
        glb = stage / "official_dracaene.glb"
        profile = convert(pmx, glb)
        layer_assets = prepare_layer_assets(pmx, output, profile[6])
        subprocess.run([str(balsam), "-o", str(stage), str(glb)], check=True, timeout=75)
        generated_qml = next(stage.glob("*.qml"))
        (output / "OfficialRig.qml").write_text(patch_scene(generated_qml.read_text(encoding="utf-8"), profile,
                                                           layer_assets),
                                               encoding="utf-8")
        for folder in ("maps", "meshes"):
            if (stage / folder).is_dir():
                shutil.copytree(stage / folder, output / folder, dirs_exist_ok=True)

    prepare_materials(pmx, output, profile[0], profile[6])
    for notice in pmx.parent.glob("*.txt"):
        if texture_path(pmx.parent, notice.name).is_file():
            shutil.copyfile(notice, output / notice.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pmx", type=Path, required=True)
    parser.add_argument("--balsam", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    try:
        prepare(args.pmx.resolve(), args.balsam.resolve(), args.output.resolve())
    except PmxInputError as error:
        print(error, file=sys.stderr)
        return 6
    except IncompatibleModel as error:
        print(error, file=sys.stderr)
        return 3
    except FileNotFoundError as error:
        print(error, file=sys.stderr)
        return 4
    return 0


if __name__ == "__main__":
    sys.exit(main())
