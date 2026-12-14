local S=require(game.ServerScriptService.DiamondService)
local P=require(game.ServerScriptService.ProfileStore)
local E=require(game.ReplicatedStorage.DiamondGame.Economy)
local C=require(game.ReplicatedStorage.DiamondGame.Config)
local p=game.Players:GetPlayers()[1] local pr=S.Profiles[p]
local checks={} local function check(name,value) assert(value,name) table.insert(checks,name) end
local function promptAt(prompt) p.Character:PivotTo(CFrame.new(prompt.Parent.Position+Vector3.new(0,3,3))) S.Offer(p,prompt) S.Purchase(p) end
local function run()
 check("original_profile_protected",S.QAOriginal~=nil)
 S.ToLobby(p) pr.Data=P.New() S.Host(p,1) local q=S.Runtime[p].Queue
 check("lobby_queue_1_player",q and q.Capacity==1 and q.ReadyAt>workspace:GetServerTimeNow())
 S.EnterWorkshop(q) local rt=S.Runtime[p] rt.IntroUntil=0 local r=rt.Run local d=pr.Data
 check("fresh_run_defaults",r.Progress==0 and r.Rate==0 and r.Speed==0 and not r.Built)
 check("base_conversion_10_to_1_5sec",E.Quote(d,r).Rate==1 and E.Quote(d,r).Duration==5)
 d.Shine=100 p.Character:PivotTo(r.Plot.Entry.CFrame*CFrame.new(0,3,0)) S.Convert(p)
 check("converter_requires_proximity_and_build",d.PendingCash==0 and d.Shine==100)
 promptAt(r.Plot.ConverterAssembly.Interaction.ProximityPrompt) check("build_converter_free",r.Built and d.Cash==0)
 S.Convert(p) check("conversion_reserves_shine",d.Shine==0 and d.PendingCash==10 and d.Cash==0)
 S.Convert(p) check("cannot_collect_early",d.Cash==0 and d.PendingCash==10)
 task.wait(5.25) check("cash_waits_for_collection",d.Cash==0 and d.PendingCash==10)
 S.Convert(p) check("collect_after_five_seconds",d.Cash==10 and d.PendingCash==0)
 d.Cash=1e13
 for i=1,4 do local before=d.Cash promptAt(r.Plot["RateUpgrade"..i].Base.ProximityPrompt) check("rate_upgrade_"..i,r.Rate==i and d.Cash==before-C.Rates[i].Cost) end
 for i=1,4 do promptAt(r.Plot["SpeedUpgrade"..i].Base.ProximityPrompt) check("speed_"..tostring(5-i).."_seconds",r.Speed==i and E.Quote(d,r).Duration==5-i) end
 d.Shine=100 p.Character:PivotTo(r.Plot.Converter.CFrame*CFrame.new(0,0,4)) local before=d.Cash S.Convert(p)
 check("maximum_10_to_5_1sec",d.PendingCash==50 and rt.SellDuration==1)
 task.wait(1.2) check("max_still_needs_collection",d.Cash==before) S.Convert(p) check("max_collect",d.Cash==before+50)
 for i=2,5 do promptAt(r.Plot["Gate"..i].ProximityPrompt) check("room_"..i,r.Areas[tostring(i)]==true and not r.Plot["Gate"..i].CanCollide) end
 for i=2,#C.Tools do promptAt(r.Plot["ToolStand"..i].Interaction.ProximityPrompt) check("distinct_tool_"..i,d.Tool==i and d.OwnedTools[tostring(i)]==true) end
 for _=1,4 do promptAt(r.Plot.ToolStand5.Interaction.ProximityPrompt) end
 check("precision_level5_125k",d.ToolLevels['5']==5 and E.ToolPower(d,r)==125000)
 for i in C.Machines do promptAt(r.Plot["Machine"..i].Interaction.ProximityPrompt) check("machine_"..i,r.Machines[tostring(i)]==true) end
 before=d.Cash promptAt(r.Plot.Machine1.Interaction.ProximityPrompt) check("machine_bought_once",d.Cash==before)
 check("shared_progress_serializes",S.Snapshot(p).Progress==r.Progress and S.Snapshot(p).Plot==r.Plot.Name)
 local random=Random.new(802) local odds=0 for _,cl in C.Classes do odds+=cl.Odds end check("class_odds_total_100",odds==100)
 for _=1,100 do check("pity_epic_or_better",E.RollClass(14,false,random)>=9) end
 d.OwnedSkins['36']=true rt.LastAction=0 S.Handle(p,"skin",36) check("equip_owned_skin",d.Skin==36)
 local skin=d.Skin rt.LastAction=0 S.Handle(p,"skin",10) check("cannot_equip_locked_skin",d.Skin==skin)
 d.SpinCount=14 d.Spins=1 rt.LastAction=0 rt.LastSpin=-10 S.Handle(p,"spin",0)
 check("server_roll_equips_and_resets_pity",d.EquippedSlots[d.SelectedSlot]>=9 and d.SpinCount==0 and d.Spins==0)
 r.Machines={} r.Progress=321234 S.Preserve(p) S.ToLobby(p)
 check("lobby_preserves_run",d.Run.Progress==321234 and S.Runtime[p].Mode=="Lobby")
 S.Host(p,1) S.EnterWorkshop(S.Runtime[p].Queue) r=S.Runtime[p].Run S.Runtime[p].IntroUntil=0
 check("resume_same_progress",r.Progress==321234 and r.Rate==4 and r.Speed==4)
 workspace:SetAttribute("QAReadyForVisual",true)
 workspace:SetAttribute("QAChecks",game:GetService("HttpService"):JSONEncode(checks))
end
local ok,err=xpcall(run,debug.traceback)
workspace:SetAttribute("QAResult",if ok then "PASS" else err)
if not ok then warn(err) end
