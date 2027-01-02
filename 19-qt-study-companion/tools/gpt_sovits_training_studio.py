"""Run the local GPT-SoVITS v3 data preparation, LoRA and GPT training steps.

The script is deliberately driven by the desktop application.  It mirrors the
official WebUI calls (dataset formatting, SoVITS v3 LoRA and GPT training) so a
user does not need to open the separate Gradio window.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import time
from collections import deque
from datetime import datetime, timezone
from pathlib import Path
from typing import Iterable


TOOLS_ROOT = Path(__file__).resolve().parent
COMPAT_ROOT = TOOLS_ROOT / "gpt_sovits_v3_compat"
COMPAT_REVISION = 2
EXPERIMENT_PREFIX = "StudyCompanion_"
V3_GPT_BASE = "GPT_SoVITS/pretrained_models/s1v3.ckpt"
V3_SOVITS_BASE = "GPT_SoVITS/pretrained_models/s2Gv3.pth"
V2_GPT_BASE = (
    "GPT_SoVITS/pretrained_models/gsv-v2final-pretrained/"
    "s1bert25hz-5kh-longer-epoch=12-step=369668.ckpt"
)
V2_SOVITS_BASE = (
    "GPT_SoVITS/pretrained_models/gsv-v2final-pretrained/s2G2333k.pth"
)


class StudioError(RuntimeError):
    """An expected failure with a message that can be shown in the UI."""


def configure_stdio() -> None:
    for stream in (sys.stdout, sys.stderr):
        if hasattr(stream, "reconfigure"):
            stream.reconfigure(encoding="utf-8", errors="replace")


def emit(kind: str, message: str, progress: int | None = None, **extra) -> None:
    event = {"kind": kind, "message": message}
    if progress is not None:
        event["progress"] = max(0, min(100, int(progress)))
    event.update(extra)
    print("STUDY_VOICE " + json.dumps(event, ensure_ascii=False), flush=True)


def stage(progress: int, message: str) -> None:
    emit("stage", message, progress=progress)


def log_line(message: str) -> None:
    cleaned = re.sub(r"\x1b\[[0-?]*[ -/]*[@-~]", "", str(message)).strip()
    if cleaned:
        emit("log", cleaned[:700])


def write_json_atomic(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + ".tmp")
    temporary.write_text(
        json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    os.replace(temporary, path)


def copy_atomic(source: Path, destination: Path) -> None:
    destination.parent.mkdir(parents=True, exist_ok=True)
    temporary = destination.with_name(destination.name + ".tmp")
    shutil.copy2(source, temporary)
    os.replace(temporary, destination)


def backup_once(source: Path, backup_root: Path, trainer: Path) -> None:
    try:
        relative = source.resolve().relative_to(trainer.resolve())
    except ValueError:
        relative = Path(source.name)
    backup = backup_root / relative
    if not backup.exists() and source.is_file():
        backup.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source, backup)


def ensure_inference_compatibility(trainer: Path) -> None:
    """Install the upstream API v2 v3 patch into an older packaged runtime."""
    tts_path = trainer / "GPT_SoVITS/TTS_infer_pack/TTS.py"
    api_path = trainer / "api_v2.py"
    if not tts_path.is_file() or not api_path.is_file():
        raise StudioError("GPT-SoVITS 整合包缺少 api_v2.py 或 TTS.py，无法准备 v3 推理。")
    tts_text = tts_path.read_text(encoding="utf-8", errors="ignore")
    api_text = api_path.read_text(encoding="utf-8", errors="ignore")
    already_supports_v3 = (
        'assert version in ["v1", "v2"]' not in tts_text
        and '"v3"' in tts_text
        and "sample_steps" in api_text
        and "set_sovits_weights" in api_text
    )
    marker = trainer / "studycompanion-v3-compat.json"
    marker_revision = 0
    if marker.exists():
        try:
            marker_revision = int(load_json(marker).get("revision", 1))
        except (OSError, ValueError, StudioError):
            marker_revision = 1
    if already_supports_v3 and (not marker.exists() or marker_revision >= COMPAT_REVISION):
        if not marker.exists():
            write_json_atomic(
                marker,
                {
                    "schema": 1,
                    "revision": COMPAT_REVISION,
                    "state": "already-supported",
                    "sourceCommit": "7394dc7b0c9e5012b614f8d7b48404a1d6c5ad38",
                    "installedAt": datetime.now(timezone.utc).isoformat(),
                },
            )
        return
    if not COMPAT_ROOT.is_dir():
        raise StudioError("应用缺少 GPT-SoVITS v3 推理兼容文件，请重新安装完整版本。")

    stage(15, "正在启用 GPT-SoVITS v3 推理与 LoRA 权重加载支持…")
    backup_root = trainer / "studycompanion-backups/inference-pre-v3"
    copied = []
    for source in COMPAT_ROOT.rglob("*"):
        if not source.is_file():
            continue
        relative = source.relative_to(COMPAT_ROOT)
        destination = trainer / relative
        backup_once(destination, backup_root, trainer)
        copy_atomic(source, destination)
        copied.append(relative.as_posix())

    config_path = trainer / "GPT_SoVITS/configs/tts_infer.yaml"
    try:
        import yaml

        config = yaml.safe_load(config_path.read_text(encoding="utf-8")) or {}
    except Exception as error:
        raise StudioError(f"无法读取 GPT-SoVITS 推理配置：{error}") from error
    config.setdefault(
        "v3",
        {
            "bert_base_path": "GPT_SoVITS/pretrained_models/chinese-roberta-wwm-ext-large",
            "cnhuhbert_base_path": "GPT_SoVITS/pretrained_models/chinese-hubert-base",
            "device": "cuda",
            "is_half": True,
            "t2s_weights_path": V3_GPT_BASE,
            "version": "v3",
            "vits_weights_path": V3_SOVITS_BASE,
        },
    )
    write_yaml_atomic(config_path, config)
    write_json_atomic(
        marker,
        {
            "schema": 1,
            "revision": COMPAT_REVISION,
            "state": "patched",
            "sourceCommit": "7394dc7b0c9e5012b614f8d7b48404a1d6c5ad38",
            "backup": str(backup_root),
            "files": copied,
            "installedAt": datetime.now(timezone.utc).isoformat(),
        },
    )
    stage(25, "GPT-SoVITS v3 推理兼容支持已就绪。")


def write_yaml_atomic(path: Path, data: dict) -> None:
    import yaml

    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + ".tmp")
    temporary.write_text(
        yaml.safe_dump(data, allow_unicode=True, sort_keys=False), encoding="utf-8"
    )
    os.replace(temporary, path)


def app_directory() -> Path:
    return TOOLS_ROOT.parent


def dataset_paths(trainer: Path, character: str) -> tuple[Path, Path, Path]:
    experiment = f"{EXPERIMENT_PREFIX}{character}"
    dataset_dir = trainer / "GPT_SoVITS/dataset/StudyCompanion" / character
    log_dir = trainer / "logs" / experiment
    return experiment, dataset_dir, log_dir


def first_dataset_wav(dataset_list: Path) -> Path:
    for line in dataset_list.read_text(encoding="utf-8").splitlines():
        if line.strip():
            candidate = Path(line.split("|", 1)[0])
            return candidate if candidate.is_absolute() else dataset_list.parent / candidate
    return dataset_list.parent / "wavs"


def dataset_is_usable(dataset_list: Path) -> bool:
    if not dataset_list.is_file() or dataset_list.stat().st_size < 16:
        return False
    count = 0
    for line in dataset_list.read_text(encoding="utf-8", errors="replace").splitlines():
        if not line.strip():
            continue
        parts = line.split("|", 3)
        if len(parts) != 4:
            return False
        wav = Path(parts[0])
        if not wav.is_absolute():
            wav = dataset_list.parent / wav
        if not wav.is_file():
            return False
        count += 1
        if count >= 3:
            break
    return count > 0


def prepare_dataset(trainer: Path, character: str) -> Path:
    experiment, dataset_dir, _ = dataset_paths(trainer, character)
    dataset_dir.mkdir(parents=True, exist_ok=True)
    dataset_list = dataset_dir / "dataset.list"
    existing_source = trainer.parent / "voice-training" / character / "dataset.list"
    stage(5, "正在准备训练用 WAV 与 dataset.list…")
    if dataset_is_usable(existing_source):
        copy_atomic(existing_source, dataset_list)
        source_manifest = existing_source.with_name("training-manifest.json")
        if source_manifest.is_file():
            copy_atomic(source_manifest, dataset_dir / "training-manifest.json")
        write_json_atomic(
            dataset_dir / "studycompanion-training.json",
            {
                "schema": 1,
                "character": character,
                "experiment": experiment,
                "dataset": "dataset.list",
                "source": "prepared-character-voice-library",
                "preparedAt": datetime.now(timezone.utc).isoformat(),
            },
        )
        stage(100, "训练用 WAV 已就绪，dataset.list 已写入 GPT-SoVITS 数据目录。")
        return dataset_dir
    if dataset_is_usable(dataset_list):
        stage(100, "GPT-SoVITS 数据目录里已有可用的 dataset.list。")
        return dataset_dir

    app = app_directory()
    index = app / "voice-library" / character / "index.json"
    decoder = TOOLS_ROOT / "vgmstream/vgmstream-cli.exe"
    prepare_script = TOOLS_ROOT / "prepare_voice_training.py"
    for needed, label in (
        (prepare_script, "训练数据整理脚本"),
        (index, "当前角色原声索引"),
        (decoder, "游戏音频解码器"),
    ):
        if not needed.is_file():
            raise StudioError(f"缺少{label}：{needed}")
    emit("log", "正在把角色原声解码为训练用 WAV，已有文件会自动复用。")
    result = run_child(
        [
            sys.executable,
            str(prepare_script),
            "--index",
            str(index),
            "--output",
            str(dataset_dir),
            "--decoder",
            str(decoder),
            "--character",
            character,
        ],
        trainer,
        progress_range=(8, 92),
        progress_pattern=r"已整理\s+(\d+)/(\d+)",
    )
    if result[0] != 0 or not dataset_is_usable(dataset_list):
        raise StudioError("角色语音整理失败，未生成可用的 dataset.list。")
    write_json_atomic(
        dataset_dir / "studycompanion-training.json",
        {
            "schema": 1,
            "character": character,
            "experiment": experiment,
            "dataset": "dataset.list",
            "source": "decoded-character-voice-library",
            "preparedAt": datetime.now(timezone.utc).isoformat(),
        },
    )
    stage(100, "训练用 WAV 与 dataset.list 已准备完成。")
    return dataset_dir


def run_child(
    arguments: list[str],
    trainer: Path,
    environment: dict[str, str] | None = None,
    progress_range: tuple[int, int] | None = None,
    progress_pattern: str | None = None,
    total_for_progress: int | None = None,
) -> tuple[int, list[str]]:
    """Run a trainer child, mirroring useful output and detecting OOM errors."""
    merged_environment = os.environ.copy()
    merged_environment.update(
        {
            "PYTHONIOENCODING": "utf-8",
            "PYTHONUNBUFFERED": "1",
            "CUDA_VISIBLE_DEVICES": "0",
            "_CUDA_VISIBLE_DEVICES": "0",
        }
    )
    if environment:
        merged_environment.update({key: str(value) for key, value in environment.items()})
    creationflags = getattr(subprocess, "CREATE_NO_WINDOW", 0)
    process = subprocess.Popen(
        arguments,
        cwd=str(trainer),
        env=merged_environment,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        bufsize=0,
        creationflags=creationflags,
    )
    tail: deque[str] = deque(maxlen=90)
    last_log_at = 0.0
    progress_re = re.compile(progress_pattern) if progress_pattern else None
    assert process.stdout is not None
    pending = b""
    while True:
        chunk = os.read(process.stdout.fileno(), 8192)
        if not chunk:
            break
        pending += chunk
        pieces = re.split(rb"[\r\n]+", pending)
        pending = pieces.pop()
        for raw in pieces:
            line = raw.decode("utf-8", errors="replace").strip()
            if not line:
                continue
            tail.append(line)
            if progress_re and progress_range:
                match = progress_re.search(line)
                if match:
                    done = int(match.group(1))
                    total = int(match.group(2)) if match.lastindex and match.lastindex >= 2 else total_for_progress
                    if total:
                        start, end = progress_range
                        stage(start + int((end - start) * min(done, total) / total),
                              f"正在整理角色训练数据 {done}/{total}…")
                    continue
            if re.search(r"\r|\d+%\|", line) and ("it/s" in line or "s/it" in line):
                continue
            now = time.monotonic()
            if now - last_log_at >= 0.08:
                log_line(line)
                last_log_at = now
    if pending.strip():
        line = pending.decode("utf-8", errors="replace").strip()
        tail.append(line)
        log_line(line)
    code = process.wait()
    return code, list(tail)


def classify_failure(tail: Iterable[str], default: str) -> str:
    joined = "\n".join(tail)
    if re.search(r"CUDA out of memory|OutOfMemoryError|CUBLAS_STATUS_ALLOC_FAILED", joined,
                 re.IGNORECASE):
        return (
            "显存不足。请切换到「备用：极低显存兼容」模式后重试；"
            "已完成的检查点和权重会保留。"
        )
    if "No space left on device" in joined:
        return "磁盘空间不足，请释放空间后重试。"
    if "页面文件太小" in joined or "paging file" in joined.lower():
        return "系统虚拟内存不足，请关闭其他大内存程序或切换到极低显存兼容模式。"
    return default


def format_dataset(trainer: Path, character: str) -> None:
    experiment, dataset_dir, log_dir = dataset_paths(trainer, character)
    dataset_list = dataset_dir / "dataset.list"
    if not dataset_is_usable(dataset_list):
        raise StudioError("还没有可用的 dataset.list，请先点击「准备 WAV 数据」。")
    log_dir.mkdir(parents=True, exist_ok=True)
    first_wav = first_dataset_wav(dataset_list)
    wav_directory = first_wav.parent
    base_env = {
        "inp_text": str(dataset_list),
        "inp_wav_dir": str(wav_directory) if wav_directory.is_dir() else "",
        "exp_name": experiment,
        "opt_dir": str(log_dir),
        "bert_pretrained_dir": "GPT_SoVITS/pretrained_models/chinese-roberta-wwm-ext-large",
        "cnhubert_base_dir": "GPT_SoVITS/pretrained_models/chinese-hubert-base",
        "pretrained_s2G": V3_SOVITS_BASE,
        "s2config_path": "GPT_SoVITS/configs/s2.json",
        "is_half": "True",
        "version": "v3",
        "i_part": "0",
        "all_parts": "1",
        "_CUDA_VISIBLE_DEVICES": "0",
    }
    text_path = log_dir / "2-name2text.txt"
    text_ready = text_path.is_file() and len(
        [line for line in text_path.read_text(encoding="utf-8", errors="replace").splitlines()
         if line.strip()]
    ) >= 2
    if not text_ready:
        stage(8, "1A/3：正在提取文本特征与音素…")
        code, tail = run_child(
            [sys.executable, "GPT_SoVITS/prepare_datasets/1-get-text.py"],
            trainer,
            base_env,
        )
        if code != 0:
            raise StudioError(classify_failure(tail, "1A 文本与特征提取失败。"))
        part = log_dir / "2-name2text-0.txt"
        if not part.is_file():
            raise StudioError("1A 文本与特征提取没有产生结果文件。")
        lines = [line for line in part.read_text(encoding="utf-8", errors="replace").splitlines()
                 if line.strip()]
        if len(lines) < 2:
            raise StudioError("1A 文本与特征提取结果为空，请检查训练数据文本。")
        text_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
        part.unlink(missing_ok=True)
    else:
        log_line("1A 文本特征已存在，跳过重复提取。")
    stage(38, "1A 完成，1B/3：正在提取 HuBERT 特征与 32 kHz 音频…")
    code, tail = run_child(
        [sys.executable, "GPT_SoVITS/prepare_datasets/2-get-hubert-wav32k.py"],
        trainer,
        base_env,
    )
    if code != 0:
        raise StudioError(classify_failure(tail, "1B HuBERT 特征提取失败。"))
    hubert_dir = log_dir / "4-cnhubert"
    if not hubert_dir.is_dir() or not any(hubert_dir.glob("*.pt")):
        raise StudioError("1B HuBERT 特征提取没有产生结果，请检查数据与显卡。")
    stage(70, "1B 完成，1C/3：正在提取 v3 语义 Token…")
    semantic_path = log_dir / "6-name2semantic.tsv"
    semantic_ready = semantic_path.is_file() and semantic_path.stat().st_size >= 31
    if not semantic_ready:
        code, tail = run_child(
            [sys.executable, "GPT_SoVITS/prepare_datasets/3-get-semantic.py"],
            trainer,
            base_env,
        )
        if code != 0:
            raise StudioError(classify_failure(tail, "1C 语义 Token 提取失败。"))
        part = log_dir / "6-name2semantic-0.tsv"
        if not part.is_file():
            raise StudioError("1C 语义 Token 提取没有产生结果文件。")
        lines = [line for line in part.read_text(encoding="utf-8", errors="replace").splitlines()
                 if line.strip()]
        if len(lines) < 2:
            raise StudioError("1C 语义 Token 提取结果为空。")
        semantic_path.write_text(
            "item_name\tsemantic_audio\n" + "\n".join(lines) + "\n", encoding="utf-8"
        )
        part.unlink(missing_ok=True)
    else:
        log_line("1C 语义 Token 已存在，跳过重复提取。")
    stage(100, "训练集格式化完成：文本、HuBERT 与语义 Token 已全部就绪。")


def ensure_training_worker_control(trainer: Path) -> None:
    """Let the low-memory profile disable the hard-coded six DataLoader workers."""
    source = trainer / "GPT_SoVITS/s2_train_v3_lora.py"
    if not source.is_file():
        raise StudioError("GPT-SoVITS 缺少 s2_train_v3_lora.py。")
    text = source.read_text(encoding="utf-8")
    if "STUDYCOMPANION_NUM_WORKERS" in text:
        return
    original = (
        "    train_loader = DataLoader(\n"
        "        train_dataset,\n"
        "        num_workers=6,\n"
        "        shuffle=False,\n"
        "        pin_memory=True,\n"
        "        collate_fn=collate_fn,\n"
        "        batch_sampler=train_sampler,\n"
        "        persistent_workers=True,\n"
        "        prefetch_factor=4,\n"
        "    )"
    )
    replacement = (
        "    study_workers=int(os.environ.get('STUDYCOMPANION_NUM_WORKERS','6'))\n"
        "    train_loader = DataLoader(\n"
        "        train_dataset,\n"
        "        num_workers=study_workers,\n"
        "        shuffle=False,\n"
        "        pin_memory=True,\n"
        "        collate_fn=collate_fn,\n"
        "        batch_sampler=train_sampler,\n"
        "        persistent_workers=study_workers>0,\n"
        "        prefetch_factor=(4 if study_workers>0 else None),\n"
        "    )"
    )
    if original not in text:
        log_line("未找到预期的 DataLoader 代码块，将保留官方默认预取设置。")
        return
    backup_root = trainer / "studycompanion-backups/training-pre-low-vram"
    backup_once(source, backup_root, trainer)
    copy_atomic_text(source, text.replace(original, replacement, 1))


def copy_atomic_text(path: Path, text: str) -> None:
    temporary = path.with_name(path.name + ".tmp")
    temporary.write_text(text, encoding="utf-8")
    os.replace(temporary, path)


def load_json(path: Path) -> dict:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except Exception as error:
        raise StudioError(f"配置文件无法读取：{path.name} ({error})") from error


def validate_formatted_dataset(log_dir: Path) -> None:
    text = log_dir / "2-name2text.txt"
    semantic = log_dir / "6-name2semantic.tsv"
    hubert = log_dir / "4-cnhubert"
    if not text.is_file() or not semantic.is_file() or not hubert.is_dir():
        raise StudioError("训练集尚未格式化，请先点击「生成训练集（1A/1B/1C）」。")
    if semantic.stat().st_size < 31:
        raise StudioError("语义 Token 文件为空，请重新生成训练集。")


def train_sovits(
    trainer: Path,
    character: str,
    batch_size: int,
    epochs: int,
    lora_rank: int,
    save_every: int,
    grad_checkpoint: bool,
    low_vram: bool,
) -> None:
    experiment, _, log_dir = dataset_paths(trainer, character)
    validate_formatted_dataset(log_dir)
    ensure_training_worker_control(trainer)
    config = load_json(trainer / "GPT_SoVITS/configs/s2.json")
    experiment_dir = (trainer / "logs" / experiment).resolve()
    experiment_dir.mkdir(parents=True, exist_ok=True)
    (trainer / "SoVITS_weights_v3").mkdir(parents=True, exist_ok=True)
    config["train"]["batch_size"] = max(1, batch_size)
    config["train"]["epochs"] = max(1, epochs)
    config["train"]["text_low_lr_rate"] = 0.4
    config["train"]["pretrained_s2G"] = V3_SOVITS_BASE
    config["train"]["pretrained_s2D"] = V3_SOVITS_BASE.replace("s2G", "s2D")
    config["train"]["if_save_latest"] = True
    config["train"]["if_save_every_weights"] = True
    config["train"]["save_every_epoch"] = max(1, save_every)
    config["train"]["gpu_numbers"] = "0"
    config["train"]["grad_ckpt"] = bool(grad_checkpoint or low_vram)
    config["train"]["lora_rank"] = max(1, lora_rank)
    config["train"]["fp16_run"] = True
    config["model"]["version"] = "v3"
    config["data"]["exp_dir"] = str(experiment_dir)
    config["s2_ckpt_dir"] = str(experiment_dir)
    config["save_weight_dir"] = "SoVITS_weights_v3"
    config["name"] = experiment
    config["version"] = "v3"
    temporary = trainer / "TEMP" / "studycompanion_s2.json"
    write_json_atomic(temporary, config)
    environment = {
        "STUDYCOMPANION_NUM_WORKERS": "0" if low_vram else "6",
        "PYTORCH_CUDA_ALLOC_CONF": "max_split_size_mb:128",
    }
    stage(8, f"SoVITS v3 LoRA 训练准备开始：batch {batch_size}，{epochs} 轮，LoRA 秩 {lora_rank}。")
    code, tail = run_child(
        [sys.executable, "GPT_SoVITS/s2_train_v3_lora.py", "--config", str(temporary)],
        trainer,
        environment,
        progress_range=(8, 96),
        progress_pattern=r"(?:====>\s*Epoch:|start training from epoch)\s*(\d+)",
        total_for_progress=epochs,
    )
    if code != 0:
        raise StudioError(classify_failure(tail, "SoVITS v3 LoRA 训练失败，请查看上方日志。"))
    weights = sorted(
        (trainer / "SoVITS_weights_v3").glob(f"{experiment}_*.pth"),
        key=lambda item: item.stat().st_mtime,
        reverse=True,
    )
    if not weights:
        raise StudioError("SoVITS 训练已结束，但没有在 SoVITS_weights_v3 找到权重文件。")
    stage(100, f"SoVITS v3 LoRA 训练完成，已生成 {weights[0].name}。")


def train_gpt(
    trainer: Path,
    character: str,
    batch_size: int,
    epochs: int,
    save_every: int,
    low_vram: bool,
) -> None:
    import yaml

    experiment, _, log_dir = dataset_paths(trainer, character)
    validate_formatted_dataset(log_dir)
    config_path = trainer / "GPT_SoVITS/configs/s1longer-v2.yaml"
    try:
        config = yaml.safe_load(config_path.read_text(encoding="utf-8")) or {}
    except Exception as error:
        raise StudioError(f"无法读取 GPT 训练配置：{error}") from error
    experiment_dir = (trainer / "logs" / experiment).resolve()
    experiment_dir.mkdir(parents=True, exist_ok=True)
    (experiment_dir / "logs_s1_v3").mkdir(parents=True, exist_ok=True)
    (trainer / "GPT_weights_v3").mkdir(parents=True, exist_ok=True)
    config["train"]["batch_size"] = max(1, batch_size)
    config["train"]["epochs"] = max(1, epochs)
    config["train"]["save_every_n_epoch"] = max(1, save_every)
    config["train"]["if_save_every_weights"] = True
    config["train"]["if_save_latest"] = True
    config["train"]["if_dpo"] = False
    config["train"]["precision"] = "16-mixed"
    config["train"]["half_weights_save_dir"] = "GPT_weights_v3"
    config["train"]["exp_name"] = experiment
    config["pretrained_s1"] = V3_GPT_BASE
    config["train_semantic_path"] = str((log_dir / "6-name2semantic.tsv").resolve())
    config["train_phoneme_path"] = str((log_dir / "2-name2text.txt").resolve())
    config["output_dir"] = str((experiment_dir / "logs_s1_v3").resolve())
    config.setdefault("data", {})["num_workers"] = 0 if low_vram else 2
    temporary = trainer / "TEMP" / "studycompanion_s1.yaml"
    write_yaml_atomic(temporary, config)
    environment = {
        "hz": "25hz",
        "PYTORCH_CUDA_ALLOC_CONF": "max_split_size_mb:128",
    }
    stage(8, f"GPT 训练准备开始：batch {batch_size}，{epochs} 轮，每 {save_every} 轮保存。")
    code, tail = run_child(
        [sys.executable, "GPT_SoVITS/s1_train.py", "--config_file", str(temporary)],
        trainer,
        environment,
        progress_range=(8, 96),
        progress_pattern=r"Epoch\s+(\d+)",
        total_for_progress=epochs,
    )
    if code != 0:
        raise StudioError(classify_failure(tail, "GPT 训练失败，请查看上方日志。"))
    weights = sorted(
        (trainer / "GPT_weights_v3").glob(f"{experiment}-*.ckpt"),
        key=lambda item: item.stat().st_mtime,
        reverse=True,
    )
    if not weights:
        raise StudioError("GPT 训练已结束，但没有在 GPT_weights_v3 找到权重文件。")
    stage(100, f"GPT 训练完成，已生成 {weights[0].name}。")


def default_inference_config() -> dict:
    return {
        "v1": {
            "bert_base_path": "GPT_SoVITS/pretrained_models/chinese-roberta-wwm-ext-large",
            "cnhuhbert_base_path": "GPT_SoVITS/pretrained_models/chinese-hubert-base",
            "device": "cuda",
            "is_half": True,
            "t2s_weights_path": "GPT_SoVITS/pretrained_models/s1bert25hz-2kh-longer-epoch=68e-step=50232.ckpt",
            "version": "v1",
            "vits_weights_path": "GPT_SoVITS/pretrained_models/s2G488k.pth",
        },
        "v2": {
            "bert_base_path": "GPT_SoVITS/pretrained_models/chinese-roberta-wwm-ext-large",
            "cnhuhbert_base_path": "GPT_SoVITS/pretrained_models/chinese-hubert-base",
            "device": "cuda",
            "is_half": True,
            "t2s_weights_path": V2_GPT_BASE,
            "version": "v2",
            "vits_weights_path": V2_SOVITS_BASE,
        },
        "v3": {
            "bert_base_path": "GPT_SoVITS/pretrained_models/chinese-roberta-wwm-ext-large",
            "cnhuhbert_base_path": "GPT_SoVITS/pretrained_models/chinese-hubert-base",
            "device": "cuda",
            "is_half": True,
            "t2s_weights_path": V3_GPT_BASE,
            "version": "v3",
            "vits_weights_path": V3_SOVITS_BASE,
        },
    }


def validate_weight_file(trainer: Path, directory_name: str, value: str) -> tuple[Path, str]:
    directory = (trainer / directory_name).resolve()
    candidate = Path(value)
    if not candidate.is_absolute():
        candidate = directory / candidate
    try:
        resolved = candidate.resolve()
        relative = resolved.relative_to(directory)
    except (OSError, ValueError) as error:
        raise StudioError(f"所选权重不在 {directory_name} 目录中。") from error
    if not resolved.is_file() or len(relative.parts) != 1:
        raise StudioError(f"权重文件不存在：{value}")
    return resolved, f"{directory_name}/{resolved.name}"


def apply_weights(
    trainer: Path,
    character: str,
    mode: str,
    gpt_weight: str,
    sovits_weight: str,
) -> None:
    ensure_inference_compatibility(trainer)
    import yaml

    config_path = trainer / "GPT_SoVITS/configs/tts_infer.yaml"
    try:
        existing = yaml.safe_load(config_path.read_text(encoding="utf-8")) or {}
    except Exception as error:
        raise StudioError(f"推理配置无法读取：{error}") from error
    current_custom = existing.get("custom") if isinstance(existing.get("custom"), dict) else {}
    full = default_inference_config()
    for section in ("v1", "v2", "v3"):
        if isinstance(existing.get(section), dict):
            full[section].update(existing[section])
    custom = dict(full["v2"])
    for key in ("device", "is_half", "bert_base_path", "cnhuhbert_base_path"):
        if key in current_custom:
            custom[key] = current_custom[key]
    display_gpt = ""
    display_sovits = ""
    if mode == "v3":
        _, gpt_relative = validate_weight_file(trainer, "GPT_weights_v3", gpt_weight)
        _, sovits_relative = validate_weight_file(trainer, "SoVITS_weights_v3", sovits_weight)
        custom.update(
            {
                "version": "v3",
                "t2s_weights_path": gpt_relative,
                "vits_weights_path": sovits_relative,
            }
        )
        display_gpt = Path(gpt_relative).name
        display_sovits = Path(sovits_relative).name
        status = f"已选择训练权重：{display_gpt} + {display_sovits}"
        active_mode = "trained-v3"
    elif mode == "zero-shot":
        custom.update(
            {
                "version": "v2",
                "t2s_weights_path": V2_GPT_BASE,
                "vits_weights_path": V2_SOVITS_BASE,
            }
        )
        status = "已恢复零样本底模（GPT + SoVITS v2）"
        active_mode = "zero-shot"
    elif mode == "base-v3":
        custom.update(
            {
                "version": "v3",
                "t2s_weights_path": V3_GPT_BASE,
                "vits_weights_path": V3_SOVITS_BASE,
            }
        )
        status = "已选择 GPT-SoVITS v3 底模"
        active_mode = "v3-base"
    else:
        raise StudioError(f"不支持的权重模式：{mode}")
    stage(35, "正在备份并写入 GPT-SoVITS 推理权重配置…")
    backup_root = trainer / "studycompanion-backups/inference-configs"
    backup_once(config_path, backup_root, trainer)
    full["custom"] = custom
    write_yaml_atomic(config_path, full)
    write_json_atomic(
        trainer / "studycompanion-active-weights.json",
        {
            "schema": 1,
            "character": character,
            "mode": active_mode,
            "version": custom.get("version"),
            "gpt": display_gpt,
            "sovits": display_sovits,
            "status": status,
            "updatedAt": datetime.now(timezone.utc).isoformat(),
        },
    )
    stage(55, status)


def run_action(args: argparse.Namespace) -> int:
    trainer = Path(args.trainer_dir).resolve()
    if not trainer.is_dir():
        raise StudioError(f"GPT-SoVITS 训练目录不存在：{trainer}")
    character = args.character.strip().lower()
    if not re.fullmatch(r"[a-z0-9-]+", character):
        raise StudioError("角色 ID 格式不正确。")
    if args.action == "ensure-inference":
        ensure_inference_compatibility(trainer)
    elif args.action == "apply-weights":
        apply_weights(
            trainer,
            character,
            args.weight_mode,
            args.gpt_weight or "",
            args.sovits_weight or "",
        )
    elif args.action == "prepare":
        prepare_dataset(trainer, character)
    elif args.action == "format":
        format_dataset(trainer, character)
    elif args.action == "sovits":
        train_sovits(
            trainer,
            character,
            args.batch_size,
            args.epochs,
            args.lora_rank,
            args.save_every,
            args.grad_checkpoint,
            args.low_vram,
        )
    elif args.action == "gpt":
        train_gpt(
            trainer,
            character,
            args.gpt_batch_size,
            args.gpt_epochs,
            args.gpt_save_every,
            args.low_vram,
        )
    elif args.action == "all":
        emit("stage", "第 1/4 步：准备角色训练数据…", progress=0, reset=True)
        prepare_dataset(trainer, character)
        emit("stage", "第 2/4 步：生成训练集（1A/1B/1C）…", progress=0, reset=True)
        format_dataset(trainer, character)
        emit("stage", "第 3/4 步：训练 SoVITS v3 LoRA…", progress=0, reset=True)
        train_sovits(
            trainer,
            character,
            args.batch_size,
            args.epochs,
            args.lora_rank,
            args.save_every,
            args.grad_checkpoint,
            args.low_vram,
        )
        emit("stage", "第 4/4 步：训练 GPT…", progress=0, reset=True)
        train_gpt(
            trainer,
            character,
            args.gpt_batch_size,
            args.gpt_epochs,
            args.gpt_save_every,
            args.low_vram,
        )
        stage(100, "GPT-SoVITS v3 全流程完成：数据集、SoVITS LoRA 与 GPT 权重均已生成。")
    else:
        raise StudioError(f"不支持的训练动作：{args.action}")
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--trainer-dir", required=True)
    parser.add_argument("--character", required=True)
    parser.add_argument(
        "--action",
        required=True,
        choices=(
            "ensure-inference",
            "prepare",
            "format",
            "sovits",
            "gpt",
            "all",
            "apply-weights",
        ),
    )
    parser.add_argument("--batch-size", type=int, default=1)
    parser.add_argument("--epochs", type=int, default=2)
    parser.add_argument("--lora-rank", type=int, default=16)
    parser.add_argument("--save-every", type=int, default=1)
    parser.add_argument("--gpt-batch-size", type=int, default=1)
    parser.add_argument("--gpt-epochs", type=int, default=6)
    parser.add_argument("--gpt-save-every", type=int, default=1)
    parser.add_argument("--grad-checkpoint", action="store_true")
    parser.add_argument("--low-vram", action="store_true")
    parser.add_argument("--weight-mode", choices=("v3", "zero-shot", "base-v3"), default="v3")
    parser.add_argument("--gpt-weight", default="")
    parser.add_argument("--sovits-weight", default="")
    return parser


def main() -> int:
    configure_stdio()
    args = build_parser().parse_args()
    try:
        return run_action(args)
    except StudioError as error:
        emit("error", str(error))
        return 2
    except KeyboardInterrupt:
        emit("error", "训练已取消。已生成的检查点和权重会保留。")
        return 130
    except Exception as error:  # unexpected trainer failure, keep diagnostics visible
        import traceback

        detail = traceback.format_exc()
        for line in detail.strip().splitlines()[-14:]:
            log_line(line)
        emit("error", f"GPT-SoVITS 训练流程异常：{error}")
        return 3


if __name__ == "__main__":
    raise SystemExit(main())
