"""Read the original PMX for a local desktop conversion."""
from dataclasses import dataclass
from math import isfinite
from pathlib import Path
import struct


@dataclass
class Vertex:
    position: tuple
    normal: tuple
    uv: tuple
    joints: tuple
    weights: tuple


class PmxInputError(ValueError):
    """Invalid or excessively large input to the local model converter."""


class Pmx:
    def __init__(self, filename):
        self.path = Path(filename)
        max_size = 64 * 1024 * 1024
        with self.path.open("rb") as stream:
            self.data = stream.read(max_size + 1)
        if len(self.data) > max_size:
            raise PmxInputError("PMX exceeds 64 MiB")
        self.offset = 0
        if self.read("4s")[0] != b"PMX ":
            raise PmxInputError("Expected a PMX file")
        self.version = self.read("f")[0]
        if min(abs(self.version - version) for version in (2.0, 2.1)) > 0.0001 or self.read("B")[0] != 8:
            raise PmxInputError("Unsupported PMX version or header size")
        (encoding, self.extra_uv, *widths) = self.read("8B")
        if encoding not in (0, 1) or self.extra_uv > 4 or any(width not in (1, 2, 4) for width in widths):
            raise PmxInputError("Invalid PMX encoding or index width")
        self.encoding = ("utf-16le", "utf-8")[encoding]
        self.indices = dict(zip(("vertex", "texture", "material", "bone", "morph", "rigid"), widths))
        self.name, self.name_en, self.comment, self.comment_en = [self.text() for _ in range(4)]
        self.vertices = [self.vertex() for _ in range(self.count(500_000, 38))]
        self.faces = [self.index("vertex") for _ in range(self.count(3_000_000, self.indices["vertex"]))]
        self.textures = [self.text() for _ in range(self.count(1024, 4))]
        self.materials = [self.material() for _ in range(self.count(4096, 64))]
        self.bones = [self.bone() for _ in range(self.count(8192, 23))]
        self.morphs = [self.morph() for _ in range(self.count(8192, 14))]
        self.validate_references()

    def read(self, fmt):
        fmt = "<" + fmt
        size = struct.calcsize(fmt)
        if self.offset + size > len(self.data):
            raise PmxInputError("Truncated PMX data")
        values = struct.unpack_from(fmt, self.data, self.offset)
        self.offset += size
        if "f" in fmt and any(isinstance(value, float) and not isfinite(value) for value in values):
            raise PmxInputError("PMX contains non-finite numeric data")
        return values

    def count(self, limit=8_000_000, minimum_bytes=1):
        count = self.read("i")[0]
        if count < 0 or count > limit or count * minimum_bytes > len(self.data) - self.offset:
            raise PmxInputError(f"Invalid PMX count {count}")
        return count

    def text(self):
        count = self.count(1024 * 1024)
        try:
            value = self.data[self.offset:self.offset + count].decode(self.encoding)
        except UnicodeError as error:
            raise PmxInputError("Invalid PMX text encoding") from error
        self.offset += count
        return value

    def index(self, category):
        width = self.indices[category]
        fmt = {1:"b",2:"h",4:"i"}[width]
        return self.read(fmt.upper() if category == "vertex" else fmt)[0]

    def vertex(self):
        position = self.read("3f")
        normal = self.read("3f")
        uv = self.read("2f")
        if self.extra_uv:
            self.read(f"{self.extra_uv * 4}f")
        kind = self.read("B")[0]
        if kind > 4:
            raise PmxInputError("Unsupported PMX vertex weighting")
        size = {0:1, 1:2, 2:4, 3:2, 4:4}[kind]
        joints = tuple(max(0, self.index("bone")) for _ in range(size))
        if size == 1:
            weights = (1,)
        elif size == 2:
            first = self.read("f")[0]
            weights = (first, 1 - first)
        else:
            weights = self.read("4f")
        if kind == 3:
            self.read("9f")
        self.read("f")  # Edge multiplier.
        return Vertex(position, normal, uv, joints + (0,) * (4 - size),
                      weights + (0,) * (4 - size))

    def material(self):
        name, en = self.text(), self.text()
        diffuse = self.read("4f")
        specular = self.read("3f")
        shininess = self.read("f")[0]
        ambient = self.read("3f")
        flags = self.read("B")[0]
        edge = self.read("4f")
        edge_width = self.read("f")[0]
        texture = self.index("texture")
        sphere = self.index("texture")
        sphere_mode, builtin_toon = self.read("2B")
        toon = self.read("B")[0] if builtin_toon else self.index("texture")
        return dict(name=name, en=en, diffuse=diffuse, specular=specular, shininess=shininess,
                    ambient=ambient, flags=flags, edge=edge, edge_width=edge_width, texture=texture,
                    sphere=sphere, sphere_mode=sphere_mode, builtin_toon=builtin_toon,
                    toon=toon, memo=self.text(), face_count=self.count(len(self.faces), 0))

    def bone(self):
        name, en = self.text(), self.text()
        position = self.read("3f")
        parent = self.index("bone")
        level, flags = self.read("iH")
        tail = self.index("bone") if flags & 1 else self.read("3f")
        if flags & 0x0300:
            self.index("bone")
            self.read("f")
        if flags & 0x0400:
            self.read("3f")
        if flags & 0x0800:
            self.read("6f")
        if flags & 0x2000:
            self.read("i")
        if flags & 0x0020:
            self.index("bone")
            self.read("if")
            for _ in range(self.count(8192, self.indices["bone"] + 1)):
                self.index("bone")
                if self.read("B")[0]:
                    self.read("6f")
        return dict(name=name, en=en, position=position, parent=parent, level=level, tail=tail)

    def morph(self):
        name, en = self.text(), self.text()
        panel, kind = self.read("2B")
        offsets = []
        for _ in range(self.count(1_000_000, 5)):
            if kind in (0, 9):
                offsets.append((self.index("morph"), self.read("f")[0]))
            elif kind == 1:
                offsets.append((self.index("vertex"), self.read("3f")))
            elif kind == 2:
                offsets.append((self.index("bone"), self.read("3f"), self.read("4f")))
            elif 3 <= kind <= 7:
                offsets.append((self.index("vertex"), self.read("4f")))
            elif kind == 8:
                offsets.append((self.index("material"), self.read("B")[0], self.read("28f")))
            elif kind == 10:
                offsets.append((self.index("rigid"), self.read("B")[0], self.read("6f")))
            else:
                raise PmxInputError(f"Unrecognized PMX morph {kind}")
        return dict(name=name, en=en, kind=kind, panel=panel, offsets=offsets)

    def validate_references(self):
        if len(self.faces) % 3 or any(vertex >= len(self.vertices) for vertex in self.faces):
            raise PmxInputError("PMX triangles contain invalid vertex references")
        counts = [material["face_count"] for material in self.materials]
        if any(count % 3 for count in counts) or sum(counts) != len(self.faces):
            raise PmxInputError("PMX materials do not cover the triangle data")
        if any(material["texture"] >= len(self.textures) for material in self.materials):
            raise PmxInputError("PMX material references a missing texture")
        parents = [bone["parent"] for bone in self.bones]
        if any(parent < -1 or parent >= len(parents) for parent in parents):
            raise PmxInputError("PMX skeleton references a missing parent")
        checked = set()
        for bone in range(len(parents)):
            seen = set()
            while bone >= 0 and bone not in checked:
                if bone in seen:
                    raise PmxInputError("PMX skeleton contains a cycle")
                seen.add(bone)
                bone = parents[bone]
            checked.update(seen)
        if any(weight > 0 and joint >= len(parents) for vertex in self.vertices
               for joint, weight in zip(vertex.joints, vertex.weights)):
            raise PmxInputError("PMX weights reference a missing bone")
