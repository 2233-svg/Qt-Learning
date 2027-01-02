"""Apply the per-character material treatment to converted desktop companions."""

from pathlib import Path
import json
import re
import shutil


ROOT = Path(__file__).resolve().parents[1]
PRESET_ROOT = ROOT / "assets" / "local-model" / "presets"
AVATAR_ROOT = ROOT / "assets" / "local-model" / "avatar"
TEMPLATE_ROOT = ROOT / "tools"
PROFILE_FILE = ROOT / "assets" / "character-profiles.json"

# Each character keeps the source proportions and costume colours. These
# values adjust the material response: warm/cool skin balance, hair finish,
# garment depth, rim hue, vibrance, contrast and highlight softness.
LOOKS = {
    "dracaena": {
        "name": "晴空鎏金", "skin": (0.990, 0.955, 0.932),
        "hair": (1.105, 1.115, 1.105), "cloth": (1.035, 1.040, 1.048),
        "rim": (1.000, 0.755, 0.455), "vivid": 1.085, "contrast": 1.065,
        "glow": 1.035, "finish": 1.015, "softness": 0.790,
    },
    "remielle": {
        "name": "月白蔷薇", "skin": (0.985, 0.950, 0.943),
        "hair": (1.095, 1.095, 1.120), "cloth": (1.040, 1.040, 1.050),
        "rim": (0.980, 0.665, 0.770), "vivid": 1.075, "contrast": 1.070,
        "glow": 1.035, "finish": 1.040, "softness": 0.780,
        "presets": {
            "preset-02": {"cloth": (1.058, 1.045, 1.042)},
            "preset-03": {
                "cloth": (1.052, 1.060, 1.070),
                "hair": (1.108, 1.112, 1.128),
            },
            "preset-05": {
                "cloth": (1.032, 1.038, 1.066),
                "hair": (1.080, 1.084, 1.100),
                "rim": (0.570, 0.720, 1.000),
            },
        },
    },
    "jufufu": {
        "name": "暖杏琥珀", "skin": (0.992, 0.948, 0.915),
        "hair": (1.125, 1.095, 1.045), "cloth": (1.050, 1.025, 1.005),
        "rim": (1.000, 0.580, 0.240), "vivid": 1.120, "contrast": 1.075,
        "glow": 1.045, "finish": 1.020, "softness": 0.785,
    },
    "vivian": {
        "name": "暮紫珠光", "skin": (0.982, 0.950, 0.970),
        "hair": (1.090, 1.080, 1.125), "cloth": (1.035, 1.025, 1.060),
        "rim": (0.670, 0.570, 1.000), "vivid": 1.075, "contrast": 1.100,
        "glow": 1.030, "finish": 1.080, "softness": 0.775,
    },
    "yixuan": {
        "name": "墨玉青岚", "skin": (0.988, 0.952, 0.925),
        "hair": (1.085, 1.105, 1.105), "cloth": (1.035, 1.045, 1.045),
        "rim": (0.460, 0.860, 0.800), "vivid": 1.045, "contrast": 1.085,
        "glow": 1.025, "finish": 0.980, "softness": 0.780,
    },
    "nangongyu": {
        "name": "霓虹舞台", "skin": (0.988, 0.950, 0.948),
        "hair": (1.105, 1.085, 1.120), "cloth": (1.045, 1.035, 1.055),
        "rim": (0.550, 0.720, 1.000), "vivid": 1.140, "contrast": 1.080,
        "glow": 1.040, "finish": 1.040, "softness": 0.775,
    },
    "trigger": {
        "name": "冷钢暖肤", "skin": (0.982, 0.947, 0.932),
        "hair": (1.090, 1.095, 1.100), "cloth": (1.030, 1.040, 1.055),
        "rim": (0.470, 0.680, 0.940), "vivid": 1.055, "contrast": 1.100,
        "glow": 1.020, "finish": 1.120, "softness": 0.770,
    },
    "lindwyn": {
        "name": "晨曦蜜金", "skin": (0.995, 0.954, 0.922),
        "hair": (1.125, 1.100, 1.045), "cloth": (1.045, 1.035, 1.020),
        "rim": (1.000, 0.670, 0.340), "vivid": 1.080, "contrast": 1.075,
        "glow": 1.035, "finish": 1.020, "softness": 0.785,
    },
    "elda": {
        "name": "圣金柔光", "skin": (0.995, 0.956, 0.928),
        "hair": (1.120, 1.110, 1.080), "cloth": (1.055, 1.052, 1.040),
        "rim": (1.000, 0.760, 0.400), "vivid": 1.060, "contrast": 1.070,
        "glow": 1.050, "finish": 1.010, "softness": 0.800,
    },
    "burnice": {
        "name": "焰橙活力", "skin": (1.005, 0.945, 0.900),
        "hair": (1.120, 1.095, 1.050), "cloth": (1.055, 1.025, 1.010),
        "rim": (1.000, 0.420, 0.150), "vivid": 1.150, "contrast": 1.080,
        "glow": 1.045, "finish": 1.030, "softness": 0.780,
    },
    "yuzuha": {
        "name": "柚夏晴彩", "skin": (0.996, 0.950, 0.918),
        "hair": (1.110, 1.090, 1.065), "cloth": (1.045, 1.045, 1.030),
        "rim": (0.380, 0.900, 0.920), "vivid": 1.110, "contrast": 1.065,
        "glow": 1.040, "finish": 1.030, "softness": 0.790,
    },
    "alice": {
        "name": "瓷白蔷薇", "skin": (0.988, 0.956, 0.955),
        "hair": (1.100, 1.100, 1.125), "cloth": (1.045, 1.045, 1.060),
        "rim": (0.720, 0.800, 1.000), "vivid": 1.075, "contrast": 1.085,
        "glow": 1.035, "finish": 1.060, "softness": 0.785,
    },
    "airi": {
        "name": "星光樱粉", "skin": (0.995, 0.951, 0.945),
        "hair": (1.110, 1.075, 1.110), "cloth": (1.060, 1.045, 1.060),
        "rim": (1.000, 0.620, 0.860), "vivid": 1.160, "contrast": 1.070,
        "glow": 1.060, "finish": 1.060, "softness": 0.790,
    },
    "ellen": {
        "name": "深海冷晶", "skin": (0.983, 0.947, 0.940),
        "hair": (1.095, 1.100, 1.115), "cloth": (1.035, 1.040, 1.060),
        "rim": (0.400, 0.780, 0.960), "vivid": 1.060, "contrast": 1.105,
        "glow": 1.025, "finish": 1.100, "softness": 0.775,
    },
    "norma": {
        "name": "薄荷实验室", "skin": (0.992, 0.958, 0.932),
        "hair": (1.105, 1.105, 1.080), "cloth": (1.045, 1.050, 1.045),
        "rim": (0.430, 0.940, 0.780), "vivid": 1.075, "contrast": 1.075,
        "glow": 1.045, "finish": 1.040, "softness": 0.790,
    },
    "claret": {
        "name": "绯红鎏金", "skin": (0.996, 0.951, 0.928),
        "hair": (1.120, 1.085, 1.055), "cloth": (1.050, 1.025, 1.025),
        "rim": (1.000, 0.500, 0.280), "vivid": 1.120, "contrast": 1.090,
        "glow": 1.040, "finish": 1.050, "softness": 0.785,
    },
}

MATERIAL_BLOCK = re.compile(r"(?ms)^    OfficialRampMaterial \{\n.*?^    \}")
GRADE_LINE = re.compile(r"(?m)^        grade: ([^\n]+)$")
TEXTURE_LINE = re.compile(
    r"(?m)^        (colorTexture|rampTexture|cullMode|detailTexture|detailStrength|detailGrade|"
    r"sphereTexture|sphereMode|sphereStrength): ([^\n]+)$"
)
IDENTITY_LINE = re.compile(r"(?m)^        id: (\w+)$")


def character_for_preset(preset_id):
    profiles = json.loads(PROFILE_FILE.read_text(encoding="utf-8"))
    for character, profile in profiles.items():
        if preset_id in profile.get("presets", []):
            return character
    raise KeyError(f"No character profile owns {preset_id}")


def look_for(character, preset_id=""):
    if character not in LOOKS:
        raise KeyError(f"No material look is defined for {character}")
    selected = dict(LOOKS[character])
    override = selected.get("presets", {}).get(preset_id, {})
    selected.update(override)
    return selected


def _vector(values):
    return "Qt.vector3d(" + ", ".join(f"{value:.3f}" for value in values) + ")"


def _mix(first, second, amount):
    return tuple(a * (1 - amount) + b * amount for a, b in zip(first, second))


def _scalar(value):
    return f"{value:.3f}"


def _properties(kind, existing_floor, existing_specular, existing_rim,
                existing_roughness, look):
    glow = look["glow"]
    finish = look["finish"]
    vivid = look["vivid"]
    contrast = look["contrast"]
    rim = look["rim"]
    if kind == "skin":
        return {
            "grade": look["skin"],
            "shadowFloor": look["softness"],
            "specularAmount": 0.018 * finish,
            "rimAmount": 0.012 * glow * 1.85,
            "colorContrast": 1 + (contrast - 1) * 0.30,
            "colorSaturation": 1 + (vivid - 1) * 0.40,
            "brightnessLift": 0.0055 * glow,
            "emissiveFloor": 0.064 * glow,
            "rimPower": 2.35,
            "rimColor": rim,
            "specularPower": 22.0,
            "specularColor": _mix((1, 1, 1), rim, 0.12),
            "roughnessValue": 0.560,
        }
    if kind == "hair":
        return {
            "grade": look["hair"],
            "shadowFloor": max(0.74, existing_floor + 0.014 * glow),
            "specularAmount": 0.085 * finish * 1.12,
            "rimAmount": 0.062 * glow * 1.05,
            "colorContrast": contrast + 0.012,
            "colorSaturation": vivid + 0.035,
            "brightnessLift": 0.0015 * glow,
            "emissiveFloor": 0.058 * glow,
            "rimPower": 2.55,
            "rimColor": rim,
            "specularPower": 38.0,
            "specularColor": _mix((1, 1, 1), rim, 0.18),
            "roughnessValue": 0.420,
        }
    metallic = existing_specular >= 0.11
    return {
        "grade": look["cloth"],
        "shadowFloor": min(0.88, existing_floor + 0.022 * glow),
        "specularAmount": min(0.180, existing_specular * finish),
        "rimAmount": existing_rim * (0.86 + 0.28 * glow),
        "colorContrast": contrast,
        "colorSaturation": vivid + 0.015,
        "brightnessLift": 0.0025 * glow,
        "emissiveFloor": 0.055 * glow,
        "rimPower": 3.15 if metallic else 2.75,
        "rimColor": rim,
        "specularPower": 46.0 if metallic else 30.0,
        "specularColor": _mix((1, 1, 1), rim, 0.20 if metallic else 0.07),
        "roughnessValue": 0.460 if metallic else (0.610 - 0.010 * finish),
    }


def _number(line, name, default):
    match = re.search(rf"{name}: ([0-9.]+)", line)
    return float(match.group(1)) if match else default


def _grade_values(text):
    values = re.search(r"Qt\.vector3d\(([^)]+)\)", text)
    return tuple(float(part.strip()) for part in values.group(1).split(",")) if values else ()


def _rewrite_material(match, character, preset_id):
    block = match.group(0)
    identity = IDENTITY_LINE.search(block)
    grade = GRADE_LINE.search(block)
    if not identity or not grade:
        raise ValueError(f"Unexpected material block in {preset_id}")
    texture_lines = {key: value for key, value in TEXTURE_LINE.findall(block)}
    look = look_for(character, preset_id)
    marker = re.search(r'objectName: "look-(skin|hair|cloth)"', block)
    if marker:
        kind = marker.group(1)
    elif texture_lines["rampTexture"] == "skinRamp":
        kind = "skin"
    elif texture_lines["rampTexture"] == "hairRamp":
        kind = "hair"
    elif look["skin"] == _grade_values(grade.group(1)):
        kind = "skin"
    elif look["hair"] == _grade_values(grade.group(1)):
        kind = "hair"
    else:
        kind = "cloth"
    props = _properties(
        kind,
        _number(block, "shadowFloor", 0.62),
        _number(block, "specularAmount", 0.055),
        _number(block, "rimAmount", 0.025),
        _number(block, "roughnessValue", 0.65),
        look,
    )
    lines = [
        "    OfficialRampMaterial {",
        f"        id: {identity.group(1)}",
        f'        objectName: "look-{kind}"',
        f"        cullMode: {texture_lines.get('cullMode', 'CustomMaterial.NoCulling')}",
        f"        colorTexture: {texture_lines['colorTexture']}",
        f"        rampTexture: {texture_lines['rampTexture']}",
    ]
    for key in ("detailTexture", "detailStrength", "detailGrade",
                "sphereTexture", "sphereMode", "sphereStrength"):
        if key in texture_lines:
            lines.append(f"        {key}: {texture_lines[key]}")
    for key, value in props.items():
        rendered = _vector(value) if key in {"grade", "rimColor", "specularColor"} else _scalar(value)
        lines.append(f"        {key}: {rendered}")
    lines.append("    }")
    return "\n".join(lines)


def refine_rig(rig_file, character, preset_id):
    source = rig_file.read_text(encoding="utf-8")
    updated, count = MATERIAL_BLOCK.subn(
        lambda match: _rewrite_material(match, character, preset_id), source)
    if count == 0:
        raise ValueError(f"No shaded materials found in {rig_file}")
    rig_file.write_text(updated, encoding="utf-8")
    return count


def copy_material_runtime(output):
    for name in ("OfficialRampMaterial.qml", "official-ramp.frag"):
        shutil.copyfile(TEMPLATE_ROOT / name, output / name)


def apply_preset_look(output, preset_id, character=None):
    copy_material_runtime(output)
    return refine_rig(output / "OfficialRig.qml",
                      character or character_for_preset(preset_id), preset_id)


def main():
    catalog = json.loads((PRESET_ROOT / "presets.json").read_text(encoding="utf-8"))
    material_count = 0
    for entry in catalog:
        preset_id = entry["id"]
        material_count += apply_preset_look(PRESET_ROOT / preset_id, preset_id)
    copy_material_runtime(AVATAR_ROOT)
    material_count += refine_rig(AVATAR_ROOT / "OfficialRig.qml", "dracaena", "default")
    print(f"Refined {len(catalog)} preset models and the default avatar "
          f"({material_count} materials).")


if __name__ == "__main__":
    main()
