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
    local mainData={}
    local backupData={}
    local function makeStore(data)
     return {
      GetAsync=function(_,key) return data[key] end,
      SetAsync=function(_,key,value) data[key]=value end,
      UpdateAsync=function(_,key,fn)
       local result=fn(data[key])
       if result~=nil then data[key]=result end
       return result
      end,
     }
    end
    local mainStore=makeStore(mainData)
    local backupStore=makeStore(backupData)
    local services={
     DataStoreService={GetDataStore=function(_,name)
      return if name:match("_backup$") then backupStore else mainStore
     end},
     HttpService={GenerateGUID=function() return "guid" end},
     RunService={IsStudio=function() return true end},
    }
    game={JobId="job",GetService=function(_,name) return services[name] end}
    task={wait=function() end}
    warn=function() end
    local function player(id) return {UserId=id,Parent=true} end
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

    local pr1,err1=P.Load(player(101),false)
    assert(pr1 and not err1 and pr1.Data.Cash==0)
    pr1.Data.Cash=999
    assert(P.Save(pr1,false))
    assert(mainData["User_101"].Data.Cash==999)
    assert(mainData["User_101"].Lock~=nil)

    mainData["User_102"]={Data="corrupt"}
    backupData["User_102"]=P.New()
    backupData["User_102"].Cash=777
    local pr2,err2=P.Load(player(102),false)
    assert(pr2 and pr2.Recovered==true and pr2.Data.Cash==777)
    assert(mainData["User_102"].Data.Cash==777)

    backupData["User_103"]=P.New()
    backupData["User_103"].Cash=321
    local pr3=P.Load(player(103),false)
    assert(pr3 and pr3.Recovered==true and pr3.Data.Cash==321)

    local pr4,err4=P.Load(player(104),false)
    assert(pr4 and not pr4.Recovered and pr4.Data.Cash==0)
    pr4.Data.Cash=555
    assert(P.Save(pr4,true))
    assert(mainData["User_104"].Lock==nil)
    assert(mainData["User_104"].Data.Cash==555)
    assert(backupData["User_104"].Cash==555)

    mainData["User_105"]={Data=P.New(),Lock={Id="other",Until=os.time()+100,Heartbeat=os.time()}}
    local pr5,err5=P.Load(player(105),false)
    assert(pr5==nil and type(err5)=="string")

    local staleData=P.New()
    staleData.Cash=42
    mainData["User_106"]={Data=staleData,Lock={Id="other",Until=os.time()+100,Heartbeat=os.time()-151}}
    local pr6=P.Load(player(106),false)
    assert(pr6 and pr6.Data.Cash==42)
    assert(mainData["User_106"].Lock.Id~="other")
    print("ProfileStore runtime: OK")
    """
)


@unittest.skipUnless(LUAU_PATH, "luau não encontrado; defina LUAU_EXE")
class ProfileStoreRuntimeTests(unittest.TestCase):
    def test_save_load_and_migration(self):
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
