local S={Profiles={},Runtime={},Runs={},Queues={},Closing={},Arrivals={}}
local Players=game:GetService("Players") local RS=game:GetService("ReplicatedStorage") local Run=game:GetService("RunService") local Social=game:GetService("SocialService")
local G=RS:WaitForChild("DiamondGame") local C=require(G.Config) local W=require(G.WorldFactory) local E=require(G.Economy) local Models=require(G.ConverterModels)
local Art=require(G.ArtLibrary)
local P=require(script.Parent.ProfileStore) local Action,State,Effect=G.Action,G.State,G.Effect local rng=Random.new()
local Travel=require(script.Parent.PlaceTravel)
local MuseumStore=require(script.Parent.MuseumStore)
local introSerial=0
local Atrium=require(G:WaitForChild("Atrium"))
local Market=require(G:WaitForChild("MarketCatalog"))
local startPad, entryDecor
local function notify(p,t,kind) Effect:FireClient(p,"toast",{Text=t,Kind=kind or "info"}) end
local function near(p,part,dist)
 local ch=p.Character local root=ch and ch:FindFirstChild("HumanoidRootPart") local hum=ch and ch:FindFirstChildOfClass("Humanoid")
 return root and hum and hum.Health>0 and part and (root.Position-part.Position).Magnitude<dist
end
local function defaultRun(chapter) return {Chapter=chapter or 1,Progress=0,Phase=1,Machines={},Areas={['1']=true},Rate=0,Speed=0,Built=false,Delivered=false,Elapsed=0,ManualCleans=0} end
local function runData(r)
 local d={}
 for _,k in {"Chapter","Progress","Phase","Machines","Areas","Rate","Speed","Built","Delivered","Elapsed","ManualCleans"} do
  local v=r[k]
  d[k]=if type(v)=="table" then P.Copy(v) else v
 end
 return d
end
function S.Preserve(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if pr and rt and rt.Run then pr.Data.Run=runData(rt.Run) end
end
local function spend(p,d,field,cost)
 if cost<0 or d[field]<cost then notify(p,if field=="Gems" then "💎 Gemas insuficientes. Veja as recompensas!" else "💵 Dinheiro insuficiente. Converta o brilho na máquina amarela.","error") return false end
 d[field]-=cost return true
end
function S.Powers(d,r)
 local mod=E.Modifiers(d,r,os.time()) local manual=E.ToolPower(d,r)*mod.Manual local auto=0
 for k,owned in (r and r.Machines or {}) do local item=E.Catalog(r).Machines[tonumber(k)] if owned and item and item.Power then auto+=item.Power/item.Interval*mod.Auto end end
 return manual,auto,mod
end
function S.Snapshot(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt then return end
 local d=P.Copy(pr.Data) local r=rt.Run
 d.Mode=rt.Mode d.Plot=if r then r.Plot.Name else nil d.Chapter=if r then r.Chapter else rt.NextChapter or 1
 d.TravelMessage=rt.TravelMessage
 d.OpeningId=if (rt.IntroUntil or 0)>workspace:GetServerTimeNow() then rt.IntroId else nil
 d.Progress=if r then r.Progress else 0 d.Goal=if r and r.Chapter==2 and C.Chapter2 then C.Chapter2.Goal(r.Phase) else C.Goal(1)
 d.Areas=if r then P.Copy(r.Areas) else {['1']=true} d.Machines=if r then P.Copy(r.Machines) else {}
 d.Rate=if r then r.Rate else 0 d.Speed=if r then r.Speed else 0 d.Built=if r then r.Built else false d.Phase=if r then r.Phase else 1
 d.SellingUntil=rt.SellingUntil or 0 d.SellDuration=rt.SellDuration or 0 d.ServerNow=workspace:GetServerTimeNow()
 local mods d.ManualPower,d.AutoPower,mods=S.Powers(d,r) d.CleanRange=mods.Range d.ManualMultiplier=mods.Manual
 d.SavedAt=pr.LastSave d.Resume=pr.Data.Run~=nil and not pr.Data.Run.Delivered d.Members={}
 if r then for member in r.Members do table.insert(d.Members,{UserId=member.UserId,Name=member.DisplayName}) end end
 d.Queues={}
 for _,q in S.Queues do if not q.Entry then table.insert(d.Queues,{Host=q.Host.DisplayName,UserId=q.Host.UserId,Capacity=q.Capacity,Count=#q.Members,Friends=q.Friends,ReadyAt=q.ReadyAt,Chapter=q.Chapter}) end end
 if rt.Queue then local q=rt.Queue d.Queue={Host=q.Host.UserId,Capacity=q.Capacity,Count=#q.Members,ReadyAt=q.ReadyAt,Entry=q.Entry==true,Waiting=q.WaitingForPlot==true} end
 return d
end
function S.Push(p) local d=S.Snapshot(p) if d then State:FireClient(p,d) end end
function S.PushRun(r) for p in r.Members do S.Preserve(p) S.Push(p) end end
local function syncProgress(r)
 local plot=r.Plot local goal=if r.Chapter==2 and C.Chapter2 then C.Chapter2.Goal(r.Phase) else C.Goal(1)
 plot:SetAttribute("Progress",r.Progress) plot:SetAttribute("Chapter",r.Chapter) plot:SetAttribute("Phase",r.Phase)
 plot.Diamond:SetAttribute("Progress",r.Progress) plot.Diamond:SetAttribute("Goal",goal) plot.Diamond:SetAttribute("Stage",C.Stage(r.Progress))
 local sign=plot.ProgressBoard.Sign
 local percentage=math.clamp(r.Progress/goal,0,1)
 sign.Text.Text=string.format("%s  •  %.2f%%\n%s / %s ✨",C.DirtStages[C.Stage(r.Progress)],percentage*100,C.Format(r.Progress),C.Format(goal))
 local track=sign:FindFirstChild("ProgressTrack")
 if track then track.Fill.Size=UDim2.fromScale(percentage,1) end
end
function S.SyncWorld(r)
 local plot=r.Plot
 syncProgress(r)
 for i=2,#E.Catalog(r).Areas do local gate=plot:FindFirstChild("Gate"..i) if gate then
  local owned=r.Areas[tostring(i)]==true gate.CanCollide=not owned gate.Transparency=if owned then 1 else .43 gate.Sign.Enabled=not owned gate.ProximityPrompt.Enabled=not owned
 end end
 Models.SetOwned(plot.ConverterAssembly,r.Built)
 local convPrompt=plot.ConverterAssembly.Interaction:FindFirstChildOfClass("ProximityPrompt")
 if convPrompt then convPrompt.ActionText=if r.Built then "Inserir / coletar" else "Construir grátis" end
 plot.ConverterAssembly:SetAttribute("Rate",1+r.Rate) plot.ConverterAssembly:SetAttribute("Seconds",5-r.Speed) plot.ConverterAssembly:SetAttribute("Built",r.Built)
 for i=1,4 do Models.SetOwned(plot["RateUpgrade"..i],r.Rate>=i) Models.SetOwned(plot["SpeedUpgrade"..i],r.Speed>=i) end
 for i in E.Catalog(r).Machines do local m=plot:FindFirstChild("Machine"..i) if m then
  Models.SetOwned(m,r.Machines[tostring(i)]==true)
  local prompt=m.Interaction.ProximityPrompt prompt.Enabled=not r.Machines[tostring(i)] and r.Areas[tostring(E.Catalog(r).Machines[i].Area)]==true
 end end
end
local function finishRun(r)
 if r.Finished then return end
 r.Finished=true
 for member in r.Members do Effect:FireClient(member,"complete",{Chapter=r.Chapter,Phase=r.Phase}) end
 task.delay(2,function()
  for member in r.Members do
   if S.Runtime[member] and S.Runtime[member].Run==r then
    S.Deliver(member)
    return
   end
  end
 end)
end
function S.AddProgress(p,amount,manual,extra,progressScale)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or rt.Mode~="Workshop" or not rt.Run then return 0 end
 local r=rt.Run local d=pr.Data local goal=if r.Chapter==2 and C.Chapter2 then C.Chapter2.Goal(r.Phase) else C.Goal(1)
 if r.Delivered then return 0 end
 local scaled=math.max(0,amount)*(extra or 1)*(progressScale or 1)
 local gained=math.min(scaled,math.max(0,goal-r.Progress))
 r.Progress=math.min(goal,r.Progress+gained) d.Shine+=amount d.TotalEarned+=amount
 if manual then d.TotalManual+=1 r.ManualCleans+=1 end
 if r.Progress>=goal then finishRun(r) end
 return amount
end
function S.Manual(p,hit,automatic)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or not rt.Run or rt.Mode~="Workshop" or (rt.IntroUntil or 0)>workspace:GetServerTimeNow() then return end
 local d=pr.Data local r=rt.Run local power,_,mods=S.Powers(d,r) local tag=nil
 if mods.Classes[7] and not automatic then
  rt.Streak=if os.clock()-(rt.LastStreak or 0)>2 then 1 else math.min(25,(rt.Streak or 0)+1) rt.LastStreak=os.clock() power*=1+rt.Streak*.01
 end
 if (rt.WaxUntil or 0)>workspace:GetServerTimeNow() then power*=1.3 end
 if mods.Classes[8] then local value=rng:NextNumber() if value<.1 then power*=10 tag="🎰 JACKPOT x10" elseif value<.2 then power=0 tag="💨 Nada!" end end
 if power>0 and rng:NextNumber()<mods.Crit then
  power*=2 tag=if tag then "🎰 JACKPOT x20" else "✨ BRILHO SORTUDO x2"
 end
 local amount=S.AddProgress(p,power,not automatic,if mods.Classes[12] then 1.1 else 1)
 if amount>0 or tag then Effect:FireClient(p,"hit",{Amount=amount,Position=hit or r.Plot.DiamondTarget.Position,Tag=tag}) end
end
function S.Clean(p,index,hit)
 local rt=S.Runtime[p] local pr=S.Profiles[p] if not rt or not pr or not rt.Run or rt.Mode~="Workshop" then return end
 if typeof(hit)~="Vector3" or not (math.isfinite(hit.X) and math.isfinite(hit.Y) and math.isfinite(hit.Z)) then return end
 if index~=rt.Run.Plot:GetAttribute("Index") or os.clock()-(rt.LastClean or 0)<.145 then return end rt.LastClean=os.clock()
 local target=rt.Run.Plot.DiamondTarget local mods=E.Modifiers(pr.Data,rt.Run,os.time())
 if not near(p,target,mods.Range) or (hit-target.Position).Magnitude>9 then return end
 local head=p.Character and p.Character:FindFirstChild("Head") if not head then return end
 local params=RaycastParams.new() params.FilterType=Enum.RaycastFilterType.Exclude params.FilterDescendantsInstances={p.Character}
 local ray=workspace:Raycast(head.Position,hit-head.Position,params)
 if ray and ray.Instance~=target and not ray.Instance:IsDescendantOf(rt.Run.Plot.Diamond) then return end
 S.Manual(p,hit,false)
end
function S.Convert(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or not rt.Run then return end
 local r=rt.Run local d=pr.Data local now=workspace:GetServerTimeNow()
 if not near(p,r.Plot.Converter,15) or not r.Built then return end
 if d.PendingCash>0 then
  if (rt.SellingUntil or 0)>now then return end
  local amount=d.PendingCash d.PendingCash=0 d.Cash+=amount rt.SellingUntil=0 notify(p,"💵 +$"..C.Format(amount).." coletados!","success")
 else
  local quote=E.Quote(d,r) if quote.Shine<10 then notify(p,"✨ Junte pelo menos 10 de brilho.","error") return end
  d.Shine-=quote.Shine d.PendingCash=quote.Cash d.TotalConverted+=quote.Shine rt.SellDuration=quote.Duration rt.SellingUntil=now+quote.Duration
 end S.Push(p)
end
function S.Offer(p,prompt)
 local rt,pr=S.Runtime[p],S.Profiles[p] if not rt or not pr then return end
 local r=rt.Run if not r or not prompt:IsDescendantOf(r.Plot) or not near(p,prompt.Parent,14) then return end
 local kind,id=prompt:GetAttribute("Kind"),prompt:GetAttribute("Id") local cat=E.Catalog(r) local item,cost,desc,disabled
 if kind=="sell" then
  if r.Built then S.Convert(p) return end item={Name="✨ Brilho-Mática",Cost=0,Desc="Transforma seu brilho em dinheiro. Começa com 10 ✨ = 💵 1 e leva 5 segundos."} kind="build"
 elseif kind=="tool" then
  item=cat.Tools[id] if not item or not r.Areas[tostring(item.Area)] then return end
  cost=E.ToolCost(pr.Data,r,id) disabled=cost==nil
  desc="Potência: "..C.Format(E.ToolPower({Tool=id,ToolLevels=pr.Data.ToolLevels},r)).." ✨ por esfregada. "..(if pr.Data.OwnedTools[tostring(id)] then "Nível "..(pr.Data.ToolLevels[tostring(id)] or 1).." / 5" else "Uma ferramenta própria desta sala.")
 elseif kind=="machine" then item=cat.Machines[id] if not item or not r.Areas[tostring(item.Area)] then return end disabled=r.Machines[tostring(id)]==true
 elseif kind=="area" then
  item=cat.Areas[id] disabled=r.Areas[tostring(id)]==true
  if item and id>=4 and not r.Areas[tostring(id-1)] then
   notify(p,"🔒 Desbloqueie "..cat.Areas[id-1].Name.." primeiro.","info") return
  end
 elseif kind=="rate" then item=C.Rates[id] disabled=id~=r.Rate+1 or not r.Built
 elseif kind=="speed" then item=C.Speeds[id] disabled=id~=r.Speed+1 or not r.Built
 end
 if not item then return end
 cost=cost or math.floor(item.Cost*E.Modifiers(pr.Data,r,os.time()).Discount)
 rt.Offer={Kind=kind,Id=id,Anchor=prompt.Parent,Until=workspace:GetServerTimeNow()+30}
 Effect:FireClient(p,"buy",{Kind=kind,Id=id,Name=item.Name,Cost=cost,Cash=pr.Data.Cash,Desc=desc or (if kind=="area" then "Abre "..item.Name.." para todos da sua partida. Novas máquinas e uma ferramenta esperam lá dentro." else C.Description(item)),Disabled=disabled,Owned=disabled})
end
function S.Purchase(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or not rt.Run then return end
 local offer=rt.Offer if not offer or offer.Until<workspace:GetServerTimeNow() or not near(p,offer.Anchor,16) then return end
 rt.Offer=nil local r=rt.Run local d=pr.Data local cat=E.Catalog(r) local kind,id=offer.Kind,offer.Id local item,cost
 if kind=="build" and not r.Built then r.Built=true notify(p,"✨ Conversora construída!","success")
 elseif kind=="tool" then
  item=cat.Tools[id] if not item or not r.Areas[tostring(item.Area)] then return end cost=E.ToolCost(d,r,id)
  if cost and spend(p,d,"Cash",cost) then
   if d.OwnedTools[tostring(id)] then d.ToolLevels[tostring(id)]=(d.ToolLevels[tostring(id)] or 1)+1 else d.OwnedTools[tostring(id)]=true d.ToolLevels[tostring(id)]=1 end
   d.Tool=id d.ToolLevel=d.ToolLevels[tostring(id)] notify(p,"🔧 "..item.Name.." equipado!","success")
  end
 elseif kind=="machine" then
  item=cat.Machines[id] if not item or r.Machines[tostring(id)] or not r.Areas[tostring(item.Area)] then return end
  if spend(p,d,"Cash",math.floor(item.Cost*E.Modifiers(d,r,os.time()).Discount)) then r.Machines[tostring(id)]=true notify(p,"⚙️ "..item.Name.." ativado!","success") end
 elseif kind=="area" then
  item=cat.Areas[id] if not item or r.Areas[tostring(id)] or (id>=4 and not r.Areas[tostring(id-1)]) then return end
  if spend(p,d,"Cash",math.floor(item.Cost*E.Modifiers(d,r,os.time()).Discount)) then r.Areas[tostring(id)]=true for member in r.Members do notify(member,"🔓 "..item.Name.." liberado para o grupo!","success") end end
 elseif kind=="rate" or kind=="speed" then
  local current=if kind=="rate" then r.Rate else r.Speed local list=if kind=="rate" then C.Rates else C.Speeds item=list[id]
  if not item or not r.Built or id~=current+1 then return end
  if spend(p,d,"Cash",math.floor(item.Cost*E.Modifiers(d,r,os.time()).Discount)) then if kind=="rate" then r.Rate=id else r.Speed=id end end
 end
 S.SyncWorld(r) S.PushRun(r)
end
function S.CancelQueue(p)
 local rt=S.Runtime[p]
 local q=rt and rt.Queue
 if not q then return end
 if q.Entry then
  local index=table.find(q.Members,p)
  if index then table.remove(q.Members,index) end
  rt.Queue=nil
  rt.Mode="Lobby"
  rt.EntrySuppressed=true
  if q.Host==p then
   if S.Queues[p.UserId]==q then S.Queues[p.UserId]=nil end
   local nextHost=q.Members[1]
   if nextHost then
    q.Host=nextHost
    S.Queues[nextHost.UserId]=q
   end
  end
  if #q.Members==0 and S.EntryQueue==q then S.EntryQueue=nil end
  if p.Parent then S.Push(p) end
  return
 end
 if q.Host==p then
  S.Queues[p.UserId]=nil
  for _,member in q.Members do
   local mr=S.Runtime[member]
   if mr then mr.Queue=nil mr.Mode="Lobby" S.Push(member) end
  end
 else
  local at=table.find(q.Members,p)
  if at then table.remove(q.Members,at) end
  rt.Queue=nil
  rt.Mode="Lobby"
  q.ReadyAt=0
 end
end

function S.EnterStartZone(p,pad,position,now,requested)
 local rt=S.Runtime[p]
 if not rt or rt.Mode~="Lobby" or rt.Queue or (rt.EntrySuppressed and not requested) then return end
 if not Atrium.Contains(pad,position,if requested then .3 else -.6) then return end
 local q=S.EntryQueue
 if q and (q.Starting or #q.Members>=Atrium.Capacity) then
  if requested then notify(p,"Grupo cheio. A próxima partida abre em instantes.","info") end
  return
 end
 local chapter=rt.NextChapter or 1
 if q and q.Chapter~=chapter then
  if requested then notify(p,"O grupo atual vai iniciar outro capítulo.","info") end
  return
 end
 if not q then
  q={
   Host=p, Capacity=Atrium.Capacity, Members={}, Friends=false, Entry=true,
   Chapter=chapter, Expires=now+120, ReadyAt=now+Atrium.StartDelay,
  }
  S.EntryQueue=q
  S.Queues[p.UserId]=q
 end
 table.insert(q.Members,p)
 rt.EntrySuppressed=nil
 rt.Queue=q
 rt.Mode="Queue"
 if #q.Members==Atrium.Capacity and not q.WaitingForPlot then q.ReadyAt=math.min(q.ReadyAt,now+3) end
 S.Push(p)
 return q
end

local function stepEntry(now)
 for p,rt in S.Runtime do
  local char=p.Character
  local root=char and char:FindFirstChild("HumanoidRootPart")
  local hum=char and char:FindFirstChildOfClass("Humanoid")
  local standing=p.Parent and root and hum and hum.Health>0
  local inside=standing and Atrium.Contains(startPad,root.Position,1.7)
  if rt.Queue and rt.Queue.Entry and not rt.Queue.Starting then
   if not inside then S.CancelQueue(p) end
  elseif rt.Mode=="Lobby" then
   if not inside then rt.EntrySuppressed=nil
   elseif standing then S.EnterStartZone(p,startPad,root.Position,now,false) end
  end
 end
 local active=S.EntryQueue
 Atrium.SetStatus(entryDecor,if active then #active.Members else 0,
  if active then math.max(0,math.ceil(active.ReadyAt-now)) else 0,
  active and active.WaitingForPlot)
end
function S.Host(p,capacity)
 local rt=S.Runtime[p] if rt.Mode~="Lobby" or rt.Queue or capacity<1 or capacity>4 then return end
 local members={p} local party=p.PartyId
 if party~="" then local ok,partyMembers=pcall(function() return Social:GetPlayersByPartyId(party) end) if ok then for _,other in partyMembers do if other~=p and S.Runtime[other] and S.Runtime[other].Mode=="Lobby" and not S.Runtime[other].Queue then table.insert(members,other) end end end end
 if #members>4 then notify(p,"👥 Esta partida comporta até 4 pessoas.","error") return end
 capacity=math.max(capacity,#members)
 local q={Host=p,Capacity=capacity,Members=members,Friends=rt.FriendsOnly==true,Chapter=rt.NextChapter or 1,Expires=workspace:GetServerTimeNow()+120,ReadyAt=0}
 if #members==capacity then q.ReadyAt=workspace:GetServerTimeNow()+5 end
 S.Queues[p.UserId]=q for _,member in members do S.Runtime[member].Queue=q S.Runtime[member].Mode="Queue" S.Push(member) end
end
function S.JoinQueue(p,hostId)
 local rt=S.Runtime[p] local q=S.Queues[hostId] if rt.Mode~="Lobby" or rt.Queue or not q or q.Entry or #q.Members>=q.Capacity or q.Starting then return end
 if q.Friends then local ok,isFriend=pcall(function() return p:IsFriendsWithAsync(q.Host.UserId) end) if not ok or not isFriend then notify(p,"👥 Essa partida é apenas para amigos do anfitrião.","error") return end end
 if S.Queues[hostId]~=q or not S.Runtime[p] or S.Runtime[p].Queue or #q.Members>=q.Capacity or q.Starting then return end
 table.insert(q.Members,p) rt.Queue=q rt.Mode="Queue"
 if #q.Members==q.Capacity then q.ReadyAt=workspace:GetServerTimeNow()+5 end
end
local function attachToWorkshop(player, run, resumed)
 local runtime, profile=S.Runtime[player],S.Profiles[player]
 if not runtime or not profile then return end

 runtime.Queue=nil
 runtime.Run=run
 runtime.Mode="Workshop"
 runtime.TravelMessage=nil
 runtime.Offer=nil
 runtime.IntroId=nil
 runtime.IntroUntil=0
 if not resumed then
  introSerial+=1
  runtime.IntroId=introSerial
  runtime.IntroUntil=workspace:GetServerTimeNow()+25
 end
 run.Members[player]=true

 if not resumed then
  local data=profile.Data
  data.Cash=25*data.Upgrades[6]
  data.Shine=0
  data.PendingCash=0
  data.Tool=1
  data.ToolLevel=1
  data.OwnedTools={['1']=true}
  data.ToolLevels={['1']=1}
 end
 if player.Character then player.Character:PivotTo(run.Plot.Entry.CFrame*CFrame.new(0,3,0)) end
 S.Preserve(player)
 S.Push(player)
end

local function teleportQueue(queue)
 local members={}
 for _, player in queue.Members do
  if S.Runtime[player] and S.Runtime[player].Queue==queue then
   table.insert(members,player)
   S.Runtime[player].Mode="Travel"
   S.Runtime[player].Queue=nil
   S.Runtime[player].TravelMessage="💎 Indo para a oficina…"
   S.Push(player)
  end
 end
 S.Queues[queue.Host.UserId]=nil
 if S.EntryQueue==queue then S.EntryQueue=nil end

 Travel.SendGroup(members,queue.Host.UserId,queue.Chapter,function(player)
  local runtime=S.Runtime[player]
  if not runtime then return end
  runtime.Mode="Lobby"
  runtime.TravelMessage=nil
  runtime.EntrySuppressed=true
  S.Push(player)
  notify(player,"Não foi possível entrar na oficina. Inicie a partida novamente.","error")
 end)
end

function S.EnterWorkshop(q)
 if q.Starting then return end q.Starting=true
 if Travel.IsLobby then teleportQueue(q) return end
 local index
 for i=1,4 do if not S.Runs[i] then index=i S.Runs[i]={Reserved=true} break end end
 if not index then
  q.Starting=false
  if q.Entry then
   q.ReadyAt=workspace:GetServerTimeNow()+4
   q.WaitingForPlot=true
  else
   q.ReadyAt=0
   notify(q.Host,"Todas as oficinas estão ocupadas. Aguarde uma vaga.","info")
  end
  return
 end
 q.WaitingForPlot=false
 local hostProfile=S.Profiles[q.Host]
 if not hostProfile then
  S.Runs[index]=nil
  S.CancelQueue(q.Host)
  q.Starting=false
  return
 end
 local old=hostProfile.Data.Run local resume=old and not old.Delivered and (old.Chapter or 1)==q.Chapter
 local r=if resume then P.Copy(old) else defaultRun(q.Chapter)
 for k,v in defaultRun(q.Chapter) do if r[k]==nil then r[k]=v end end
 r.Members={} r.Timers={} r.Finished=false r.Host=q.Host.UserId
 local plot=workspace.DiamondWorld.Plots:FindFirstChild("Plot"..index)
 if plot and (plot:GetAttribute("Chapter") or 1)~=q.Chapter then plot:Destroy() plot=nil end
 if not plot then
  if q.Chapter==2 and G:FindFirstChild("Chapter2World") then plot=require(G.Chapter2World).Build(index) else plot=W.BuildPlot(index) end
 end
 r.Plot=plot plot:SetAttribute("Owner",q.Host.UserId) plot:SetAttribute("Chapter",q.Chapter)
 S.Runs[index]=r S.Queues[q.Host.UserId]=nil
 if S.EntryQueue==q then S.EntryQueue=nil end
 S.SyncWorld(r)
 for _,p in q.Members do attachToWorkshop(p,r,resume) end
 local goal=plot.Diamond:GetAttribute("Goal")
 if r.Progress>=goal then finishRun(r) end
 return r,resume
end
function S.ToLobby(p)
 local rt=S.Runtime[p] if not rt then return end S.CancelQueue(p) S.Preserve(p)
 local r=rt.Run if r then r.Members[p]=nil if not next(r.Members) then S.Runs[r.Plot:GetAttribute("Index")]=nil r.Plot:SetAttribute("Owner",0) end end
 rt.Run=nil rt.Mode="Lobby" rt.Offer=nil rt.IntroUntil=0
 if p.Character then p.Character:PivotTo(CFrame.new(W.LobbyPosition)) end S.Push(p)
end

function S.ReturnToLobby(player)
 if not Travel.IsWorkshop or Run:IsStudio() then S.ToLobby(player) return end
 local runtime, profile=S.Runtime[player],S.Profiles[player]
 if not runtime or not profile or runtime.Mode=="Travel" then return end

 local previousMode=runtime.Mode
 runtime.Mode="Travel"
 runtime.TravelMessage="🏠 Voltando ao lobby…"
 runtime.IntroUntil=0
 S.Preserve(player)
 S.Push(player)

 Travel.GoToLobby(player,function(remainingPlayer)
  local current=S.Runtime[remainingPlayer]
  if current~=runtime then return end
  current.Mode=previousMode
  current.TravelMessage=nil
  S.Push(remainingPlayer)
  notify(remainingPlayer,"Não foi possível voltar ao lobby. Tente novamente.","error")
 end)
end

local function enterArrivals(matchId, group)
 if S.Arrivals[matchId]~=group or group.Run then return end
 local members={}
 local host
 for _, userId in group.Ticket.Members do
  local member=group.Players[userId]
  if member and S.Profiles[member] then
   table.insert(members,member)
   if userId==group.Ticket.HostUserId then host=member end
  end
 end
 if #members==0 then return end
 group.Run,group.Resumed=S.EnterWorkshop({Host=host or members[1], Members=members, Chapter=group.Ticket.Chapter})
 if not group.Run then for _, member in members do S.ReturnToLobby(member) end end
end

local function acceptArrival(player, ticket)
 local group=S.Arrivals[ticket.MatchId]
 if not group then
  group={Ticket=ticket,Players={}}
  S.Arrivals[ticket.MatchId]=group
  task.delay(20,enterArrivals,ticket.MatchId,group)
  task.delay(90,function()
   if S.Arrivals[ticket.MatchId]==group then S.Arrivals[ticket.MatchId]=nil end
  end)
 end
 group.Players[player.UserId]=player
 if group.Run then
  if next(group.Run.Members) then attachToWorkshop(player,group.Run,group.Resumed) else S.ReturnToLobby(player) end
  return
 end
 for _, id in group.Ticket.Members do if not group.Players[id] or not S.Profiles[group.Players[id]] then return end end
 enterArrivals(ticket.MatchId,group)
end
local function reward(p,d,item)
 if item.Gems then d.Gems+=math.floor(item.Gems*E.Modifiers(d,S.Runtime[p].Run,os.time()).Gems) end
 d.Spins+=item.Spins or 0 d.LuckySpins+=item.Lucky or 0
 if item.Boxes then if item.Premium then d.PremiumBoxes+=item.Boxes else d.Boxes+=item.Boxes end end
 if item.Boost then d.Boosts[item.Boost]=math.max(os.time(),d.Boosts[item.Boost] or 0)+900 end
 notify(p,"🎁 "..item.Name.." recebidos!","success")
end
function S.Box(p,kind)
 local d=S.Profiles[p].Data local rt=S.Runtime[p] if kind<1 or kind>3 or os.clock()-(rt.LastBox or -10)<3 then return end
 local item=Market.Boxes[kind]
 local weights=item.Odds
 if item.Key and (d[item.Key] or 0)>0 then
  d[item.Key]-=1
 elseif not spend(p,d,"Gems",item.Price) then return end
 rt.LastBox=os.clock() local roll=rng:NextNumber(0,100) local rarity=6 local total=0
 for i,w in weights do total+=w if roll<total then rarity=i break end end
 local names={"COMUM","INCOMUM","RARO","ÉPICO","LENDÁRIO","MÍTICO"} local pool={}
 for i,item in C.Skins do if i>1 and item.Rarity==names[rarity] then table.insert(pool,i) end end
 local id=pool[rng:NextInteger(1,#pool)] local duplicate=d.OwnedSkins[tostring(id)]==true d.OwnedSkins[tostring(id)]=true
 if duplicate then d.Gems+=5 end Effect:FireClient(p,"box",{Skin=id,Duplicate=duplicate,Kind=kind})
 return true
end
function S.Deliver(p)
 local rt=S.Runtime[p] local r=rt and rt.Run if not r or r.Delivered then return end
 local goal=if r.Chapter==2 and C.Chapter2 then C.Chapter2.Goal(r.Phase) else C.Goal(1)
 if r.Progress<goal then return end
 if r.Chapter==2 and r.Phase==1 then
  r.Phase=2 r.Progress=0 r.Finished=false
  for member in r.Members do notify(member,"💎 A crosta se abriu! Agora revele o brilho do núcleo.","success") end
  S.SyncWorld(r) S.PushRun(r) return
 end
 r.Delivered=true
 local index=r.Plot:GetAttribute("Index")
 local museum=workspace.DiamondWorld.Museum
 local pedestal=museum:FindFirstChild("Pedestal"..index)
 local plaque=museum:FindFirstChild("Plaque"..index)
 local names={}
 for member in r.Members do table.insert(names,member.DisplayName) end
 table.sort(names)
 local credits=table.concat(names,", ")
 if pedestal then
  local old=museum:FindFirstChild("Collection"..index) if old then old:Destroy() end
  local position=pedestal.Position+Vector3.new(0,3.70,0)
  local gem=Art.Exhibit(museum,"Collection"..index,position)
  if not gem then
   gem=Instance.new("ProceduralModel") gem.Name="Collection"..index gem.Generator=G.DiamondGenerator gem.Size=Vector3.new(9,7,9) gem:SetAttribute("Radius",2.2) gem.Parent=museum gem:PivotTo(CFrame.new(position))
   task.spawn(function()
    gem:WaitForGenerationAsync()
    for _,v in gem:GetDescendants() do
     if v:GetAttribute("Dirt") then v:Destroy()
     elseif v:GetAttribute("CoreGlow") then v.Transparency=.52 v.AuraLight.Brightness=1.2 v.AuraSparkle.Rate=10 end
     if v.Name=="CrystalFacet" then
      v.Material=Enum.Material.SmoothPlastic v.Transparency=.04 v.Reflectance=.24
     end
    end
   end)
  end
  if plaque then plaque.Sign.Text.Text="💎 DIAMANTE IMPECÁVEL\nPolido por "..credits end
 end
 local machineCount=0
 for _,owned in r.Machines do if owned then machineCount+=1 end end
 for member in r.Members do
  local d=S.Profiles[member].Data
  local before=d.Gems
  d.Completed+=1 reward(member,d,{Gems=100,Name="Prêmio do Museu"})
  S.Preserve(member)
  local museumUserId,museumName=member.UserId,member.DisplayName
  task.spawn(function() MuseumStore.Save(museumUserId,museumName,r,d) end)
  if pedestal and workspace.StreamingEnabled then
   member:AddReplicationFocus(pedestal)
   task.delay(18,function()
    if member.Parent==Players and pedestal.Parent then member:RemoveReplicationFocus(pedestal) end
   end)
  end
  Effect:FireClient(member,"ending",{Plot=r.Plot.Name,Diamond=r.Plot.DiamondTarget.Position,Truck=r.Plot.MuseumTruck:GetPivot().Position,
   Pedestal=pedestal and pedestal.Position,Plaque=plaque and plaque.Position,Credits=credits,
   Chapter=r.Chapter,Elapsed=r.Elapsed,ManualCleans=r.ManualCleans,Machines=machineCount,Gems=d.Gems-before})
  S.Push(member)
 end
end
function S.OfferMarket(p,id)
 local pr,rt=S.Profiles[p],S.Runtime[p]
 if not pr or not rt then return end
 local quote=Market.Quote(pr.Data,id)
 if not quote then return end
 rt.MarketSerial=(rt.MarketSerial or 0)+1
 rt.MarketQuote={Id=id,Price=quote.Price,Token=rt.MarketSerial,Expires=os.clock()+38}
 Effect:FireClient(p,"marketQuote",{Id=id,Price=quote.Price,Token=rt.MarketSerial})
end

function S.ConfirmMarket(p,token)
 local pr,rt=S.Profiles[p],S.Runtime[p]
 if not pr or not rt then return end
 local pending=rt.MarketQuote
 if not pending or pending.Token~=token then return end
 rt.MarketQuote=nil
 local quote=Market.Quote(pr.Data,pending.Id)
 local ok=false
 local reason
 if pending.Expires<os.clock() or not quote or pending.Price~=quote.Price then
  reason="A oferta mudou ou expirou. Abra a vitrine novamente."
 elseif pr.Data.Gems<quote.Price then
  reason="Saldo insuficiente para confirmar."
 elseif quote.IsBox then
  ok=S.Box(p,quote.Item.Tier)==true
  if not ok then reason="Aguarde a abertura anterior antes de tentar de novo." end
 else
  ok=S.BuyBoost(p,pending.Id)
 end
 Effect:FireClient(p,"marketResult",{Token=token,Ok=ok,IsBox=quote and quote.IsBox,Text=reason or "Compra confirmada!"})
end

function S.BuyBoost(p,id)
 local item=Market.Boosts[id]
 local profile=S.Profiles[p]
 if not item or not profile or not spend(p,profile.Data,"Gems",item.Price) then return false end
 local boosts=profile.Data.Boosts
 boosts[item.Key]=math.max(os.time(),boosts[item.Key] or 0)+item.Duration
 return true
end

function S.Handle(p,kind,id)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or type(kind)~="string" or #kind>24 then return end
 if id~=nil and (type(id)~="number" or not math.isfinite(id) or id%1~=0 or math.abs(id)>9e15) then return end id=id or 0
 if kind=="introDone" then
  if rt.Mode=="Workshop" and rt.IntroId then rt.IntroUntil=0 rt.IntroId=nil S.Push(p) end
  return
 end
 if os.clock()-(rt.LastAction or 0)<.1 then return end rt.LastAction=os.clock()
 local d=pr.Data local r=rt.Run
 if kind=="sync" then S.Push(p) return
 elseif rt.Mode=="Travel" or rt.Mode=="Arriving" then return
 elseif kind=="host" then S.Host(p,id)
 elseif kind=="joinqueue" then S.JoinQueue(p,id)
 elseif kind=="cancelqueue" then S.CancelQueue(p)
 elseif kind=="startnow" and rt.Queue and rt.Queue.Host==p and not rt.Queue.Starting then
  local q=rt.Queue
  local ready=workspace:GetServerTimeNow()+3
  q.ReadyAt=if q.ReadyAt>0 then math.min(q.ReadyAt,ready) else ready
 elseif kind=="privacy" and rt.Mode=="Lobby" then rt.FriendsOnly=id==1
 elseif kind=="chapter" and id==1 and rt.Mode=="Lobby" then rt.NextChapter=1
 elseif kind=="buy" then S.Purchase(p)
 elseif kind=="sell" then S.Convert(p)
 elseif kind=="lobby" then S.ReturnToLobby(p)
 elseif kind=="home" and r then if p.Character then p.Character:PivotTo(r.Plot.Entry.CFrame*CFrame.new(0,3,0)) end
 elseif kind=="deliver" then S.Deliver(p)
 elseif kind=="upgrade" and C.Upgrades[id] then local level=d.Upgrades[id] if level<10 and spend(p,d,"Gems",C.UpgradeCosts[level+1]) then d.Upgrades[id]+=1 end
 elseif kind=="slot" and id>=1 and id<=d.ClassSlots then d.SelectedSlot=id
 elseif kind=="unlockslot" and d.ClassSlots<4 and spend(p,d,"Gems",75*d.ClassSlots) then d.ClassSlots+=1
 elseif kind=="class" and C.Classes[id] and d.OwnedClasses[tostring(id)] then
  for _,v in d.EquippedSlots do if v==id then notify(p,"⭐ Essa classe já está equipada.","info") return end end
  d.EquippedSlots[d.SelectedSlot]=id d.Class=d.EquippedSlots[1]
 elseif kind=="unequip" then d.EquippedSlots[d.SelectedSlot]=0 d.Class=d.EquippedSlots[1]
 elseif kind=="spin" and os.clock()-(rt.LastSpin or -10)>3 then
  local lucky=id==1 if lucky then if d.LuckySpins<1 then return end d.LuckySpins-=1
  elseif d.Spins>0 then d.Spins-=1 elseif not spend(p,d,"Gems",10) then return end
  rt.LastSpin=os.clock() local picked=E.RollClass(d.SpinCount,lucky,rng)
  d.SpinCount=if picked>=9 then 0 else d.SpinCount+1 d.OwnedClasses[tostring(picked)]=true
  for slot,cl in d.EquippedSlots do if cl==picked then d.EquippedSlots[slot]=0 end end
  d.EquippedSlots[d.SelectedSlot]=picked d.Class=d.EquippedSlots[1] Effect:FireClient(p,"roll",{Class=picked})
 elseif kind=="skin" and C.Skins[id] and d.OwnedSkins[tostring(id)] then d.Skin=id
 elseif kind=="equiptool" and d.OwnedTools[tostring(id)] then d.Tool=id d.ToolLevel=d.ToolLevels[tostring(id)] or 1
 elseif kind=="box" then S.Box(p,id)
 elseif kind=="daily" then local day=math.floor(os.time()/86400) if d.Daily~=day then d.Streak=if d.Daily==day-1 then d.Streak%7+1 else 1 d.Daily=day reward(p,d,C.Daily[d.Streak]) end
 elseif kind=="reward" and C.Rewards[id] then if d.Playtime>=C.Rewards[id].Seconds and not d.Claims[tostring(id)] then d.Claims[tostring(id)]=true reward(p,d,C.Rewards[id]) end
 elseif kind=="boost" then S.BuyBoost(p,id)
 elseif kind=="marketOffer" then S.OfferMarket(p,id)
 elseif kind=="marketConfirm" then S.ConfirmMarket(p,id)
 elseif kind=="wax" and r then local mods=E.Modifiers(d,r,os.time()) local now=workspace:GetServerTimeNow() if mods.Classes[9] and now-(rt.LastWax or -100)>20 then rt.LastWax=now rt.WaxUntil=now+10 Effect:FireClient(p,"wax",{Until=rt.WaxUntil}) end
 end
 S.Preserve(p) S.Push(p)
end
function S.Join(p)
 local ticket=Travel.ReadArrival(p)
 local studioWorkshop=Travel.IsWorkshop and Run:IsStudio()
 if Travel.IsWorkshop and not ticket and not studioWorkshop then
  Travel.GoToLobby(p,function(player) player:Kick("Inicie a partida pelo lobby de Limpe um Diamante.") end)
  return
 end
 -- Se o save de saída anterior falhou, ele é concluído antes de carregar o
 -- perfil de novo. A chave é o UserId, não o objeto Player, para sobreviver
 -- a uma saída e entrada rápida no mesmo servidor.
 local pending=S.Closing[p.UserId]
 if pending then
  if not P.Save(pending,true) then
   p:Kick("Não foi possível concluir o salvamento anterior. Tente entrar novamente em instantes.")
   return
  end
  S.Closing[p.UserId]=nil
 end
 local pr,err=P.Load(p,ticket~=nil or Travel.IsReturn(p))
 if not pr then p:Kick(err) return end
 if not p.Parent then P.Save(pr,true) return end
 S.Profiles[p]=pr
 S.Closing[p.UserId]=nil
 S.Runtime[p]={Mode=if ticket then "Arriving" else "Lobby",NextChapter=1,
  TravelMessage=if ticket then "👥 Preparando a partida…" else nil}
 local d=pr.Data if d.LastSeen and os.time()-d.LastSeen>43200 then d.Playtime=0 d.Claims={} end
 local stats=Instance.new("Folder") stats.Name="leaderstats" stats.Parent=p
 for _,name in {"Gemas","Diamantes"} do local value=Instance.new("NumberValue") value.Name=name value.Parent=stats end
 local function character(ch)
  ch:WaitForChild("HumanoidRootPart") local rt=S.Runtime[p] if not rt then return end
  ch:PivotTo(if rt.Run then rt.Run.Plot.Entry.CFrame*CFrame.new(0,3,0) else CFrame.new(W.LobbyPosition))
 end
 p.CharacterAdded:Connect(character) if p.Character then task.spawn(character,p.Character) end S.Push(p)
 if pr.Recovered then notify(p,"♻️ Seu progresso foi recuperado de uma cópia de segurança.","info") end
 if ticket then acceptArrival(p,ticket) elseif studioWorkshop then S.EnterWorkshop({Host=p,Members={p},Chapter=1}) end
end
function S.Leave(p)
 S.Preserve(p) S.CancelQueue(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if pr then S.Closing[p.UserId]=pr pr.Data.LastSeen=os.time() end
 if rt and rt.Run then local r=rt.Run r.Members[p]=nil if not next(r.Members) then S.Runs[r.Plot:GetAttribute("Index")]=nil r.Plot:SetAttribute("Owner",0) end end
 S.Profiles[p]=nil S.Runtime[p]=nil
 if not pr then return end
 if P.Save(pr,true) then
  if S.Closing[p.UserId]==pr then S.Closing[p.UserId]=nil end
  return
 end
 warn("Diamond profile save failed: "..p.UserId)
 -- Mantém o perfil em S.Closing e tenta novamente. O BindToClose também
 -- inclui esses perfis, então um shutdown não perde a última tentativa.
 task.spawn(function()
  for attempt=2,6 do
   task.wait(attempt*2)
   if S.Closing[p.UserId]~=pr then return end
   if P.Save(pr,true) then
    if S.Closing[p.UserId]==pr then S.Closing[p.UserId]=nil end
    return
   end
  end
  -- Mantém o perfil em S.Closing para o BindToClose tentar uma última vez.
  warn("Diamond profile save failed permanently: "..p.UserId)
 end)
end
function S.Tick(dt)
 local now=workspace:GetServerTimeNow()
 if not Travel.IsWorkshop then stepEntry(now) end
 for _,q in S.Queues do
  if not q.Starting then if not q.Entry and q.Expires<=now then S.CancelQueue(q.Host) elseif q.ReadyAt>0 and q.ReadyAt<=now then task.spawn(S.EnterWorkshop,q) end end
 end
 for p,pr in S.Profiles do
  local d=pr.Data local rt=S.Runtime[p] d.Playtime+=dt
  local ch=p.Character
  if ch then
   local mult=E.Modifiers(d,rt.Run,os.time()).Walk
   local manager=ch:FindFirstChildOfClass("ControllerManager") local hum=ch:FindFirstChildOfClass("Humanoid")
   if manager then manager.BaseMoveSpeed=16*mult elseif hum then hum.WalkSpeed=16*mult end
   local root=ch:FindFirstChild("HumanoidRootPart")
   if root and root.Position.Y < -28 then
    ch:PivotTo(if rt.Run then rt.Run.Plot.Entry.CFrame*CFrame.new(0,3,0) else CFrame.new(W.LobbyPosition))
    root.AssemblyLinearVelocity=Vector3.zero
   end
  end
  if p:FindFirstChild("leaderstats") then p.leaderstats.Gemas.Value=d.Gems p.leaderstats.Diamantes.Value=d.Completed end
  if rt.Run and rt.Mode=="Workshop" then
   local _,_,mods=S.Powers(d,rt.Run)
   if mods.Classes[1] and now-(rt.LastElbow or 0)>=1.25 then rt.LastElbow=now S.Manual(p,nil,true) end
   if mods.Classes[12] and now-(rt.LastClone or 0)>=.5 then rt.LastClone=now S.Manual(p,nil,true) end
  end
 end
 for _,r in S.Runs do if not r.Reserved then
  if not r.Finished and not r.Delivered then r.Elapsed+=dt end
  if not r.Finished and not r.Delivered then for k,owned in r.Machines do
   local item=E.Catalog(r).Machines[tonumber(k)]
   if owned and item and item.Power then
    r.Timers[k]=(r.Timers[k] or 0)+dt
    if r.Timers[k]>=item.Interval then r.Timers[k]-=item.Interval
     local memberCount=0 for _ in r.Members do memberCount+=1 end
     local scale=if memberCount>0 then 1/memberCount else 1
     for p in r.Members do local pr=S.Profiles[p] if pr then
      local mods=E.Modifiers(pr.Data,r,os.time()) local amount=S.AddProgress(p,item.Power*mods.Auto,false,1,scale)
      if amount>0 then Effect:FireClient(p,"hit",{Amount=amount,Position=r.Plot.DiamondTarget.Position+Vector3.new(rng:NextNumber(-3,3),rng:NextNumber(-2,3),rng:NextNumber(-2,2)),Machine=tonumber(k)}) end
     end end
    end
   end
  end end
  if r.Progress~=r.Plot:GetAttribute("Progress") then syncProgress(r) end
 end end
 for p in S.Profiles do S.Push(p) end
 local lobby=workspace.DiamondWorld:FindFirstChild("Lobby")
 if lobby then
  for _,field in {"Gems","Wins"} do
   local list={} for p,pr in S.Profiles do table.insert(list,{Name=p.DisplayName,Value=if field=="Gems" then pr.Data.Gems else pr.Data.Completed}) end
   table.sort(list,function(a,b) return a.Value>b.Value end)
   local text=if field=="Gems" then "💎 GEMAS • NESTE SERVIDOR\n" else "🏆 DIAMANTES • NESTE SERVIDOR\n"
   for i=1,math.min(5,#list) do text..="\n"..i..". "..list[i].Name.." • "..C.Format(list[i].Value) end
   lobby["Leaderboard"..field].Sign.Text.Text=text
  end
 end
end
function S.Start()
 if S.Started then return end S.Started=true
 local lobby=workspace:WaitForChild("DiamondWorld"):WaitForChild("Lobby")
 if not Travel.IsWorkshop then
  entryDecor=Atrium.Prepare(lobby)
  startPad=lobby:WaitForChild("StartPad")
 end
 Players.PlayerAdded:Connect(S.Join) Players.PlayerRemoving:Connect(S.Leave)
 for _,p in Players:GetPlayers() do task.spawn(S.Join,p) end
 if not Travel.IsWorkshop then MuseumStore.Start() end
 Action.OnServerEvent:Connect(function(p,kind,id,hit) if kind=="clean" then S.Clean(p,id,hit) else S.Handle(p,kind,id) end end)
 game:GetService("ProximityPromptService").PromptTriggered:Connect(function(prompt,p)
  local rt=S.Runtime[p] if not rt or rt.Mode=="Travel" or rt.Mode=="Arriving" or not near(p,prompt.Parent,14) then return end
  local kind,id=prompt:GetAttribute("Kind"),prompt:GetAttribute("Id")
  if kind=="menu" then Effect:FireClient(p,"menu",{Page=({"Melhorias","Loja","Classes","Visuais","Recompensas"})[id]})
  elseif kind=="startzone" and startPad then
   local root=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
   if root then S.EnterStartZone(p,startPad,root.Position,workspace:GetServerTimeNow(),true) end
  elseif kind=="host" then if rt.Mode=="Lobby" then Effect:FireClient(p,"menu",{Page="Iniciar"}) end
  elseif kind=="boxmenu" then Effect:FireClient(p,"menu",{Page="Caixas",Id=id})
  elseif kind=="museum" and rt.Mode=="Lobby" then if p.Character then p.Character:PivotTo(CFrame.new(-220,3,187)) end
  elseif kind=="museumexit" then S.ReturnToLobby(p)
  elseif kind=="lobby" then Effect:FireClient(p,"menu",{Page="Voltar"})
  else S.Offer(p,prompt) end
 end)
 task.spawn(function() while true do task.wait(.5) local ok,err=xpcall(function() S.Tick(.5) end,debug.traceback) if not ok then warn(err) end end end)
 task.spawn(function() while true do task.wait(60) for p,pr in S.Profiles do S.Preserve(p) pr.Data.LastSeen=os.time() task.spawn(function() if not P.Save(pr,false) then notify(p,"💾 Salvamento indisponível. Tentando novamente…","error") end end) end end end)
 game:BindToClose(function()
  local pending={} for p,pr in S.Profiles do S.Preserve(p) pr.Data.LastSeen=os.time() pending[pr]=true end for _,pr in S.Closing do pending[pr]=true end
  local waiting=0 for pr in pending do waiting+=1 task.spawn(function() P.Save(pr,true) waiting-=1 end) end
  local deadline=os.clock()+25 while waiting>0 and os.clock()<deadline do task.wait(.1) end
 end)
end
return S
