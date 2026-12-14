from pathlib import Path
import os
import re
import shutil
import subprocess
import tempfile
import textwrap
import unittest

ROOT = Path(__file__).resolve().parents[1]
LUAU = os.environ.get("LUAU_EXE", "luau")
LUAU_PATH = shutil.which(LUAU) or (LUAU if Path(LUAU).is_file() else None)

PRELUDE = textwrap.dedent(
    """
    local fakeStore={}
    local services={
     DataStoreService={GetDataStore=function() return fakeStore end},
     HttpService={GenerateGUID=function() return "guid" end},
     RunService={IsStudio=function() return true end},
    }
    game={JobId="job",GetService=function(_,name) return services[name] end}
    """
)

ASSERTIONS = textwrap.dedent(
    """
    local base=P.New()
    base.Cash=123
    base.OwnedSkins={["1"]=true,["7"]=true}
    base.Machines={["1"]=true,["2"]=true}
    local copy=P.Copy(base)
    assert(copy.Cash==123)
    assert(copy.OwnedSkins["1"] and copy.OwnedSkins["7"])
    assert(copy.Machines["1"] and copy.Machines["2"])
    local v1={Version=1,Tool=3,ToolLevel=2,Area=2,Class=3,
     Machines={["1"]=true},Upgrades={1,2,3,4},Progress=10,TotalConverted=5}
    local migrated=P.Migrate(v1)
    assert(migrated.Version==2)
    assert(migrated.Tool==3 and migrated.ToolLevel==2 and migrated.Area==2)
    assert(migrated.Class==4)
    assert(migrated.Run.Progress==10 and migrated.Run.Built==true)
    assert(migrated.Upgrades[1]==2 and migrated.Upgrades[4]==6)
    local partial={Version=2}
    local fixed=P.Migrate(partial)
    assert(fixed.Cash==0 and fixed.Tool==1 and fixed.Area==1)
    print("ProfileStore runtime: OK")
    """
)


@unittest.skipUnless(LUAU_PATH, "luau não encontrado; defina LUAU_EXE")
class ProfileStoreRuntimeTests(unittest.TestCase):
    def test_copy_and_migrate(self):
        source = (ROOT / "src" / "ProfileStore.luau").read_text(encoding="utf-8-sig")
        source = re.sub(r"\nreturn P\s*$", "", source)
        script = PRELUDE + "\n" + source + "\n" + ASSERTIONS

        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "profile_store_runtime.luau"
            path.write_text(script, encoding="utf-8")
            result = subprocess.run(
                [LUAU_PATH, str(path)],
                capture_output=True,
                text=True,
            )
        self.assertEqual(
            result.returncode,
            0,
            result.stdout + result.stderr,
        )
        self.assertIn("ProfileStore runtime: OK", result.stdout)


if __name__ == "__main__":
    unittest.main()
