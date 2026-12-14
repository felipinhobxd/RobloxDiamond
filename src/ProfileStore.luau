local P={}
local DS=game:GetService("DataStoreService")
local HTTP=game:GetService("HttpService")
local Run=game:GetService("RunService")
local name=if Run:IsStudio() then "DiamondCleaner_Studio_v1" else "DiamondCleaner_v1"
local store=DS:GetDataStore(name)
local session=game.JobId..HTTP:GenerateGUID(false)
function P.New()
 return {Version=2,Cash=0,Shine=0,Gems=0,Tool=1,ToolLevel=1,Area=1,Class=0,Skin=1,Cycle=1,Progress=0,Completed=0,TotalManual=0,TotalEarned=0,TotalConverted=0,Playtime=0,Daily=0,Streak=0,Spins=2,LuckySpins=0,SpinCount=0,Boxes=2,PremiumBoxes=0,Machines={},Upgrades={0,0,0,0,0,0,0,0},OwnedClasses={},OwnedSkins={['1']=true},Claims={},Tutorial=false,RaceWins=0,PendingCash=0,EquippedSlots={0,0,0,0},ClassSlots=1,SelectedSlot=1,OwnedTools={['1']=true},ToolLevels={['1']=1},Boosts={}}
end
function P.Copy(t)
 local o={} for k,v in t do o[k]=if type(v)=="table" then P.Copy(v) else v end return o
end
function P.Migrate(d)
 if (d.Version or 1)<2 then
  d.LegacyBuild={Tool=d.Tool,Area=d.Area,Machines=P.Copy(d.Machines),Upgrades=P.Copy(d.Upgrades),Class=d.Class}
  local u=d.Upgrades d.Upgrades={math.min(10,u[1]*2),0,math.min(10,math.floor(u[2]*1.6)),math.min(10,u[3]*2),math.min(10,u[4]*3),0,0,0}
  d.Class=({0,2,4,3,12})[d.Class] or 0 d.OwnedClasses={} if d.Class>0 then d.OwnedClasses[tostring(d.Class)]=true end
  d.EquippedSlots={d.Class,0,0,0} d.OwnedTools={} d.ToolLevels={}
  d.Tool=math.min(d.Tool,5) for i=1,d.Tool do d.OwnedTools[tostring(i)]=true d.ToolLevels[tostring(i)]=if i==d.Tool then d.ToolLevel else 1 end
  local machines={} for k,v in d.Machines do if v>0 then machines[k]=true end end
  local areas={} for i=1,d.Area do areas[tostring(i)]=true end
  d.Run={Progress=d.Progress,Machines=machines,Areas=areas,Rate=0,Speed=0,Built=d.TotalConverted>0,Chapter=1}
  d.Version=2
 end
 for k,v in P.New() do if d[k]==nil then d[k]=if type(v)=="table" then P.Copy(v) else v end end
 return d
end
local function loadOnce(player)
 local key="User_"..player.UserId
 local locked=false
 local ok,record=pcall(function()
  return store:UpdateAsync(key,function(old)
   if old and old.Lock and old.Lock.Id~=session and old.Lock.Until>os.time() then locked=true return nil end
   local d=if old then old.Data else P.New()
   if type(d)~="table" then return nil end
   P.Migrate(d)
   return {Data=d,Lock={Id=session,Until=os.time()+180}}, {player.UserId}
  end)
 end)
 if not ok then return nil,"Não foi possível carregar seus dados. Tente entrar novamente." end
 if locked or not record then return nil,"Seu progresso está aberto em outro servidor. Aguarde alguns segundos.",locked end
 return {Data=record.Data,Key=key,Player=player,Saving=false,Released=false,LastSave=os.time()}
end
function P.Load(player, arrivingFromAnotherPlace)
 local profile,message,locked=loadOnce(player)
 if not arrivingFromAnotherPlace then return profile,message end

 -- The old server releases the profile after Roblox removes the departing player.
 for _,delay in {.5,1,2,3,4,5} do
  if profile or not locked or not player.Parent then break end
  task.wait(delay)
  profile,message,locked=loadOnce(player)
 end
 return profile,message
end
function P.Save(profile,release)
 if profile.Released then return release==true end
 local deadline=os.clock()+20
 while profile.Saving and os.clock()<deadline do task.wait(.1) end
 if profile.Released then return release==true end
 if profile.Saving then return false end
 profile.Saving=true
 local data=P.Copy(profile.Data)
 local success=false
 for attempt=1,3 do
  local ok,result=pcall(function()
   return store:UpdateAsync(profile.Key,function(old)
    if not old or not old.Lock or old.Lock.Id~=session then return nil end
    return {Data=data,Lock=if release then nil else {Id=session,Until=os.time()+180}}, {profile.Player.UserId}
   end)
  end)
  if ok and result then success=true break end
  task.wait(attempt)
 end
 profile.Saving=false
 if success then profile.LastSave=os.time() if release then profile.Released=true end end
 return success
end
return P
