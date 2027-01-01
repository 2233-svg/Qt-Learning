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


class FakeResponse:
    def __init__(self, body):
        self.body = body

    def __enter__(self):
        return self

    def __exit__(self, *_args):
        return False

    def read(self):
        return self.body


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
            root = Path(directory)
            (root / "reference.wav").write_bytes(b"RIFF")
            model = Path(directory) / "voice-model.json"
            model.write_text(json.dumps({
                "engine": "gpt_sovits_http",
                "endpoint": "http://127.0.0.1:9880/tts",
                "ref_audio_path": "reference.wav",
            }),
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

    def test_zero_shot_config_sends_relative_reference_and_prompt_to_service(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            reference = root / "zero-shot-reference.wav"
            reference.write_bytes(b"RIFF")
            model = root / "voice-model.json"
            model.write_text(json.dumps({
                "engine": "gpt_sovits_http",
                "mode": "zero-shot",
                "endpoint": "http://127.0.0.1:9880/tts",
                "ref_audio_path": reference.name,
                "prompt_text": "参考音频对应的原台词",
                "prompt_language": "zh",
                "text_language": "zh",
                "batch_size": 1,
                "streaming_mode": False,
            }, ensure_ascii=False), encoding="utf-8")
            response = FakeResponse(b"RIFF synthesized")
            with (patch.object(voice_runtime, "urlopen", return_value=response) as urlopen,
                  patch.object(voice_runtime, "play_audio", return_value=True),
                  patch.object(voice_runtime, "emit")):
                failure = voice_runtime.speak_with_gpt_sovits("新的一句话", str(model), 80)
        self.assertEqual(failure, "")
        sent = urlopen.call_args.args[0]
        payload = json.loads(sent.data.decode("utf-8"))
        self.assertEqual(sent.full_url, "http://127.0.0.1:9880/tts")
        self.assertEqual(payload["text"], "新的一句话")
        self.assertEqual(payload["ref_audio_path"], str(reference.resolve()))
        self.assertEqual(payload["prompt_text"], "参考音频对应的原台词")
        self.assertEqual(payload["batch_size"], 1)
        self.assertFalse(payload["streaming_mode"])

    def test_wem_reference_is_decoded_to_temporary_wav_before_http_request(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "reference.wem").write_bytes(b"WEM")
            model = root / "voice-model.json"
            model.write_text(json.dumps({
                "engine": "gpt_sovits_http",
                "endpoint": "http://127.0.0.1:9880/tts",
                "ref_audio_path": "reference.wem",
                "prompt_text": "测试参考",
            }, ensure_ascii=False), encoding="utf-8")

            def fake_decode(command, **_kwargs):
                output = Path(command[command.index("-o") + 1])
                output.write_bytes(b"RIFF decoded")

            with (patch.object(voice_runtime.subprocess, "run", side_effect=fake_decode) as run,
                  patch.object(voice_runtime, "urlopen",
                               return_value=FakeResponse(b"RIFF synthesized")) as urlopen,
                  patch.object(voice_runtime, "play_audio", return_value=True),
                  patch.object(voice_runtime, "emit")):
                failure = voice_runtime.speak_with_gpt_sovits("试读", str(model), 80)
        self.assertEqual(failure, "")
        self.assertEqual(run.call_args.args[0][1], "-o")
        payload = json.loads(urlopen.call_args.args[0].data.decode("utf-8"))
        sent_reference = Path(payload["ref_audio_path"])
        self.assertEqual(sent_reference.name, "reference.wav")
        self.assertNotEqual(sent_reference.suffix.lower(), ".wem")

    def test_missing_reference_returns_a_specific_reason_without_http_request(self):
        with tempfile.TemporaryDirectory() as directory:
            model = Path(directory) / "voice-model.json"
            model.write_text(json.dumps({
                "engine": "gpt_sovits_http",
                "endpoint": "http://127.0.0.1:9880/tts",
                "ref_audio_path": "missing-reference.wav",
            }), encoding="utf-8")
            with patch.object(voice_runtime, "urlopen") as urlopen:
                failure = voice_runtime.speak_with_gpt_sovits("试读", str(model), 80)
        self.assertIn("参考音频不存在", failure)
        urlopen.assert_not_called()

    def test_non_object_model_config_is_rejected_without_http_request(self):
        with tempfile.TemporaryDirectory() as directory:
            model = Path(directory) / "voice-model.json"
            model.write_text("[]", encoding="utf-8")
            with patch.object(voice_runtime, "urlopen") as urlopen:
                failure = voice_runtime.speak_with_gpt_sovits("试读", str(model), 80)
        self.assertEqual(failure, "GPT-SoVITS 音色配置无效")
        urlopen.assert_not_called()


if __name__ == "__main__":
    unittest.main()
