"""Decode one bundled role voice library into GPT-SoVITS-ready WAV files."""

from __future__ import annotations

import argparse
import hashlib
import json
import shutil
import subprocess
from pathlib import Path


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--index", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--decoder", type=Path, required=True)
    parser.add_argument("--character", required=True)
    args = parser.parse_args()

    index_path = args.index.resolve()
    output_root = args.output.resolve()
    decoder = args.decoder.resolve()
    if not index_path.is_file() or not decoder.is_file():
        raise SystemExit("角色索引或 WEM 解码器不存在。")

    index = json.loads(index_path.read_text(encoding="utf-8"))
    entries = index.get("entries", [])
    if not entries:
        raise SystemExit("当前角色的原声索引没有可训练台词。")

    wav_directory = output_root / "wavs"
    wav_directory.mkdir(parents=True, exist_ok=True)
    dataset = []
    failed = []
    ambiguous_text = []

    for position, entry in enumerate(entries, 1):
        source = Path(str(entry.get("audio", "")))
        if not source.is_absolute():
            source = index_path.parent / source
        if not source.is_file():
            failed.append(str(source))
            continue

        text = " ".join(str(entry.get("text", "")).split())
        if not text:
            continue
        if "{F#" in text or "{M#" in text:
            ambiguous_text.append(text)
            continue
        digest = hashlib.sha1(str(source).encode("utf-8")).hexdigest()[:20]
        wav_path = wav_directory / f"{digest}.wav"
        if not wav_path.is_file():
            if source.suffix.lower() == ".wav":
                shutil.copy2(source, wav_path)
            else:
                try:
                    subprocess.run([str(decoder), "-o", str(wav_path), str(source)],
                                   check=True, timeout=120,
                                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                except (OSError, subprocess.CalledProcessError, subprocess.TimeoutExpired):
                    wav_path.unlink(missing_ok=True)
                    failed.append(str(source))
                    continue
        dataset.append(f"{wav_path.resolve()}|{args.character}|zh|{text}")
        if position % 40 == 0 or position == len(entries):
            print(f"已整理 {position}/{len(entries)} 条", flush=True)

    if not dataset:
        raise SystemExit("没有成功解码的角色语音。")

    output_root.mkdir(parents=True, exist_ok=True)
    (output_root / "dataset.list").write_text("\n".join(dataset) + "\n", encoding="utf-8")
    example = {
        "engine": "gpt_sovits_http",
        "endpoint": "http://127.0.0.1:9880/tts",
        "ref_audio_path": dataset[0].split("|", 1)[0],
        "prompt_text": dataset[0].split("|", 3)[3],
        "prompt_language": "zh",
        "text_language": "zh",
    }
    (output_root / "voice-model.example.json").write_text(
        json.dumps(example, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    manifest = {
        "character": args.character,
        "sourceClipCount": len(entries),
        "preparedClipCount": len(dataset),
        "failedClipCount": len(failed),
        "ambiguousTextClipCount": len(ambiguous_text),
        "dataset": "dataset.list",
        "voiceModelExample": "voice-model.example.json",
    }
    (output_root / "training-manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(f"训练数据已就绪：{len(dataset)} 条，解码失败 {len(failed)} 条，跳过分支台词 {len(ambiguous_text)} 条。", flush=True)
    print(f"dataset.list: {output_root / 'dataset.list'}", flush=True)
    print("下一步可在本机 GPT-SoVITS 中使用这份 dataset.list 训练角色模型。", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
