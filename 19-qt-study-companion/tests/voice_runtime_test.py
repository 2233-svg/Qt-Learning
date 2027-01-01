import io
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch
from urllib.error import URLError

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import voice_runtime


class VoiceRuntimeTest(unittest.TestCase):
    def test_faster_whisper_recovers_from_missing_primary_engine(self):
        with (patch.object(voice_runtime, "whisper_cpp", side_effect=FileNotFoundError),
              patch.object(voice_runtime, "faster_whisper", return_value="学习笔记"),
              patch.object(voice_runtime, "emit") as emit):
            self.assertEqual(voice_runtime.transcribe(object()), 0)
        emit.assert_any_call("transcribed", engine="faster-whisper", text="学习笔记")

    def test_missing_model_reports_retryable_download_failure(self):
        with (patch.object(voice_runtime, "whisper_cpp", return_value=""),
              patch.object(voice_runtime, "faster_whisper", side_effect=OSError("download unavailable")),
              patch.object(voice_runtime, "emit") as emit):
            self.assertEqual(voice_runtime.transcribe(object()), 1)
        self.assertEqual(emit.call_args.args[0], "error")
        self.assertIn("模型下载", emit.call_args.kwargs["message"])

    def test_failed_voice_service_falls_back_to_sapi_and_keeps_the_reason(self):
        with tempfile.TemporaryDirectory() as directory:
            model = Path(directory) / "voice-model.json"
            model.write_text(json.dumps({"engine": "gpt_sovits_http", "endpoint": "http://127.0.0.1:9880/tts"}),
                             encoding="utf-8")
            request = io.StringIO(json.dumps({"text": "试读一段文字", "officialIndex": "missing.json", "voiceModel": str(model)}))
            with (patch.object(voice_runtime.sys, "stdin", request),
                  patch.object(voice_runtime, "urlopen", side_effect=URLError("connection refused")),
                  patch.object(voice_runtime, "speak_with_windows_sapi") as sapi,
                  patch.object(voice_runtime, "emit") as emit):
                self.assertEqual(voice_runtime.speak(), 0)
        sapi.assert_called_once_with("试读一段文字", 80, "dracaena")
        self.assertEqual(emit.call_args.kwargs["state"], "pending")
        self.assertIn("GPT-SoVITS 服务不可用", emit.call_args.kwargs["message"])
        self.assertIn("Windows 系统语音", emit.call_args.kwargs["message"])

    def test_matched_original_audio_does_not_invoke_other_engines(self):
        request = io.StringIO(json.dumps({"text": "试读一段文字", "officialIndex": "voice-index.json"}))
        with (patch.object(voice_runtime.sys, "stdin", request),
              patch.object(voice_runtime, "load_official_index", return_value={"试读一段文字": "fixture.wav"}),
              patch.object(voice_runtime, "play_audio", return_value=True),
              patch.object(voice_runtime, "speak_with_windows_sapi") as sapi,
              patch.object(voice_runtime, "emit") as emit):
            self.assertEqual(voice_runtime.speak(), 0)
        sapi.assert_not_called()
        self.assertEqual(emit.call_args.kwargs["state"], "done")


if __name__ == "__main__":
    unittest.main()
