local L={}
local W=require(script.Parent.WorldFactory)
local V=Vector3.new local CF=CFrame.new local A=CFrame.Angles
local white=Color3.fromRGB(245,241,225) local navy=Color3.fromRGB(37,43,60) local wood=Color3.fromRGB(135,88,48)
function L.Build(world)
 local m=Instance.new("Model") m.Name="Lobby" m.Parent=world
 local o=V(-220,0,80)
 local function p(n,s,v,c,mat,rot,shape) return W.Part(m,n,s,CF(o+v)*(rot or CFrame.identity),c or white,mat,shape) end
 p("Plaza",V(180,1,160),V(0,-.5,0),Color3.fromRGB(201,205,196),Enum.Material.Concrete)
 for x=-85,85,10 do p("TileSeam",V(.07,.03,155),V(x,.02,0),Color3.fromRGB(166,174,165)) end
 for z=-75,75,10 do p("TileSeam",V(175,.03,.07),V(0,.03,z),Color3.fromRGB(166,174,165)) end
 p("HouseFront",V(104,21,2),V(0,10,-72),white,Enum.Material.Plaster)
 for _,side in {-1,1} do p("HouseRoof",V(57,1,30),V(side*26,24,-73),navy,Enum.Material.Slate,A(0,0,-side*.2)) end
 p("BlueDoor",V(8,13,.3),V(0,6.5,-70.8),Color3.fromRGB(42,73,121))
 for _,x in {-36,-18,18,36} do
  p("Window",V(10,8,.2),V(x,11,-70.8),Color3.fromRGB(141,210,221),Enum.Material.Glass)
  p("WindowFrame",V(.3,8,.25),V(x,11,-70.6),white) p("WindowFrame",V(10,.3,.25),V(x,11,-70.6),white)
 end
 local title=p("Title",V(46,5,.3),V(0,18,-70.5),navy) W.Label(title,"💎 LIMPE UM DIAMANTE 💎",Enum.NormalId.Back)
 local start=p("StartPad",V(24,.3,15),V(0,.25,-47),Color3.fromRGB(84,193,99),Enum.Material.Neon) W.Prompt(start,"host",0,"🚀 Configurar partida")
 local board=p("StartSign",V(25,4,.3),V(0,4,-56),navy) W.Label(board,"🚀 INICIAR UMA PARTIDA\n👥 Jogue com 1 a 4 pessoas",Enum.NormalId.Back)
 local function stall(name,pos,color,emoji,kind,id)
  local h=Instance.new("Model") h.Name=name h.Parent=m local base=CF(o+pos)
  W.Part(h,"Counter",V(17,4,7),base*CF(0,2,0),wood,Enum.Material.Wood)
  for _,x in {-8,8} do W.Part(h,"Post",V(.6,12,.6),base*CF(x,6,-2.6),wood,Enum.Material.Wood) end
  for j=0,7 do W.Part(h,"Awning",V(2.3,.35,11),base*CF(-8+j*2.3,12,0)*A(.12,0,0),if j%2==0 then color else white) end
  local sign=W.Part(h,"SignBoard",V(16,3,.3),base*CF(0,8.5,0),color) W.Label(sign,emoji.." "..name,Enum.NormalId.Back)
  local anchor=W.Part(h,"Interaction",V(17,7,8),base*CF(0,3,0),color) anchor.Transparency=1 anchor.CanCollide=false W.Prompt(anchor,kind,id,"Abrir")
  return h
 end
 stall("Melhorias",V(-63,0,-25),Color3.fromRGB(68,153,231),"🔼","menu",1)
 stall("Loja",V(63,0,-25),Color3.fromRGB(245,195,60),"🛒","menu",2)
 stall("Classes",V(-63,0,18),Color3.fromRGB(80,184,91),"⭐","menu",3)
 stall("Visuais",V(63,0,18),Color3.fromRGB(178,93,222),"🎨","menu",4)
 for i,info in {{"📦 BÁSICA",50,Color3.fromRGB(185,118,62)},{"🎁 PREMIUM",150,Color3.fromRGB(92,174,241)},{"🌟 EXCLUSIVA",500,Color3.fromRGB(218,105,234)}} do
  local x=(i-2)*20 local box=p("SkinBox"..i,V(8,6,6),V(x,3,57),info[3])
  p("BoxBand",V(1.2,6.1,6.1),V(x,3,57),white)
  local b=p("BoxSign",V(15,3,.2),V(x,8,58),navy) W.Label(b,info[1].."\n💎 "..info[2],Enum.NormalId.Back) W.Prompt(box,"boxmenu",i,"🎨 Abrir caixa")
 end
 local gift=p("DailyGift",V(6,6,6),V(76,3,57),Color3.fromRGB(208,48,72)) p("Ribbon",V(1,6.2,6.2),V(76,3,57),Color3.fromRGB(255,213,64)) W.Prompt(gift,"menu",5,"🎁 Recompensas")
 local portal=p("MuseumPad",V(12,.4,12),V(-76,.4,57),Color3.fromRGB(170,84,239),Enum.Material.Neon) W.Prompt(portal,"museum",0,"🏛️ Visitar o museu")
 local chapter=p("MuseumSign",V(18,5,.3),V(-76,6,52),navy) W.Label(chapter,"🏛️ MUSEU\nVeja os diamantes impecáveis",Enum.NormalId.Back)
 for _,side in {-1,1} do
  local lb=p("Leaderboard"..(if side==-1 then "Gems" else "Wins"),V(20,13,1),V(side*63,9,-58),navy)
  W.Label(lb,if side==-1 then "💎 GEMAS\nCarregando jogadores..." else "🏆 DIAMANTES\nCarregando jogadores...",Enum.NormalId.Back)
 end
 -- Courtyard borders, forest, flowers, and road.
 p("Road",V(24,.4,220),V(-108,-.3,0),Color3.fromRGB(65,72,81),Enum.Material.Asphalt)
 for z=-100,100,12 do
  p("RoadMark",V(.4,.03,6),V(-108,.01,z),Color3.fromRGB(244,219,135))
  for _,side in {-1,1} do
   p("FencePost",V(.45,4,.45),V(side*93,2,z),wood,Enum.Material.Wood)
   for _,y in {1.3,2.7} do p("FenceRail",V(.25,.25,12),V(side*93,y,z+6),wood,Enum.Material.Wood) end
  end
 end
 local rng=Random.new(711)
 for j=1,70 do
  local side=if j%2==0 then -1 else 1 local x=side*rng:NextNumber(132,175) local z=rng:NextNumber(-130,115)
  p("Trunk",V(2,12,2),V(x,5,z),Color3.fromRGB(105,70,45),Enum.Material.Wood)
  p("Canopy",V(13,12,12),V(x,15,z),Color3.fromRGB(rng:NextInteger(62,100),rng:NextInteger(128,176),70),Enum.Material.Grass,A(.2,j,.15),Enum.PartType.Ball)
  if j%15==0 then task.wait() end
 end
 for _,side in {-1,1} do for z=-62,62,8 do
  p("Hedge",V(7,3.5,6),V(side*87,1.5,z),Color3.fromRGB(66,133,68),Enum.Material.Grass)
  for j=1,3 do p("Flower",V(.8,.7,.8),V(side*83,1.1,z+j),if j%2==0 then Color3.fromRGB(240,184,50) else Color3.fromRGB(244,126,141),nil,nil,Enum.PartType.Ball) end
 end end
 local spawn=Instance.new("SpawnLocation") spawn.Name="LobbySpawn" spawn.Size=V(4,.1,4) spawn.CFrame=CF(W.LobbyPosition-V(0,3,0)) spawn.Transparency=1 spawn.CanCollide=false spawn.Neutral=true spawn.Duration=0 spawn.Parent=m
 return m
end
return L
