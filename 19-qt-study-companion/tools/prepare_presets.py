"""Build the local desktop-pet catalog from unpacked PMX model packages."""

import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import shutil
import sys

from prepare_avatar import prepare


def preset_models(source):
    models = [path for path in sorted(source.rglob("*.pmx"))
              if not path.stem.startswith(("武器", "伞", "技能", "鸟"))
              and "无碰撞" not in path.stem and path.stem != "德蕾琪娜"]
    return [(f"preset-{index:02}", path) for index, path in enumerate(models, 1)
            if "爱芮_机器人" not in path.parts and "爱芮_机器人" not in path.stem]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("balsam", type=Path)
    args = parser.parse_args()
    source, output, balsam = args.source.resolve(), args.output.resolve(), args.balsam.resolve()
    output.mkdir(parents=True, exist_ok=True)
    def build(entry):
        preset_id, pmx = entry
        name = pmx.stem.strip()
        if "仪玄皮肤" in pmx.parts:
            name = "仪玄 · 皮肤"
        elif "南宫羽_狂想缪斯" in pmx.parts:
            name = "南宫羽 · 狂想缪斯"
        elif "爱芮_人形" in pmx.parts:
            name = "爱芮 · 人形"
        elif name == "诺姆1":
            name = "诺姆"
        try:
            with TemporaryDirectory(prefix="preset-", dir=output) as directory:
                stage = Path(directory)
                prepare(pmx, balsam, stage)
                shutil.copytree(stage, output / preset_id, dirs_exist_ok=True)
        except Exception as error:
            print(f"[failed] {pmx.relative_to(source)}: {type(error).__name__}: {error}", file=sys.stderr, flush=True)
            return None
        print(f"[ready] {name}", flush=True)
        return {"id": preset_id, "name": name}

    entries_to_build = preset_models(source)
    with ThreadPoolExecutor(max_workers=4) as executor:
        entries = list(executor.map(build, entries_to_build))
    catalog = [entry for entry in entries if entry is not None]
    (output / "presets.json").write_text(json.dumps(catalog, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"{len(catalog)}/{len(entries_to_build)} presets generated.")
    return 0 if all(entries) else 1


if __name__ == "__main__":
    sys.exit(main())
