"""Generate the Studio command that installs the Blender imports into the game."""
import json
from pathlib import Path


ART = Path(__file__).resolve().parent
SRC = ART.parent / "src"
MODULES = {"ArtLibrary": "ReplicatedStorage", "ToolModels": "ReplicatedStorage",
           "ConverterModels": "ReplicatedStorage", "WorldFactory": "ReplicatedStorage",
           "MuseumFactory": "ReplicatedStorage", "WorkshopVisuals": "ReplicatedStorage",
           "DiamondService": "ServerScriptService"}


def bracket(value):
    assert "]====]" not in value
    return f"[====[{value}]====]"


def generate():
    data = json.loads((ART / "exports" / "manifesto.json").read_text(encoding="utf-8"))
    metadata = json.dumps(data, ensure_ascii=False, separators=(",", ":"))
    source = ["-- Execute no modo de edicao apos importar o GLB no Workspace.",
              'local manifest=game:GetService("HttpService"):JSONDecode(' + bracket(metadata) + ")",
              "local sources={"]
    for name, service in MODULES.items():
        code = (SRC / f"{name}.luau").read_text(encoding="utf-8-sig")
        source.append(f' {name}={{Service="{service}",Source={bracket(code)}}},')
    source.append("}")
    source.append((ART / "studio_install.luau").read_text(encoding="utf-8"))
    (ART / "AplicarModelos.luau").write_text("\n".join(source), encoding="utf-8")


if __name__ == "__main__":
    generate()
