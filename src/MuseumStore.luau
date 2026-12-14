-- Museu persistente: guarda o melhor tempo de cada jogador e mostra os
-- quatro melhores no museu do lobby. O museu da oficina continua mostrando
-- o diamante do run atual; este módulo cuida do legado entre servidores.
local DataStoreService=game:GetService("DataStoreService")
local RunService=game:GetService("RunService")
local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")

local M={}
local G=ReplicatedStorage:WaitForChild("DiamondGame")
local Art=require(G:WaitForChild("ArtLibrary"))
local Generator=G:WaitForChild("DiamondGenerator")
local suffix=if RunService:IsStudio() then "_Studio" else ""
local store=DataStoreService:GetDataStore("DiamondMuseum_v1"..suffix)
local topStore=DataStoreService:GetOrderedDataStore("DiamondMuseumTop_v1"..suffix)
local started=false
local refreshing=false

local function scoreFor(run)
 local elapsed=math.max(1,math.floor(tonumber(run.Elapsed) or 0))
 return elapsed,math.max(1,1000000-elapsed)
end

function M.Save(userId,displayName,run,data)
 if type(userId)~="number" or type(run)~="table" then return false end
 local key="User_"..userId
 local elapsed,score=scoreFor(run)
 local record={
  UserId=userId,
  Name=string.sub(tostring(displayName or "Anônimo"),1,24),
  Elapsed=elapsed,
  Score=score,
  At=os.time(),
  Chapter=tonumber(run.Chapter) or 1,
  Gems=tonumber(data and data.Gems) or 0,
  Completed=tonumber(data and data.Completed) or 0,
 }
 local ok,saved=pcall(function()
  return store:UpdateAsync(key,function(old)
   if type(old)=="table" and (tonumber(old.Score) or 0)>=score then return old end
   return record
  end)
 end)
 if not ok then
  warn(("MuseumStore: falha ao salvar User_%d: %s"):format(userId,tostring(saved)))
  return false
 end
 if type(saved)=="table" then
  local okTop,errTop=pcall(function() topStore:SetAsync(key,tonumber(saved.Score) or score) end)
  if not okTop then
   warn(("MuseumStore: falha ao atualizar o ranking de User_%d: %s"):format(userId,tostring(errTop)))
  end
 end
 return true
end

local function setPlaque(plaque,text)
 local sign=plaque and plaque:FindFirstChild("Sign")
 local label=sign and sign:FindFirstChild("Text")
 if label and label:IsA("TextLabel") then label.Text=text end
end

local function makeExhibit(museum,name,position)
 local gem=Art.Exhibit(museum,name,position)
 if gem then return gem end
 local ok,model=pcall(function()
  local m=Instance.new("ProceduralModel")
  m.Name=name
  m.Generator=Generator
  m.Size=Vector3.new(9,7,9)
  m:SetAttribute("Radius",2.2)
  m.Parent=museum
  m:PivotTo(CFrame.new(position))
  return m
 end)
 if not ok then return nil end
 task.spawn(function()
  local okGeneration=pcall(function() model:WaitForGenerationAsync() end)
  if not okGeneration or not model.Parent then return end
  for _,v in model:GetDescendants() do
   if v:GetAttribute("Dirt") then
    v:Destroy()
   elseif v:GetAttribute("CoreGlow") then
    v.Transparency=.52
    local light=v:FindFirstChild("AuraLight")
    local sparkle=v:FindFirstChild("AuraSparkle")
    if light then light.Brightness=1.2 end
    if sparkle then sparkle.Rate=10 end
   end
   if v.Name=="CrystalFacet" then
    v.Material=Enum.Material.SmoothPlastic
    v.Transparency=.04
    v.Reflectance=.24
   end
  end
 end)
 return model
end

function M.LoadTop(count)
 local ok,pages=pcall(function() return topStore:GetSortedAsync(false,count) end)
 if not ok or not pages then return {} end
 local okPage,entries=pcall(function() return pages:GetCurrentPage() end)
 if not okPage or type(entries)~="table" then return {} end
 local list={}
 for _,entry in entries do
  if type(entry)=="table" and entry.key then
   local okRecord,record=pcall(function() return store:GetAsync(entry.key) end)
   if okRecord and type(record)=="table" then table.insert(list,record) end
  end
 end
 return list
end

local function refresh()
 if refreshing then return end
 refreshing=true
 local ok,err=pcall(function()
  local world=workspace:FindFirstChild("DiamondWorld")
  local museum=world and world:FindFirstChild("Museum")
  if not museum then return end
  local top=M.LoadTop(4)
  if #top==0 then return end
  for i=1,4 do
   local old=museum:FindFirstChild("Collection"..i)
   if old then old:Destroy() end
   local plaque=museum:FindFirstChild("Plaque"..i)
   local pedestal=museum:FindFirstChild("Pedestal"..i)
   local record=top[i]
   if record and pedestal then
    local position=pedestal.Position+Vector3.new(0,3.70,0)
    makeExhibit(museum,"Collection"..i,position)
    setPlaque(plaque,("💎 %s\n%s · %ds"):format(
     string.sub(tostring(record.Name or "Anônimo"),1,18),
     os.date("%d/%m/%Y",tonumber(record.At) or os.time()),
     tonumber(record.Elapsed) or 0))
   else
    setPlaque(plaque,"💎 AGUARDANDO DIAMANTE")
   end
  end
 end)
 refreshing=false
 if not ok then warn("MuseumStore: falha ao atualizar o museu: "..tostring(err)) end
end

function M.Refresh() refresh() end

function M.Start()
 if started then return end
 started=true
 task.spawn(function()
  task.wait(3)
  refresh()
  while true do
   task.wait(300)
   refresh()
  end
 end)
 Players.PlayerAdded:Connect(function() task.delay(3,refresh) end)
end

return M
