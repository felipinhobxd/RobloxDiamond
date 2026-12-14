local P={}
local DS=game:GetService("DataStoreService")
local HTTP=game:GetService("HttpService")
local Run=game:GetService("RunService")
local name=if Run:IsStudio() then "DiamondCleaner_Studio_v1" else "DiamondCleaner_v1"
local store=DS:GetDataStore(name)
local backupStore=DS:GetDataStore(name.."_backup")
local session=game.JobId..HTTP:GenerateGUID(false)
local LOCK_SECONDS=180
-- O autosave acontece a cada 60 s. Uma margem de 150 s evita que dois
-- servidores assumam o mesmo perfil durante uma oscilação do DataStore.
local HEARTBEAT_STALE=150

function P.New()
 return {Version=2,Cash=0,Shine=0,Gems=0,Tool=1,ToolLevel=1,Area=1,Class=0,Skin=1,Cycle=1,Progress=0,Completed=0,TotalManual=0,TotalEarned=0,TotalConverted=0,Playtime=0,Daily=0,Streak=0,Spins=2,LuckySpins=0,SpinCount=0,Boxes=2,PremiumBoxes=0,Machines={},Upgrades={0,0,0,0,0,0,0,0},OwnedClasses={},OwnedSkins={['1']=true},Claims={},Tutorial=false,RaceWins=0,PendingCash=0,EquippedSlots={0,0,0,0},ClassSlots=1,SelectedSlot=1,OwnedTools={['1']=true},ToolLevels={['1']=1},Boosts={}}
end
function P.Copy(t)
 local o={}
 for k,v in t do
  o[k]=if type(v)=="table" then P.Copy(v) else v
 end
 return o
end
function P.Migrate(d)
 d.Version=tonumber(d.Version) or 1
 d.Machines=if type(d.Machines)=="table" then d.Machines else {}
 d.Upgrades=if type(d.Upgrades)=="table" then d.Upgrades else {}
 d.Tool=tonumber(d.Tool) or 1
 d.ToolLevel=tonumber(d.ToolLevel) or 1
 d.Area=tonumber(d.Area) or 1
 d.Class=tonumber(d.Class) or 0
 d.Progress=tonumber(d.Progress) or 0
 d.TotalConverted=tonumber(d.TotalConverted) or 0
 if d.Version<2 then
  d.LegacyBuild={Tool=d.Tool,Area=d.Area,Machines=P.Copy(d.Machines),Upgrades=P.Copy(d.Upgrades),Class=d.Class}
  local u=d.Upgrades
  d.Upgrades={math.min(10,(tonumber(u[1]) or 0)*2),0,math.min(10,math.floor((tonumber(u[2]) or 0)*1.6)),math.min(10,(tonumber(u[3]) or 0)*2),math.min(10,(tonumber(u[4]) or 0)*3),0,0,0}
  d.Class=({0,2,4,3,12})[d.Class] or 0 d.OwnedClasses={} if d.Class>0 then d.OwnedClasses[tostring(d.Class)]=true end
  d.EquippedSlots={d.Class,0,0,0} d.OwnedTools={} d.ToolLevels={}
  d.Tool=math.min(d.Tool,5) for i=1,d.Tool do d.OwnedTools[tostring(i)]=true d.ToolLevels[tostring(i)]=if i==d.Tool then d.ToolLevel else 1 end
  local machines={} for k,v in d.Machines do if (tonumber(v) or 0)>0 then machines[k]=true end end
  local areas={} for i=1,d.Area do areas[tostring(i)]=true end
  d.Run={Progress=d.Progress,Machines=machines,Areas=areas,Rate=0,Speed=0,Built=d.TotalConverted>0,Chapter=1}
  d.Version=2
 end
 for k,v in P.New() do if d[k]==nil then d[k]=if type(v)=="table" then P.Copy(v) else v end end
 return d
end

local function lock(now)
 return {Id=session,Until=now+LOCK_SECONDS,Heartbeat=now}
end

-- A lock ativa normalmente é renovada a cada autosave (60 s). Se o heartbeat
-- ficar velho, o servidor anterior provavelmente morreu e a sessão pode ser
-- recuperada sem esperar os 180 s completos.
local function canTake(old,now)
 local lease=type(old)=="table" and old.Lock
 if type(lease)=="table" and lease.Id~=session and (tonumber(lease.Until) or 0)>now then
  local heartbeat=tonumber(lease.Heartbeat) or now
  return now-heartbeat>=HEARTBEAT_STALE
 end
 return true
end

local function profileFrom(record,player,key,recovered)
 return {Data=record.Data,Key=key,Player=player,Saving=false,Released=false,LastSave=os.time(),SaveCount=0,Recovered=recovered==true}
end

local function recover(player,key)
 -- Só usa o backup quando o registro principal está ausente/corrompido.
 -- Se a leitura do principal falhar por instabilidade, não sobrescrevemos
 -- progresso bom com uma cópia antiga.
 local okMain,current=pcall(function() return store:GetAsync(key) end)
 if not okMain then return nil end
 if type(current)=="table" and type(current.Data)=="table" then return nil end
 local ok,data=pcall(function() return backupStore:GetAsync(key) end)
 if not ok or type(data)~="table" then return nil end
 local migrated=pcall(P.Migrate,data)
 if not migrated then return nil end
 local okWrite,record=pcall(function()
  return store:UpdateAsync(key,function(old)
   local now=os.time()
   if not canTake(old,now) then return nil end
   return {Data=data,Lock=lock(now)},{player.UserId}
  end)
 end)
 if not okWrite or not record then return nil end
 return profileFrom(record,player,key,true)
end

local function loadOnce(player)
 local key="User_"..player.UserId
 -- Lê o registro antes de criar um perfil novo. Se ele estiver ausente ou
 -- corrompido, o backup tem prioridade; se a leitura falhar por instabilidade,
 -- não sobrescrevemos nada.
 local okRead,current=pcall(function() return store:GetAsync(key) end)
 if not okRead then
  return nil,"Não foi possível carregar seus dados. Tente entrar novamente."
 end
 if type(current)~="table" or type(current.Data)~="table" then
  local recovered=recover(player,key)
  if recovered then return recovered end
 end
 local locked=false
 local corrupt=false
 local ok,record=pcall(function()
  return store:UpdateAsync(key,function(old)
   local now=os.time()
   if not canTake(old,now) then locked=true return nil end
   if old~=nil and (type(old)~="table" or type(old.Data)~="table") then
    corrupt=true return nil
   end
   local d=if old then old.Data else P.New()
   P.Migrate(d)
   return {Data=d,Lock=lock(now)},{player.UserId}
  end)
 end)
 if not ok then
  local recovered=recover(player,key)
  if recovered then return recovered end
  return nil,"Não foi possível carregar seus dados. Tente entrar novamente."
 end
 if corrupt then
  local recovered=recover(player,key)
  if recovered then return recovered end
  return nil,"Seu progresso está corrompido e não há backup válido. Contate o suporte."
 end
 if locked or not record then return nil,"Seu progresso está aberto em outro servidor. Aguarde alguns segundos.",locked end
 return profileFrom(record,player,key,false)
end

function P.Load(player,arrivingFromAnotherPlace)
 local profile,message,locked=loadOnce(player)
 -- Ao chegar de outro lugar, o servidor antigo pode estar terminando de salvar.
 -- Também damos uma janela curta para quem caiu e voltou rápido.
 local delays=if arrivingFromAnotherPlace then {.5,1,2,3,4,5} else {.5,1,2}
 for _,delay in delays do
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
 if profile.Saving then
  warn(("ProfileStore: save já em andamento para %s"):format(profile.Key))
  return false
 end
 profile.Saving=true
 local data=P.Copy(profile.Data)
 local success=false
 local lastError="sem resposta"
 for attempt=1,3 do
  local ok,result=pcall(function()
   return store:UpdateAsync(profile.Key,function(old)
    if not old or not old.Lock or old.Lock.Id~=session then return nil end
    return {Data=data,Lock=if release then nil else lock(os.time())},{profile.Player.UserId}
   end)
  end)
  if ok and result then success=true break end
  if not ok then lastError=tostring(result) end
  task.wait(attempt)
 end
 profile.Saving=false
 if not success then
  warn(("ProfileStore: falha ao salvar %s: %s"):format(profile.Key,lastError))
  return false
 end
 profile.LastSave=os.time()
 profile.SaveCount=(profile.SaveCount or 0)+1
 if release then profile.Released=true end
 local writeBackup=function()
  local okBackup,err=pcall(function() backupStore:SetAsync(profile.Key,data) end)
  if not okBackup then warn(("ProfileStore: falha ao gravar backup de %s: %s"):format(profile.Key,tostring(err))) end
 end
 if release then
  writeBackup()
 elseif profile.SaveCount%5==0 then
  task.spawn(writeBackup)
 end
 return true
end
return P
