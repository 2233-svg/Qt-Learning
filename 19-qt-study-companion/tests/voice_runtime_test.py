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

    def test_speech_segments_drop_markdown_noise_and_bound_first_chunk(self):
        text = "## 标题\n\n- **第一点**：先做这个，然后检查结果。\n- 第二点：再做那个。"
        segments = voice_runtime.split_speech_segments(text)
        joined = "".join(segments)
        self.assertGreaterEqual(len(segments), 2)
        self.assertLessEqual(len(segments[0]), 24)
        self.assertNotIn("#", joined)
        self.assertNotIn("*", joined)
        self.assertIn("第一点", joined)

    def test_long_reply_is_synthesized_in_segments_with_progress(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "reference.wav").write_bytes(b"RIFF")
            model = root / "voice-model.json"
            model.write_text(json.dumps({
                "engine": "gpt_sovits_http",
                "mode": "zero-shot",
                "endpoint": "http://127.0.0.1:9880/tts",
                "ref_audio_path": "reference.wav",
                "prompt_text": "参考音频对应的原台词",
                "prompt_language": "zh",
                "text_language": "zh",
            }, ensure_ascii=False), encoding="utf-8")
            text = "第一句话稍微有一点长，我们先把它读完。第二句话也写得比较长一些，用来确认回复会被拆成多段合成！最后再补上一句。"
            with (patch.object(voice_runtime, "urlopen",
                               return_value=FakeResponse(b"RIFF synthesized")) as urlopen,
                  patch.object(voice_runtime, "play_audio", return_value=True) as play,
                  patch.object(voice_runtime, "emit") as emit):
                failure = voice_runtime.speak_with_gpt_sovits(text, str(model), 80)
        self.assertEqual(failure, "")
        self.assertGreaterEqual(urlopen.call_count, 2)
        sent = [json.loads(call.args[0].data.decode("utf-8"))["text"] for call in urlopen.call_args_list]
        self.assertEqual("".join(sent), text)
        self.assertEqual(play.call_count, len(sent))
        progress = [call.kwargs["message"] for call in emit.call_args_list
                    if call.kwargs.get("message", "").startswith("正在用角色音色朗读")]
        self.assertEqual(len(progress), len(sent))
        self.assertIn(f"第 1/{len(sent)} 段", progress[0])
        self.assertEqual(emit.call_args.kwargs["state"], "done")

    def test_partial_synthesis_failure_keeps_played_audio_and_reports_error(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "reference.wav").write_bytes(b"RIFF")
            model = root / "voice-model.json"
            model.write_text(json.dumps({
                "engine": "gpt_sovits_http",
                "mode": "zero-shot",
                "endpoint": "http://127.0.0.1:9880/tts",
                "ref_audio_path": "reference.wav",
                "prompt_text": "参考音频对应的原台词",
            }, ensure_ascii=False), encoding="utf-8")
            text = "第一段会成功合成并播放出来。第二段的请求会模拟服务中断，让合成失败。第三段应该不会被朗读。"
            with (patch.object(voice_runtime, "urlopen",
                               side_effect=[FakeResponse(b"RIFF synthesized"), URLError("service stopped")]),
                  patch.object(voice_runtime, "play_audio", return_value=True) as play,
                  patch.object(voice_runtime, "emit") as emit):
                failure = voice_runtime.speak_with_gpt_sovits(text, str(model), 80)
        self.assertEqual(failure, "")
        self.assertEqual(play.call_count, 1)
        self.assertEqual(emit.call_args.kwargs["state"], "error")
        self.assertIn("前 1/", emit.call_args.kwargs["message"])
        self.assertIn("GPT-SoVITS 服务不可用", emit.call_args.kwargs["message"])

    def test_ambient_listen_keeps_waiting_when_no_speech_is_detected(self):
        import types

        clock = [0.0]

        class FakeQueue:
            def __init__(self, *_args, **_kwargs):
                pass

            def put(self, _data):
                pass

            def get(self, timeout=None):
                clock[0] += 1.0
                return [0.0]

        class FakeInputStream:
            def __init__(self, **_kwargs):
                pass

            def __enter__(self):
                return self

            def __exit__(self, *_args):
                return False

        fake_numpy = types.SimpleNamespace(
            sqrt=lambda value: value,
            mean=lambda value: value,
            square=lambda value: 0.0,
        )
        fake_sounddevice = types.SimpleNamespace(InputStream=FakeInputStream)
        fake_time = types.SimpleNamespace(monotonic=lambda: clock[0])
        with (patch.dict(sys.modules, {"numpy": fake_numpy, "sounddevice": fake_sounddevice}),
              patch.object(voice_runtime, "queue", types.SimpleNamespace(Queue=FakeQueue, Empty=voice_runtime.queue.Empty)),
              patch.object(voice_runtime, "time", fake_time),
              patch.object(voice_runtime, "emit") as emit):
            result = voice_runtime.listen(ambient=True)

        self.assertEqual(result, 0)
        events = [call.args[0] for call in emit.call_args_list]
        self.assertNotIn("error", events)
        self.assertTrue(any(call.args[0] == "status" and call.kwargs.get("state") == "done"
                            for call in emit.call_args_list))

    def test_main_accepts_ambient_listen_argument(self):
        with patch.object(sys, "argv", ["voice_runtime.py", "listen", "ambient"]), \
             patch.object(voice_runtime, "listen", return_value=0) as listen:
            self.assertEqual(voice_runtime.main(), 0)
        listen.assert_called_once_with(ambient=True)


if __name__ == "__main__":
    unittest.main()
