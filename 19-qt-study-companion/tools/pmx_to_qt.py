"""Convert the user's local PMX to a Qt Quick 3D-compatible glTF."""
import argparse
from collections import defaultdict
import io
import json
from math import dist
from pathlib import Path
import re
import struct
import unicodedata

from PIL import Image
from pmx_local import Pmx, PmxInputError

MATERIAL_NAMES = (
    "face_skin", "neck", "upper_skin", "inner_skin", "inner_skin_overlay",
    "lower_skin", "hair_base", "hair_overlay", "brows", "lashes", "eyelids",
    "iris", "eye_glint", "eye_glint_soft", "eye_white", "mouth_inside", "tongue",
    "teeth", "mouth_line", "hair_accessories", "nails", "outfit", "eye_shadow"
)
BONE_NAMES = {
    0: "motion_root", 2: "center", 10: "waist", 12: "spine", 13: "chest",
    14: "upper_chest", 15: "neck", 16: "head", 18: "eye_l", 20: "eye_r",
    23: "shoulder_l", 26: "upper_arm_l", 31: "forearm_l", 36: "elbow_helper_l",
    37: "wrist_l", 41: "shoulder_helper_l", 56: "shoulder_r", 59: "upper_arm_r",
    64: "forearm_r", 69: "elbow_helper_r", 70: "wrist_r", 74: "shoulder_helper_r",
    93: "index_base_l", 94: "index_middle_l", 95: "index_tip_l",
    96: "middle_base_l", 97: "middle_middle_l", 98: "middle_tip_l",
    99: "ring_base_l", 100: "ring_middle_l", 101: "ring_tip_l",
    102: "pinky_base_l", 103: "pinky_middle_l", 104: "pinky_tip_l",
}
MORPHS = [(0, "blink"), (1, "happy_eyes"), (9, "focus_eyes"), (27, "talk_open"),
          (33, "laugh"), (50, "smile"), (29, "talk_wide"), (30, "talk_round")]
HAIR_BONE = re.compile(r"(?:ctr|skn)_([lrb])_hair[a-z]{0,2}_(?:[a-z]_)?\d+(?:[_.·]\d+)*$")
BACK_HAIR_BONE = re.compile(r"[髪髮发]_\d+_\d+$")


class IncompatibleModel(ValueError):
    pass


def texture_path(model_dir, name):
    root = model_dir.resolve()
    relative = name.replace("\\", "/")
    if relative.startswith("/") or ":" in relative or any(ord(character) < 32 for character in relative):
        raise PmxInputError("Texture path must be relative to the PMX package")
    path = (root / relative).resolve()
    if not path.is_relative_to(root):
        raise PmxInputError("Texture path points outside the PMX package")
    return path


def open_texture(path):
    if not path.is_file():
        raise FileNotFoundError(path)
    if path.stat().st_size > 64 * 1024 * 1024:
        raise PmxInputError("Texture file exceeds 64 MiB")
    try:
        image = Image.open(path, formats=("PNG", "JPEG", "BMP", "TGA", "DDS", "GIF", "WEBP", "TIFF"))
    except (OSError, Image.DecompressionBombError) as error:
        raise PmxInputError("Texture is corrupt or uses an unsupported format") from error
    if image.width < 1 or image.height < 1 or image.width * image.height > 32 * 1024 * 1024:
        image.close()
        raise PmxInputError("Texture resolution exceeds the import limit")
    return image


def point(vec):
    return (vec[0] / 7, vec[1] / 7, -vec[2] / 7)


class Gltf:
    def __init__(self):
        self.blob = bytearray()
        self.doc = dict(asset=dict(version="2.0", generator="StudyCompanion local PMX preparation"),
                        bufferViews=[], accessors=[])

    def buffer(self, data, target=None):
        self.blob.extend(b"\0" * (-len(self.blob) % 4))
        view = dict(buffer=0, byteOffset=len(self.blob), byteLength=len(data))
        if target:
            view["target"] = target
        self.blob.extend(data)
        self.doc["bufferViews"].append(view)
        return len(self.doc["bufferViews"]) - 1

    def accessor(self, values, fmt, component, kind, target=None, bounds=False):
        data = b"".join(struct.pack("<" + fmt, *row) for row in values)
        acc = dict(bufferView=self.buffer(data, target), componentType=component, type=kind, count=len(values))
        if bounds:
            columns = list(zip(*values))
            acc.update(min=[min(c) for c in columns], max=[max(c) for c in columns])
        self.doc["accessors"].append(acc)
        return len(self.doc["accessors"]) - 1

    def export(self, file):
        self.blob.extend(b"\0" * (-len(self.blob) % 4))
        self.doc["buffers"] = [dict(byteLength=len(self.blob))]
        encoded = json.dumps(self.doc, separators=(",", ":"), allow_nan=False).encode("utf-8")
        encoded += b" " * (-len(encoded) % 4)
        with file.open("wb") as stream:
            stream.write(struct.pack("<4sII", b"glTF", 2, 28 + len(encoded) + len(self.blob)))
            stream.write(struct.pack("<I4s", len(encoded), b"JSON"))
            stream.write(encoded)
            stream.write(struct.pack("<I4s", len(self.blob), b"BIN\0"))
            stream.write(self.blob)


def material_name(index, name):
    label = normalized(name)
    if (label.endswith("+") or label.startswith("皮肤__") or "weapon" in label
            or label.startswith("武器") or label == "mat_remielle_sticker"):
        return None
    if label in {"眉", "睫", "二重", "口线", "眼睫毛", "眉毛", "目线"}:
        return f"cutout_{index}"
    if (label.startswith(("目光", "目影")) or "alpha" in label
            or label in {"面纱", "头发高光", "发光", "hair_highlight"}):
        return f"blend_{index}"
    return f"part_{index}"


def active_sphere(model, material):
    """Return the PMX sphere-map path and blend mode when it is enabled."""
    index = material["sphere"]
    mode = material["sphere_mode"]
    if mode not in (1, 2) or index < 0 or index >= len(model.textures):
        return "", 0
    relative = model.textures[index].replace("\\", "/")
    try:
        path = texture_path(model.path.parent, relative)
    except PmxInputError:
        return "", 0
    return (relative, mode) if path.is_file() else ("", 0)


def face_fingerprints(model, start, count):
    """Hash triangles by rounded position and UV so duplicate overlays can be matched."""
    fingerprints = set()
    for offset in range(start, start + count, 3):
        triangle = []
        for corner in range(3):
            vertex = model.vertices[model.faces[offset + corner]]
            triangle.append((
                round(vertex.position[0], 2), round(vertex.position[1], 2), round(vertex.position[2], 2),
                round(vertex.uv[0], 4), round(vertex.uv[1], 4),
            ))
        triangle.sort()
        fingerprints.add(hash(tuple(triangle)))
    return fingerprints


def material_layers(model, material_map, material_names):
    """Find MMD sphere maps and highlight overlays that share a material's mesh.

    MMD models often draw a second material whose faces and UVs duplicate a
    base material. Its texture holds transparent highlight strokes and its
    sphere map adds the view-dependent gloss. The Qt renderer draws the base
    mesh once, so the overlay's texture and sphere map are folded into the
    matching base material instead of exporting coincident geometry.

    Overlays named ``+`` and the ``皮肤__`` layers used by Norma can also carry
    skin artwork without any sphere map. Those texture-only overlays follow
    the same fingerprint match so their corrected skin tone is not dropped.
    """
    layers = {material_names[index]: {} for index in material_map}
    ranges = []
    cursor = 0
    for material in model.materials:
        count = min(material["face_count"], len(model.faces) - cursor)
        ranges.append((cursor, max(0, count)))
        cursor += count

    for index in material_map:
        sphere, mode = active_sphere(model, model.materials[index])
        if sphere:
            layers[material_names[index]].update(sphere=sphere, sphere_mode=mode)

    base_faces = None
    for index, material in enumerate(model.materials):
        if index in material_map or material["face_count"] <= 0:
            continue
        label = normalized(material["name"])
        if not (label.endswith("+") or label.startswith("皮肤__")):
            continue
        sphere, mode = active_sphere(model, material)
        detail = ""
        texture_index = material["texture"]
        if 0 <= texture_index < len(model.textures):
            relative = model.textures[texture_index].replace("\\", "/")
            try:
                if texture_path(model.path.parent, relative).is_file():
                    detail = relative
            except PmxInputError:
                detail = ""
        if not sphere and not detail:
            continue
        start, count = ranges[index]
        overlay_faces = face_fingerprints(model, start, count)
        if base_faces is None:
            base_faces = {}
            for base_index in material_map:
                base_start, base_count = ranges[base_index]
                if base_count > 0:
                    base_faces[base_index] = face_fingerprints(model, base_start, base_count)
        targets = []
        for base_index, fingerprints in base_faces.items():
            overlap = len(overlay_faces & fingerprints)
            if overlap >= 8 and overlap * 2 >= min(len(overlay_faces), len(fingerprints)):
                targets.append((overlap, base_index))
        if not targets:
            continue
        for overlap, base_index in targets:
            layer = layers[material_names[base_index]]
            score = overlap / max(1, len(base_faces[base_index]))
            if detail and score >= layer.get("_detail_score", 0.0):
                layer.update(detail=detail, detail_name=label, _detail_score=score)
            if sphere and score >= layer.get("_sphere_score", 0.0):
                layer.update(sphere=sphere, sphere_mode=mode, _sphere_score=score)
    for layer in layers.values():
        layer.pop("_detail_score", None)
        layer.pop("_sphere_score", None)
    return layers


def materials(model, gltf, material_names):
    images, textures, names, output = [], [], {}, []
    imported_pixels = 0
    for i, item in enumerate(model.materials):
        key = material_names[i]
        if key is None or key in {"inner_skin_overlay", "hair_overlay"} or item["face_count"] == 0:
            # The source uses coincident MMD overlays. Their gradients are handled by the renderer.
            continue
        properties = dict(metallicFactor=0, roughnessFactor=.73, baseColorFactor=item["diffuse"])
        texture = item["texture"]
        if texture >= 0:
            if texture not in names:
                path = texture_path(model.path.parent, model.textures[texture])
                with open_texture(path) as image:
                    imported_pixels += image.width * image.height
                    if imported_pixels > 128 * 1024 * 1024:
                        raise PmxInputError("Combined texture resolution exceeds the import limit")
                    buffer = io.BytesIO()
                    image.convert("RGBA").save(buffer, format="PNG", optimize=True)
                names[texture] = len(textures)
                images.append(dict(name=path.stem, bufferView=gltf.buffer(buffer.getvalue()), mimeType="image/png"))
                textures.append(dict(source=len(images) - 1))
            properties["baseColorTexture"] = dict(index=names[texture])
        mode = "OPAQUE"
        if key in {"eye_glint_soft", "eye_shadow"} or key.startswith("blend_") or item["diffuse"][3] < .99:
            mode = "BLEND"
        elif key in {"brows", "lashes", "eyelids", "eye_glint", "mouth_line"} or key.startswith("cutout_"):
            mode = "MASK"
        output.append((i, dict(name=key, pbrMetallicRoughness=properties,
                               alphaMode=mode, doubleSided=bool(item["flags"] & 1))))
    gltf.doc.update(images=images, textures=textures, materials=[definition for _, definition in output])
    return {source: target for target, (source, _) in enumerate(output)}


def make_nodes(gltf, model, node_names):
    positions = [point(b["position"]) for b in model.bones]
    names = [node_names.get(i, f"joint_{i:03}") for i in range(len(positions))]
    nodes = []
    for i, position in enumerate(positions):
        parent = model.bones[i]["parent"]
        anchor = positions[parent] if parent >= 0 else (0, 0, 0)
        local = tuple(a-b for a,b in zip(position, anchor))
        nodes.append(dict(name=names[i], translation=local))
    roots = []
    for i, bone in enumerate(model.bones):
        parent = bone["parent"]
        if parent < 0:
            roots.append(i)
        else:
            nodes[parent].setdefault("children", []).append(i)
    first_mesh = len(nodes)
    for i, mesh in enumerate(gltf.doc["meshes"]):
        nodes.append(dict(name=mesh["name"], mesh=i, skin=0))
    matrices = [(1,0,0,0, 0,1,0,0, 0,0,1,0, -x,-y,-z,1) for x,y,z in positions]
    gltf.doc.update(nodes=nodes, scenes=[dict(nodes=roots + list(range(first_mesh, len(nodes))))], scene=0,
                    skins=[dict(joints=list(range(len(positions))), skeleton=roots[0],
                                inverseBindMatrices=gltf.accessor(matrices,"16f",5126,"MAT4"))])


def geometry(gltf, model, material_map, morph_indices, morph_names, material_names):
    offsets = [dict(model.morphs[i]["offsets"]) for i in morph_indices]
    meshes = []
    cursor = 0
    for i, material in enumerate(model.materials):
        stop = cursor + material["face_count"]
        face_indices = model.faces[cursor:stop]
        cursor = stop
        if i not in material_map:
            continue

        ids = sorted(set(face_indices))
        packed = {source:target for target, source in enumerate(ids)}
        vertices = [model.vertices[index] for index in ids]
        triangle_indices = [(packed[face_indices[j+k]],)
                            for j in range(0,len(face_indices),3) for k in (0,2,1)]
        positions = [point(v.position) for v in vertices]
        attributes = {
            "POSITION": gltf.accessor(positions,"3f",5126,"VEC3",34962,bounds=True),
            "NORMAL": gltf.accessor([(v.normal[0],v.normal[1],-v.normal[2]) for v in vertices],"3f",5126,"VEC3",34962),
            "TEXCOORD_0": gltf.accessor([v.uv for v in vertices],"2f",5126,"VEC2",34962),
            "JOINTS_0": gltf.accessor([v.joints for v in vertices],"4H",5123,"VEC4",34962),
            "WEIGHTS_0": gltf.accessor([v.weights for v in vertices],"4f",5126,"VEC4",34962),
        }
        primitive = dict(attributes=attributes, material=material_map[i],
                         indices=gltf.accessor(triangle_indices,"H",5123,"SCALAR",34963))
        mesh = dict(name=material_names[i], primitives=[primitive])
        if any(any(vertex in packed for vertex in offsets_by_vertex) for offsets_by_vertex in offsets):
            primitive["targets"] = [
                {"POSITION": gltf.accessor([point(m.get(j, (0, 0, 0))) for j in ids],
                                           "3f", 5126, "VEC3", 34962, bounds=True)} for m in offsets
            ]
            mesh.update(weights=[0] * len(morph_indices), extras=dict(targetNames=morph_names))
        meshes.append(mesh)
    gltf.doc["meshes"] = meshes


def normalized(name):
    return unicodedata.normalize("NFKC", name).strip().lower()


def body_bones(model):
    names = {normalized(bone["name"]): i for i, bone in enumerate(model.bones)}
    candidates = {"waist": ("腰", "waist"), "lower_spine": ("上半身", "spine")}
    for side, mark in (("l", "左"), ("r", "右")):
        candidates[f"clavicle_{side}"] = (mark + "肩", f"clavicle_{side}")
        for part, local in (("thigh", "足"), ("knee", "ひざ"), ("ankle", "足首")):
            candidates[f"{part}_{side}"] = (mark + local + "d", mark + local, f"{part}_{side}")
            if mark + local + "d" in names:
                candidates[f"{part}_fk_{side}"] = (mark + local,)
        candidates[f"knee_helper_{side}"] = (mark + "ひざ補助", mark + "ひざ補助01")
        candidates[f"ankle_helper_{side}"] = (mark + "足首補助", mark + "足首補助01")
        thumb = ("親指", "拇指", "大拇指")
        first = 0 if any(f"{mark}{label}0" in names for label in thumb) else 1
        for number, part in enumerate(("base", "middle", "tip"), first):
            candidates[f"thumb_{part}_{side}"] = (
                *(f"{mark}{label}{number}" for label in thumb), f"thumb_{part}_{side}"
            )
    for finger, labels in (("index", ("人指", "食指")), ("middle", ("中指",)),
                           ("ring", ("薬指", "无名指", "無名指")), ("pinky", ("小指",))):
        for number, part in enumerate(("base", "middle", "tip"), 1):
            candidates[f"{finger}_{part}_r"] = tuple(f"右{label}{number}" for label in labels)
    rig = {}
    for alias, choices in candidates.items():
        index = next((names[name] for name in choices if name in names), None)
        if index is not None:
            rig[index] = alias
    return rig


def named_rig(model):
    bones = {normalized(bone["name"]): i for i, bone in enumerate(model.bones)}
    candidates = {"chest": ("上半身1", "上半身2", "上半身", "chest"),
                  "neck": ("首", "颈", "neck"), "head": ("頭", "头", "head")}
    for side, label in (("l", "左"), ("r", "右")):
        for alias, names in {"eye": ("目", "眼"), "upper_arm": ("腕", "上腕", "上臂"),
                             "forearm": ("ひじ", "肘", "前腕", "小臂"), "wrist": ("手首", "手腕"),
                             "shoulder_helper": ("肩補助", "腕補助"), "elbow_helper": ("ひじ補助", "肘補助")}.items():
            candidates[f"{alias}_{side}"] = (*(label + name for name in names), f"{alias}_{side}")
    for finger, labels in (("index", ("人指", "食指")), ("middle", ("中指",)),
                           ("ring", ("薬指", "无名指", "無名指")), ("pinky", ("小指",))):
        for number, part in enumerate(("base", "middle", "tip"), 1):
            candidates[f"{finger}_{part}_l"] = tuple(f"左{label}{number}" for label in labels)
    rig = {}
    for alias, names in candidates.items():
        index = next((bones[name] for name in names if name in bones), None)
        if index is not None:
            rig.setdefault(index, alias)
    if "head" not in rig.values() or not model.vertices:
        raise IncompatibleModel("The PMX needs a character mesh and head bone")
    shapes = {normalized(morph["name"]): i for i, morph in enumerate(model.morphs) if morph["kind"] == 1}
    expressions = {"blink": ("まばたき", "瞬き", "眨眼", "blink"), "happy_eyes": ("笑い", "happy"),
                   "focus_eyes": ("じと目", "focus"), "talk_open": ("あ", "a", "open"),
                   "laugh": ("ワ", "ワ2", "laugh"), "smile": ("口角上げ", "にこり", "smile"),
                   "talk_wide": ("い", "え", "i", "wide"), "talk_round": ("う", "お", "u", "round")}
    morphs = []
    for alias, names in expressions.items():
        index = next((shapes[name] for name in names if name in shapes), None)
        if index is not None:
            morphs.append((index, alias))
    return rig, morphs


def hair_chains(model, rig):
    head = next(index for index, alias in rig.items() if alias == "head")
    children = defaultdict(list)
    sides = {}
    for index, bone in enumerate(model.bones):
        name = normalized(bone["name"])
        match = HAIR_BONE.fullmatch(name)
        if match or BACK_HAIR_BONE.fullmatch(name):
            sides[index] = match[1] if match else "b"
            if index not in rig:
                children[bone["parent"]].append(index)
    if not children[head]:
        return []

    weighted = {joint for vertex in model.vertices for joint, weight in zip(vertex.joints, vertex.weights)
                if joint in sides and weight >= 0.04}
    head_z = model.bones[head]["position"][2]
    selected = {}
    for root in children[head]:
        position = model.bones[root]["position"]
        # Leave fringe near the eyes alone and require a genuine bone chain.
        behind = position[2] - head_z
        if behind < -0.85 or (behind < 0 and abs(position[0] - model.bones[head]["position"][0]) < 0.55):
            continue
        side = sides[root]
        longest = (0, [])
        pending = [(root, 0.0, [])]
        while pending:
            node, length, chain = pending.pop()
            if node in weighted:
                chain = [*chain, (node, length)]
            if len(chain) >= 2 and length > longest[0]:
                longest = (length, chain)
            for child in children[node]:
                if sides[child] == side:
                    segment = dist(model.bones[node]["position"], model.bones[child]["position"])
                    pending.append((child, length + segment, chain))
        length, chain = longest
        if length < 0.65 or chain[-1][1] - chain[0][1] < 0.22:
            continue
        start, end = chain[0][1], chain[-1][1]
        bend = min(chain[1:], key=lambda joint: abs(joint[1] - (start + (end - start) * 0.55)))
        score = length + max(0, behind) * 1.2
        if side not in selected or score > selected[side][0]:
            selected[side] = (score, [f"joint_{index:03}" for index in (chain[0][0], bend[0])])
    return [selected[side][1] for side in sorted(selected)]


def qml_hair_chains(chains):
    if not chains:
        return ""
    rows = ", ".join(f"[{', '.join(chain)}]" for chain in chains)
    return f"    readonly property var rigHairChains: [{rows}]\n"


def convert(pmx, glb):
    model = Pmx(pmx)
    original = (model.name == "德蕾琪娜" and len(model.materials) == len(MATERIAL_NAMES)
                and len(model.bones) > max(BONE_NAMES) and model.bones[16]["name"] == "頭"
                and len(model.morphs) > 50 and model.morphs[0]["name"] == "まばたき")
    rig, morphs = (BONE_NAMES.copy(), MORPHS) if original else named_rig(model)
    rig.update(body_bones(model))
    morph_indices, morph_names = map(list, zip(*morphs)) if morphs else ([], [])
    material_names = MATERIAL_NAMES if original else [material_name(i, item["name"]) for i, item in enumerate(model.materials)]
    gltf = Gltf()
    material_map = materials(model, gltf, material_names)
    layers = material_layers(model, material_map, material_names)
    geometry(gltf, model, material_map, morph_indices, morph_names, material_names)
    if not gltf.doc["meshes"]:
        raise IncompatibleModel("The PMX has no renderable character mesh")
    make_nodes(gltf, model, rig)
    gltf.export(glb)
    positions = [gltf.doc["accessors"][mesh["primitives"][0]["attributes"]["POSITION"]]
                 for mesh in gltf.doc["meshes"]]
    lower = min(item["min"][1] for item in positions)
    upper = max(item["max"][1] for item in positions)
    width = max(item["max"][0] for item in positions) - min(item["min"][0] for item in positions)
    if normalized(model.name) == "yuzuha_swimwear":
        width += 0.34  # The braids swing outside their rest bounds when the head turns.
    styles = {}
    for key, material in zip(material_names, model.materials):
        if key is None:
            continue
        toon_index = material["toon"]
        toon = model.textures[toon_index] if not material["builtin_toon"] and 0 <= toon_index < len(model.textures) else ""
        layers_for_material = layers.get(key, {})
        styles[key] = dict(name=material["name"], toon=toon,
                           detail=layers_for_material.get("detail", ""),
                           detail_name=layers_for_material.get("detail_name", ""),
                           sphere=layers_for_material.get("sphere", ""),
                           sphere_mode=layers_for_material.get("sphere_mode", 0))
    return original, set(rig.values()), set(morph_names), lower, upper, width, styles, hair_chains(model, rig)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("pmx", type=Path)
    cli.add_argument("glb", type=Path)
    args = cli.parse_args()
    convert(args.pmx, args.glb)


if __name__ == "__main__":
    main()
