from pathlib import Path
import json
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "src"
INSTALLER = ROOT / "InstallDiamondGame.luau"

SHARED_MODULES = [
    "Config",
    "DiamondGenerator",
    "ToolModels",
    "ConverterModels",
    "MachineModels",
    "WorldFactory",
    "LobbyFactory",
    "MuseumFactory",
    "Atrium",
    "Economy",
    "UI",
    "DiamondLore",
    "StoryAvatar",
    "DiamondOpening",
    "WorkshopVisuals",
    "MarketCatalog",
    "PolishFeedback",
    "ArtLibrary",
]
SERVER_MODULES = ["ProfileStore", "PlaceTravel", "MuseumStore", "DiamondService"]
SCRIPTS = ["Client.client", "Server.server"]
PACKAGED = SHARED_MODULES + SERVER_MODULES + SCRIPTS
INSTALL_WORLD = "InstallWorld"

JSON_FILES = [
    ROOT / "validation.json",
    ROOT / "reference_analysis" / "index.json",
    ROOT / "reference_analysis" / "complete" / "manifest.json",
    ROOT / "reference_analysis" / "complete" / "review_journal.json",
    ROOT / "art3d" / "exports" / "ids_roblox.json",
    ROOT / "art3d" / "exports" / "manifesto.json",
]


class PackagingTests(unittest.TestCase):
    def test_installer_is_current(self):
        before = INSTALLER.read_bytes()
        subprocess.run(
            [sys.executable, "package_game.py"],
            cwd=ROOT,
            check=True,
            capture_output=True,
        )
        self.assertEqual(
            before,
            INSTALLER.read_bytes(),
            "InstallDiamondGame.luau está desatualizado; rode `python package_game.py`.",
        )

    def test_all_source_files_are_accounted_for(self):
        declared = set(PACKAGED + [INSTALL_WORLD])
        actual = {path.stem for path in SRC.glob("*.luau")}
        self.assertEqual(
            actual - declared,
            set(),
            "Há arquivos em src/ que não entram no installer nem no InstallWorld.",
        )

    def test_expected_sources_exist(self):
        for name in PACKAGED + [INSTALL_WORLD]:
            with self.subTest(name=name):
                self.assertTrue((SRC / f"{name}.luau").is_file())

    def test_installer_contains_every_module(self):
        text = INSTALLER.read_text(encoding="utf-8")
        for name in SHARED_MODULES:
            with self.subTest(name=name):
                self.assertIn(f'ensure("ReplicatedStorage.DiamondGame.{name}"', text)
        for name in SERVER_MODULES:
            with self.subTest(name=name):
                self.assertIn(f'ensure("ServerScriptService.{name}"', text)
        self.assertIn('ensure("ReplicatedStorage.DiamondGame.DiamondClient"', text)
        self.assertIn('ensure("ServerScriptService.DiamondServer"', text)
        self.assertIn("DIAMANTE instalado.", text)

    def test_installer_keeps_client_run_context(self):
        text = INSTALLER.read_text(encoding="utf-8")
        self.assertIn("s.RunContext=Enum.RunContext.Client", text)
        self.assertIn("s.Enabled=false", text)

    def test_json_files_parse(self):
        for path in JSON_FILES:
            with self.subTest(path=path.relative_to(ROOT)):
                json.loads(path.read_text(encoding="utf-8-sig"))

    def test_media_stays_out_of_git(self):
        ignore = (ROOT / ".gitignore").read_text(encoding="utf-8")
        for pattern in ("*.mp4", "reference_analysis/*", "backups/"):
            with self.subTest(pattern=pattern):
                self.assertIn(pattern, ignore)

    def test_no_media_is_tracked(self):
        result = subprocess.run(
            ["git", "ls-files"],
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )
        tracked = result.stdout.splitlines()
        offenders = [
            path
            for path in tracked
            if path.lower().endswith(".mp4")
            or (path.startswith("reference_analysis/") and not path.endswith(".json"))
        ]
        self.assertEqual(offenders, [], "Mídia de referência não deve ser versionada.")


if __name__ == "__main__":
    unittest.main()
