from pathlib import Path
import struct
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from pmx_local import Pmx, PmxInputError


class PmxInputTest(unittest.TestCase):
    def read_model(self, data):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "model.pmx"
            path.write_bytes(data)
            return Pmx(path)

    @staticmethod
    def header(version=2.0, width=1):
        return struct.pack("<4sf9B", b"PMX ", version, 8, 1, 0, *([width] * 6))

    def test_reads_valid_minimal_pmx_header(self):
        model = self.read_model(self.header() + bytes(40))
        self.assertEqual(model.version, 2.0)
        self.assertEqual(model.faces, [])

    def test_rejects_invalid_index_width_and_nonfinite_version(self):
        for header in (self.header(width=3), self.header(version=float("nan"))):
            with self.subTest(header=header), self.assertRaises(PmxInputError):
                self.read_model(header + bytes(40))

    def test_rejects_counts_that_cannot_fit_the_payload(self):
        with self.assertRaisesRegex(PmxInputError, "Invalid PMX count"):
            self.read_model(self.header() + bytes(16) + struct.pack("<i", 499_999))

    def test_rejects_faces_with_nonexistent_vertices(self):
        data = self.header() + bytes(20) + struct.pack("<i", 3) + bytes(19)
        with self.assertRaisesRegex(PmxInputError, "vertex references"):
            self.read_model(data)

    def test_rejects_cyclic_parent_links(self):
        bone = struct.pack("<ii3fb iH 3f", 0, 0, 0.0, 0.0, 0.0, 0, 0, 0, 0.0, 0.0, 0.0)
        data = self.header() + bytes(32) + struct.pack("<i", 1) + bone + bytes(4)
        with self.assertRaisesRegex(PmxInputError, "skeleton contains a cycle"):
            self.read_model(data)


if __name__ == "__main__":
    unittest.main()
