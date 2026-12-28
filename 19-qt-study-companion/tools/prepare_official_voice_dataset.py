"""Index AnimeWwise voice extraction output and prepare a local TTS dataset.

AnimeWwise writes a dialogue text file next to many extracted voice clips.
This tool keeps the original files in place, creates an exact-match index for
the desktop companion, and emits a GPT-SoVITS-compatible dataset.list file.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import shutil
import subprocess
from pathlib import Path


AUDIO_SUFFIXES = {".wav", ".mp3", ".ogg", ".flac", ".m4a", ".wem"}
PUNCTUATION = re.compile(r"""[\s\u3000，。！？、；：,.!?;:「」『』（）()【】\[\]…—\-_"'“”‘’]+""")


def normalize(text: str) -> str:
    return PUNCTUATION.sub("", text).strip().casefold()


def clean_text(text: str) -> str:
    text = text.replace("\ufeff", "").replace("\x00", " ")
    text = re.sub(r"<[^>]+>", "", text)
    return " ".join(text.split()).strip()


def read_dialogue(path: Path) -> str:
    try:
        return clean_text(path.read_text(encoding="utf-8-sig"))
    except UnicodeDecodeError:
        return clean_text(path.read_text(encoding="gb18030", errors="replace"))


def find_dialogue(audio: Path) -> Path | None:
    candidates = [
        audio.with_suffix(".txt"),
        audio.with_suffix(".TXT"),
        audio.parent / f"{audio.stem}.dialogue.txt",
    ]
    for candidate in candidates:
        if candidate.is_file():
            return candidate
    return None


def find_ffmpeg() -> str | None:
    return shutil.which("ffmpeg")


def find_vgmstream() -> str | None:
    bundled = Path(__file__).resolve().parent / "vgmstream" / "vgmstream-cli.exe"
    return str(bundled) if bundled.is_file() else None


def convert_to_wav(source: Path, output: Path, ffmpeg: str | None,
                   vgmstream: str | None) -> Path | None:
    output.parent.mkdir(parents=True, exist_ok=True)
    if output.is_file():
        return output
    if source.suffix.lower() == ".wav":
        shutil.copy2(source, output)
        return output

    if source.suffix.lower() == ".wem" and vgmstream:
        command = [vgmstream, "-o", str(output), str(source)]
    elif ffmpeg:
        command = [ffmpeg, "-y", "-v", "error", "-i", str(source),
                   "-ac", "1", "-ar", "32000", str(output)]
    else:
        return None

    try:
        subprocess.run(command, check=True, timeout=120)
    except (OSError, subprocess.CalledProcessError, subprocess.TimeoutExpired):
        output.unlink(missing_ok=True)
        return None
    return output if output.is_file() else None


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--input", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--character", default="dracaena")
    parser.add_argument("--path-token", action="append", default=[])
    args = parser.parse_args()

    source_root = args.input.resolve()
    output_root = args.output.resolve()
    if not source_root.is_dir():
        raise SystemExit(f"input directory does not exist: {source_root}")
    if output_root == source_root or source_root in output_root.parents:
        raise SystemExit("output directory must be outside the AnimeWwise input directory")

    output_root.mkdir(parents=True, exist_ok=True)
    clips_root = output_root / "clips"
    ffmpeg = find_ffmpeg()
    vgmstream = find_vgmstream()
    entries = []
    seen = set()
    skipped = 0
    conversion_failures = 0
    path_tokens = {token.strip().casefold() for token in args.path_token if token.strip()}

    for audio in sorted(source_root.rglob("*")):
        if not audio.is_file() or audio.suffix.lower() not in AUDIO_SUFFIXES:
            continue
        if path_tokens:
            relative_parts = {source_root.name.casefold()}
            relative_parts.update(part.casefold() for part in audio.relative_to(source_root).parts)
            if not path_tokens.intersection(relative_parts):
                continue
        dialogue = find_dialogue(audio)
        if dialogue is None:
            skipped += 1
            continue
        text = read_dialogue(dialogue)
        normalized = normalize(text)
        if not text or not normalized or normalized in seen:
            skipped += 1
            continue
        digest = hashlib.sha1(str(audio).encode("utf-8")).hexdigest()[:16]
        playable = convert_to_wav(audio, clips_root / f"{digest}.wav", ffmpeg, vgmstream)
        if playable is None:
            conversion_failures += 1
            continue
        seen.add(normalized)
        entries.append(
            {
                "text": text,
                "normalized": normalized,
                "audio": playable.relative_to(output_root).as_posix(),
            }
        )

    entries.sort(key=lambda item: (item["normalized"], item["audio"]))
    index = {
        "format": 2,
        "character": args.character,
        "pathTokens": sorted(path_tokens),
        "clipCount": len(entries),
        "skipped": skipped,
        "conversionFailures": conversion_failures,
        "entries": entries,
    }
    (output_root / "index.json").write_text(
        json.dumps(index, ensure_ascii=False, indent=2), encoding="utf-8"
    )

    dataset_lines = [
        f"{(output_root / item['audio']).resolve()}|{args.character}|zh|{item['text']}"
        for item in entries
    ]
    (output_root / "dataset.list").write_text(
        "\n".join(dataset_lines) + ("\n" if dataset_lines else ""), encoding="utf-8"
    )

    example = {
        "engine": "gpt_sovits_http",
        "endpoint": "http://127.0.0.1:9880/tts",
        "ref_audio_path": str((output_root / entries[0]["audio"]).resolve()) if entries else "",
        "prompt_text": entries[0]["text"] if entries else "",
        "prompt_language": "zh",
        "text_language": "zh",
    }
    (output_root / "voice-model.example.json").write_text(
        json.dumps(example, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(f"indexed {len(entries)} clips, skipped {skipped}, "
          f"conversion failures {conversion_failures}, "
          f"ffmpeg={'yes' if ffmpeg else 'no'}, vgmstream={'yes' if vgmstream else 'no'}")
    print(f"index: {output_root / 'index.json'}")
    print(f"dataset: {output_root / 'dataset.list'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
