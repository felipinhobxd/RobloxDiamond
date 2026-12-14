from pathlib import Path
import sys
import json

ROOT = Path(__file__).resolve().parents[1]

FILES = [
    ROOT / "validation.json",
    ROOT / "reference_analysis" / "index.json",
    ROOT / "reference_analysis" / "complete" / "manifest.json",
    ROOT / "reference_analysis" / "complete" / "review_journal.json",
    ROOT / "art3d" / "exports" / "ids_roblox.json",
    ROOT / "art3d" / "exports" / "manifesto.json",
]


def main():
    errors = []
    for path in FILES:
        if not path.is_file():
            errors.append(f"ausente: {path.relative_to(ROOT)}")
            continue
        try:
            json.loads(path.read_text(encoding="utf-8-sig"))
        except Exception as exc:
            errors.append(f"JSON inválido em {path.relative_to(ROOT)}: {exc}")
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1
    print(f"{len(FILES)} JSONs válidos")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
