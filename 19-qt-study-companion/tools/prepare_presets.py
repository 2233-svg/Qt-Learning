"""Build the local desktop-pet catalog from unpacked PMX model packages."""

import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import shutil
import sys

from prepare_avatar import prepare
from refine_avatar_looks import apply_preset_look


# Catalog ids are persisted in user settings. Keep the gaps left by retired
# wing variants and the excluded robot model so regeneration cannot silently
# repoint an existing selection to a different character.
PRESET_IDS = {
    "01/蕾米埃尔-泳装/蕾米埃尔-泳装.pmx": "preset-02",
    "01/蕾米埃尔-白/蕾米埃尔-白.pmx": "preset-03",
    "01/蕾米埃尔-黑/蕾米埃尔·黑.pmx": "preset-05",
    "02/橘福福.pmx": "preset-07",
    "03/薇薇安.pmx": "preset-08",
    "04/仪玄/仪玄.pmx": "preset-09",
    "04/仪玄皮肤/仪玄.pmx": "preset-10",
    "05/南宫羽/南宫羽.pmx": "preset-11",
    "05/南宫羽_狂想缪斯/南宫羽.pmx": "preset-12",
    "06/扳机.pmx": "preset-13",
    "07/德蕾琪娜皮肤/德蕾琪娜皮肤/德蕾琪娜皮肤.pmx": "preset-14",
    "07/林德薇恩/林德薇恩/林德薇恩.pmx": "preset-15",
    "07/林德薇恩皮肤/林德薇恩皮肤/林德薇恩皮肤.pmx": "preset-16",
    "07/艾尔妲/艾尔妲/艾尔妲.pmx": "preset-17",
    "07/艾尔妲皮肤/艾尔妲皮肤/艾尔妲皮肤.pmx": "preset-18",
    "08/柏妮思.pmx": "preset-19",
    "09/柚叶泳装.pmx": "preset-20",
    "10/爱丽丝.pmx": "preset-21",
    "11/爱芮_人形/爱芮.pmx": "preset-22",
    "12/艾莲.pmx": "preset-24",
    "13/诺姆1.pmx": "preset-25",
    "15/克拉蕾.pmx": "preset-27",
}


def preset_models(source):
    # The pack also ships the same costumes with decorative wings. Several of
    # those PMX files only change bones or collision meshes while retaining the
    # same character, which made the character picker show duplicate outfits.
    # Qingyi was removed from the app, so her source file stays excluded even
    # if the original pack is unpacked again.
    models = []
    for path in sorted(source.rglob("*.pmx")):
        if (path.stem.startswith(("武器", "伞", "技能", "鸟"))
                or "无碰撞" in path.stem or "带大翅膀" in path.stem
                or path.stem in {"德蕾琪娜", "青衣"} or "爱芮_机器人" in path.parts):
            continue
        key = path.relative_to(source).as_posix()
        if key not in PRESET_IDS:
            raise KeyError(f"Preset id is missing for {key}")
        models.append((PRESET_IDS[key], path))
    return models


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
                destination = output / preset_id
                if destination.exists():
                    shutil.rmtree(destination)
                shutil.copytree(stage, destination)
                apply_preset_look(destination, preset_id)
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
