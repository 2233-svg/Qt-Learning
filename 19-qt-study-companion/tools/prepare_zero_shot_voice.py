"""Prepare a portable GPT-SoVITS zero-shot reference from role audio."""

from __future__ import annotations

import argparse
import json
import os
import shutil
import subprocess
import sys
import tempfile
import wave
from datetime import datetime, timezone
from pathlib import Path


for stream in (sys.stdout, sys.stderr):
    if hasattr(stream, "reconfigure"):
        stream.reconfigure(encoding="utf-8", errors="replace")


PREFERRED_MIN_SECONDS = 3.0
PREFERRED_MAX_SECONDS = 10.0
ACCEPTABLE_MIN_SECONDS = 2.5
ACCEPTABLE_MAX_SECONDS = 12.0
SUPPORTED_SOURCE_SUFFIXES = {".wav", ".wem"}


def wav_duration(path: Path) -> float:
    with wave.open(str(path), "rb") as audio:
        sample_rate = audio.getframerate()
        return audio.getnframes() / sample_rate if sample_rate > 0 else 0.0


def decode_audio(source: Path, output: Path, decoder: Path) -> None:
    output.parent.mkdir(parents=True, exist_ok=True)
    if source.suffix.lower() == ".wav":
        shutil.copy2(source, output)
        return
    subprocess.run(
        [str(decoder), "-o", str(output), str(source)],
        check=True,
        timeout=120,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
    )
    if not output.is_file() or output.stat().st_size == 0:
        raise OSError("WEM decoder did not produce a WAV file")


def usable_text(entry: dict) -> str:
    text = " ".join(str(entry.get("text", "")).split())
    normalized = str(entry.get("normalized", "")).strip() or text
    if len(normalized) < 4:
        return ""
    if "{F#" in text or "{M#" in text:
        return ""
    return text


def backup_configuration(config_path: Path) -> Path:
    timestamp = datetime.now(timezone.utc).strftime("%Y%m%d-%H%M%S")
    backup = config_path.with_name(f"voice-model.backup-{timestamp}.json")
    suffix = 1
    while backup.exists():
        backup = config_path.with_name(f"voice-model.backup-{timestamp}-{suffix}.json")
        suffix += 1
    shutil.copy2(config_path, backup)
    return backup


def write_json_atomic(path: Path, data: dict) -> None:
    temporary = path.with_name(path.name + ".tmp")
    temporary.write_text(
        json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    os.replace(temporary, path)


def copy_atomic(source: Path, destination: Path) -> None:
    temporary = destination.with_name(destination.name + ".tmp")
    shutil.copy2(source, temporary)
    os.replace(temporary, destination)


def select_reference(
    index_path: Path, decoder: Path, destination: Path
) -> tuple[float, str, str]:
    """Decode the best clean clip into destination and return its metadata."""
    try:
        index = json.loads(index_path.read_text(encoding="utf-8"))
    except (OSError, ValueError) as error:
        raise ValueError(f"角色语音索引无法读取：{error}") from error

    entries = index.get("entries", [])
    if not isinstance(entries, list) or not entries:
        raise ValueError("当前角色的原声索引没有可准备的台词。")

    with tempfile.TemporaryDirectory(prefix="study-zero-shot-") as directory:
        workspace = Path(directory)
        best_acceptable: tuple[Path, float, str, str] | None = None
        best_distance = float("inf")
        attempted = 0
        failed = 0

        for position, entry in enumerate(entries):
            if not isinstance(entry, dict):
                continue
            text = usable_text(entry)
            if not text:
                continue
            source = Path(str(entry.get("audio", "")))
            if not source.is_absolute():
                source = index_path.parent / source
            try:
                source = source.resolve()
            except OSError:
                failed += 1
                continue
            if not source.is_file() or source.suffix.lower() not in SUPPORTED_SOURCE_SUFFIXES:
                failed += 1
                continue

            candidate = workspace / f"reference-{position}.wav"
            attempted += 1
            try:
                decode_audio(source, candidate, decoder)
                duration = wav_duration(candidate)
            except (OSError, ValueError, EOFError, subprocess.CalledProcessError,
                    subprocess.TimeoutExpired):
                candidate.unlink(missing_ok=True)
                failed += 1
                continue

            source_audio = source.relative_to(index_path.parent).as_posix() \
                if index_path.parent in source.parents else str(source)
            if PREFERRED_MIN_SECONDS <= duration <= PREFERRED_MAX_SECONDS:
                copy_atomic(candidate, destination)
                return duration, text, source_audio

            if ACCEPTABLE_MIN_SECONDS <= duration <= ACCEPTABLE_MAX_SECONDS:
                distance = abs(duration - 6.0)
                if distance < best_distance:
                    best_acceptable = (candidate, duration, text, source_audio)
                    best_distance = distance
            else:
                candidate.unlink(missing_ok=True)

        if best_acceptable is not None:
            copy_atomic(best_acceptable[0], destination)
            return best_acceptable[1], best_acceptable[2], best_acceptable[3]

    raise ValueError(
        f"没有找到 2.5–12 秒的可用参考语音。已尝试 {attempted} 条，"
        f"跳过 {failed} 条缺失或无法解码的音频。"
    )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--index", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--decoder", type=Path, required=True)
    parser.add_argument("--character", required=True)
    parser.add_argument(
        "--replace",
        action="store_true",
        help="replace an existing voice-model.json after creating a backup",
    )
    args = parser.parse_args()

    index_path = args.index.resolve()
    output_root = args.output.resolve()
    decoder = args.decoder.resolve()
    config_path = output_root / "voice-model.json"
    if not index_path.is_file():
        print("角色语音索引不存在，请先接入游戏原声。", file=sys.stderr)
        return 2
    if not decoder.is_file():
        print("缺少 WEM 解码器，无法准备零样本参考音频。", file=sys.stderr)
        return 2
    if config_path.exists() and not args.replace:
        print(
            "当前角色已有 voice-model.json。为保护自定义模型配置，未覆盖；"
            "需要切换时请明确选择替换。",
            file=sys.stderr,
        )
        return 3

    selected = output_root / ".zero-shot-selected.wav"
    try:
        output_root.mkdir(parents=True, exist_ok=True)
        duration, prompt_text, source_audio = select_reference(
            index_path, decoder, selected
        )
        reference_path = output_root / "zero-shot-reference.wav"
        copy_atomic(selected, reference_path)

        if config_path.exists():
            backup = backup_configuration(config_path)
            print(f"已备份原音色配置：{backup.name}", flush=True)

        config = {
            "engine": "gpt_sovits_http",
            "mode": "zero-shot",
            "endpoint": "http://127.0.0.1:9880/tts",
            "ref_audio_path": reference_path.name,
            "prompt_text": prompt_text,
            "prompt_language": "zh",
            "text_language": "zh",
            "batch_size": 1,
            "streaming_mode": False,
            "studyCompanion": {
                "schemaVersion": 1,
                "character": args.character,
                "referenceDurationSeconds": round(duration, 2),
                "sourceAudio": source_audio,
            },
        }
        write_json_atomic(config_path, config)
        print(
            f"零样本音色已就绪：参考音频 {duration:.1f} 秒，"
            f"已写入 {config_path.name}。",
            flush=True,
        )
        return 0
    except ValueError as error:
        print(str(error), file=sys.stderr)
        return 4
    except (OSError, subprocess.SubprocessError) as error:
        print(f"准备零样本参考音频失败：{error}", file=sys.stderr)
        return 1
    finally:
        selected.unlink(missing_ok=True)


if __name__ == "__main__":
    raise SystemExit(main())
