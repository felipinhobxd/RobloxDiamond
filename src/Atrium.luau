local W = require(script.Parent.WorldFactory)
local Atrium = {}

Atrium.Capacity = 4
Atrium.StartDelay = 12
Atrium.Spawn = Vector3.new(-220,3,126)
Atrium.Entry = Vector3.new(-220,.31,95)

local navy=Color3.fromRGB(26,45,58)
local dark=Color3.fromRGB(19,34,44)
local slate=Color3.fromRGB(53,78,90)
local teal=Color3.fromRGB(78,227,216)
local amber=Color3.fromRGB(233,189,98)
local white=Color3.fromRGB(255,240,213)
local green=Color3.fromRGB(47,127,104)
local leaves=Color3.fromRGB(57,159,114)
local metal, neon=Enum.Material.Metal, Enum.Material.Neon

local function freeze(p)
 p.CanCollide=false
 p.CanTouch=false
 p.CanQuery=false
 p.CastShadow=false
 return p
end

local function text(part,name,face,value,color)
 local label=W.Label(part,value,face)
 label.Font=Enum.Font.GothamBold
 label.TextColor3=color or white
 label.Parent.Name=name
 label.Parent.LightInfluence=.13
 return label
end

local function shift(piece,to)
 if piece and piece:IsA("BasePart") then piece.CFrame=CFrame.new(to)*piece.CFrame.Rotation end
end

local function styleStall(lobby,name,x,z,turn,accent)
 local stall=lobby:FindFirstChild(name)
 if not stall or not stall:IsA("Model") then return end
 local pivot=stall:GetPivot()
 local bounds=stall:GetBoundingBox()
 local offset=pivot:ToObjectSpace(bounds)
 stall:PivotTo(CFrame.new(x,bounds.Y,z)*CFrame.Angles(0,turn,0)*offset:Inverse())
 local stripe=0
 for _,obj in stall:GetDescendants() do
  if obj:IsA("BasePart") then
   if obj.Name=="Awning" then
    stripe+=1
    obj.Color=if stripe%2==0 then white else accent
   elseif obj.Name=="Counter" then
    obj.Color=navy
    obj.Material=Enum.Material.SmoothPlastic
   elseif obj.Name=="SignBoard" then
    obj.Color=dark
    local face=obj:FindFirstChildOfClass("SurfaceGui")
    local title=face and face:FindFirstChildOfClass("TextLabel")
    if title then title.TextColor3=accent title.Font=Enum.Font.GothamBold end
   elseif obj.Name=="Post" then
    obj.Color=slate
    obj.Material=metal
   end
  end
 end
end

local function refreshServices(lobby,decor)
 local gift=lobby:FindFirstChild("DailyGift")
 local ribbon=lobby:FindFirstChild("Ribbon")
 if gift and ribbon then
  ribbon.Position=gift.Position
  gift.Color=Color3.fromRGB(54,138,131)
  ribbon.Color=amber
 end
 if gift and not decor:FindFirstChild("RecompensasDiarias") then
  local plaque=freeze(W.Part(decor,"RecompensasDiarias",Vector3.new(8.8,1.35,.24),CFrame.new(gift.Position+Vector3.new(0,3.95,-2.55)),navy,metal))
  text(plaque,"North",Enum.NormalId.Front,"RECOMPENSA DIÁRIA",white)
  text(plaque,"South",Enum.NormalId.Back,"RECOMPENSA DIÁRIA",white)
 end
 local museum=lobby:FindFirstChild("MuseumPad")
 if museum then
  museum.Color=slate
  museum.Material=Enum.Material.Slate
  if not decor:FindFirstChild("Museu • friso") then
   local trim=freeze(W.Part(decor,"Museu • friso",Vector3.new(12.2,.08,12.2),museum.CFrame*CFrame.new(0,.02,0),amber,metal))
   trim.CastShadow=false
  end
 end
 local sign=lobby:FindFirstChild("MuseumSign")
 if sign then
  sign.Color=navy
  local mark=sign:FindFirstChildOfClass("SurfaceGui")
  local title=mark and mark:FindFirstChildOfClass("TextLabel")
  if title then title.Text="MUSEU DAS FACETAS" title.TextColor3=amber title.Font=Enum.Font.GothamBold end
 end
end

function Atrium.Prepare(lobby)
 local present=lobby:FindFirstChild("PracaDasFacetas")
 local pad=lobby:FindFirstChild("StartPad")
 if present then refreshServices(lobby,present) return present end
 if not pad then return nil end

 local crowd=Instance.new("Model")
 crowd.Name="PracaDasFacetas"
 crowd.ModelStreamingMode=Enum.ModelStreamingMode.Atomic
 local x0=-220
 local function p(n,x,y,z,sx,sy,sz,color,mat,rotation,shape)
  return freeze(W.Part(crowd,n,Vector3.new(sx,sy,sz),CFrame.new(x0+x,y,z)*(rotation or CFrame.identity),color,mat,shape))
 end

 pad.Color=navy
 pad.Material=Enum.Material.Slate
 pad.Size=Vector3.new(25,.55,18)
 pad.CFrame=CFrame.new(Atrium.Entry)
 local entryPrompt=pad:FindFirstChildOfClass("ProximityPrompt")
 if entryPrompt then
  entryPrompt:SetAttribute("Kind","startzone")
  entryPrompt.ActionText="Entrar na partida"
  entryPrompt.ObjectText="Plataforma do ateliê"
  entryPrompt.MaxActivationDistance=8
 end
 local spawn=lobby:FindFirstChild("LobbySpawn")
 if spawn then shift(spawn,Vector3.new(Atrium.Spawn.X,.05,Atrium.Spawn.Z)) end

 styleStall(lobby,"Melhorias",-246,111,.34,Color3.fromRGB(128,202,247))
 styleStall(lobby,"Classes",-247,90,.38,Color3.fromRGB(133,218,151))
 styleStall(lobby,"Loja",-194,111,-.34,Color3.fromRGB(247,188,76))
 styleStall(lobby,"Visuais",-193,90,-.38,Color3.fromRGB(195,157,239))
 shift(lobby:FindFirstChild("DailyGift"),Vector3.new(-247,3,133))
 shift(lobby:FindFirstChild("MuseumPad"),Vector3.new(-269,.4,116))
 shift(lobby:FindFirstChild("MuseumSign"),Vector3.new(-269,6,109.8))

 for i=1,3 do
  local box=lobby:FindFirstChild("SkinBox"..i)
  if box then
   local original=box.Position
   local delta=Vector3.new(-203+(i-1)*10,3,134)-original
   for _,adjacent in lobby:GetChildren() do
    if adjacent:IsA("BasePart") and (adjacent.Name=="BoxSign" or adjacent.Name=="BoxBand") and math.abs(adjacent.Position.X-original.X)<.6 then
     adjacent.Position+=delta
    end
   end
   box.Position+=delta
  end
 end

 local older=lobby:FindFirstChild("StartSign")
 if older then
  local sign=older:FindFirstChild("Sign")
  local label=sign and sign:FindFirstChild("Text")
  if label then label.Text="OFICINA DAS FACETAS" end
 end

 p("Faixa da chegada",0,.075,113.5,14,.17,29,slate,Enum.Material.Slate)
 for _,side in {-1,1} do
  p("Borda do caminho",side*6.98,.175,113.5,.14,.05,28.9,amber,metal)
  p("Passeio lateral",side*18.2,.082,108,22,.16,4.3,Color3.fromRGB(97,119,123),Enum.Material.Slate)
  p("Faixa lateral",side*18.2,.174,110.13,21.7,.04,.11,amber,metal)
  p("Borda da plataforma",side*12.27,.61,95,.18,.09,17.5,teal,neon)
 end
 for _,z in {86.26,103.74} do p("Moldura",0,.61,z,24.56,.09,.18,amber,metal) end
 for _,z in {108,115.5,122.8} do
  for _,side in {-1,1} do
   p("Seta de piso",side*.91,.167,z,2.4,.041,.24,teal,neon,CFrame.Angles(0,-side*.52,0))
  end
 end

 local foot=CFrame.Angles(0,0,math.pi/2)
 for i=1,Atrium.Capacity do
  local x=(i-2.5)*5.35
  p("Círculo base",x,.65,96,.12,4.4,4.4,dark,metal,foot,Enum.PartType.Cylinder)
  p("Vaga"..i,x,.73,96,.055,4.08,4.08,slate,metal,foot,Enum.PartType.Cylinder)
  local slot=p("Number"..i,x,.767,96,2.89,.022,2.89,dark,Enum.Material.Slate)
  text(slot,"Mark",Enum.NormalId.Top,tostring(i),white)
 end

 for _,side in {-1,1} do
  p("Plinto",side*13,.28,89.1,3,.56,3,slate,metal)
  p("Coluna do pórtico",side*13,5,89.1,1.65,10.0,1.9,navy,metal)
  p("Coluna • luz",side*13,5.15,90.12,.21,7.9,.17,teal,neon)
  p("Capitel",side*13,9.81,89.1,2.11,.44,2.28,amber,metal)
 end
 p("Travessa do pórtico",0,9.21,89.1,27.4,2.85,2.04,navy,metal)
 p("Pórtico • friso",0,10.56,90.17,26.5,.16,.11,amber,metal)
 local main=p("Marquee",0,9.51,90.20,21.7,1.54,.20,dark)
 text(main,"Heading",Enum.NormalId.Back,"INÍCIO DA PARTIDA",white)
 local reads=p("Partida",0,7.98,90.26,18.8,1.35,.20,dark)
 text(reads,"Status",Enum.NormalId.Back,"ENTRE NO PISO • ATÉ 4 JOGADORES",teal)
 local diamond=p("Cristal do pórtico",0,12.32,89.75,2.12,2.12,2.12,teal,Enum.Material.Glass,CFrame.Angles(.59,.72,.68))
 diamond.Reflectance=.16
 local spot=Instance.new("PointLight")
 spot.Color=teal
 spot.Brightness=.75
 spot.Range=14
 spot.Parent=diamond

 local wayfinding=p("Arquivo e Museu", -36.8,4.3,124,9.8,1.32,.25,navy,metal)
 text(wayfinding,"Heading",Enum.NormalId.Back,"MUSEU  •  ←",amber)
 p("Arquivo • suporte",-36.8,2.1,124,.34,4.2,.36,slate,metal)
 local banner=p("Caixas • identificação",27,7.05,129.9,12,1.76,.34,navy,metal)
 text(banner,"Heading",Enum.NormalId.Front,"CAIXAS DE VISUAIS",white)
 for _,i in {-1,1} do p("Caixas • suporte",27+i*5.4,3.5,129.9,.32,7,.32,slate,metal) end

 local function planter(x,z)
  p("Jardineira",x,.69,z,5.8,1.34,4.4,slate,Enum.Material.Slate)
  p("Jardineira • borda",x,1.39,z,6.02,.2,4.57,navy,metal)
  p("Terra",x,1.508,z,5.55,.055,4.1,green,Enum.Material.Grass)
  for i=-1,1 do
   p("Folhagem",x+i*1.48,1.92,z,1.8,1.49,2.75,if i==0 then leaves else green,Enum.Material.Grass,nil,Enum.PartType.Ball)
   p("Flor",x+i*1.48,2.59,z+.62,.26,.27,.28,if i%2==0 then white else amber,Enum.Material.SmoothPlastic,nil,Enum.PartType.Ball)
  end
 end
 for _,side in {-1,1} do
  planter(side*15.8,101)
  planter(side*17,120)
  local x=side*15.8
  p("Iluminação da passagem",x,3.34,96,.29,6.68,.29,navy,metal)
  local lamp=p("Luminária",x,6.64,96,1.13,.55,1.08,white,neon)
  p("Chapéu da luminária",x,6.97,96,1.39,.13,1.27,slate,metal)
  local lit=Instance.new("PointLight")
  lit.Color=white
  lit.Brightness=.67
  lit.Range=16
  lit.Parent=lamp
  local seat=p("Banco",side*14.8,1.7,126,7.0,.52,2.15,navy,Enum.Material.Wood)
  seat.CanCollide=true
  p("Banco • encosto",side*14.8,2.43,127,7.0,1.0,.24,slate,Enum.Material.Wood)
  for _,i in {-1,1} do p("Banco • pé",side*14.8+i*2.65,.7,126,.31,1.4,1.9,slate,metal) end
 end

 crowd.Parent=lobby
 refreshServices(lobby,crowd)
 return crowd
end

function Atrium.Contains(pad,position,margin)
 if not pad then return false end
 local localPosition=pad.CFrame:PointToObjectSpace(position)
 return math.abs(localPosition.X)<=pad.Size.X*.5+margin and math.abs(localPosition.Z)<=pad.Size.Z*.5+margin
  and localPosition.Y>=-1 and localPosition.Y<=7
end

function Atrium.SetStatus(decor,count,seconds,waiting)
 if not decor then return end
 local screen=decor:FindFirstChild("Partida")
 local sign=screen and screen:FindFirstChild("Status")
 if not sign then return end
 local value=if count==0 then "ENTRE NO PISO • ATÉ 4 JOGADORES"
  elseif waiting then tostring(count).."/4  •  AGUARDANDO ATELIÊ"
  else tostring(count).."/4  •  PARTIDA EM "..tostring(seconds).."s"
 if sign.Text.Text~=value then sign.Text.Text=value end
 for i=1,Atrium.Capacity do
  local seat=decor:FindFirstChild("Vaga"..i)
  if seat then
   local taken=i<=count
   seat.Color=if taken then teal else slate
   seat.Material=if taken then neon else metal
  end
 end
end

return Atrium
