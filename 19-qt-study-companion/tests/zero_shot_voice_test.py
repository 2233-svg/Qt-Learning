import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
import wave


PROJECT_ROOT = Path(__file__).resolve().parents[1]
SCRIPT = PROJECT_ROOT / "tools" / "prepare_zero_shot_voice.py"


def write_wav(path: Path, seconds: float, sample_rate: int = 16000) -> None:
    frames = int(seconds * sample_rate)
    with wave.open(str(path), "wb") as audio:
        audio.setnchannels(1)
        audio.setsampwidth(2)
        audio.setframerate(sample_rate)
        audio.writeframes(b"\x00\x00" * frames)


class ZeroShotVoicePreparationTest(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.root = Path(self.temporary.name)
        self.decoder = self.root / "decoder.exe"
        self.decoder.write_bytes(b"placeholder")

        write_wav(self.root / "too-short.wav", 1.0)
        write_wav(self.root / "preferred.wav", 4.5)
        write_wav(self.root / "ambiguous.wav", 5.0)
        self.index = self.root / "index.json"
        self.index.write_text(
            json.dumps(
                {
                    "entries": [
                        {
                            "text": "{F#铃的台词}{M#哲的台词}",
                            "normalized": "{f#铃的台词}{m#哲的台词}",
                            "audio": "ambiguous.wav",
                        },
                        {"text": "缺失音频的台词", "audio": "missing.wav"},
                        {"text": "这条太短了", "audio": "too-short.wav"},
                        {"text": "这条原声适合作为零样本参考。", "audio": "preferred.wav"},
                    ]
                },
                ensure_ascii=False,
            ),
            encoding="utf-8",
        )
        self.output = self.root / "voice-library" / "dracaena"

    def tearDown(self):
        self.temporary.cleanup()

    def run_tool(self, *extra: str, decoder: Path | None = None):
        return subprocess.run(
            [
                sys.executable,
                str(SCRIPT),
                "--index",
                str(self.index),
                "--output",
                str(self.output),
                "--decoder",
                str(decoder or self.decoder),
                "--character",
                "dracaena",
                *extra,
            ],
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
            timeout=30,
        )

    def test_selects_clean_clip_and_writes_portable_zero_shot_config(self):
        completed = self.run_tool()
        self.assertEqual(completed.returncode, 0, completed.stderr)
        self.assertIn("零样本音色已就绪", completed.stdout)

        config = json.loads(
            (self.output / "voice-model.json").read_text(encoding="utf-8")
        )
        self.assertEqual(config["engine"], "gpt_sovits_http")
        self.assertEqual(config["mode"], "zero-shot")
        self.assertEqual(config["ref_audio_path"], "zero-shot-reference.wav")
        self.assertEqual(config["prompt_text"], "这条原声适合作为零样本参考。")
        self.assertEqual(config["batch_size"], 1)
        self.assertFalse(config["streaming_mode"])
        self.assertEqual(
            config["studyCompanion"]["referenceDurationSeconds"], 4.5
        )
        self.assertEqual(config["studyCompanion"]["sourceAudio"], "preferred.wav")
        self.assertTrue((self.output / "zero-shot-reference.wav").is_file())
        self.assertFalse((self.output / ".zero-shot-selected.wav").exists())

    def test_existing_config_requires_explicit_replace_and_is_backed_up(self):
        self.assertEqual(self.run_tool().returncode, 0)
        config_path = self.output / "voice-model.json"
        custom = {"engine": "custom", "keep": "this-value"}
        config_path.write_text(json.dumps(custom), encoding="utf-8")

        protected = self.run_tool()
        self.assertEqual(protected.returncode, 3)
        self.assertIn("未覆盖", protected.stderr)
        self.assertEqual(json.loads(config_path.read_text(encoding="utf-8")), custom)

        replaced = self.run_tool("--replace")
        self.assertEqual(replaced.returncode, 0, replaced.stderr)
        self.assertEqual(
            json.loads(config_path.read_text(encoding="utf-8"))["mode"],
            "zero-shot",
        )
        backups = list(self.output.glob("voice-model.backup-*.json"))
        self.assertEqual(len(backups), 1)
        self.assertEqual(json.loads(backups[0].read_text(encoding="utf-8")), custom)

    def test_missing_decoder_and_no_suitable_reference_fail_without_config(self):
        missing_decoder = self.run_tool(decoder=self.root / "missing.exe")
        self.assertEqual(missing_decoder.returncode, 2)
        self.assertIn("解码器", missing_decoder.stderr)

        self.index.write_text(
            json.dumps(
                {"entries": [{"text": "这条太短了", "audio": "too-short.wav"}]},
                ensure_ascii=False,
            ),
            encoding="utf-8",
        )
        no_reference = self.run_tool()
        self.assertEqual(no_reference.returncode, 4)
        self.assertIn("没有找到", no_reference.stderr)
        self.assertFalse((self.output / "voice-model.json").exists())


if __name__ == "__main__":
    unittest.main()
