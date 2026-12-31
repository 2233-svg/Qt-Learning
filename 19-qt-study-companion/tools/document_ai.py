"""Local OCR, PDF layout and BGE reranking worker."""
import json
import math
import os
import sys
from importlib import import_module
from pathlib import Path

ROOT = Path(__file__).resolve().parent
MODELS = ROOT / "models"
RERANKER = MODELS / "bge-reranker-base"


def prepare():
    os.environ.setdefault("HF_HUB_DISABLE_XET", "1")
    os.environ.setdefault("HF_HUB_DISABLE_TELEMETRY", "1")
    os.environ.setdefault("HF_HUB_DOWNLOAD_TIMEOUT", "120")
    from huggingface_hub import snapshot_download

    for module in ("onnxruntime", "tokenizers", "docling.document_converter",
                   "rapidocr", "faster_whisper", "sounddevice", "soundfile"):
        import_module(module)
    for name, revision, files in (
        ("docling-layout-heron", "8f39ad3c0b4c58e9c2d2c84a38465abf757272d8",
         ["*.json", "*.safetensors"]),
        ("docling-layout-heron-onnx", "40bde044036bb181c130ddf6c51792187268748f",
         ["*.json", "*.onnx"]),
        ("docling-models", "fc0f2d45e2218ea24bce5045f58a389aed16dc23",
         ["config.json", "model_artifacts/tableformer/*"]),
    ):
        repository = f"docling-project/{name}"
        snapshot_download(repository, revision=revision, local_dir=MODELS / repository.replace("/", "--"),
                          allow_patterns=files + ["README.md", "LICENSE*"])
    snapshot_download("BAAI/bge-reranker-base", revision="2cfc18c9415c912f9d8155881c133215df768a70",
                      local_dir=RERANKER, allow_patterns=["tokenizer.json", "README.md", "LICENSE*"])
    for file, size in (
        (MODELS / "docling-project--docling-layout-heron/model.safetensors", 171658996),
        (MODELS / "docling-project--docling-layout-heron-onnx/model.onnx", 171220471),
        (MODELS / "docling-project--docling-models/model_artifacts/tableformer/accurate/tableformer_accurate.safetensors",
         212758388),
        (MODELS / "docling-project--docling-models/model_artifacts/tableformer/fast/tableformer_fast.safetensors",
         145453276),
        (RERANKER / "onnx/model.onnx", 1112459588),
    ):
        if not file.is_file() or file.stat().st_size != size:
            raise RuntimeError(f"Incomplete runtime model: {file.name}")
    (ROOT / ".prepared").write_text("document-ai-v2\n", encoding="utf-8")


def recognize(paths):
    from PIL import Image, ImageOps
    from rapidocr import RapidOCR
    import numpy as np

    Image.MAX_IMAGE_PIXELS = 80 * 1024 * 1024
    engine = RapidOCR(params={"Global.log_level": "error", "Global.max_side_len": 3200,
                              "EngineConfig.onnxruntime.intra_op_num_threads": 2,
                              "EngineConfig.onnxruntime.inter_op_num_threads": 1})
    def read_image(path):
        with Image.open(path) as image:
            return read_frames(image)

    def read_frames(image):
        pages = []
        count = getattr(image, "n_frames", 1)
        if count < 1 or count > 256 or (count > 1 and image.format != "TIFF"):
            raise ValueError("Unsupported number of image frames")
        for page in range(count):
            image.seek(page)
            if image.width * image.height > Image.MAX_IMAGE_PIXELS:
                raise ValueError("Image exceeds pixel limit")
            frame = ImageOps.exif_transpose(image)
            frame.thumbnail((3200, 3200))
            rgba = frame.convert("RGBA")
            background = Image.new("RGBA", rgba.size, "white")
            background.alpha_composite(rgba)
            result = engine(np.asarray(background.convert("RGB"))[:, :, ::-1].copy(), text_score=0.35)
            text = "\n".join(result.txts or ())
            if not text.strip():
                raise ValueError(f"No OCR text on image page {page + 1}")
            pages.append(text)
        return pages

    files = []
    for path in paths:
        try:
            files.append(read_image(path))
        except (OSError, ValueError):
            files.append([])
    return {"files": files}


def pdf_layout(path, numbers):
    from docling.datamodel.accelerator_options import AcceleratorDevice, AcceleratorOptions
    from docling.datamodel.base_models import ConversionStatus, InputFormat
    from docling.datamodel.pipeline_options import ThreadedPdfPipelineOptions
    from docling.document_converter import DocumentConverter, PdfFormatOption

    options = ThreadedPdfPipelineOptions(artifacts_path=MODELS, do_ocr=False,
                                        do_table_structure=True, enable_remote_services=False,
                                        accelerator_options=AcceleratorOptions(num_threads=3, device=AcceleratorDevice.CPU))
    converter = DocumentConverter(allowed_formats=[InputFormat.PDF],
                                  format_options={InputFormat.PDF: PdfFormatOption(pipeline_options=options)})
    pages = {}
    for start, end in numbers:
        result = converter.convert(path, page_range=(start, end), max_num_pages=10000,
                                   max_file_size=512 * 1024 * 1024)
        if result.status != ConversionStatus.SUCCESS:
            continue
        for number in range(start, end + 1):
            if number in result.document.pages:
                pages[number] = result.document.export_to_markdown(page_no=number)
    return {"pages": pages}


def rerank(request):
    import numpy as np
    import onnxruntime as ort
    from tokenizers import Tokenizer

    # Serve the official FlagEmbedding export using the same pair tokenizer
    # and sigmoid normalization as FlagReranker.
    tokenizer = Tokenizer.from_file(str(RERANKER / "tokenizer.json"))
    tokenizer.enable_truncation(max_length=512)
    tokenizer.enable_padding(pad_id=tokenizer.token_to_id("<pad>"), pad_token="<pad>")
    options = ort.SessionOptions()
    options.intra_op_num_threads = 3
    options.inter_op_num_threads = 1
    options.graph_optimization_level = ort.GraphOptimizationLevel.ORT_ENABLE_EXTENDED
    session = ort.InferenceSession(str(RERANKER / "onnx/model.onnx"), sess_options=options,
                                   providers=["CPUExecutionProvider"])
    inputs = [item.name for item in session.get_inputs()]
    pairs = [(request["question"], text) for text in request["passages"]]
    scores = []
    for offset in range(0, len(pairs), 4):
        batch = tokenizer.encode_batch(pairs[offset:offset + 4])
        tokens = {
            "input_ids": [item.ids for item in batch],
            "attention_mask": [item.attention_mask for item in batch],
            "token_type_ids": [item.type_ids for item in batch],
        }
        feed = {name: np.asarray(tokens[name], dtype=np.int64) for name in inputs}
        logits = session.run(None, feed)[0].reshape(-1)
        scores.extend(1.0 / (1.0 + np.exp(-np.clip(logits, -80.0, 80.0))))
    scores = [float(score) for score in scores]
    if len(scores) != len(pairs) or not all(math.isfinite(score) for score in scores):
        raise ValueError("Invalid reranking output")
    return {"scores": scores}


def main():
    mode = sys.argv[1]
    if mode == "prepare":
        prepare()
        return
    os.environ["HF_HUB_OFFLINE"] = "1"
    os.environ["HF_HUB_DISABLE_TELEMETRY"] = "1"
    os.environ["TRANSFORMERS_OFFLINE"] = "1"
    os.environ["TOKENIZERS_PARALLELISM"] = "false"
    os.environ["OMP_NUM_THREADS"] = "3"
    request = json.loads(sys.stdin.buffer.readline(512 * 1024))
    if mode == "ocr":
        result = recognize(request["paths"])
    elif mode == "layout":
        result = pdf_layout(request["path"], request["ranges"])
    elif mode == "rerank":
        result = rerank(request)
    else:
        raise ValueError("Unsupported local inference task")
    sys.stdout.buffer.write(json.dumps(result, ensure_ascii=False, allow_nan=False).encode("utf-8"))


if __name__ == "__main__":
    main()
