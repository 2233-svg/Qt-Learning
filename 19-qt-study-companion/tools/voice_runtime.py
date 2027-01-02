import json
import os
import queue
import re
import shutil
import socket
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

for stream in (sys.stdin, sys.stdout, sys.stderr):
    if hasattr(stream, "reconfigure"):
        stream.reconfigure(encoding="utf-8", errors="replace")


ROOT = Path(__file__).resolve().parent
MODEL_CACHE = Path(os.environ.get("STUDY_COMPANION_ASR_CACHE", ROOT / "models" / "whisper"))
SPEECH_RATE = {
    "dracaena": (1.03, 0),
    "remielle": (0.90, 1),
    "jufufu": (1.18, 0),
    "vivian": (0.96, 1),
    "yixuan": (0.84, 0),
    "nangongyu": (1.12, 1),
    "trigger": (0.96, 0),
    "lindwyn": (0.91, 1),
    "elda": (0.95, 0),
    "burnice": (1.15, 1),
    "yuzuha": (1.04, 0),
    "alice": (1.00, 1),
    "airi": (0.92, 0),
    "ellen": (0.85, 1),
    "norma": (1.08, 0),
    "claret": (1.02, 0),
}


def emit(event, **fields):
    print(json.dumps({"event": event, **fields}, ensure_ascii=False), flush=True)


def normalize_text(text):
    return re.sub(r"""[\s\u3000，。！？、；：,.!?;:「」『』（）()【】\[\]…—\-_"'“”‘’]+""", "",
                  text).strip().casefold()


def load_official_index(path):
    if not path:
        return {}
    index_path = Path(path).resolve()
    try:
        data = json.loads(index_path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return {}
    result = {}
    for entry in data.get("entries", []):
        normalized = str(entry.get("normalized") or normalize_text(entry.get("text", "")))
        audio = Path(str(entry.get("audio", "")))
        if not audio.is_absolute():
            audio = index_path.parent / audio
        if normalized and str(audio) and audio.is_file():
            result.setdefault(normalized, str(audio.resolve()))
    return result


def play_wav(path, volume):
    import sounddevice as sd
    import soundfile as sf

    audio, sample_rate = sf.read(path, dtype="float32", always_2d=True)
    if audio.size == 0:
        return False
    gain = max(0, min(100, int(volume))) / 100.0
    if gain == 0:
        return True
    sd.play(audio * gain, sample_rate)
    sd.wait()
    return True


def play_audio(path, volume):
    audio = Path(path)
    if not audio.is_file():
        return False
    if audio.suffix.lower() == ".wem":
        decoder_candidates = [
            ROOT / "vgmstream" / "vgmstream-cli.exe",
            ROOT.parent / "voice-tools" / "vgmstream" / "vgmstream-cli.exe",
        ]
        decoder = next((candidate for candidate in decoder_candidates if candidate.is_file()), None)
        if decoder is None:
            return False
        try:
            with tempfile.TemporaryDirectory(prefix="study-companion-voice-") as directory:
                wav = Path(directory) / "voice.wav"
                subprocess.run([str(decoder), "-o", str(wav), str(audio)],
                               check=True, timeout=120,
                               stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                if not wav.is_file():
                    return False
                return play_wav(wav, volume)
        except (OSError, subprocess.CalledProcessError, subprocess.TimeoutExpired, RuntimeError):
            return False
    if audio.suffix.lower() == ".wav":
        try:
            return play_wav(audio, volume)
        except Exception:
            pass
    player = shutil.which("ffplay") if "shutil" in globals() else None
    if player:
        try:
            subprocess.run([player, "-nodisp", "-autoexit", "-loglevel", "quiet", str(audio)],
                           check=True, timeout=120)
            return True
        except (OSError, subprocess.CalledProcessError, subprocess.TimeoutExpired):
            return False
    return False


def split_sentences(text):
    return [part.strip() for part in re.split(r"[。！？!?；;\n]+", text) if part.strip()]


def speak_with_official_library(text, index_path, volume):
    index = load_official_index(index_path)
    if not index:
        return False
    full = index.get(normalize_text(text))
    if full and play_audio(full, volume):
        emit("status", state="done", message="已播放游戏原声台词。")
        return True
    sentences = split_sentences(text)
    matches = [index.get(normalize_text(sentence)) for sentence in sentences]
    if sentences and all(matches):
        for audio in matches:
            if not play_audio(audio, volume):
                return False
        emit("status", state="done", message="已按台词片段播放游戏原声。")
        return True
    return False


class SpeechSynthesisError(Exception):
    """A readable GPT-SoVITS failure that can be reported to the user."""


def clean_speech_text(text):
    cleaned = text.replace("\r\n", "\n").replace("\r", "\n")
    cleaned = re.sub(r"```[A-Za-z0-9_+-]*\n?(.*?)```", lambda match: match.group(1), cleaned, flags=re.S)
    cleaned = re.sub(r"!\[([^\]]*)\]\([^)]*\)", r"\1", cleaned)
    cleaned = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", cleaned)
    cleaned = re.sub(r"(?m)^\s{0,3}#{1,6}\s*", "", cleaned)
    cleaned = re.sub(r"(?m)^\s{0,3}(?:[-*+•]|\d+[.、)])\s+", "", cleaned)
    cleaned = re.sub(r"\*\*|~~|`+", "", cleaned)
    return cleaned


def _raw_sentences(text):
    sentences = []
    buffer = []
    index = 0
    closers = set("”’」』）)】》\"'")
    endings = set("。！？!?；;…\n")
    while index < len(text):
        char = text[index]
        index += 1
        if char == "\r":
            continue
        buffer.append(char)
        if char in endings:
            while index < len(text) and text[index] in closers:
                buffer.append(text[index])
                index += 1
            sentences.append("".join(buffer))
            buffer = []
    if buffer:
        sentences.append("".join(buffer))
    return sentences


def _split_long_sentence(sentence, limit):
    pieces = []
    remaining = sentence.strip()
    while len(remaining) > limit:
        window = remaining[:limit]
        cut = max(window.rfind(mark) for mark in "，,、：:")
        if cut < limit // 3:
            cut = window.rfind(" ")
        if cut <= 0:
            cut = limit - 1
        pieces.append(remaining[:cut + 1].strip())
        remaining = remaining[cut + 1:].strip()
    if remaining:
        pieces.append(remaining)
    return pieces


def split_speech_segments(text, first_limit=24, limit=46):
    """Split a reply into short speakable chunks so audio can start early."""
    segments = []
    for sentence in _raw_sentences(clean_speech_text(text)):
        early = not segments or (len(segments) == 1 and len(segments[-1]) < first_limit)
        cap = first_limit if early else limit
        for part in _split_long_sentence(sentence, cap):
            piece = part.strip()
            if not piece or not any(ch.isalnum() or "\u4e00" <= ch <= "\u9fff" for ch in piece):
                continue
            if segments:
                segment_cap = first_limit if len(segments) == 1 else limit
                if len(segments[-1]) + len(piece) <= segment_cap:
                    segments[-1] += piece
                    continue
            segments.append(piece)
    return segments


def request_gpt_sovits_audio(endpoint, payload, chunk, timeout_seconds):
    body = dict(payload)
    body["text"] = chunk
    request = Request(endpoint, data=json.dumps(body).encode("utf-8"),
                      headers={"Content-Type": "application/json"}, method="POST")
    try:
        with urlopen(request, timeout=timeout_seconds) as response:
            audio = response.read()
    except HTTPError as error:
        raise SpeechSynthesisError(f"GPT-SoVITS 返回 HTTP {error.code}") from error
    except URLError as error:
        if isinstance(error.reason, (TimeoutError, socket.timeout)):
            raise SpeechSynthesisError("GPT-SoVITS 合成超时") from error
        raise SpeechSynthesisError("GPT-SoVITS 服务不可用或未响应") from error
    except (TimeoutError, socket.timeout):
        raise SpeechSynthesisError("GPT-SoVITS 合成超时") from None
    except (ConnectionError, OSError):
        raise SpeechSynthesisError("GPT-SoVITS 服务不可用或未响应") from None
    if not isinstance(audio, (bytes, bytearray)) or not bytes(audio).startswith(b"RIFF"):
        raise SpeechSynthesisError("GPT-SoVITS 返回的音频无效")
    return bytes(audio)


def speak_with_gpt_sovits(text, model_path, volume):
    if not model_path or not Path(model_path).is_file():
        return "GPT-SoVITS 音色配置不存在"
    try:
        model_file = Path(model_path).resolve()
        model = json.loads(model_file.read_text(encoding="utf-8"))
        if not isinstance(model, dict) or model.get("engine") != "gpt_sovits_http":
            return "GPT-SoVITS 音色配置无效"
        reference_value = str(model.get("ref_audio_path", "")).strip()
        if not reference_value:
            return "GPT-SoVITS 音色配置缺少参考音频"
        reference_audio = Path(reference_value)
        if not reference_audio.is_absolute():
            beside_model = model_file.parent / reference_audio
            beside_application = ROOT.parent / reference_audio
            if beside_model.is_file():
                reference_audio = beside_model
            elif beside_application.is_file():
                reference_audio = beside_application
            else:
                reference_audio = beside_model
        if not reference_audio.is_file():
            return "GPT-SoVITS 参考音频不存在"
        endpoint = str(model.get("endpoint", "")).strip()
        if not endpoint.lower().startswith(("http://", "https://")):
            return "GPT-SoVITS 服务地址无效"

        segments = split_speech_segments(text)
        if not segments:
            emit("status", state="done", message="这段回复没有可朗读的文字。")
            return ""
        with tempfile.TemporaryDirectory(prefix="study-sovits-") as directory:
            workspace = Path(directory)
            prepared_reference = reference_audio
            if reference_audio.suffix.lower() == ".wem":
                decoder_candidates = [
                    ROOT / "vgmstream" / "vgmstream-cli.exe",
                    ROOT.parent / "voice-tools" / "vgmstream" / "vgmstream-cli.exe",
                ]
                decoder = next(
                    (candidate for candidate in decoder_candidates if candidate.is_file()),
                    None,
                )
                if decoder is None:
                    return "GPT-SoVITS 缺少 WEM 解码器，无法读取参考音频"
                prepared_reference = workspace / "reference.wav"
                try:
                    subprocess.run(
                        [str(decoder), "-o", str(prepared_reference), str(reference_audio)],
                        check=True, timeout=120,
                        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                        creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
                    )
                except (OSError, subprocess.CalledProcessError, subprocess.TimeoutExpired):
                    return "GPT-SoVITS 参考音频解码失败"
                if not prepared_reference.is_file():
                    return "GPT-SoVITS 参考音频解码失败"

            batch_size = model.get("batch_size", 1)
            if isinstance(batch_size, bool) or not isinstance(batch_size, int):
                batch_size = 1
            batch_size = max(1, min(batch_size, 4))
            timeout_seconds = model.get("timeout_seconds", 120)
            if isinstance(timeout_seconds, bool) or not isinstance(timeout_seconds, (int, float)):
                timeout_seconds = 120
            timeout_seconds = max(30, min(300, timeout_seconds))
            payload = {
                "text_lang": model.get("text_language", "zh"),
                "ref_audio_path": str(prepared_reference.resolve()),
                "prompt_text": model.get("prompt_text", ""),
                "prompt_lang": model.get("prompt_language", "zh"),
                "batch_size": batch_size,
                "media_type": "wav",
                "streaming_mode": False,
            }
            total = len(segments)
            played = 0
            failure = ""
            with ThreadPoolExecutor(max_workers=1, thread_name_prefix="sovits-tts") as executor:
                def request_segment(index):
                    chunk = segments[index]
                    budget = max(30, min(timeout_seconds, 18 + len(chunk) * 2))
                    return executor.submit(request_gpt_sovits_audio, endpoint, payload, chunk, budget)

                pending = request_segment(0)
                for index in range(total):
                    emit("status", message=f"正在用角色音色合成第 {index + 1}/{total} 段…")
                    try:
                        audio = pending.result()
                    except SpeechSynthesisError as error:
                        pending.cancel()
                        failure = str(error)
                        break
                    if index + 1 < total:
                        pending = request_segment(index + 1)
                    speech_file = workspace / f"speech-{index:03d}.wav"
                    speech_file.write_bytes(audio)
                    emit("status", message=f"正在用角色音色朗读（第 {index + 1}/{total} 段）…")
                    if not play_audio(speech_file, volume):
                        pending.cancel()
                        failure = "GPT-SoVITS 返回的音频无法播放"
                        break
                    played += 1
            if not failure and played == total:
                emit("status", state="done", message="已使用 GPT-SoVITS 角色音色朗读。")
                return ""
            if played == 0:
                return failure or "GPT-SoVITS 返回的音频无法播放"
            emit("status", state="error",
                 message=f"已用角色音色朗读前 {played}/{total} 段，后续合成失败：{failure}。可以点重试。")
            return ""
    except (KeyError, OSError, TypeError, ValueError):
        return "GPT-SoVITS 音色配置或参考音频不可用"
    return "GPT-SoVITS 返回的音频无法播放"


def speak_with_windows_sapi(text, volume, character_id):
    powershell = shutil.which("powershell.exe")
    if not powershell:
        raise RuntimeError("找不到 Windows PowerShell，无法启动系统中文语音。")

    rate_factor, _ = SPEECH_RATE.get(character_id, (1.0, 0))
    rate = max(-10, min(10, round((rate_factor - 1.0) * 8)))
    request = json.dumps({"text": text, "volume": volume, "rate": rate}, ensure_ascii=False)
    environment = os.environ.copy()
    environment["STUDY_COMPANION_TTS_REQUEST"] = request
    script = r"""
$ErrorActionPreference = 'Stop'
$request = $env:STUDY_COMPANION_TTS_REQUEST | ConvertFrom-Json
Add-Type -AssemblyName System.Speech
$synthesizer = New-Object System.Speech.Synthesis.SpeechSynthesizer
try {
    $synthesizer.Volume = [Math]::Max(0, [Math]::Min(100, [int]$request.volume))
    $synthesizer.Rate = [Math]::Max(-10, [Math]::Min(10, [int]$request.rate))
    $voice = $synthesizer.GetInstalledVoices() |
        Where-Object { $_.VoiceInfo.Culture.Name -like 'zh*' -or $_.VoiceInfo.Name -match 'Chinese|中文|Huihui|Tingting' } |
        Select-Object -First 1
    if ($voice) {
        $synthesizer.SelectVoice($voice.VoiceInfo.Name)
    }
    $synthesizer.Speak([string]$request.text)
} finally {
    $synthesizer.Dispose()
}
"""
    result = subprocess.run(
        [powershell, "-NoProfile", "-NonInteractive", "-ExecutionPolicy", "Bypass", "-Command", script],
        env=environment, capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=120,
    )
    if result.returncode != 0:
        detail = (result.stderr or result.stdout).strip()
        raise RuntimeError(detail[-600:] if detail else "Windows 系统语音合成失败。")


def whisper_cpp(samples, language="auto"):
    import soundfile

    runtime = ROOT.parent / "whisper-runtime"
    executable = runtime / "whisper-cli.exe"
    model = runtime / "ggml-base.bin"
    if not executable.is_file() or not model.is_file():
        raise FileNotFoundError("whisper.cpp runtime unavailable")
    with tempfile.TemporaryDirectory(prefix="study-dictation-") as directory:
        audio = Path(directory) / "speech.wav"
        output = Path(directory) / "transcript"
        soundfile.write(audio, samples, 16000, subtype="PCM_16")
        completed = subprocess.run(
            [str(executable), "-m", str(model), "-f", str(audio), "-l", language,
             "-t", str(max(1, min(6, os.cpu_count() or 2))), "-bs", "4", "-ng", "-nt",
             "-otxt", "-of", str(output)],
            stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
            cwd=runtime, timeout=90, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
        )
        textfile = output.with_suffix(".txt")
        if completed.returncode or not textfile.is_file() or textfile.stat().st_size > 64 * 1024:
            raise RuntimeError("whisper.cpp did not produce a valid transcript")
        return "".join(textfile.read_text(encoding="utf-8-sig").splitlines()).strip()


def faster_whisper(samples, language=None):
    from faster_whisper import WhisperModel

    model = WhisperModel("base", device="cpu", compute_type="int8", download_root=str(MODEL_CACHE))
    segments, _ = model.transcribe(samples, beam_size=4, vad_filter=True,
                                   condition_on_previous_text=False, language=language)
    return "".join(segment.text for segment in segments).strip()


def transcribe(samples):
    emit("status", message="正在用 whisper.cpp 本机识别…")
    try:
        transcript = whisper_cpp(samples)
    except (ImportError, OSError, ValueError, RuntimeError, subprocess.TimeoutExpired):
        transcript = ""
    if transcript:
        emit("transcribed", engine="whisper.cpp", text=transcript)
        return 0

    emit("status", state="pending", message="whisper.cpp 未能识别，已切换到 faster-whisper。首次使用可能下载模型。")
    try:
        transcript = faster_whisper(samples)
    except ImportError:
        emit("error", message="备用听写引擎未安装。请在语音设置中构建或重装语音环境后重试。")
        return 1
    except Exception as error:
        emit("error", message=f"备用听写失败。请检查模型下载网络和本机语音环境后重试。\n{error}")
        return 1
    if not transcript:
        emit("error", message="没有识别出文字，请检查麦克风后再试一次。")
        return 1
    emit("transcribed", engine="faster-whisper", text=transcript)
    return 0


def listen(ambient=False):
    try:
        import numpy as np
        import sounddevice as sd
    except Exception as error:
        emit("error", message=f"无法启动麦克风：{error}")
        return 2

    audio_queue = queue.Queue()

    def receive_audio(data, frames, clock, status):
        audio_queue.put(data.copy())

    blocks = []
    started_at = time.monotonic()
    last_voice_at = None
    speech_started = False
    emit("status", message="正在听，请开始说话…")
    try:
        with sd.InputStream(samplerate=16000, channels=1, dtype="float32",
                            blocksize=8000, callback=receive_audio):
            while time.monotonic() - started_at < 32:
                try:
                    block = audio_queue.get(timeout=0.5)
                except queue.Empty:
                    if speech_started and time.monotonic() - last_voice_at > 1.15:
                        break
                    continue
                blocks.append(block)
                now = time.monotonic()
                level = float(np.sqrt(np.mean(np.square(block))))
                if level >= 0.014:
                    last_voice_at = now
                    if not speech_started:
                        speech_started = True
                        emit("status", message="检测到语音，正在记录…")
                elif speech_started and last_voice_at is not None and now - last_voice_at > 1.15:
                    break
                elif not speech_started and now - started_at > 12:
                    if ambient:
                        emit("status", state="done", message="没有听到说话，继续待命。")
                        return 0
                    emit("error", message="没有检测到语音，请检查麦克风后重试。")
                    return 1
    except Exception as error:
        emit("error", message=f"麦克风不可用：{error}")
        return 1

    if not speech_started or not blocks:
        if ambient:
            emit("status", state="done", message="没有听到说话，继续待命。")
            return 0
        emit("error", message="没有录到可识别的语音。")
        return 1

    return transcribe(np.concatenate(blocks, axis=0).reshape(-1))


def speak():
    try:
        request = json.loads(sys.stdin.read())
        text = str(request.get("text", "")).strip()
        character_id = str(request.get("characterId", "dracaena"))
        volume = max(0, min(100, int(request.get("volume", 80))))
        if not text:
            return 0

        official_index = str(request.get("officialIndex", "")).strip()
        if speak_with_official_library(text, official_index, volume):
            return 0
        fallbacks = []
        if official_index:
            fallbacks.append("原声无匹配或无法播放")
        model_path = str(request.get("voiceModel", "")).strip()
        if model_path:
            emit("status", message="正在请求 GPT-SoVITS 角色音色…")
            failure = speak_with_gpt_sovits(text, model_path, volume)
            if not failure:
                return 0
            fallbacks.append(failure)

        if fallbacks:
            emit("status", state="pending", message="，".join(fallbacks) + "，正在改用 Windows 系统语音。")
        speak_with_windows_sapi(text, volume, character_id)
        emit("status", state="pending" if fallbacks else "done",
             message="，".join(fallbacks) + "，已改用 Windows 系统语音。" if fallbacks else "已使用 Windows 系统语音朗读。")
    except Exception as error:
        emit("error", message=f"本机朗读失败：{error}")
        return 1
    return 0


def main():
    if len(sys.argv) not in (2, 3):
        emit("error", message="语音运行参数无效。")
        return 2
    if sys.argv[1] == "listen":
        return listen(ambient=len(sys.argv) == 3 and sys.argv[2] == "ambient")
    if sys.argv[1] == "speak":
        return speak()
    emit("error", message="不支持的语音任务。")
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
