-- Diamante: instalador completo. Execute na Command Bar do Studio, em um projeto vazio.
local function ensure(path,class)
 local parent=game local segments=string.split(path,".")
 for i,name in segments do
  local found=parent:FindFirstChild(name)
  if not found then found=Instance.new(if i==#segments then class else "Folder") found.Name=name found.Parent=parent end
  parent=found
 end
 return parent
end
do
local s=ensure("ReplicatedStorage.DiamondGame.Config","ModuleScript")
s.Source=[====[
local C={Version=2,Title="💎 LIMPE UM DIAMANTE"}
C.Tools={
 {Name="Pano de microfibra",Emoji="🧻",Cost=0,Power=1,Area=1,Color=Color3.fromRGB(235,235,220)},
 {Name="Esponja de polimento básica",Emoji="🧽",Cost=200,Power=8,Area=1,Color=Color3.fromRGB(58,157,72)},
 {Name="Almofada de polimento mecânico",Emoji="⚫",Cost=10000,Power=100,Area=2,Color=Color3.fromRGB(200,48,48)},
 {Name="Polidora rotativa profissional",Emoji="🔧",Cost=500000,Power=1500,Area=3,Color=Color3.fromRGB(209,45,49)},
 {Name="Ferramenta de precisão avançada",Emoji="🔬",Cost=25000000,Power=25000,Area=4,Color=Color3.fromRGB(72,235,236)},
 {Name="Polidor de pulso",Emoji="⚡",Cost=750000000,Power=650000,Area=5,Color=Color3.fromRGB(178,111,249)},
}
C.Areas={{Name="Casa",Cost=0},{Name="Garagem",Cost=3000},{Name="Oficina",Cost=150000},{Name="Laboratório",Cost=8000000},{Name="Porão",Cost=500000000}}
C.Rates={
 {Name="Prensa de moedas",Cost=10,Value=2,Desc="Prensa o brilho em moedas. Cada 10 ✨ passa a render 💵 2."},
 {Name="Refinaria",Cost=1000,Value=3,Desc="Refina o brilho. Cada 10 ✨ passa a render 💵 3."},
 {Name="Impulsionador a vapor",Cost=50000,Value=4,Desc="Vapor aumenta o rendimento para 10 ✨ = 💵 4."},
 {Name="Cofre de ouro",Cost=1000000,Value=5,Desc="O rendimento máximo: 10 ✨ = 💵 5."},
}
C.Speeds={
 {Name="Acelerador de equipamentos",Cost=10,Value=4,Desc="A conversão agora leva 4 segundos."},
 {Name="Soprador turbo",Cost=500,Value=3,Desc="Uma turbina acelera a conversão para 3 segundos."},
 {Name="Bobina de faíscas",Cost=25000,Value=2,Desc="Eletricidade extra para converter em 2 segundos."},
 {Name="Motor crono",Cost=500000,Value=1,Desc="Acelera o próprio tempo: conversão em apenas 1 segundo."},
}
-- Power is awarded per tick. Every machine is a single physical purchase.
C.Machines={
 {Name="Polidora rotativa",Cost=5,Power=3,Interval=2,Area=1,Style="rotator"},
 {Name="Amortecedor elétrico",Cost=60,Power=13,Interval=1.2,Area=1,Style="buffer"},
 {Name="Escova automática",Cost=180,Power=50,Interval=1.5,Area=1,Style="rail"},
 {Name="Ventilador de resfriamento",Cost=350,AutoBoost=.5,Area=1,Style="fan"},
 {Name="Sistema de lubrificação",Cost=800,AllBoost=.25,Area=1,Style="pump"},
 {Name="Ar condicionado",Cost=1200,AllBoost=.2,Area=1,Style="ac"},
 {Name="Lançador de ar comprimido",Cost=5000,Power=230,Interval=1.5,Area=2,Style="tanks"},
 {Name="Polidora de tambor",Cost=12000,Power=650,Interval=2,Area=2,Style="drum"},
 {Name="Turbo compressor",Cost=24000,Power=1400,Interval=2.5,Area=2,Style="compressor"},
 {Name="Motor V8 de polimento",Cost=40000,Power=2500,Interval=2.5,Area=2,Style="engine"},
 {Name="Polidor de arcos",Cost=65000,Power=3900,Interval=3,Area=2,Style="arc"},
 {Name="Parede de ferramentas",Cost=50000,ManualBoost=.5,Area=2,Style="pegboard"},
 {Name="Torre de lixamento",Cost=250000,Power=4200,Interval=2,Area=3,Style="sander"},
 {Name="Máquina de polimento CNC",Cost=1400000,Power=24000,Interval=3,Area=3,Style="cnc"},
 {Name="Braço robótico",Cost=3200000,Power=49000,Interval=3.5,Area=3,Style="robot"},
 {Name="Unidade de filtragem de ar",Cost=2000000,AllBoost=.25,Area=3,Style="filter"},
 {Name="Estação de afiação",Cost=3000000,ManualBoost=.5,Area=3,Style="pegboard"},
 {Name="Coletor de poeira do ciclone",Cost=5500000,AllBoost=.5,Area=3,Style="cyclone"},
 {Name="Polidor de laser",Cost=15000000,Power=76000,Interval=2.5,Area=4,Style="laser"},
 {Name="Gerador de plasma",Cost=36000000,Power=180000,Interval=3,Area=4,Style="plasma"},
 {Name="Ressonador sônico",Cost=85000000,Power=510000,Interval=3,Area=4,Style="sonic"},
 {Name="Painel de calibração",Cost=120000000,AutoBoost=.6,Area=4,Style="panel"},
 {Name="Reator de fusão",Cost=350000000,AllBoost=.75,Area=4,Style="fusion"},
 {Name="Fábrica de nanorrobôs",Cost=180000000,Power=1200000,Interval=3,Area=4,Style="nanobots"},
 {Name="Supercomputador",Cost=240000000,AutoBoost=.5,Area=4,Style="computer"},
 {Name="Polidor de buracos negros",Cost=1000000000,Power=1600000,Interval=2.5,Area=5,Style="blackhole"},
 {Name="Alterador de realidade",Cost=2400000000,Power=4300000,Interval=3,Area=5,Style="reality"},
 {Name="Erosor cronológico",Cost=5500000000,Power=9800000,Interval=3,Area=5,Style="chrono"},
 {Name="Estabilizador gravitacional",Cost=8000000000,AutoBoost=.5,Area=5,Style="gravity"},
 {Name="Forja de energia",Cost=12000000000,Power=15000000,Interval=3,Area=5,Style="energy"},
 {Name="Bateria de antimatéria",Cost=17000000000,AllBoost=.5,Area=5,Style="battery"},
 {Name="Amplificador do infinito",Cost=22000000000,AllBoost=1,Area=5,Style="infinity"},
}
C.Tools[5].LevelPowers={25000,50000,80000,105000,125000}
C.Tools[5].LevelCosts={15000000,30000000,60000000,120000000}
C.Upgrades={
 {Name="💪 Braços fortes",Desc="+7,5% de brilho manual por nível",Step=.075},
 {Name="✨ Brilho sortudo",Desc="+2% de chance de brilho em dobro por nível",Step=.02},
 {Name="⚙️ Ajuste de máquinas",Desc="+7,5% de brilho automático por nível",Step=.075},
 {Name="💵 Melhores taxas",Desc="+5% de dinheiro na conversão por nível",Step=.05},
 {Name="⚡ Conversão rápida",Desc="+4% de velocidade de conversão por nível",Step=.04},
 {Name="🚀 Vantagem inicial",Desc="+$25 no início de cada partida por nível",Step=25},
 {Name="👟 Pés rápidos",Desc="+2% de velocidade de caminhada por nível",Step=.02},
 {Name="💎 Localizador de gemas",Desc="+2,5% de gemas recebidas por nível",Step=.025},
}
C.UpgradeCosts={10,20,30,50,75,100,150,225,325,500}
C.Classes={
 {Name="💪 Graxa de cotovelo",Desc="Esfrega a cada 1,25s, de qualquer lugar da casa.",Rarity="COMUM",Odds=22},
 {Name="✋ Mãos de lixa",Desc="+15% de brilho manual.",Rarity="COMUM",Odds=19,Manual=1.15},
 {Name="💎 Bolso de gemas",Desc="+10% de gemas recebidas.",Rarity="COMUM",Odds=15,Gems=1.1},
 {Name="⚙️ Buffer",Desc="+10% de brilho automático.",Rarity="INCOMUM",Odds=12,Auto=1.1},
 {Name="👟 Corredor",Desc="+20% de velocidade de caminhada.",Rarity="INCOMUM",Odds=10,Walk=1.2},
 {Name="🏷️ Minerador de barganhas",Desc="10% de desconto em salas, máquinas, ferramentas e conversora.",Rarity="RARO",Odds=5,Discount=.9},
 {Name="🔥 Sequência de brilho",Desc="Cada esfregada soma 1%, até 25%. Reinicia após 2s sem esfregar.",Rarity="RARO",Odds=4},
 {Name="🎰 Jackpot",Desc="10% de chance de brilho x10 e 10% de não receber brilho.",Rarity="RARO",Odds=4},
 {Name="🧴 Garrafa de cera",Desc="Ative +30% por 10s. Recarrega em 20s.",Rarity="ÉPICO",Odds=3},
 {Name="💦 Lavadora de pressão",Desc="Um jato contínuo e potente à distância.",Rarity="ÉPICO",Odds=3,Manual=1.3,Range=60},
 {Name="🔦 Polidor de laser",Desc="Limpeza à distância com 1,5x de potência.",Rarity="LENDÁRIO",Odds=2,Manual=1.5,Range=80},
 {Name="👥 Reflexão",Desc="Um reflexo esfrega a cada 0,5s. +50% manual e automático; +10% de progresso manual.",Rarity="MÍTICO",Odds=1,Manual=1.5,Auto=1.5},
}
C.RarityColors={COMUM=Color3.fromRGB(165,174,185),INCOMUM=Color3.fromRGB(93,201,102),RARO=Color3.fromRGB(88,167,250),["ÉPICO"]=Color3.fromRGB(183,94,236),["LENDÁRIO"]=Color3.fromRGB(255,198,66),["MÍTICO"]=Color3.fromRGB(246,85,151)}
C.Skins={}
local names={"Original","Verde limão","Amarelo ensolarado","Meia-noite","Vermelho cereja","Madeira","Azul oceânico","Denim","Cromo","Mármore","Chiclete","Ouro","Lava","Galáxia","Relâmpago","Esmeralda","Rosa suave","Laranja","Violeta","Gelo","Cobre","Safira","Rubra","Jade","Areia","Névoa","Floresta","Oceano","Pérola","Céu","Ametista","Arco-íris","Aurora","Solar","Estelar","Diamantina"}
for i,name in names do table.insert(C.Skins,{Name=name,Color=if i==1 then Color3.fromRGB(205,46,49) else Color3.fromHSV(((i-2)*.137)%1,.65,.92),Rarity=if i<=8 then "COMUM" elseif i<=16 then "INCOMUM" elseif i<=25 then "RARO" elseif i<=31 then "ÉPICO" elseif i<=35 then "LENDÁRIO" else "MÍTICO"}) end
C.Rewards={{Seconds=300,Gems=15,Name="💎 15 gemas"},{Seconds=600,Boxes=1,Name="📦 Caixa básica"},{Seconds=900,Gems=25,Name="💎 25 gemas"},{Seconds=1200,Boost="Walk",Name="👟 Impulso de caminhada"},{Seconds=1800,Gems=35,Name="💎 35 gemas"},{Seconds=2700,Spins=1,Name="🎲 1 giro"},{Seconds=3600,Boxes=1,Premium=true,Name="🎁 Caixa premium"},{Seconds=5400,Lucky=1,Name="🍀 1 giro sortudo"}}
C.Daily={{Gems=25,Name="💎 25 gemas"},{Spins=1,Name="🎲 1 giro"},{Gems=50,Name="💎 50 gemas"},{Boxes=1,Premium=true,Name="🎁 Caixa premium"},{Spins=2,Name="🎲 2 giros"},{Gems=100,Name="💎 100 gemas"},{Gems=100,Lucky=1,Name="🍀 Giro sortudo + 100 gemas"}}
C.DirtStages={"Diamante bruto","Escovado","Suavizado","Melhorado","Brilhante","Polido","Diamante impecável"}
C.StageThresholds={0,1e4,1e6,1e9,5e9,125e9,250e9}
function C.Stage(progress) local n=1 for i,t in C.StageThresholds do if progress>=t then n=i end end return n end
function C.Goal(_cycle) return 250000000000 end
function C.Format(n)
 for _,x in {{1e12,"T"},{1e9,"B"},{1e6,"M"},{1e3,"K"}} do if math.abs(n)>=x[1] then return (string.format("%.2f",n/x[1]):gsub("0+$",""):gsub("%.$",""))..x[2] end end
 return tostring(math.floor(n))
end
function C.Description(item)
 if item.Desc then return item.Desc end
 if item.Power then return "Produz "..C.Format(item.Power).." ✨ a cada "..item.Interval.." segundos." end
 return "+"..math.floor((item.AllBoost or item.AutoBoost or item.ManualBoost or 0)*100).."% de brilho "..(if item.AllBoost then "manual e automático." elseif item.ManualBoost then "manual." else "automático.")
end
return C

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.DiamondGenerator","ModuleScript")
s.Source=[====[
local G={Attributes={Radius=4.3}}
function G.OnGenerate(params,container)
 local radius=params.Attributes.Radius
 local facet=0
 local rng=Random.new(42)
 local function triangle(a,b,c,color,dirty)
  local ab,ac,bc=b-a,c-a,c-b
  if ab.Magnitude>ac.Magnitude and ab.Magnitude>bc.Magnitude then c,a=a,c
  elseif ac.Magnitude>bc.Magnitude then a,b=b,a end
  ab,ac,bc=b-a,c-a,c-b
  local right=ac:Cross(ab).Unit
  local up=bc:Cross(right).Unit
  local back=bc.Unit
  local height=math.abs(ab:Dot(up))
  for _,v in { { (a+b)/2,right,up,back,math.abs(ab:Dot(back)) },{(a+c)/2,-right,up,-back,math.abs(ac:Dot(back))} } do
   local p=Instance.new("WedgePart")
   p.Name=if dirty then "DirtFacet" else "CrystalFacet"
   p.Size=Vector3.new(if dirty then 0.09 else 0.05,height,v[5])
   p.CFrame=CFrame.fromMatrix(v[1],v[2],v[3],v[4])
   p.Color=color p.Anchored=true p.CanCollide=false p.CastShadow=not dirty
   p.Material=if dirty then Enum.Material.Slate else Enum.Material.Glass
   p.Transparency=if dirty then 0 else 1 p.Reflectance=if dirty then 0 else 0.16
   p:SetAttribute("Facet",facet) p:SetAttribute("Dirt",dirty)
   p.Parent=container
  end
 end
 local core=Instance.new("Part")
 core.Name="DiamondCore" core.Shape=Enum.PartType.Ball core.Size=Vector3.new(radius*.85,radius*.85,radius*.85)
 core.CFrame=CFrame.new(0,-.4,0) core.Color=Color3.fromRGB(115,232,255) core.Material=Enum.Material.Neon
 core.Transparency=1 core.Anchored=true core.CanCollide=false core.CanQuery=false core.CastShadow=false
 core:SetAttribute("CoreGlow",true) core.Parent=container
 local aura=Instance.new("PointLight")
 aura.Name="AuraLight" aura.Color=Color3.fromRGB(130,235,255) aura.Range=20 aura.Brightness=0 aura.Parent=core
 local spark=Instance.new("ParticleEmitter")
 spark.Name="AuraSparkle" spark.Texture="rbxasset://textures/particles/sparkles_main.dds"
 spark.Color=ColorSequence.new(Color3.fromRGB(220,250,255),Color3.fromRGB(120,230,255))
 spark.Size=NumberSequence.new(0.28,0) spark.Lifetime=NumberRange.new(0.4,0.9)
 spark.Speed=NumberRange.new(0.5,2) spark.SpreadAngle=Vector2.new(180,180)
 spark.Rate=0 spark.Parent=core
 local scale=radius/4.3
 local top=Vector3.new(0,2.1*scale,0)
 local bottom=Vector3.new(0,-4.1*scale,0)
 for i=0,7 do
  params:Pause()
  local a=i*math.pi/4 local b=(i+1)*math.pi/4
  local p=Vector3.new(math.cos(a)*radius,0,math.sin(a)*radius)
  local q=Vector3.new(math.cos(b)*radius,0,math.sin(b)*radius)
  local t=Vector3.new(math.cos(a)*radius*.54,2.1*scale,math.sin(a)*radius*.54)
  local u=Vector3.new(math.cos(b)*radius*.54,2.1*scale,math.sin(b)*radius*.54)
  for _,points in {{bottom,q,p},{p,q,t},{t,q,u},{top,t,u}} do
   facet+=1
   local shade=if i%2==0 then Color3.fromRGB(102,220,252) else Color3.fromRGB(182,243,255)
   triangle(points[1],points[2],points[3],shade,false)
   local dirtColor=Color3.fromRGB(96+rng:NextInteger(-10,10),86+rng:NextInteger(-8,8),74+rng:NextInteger(-8,8))
   triangle(points[1]*1.022,points[2]*1.022,points[3]*1.022,dirtColor,true)
   local center=(points[1]+points[2]+points[3])/3*1.035
   for j=1,2 do
    local chunk=Instance.new("Part")
    chunk.Name="DirtChunk"
    chunk.Size=Vector3.new(rng:NextNumber(0.65,1.25),rng:NextNumber(0.45,0.95),rng:NextNumber(0.65,1.25))*scale
    local offset=Vector3.new(rng:NextNumber(-0.35,0.35),rng:NextNumber(-0.25,0.25),rng:NextNumber(-0.35,0.35))*scale
    chunk.CFrame=CFrame.new(center+offset)*CFrame.Angles(rng:NextNumber(0,3),rng:NextNumber(0,3),rng:NextNumber(0,3))
    chunk.Color=Color3.fromRGB(92+rng:NextInteger(-12,12),82+rng:NextInteger(-10,10),70+rng:NextInteger(-10,10))
    chunk.Material=Enum.Material.Slate chunk.Anchored=true chunk.CanCollide=false chunk.CastShadow=false
    chunk:SetAttribute("Facet",facet) chunk:SetAttribute("Dirt",true)
    chunk.Parent=container
   end
  end
 end
end
return G

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.ToolModels","ModuleScript")
s.Source=[====[
local T={}
local Art=require(script.Parent.ArtLibrary)
local BLACK=Color3.fromRGB(25,28,34)
local WHITE=Color3.fromRGB(236,236,223)
function T.Build(tier,accent,parent,origin)
 local imported=Art.Tool(tier,accent,parent,origin)
 if imported then return imported end
 local m=Instance.new("Model") m.Name="ToolModel"..tier
 origin=origin or CFrame.identity
 local function part(name,size,pos,color,shape,rotation,material)
  local p=Instance.new("Part") p.Name=name p.Size=size p.CFrame=origin*CFrame.new(pos)*(rotation or CFrame.identity)
  p.Color=color p.Material=material or Enum.Material.SmoothPlastic p.Anchored=true p.CanCollide=false p.CanQuery=false p.CastShadow=false
  if shape then p.Shape=shape end p.TopSurface=Enum.SurfaceType.Smooth p.BottomSurface=Enum.SurfaceType.Smooth p.Parent=m return p
 end
 local V=Vector3.new local A=CFrame.Angles local cyl=Enum.PartType.Cylinder
 local function disk(name,radius,depth,pos,color) return part(name,V(depth,radius*2,radius*2),pos,color,cyl,A(0,math.pi/2,0)) end
 local function ring(y,radius,col) return part("Ring",V(.07,radius*2,radius*2),V(0,y,0),col,cyl,A(0,0,math.pi/2)) end
 if tier==1 then
  part("FoldedMicrofiber",V(1.7,.12,1.4),V(0,0,0),WHITE,nil,A(.1,0,.1),Enum.Material.Fabric)
  for i=1,7 do part("WovenSeam",V(1.6,.018,.018),V(0,.075,-.6+i*.15),Color3.fromRGB(214,213,201),nil,nil,Enum.Material.Fabric) end
  part("Fold",V(.15,.15,1.35),V(-.7,.02,0),WHITE,nil,A(0,0,-.2),Enum.Material.Fabric)
 elseif tier==2 then
  part("MineralSponge",V(1.6,.74,1.15),V(0,0,0),Color3.fromRGB(249,218,80),nil,nil,Enum.Material.Sand)
  part("ScouringLayer",V(1.61,.16,1.16),V(0,.43,0),accent,nil,nil,Enum.Material.Fabric)
  local rng=Random.new(21)
  for i=1,22 do part("Pore",V(.05,rng:NextNumber(.04,.1),rng:NextNumber(.04,.1)),V(.806,rng:NextNumber(-.29,.3),rng:NextNumber(-.5,.5)),Color3.fromRGB(190,157,45),Enum.PartType.Ball) end
 elseif tier==3 then
  local pad1=disk("BuffingFace",.97,.14,V(0,0,-.24),WHITE) pad1:SetAttribute("SpinPad",true)
  local pad2=disk("RubberBacking",.88,.22,V(0,0,-.08),BLACK) pad2:SetAttribute("SpinPad",true)
  disk("MotorShell",.68,.36,V(0,0,.1),BLACK)
  disk("SkinTrim",.5,.08,V(0,0,.32),accent)
  disk("ThumbGrip",.4,.24,V(0,0,.42),accent)
  for i=0,15 do local a=i*math.pi/8 local br=part("Bristle",V(.035,.15,.12),V(math.cos(a)*.9,math.sin(a)*.9,-.31),WHITE,nil,A(0,0,a)) br:SetAttribute("SpinPad",true) end
  m:SetAttribute("SpinCenter",V(0,0,-.24))
 elseif tier==4 then
  local pad=disk("WoolPad",1,.13,V(0,.45,-.55),WHITE) pad:SetAttribute("SpinPad",true)
  local rotor=disk("BlackRotor",.9,.19,V(0,.45,-.39),BLACK) rotor:SetAttribute("SpinPad",true)
  part("Gearbox",V(1.15,.72,.95),V(0,.5,-.08),WHITE)
  part("Grip",V(.72,1.35,.61),V(0,-.45,.08),accent,nil,A(-.15,0,0))
  part("Battery",V(.76,.46,.7),V(0,-1.24,.2),BLACK)
  for _,y in {-.15,-.48,-.81} do part("GripStripe",V(.74,.09,.64),V(0,y,.12),BLACK) end
  for _,x in {-1,1} do part("SideHandle",V(.85,.3,.32),V(x*.78,.48,.02),BLACK,cyl) end
  part("Trigger",V(.2,.32,.16),V(.23,-.19,-.29),BLACK)
  for i=0,19 do local a=i*math.pi/10 local wf=part("WoolFiber",V(.045,.13,.13),V(math.cos(a)*.96,.45+math.sin(a)*.96,-.62),WHITE,nil,A(0,0,a),Enum.Material.Fabric) wf:SetAttribute("SpinPad",true) end
  m:SetAttribute("SpinCenter",V(0,.45,-.55))
 elseif tier==5 then
  part("PrecisionGrip",V(1.2,.33,.33),V(0,-.65,0),BLACK,cyl,A(0,0,math.pi/2))
  part("LuminousChamber",V(.95,.41,.41),V(0,.13,0),accent,cyl,A(0,0,math.pi/2),Enum.Material.Neon)
  for _,x in {-.3,.3} do part("ChamberStrut",V(.08,1.05,.09),V(x,.15,0),WHITE) end
  for _,y in {-.35,.65,.82,-1.05} do ring(y,if y==.82 then .46 else .38,if y==.82 then accent else WHITE) end
  local orb=part("PolishingOrb",V(1.55,1.55,1.55),V(0,1.36,0),WHITE,Enum.PartType.Ball) orb:SetAttribute("SpinPad",true)
  local orbRing=ring(1.36,.79,BLACK) orbRing:SetAttribute("SpinPad",true)
  m:SetAttribute("SpinCenter",V(0,1.36,0))
  part("Readout",V(.5,.5,.03),V(0,-.58,-.19),accent,nil,nil,Enum.Material.Neon)
  local panel=Instance.new("SurfaceGui") panel.Face=Enum.NormalId.Front panel.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud panel.PixelsPerStud=130 panel.Parent=m.Readout
  local bg=Instance.new("Frame") bg.Size=UDim2.fromScale(1,1) bg.BackgroundColor3=Color3.fromRGB(36,162,175) bg.BorderSizePixel=0 bg.Parent=panel
  local hdr=Instance.new("TextLabel") hdr.Size=UDim2.fromScale(1,.24) hdr.BackgroundTransparency=1 hdr.Text="PRECISÃO" hdr.TextColor3=WHITE hdr.TextScaled=true hdr.Font=Enum.Font.GothamBold hdr.Parent=bg
  local text=Instance.new("TextLabel") text.Position=UDim2.fromScale(0,.22) text.Size=UDim2.fromScale(1,.42) text.BackgroundTransparency=1 text.Text="99.9%" text.TextColor3=WHITE text.TextScaled=true text.Font=Enum.Font.Code text.Parent=bg
  for b=1,4 do
   local bar=Instance.new("Frame") bar.Size=UDim2.fromScale(.14,.06*b) bar.Position=UDim2.fromScale(.13+(b-1)*.2,.94-.06*b)
   bar.BackgroundColor3=Color3.fromRGB(16,42,58) bar.BorderSizePixel=0 bar.Parent=bg
  end
 else
  part("PulseGrip",V(.48,1.1,.45),V(0,-.75,.15),BLACK,nil,A(-.18,0,0))
  part("PulseBattery",V(.54,.36,.52),V(0,-1.35,.26),accent)
  part("QuantumHousing",V(.82,1.3,.74),V(0,.1,0),BLACK)
  for _,y in {-.35,.1,.55} do ring(y,.52,WHITE) end
  for i=0,5 do part("EnergyCell",V(.09,1.05,.09),V(math.cos(i*math.pi/3)*.37,.1,math.sin(i*math.pi/3)*.37),accent,nil,nil,Enum.Material.Neon) end
  local shroud=disk("EmitterShroud",1.02,.28,V(0,.95,-.25),BLACK)
  local lens=disk("Lens",.86,.22,V(0,.95,-.42),accent) lens.Material=Enum.Material.Neon lens:SetAttribute("SpinPad",true)
  local pulseCore=part("PulseOrb",V(.7,.7,.7),V(0,.95,-.56),WHITE,Enum.PartType.Ball,nil,Enum.Material.Neon) pulseCore:SetAttribute("SpinPad",true)
  m:SetAttribute("SpinCenter",V(0,.95,-.42))
  part("PulseScreen",V(.48,.32,.03),V(0,.1,-.38),accent,nil,nil,Enum.Material.Neon)
  local pg=Instance.new("SurfaceGui") pg.Face=Enum.NormalId.Front pg.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud pg.PixelsPerStud=130 pg.Parent=m.PulseScreen
  local pt=Instance.new("TextLabel") pt.Size=UDim2.fromScale(1,1) pt.BackgroundTransparency=1 pt.Text="PULSO ⚡" pt.TextColor3=BLACK pt.TextScaled=true pt.Font=Enum.Font.GothamBold pt.Parent=pg
 end
 local handle=part("Mount",V(.05,.05,.05),V(0,0,0),WHITE) handle.Transparency=1 m.PrimaryPart=handle m.Parent=parent
 return m
end
return T

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.ConverterModels","ModuleScript")
s.Source=[====[
local M={}
local GOLD=Color3.fromRGB(250,208,73)
local NAVY=Color3.fromRGB(28,42,64)
local WHITE=Color3.fromRGB(247,242,215)
local GREEN=Color3.fromRGB(184,244,141)
function M.BuildRow(parent,origin,sign,prompt)
 local V=Vector3.new local A=CFrame.Angles local cyl=Enum.PartType.Cylinder
 local function model(name,x)
  local m=Instance.new("Model") m.Name=name m:SetAttribute("HomeCFrame",origin*CFrame.new(x,0,0)) m.Parent=parent return m
 end
 local function p(m,name,size,pos,color,shape,rot,mat)
  local q=Instance.new("Part") q.Name=name q.Size=size q.CFrame=m:GetAttribute("HomeCFrame")*CFrame.new(pos)*(rot or CFrame.identity)
  q.Anchored=true q.CanCollide=false q.CanQuery=false q.Color=color q.Material=mat or Enum.Material.SmoothPlastic if shape then q.Shape=shape end
  q:SetAttribute("OriginalColor",color) q:SetAttribute("OriginalTransparency",0) q.Parent=m return q
 end
 local function pedestal(m,w)
  p(m,"Base",V(w,.35,3.5),V(0,.2,0),NAVY)
  p(m,"GoldEdge",V(w,.12,3.5),V(0,.45,0),GOLD)
 end
 local function plaque(m,text,w)
  local plate=p(m,"Plaque",V(w or 3.85,1.45,.15),V(0,1.05,1.85),WHITE)
  local lbl=sign(plate,text,Enum.NormalId.Back) lbl.TextColor3=NAVY lbl.Parent.PixelsPerStud=42 lbl.UIStroke.Thickness=1.1 return plate
 end
 local converter=model("ConverterAssembly",0) pedestal(converter,6.2)
 p(converter,"Cabinet",V(5.8,8,3.4),V(0,4.5,0),GOLD)
 p(converter,"FrontInset",V(5.3,7.5,.15),V(0,4.5,1.78),NAVY)
 p(converter,"FrontPanel",V(4.9,7.15,.12),V(0,4.5,1.88),WHITE)
 local display=p(converter,"Display",V(4.5,2.65,.13),V(0,6.55,1.98),Color3.fromRGB(22,37,21))
 sign(display,"10 ✨ = 💵 1\nInserir brilho",Enum.NormalId.Back) display.Sign.Text.TextColor3=Color3.fromRGB(248,249,172)
 local progressGui=display.Sign
 local bar=Instance.new("Frame") bar.Name="ConversionTrack" bar.Size=UDim2.fromScale(.8,.15) bar.Position=UDim2.fromScale(.1,.72) bar.BackgroundColor3=Color3.fromRGB(36,60,35) bar.BorderSizePixel=0 bar.Visible=false bar.Parent=progressGui
 local corner=Instance.new("UICorner") corner.CornerRadius=UDim.new(1,0) corner.Parent=bar
 local fill=Instance.new("Frame") fill.Name="Fill" fill.Size=UDim2.fromScale(0,1) fill.BackgroundColor3=GREEN fill.BorderSizePixel=0 fill.Parent=bar local c=corner:Clone() c.Parent=fill
 p(converter,"OutputSlot",V(4.2,1.4,.2),V(0,2.05,2),NAVY)
 p(converter,"OutputShelf",V(4.4,.18,.9),V(0,1.28,2.15),GOLD)
 p(converter,"InputSlot",V(1.3,.55,.18),V(-1.3,4.1,2.01),GOLD)
 p(converter,"InputLight",V(1,.12,.05),V(-1.3,4.2,2.14),WHITE,nil,nil,Enum.Material.Neon)
 local clock=p(converter,"Gauge",V(.1,1.35,1.35),V(1.3,4.1,2.05),WHITE,cyl,A(0,math.pi/2,0))
 p(converter,"GaugeNeedle",V(.06,.55,.05),V(1.3,4.3,2.15),Color3.fromRGB(191,61,61),nil,A(0,0,-.55))
 for i=0,11 do local a=i*math.pi/6 p(converter,"GaugeMark",V(.04,.12,.05),V(1.3+math.sin(a)*.52,4.1+math.cos(a)*.52,2.16),NAVY,nil,A(0,0,-a)) end
 local header=p(converter,"Header",V(6.1,1.45,.3),V(0,9.4,1.5),WHITE) sign(header,"✨ BRILHO-MÁTICA ✨",Enum.NormalId.Back) header.Sign.Text.TextColor3=NAVY
 p(converter,"HeaderRoof",V(6.4,.18,1),V(0,10.16,1.35),GOLD)
 local interact=p(converter,"Interaction",V(5,7,3.6),V(0,4,0),GOLD) interact.Transparency=1 interact:SetAttribute("OriginalTransparency",1) prompt(interact,"sell",0,"Construir grátis")
 local ratePipe=Color3.fromRGB(232,146,56) local speedPipe=Color3.fromRGB(74,152,232)
 p(converter,"RatePipeHeader",V(16.2,.28,.28),V(10.8,7.3,-1.25),ratePipe,cyl)
 p(converter,"RatePipeJoin",V(.28,1.8,.28),V(2.9,6.5,-1.25),ratePipe,cyl,A(0,0,math.pi/2))
 p(converter,"SpeedPipeHeader",V(16.2,.28,.28),V(-10.8,7.3,-1.25),speedPipe,cyl)
 p(converter,"SpeedPipeJoin",V(.28,1.8,.28),V(-2.9,6.5,-1.25),speedPipe,cyl,A(0,0,math.pi/2))
 for i=1,4 do
  local x=5.4+(i-1)*4.5 local m=model("RateUpgrade"..i,x) pedestal(m,4)
  if i==1 then
   for _,side in {-1,1} do p(m,"PressPost",V(.4,5,.6),V(side*1.5,3,0),NAVY) end
   p(m,"PressBeam",V(3.9,.45,1.5),V(0,5.75,0),NAVY)
   p(m,"Ram",V(.7,2.5,.7),V(0,4,0),GOLD)
   p(m,"PressPlate",V(2.5,.3,1.7),V(0,2.6,0),GOLD)
   for j=1,4 do p(m,"Coin",V(.18,.45,.45),V((j-2.5)*.6,1.55,.5),GOLD,cyl,A(0,0,math.pi/2)) end
  elseif i==2 then
   local glass=p(m,"GlassRefinery",V(4,2.6,2.6),V(0,3.4,0),Color3.fromRGB(229,239,221),cyl,A(0,0,math.pi/2),Enum.Material.Glass) glass.Transparency=.65 glass:SetAttribute("OriginalTransparency",.65)
   for _,y in {1.6,5.3} do p(m,"ChamberCap",V(.35,3,3),V(0,y,0),GOLD,cyl,A(0,0,math.pi/2)) end
   p(m,"Plunger",V(.4,3.8,.4),V(0,3.5,0),GOLD)
   p(m,"RefineryTop",V(3.8,.35,2.8),V(0,5.7,0),NAVY)
  elseif i==3 then
   for _,x2 in {-1,1} do
    p(m,"SteamCylinder",V(3,1.6,1.6),V(x2*.9,2.5,0),Color3.fromRGB(179,41,47),cyl)
    for _,dx in {-.95,0,.95} do p(m,"BrassBand",V(.12,1.67,1.67),V(x2*.9+dx,2.5,0),GOLD,cyl) end
   end
   p(m,"Pipe",V(.35,2.6,.35),V(1.2,4.1,0),GOLD)
  else
   p(m,"Safe",V(3.5,4.6,2.8),V(0,2.9,0),GOLD)
   p(m,"SafeDoor",V(.25,2.6,2.6),V(0,2.9,1.55),Color3.fromRGB(183,140,44),cyl,A(0,math.pi/2,0))
   for j=0,11 do local a=j*math.pi/6 p(m,"SafeBolt",V(.15,.15,.15),V(math.cos(a)*1.08,2.9+math.sin(a)*1.08,1.7),WHITE,Enum.PartType.Ball) end
   p(m,"SafeHandle",V(1.25,.18,.2),V(0,2.9,1.85),WHITE)
   p(m,"MoneyPipe",V(.4,2,.4),V(0,6.1,0),GOLD)
   p(m,"CoinSign",V(.2,1.5,1.5),V(0,7.2,0),GOLD,cyl,A(0,math.pi/2,0))
  end
  p(m,"FeedPipe",V(.26,2.2,.26),V(0,6.2,-1.25),ratePipe,cyl,A(0,0,math.pi/2))
  plaque(m,({"Prensa de moedas","Refinaria","Impulsionador a vapor","Cofre de ouro"})[i].."\n10 ✨ = 💵 "..(i+1),3.85)
  prompt(m.Base,"rate",i,"Comprar melhoria")
 end
 for i=1,4 do
  local m=model("SpeedUpgrade"..i,-5.4-(i-1)*4.5) pedestal(m,4)
  if i==1 then
   p(m,"Gearbox",V(3.8,3.4,.8),V(0,2.6,0),GOLD)
   p(m,"GearboxPanel",V(3.5,3.1,.12),V(0,2.6,.47),WHITE)
   for j,g in {{-1,2.9,.85},{.9,2.1,.65},{1,3.7,.5}} do
    local col=if j%2==1 then GOLD else Color3.fromRGB(180,120,48)
    p(m,"GearHub",V(.12,g[3]*1.4,g[3]*1.4),V(g[1],g[2],.6),col,cyl,A(0,math.pi/2,0))
    for k=0,9 do local a=k*math.pi/5 p(m,"GearTooth",V(.22,.35,.18),V(g[1]+math.cos(a)*g[3],g[2]+math.sin(a)*g[3],.6),col,nil,A(0,0,a-math.pi/2)) end
   end
  elseif i==2 then
   p(m,"FanStand",V(.6,2,.8),V(0,1.9,0),NAVY)
   p(m,"FanShroud",V(.5,3.8,3.8),V(0,3.9,0),GOLD,cyl,A(0,math.pi/2,0))
   p(m,"FanBlack",V(.54,3.3,3.3),V(0,3.9,.1),NAVY,cyl,A(0,math.pi/2,0))
   local hubOrigin=m:GetAttribute("HomeCFrame")*CFrame.new(0,3.9,.4)
   for j=0,7 do local a=j*math.pi/4 local blade=p(m,"FanBlade",V(.16,1.45,.12),V(math.sin(a)*.8,3.9+math.cos(a)*.8,.4),WHITE,nil,A(0,0,-a)) blade:SetAttribute("Fan",true) blade:SetAttribute("HubOrigin",hubOrigin) blade:SetAttribute("HubOffset",hubOrigin:ToObjectSpace(blade.CFrame)) end
   p(m,"FanHub",V(.3,.75,.75),V(0,3.9,.5),GOLD,cyl,A(0,math.pi/2,0))
  elseif i==3 then
   p(m,"CoilCore",V(4.4,.4,.4),V(0,3.2,0),GOLD,cyl,A(0,0,math.pi/2))
   for y=1.2,5.2,.25 do p(m,"CopperLoop",V(.13,1.15,1.15),V(0,y,0),Color3.fromRGB(192,126,66),cyl,A(0,0,math.pi/2)) end
   p(m,"TeslaCap",V(.25,2,2),V(0,5.55,0),GOLD,cyl,A(0,0,math.pi/2))
   p(m,"ElectricGlow",V(.1,1.8,1.8),V(0,5.74,0),WHITE,cyl,A(0,0,math.pi/2),Enum.Material.Neon)
  else
   p(m,"ClockCase",V(3.4,7.5,1.8),V(0,4.2,0),Color3.fromRGB(112,69,42),nil,nil,Enum.Material.Wood)
   p(m,"ClockInset",V(2.8,6.9,.1),V(0,4.2,1),NAVY)
   p(m,"ClockFace",V(.1,2.4,2.4),V(0,6.35,1.15),WHITE,cyl,A(0,math.pi/2,0))
   for j=0,11 do local a=j*math.pi/6 p(m,"HourMark",V(.06,.22,.05),V(math.sin(a),6.35+math.cos(a),1.24),NAVY,nil,A(0,0,-a)) end
   p(m,"MinuteHand",V(.05,.94,.07),V(0,6.7,1.3),NAVY)
   p(m,"HourHand",V(.67,.06,.07),V(.28,6.35,1.31),NAVY)
   local pOrigin=m:GetAttribute("HomeCFrame")*CFrame.new(0,5.0,1.15)
   local rod=p(m,"PendulumRod",V(.13,2.5,.14),V(0,3.75,1.15),GOLD) rod:SetAttribute("Pendulum",true) rod:SetAttribute("HubOrigin",pOrigin) rod:SetAttribute("HubOffset",pOrigin:ToObjectSpace(rod.CFrame))
   local bob=p(m,"Pendulum",V(.2,1.1,1.1),V(0,2.4,1.15),GOLD,cyl,A(0,math.pi/2,0)) bob:SetAttribute("Pendulum",true) bob:SetAttribute("HubOrigin",pOrigin) bob:SetAttribute("HubOffset",pOrigin:ToObjectSpace(bob.CFrame))
   p(m,"ClockCrown",V(3.8,.4,2.1),V(0,8.15,0),GOLD)
  end
  p(m,"FeedPipe",V(.26,2.2,.26),V(0,6.2,-1.25),speedPipe,cyl,A(0,0,math.pi/2))
  plaque(m,({"Acelerador","Soprador turbo","Bobina de faíscas","Motor crono"})[i].."\n⏱️ "..(5-i).." SEGUNDOS",3.85)
  prompt(m.Base,"speed",i,"Comprar melhoria")
 end
 return converter
end
function M.SetOwned(model,owned,refresh)
 if not refresh and model:GetAttribute("Owned")==owned then return end
 model:SetAttribute("Owned",owned)
 for _,v in model:GetDescendants() do if v:IsA("BasePart") then
  local original=v:GetAttribute("OriginalColor") or v.Color
  local transparency=v:GetAttribute("OriginalTransparency") or v.Transparency
  local material=v:GetAttribute("OriginalMaterial") or (if v:GetAttribute("ArtEmissive") then "Neon" else v.Material.Name)
  v:SetAttribute("OriginalColor",original)
  v:SetAttribute("OriginalTransparency",transparency)
  v:SetAttribute("OriginalMaterial",material)
  v.Color=if owned then original else Color3.fromRGB(82,174,247)
  v.Transparency=if owned then transparency else math.max(.43,transparency)
  v.Material=if owned then Enum.Material[material] else Enum.Material.SmoothPlastic
 end end
end
return M

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.MachineModels","ModuleScript")
s.Source=[====[
local B={}
local V=Vector3.new local A=CFrame.Angles local CY=Enum.PartType.Cylinder
local navy=Color3.fromRGB(29,43,65) local white=Color3.fromRGB(234,235,224) local gold=Color3.fromRGB(249,199,57) local cyan=Color3.fromRGB(82,244,237)
function B.Build(parent,id,item,origin,sign,prompt)
 local m=Instance.new("Model") m.Name="Machine"..id m:SetAttribute("HomeCFrame",origin) m:SetAttribute("Area",item.Area)
 local function p(n,s,x,c,shape,rot,mat)
  local q=Instance.new("Part") q.Name=n q.Size=s q.CFrame=origin*CFrame.new(x)*(rot or CFrame.identity) q.Color=c or navy q.Material=mat or Enum.Material.SmoothPlastic q.Anchored=true q.CanCollide=false if shape then q.Shape=shape end
  q.CanQuery=false q:SetAttribute("OriginalColor",q.Color) q:SetAttribute("OriginalTransparency",0) q.Parent=m return q
 end
 local function disc(n,y,r,d,col,z) return p(n,V(d,r*2,r*2),V(0,y,z or 0),col,CY,A(0,math.pi/2,0)) end
 local function vertical(n,y,r,h,col) return p(n,V(h,r*2,r*2),V(0,y,0),col,CY,A(0,0,math.pi/2)) end
 local function neon(n,s,x,col) return p(n,s,x,col or cyan,nil,nil,Enum.Material.Neon) end
 local function pivotAnimation(part,kind,center)
  part:SetAttribute(kind,true)
  part:SetAttribute("HubOrigin",center)
  part:SetAttribute("HubOffset",center:ToObjectSpace(part.CFrame))
 end
 local function screen(text,x,s)
  local q=p("Readout",s or V(3,1.4,.15),x,navy) sign(q,text,Enum.NormalId.Back) q.Sign.Text.TextColor3=cyan return q
 end
 p("Base",V(5,.45,4),V(0,.25,0),navy)
 local style=item.Style
 if style=="rotator" or style=="buffer" then
  p("Column",V(.8,8,.8),V(0,4.3,0),if style=="buffer" then gold else navy)
  if style=="buffer" then
   p("MotorCabinet",V(2.8,3,2.3),V(0,2,0),gold)
   for y=1.2,2.8,.35 do p("Vent",V(2,.1,.1),V(0,y,1.2),navy) end
  else for z=-.9,.9,.25 do p("OrangeFin",V(.16,2.6,2.6),V(z,5.5,0),Color3.fromRGB(247,146,34),CY) end end
  local direction=if id==2 then -1 else 1
  p("ContactArm",V(10.5,.5,.5),V(direction*5,8.3,0),gold)
  p("Spinner",V(.4,2.4,2.4),V(direction*10.5,8.3,0),white,CY):SetAttribute("Spin",true)
 elseif style=="rail" then
  for _,x in {-2,2} do p("RailPost",V(.4,13,.5),V(x,6.5,0),white) end
  p("OverheadRail",V(6,.45,14),V(0,13,5),navy)
  local carriage=p("Carriage",V(1.1,.7,1.2),V(0,12.6,10),Color3.fromRGB(209,43,43)) carriage:SetAttribute("RailSlide",true)
  local piston=p("Piston",V(.25,3,.25),V(0,10.8,10),white) piston:SetAttribute("RailSlide",true)
  local sp=disc("Spinner",9,.9,.35,Color3.fromRGB(80,173,239),10) sp:SetAttribute("Spin",true) sp:SetAttribute("RailSlide",true)
 elseif style=="fan" then
  p("Pedestal",V(.35,4,.35),V(0,2.4,0),white)
  disc("Shroud",5,2,.18,white)
  disc("DarkInterior",5,1.8,.22,navy,.1)
  local hub=origin*CFrame.new(0,5,.3)
  for i=0,7 do
   local a=i*math.pi/4
   local blade=p("FanBlade",V(.32,1.5,.16),V(math.sin(a)*.95,5+math.cos(a)*.95,.3),white,nil,A(0,0,-a+.2))
   pivotAnimation(blade,"Fan",hub)
  end
  disc("Hub",5,.45,.35,gold,.35)
 elseif style=="pump" then
  vertical("OilTank",2.2,.8,3,Color3.fromRGB(67,151,91))
  p("PumpMotor",V(2,1.3,1.5),V(1.3,1,0),Color3.fromRGB(75,160,102))
  disc("Gauge",3.5,.45,.2,white,1)
  for _,x in {-2,2} do p("OilPipe",V(.22,.22,5),V(x,.5,2),navy) end
 elseif style=="ac" or style=="filter" or style=="panel" or style=="pegboard" then
  local col=if style=="pegboard" then Color3.fromRGB(164,125,72) else white
  p("WallUnit",V(6,3.4,1.2),V(0,5,0),col)
  if style=="panel" then screen("⚙️ CALIBRAÇÃO\nEFICIÊNCIA +60%",V(0,5,.7),V(5.5,2.5,.1))
  elseif style=="pegboard" then
   for j=1,7 do p("ToolHandle",V(.22,1.6,.25),V(-2.5+j*.65,5,.8),Color3.fromHSV(j/8,.7,.85)) p("ToolHead",V(.65,.3,.3),V(-2.5+j*.65,5.8,.8),navy) end
   disc("SharpeningWheel",4.4,.65,.2,white,.9)
  else for y=4.1,5.9,.3 do p("VentSlat",V(5.5,.09,.1),V(0,y,.66),navy) end end
 elseif style=="tanks" or style=="compressor" then
  for _,x in {-1.1,1.1} do p("AirTank",V(4,1.65,1.65),V(x,2.5,0),Color3.fromRGB(184,37,47),CY,A(0,0,math.pi/2)) end
  p("Motor",V(3,1.4,1.8),V(0,5,0),if style=="compressor" then white else navy)
  for j=1,8 do p("CoolingFin",V(.14,1.7,1.8),V(-1.35+j*.3,5,0),navy) end
  disc("PressureGauge",3.1,.55,.2,white,1.2)
  p("Hose",V(.2,5,.2),V(2,3,0),gold)
 elseif style=="drum" then
  for _,x in {-2,2} do p("Leg",V(.3,4,.3),V(x,2,0),gold,nil,A(0,0,x*.12)) end
  disc("Drum",3.3,2,3.5,Color3.fromRGB(221,166,47))
  disc("DrumMouth",3.3,1.5,.16,navy,1.85)
  disc("Spinner",3.3,1.2,.2,white,1.95):SetAttribute("Spin",true)
 elseif style=="engine" then
  p("EngineBlock",V(3,3,2.7),V(0,2.2,0),Color3.fromRGB(184,39,48))
  for _,x in {-1,1} do for z=-1,1,.65 do p("V8Cylinder",V(.7,2,.7),V(x,3.5,z),navy,CY,A(0,0,x*.6)) end end
  disc("Flywheel",2,.85,.35,white,1.6):SetAttribute("Spin",true)
 elseif style=="arc" then
  p("Cabinet",V(3.6,4,3),V(0,2.5,0),navy)
  p("Mast",V(.4,4,.4),V(0,6,0),gold)
  disc("ArcRing",7,1.6,.2,white)
  disc("ArcCore",7,1.1,.23,cyan,.15).Material=Enum.Material.Neon
  for _,x in {-1.7,1.7} do for _,z in {-1.2,1.2} do p("Wheel",V(.3,.7,.7),V(x,.5,z),navy,CY) end end
 elseif style=="sander" then
  p("BeltTower",V(2,9,2),V(0,5,0),navy)
  p("SandingBelt",V(2.2,8,.2),V(0,5,1.15),Color3.fromRGB(147,121,80),nil,nil,Enum.Material.Fabric)
  for y=1.5,8.5,.55 do p("BeltSeam",V(2.2,.08,.1),V(0,y,1.28),Color3.fromRGB(114,93,62)) end
  disc("SandingDisk",4,1.4,.3,gold,1.5):SetAttribute("Spin",true)
 elseif style=="cnc" then
  p("Enclosure",V(7,7,5),V(0,4,0),white)
  p("BlueFrame",V(6.4,5.8,.25),V(0,4.3,2.65),navy)
  local glass=p("SafetyGlass",V(5.4,4.8,.15),V(0,4.4,2.85),Color3.fromRGB(154,208,221),nil,nil,Enum.Material.Glass) glass.Transparency=.55 glass:SetAttribute("OriginalTransparency",.55)
  screen("CNC • EXECUTAR",V(4,4,2),V(2,1.5,.2))
  neon("Status",V(.2,4,.2),V(3.1,4,2.9))
 elseif style=="robot" then
  vertical("RobotPedestal",1.5,1.6,2,gold)
  p("LowerArm",V(1.1,4,1.1),V(-.7,4,0),gold,nil,A(0,0,.4))
  p("UpperArm",V(4,.9,1),V(.6,6,0),gold,nil,A(0,0,-.3))
  for _,pos in {V(0,2.5,0),V(-1.4,5.5,0),V(2.4,5.5,0)} do p("RobotJoint",V(1.4,1.4,1.4),pos,white,Enum.PartType.Ball) end
  disc("Spinner",4.9,.8,.4,white,1):SetAttribute("Spin",true)
  screen("🤖 AUTOMÁTICO",V(-2,2.5,2))
 elseif style=="cyclone" then
  for _,x in {-1.5,1.5} do p("SupportLeg",V(.2,8,.2),V(x,4,0),navy) end
  vertical("CollectionBin",1.8,1.2,2.8,navy)
  vertical("FilterHousing",6,1.6,5,white)
  for _,y in {4,7,8.6} do vertical("Seal",y,1.65,.15,gold) end
  p("Duct",V(4,.6,.6),V(1.7,8.2,0),white)
 elseif style=="laser" then
  p("LaserHousing",V(5,3,2.5),V(0,4,0),white)
  for _,x in {-2,2} do p("LaserStand",V(.65,3,.65),V(x,1.8,0),navy) end
  for z=-1,1,.5 do disc("LaserRing",4,.75,.2,Color3.fromRGB(224,45,54),z) end
  p("Emitter",V(1,1,4),V(0,4,1.4),navy)
  neon("LaserLens",V(.8,.8,.2),V(0,4,3.5),Color3.fromRGB(248,50,70))
 elseif style=="sonic" then
  p("Console",V(4,2.5,3),V(0,1.8,0),navy)
  p("Dish",V(.3,4,4),V(0,4,0),white,CY,A(0,0,.45)*A(0,math.pi/2,0))
  for j=0,5 do local a=j*math.pi/3 neon("Transducer",V(.3,.3,.3),V(math.sin(a)*1.45,4+math.cos(a)*1.45,.5)) end
  neon("SonicRod",V(.25,4,.25),V(0,6,0))
 elseif style=="plasma" or style=="fusion" or style=="blackhole" then
  local energy=if style=="plasma" then Color3.fromRGB(245,104,250) elseif style=="blackhole" then Color3.fromRGB(183,83,255) else cyan
  vertical("ChamberBase",.8,2.5,.8,navy)
  for _,y in {1.4,3,4.8,6.5,8} do vertical("ChamberRing",y,2,.16,gold) end
  for i=0,3 do local a=i*math.pi/2 p("Strut",V(.25,7,.25),V(math.cos(a)*2,4.6,math.sin(a)*2),white) end
  local core=p("EnergyCore",V(2,5,2),V(0,4.7,0),energy,if style=="blackhole" then Enum.PartType.Ball else nil,nil,Enum.Material.Neon)
  if style=="blackhole" then core.Size=V(2.8,2.8,2.8) core.Color=navy end
  screen(if style=="blackhole" then "🌌 SINGULARIDADE" else "⚡ ENERGIA 100%",V(0,2,2.5))
 elseif style=="computer" then
  for _,x in {-1.3,1.3} do
   p("ServerRack",V(2.2,8,2.8),V(x,4.3,0),navy)
   for y=1,7.5,.65 do p("ServerSlot",V(1.8,.4,.1),V(x,y,1.45),white) neon("Status",V(.18,.18,.12),V(x+.65,y,1.53)) end
  end
  screen("💻 CÁLCULO QUÂNTICO",V(0,8.8,0),V(5,1,.2))
 elseif style=="reality" then
  for i=0,3 do local a=i*math.pi/2
   p("RealityFrame",V(.18,6,.18),V(math.sin(a)*2.6,4.4,math.cos(a)*2.6),Color3.fromHSV(i/4,.7,1),nil,nil,Enum.Material.Neon)
   p("RealityBeam",V(5.2,.18,.18),V(0,1.4+i*1.9,math.cos(a)*2.6),Color3.fromHSV(i/4,.7,1),nil,A(0,a,0),Enum.Material.Neon)
  end
  local cube=neon("FloatingCube",V(2,2,2),V(0,4.6,0),Color3.fromRGB(230,93,255))
  cube:SetAttribute("Spin",true) cube:SetAttribute("SpinAxis","XY")
 elseif style=="chrono" then
  p("ClockCase",V(5.3,10,2.5),V(0,5.3,0),Color3.fromRGB(107,56,35))
  disc("ClockFace",7.4,2.1,.2,gold,1.4)
  for i=0,11 do local a=i*math.pi/6 p("HourMark",V(.12,.3,.1),V(math.sin(a)*1.7,7.4+math.cos(a)*1.7,1.57),navy,nil,A(0,0,-a)) end
  p("ClockHand",V(.1,1.5,.13),V(0,8,1.64),navy)
  local hinge=origin*CFrame.new(0,5,1.5)
  pivotAnimation(p("Pendulum",V(.16,3,.16),V(0,3.5,1.5),gold),"Pendulum",hinge)
  pivotAnimation(disc("PendulumBob",2,1,.2,gold,1.5),"Pendulum",hinge)
 elseif style=="gravity" then
  for _,y in {.8,9} do vertical("GravityCap",y,2.3,.6,white) end
  local glass=vertical("GravityTube",5,1.8,7.8,white) glass.Material=Enum.Material.Glass glass.Transparency=.75 glass:SetAttribute("OriginalTransparency",.75)
  for y=2,8,2 do p("GravityOrb",V(1.8,1.8,1.8),V(0,y,0),cyan,Enum.PartType.Ball,nil,Enum.Material.Neon) end
 elseif style=="energy" then
  for i=0,5 do local a=i*math.pi/3 p("GoldenCoil",V(.5,9,.5),V(math.cos(a)*1.8,5,math.sin(a)*1.8),gold) end
  neon("EnergyShaft",V(.7,10,.7),V(0,5.5,0),Color3.fromRGB(255,239,142))
  for _,y in {1,4,7,10} do vertical("EnergyRing",y,2.3,.2,gold) end
 elseif style=="battery" then
  p("BatteryFrame",V(7,.4,5),V(0,8,0),white)
  for _,x in {-2,2} do for _,z in {-1.3,1.3} do
   p("AntimatterCell",V(1.3,6,1.3),V(x,4.7,z),navy,CY,A(0,0,math.pi/2))
   neon("CellGlow",V(.16,5,.16),V(x,4.7,z+.65),Color3.fromRGB(224,83,248))
  end end
 elseif style=="infinity" then
  for _,x in {-3,3} do
   local center=V(x,4.7,0)
   for i=0,19 do local a=i*math.pi/10 p("PortalRing",V(.65,.65,.4),center+V(math.sin(a)*2.35,math.cos(a)*2.35,0),if x<0 then cyan else Color3.fromRGB(213,93,255),nil,A(0,0,-a),Enum.Material.Neon) end
   local portal=p("Portal",V(.1,4.2,4.2),center,navy,CY,A(0,math.pi/2,0)) portal.Material=Enum.Material.Neon
  end
 elseif style=="nanobots" then
  p("NanoTable",V(6,2,4),V(0,1.7,0),white)
  local dome=p("Dome",V(3,3,3),V(0,3,0),white,Enum.PartType.Ball,nil,Enum.Material.Glass) dome.Transparency=.65 dome:SetAttribute("OriginalTransparency",.65)
  for j=1,8 do neon("Nanobot",V(.2,.2,.2),V(math.sin(j)*1,3+math.cos(j),math.cos(j*2))) end
  screen("NANO • 99,9%",V(0,1.8,2.1))
 end
 local plate=p("Nameplate",V(5.2,1.5,.14),V(0,.95,2.25),navy) local lbl=sign(plate,item.Name.."\n💵 "..require(script.Parent.Config).Format(item.Cost),Enum.NormalId.Back) lbl.Parent.PixelsPerStud=40 lbl.UIStroke.Thickness=1.1
 local interact=p("Interaction",V(5,5,4),V(0,2.5,0),navy) interact.Transparency=1 interact:SetAttribute("OriginalTransparency",1) prompt(interact,"machine",id,"Comprar")
 m.Parent=parent return m
end
return B

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.WorldFactory","ModuleScript")
s.Source=[====[
local W={}
local RS=game:GetService("ReplicatedStorage") local G=RS:WaitForChild("DiamondGame")
local C=require(G.Config) local Tools=require(G.ToolModels) local Converter=require(G.ConverterModels) local Machines=require(G.MachineModels)
local Art=require(G.ArtLibrary)
local V=Vector3.new local CF=CFrame.new local A=CFrame.Angles
local white=Color3.fromRGB(241,239,226) local navy=Color3.fromRGB(30,43,63) local cyan=Color3.fromRGB(70,238,228) local wood=Color3.fromRGB(115,65,37) local gold=Color3.fromRGB(248,196,61)
W.LobbyPosition=V(-220,3,115)
function W.Part(parent,name,size,cf,color,material,shape)
 local p=Instance.new("Part") p.Name=name p.Size=size p.CFrame=cf p.Color=color p.Material=material or Enum.Material.SmoothPlastic p.Anchored=true
 p.TopSurface=Enum.SurfaceType.Smooth p.BottomSurface=Enum.SurfaceType.Smooth if shape then p.Shape=shape end p.Parent=parent return p
end
function W.Label(part,text,face)
 local g=Instance.new("SurfaceGui") g.Name="Sign" g.Face=face or Enum.NormalId.Front g.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud g.PixelsPerStud=35 g.Parent=part
 local t=Instance.new("TextLabel") t.Name="Text" t.BackgroundTransparency=1 t.Size=UDim2.fromScale(1,1) t.Font=Enum.Font.FredokaOne t.TextColor3=white t.TextScaled=true t.TextWrapped=true t.Text=text t.Parent=g
 local s=Instance.new("UIStroke") s.Thickness=2 s.Color=Color3.fromRGB(24,26,32) s.Parent=t
 local pad=Instance.new("UIPadding") pad.PaddingTop=UDim.new(.06,0) pad.PaddingBottom=UDim.new(.06,0) pad.PaddingLeft=UDim.new(.04,0) pad.PaddingRight=UDim.new(.04,0) pad.Parent=t return t
end
function W.Prompt(part,kind,id,text)
 local p=Instance.new("ProximityPrompt") p.ActionText=text or "Ver" p.ObjectText=part:GetAttribute("Title") or part.Name p.MaxActivationDistance=11 p.RequiresLineOfSight=false p.Parent=part p:SetAttribute("Kind",kind) p:SetAttribute("Id",id or 0) return p
end
function W.BuildSideExterior(plot,origin,side)
 local wall=Instance.new("Model") wall.Name=if side>0 then "GarageExterior" else "WorkshopExterior"
 local function piece(name,size,y,z,material,color)
  return W.Part(wall,name,size,CF(origin+V(side,y,z)),color or white,material)
 end
 piece("BaseWall",V(1,5,70),2.5,0,Enum.Material.Plaster)
 piece("UpperWall",V(1,5,70),15.5,0,Enum.Material.Plaster)
 -- Fill the spans between the three 12×8 openings, including the end piers.
 for _,span in {{-35,-26},{-14,-6},{6,14},{26,35}} do
  piece("WindowPier",V(1,8,span[2]-span[1]),9,(span[1]+span[2])/2,Enum.Material.Plaster)
 end
 local trim=Color3.fromRGB(225,230,226)
 for _,z in {-20,0,20} do
  for _,offset in {-5.94,5.94} do
   piece("WindowJamb",V(1.28,8.24,.42),9,z+offset,Enum.Material.SmoothPlastic,trim)
  end
  piece("WindowHead",V(1.28,.38,12.3),12.96,z,Enum.Material.SmoothPlastic,trim)
  piece("WindowSill",V(1.70,.42,12.52),5.02,z,Enum.Material.Concrete,trim)
  piece("WindowMullion",V(.55,7.74,.24),9,z,Enum.Material.SmoothPlastic,trim)
  piece("WindowCrossbar",V(.55,.24,11.8),9,z,Enum.Material.SmoothPlastic,trim)
  local glass=piece("WindowGlass",V(.14,8.04,12.04),9,z,Enum.Material.Glass,Color3.fromRGB(175,215,227))
  glass.Transparency=.78 glass.CastShadow=false
 end
 wall.Parent=plot
 return wall
end

function W.BuildPlot(index)
 local m=Instance.new("Model") m.Name="Plot"..index m:SetAttribute("Index",index) m:SetAttribute("Owner",0)
 local origin=V((index-1)*220,0,-140)
 local function p(n,s,pos,col,mat,rot,shape) return W.Part(m,n,s,CF(origin+pos)*(rot or CFrame.identity),col or white,mat,shape) end
 local function window(x,y,z,rot)
  local o=CF(origin+V(x,y,z))*(rot or CFrame.identity)
  for _,dx in {-6.8,6.8} do W.Part(m,"WindowFrame",V(.4,8.8,.7),o*CF(dx,0,0),white,Enum.Material.Plaster) end
  for _,dy in {-4.2,0,4.2} do W.Part(m,"WindowFrame",V(14,.35,.7),o*CF(0,dy,0),white,Enum.Material.Plaster) end
  W.Part(m,"WindowFrame",V(.25,8.5,.6),o,white,Enum.Material.Plaster)
  local glass=W.Part(m,"WindowGlass",V(14,8,.1),o,Color3.fromRGB(165,220,229),Enum.Material.Glass) glass.Transparency=.82
 end
 local function roof(cx,cz,width,depth,height,pitched)
  if pitched then
   for _,side in {-1,1} do
    local angle=-side*math.rad(19)
    p("Roof",V(width/2+3,.5,depth+2),V(cx+side*width/4,height+3,cz),Color3.fromRGB(63,65,70),Enum.Material.Slate,A(0,0,angle))
    p("Ceiling",V(width/2+2,.25,depth+1),V(cx+side*width/4,height+2.5,cz),white,nil,A(0,0,angle))
    for z=cz-depth/2+3,cz+depth/2-3,8 do p("Rafter",V(width/2+2,.35,.45),V(cx+side*width/4,height+2.15,z),Color3.fromRGB(57,35,28),Enum.Material.Wood,A(0,0,angle)) end
   end
  else p("Ceiling",V(width,.5,depth),V(cx,height,cz),white) end
  for z=cz-depth/2+6,cz+depth/2-6,12 do
   local lamp=p("CeilingLight",V(13,.16,.55),V(cx,height-.6,z),white,Enum.Material.Neon)
   local l=Instance.new("PointLight") l.Range=32 l.Brightness=.65 l.Parent=lamp
  end
 end
 p("WoodFloor",V(80,.45,70),V(0,-.2,0),wood,Enum.Material.WoodPlanks)
 -- Openings are real holes, with windows above short walls.
 for _,x in {-27,27} do
  p("FrontWallLower",V(26,6,1),V(x,3,35),white,Enum.Material.Plaster)
  p("FrontWallUpper",V(26,2,1),V(x,15.5,35),white,Enum.Material.Plaster)
  for _,dx in {-10,10} do p("FrontPier",V(6,9,1),V(x+dx,10,35),white,Enum.Material.Plaster) end
  window(x,10,35)
 end
 p("FrontLintel",V(28,2,1),V(0,15.5,35),white,Enum.Material.Plaster)
 for _,side in {-1,1} do p("FrontDoorJamb",V(10,14.5,1),V(side*9,7.25,35),white,Enum.Material.Plaster) end
 local door=p("FrontDoor",V(8,14.5,.5),V(0,7.25,35),Color3.fromRGB(40,66,104)) W.Prompt(door,"lobby",0,"🏠 Voltar ao lobby") door.CanCollide=false door.Transparency=.3
 for _,x in {-40,40} do for _,z in {-25,25} do p("SideWall",V(1,20,20),V(x,10,z),white,Enum.Material.Plaster) end p("SideLintel",V(1,6,30),V(x,17,0),white,Enum.Material.Plaster) end
 p("BackWall",V(9,20,1),V(-35.5,10,-35),white,Enum.Material.Plaster)
 p("BackWall",V(53,20,1),V(13.5,10,-35),white,Enum.Material.Plaster)
 p("BackLintel",V(18,6,1),V(-22,17,-35),white,Enum.Material.Plaster)
 roof(0,0,80,70,20,true)
 for _,z in {-35,35} do for _,side in {-1,1} do
  local gable=Instance.new("WedgePart") gable.Name="GableWall" gable.Size=V(1,13.7,40) gable.CFrame=CF(origin+V(side*20,23,z))*A(0,-side*math.pi/2,0) gable.Anchored=true gable.Color=white gable.Material=Enum.Material.Plaster gable.Parent=m
 end end
 local entry=p("Entry",V(4,.1,4),V(0,.4,25),navy) entry.Transparency=1 entry.CanCollide=false
 p("Workbench",V(25,1,15),V(0,3,0),wood,Enum.Material.Wood)
 p("WorkbenchMat",V(23,.1,13),V(0,3.56,0),Color3.fromRGB(49,150,143))
 for _,x in {-10,10} do for _,z in {-5,5} do p("TableLeg",V(1,3,1),V(x,1.3,z),wood,Enum.Material.Wood) end end
 for _,x in {-10.5,10.5} do p("GantryPost",V(.45,12,.45),V(x,9.5,0),white) end
 p("Gantry",V(22,.5,.6),V(0,15.5,0),navy) p("Suspension",V(.15,4,.15),V(0,13,0),navy)
 local gem=Instance.new("ProceduralModel") gem.Name="Diamond" gem.Size=V(9,7,9) gem.Generator=G.DiamondGenerator gem:SetAttribute("Progress",0) gem:SetAttribute("Goal",C.Goal(1)) gem:SetAttribute("Cycle",1) gem.Parent=m gem:PivotTo(CF(origin+V(0,9,0)))
 local hit=p("DiamondTarget",V(8.8,7.5,8.8),V(0,8.8,0),cyan) hit.Transparency=1 hit.CanCollide=false hit:SetAttribute("CleanTarget",true)
 local board=p("ProgressBoard",V(24,2.2,.2),V(0,3,7.8),navy)
 local boardText=W.Label(board,"Diamante bruto  •  0.00%\n0 / 250B ✨",Enum.NormalId.Back)
 boardText.Position=UDim2.fromScale(.11,0) boardText.Size=UDim2.fromScale(.73,.90)
 boardText.Parent.LightInfluence=.1
 local badge=Instance.new("TextLabel") badge.Name="ShineIcon" badge.AnchorPoint=Vector2.new(0,.5)
 badge.Size=UDim2.fromOffset(60,60) badge.Position=UDim2.new(0,10,.5,0) badge.BackgroundColor3=Color3.fromRGB(25,108,174)
 badge.Text="💎" badge.TextColor3=Color3.new(1,1,1) badge.Font=Enum.Font.FredokaOne badge.TextScaled=true badge.Parent=boardText.Parent
 local corner=Instance.new("UICorner") corner.CornerRadius=UDim.new(1,0) corner.Parent=badge
 local multiplier=Instance.new("TextLabel") multiplier.Name="Multiplier" multiplier.BackgroundTransparency=1
 multiplier.Size=UDim2.fromScale(.15,.82) multiplier.Position=UDim2.fromScale(.84,.04)
 multiplier.Text="×1.00" multiplier.TextColor3=cyan multiplier.Font=Enum.Font.GothamBold multiplier.TextScaled=true multiplier.Parent=boardText.Parent
 local progressTrack=Instance.new("Frame") progressTrack.Name="ProgressTrack" progressTrack.BorderSizePixel=0
 progressTrack.Size=UDim2.fromScale(.81,.045) progressTrack.Position=UDim2.fromScale(.16,.91)
 progressTrack.BackgroundColor3=Color3.fromRGB(58,81,103) progressTrack.Parent=boardText.Parent
 local progressFill=Instance.new("Frame") progressFill.Name="Fill" progressFill.BorderSizePixel=0
 progressFill.Size=UDim2.fromScale(0,1) progressFill.BackgroundColor3=cyan progressFill.Parent=progressTrack
 Converter.BuildRow(m,CF(origin+V(16,0,-31.5)),W.Label,W.Prompt)
 local conv=p("Converter",V(.2,.2,.2),V(16,4,-29),gold) conv.Transparency=1 conv.CanCollide=false
 -- Side rooms have distinct interiors and their own hand tool display.
 for _,area in {2,3} do
  local cx=if area==2 then 62 else -62
  p("RoomFloor",V(44,.4,70),V(cx,-.2,0),Color3.fromRGB(172,174,170),Enum.Material.Concrete)
  p("RoomBack",V(44,18,1),V(cx,9,-35),white,Enum.Material.Plaster)
  p("RoomFront",V(44,18,1),V(cx,9,35),white,Enum.Material.Plaster)
  local side=if area==2 then 84 else -84
  W.BuildSideExterior(m,origin,side)
  roof(cx,0,44,70,18,false)
  if area==2 then
   p("RollerDoor",V(23,12,.2),V(cx,6,34.3),Color3.fromRGB(207,208,200))
   for y=1,11,1 do p("DoorSlat",V(23,.05,.1),V(cx,y,34.1),Color3.fromRGB(151,157,160)) end
   for _,z in {-25,25} do p("AirPipe",V(25,.35,.35),V(cx,15,z),Color3.fromRGB(74,142,220)) end
  else
   p("WorkshopBench",V(30,1,4),V(cx,3,-31),wood,Enum.Material.Wood)
   p("ToolPegboard",V(30,6,.3),V(cx,7,-34),Color3.fromRGB(166,133,77))
   for i=1,12 do p("HangingTool",V(.25,2,.35),V(cx-13+i*2,7,-33.7),Color3.fromHSV(i/13,.7,.8)) end
   p("RedDrawers",V(6,5,4),V(cx-14,2.5,25),Color3.fromRGB(180,37,45))
   for y=1,4 do p("DrawerHandle",V(4,.12,.1),V(cx-14,y,27.1),white) end
   for y=2,10,3 do p("StorageShelf",V(10,.3,3),V(cx+15,y,27),navy) for x=-1,1 do p("CardboardBox",V(2.7,2.5,2.7),V(cx+15+x*3,y+1.4,27),Color3.fromRGB(145,112,60)) end end
  end
  local gate=p("Gate"..area,V(.5,14,30),V(if area==2 then 40 else -40,7,0),if area==2 then Color3.fromRGB(85,170,242) else gold,Enum.Material.Glass) gate.Transparency=.3
  gate:SetAttribute("Title",C.Areas[area].Name) W.Label(gate,"🔒 "..C.Areas[area].Name.."\n💵 "..C.Format(C.Areas[area].Cost),if area==2 then Enum.NormalId.Left else Enum.NormalId.Right) W.Prompt(gate,"area",area,"Desbloquear")
 end
 p("LabFloor",V(68,.4,60),V(-6,-.2,-65),Color3.fromRGB(160,172,180),Enum.Material.Concrete)
 for _,x in {-40,40} do p("LabSideWall",V(1,18,60),V(x,9,-65),Color3.fromRGB(212,219,218),Enum.Material.Concrete) end
 p("LabBack",V(80,18,1),V(0,9,-95),white)
 roof(0,-65,80,60,18,false)
 for _,x in {-24,0,24} do
  p("LabCabinet",V(18,3.5,4),V(x,1.8,-92.5),white)
  p("LabCounter",V(18,.3,4.3),V(x,3.7,-92.5),Color3.fromRGB(83,91,96),Enum.Material.Marble)
  local screen=p("Computer",V(4,2.5,.2),V(x,5.2,-92.5),cyan,Enum.Material.Neon)
 end
 local labMetal=Color3.fromRGB(41,63,78)
 local stairColor=Color3.fromRGB(63,82,103)
 local function roomGate(area,size,pos,color)
  local item=C.Areas[area]
  local gate=p("Gate"..area,size,pos,color,Enum.Material.Glass)
  gate.Transparency=.3 gate:SetAttribute("Title",item.Name)
  W.Label(gate,"🔒 "..item.Name.."\n💵 "..C.Format(item.Cost),Enum.NormalId.Back)
  local prompt=W.Prompt(gate,"area",area,"Desbloquear")
  prompt.RequiresLineOfSight=true
  return gate
 end
 roomGate(4,V(18,14,.5),V(-22,7,-35),cyan)
 for _,x in {-31,-13} do
  p("LabDoorFrame",V(.45,14,1.25),V(x,7,-35),labMetal,Enum.Material.Metal)
 end
 local labHeader=p("LabHeader",V(12,1.5,.28),V(-22,12,-34.54),labMetal,Enum.Material.Metal)
 labHeader.CanCollide=false labHeader.CanQuery=false
 W.Label(labHeader,"LABORATÓRIO",Enum.NormalId.Back)
 p("LabThreshold",V(17.5,.06,1.2),V(-22,.03,-35),labMetal,Enum.Material.DiamondPlate)

 local landingFront, stairStart, stairEnd=-35,-45,-83.4
 local stairX, stairWidth=33.75,11.5
 local treadCount, treadDepth, rise=32,1.2,24.25/32
 p("Landing",V(stairWidth,.4,landingFront-stairStart),V(stairX,-.2,(landingFront+stairStart)/2),labMetal,Enum.Material.DiamondPlate)
 roomGate(5,V(stairWidth,7.5,.4),V(stairX,3.75,stairStart+.2),Color3.fromRGB(177,116,229))
 local stairSign=p("BasementHeader",V(stairWidth,1.45,.55),V(stairX,8.22,stairStart),labMetal,Enum.Material.Metal)
 W.Label(stairSign,"PORÃO  ↓",Enum.NormalId.Back).Parent.LightInfluence=.1
 local wayBack=W.Label(stairSign,"LABORATÓRIO  ↑",Enum.NormalId.Front)
 wayBack.Parent.Name="ReturnSign" wayBack.Parent.LightInfluence=.1
 p("StairTransom",V(stairWidth,9.1,.3),V(stairX,13.5,stairStart),labMetal,Enum.Material.Metal)
 for _,x in {28.15,39.45} do
  p("StairDoorFrame",V(.34,7.6,.62),V(x,3.8,stairStart),labMetal,Enum.Material.Metal)
 end
 p("StairFoundation",V(stairWidth,24.25,.5),V(stairX,-12.125,landingFront),stairColor,Enum.Material.Concrete)
 p("StairOuterWall",V(.65,24.25,87),V(39.75,-12.125,-78.5),stairColor,Enum.Material.Concrete)
 -- The retaining wall closes the void beside the top steps. The bottom opens into the basement.
 p("StairRetainingWall",V(.5,24.25,31.5),V(28,-12.125,-60.75),stairColor,Enum.Material.Concrete)
 for i=1,treadCount do
  local z=stairStart-(i-.5)*treadDepth
  local top=-i*rise
  p("BasementStep",V(stairWidth,.82,treadDepth+.02),V(stairX,top-.41,z),stairColor,Enum.Material.DiamondPlate)
  local edge=p("StairNosing",V(stairWidth-.6,.045,.12),V(stairX,top+.028,z-treadDepth/2+.12),
   if i%4==0 then cyan else Color3.fromRGB(152,179,193),Enum.Material.Metal)
  edge.CanCollide=false edge.CanQuery=false
 end
 p("RearLabLanding",V(stairWidth,.4,11.6),V(stairX,-.2,-89.2),labMetal,Enum.Material.DiamondPlate)
 local function railing(pos,length,yaw)
  local rail=p("StairGuard",V(length,3.5,.22),pos,Color3.fromRGB(78,166,193),Enum.Material.Glass,A(0,yaw,0))
  rail.Transparency=.53
  local top=p("StairHandrail",V(length,.18,.27),pos+V(0,1.75,0),labMetal,Enum.Material.Metal,A(0,yaw,0))
  top.CanCollide=false top.CanQuery=false
  local glass=p("StairEnclosure",V(length,14.5,.18),pos+V(0,9,0),Color3.fromRGB(164,218,232),Enum.Material.Glass,A(0,yaw,0))
  glass.Transparency=.87 glass.CastShadow=false
 end
 railing(V(28.12,1.75,(stairStart+stairEnd)/2),stairStart-stairEnd,math.pi/2)
 railing(V(stairX,1.75,stairEnd),stairWidth,0)
 p("BasementFloor",V(80,.5,62),V(0,-24.5,-91),navy,Enum.Material.Metal)
 p("BasementWall",V(1,16,62),V(-40,-16.3,-91),navy)
 p("BasementWall",V(80,16,1),V(0,-16.3,-122),navy)
 p("BasementWall",V(68,16,1),V(-6,-16.3,-60),navy)
 p("BasementCeiling",V(68,.5,62),V(-6,-8.5,-91),navy)
 for _,x in {-20,10} do for _,z in {-70,-91,-112} do
  local lamp=p("BasementLight",V(10,.18,1.2),V(x,-8.9,z),Color3.fromRGB(205,232,255),Enum.Material.Neon) lamp.CanCollide=false
  local l=Instance.new("PointLight") l.Color=Color3.fromRGB(205,232,255) l.Range=46 l.Brightness=1.25 l.Parent=lamp
 end end
 for _,i in {4,12,20,28} do
  local pos=V(39.35,-i*rise+2,stairStart-i*treadDepth)
  p("StairLightHousing",V(.18,.4,1.5),pos,labMetal,Enum.Material.Metal).CanCollide=false
  local lamp=p("StairLight",V(.10,.18,1.2),pos-V(.12,0,0),Color3.fromRGB(164,225,248),Enum.Material.Neon)
  lamp.CanCollide=false lamp.CanQuery=false
  local l=Instance.new("PointLight") l.Color=lamp.Color l.Range=15 l.Brightness=.75 l.Parent=lamp
 end
 for _,x in {-39,39} do p("NeonTrim",V(.12,.12,60),V(x,-23.7,-91),cyan,Enum.Material.Neon) end
 for _,z in {-61,-121} do p("NeonTrim",V(78,.12,.12),V(0,-23.7,z),Color3.fromRGB(220,76,248),Enum.Material.Neon) end
 for x=-35,35,7 do p("FloorGrid",V(.04,.04,60),V(x,-24.2,-91),Color3.fromRGB(63,74,110)) end
 for z=-118,-63,7 do p("FloorGrid",V(78,.04,.04),V(0,-24.2,z),Color3.fromRGB(63,74,110)) end
 for _,x in {-30,30} do
  p("ServerRack",V(4,10,3),V(x,-19,-117),Color3.fromRGB(15,21,30))
  for y=-23,-15,.7 do p("ServerLight",V(2.7,.08,.1),V(x,y,-115.4),cyan,Enum.Material.Neon) end
 end
 -- One purchasable hand tool per room (the starting cloth is already equipped).
 local toolPos={V(27,0,23),V(62,0,24),V(-62,0,24),V(-25,0,-85),V(29,-24,-104)}
 for tier=2,#C.Tools do
  local pos=toolPos[tier-1] local stand=Instance.new("Model") stand.Name="ToolStand"..tier stand.Parent=m
  W.Part(stand,"Top",V(6,.3,3),CF(origin+pos+V(0,3,0)),if tier==5 then white else wood,Enum.Material.Wood)
  for _,x in {-2.5,2.5} do W.Part(stand,"Leg",V(.35,3,.35),CF(origin+pos+V(x,1.5,0)),navy) end
  Tools.Build(tier,C.Tools[tier].Color,stand,CF(origin+pos+V(0,4.2,0)))
  local anchor=W.Part(stand,"Interaction",V(6,5,3),CF(origin+pos+V(0,2.5,0)),white) anchor.Transparency=1 anchor.CanCollide=false anchor:SetAttribute("Title",C.Tools[tier].Name) W.Prompt(anchor,"tool",tier,"Comprar / melhorar")
 end
 local positions={
  {V(-15,0,1),0},{V(15,0,1),0},{V(0,0,-12),0},{V(22,0,-10),-25},{V(-22,0,12),25},{V(27,0,33.4),180},
  {V(52,0,-22),20},{V(73,0,-21),-25},{V(52,0,-3),30},{V(74,0,-2),-30},{V(74,0,16),-35},{V(62,0,-33.2),0},
  {V(-74,0,-20),-25},{V(-54,0,-20),20},{V(-73,0,0),-35},{V(-82.5,0,14),90},{V(-41.5,0,14),-90},{V(-61,0,26),180},
  {V(-28,0,-52),20},{V(16,0,-52),-25},{V(-26,0,-70),25},{V(-38.4,0,-68),90},{V(17,0,-70),-25},{V(-5,0,-68),0},{V(16,0,-84),-25},
  {V(-25,-24,-73),20},{V(-4,-24,-73),0},{V(18,-24,-73),-20},{V(-28,-24,-95),20},{V(-7,-24,-95),0},{V(16,-24,-96),-20},{V(0,-24,-113),0},
 }
 for i,item in C.Machines do
  local entry=positions[i] local pos=if entry then entry[1] else V((i%4-1.5)*16,-24,-105) local yaw=if entry then math.rad(entry[2]) else 0
  Machines.Build(m,i,item,CF(origin+pos)*A(0,yaw,0),W.Label,W.Prompt)
  if i%6==0 then task.wait() end
 end
 local function cable(a,b)
  local d=b-a local c=p("FloorCable",V(.28,.08,d.Magnitude),a:Lerp(b,.5)+V(0,.05,0),Color3.fromRGB(24,28,34))
  c.CFrame=CFrame.lookAt(origin+a:Lerp(b,.5)+V(0,.05,0),origin+b+V(0,.05,0)) c.CanCollide=false c.CanQuery=false
 end
 for _,target in {V(-15,0,1),V(15,0,1),V(0,0,-12),V(22,0,-10),V(-22,0,12),V(16,0,-29)} do cable(V(0,0,-4),target) end
 -- Cozy room details visible around the workbench.
 p("SofaSeat",V(12,2,5),V(-29,2,-17),Color3.fromRGB(218,143,48),Enum.Material.Fabric)
 p("SofaBack",V(12,5,1.3),V(-29,4,-19),Color3.fromRGB(218,143,48),Enum.Material.Fabric)
 for _,x in {-35,-23} do p("SofaArm",V(1.3,3,5),V(x,3,-17),Color3.fromRGB(218,143,48),Enum.Material.Fabric) end
 p("Rug",V(17,.08,10),V(-29,.1,-14),Color3.fromRGB(221,199,137),Enum.Material.Fabric)
 for y=2,14,3 do p("BookShelf",V(10,.3,2),V(30,y,17),wood,Enum.Material.Wood) for j=1,8 do p("Book",V(.8,2,1.5),V(25+j*1.1,y+1.2,17),Color3.fromHSV(j/9,.6,.8)) end end
 for _,x in {-12,12} do
  p("PlantPot",V(2,2,2),V(x,1,32),white)
  for y=2.7,5,1.2 do p("Topiary",V(2.4,2,2.4),V(x,y,32),Color3.fromRGB(72,143,67),Enum.Material.Grass,nil,Enum.PartType.Ball) end
 end
 local flyer=p("MuseumPoster",V(4,3,.1),V(-9,7,34.4),gold) W.Label(flyer,"🏛️ MUSEU\nPROCURAMOS UM DIAMANTE!\n💎 💵 💵")
 p("FrontGarden",V(420,1,260),V(0,-.8,160),Color3.fromRGB(84,145,76),Enum.Material.Grass)
 p("FrontPath",V(13,.08,25),V(0,-.23,47),Color3.fromRGB(184,183,165),Enum.Material.Cobblestone)
 local treeRng=Random.new(190+index)
 for j=1,28 do
  local x=(if j%2==0 then -1 else 1)*treeRng:NextNumber(92,105) local z=treeRng:NextNumber(-120,85)
  p("ForestGround",V(25,1,15),V(x,-.8,z),Color3.fromRGB(84,145,76),Enum.Material.Grass)
  p("Trunk",V(1.6,10,1.6),V(x,4,z),wood,Enum.Material.Wood)
  p("Canopy",V(11,11,10),V(x,13,z),Color3.fromRGB(65,141,70),Enum.Material.Grass,A(.2,j,.1),Enum.PartType.Ball)
 end
 -- Delivery truck used by the closing camera sequence.
 local truck=Instance.new("Model") truck.Name="MuseumTruck" truck.Parent=m
 local function truckPart(name,size,pos,color,material,shape)
  return W.Part(truck,name,size,CF(origin+V(-21,0,52)+pos),color,material,shape)
 end
 local red=Color3.fromRGB(152,39,49)
 truckPart("Chassis",V(8,1,14),V(0,2,0),navy,Enum.Material.Metal)
 truckPart("Cab",V(8,5.6,5),V(0,4.8,-4.9),red,Enum.Material.Metal)
 truckPart("Windscreen",V(6.6,1.9,.16),V(0,6.1,-7.46),Color3.fromRGB(105,166,188),Enum.Material.Glass)
 truckPart("Grille",V(4.5,1.15,.12),V(0,3.68,-7.46),navy,Enum.Material.Metal)
 for i=1,4 do truckPart("GrilleSlat",V(4.25,.06,.09),V(0,3.24+i*.17,-7.55),stairColor,Enum.Material.Metal) end
 for _,x in {-3,3} do
  truckPart("Headlight",V(.95,.66,.15),V(x,3.85,-7.48),Color3.fromRGB(255,237,176),Enum.Material.Neon)
  truckPart("TailLight",V(.7,.42,.14),V(x,2.9,6.52),red,Enum.Material.Neon)
 end
 truckPart("Bumper",V(8.25,.45,.55),V(0,2.8,-7.55),labMetal,Enum.Material.Metal)
 local cargo=truckPart("Cargo",V(8,7.2,9),V(0,6.1,2),white,Enum.Material.Metal)
 local tl=W.Label(cargo,"🏛️ MUSEU\n💎 TRANSPORTE DE JOIAS",Enum.NormalId.Right) tl.Parent.PixelsPerStud=26 tl.UIStroke.Thickness=1.2
 for _,dx in {-1,1} do
  truckPart("CabWindow",V(.16,1.7,2.65),V(dx*4.04,6,-4.9),Color3.fromRGB(105,166,188),Enum.Material.Glass)
  truckPart("DoorHandle",V(.13,.16,.65),V(dx*4.10,4.55,-4.1),navy,Enum.Material.Metal)
  truckPart("CargoStripe",V(.05,.66,8.8),V(dx*4.035,3.43,2),red,Enum.Material.Metal)
  for _,z in {-5,4.4} do
   truckPart("Wheel",V(.9,3,3),V(dx*4,1.35,z),Color3.fromRGB(30,32,37),Enum.Material.Rubber,Enum.PartType.Cylinder)
   truckPart("Hubcap",V(.12,1.5,1.5),V(dx*4.49,1.35,z),Color3.fromRGB(153,167,171),Enum.Material.Metal,Enum.PartType.Cylinder)
  end
 end
 Art.Plot(m,origin)
 for _,child in m:GetChildren() do
  if child:IsA("Model") and child:GetAttribute("HomeCFrame") then Converter.SetOwned(child,false,true) end
 end
 for tier=2,#C.Tools do Converter.SetOwned(m["ToolStand"..tier]["ToolModel"..tier],false,true) end
 for i=2,#C.Areas do
  local gate=m["Gate"..i]
  gate.Color=Color3.fromRGB(82,174,247) gate.Transparency=.43
 end
 m.Parent=workspace.DiamondWorld.Plots return m
end
return W


]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.LobbyFactory","ModuleScript")
s.Source=[====[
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

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.MuseumFactory","ModuleScript")
s.Source=[====[
local M={}
local W=require(script.Parent.WorldFactory) local V=Vector3.new local CF=CFrame.new
local Art=require(script.Parent.ArtLibrary)
local gold=Color3.fromRGB(207,168,71) local white=Color3.fromRGB(235,230,215) local dark=Color3.fromRGB(34,33,39)
function M.Build(world)
 local m=Instance.new("Model") m.Name="Museum" m.Parent=world
 local function p(n,s,pos,c,mat,rot,shape) return W.Part(m,n,s,CF(V(-220,0,210)+pos)*(rot or CFrame.identity),c,mat,shape) end
 p("Floor",V(100,1,60),V(0,-.5,0),white,Enum.Material.Marble)
 for x=-47.5,47.5,5 do for z=-27.5,27.5,5 do p("CheckerTile",V(5,.05,5),V(x,.03,z),if (math.floor((x+47.5)/5)+math.floor((z+27.5)/5))%2==0 then white else dark,Enum.Material.Marble) end end
 p("BackWall",V(101,24,1),V(0,12,30),Color3.fromRGB(115,33,49))
 for _,x in {-50,50} do p("SideWall",V(1,24,60),V(x,12,0),Color3.fromRGB(115,33,49)) end
 p("Ceiling",V(101,.5,60),V(0,24,0),white)
 local title=p("MuseumTitle",V(70,5,.2),V(0,19,29.3),gold) W.Label(title,"🏛️ MUSEU DOS DIAMANTES 💎")
 for _,x in {-45,-15,15,45} do for _,z in {-24,25} do
  p("Column",V(2,20,2),V(x,10,z),white,Enum.Material.Marble)
  for _,y in {1,19.5} do p("ColumnCap",V(3.2,.8,3.2),V(x,y,z),gold,Enum.Material.Metal) end
 end end
 for i=1,4 do local x=-37+(i-1)*25
  p("Pedestal"..i,V(8,3,8),V(x,1.5,5),dark,Enum.Material.Marble)
  p("GoldEdge",V(8.4,.18,8.4),V(x,3.1,5),gold,Enum.Material.Metal)
  for _,dx in {-4,4} do
   local glass=p("GlassSide",V(.1,6.4,8),V(x+dx,6.4,5),Color3.fromRGB(166,223,238),Enum.Material.Glass)
   glass.Transparency=.84 glass.CastShadow=false
  end
  local glassBack=p("GlassBack",V(8,6.4,.1),V(x,6.4,9),Color3.fromRGB(166,223,238),Enum.Material.Glass)
  glassBack.Transparency=.86 glassBack.CastShadow=false
  for _,dx in {-4,4} do for _,dz in {-4,4} do
   p("CaseTrim",V(.13,6.4,.13),V(x+dx,6.4,5+dz),gold,Enum.Material.Metal)
  end end
  local plaque=p("Plaque"..i,V(10,2,.2),V(x,2,.8),dark)
  local plaqueText=W.Label(plaque,"💎 AGUARDANDO DIAMANTE")
  plaqueText.TextColor3=Color3.fromRGB(255,227,150) plaqueText.Parent.LightInfluence=.15
  for _,dx in {-6,6} do for _,z in {-1,12} do
   p("RopePost",V(.25,3,.25),V(x+dx,1.5,z),gold,Enum.Material.Metal)
   p("RopeBall",V(.6,.6,.6),V(x+dx,3,z),gold,nil,nil,Enum.PartType.Ball)
  end end
  for _,dx in {-6,6} do
   p("VelvetRope",V(.25,.25,13),V(x+dx,2.3,5.5),Color3.fromRGB(162,32,51),Enum.Material.Fabric)
  end
  local lamp=p("Spotlight",V(3,.3,3),V(x,23,5),white,Enum.Material.Neon)
  local l=Instance.new("PointLight") l.Brightness=1.1 l.Range=28 l.Color=Color3.fromRGB(255,241,205) l.Parent=lamp
 end
 local exit=p("Exit",V(8,12,.5),V(0,6,-29),Color3.fromRGB(52,79,112)) W.Label(exit,"🏠 VOLTAR AO LOBBY",Enum.NormalId.Back) W.Prompt(exit,"museumexit",0,"Voltar")
 Art.Museum(m)
 return m
end
return M

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.Atrium","ModuleScript")
s.Source=[====[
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

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.Economy","ModuleScript")
s.Source=[====[
local E={}
local C=require(script.Parent.Config)
function E.Catalog(run) return if run and run.Chapter==2 and C.Chapter2 then C.Chapter2 else C end
function E.Modifiers(d,run,now)
 local cat=E.Catalog(run) local out={Manual=1+.075*d.Upgrades[1],Auto=1+.075*d.Upgrades[3],Cash=1+.05*d.Upgrades[4],Gems=1+.025*d.Upgrades[8],Walk=1+.02*d.Upgrades[7],Discount=1,Range=24,Crit=.02*d.Upgrades[2]}
 local all,manual,auto=1,1,1
 for k,owned in (run and run.Machines or {}) do
  local item=cat.Machines[tonumber(k)] if owned and item then all+=item.AllBoost or 0 manual+=item.ManualBoost or 0 auto+=item.AutoBoost or 0 end
 end
 out.Manual*=all*manual out.Auto*=all*auto
 local seen={} for _,id in d.EquippedSlots do
  if id>0 and not seen[id] then
   seen[id]=true local cl=C.Classes[id]
   out.Manual*=cl.Manual or 1 out.Auto*=cl.Auto or 1 out.Gems*=cl.Gems or 1 out.Walk*=cl.Walk or 1 out.Discount*=cl.Discount or 1 out.Range=math.max(out.Range,cl.Range or 24)
  end
 end
 out.Classes=seen
 if (d.Boosts.Manual or 0)>(now or 0) then out.Manual*=2 end
 if (d.Boosts.Cash or 0)>(now or 0) then out.Cash*=2 end
 if (d.Boosts.Walk or 0)>(now or 0) then out.Walk*=2 end
 return out
end
function E.ToolPower(d,run)
 local item=E.Catalog(run).Tools[d.Tool] or C.Tools[1] local level=d.ToolLevels[tostring(d.Tool)] or 1
 return if item.LevelPowers then item.LevelPowers[level] else item.Power*(1+.35*(level-1))
end
function E.Quote(d,run)
 local rate=1+math.clamp(run.Rate or 0,0,4)
 local duration=math.max(1,(5-math.clamp(run.Speed or 0,0,4))/(1+.04*d.Upgrades[5]))
 local amount=math.floor(d.Shine/10)*10
 return {Shine=amount,Cash=math.floor(amount/10*rate*E.Modifiers(d,run,os.time()).Cash),Duration=duration,Rate=rate}
end
function E.ToolCost(d,run,id)
 local item=E.Catalog(run).Tools[id] if not item then return nil end
 if not d.OwnedTools[tostring(id)] then return math.floor(item.Cost*E.Modifiers(d,run,os.time()).Discount) end
 local level=d.ToolLevels[tostring(id)] or 1 if level>=5 or id==1 then return nil end
 return math.floor((if item.LevelCosts then item.LevelCosts[level] else item.Cost*({.6,1.2,2.4,4.8})[level])*E.Modifiers(d,run,os.time()).Discount)
end
function E.RollClass(pity,lucky,rng)
 local weights={} local total=0
 for i,c in C.Classes do
  local w=c.Odds if pity>=14 and i<9 then w=0 elseif lucky and i<6 then w=0 end
  weights[i]=w total+=w
 end
 local value=rng:NextNumber(0,total) local acc=0
 for i,w in weights do acc+=w if value<acc then return i end end return 12
end
return E

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.UI","ModuleScript")
s.Source=[====[
local U={}
U.Colors={Panel=Color3.fromRGB(66,68,73),Card=Color3.fromRGB(88,91,97),Dark=Color3.fromRGB(30,31,36),White=Color3.fromRGB(250,248,239),Muted=Color3.fromRGB(212,214,218),Green=Color3.fromRGB(81,183,86),Red=Color3.fromRGB(208,66,77),Blue=Color3.fromRGB(76,151,230),Gold=Color3.fromRGB(244,196,65),Purple=Color3.fromRGB(167,87,225)}
function U.Corner(o,r) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,r or 9) c.Parent=o end
function U.Stroke(o,w,color) local s=Instance.new("UIStroke") s.Thickness=w or 2 s.Color=color or U.Colors.Dark s.Parent=o return s end
function U.Frame(parent,name,x,y,w,h,color)
 local f=Instance.new("Frame") f.Name=name f.Position=UDim2.fromOffset(x,y) f.Size=UDim2.fromOffset(w,h) f.BackgroundColor3=color or U.Colors.Panel f.BorderSizePixel=0 f.Parent=parent U.Corner(f) return f
end
function U.Text(parent,name,value,x,y,w,h,size,color)
 local t=Instance.new("TextLabel") t.Name=name t.Text=value t.Position=UDim2.fromOffset(x,y) t.Size=UDim2.fromOffset(w,h) t.BackgroundTransparency=1 t.TextColor3=color or U.Colors.White t.Font=Enum.Font.FredokaOne t.TextSize=size or 20 t.TextWrapped=true t.Parent=parent U.Stroke(t,1.5) return t
end
function U.Button(parent,name,value,x,y,w,h,color,callback)
 local b=Instance.new("TextButton") b.Name=name b.Text=value b.Position=UDim2.fromOffset(x,y) b.Size=UDim2.fromOffset(w,h) b.BackgroundColor3=color or U.Colors.Green b.BorderSizePixel=0 b.Font=Enum.Font.FredokaOne b.TextSize=19 b.TextColor3=U.Colors.White b.AutoButtonColor=true b.Selectable=true b.Parent=parent U.Corner(b,7) U.Stroke(b,2).ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 local ts=Instance.new("UIStroke") ts.ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual ts.Thickness=1.3 ts.Color=U.Colors.Dark ts.Parent=b
 if callback then b.Activated:Connect(callback) end return b
end
function U.Gradient(o,top,bottom)
 local g=Instance.new("UIGradient") g.Rotation=90 g.Color=ColorSequence.new(top,bottom) g.Parent=o return g
end
function U.Scroll(parent,name,x,y,w,h,canvasHeight)
 local f=Instance.new("ScrollingFrame") f.Name=name f.Position=UDim2.fromOffset(x,y) f.Size=UDim2.fromOffset(w,h) f.BackgroundTransparency=1 f.BorderSizePixel=0 f.ScrollBarThickness=6 f.ScrollBarImageColor3=U.Colors.White f.CanvasSize=UDim2.fromOffset(0,canvasHeight or h) f.Parent=parent return f
end
function U.ToolPreview(parent,name,tier,color,x,y,w,h)
 local v=Instance.new("ViewportFrame") v.Name=name v.Position=UDim2.fromOffset(x,y) v.Size=UDim2.fromOffset(w,h) v.BackgroundTransparency=1 v.Ambient=Color3.fromRGB(190,195,210) v.LightColor=Color3.new(1,1,1) v.LightDirection=Vector3.new(-1,-1,-2) v.Parent=parent
 local world=Instance.new("WorldModel") world.Parent=v
 local m=require(script.Parent.ToolModels).Build(tier,color,world)
 m:PivotTo(CFrame.Angles(0,-.35,if tier<=2 then -.2 else -.15))
 local cam=Instance.new("Camera") cam.CFrame=CFrame.lookAt(Vector3.new(3,2.4,5),Vector3.new(0,if tier==5 then .3 else 0,0)) cam.FieldOfView=38 cam.Parent=v v.CurrentCamera=cam
 return v,m
end
return U

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.DiamondLore","ModuleScript")
s.Source=[====[
local Lore = {}

local ink = Color3.fromRGB(19, 41, 58)
local steel = Color3.fromRGB(70, 100, 111)
local sandstone = Color3.fromRGB(107, 118, 118)
local brass = Color3.fromRGB(225, 179, 91)
local cream = Color3.fromRGB(249, 230, 191)
local aqua = Color3.fromRGB(126, 228, 231)
local asphalt = Color3.fromRGB(31, 46, 53)
local function part(parent, basis, name, size, offset, color, material, shape)
 local piece = Instance.new("Part")
 piece.Name = name
 piece.Anchored = true
 piece.CanCollide = false
 piece.CanTouch = false
 piece.CanQuery = false
 piece.Size = size
 piece.CFrame = basis * offset
 piece.Color = color
 piece.Material = material or Enum.Material.SmoothPlastic
 if shape then piece.Shape = shape end
 piece.Parent = parent
 return piece
end

local function textSign(piece, face, wording, color)
 local faceGui = Instance.new("SurfaceGui")
 faceGui.Face = face
 faceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
 faceGui.PixelsPerStud = 48
 faceGui.LightInfluence = .18
 faceGui.Parent = piece
 local text = Instance.new("TextLabel")
 text.BackgroundTransparency = 1
 text.Size = UDim2.fromScale(.93, .90)
 text.AnchorPoint = Vector2.new(.5, .5)
 text.Position = UDim2.fromScale(.5, .5)
 text.Text = wording
 text.TextColor3 = color
 text.Font = Enum.Font.GothamBold
 text.TextWrapped = true
 text.TextScaled = true
 text.Parent = faceGui
end

local function model(parent, name, basis)
 local rig = Instance.new("Model")
 rig.Name = name
 rig.PrimaryPart = part(rig, basis, "Pivot", Vector3.one, CFrame.identity, ink)
 rig.PrimaryPart.Transparency = 1
 rig.Parent = parent
 return rig
end

function Lore.Courtyard(parent, effects)
 local base = CFrame.new(24, 238, 12)
 local set = model(parent, "PatioValenca", base)
 local function p(n,x,y,z,sx,sy,sz,col,mat,shape,rot)
  return part(set,base,n,Vector3.new(sx,sy,sz),CFrame.new(x,y,z)*(rot or CFrame.identity),col,mat,shape)
 end
 p("Pátio",0,-.27,0,118,.53,83,asphalt,Enum.Material.Slate)
 p("Horizonte",0,23,28,164,48,1.5,Color3.fromRGB(33,54,73),Enum.Material.Slate)
 for _,side in {-1,1} do
  p("Muro do pátio",side*25,3.25,3,1.4,6.5,26,steel,Enum.Material.Limestone)
  p("Floreira",side*12.7,.58,5.4,2.7,1.17,2.6,ink,Enum.Material.Slate)
  p("Folhagem",side*12.7,1.72,5.4,2.9,2.35,2.68,Color3.fromRGB(48,87,78),Enum.Material.Grass,Enum.PartType.Ball)
 end
 p("Fachada",0,8.0,10.5,53,16,1.5,sandstone,Enum.Material.Limestone)
 p("Degrau",0,.24,7.4,22,.50,6,steel,Enum.Material.Slate)
 p("Entrada",0,5.5,9.6,11,11,.42,ink)
 p("Porta",0,5.2,9.28,7.4,10,.2,Color3.fromRGB(56,65,64),Enum.Material.Metal)
 p("Luz da entrada",0,10.4,9.0,6,.13,.45,cream,Enum.Material.Neon)
 p("Friso",0,12.9,9.55,52,.27,.48,brass,Enum.Material.Metal)
 local sign=p("Placa",0,11.6,9.5,17,1.63,.36,ink)
 textSign(sign,Enum.NormalId.Front,"MUSEU DAS FACETAS",cream)
 for _,x in {-12,-6,6,12} do
  p("Coluna",x,5.5,8.65,1.12,11,1.1,steel,Enum.Material.Limestone)
  p("Capitel",x,10.92,8.65,1.55,.48,1.5,sandstone,Enum.Material.Limestone)
 end
 for _,x in {-19,19} do
  p("Janela",x,6,9.55,6.7,8.2,.26,ink)
  p("Vidro embaçado",x,6,9.36,5.8,7.45,.22,steel,Enum.Material.Glass).Transparency=.23
  local fixture=p("Arandela",x*.87,4.8,8.8,.41,1.35,.8,cream,Enum.Material.Neon)
  local lamp=Instance.new("PointLight")
  lamp.Color=cream
  lamp.Brightness=1.85
  lamp.Range=25
  lamp.Parent=fixture
 end
 p("Terra revirada",2,.02,.3,.12,5.25,6.7,Color3.fromRGB(77,58,50),Enum.Material.Ground,Enum.PartType.Cylinder,CFrame.Angles(0,.21,math.pi/2))
 p("Lama espalhada",.37,.017,-.63,.10,2.31,3.6,Color3.fromRGB(76,55,48),Enum.Material.Ground,Enum.PartType.Cylinder,CFrame.Angles(0,-.26,math.pi/2))
 local mud=p("Poça de lama",2,.13,.3,.15,4.5,5.6,Color3.fromRGB(83,61,50),Enum.Material.Mud,Enum.PartType.Cylinder,CFrame.Angles(0,.2,math.pi/2))
 mud.Reflectance=.13
 for x=-20,20,4 do
  p("Junta do calçamento",x,.007,-2,.036,.022,14,steel,Enum.Material.Slate)
 end
 for _,z in {-5,-1,3,7} do
  p("Junta do calçamento",0,.007,z,39,.022,.034,steel,Enum.Material.Slate)
 end
 p("Borda solta",-2.55,.095,.91,.64,.20,1.04,steel,Enum.Material.Limestone,nil,CFrame.Angles(0,-.15,.13))
 p("Água acumulada",-5,.018,-2,.020,1.72,4.65,steel,Enum.Material.Glass,Enum.PartType.Cylinder,CFrame.Angles(0,.12,math.pi/2)).Transparency=.51

 local splash = Instance.new("ParticleEmitter")
 splash.Name = "Barro"
 splash.Texture = "rbxasset://textures/particles/smoke_main.dds"
 splash.Rate = 0
 splash.EmissionDirection = Enum.NormalId.Top
 splash.Lifetime = NumberRange.new(.28,.7)
 splash.Speed = NumberRange.new(11,19)
 splash.SpreadAngle = Vector2.new(60,60)
 splash.Acceleration = Vector3.new(0,-22,0)
 splash.Color = ColorSequence.new(Color3.fromRGB(96,66,50))
 splash.Size = NumberSequence.new(.61,.10)
 splash.Parent = mud
 if effects then
  local rainAnchor = p("Chuva",0,11,0,30,.15,20,steel)
  rainAnchor.Transparency=1
  local rain=Instance.new("ParticleEmitter")
  rain.Texture="rbxasset://textures/particles/sparkles_main.dds"
  rain.Rate=28
  rain.EmissionDirection=Enum.NormalId.Bottom
  rain.Speed=NumberRange.new(27,36)
  rain.Lifetime=NumberRange.new(.22,.4)
  rain.Squash=NumberSequence.new(-.83)
  rain.Size=NumberSequence.new(.28)
  rain.Transparency=NumberSequence.new(.50,1)
  rain.Color=ColorSequence.new(Color3.fromRGB(172,210,233))
  rain.Shape = Enum.ParticleEmitterShape.Box
  rain.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
  rain.Parent=rainAnchor
 end
 return {Root=set, Base=base, Mud=mud, Splash=splash}
end

function Lore.Van(parent, basis)
 local van=model(parent,"Furgão do Museu",basis)
 local function p(n,x,y,z,sx,sy,sz,col,mat,shape,rot)
  return part(van,basis,n,Vector3.new(sx,sy,sz),CFrame.new(x,y,z)*(rot or CFrame.identity),col,mat,shape)
 end
 p("Chassi",0,.88,0,5.7,1.1,11.3,ink,Enum.Material.Metal)
 p("Cabine",0,2.58,-3.55,5.5,3.53,4.7,steel,Enum.Material.Metal)
 p("Para-brisa",0,3.25,-5.92,4.59,1.38,.13,Color3.fromRGB(40,77,87),Enum.Material.Glass)
 p("Caixa do acervo",0,3.27,2.36,5.65,4.67,6.7,ink,Enum.Material.Metal)
 for _,s in {-1,1} do
  p("Friso",s*2.87,2.11,2.36,.07,.18,6.5,brass,Enum.Material.Metal)
  local seal=p("Selo",s*2.86,3.76,2.36,.11,2,5.89,ink)
  textSign(seal,if s<0 then Enum.NormalId.Left else Enum.NormalId.Right,[[MUSEU DAS FACETAS
TRANSPORTE DE ACERVO]],cream)
  p("Janela",s*2.76,3.28,-3.8,.1,1.34,2.1,asphalt,Enum.Material.Glass)
  p("Farol",s*1.93,1.9,-5.96,1,.39,.18,cream,Enum.Material.Neon)
  for _,z in {-3.61,3.41} do
   p("Pneu",s*2.63,1.06,z,1.01,2.12,2.12,asphalt,Enum.Material.Rubber,Enum.PartType.Cylinder)
   p("Roda",s*3.15,1.06,z,.11,1.16,1.16,brass,Enum.Material.Metal,Enum.PartType.Cylinder)
  end
 end
 return van
end

return Lore

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.StoryAvatar","ModuleScript")
s.Source=[====[
local StoryAvatar = {}

local function cloneCharacter(character)
 local archivable = character.Archivable
 character.Archivable = true
 local ok, clone = pcall(function()
  return character:Clone()
 end)
 character.Archivable = archivable
 return if ok then clone else nil
end

function StoryAvatar.Create(player, parent)
 local actor = StoryAvatar.FromModel(player.Character, parent, "AvatarDoJogador")
 if actor then actor.Model:SetAttribute("StoryPlayerUserId", player.UserId) end
 return actor
end

function StoryAvatar.FromModel(character, parent, name)
 local avatar = character and cloneCharacter(character)
 local humanoid = avatar and avatar:FindFirstChildOfClass("Humanoid")
 local root = avatar and avatar:FindFirstChild("HumanoidRootPart")
 if not avatar or not humanoid or not root then
  if avatar then avatar:Destroy() end
  return nil
 end

 local joints = {}
 for _, instance in avatar:GetDescendants() do
  if instance:IsA("BaseScript") or instance:IsA("Animator") or instance:IsA("Tool") or instance:IsA("ForceField") then
   instance:Destroy()
  elseif instance:IsA("BasePart") then
   instance.Anchored = instance == root
   instance.CanCollide = false
   instance.CanTouch = false
   instance.CanQuery = false
   instance.LocalTransparencyModifier = 0
  elseif instance:IsA("AnimationConstraint") or instance:IsA("Motor6D") then
   if instance:IsA("AnimationConstraint") then instance.IsKinematic = true end
   instance.Transform = CFrame.identity
   joints[instance.Name] = instance
  end
 end

 humanoid.EvaluateStateMachine = false
 humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
 avatar.Name = name
 avatar.PrimaryPart = root
 root.PivotOffset = CFrame.identity
 avatar:SetAttribute("StoryRig", humanoid.RigType.Name)

 local isR6 = humanoid.RigType == Enum.HumanoidRigType.R6
 local standingHeight = root.Size.Y / 2 + humanoid.HipHeight
 if isR6 then
  local leg = avatar:FindFirstChild("Left Leg")
  standingHeight += if leg and leg:IsA("BasePart") then leg.Size.Y else 2
 end
 standingHeight = math.max(standingHeight, 1)

 local function apply(r15Name, r6Name, x, y, z)
  local joint = joints[r15Name] or joints[r6Name]
  if joint then
   local rotation = CFrame.Angles(x, y or 0, z or 0)
   if isR6 then
    local basis = joint.C0.Rotation
    rotation = basis:Inverse() * rotation * basis
   end
   joint.Transform = rotation
  end
 end

 local actor = {Model = avatar, Root = root, StandingHeight = standingHeight}
 function actor:Pose(groundFrame, stance)
  avatar:PivotTo(groundFrame * CFrame.new(0, standingHeight + (stance.height or 0), 0)
   * CFrame.Angles(stance.pitch or 0, 0, stance.roll or 0))
  apply("Waist", "RootJoint", stance.waist or 0, stance.twist or 0, 0)
  apply("Neck", "Neck", stance.head or 0, stance.look or 0, 0)
  apply("LeftShoulder", "Left Shoulder", stance.leftArm or 0, 0, stance.leftSpread or -.08)
  apply("RightShoulder", "Right Shoulder", stance.rightArm or 0, 0, stance.rightSpread or .08)
  apply("LeftElbow", "LeftElbow", stance.elbows or 0)
  apply("RightElbow", "RightElbow", stance.elbows or 0)
  apply("LeftHip", "Left Hip", stance.leftLeg or 0)
  apply("RightHip", "Right Hip", stance.rightLeg or 0)
  apply("LeftKnee", "LeftKnee", stance.leftKnee or 0)
  apply("RightKnee", "RightKnee", stance.rightKnee or 0)
  avatar.Parent = parent
 end

 function actor:Chest()
  return avatar:FindFirstChild("UpperTorso") or avatar:FindFirstChild("Torso") or root
 end

 return actor
end

function StoryAvatar.Fallback(parent, name, jacket)
 local rig=Instance.new("Model")
 local skin=Color3.fromRGB(213,159,114)
 local trousers=Color3.fromRGB(33,45,57)
 local function body(label,size,position,color)
  local piece=Instance.new("Part")
  piece.Name=label piece.Size=Vector3.new(table.unpack(size)) piece.Position=Vector3.new(table.unpack(position))
  piece.Color=color piece.TopSurface=Enum.SurfaceType.Smooth piece.BottomSurface=Enum.SurfaceType.Smooth
  piece.Parent=rig
  return piece
 end
 local root=body("HumanoidRootPart",{2,2,1},{0,3,0},jacket) root.Transparency=1
 local chest=body("Torso",{2,2,1},{0,3,0},jacket)
 local head=body("Head",{1.48,1.22,1.15},{0,4.61,0},skin)
 local face=Instance.new("Decal") face.Texture="rbxasset://textures/face.png" face.Parent=head
 local function joint(label,base,limb,offset)
  local motor=Instance.new("Motor6D") motor.Name=label motor.Part0=base motor.Part1=limb
  motor.C0=offset motor.C1=limb.CFrame:ToObjectSpace(base.CFrame*offset) motor.Parent=base
 end
 joint("RootJoint",root,chest,CFrame.identity)
 joint("Neck",chest,head,CFrame.new(0,1,0))
 for _,side in {-1,1} do
  local namePrefix=if side<0 then "Left" else "Right"
  local arm=body(namePrefix.." Arm",{.82,2,.84},{side*1.42,3,0},jacket)
  local hand=body("Mão",{.71,.43,.74},{side*1.42,2.14,0},skin)
  joint(namePrefix.." Shoulder",chest,arm,CFrame.new(side*1.04,.76,0))
  local weld=Instance.new("WeldConstraint") weld.Part0=arm weld.Part1=hand weld.Parent=arm
  local leg=body(namePrefix.." Leg",{.88,2,.88},{side*.49,1,0},trousers)
  joint(namePrefix.." Hip",chest,leg,CFrame.new(side*.49,-1,0))
 end
 local humanoid=Instance.new("Humanoid") humanoid.RigType=Enum.HumanoidRigType.R6 humanoid.Parent=rig
 local actor=StoryAvatar.FromModel(rig,parent,name)
 rig:Destroy()
 return actor
end

return StoryAvatar

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.DiamondOpening","ModuleScript")
s.Source=[====[
local RunService=game:GetService("RunService")
local Lore=require(script.Parent.DiamondLore)
local StoryAvatar=require(script.Parent.StoryAvatar)
local Art=require(script.Parent.ArtLibrary)

local Opening={}
local V,CF,A=Vector3.new,CFrame.new,CFrame.Angles
local DURATION=15.7
local RELEASE=3.55
local IMPACT=4.38
local GRAB=10.32
local RUN=11.0
local CARRY={pitch=.12,waist=.10,leftArm=1.19,rightArm=1.19,elbows=.72,leftSpread=.42,rightSpread=-.42}
local STUMBLE={height=-.17,pitch=.41,roll=-.19,head=-.20,leftArm=1.52,rightArm=1.27,leftSpread=.61,rightSpread=-.58,leftLeg=.79,rightLeg=-.52,rightKnee=.53}
local CATCH={height=-.73,pitch=.69,roll=.15,head=-.37,leftArm=1.56,rightArm=1.17,leftSpread=.55,rightSpread=-.40,leftLeg=.75,rightLeg=-.23,leftKnee=-.87,rightKnee=-.33}
local LOOK={height=-.13,pitch=.19,head=.34,look=-.42,leftArm=.28,rightArm=.53,leftSpread=.30,rightSpread=-.31,leftLeg=.15,rightLeg=-.09}
local INTRO={waist=-.07,head=-.18,twist=-.18,rightArm=.94,rightSpread=-.18,elbows=.59}
local REACH={height=-.74,pitch=.36,waist=.15,head=.26,leftArm=1.12,rightArm=1.16,elbows=.39,leftSpread=.62,rightSpread=-.62,leftLeg=.66,rightLeg=-.21,leftKnee=-.88,rightKnee=-.53}
local REACT={pitch=-.17,head=-.25,look=-.35,leftArm=1.37,rightArm=.95,elbows=.73,leftSpread=.87,rightSpread=-.79}
local CAPTIONS={
 {0,"O Diamante na Lama","Carregador: Devagar… Essa joia vale mais que o museu inteiro."},
 {3.3,"O escorregão","Carregador: Opa… OPA!"},
 {4.8,"A poça","Carregador: Ah, não. Minha sorte também caiu na lama."},
 {7.1,"O especialista","Você: Limpeza de diamantes. Atendimento no local, com retirada expressa."},
 {9.1,"Uma oportunidade","Carregador: Retirada? Como assim, reti—"},
 {11.0,"Retirada expressa","Você: Pode deixar comigo!"},
 {13.4,"A ficha caiu","Carregador: Ei! Pelo menos deixa o recibo!"},
}
local sequence=0

local function unit(time,start,finish)
 return math.clamp((time-start)/(finish-start),0,1)
end

local function smooth(t)
 return t*t*(3-2*t)
end

local function poseBlend(from,to,t)
 local result={}
 for k,v in from do result[k]=v*(1-t) end
 for k,v in to do result[k]=(result[k] or 0)+v*t end
 return result
end

local function gait(distance,step,weight,carry,running)
 local phase=distance/step*math.pi
 local stride=math.sin(phase)
 local slope=math.cos(phase)
 local speed=if running then .92 else .57
 local arm=if carry then 1.18 else 0
 local armSwing=if carry then .055 else (if running then .67 else .33)
 return {
  height=(.12*slope*slope-.036)*weight,
  pitch=if running then .33 else (if carry then .12 else .04),
  waist=(if running then .10 else .06)*weight,twist=.12*slope*weight,
  head=-.13-.054*math.sin(phase*2)*weight,
  leftArm=arm-stride*armSwing*weight,rightArm=arm+stride*armSwing*weight,
  elbows=if carry then .72 elseif running then .94 else .16,
  leftSpread=if carry then .43 else .08,rightSpread=if carry then -.43 else -.08,
  leftLeg=stride*speed*weight,rightLeg=-stride*speed*weight,
  leftKnee=-math.max(0,slope)*.88*weight,rightKnee=-math.max(0,-slope)*.88*weight,
 }
end

local function onGround(x,z,yaw)
 return CF(x,0,z)*A(0,yaw,0)
end

local function carrierAt(t)
 if t<3.12 then
  local distance=1.53*t
  local pose=gait(distance,1.35,math.min(1,t*4),true,false)
  if t>2.79 then pose=poseBlend(pose,CARRY,smooth(unit(t,2.79,3.12))) end
  return onGround(-7.26+distance,1.02,-math.pi/2),pose
 elseif t<RELEASE then
  local f=smooth(unit(t,3.12,RELEASE))
  return onGround(-2.486+f*.72,1.02-f*.24,-math.pi/2+f*.18),poseBlend(CARRY,STUMBLE,f)
 elseif t<4.64 then
  local f=smooth(unit(t,RELEASE,4.45))
  return onGround(-1.766+f*.64,.78-f*.27,-1.39+f*.33),poseBlend(STUMBLE,CATCH,f)
 elseif t<10.95 then
  local f=smooth(unit(t,4.64,5.65))
  local pose=poseBlend(CATCH,LOOK,f)
  pose.look-=smooth(unit(t,6.1,7.65))*.25
  pose.head+=.051*math.sin(t*4)*f
  return onGround(-1.126,.51,-1.06),pose
 else
  local f=smooth(unit(t,10.95,11.47))
  local pose=poseBlend(LOOK,REACT,f)
  local wave=math.sin((t-11.47)*11)*.21*smooth(unit(t,11.47,11.8))
  pose.leftArm+=wave
  pose.rightSpread-=wave*.49
  pose.head+=.16*math.sin(t*5)*f
  return onGround(-1.126-.35*f,.51+.16*f,-1.06+f*.16),pose
 end
end

local function playerAt(t)
 if t<5.24 then return onGround(15,1.8,1.25),{} end
 if t<7.52 then
  local u=unit(t,5.24,7.52)
  local travel=u*(2-u)*8.17
  local pose=gait(travel,1.41,math.min(1,u*7,(1-u)*6),false,false)
  return onGround(15-travel,1.8-u*1.22,1.33),pose
 elseif t<9.17 then
  local f=smooth(unit(t,7.52,8.04))*(1-smooth(unit(t,8.76,9.17)))
  local pose=poseBlend({},INTRO,f)
  pose.head+=.12*math.sin(t*6)*f
  return onGround(6.83,.58,1.33-.69*f),pose
 elseif t<GRAB then
  local f=smooth(unit(t,9.17,GRAB))
  local pose=poseBlend({},REACH,f)
  return onGround(6.83-f*1.18,.58-f*.54,1.33+f*.16),pose
 elseif t<RUN then
  local f=smooth(unit(t,GRAB,RUN))
  return onGround(5.65+f*.64,.04-f*.92,1.49-f*3.21),poseBlend(REACH,CARRY,f)
 else
  local u=unit(t,RUN,13.23)
  local distance=13.5*u*u
  return onGround(6.29+distance,-.88-distance*.094,-1.67),gait(distance,1.75,math.min(1,u*7),true,true)
 end
end

local function setActor(actor,base,frame,stance)
 stance.height=(stance.height or 0)*actor.StandingHeight/3
 actor:Pose(base*frame,stance)
end

local function gemSurface(gem,dirty)
 for _,part in gem:GetDescendants() do
  if part:IsA("BasePart") and part.Transparency<1 then
   local factor=dirty*(if part.Name:find("Light",1,true) then .82 else .94)
   part.Color=part.Color:Lerp(Color3.fromRGB(87,60,43),factor)
   if dirty>=1 then part.Reflectance=.015 part.Material=Enum.Material.Slate end
  end
  if part:IsA("PointLight") then part.Brightness*=1-dirty end
 end
end

local function buildGem(parent,base,isActive)
 local gem=Art.Exhibit(parent,"DiamanteDaAbertura",base.Position)
 if gem then
  gem:ScaleTo(1.93)
  return gem
 end
 local rock=Instance.new("ProceduralModel")
 rock.Name="DiamanteDaAbertura" rock.Size=V(9,7,9)
 rock.Generator=script.Parent.DiamondGenerator rock.Parent=parent rock:PivotTo(base)
 local done=false
 task.spawn(function()
  rock:WaitForGenerationAsync()
  done=true
 end)
 local deadline=os.clock()+2.5
 while not done and isActive() and os.clock()<deadline do task.wait(.05) end
 if not done then return end
 for _,part in rock:GetDescendants() do
  if part:GetAttribute("Dirt") then part:Destroy()
  elseif part.Name=="CrystalFacet" then part.Transparency=.08 end
 end
 return rock
end

local function cameraAt(t,impactPosition)
 if t<3.26 then
  return V(-8.6+t*1.50,5.7-t*.12,-20+t*.75),V(-5.1+t*1.56,3.75,1),57
 elseif t<5.49 then
  local j=if t>=IMPACT then math.sin((t-IMPACT)*32)*.27*math.exp(-(t-IMPACT)*9) else 0
  return V(5.8+j,3.65+j*.45,-13.4),impactPosition:Lerp(V(-.5,4,0),.36),56
 elseif t<8.94 then
  local f=smooth(unit(t,5.49,8.94))
  return V(8.9-f*.93,5.7-f*.68,-13.5),V(5.3+f*.22,3.1,.47),56
 elseif t<11.28 then
  local f=smooth(unit(t,8.94,11.28))
  return V(1.4+f*1.56,4.71,-13.25),V(3,3.2+f*.58,.12),54
 elseif t<13.36 then
  local f=unit(t,11.28,13.36)
  local x=7.8+10.4*f*f
  return V(x-4,5.3,-13.4),V(x,4.08,-1.2),60
 else
  local f=smooth(unit(t,13.36,DURATION))
  return V(.6+f*.64,4.6,-8.85+f*.55),V(-1.3,3.45,.56),49
 end
end

function Opening.Run(player,effects,setCaption,isActive,playImpact)
 local scene=Instance.new("Folder")
 scene.Name="DiamondStoryScene"
 scene.Parent=workspace
 sequence+=1
 local binding="DiamondOpeningCamera"..sequence
 local previousFov={}
 local cameraBound=false
 local shot,focus,fov

 local ok,err=xpcall(function()
  local set=Lore.Courtyard(scene,effects)
  local base=set.Base
  local creator=StoryAvatar.FromModel(script.Parent:FindFirstChild("OpeningCreator"),scene,"Criador")
   or StoryAvatar.Fallback(scene,"Criador",Color3.fromRGB(54,111,114))
  local diamond=buildGem(scene,base,isActive)
  if not creator or not diamond or not isActive() then return end
  local playerActor
  local creatorFace=creator.Model:FindFirstChildWhichIsA("FaceControls",true)

  local box,size=diamond:GetBoundingBox()
  local gemPivot=diamond:GetPivot()
  local bottom=gemPivot.Position.Y-box.Position.Y+size.Y/2
  local ground=V(2.08,bottom+.13,.48)
  local groundFrame=CF(ground)*A(0,.31,-.04)
  local function carry(frame,actor)
   return frame*CF(0,bottom+actor.StandingHeight*.72,-2.83)*A(0,-.25,.04)
  end
  local release=carry(carrierAt(RELEASE),creator)
  local captionIndex=1
  local splashed=false
  local ring

  RunService:BindToRenderStep(binding,Enum.RenderPriority.Camera.Value+1,function()
   local camera=workspace.CurrentCamera
   if not camera or not shot or not isActive() then return end
   previousFov[camera]=previousFov[camera] or camera.FieldOfView
   camera.CameraType=Enum.CameraType.Scriptable camera.FieldOfView=fov
   camera.CFrame=shot camera.Focus=focus
  end)
  cameraBound=true
  local started=os.clock()
  while isActive() do
   local t=os.clock()-started
   if t>=DURATION then break end
   local holderFrame,holderPose=carrierAt(t)
   setActor(creator,base,holderFrame,holderPose)
   if creatorFace then
    local jaw=.8*smooth(unit(t,3.08,3.51))*(1-smooth(unit(t,4.7,5.25)))
    jaw+=.63*smooth(unit(t,10.9,11.15))*(1-smooth(unit(t,14.96,15.5)))
    creatorFace.JawDrop=math.min(1,jaw)
    creatorFace.EyesLookDown=.64*smooth(unit(t,4.5,5.21))*(1-smooth(unit(t,6.35,6.85)))
   end
   local runnerFrame
   if t>=5.24 then
    if not playerActor then
     playerActor=StoryAvatar.Create(player,scene) or StoryAvatar.Fallback(scene,"AvatarDoJogador",Color3.fromRGB(38,83,115))
     if not playerActor then break end
    end
    local frame,pose=playerAt(t)
    runnerFrame=frame
    setActor(playerActor,base,frame,pose)
   end
   local at
   if t<RELEASE then
    at=carry(holderFrame,creator)
   elseif t<IMPACT then
    local f=unit(t,RELEASE,IMPACT)
    local p=release.Position:Lerp(ground,f)
    p=V(p.X,release.Position.Y+(ground.Y-release.Position.Y)*f*f+.48*math.sin(f*math.pi),p.Z)
    at=CF(p)*release.Rotation:Lerp(groundFrame.Rotation,f)*A(f*.22,0,f*1.08*(1-f))
   elseif t<GRAB then
    local f=unit(t,IMPACT,IMPACT+.52)
    local bounce=math.sin(f*math.pi)*.45*(1-f)
    at=groundFrame+V(.22*smooth(f),bounce,0)
   else
    local f=smooth(unit(t,GRAB,RUN))
    at=(groundFrame+V(.22,0,0)):Lerp(carry(runnerFrame,playerActor),f)
   end
   diamond:PivotTo(base*at)
   if t>=IMPACT and not splashed then
    splashed=true
    gemSurface(diamond,1)
    playImpact()
    if effects then set.Splash:Emit(45) end
    ring=Instance.new("Part") ring.Name="Onda de Lama"
    ring.Shape=Enum.PartType.Cylinder ring.Anchored=true ring.CanCollide=false ring.CanTouch=false ring.CanQuery=false
    ring.CastShadow=false ring.Color=Color3.fromRGB(129,89,56) ring.Material=Enum.Material.Mud
    ring.CFrame=base*CF(ground.X,.19,ground.Z)*A(0,0,math.pi/2) ring.Parent=scene
   end
   if ring then
    local f=unit(t,IMPACT,IMPACT+.61)
    ring.Size=V(.04,1.6+5.6*f,1.6+5.6*f) ring.Transparency=.23+.77*f
    if f>=1 then ring:Destroy() ring=nil end
   end
   local cameraPos,look,lens=cameraAt(t,ground)
   shot=CFrame.lookAt(base*cameraPos,base*look)
   focus=CF(base*look) fov=lens
   local oldIndex=captionIndex
   while CAPTIONS[captionIndex+1] and t>=CAPTIONS[captionIndex+1][1] do captionIndex+=1 end
   if oldIndex~=captionIndex or not scene:GetAttribute("Beat") then
    local caption=CAPTIONS[captionIndex]
    scene:SetAttribute("Beat",caption[2])
    setCaption(caption[3],caption[2])
   end
   RunService.PreSimulation:Wait()
  end
 end,debug.traceback)

 if cameraBound then RunService:UnbindFromRenderStep(binding) end
 for camera,lens in previousFov do if camera.Parent then camera.FieldOfView=lens end end
 scene:Destroy()
 if not ok then warn("Diamond opening: "..tostring(err)) end
end

return Opening

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.WorkshopVisuals","ModuleScript")
s.Source=[====[
local Visuals={}
local C=require(script.Parent.Config)
local Equipment=require(script.Parent.ConverterModels)

local plot,added,removing
local dirty=true
local facets,machines,finishedCrystal={},{},{}
local originalFrames=setmetatable({},{__mode="k"})
local core,gem,converterLabel,converterTrack,multiplierLabel
local previousProgress,previousEffects,previousFacetCount
local nextDisplayUpdate=0
local cleanedFractions={0,0,.34,.56,.78,.94,.99}
local toolDisplays={}
local refreshTools=false

local function markDirty()
 dirty=true
end

local function bindPlot(nextPlot)
 if added then added:Disconnect() removing:Disconnect() end
 plot=nextPlot
 added=plot and plot.DescendantAdded:Connect(markDirty)
 removing=plot and plot.DescendantRemoving:Connect(markDirty)
 dirty=true
end

local function rebuild()
 dirty=false
 table.clear(facets)
 table.clear(machines)
 table.clear(finishedCrystal)
 table.clear(toolDisplays)
 refreshTools=true
 previousProgress,previousFacetCount=nil,nil
 nextDisplayUpdate=0
 gem=plot and plot:FindFirstChild("Diamond")
 core=gem and gem:FindFirstChild("DiamondCore",true)
 local finished=plot and plot:FindFirstChild("LapidacaoBlender")
 if finished then
  for _,part in finished:GetChildren() do
   if part:IsA("MeshPart") then table.insert(finishedCrystal,part) end
  end
 end
 if gem then
  for _,part in gem:GetDescendants() do
   if part:IsA("BasePart") then
    local number=part:GetAttribute("Facet")
    if number then
     table.insert(facets,{Part=part,Order=((number-1)*13)%32+1,Dirt=part:GetAttribute("Dirt")==true})
    end
   end
  end
 end
 local assembly=plot and plot:FindFirstChild("ConverterAssembly")
 local display=assembly and assembly:FindFirstChild("Display")
 local sign=display and display:FindFirstChild("Sign")
 converterLabel=sign and sign:FindFirstChild("Text")
 converterTrack=sign and sign:FindFirstChild("ConversionTrack")
 local board=plot and plot:FindFirstChild("ProgressBoard")
 local progressSign=board and board:FindFirstChild("Sign")
 multiplierLabel=progressSign and progressSign:FindFirstChild("Multiplier")
 if not plot then return end

 for tier=2,#C.Tools do
  local stand=plot:FindFirstChild("ToolStand"..tier)
  toolDisplays[tier]=stand and stand:FindFirstChild("ToolModel"..tier)
 end

 for _,model in plot:GetChildren() do
  if not model:IsA("Model") or not model:GetAttribute("HomeCFrame") then continue end
  local animated={}
  for _,part in model:GetDescendants() do
   if not part:IsA("BasePart") then continue end
   local fan=part:GetAttribute("Fan")
   local swing=part:GetAttribute("Pendulum")
   local slide=part:GetAttribute("RailSlide")
   local spin=part:GetAttribute("Spin")
   if not (fan or swing or slide or spin) then continue end
   local origin=part:GetAttribute("HubOrigin")
   local offset=part:GetAttribute("HubOffset")
   originalFrames[part]=originalFrames[part] or part.CFrame
   table.insert(animated,{Part=part,Base=originalFrames[part],Spin=spin,SpinAxis=part:GetAttribute("SpinAxis"),
    Fan=fan, Swing=swing, Hub=origin, Offset=offset, Slide=slide})
  end
  if #animated>0 then
   table.insert(machines,{Model=model,Parts=animated,SlideAxis=model:GetAttribute("HomeCFrame").ZVector})
  end
 end
end

local function cleanedFraction(progress,goal)
 if progress>=goal then return 1 end
 local stage=math.min(C.Stage(progress),#cleanedFractions-1)
 local minimum,maximum=C.StageThresholds[stage],C.StageThresholds[stage+1]
 local blend=math.clamp((progress-minimum)/(maximum-minimum),0,1)
 return cleanedFractions[stage]+(cleanedFractions[stage+1]-cleanedFractions[stage])*blend
end

local function updateGem(effectsOn)
 if not gem then return end
 local progress=gem:GetAttribute("Progress") or 0
 if progress==previousProgress and effectsOn==previousEffects then return end
 previousProgress,previousEffects=progress,effectsOn
 local clean=cleanedFraction(progress,gem:GetAttribute("Goal") or C.Goal(1))
 local facetCount=math.floor(clean*32)
 if facetCount~=previousFacetCount then
  previousFacetCount=facetCount
  local showSculpture=facetCount==32 and #finishedCrystal>0
  for _,part in finishedCrystal do
   part.Transparency=if showSculpture then (part:GetAttribute("OriginalTransparency") or 0) else 1
  end
  for _,entry in facets do
   local revealed=entry.Order<=facetCount
   if entry.Dirt then
    entry.Part.LocalTransparencyModifier=if revealed then 1 else 0
   else
    entry.Part.Transparency=if revealed and not showSculpture then .08 else 1
   end
  end
 end
 if core then
  local glow=math.clamp((clean-.78)/.22,0,1)
  core.Transparency=1-.55*glow
  local light=core:FindFirstChild("AuraLight")
  local sparkles=core:FindFirstChild("AuraSparkle")
  if light then light.Brightness=if effectsOn then glow*1.4 else 0 end
  if sparkles then sparkles.Rate=if effectsOn then glow*12 else 0 end
 end
end

local function updateConverter(state)
 if not converterLabel or not converterTrack then return end
 local fill=converterTrack:FindFirstChild("Fill")
 if not fill then return end
 local remaining=math.max(0,(state.SellingUntil or 0)-workspace:GetServerTimeNow())
 if state.PendingCash>0 then
  converterLabel.Text=if remaining>0 then "Convertendo…\n"..string.format("%.1fs",remaining) else "💵 $"..C.Format(state.PendingCash).." pronto!\nColetar"
 else
  converterLabel.Text=if state.Built then "10 ✨ = 💵 "..(1+state.Rate).."\nInserir brilho • "..(5-state.Speed).."s" else "✨ CONSTRUIR\nGRÁTIS"
 end
 converterTrack.Visible=remaining>0
 fill.Size=UDim2.fromScale(if state.SellDuration>0 then math.clamp(1-remaining/state.SellDuration,0,1) else 0,1)
end

function Visuals.Render(nextPlot,state,now,effectsOn)
 if nextPlot~=plot then bindPlot(nextPlot) end
 if dirty then rebuild() end
 if not plot then return end
 updateGem(effectsOn)
 if now>=nextDisplayUpdate then
  nextDisplayUpdate=now+.1
  for tier,model in toolDisplays do
   Equipment.SetOwned(model,state.OwnedTools[tostring(tier)]==true,refreshTools)
  end
  refreshTools=false
  updateConverter(state)
  if multiplierLabel then multiplierLabel.Text=string.format("×%.2f",state.ManualMultiplier or 1) end
 end
 local fan=CFrame.Angles(0,0,-now*8)
 local swing=CFrame.Angles(0,0,math.sin(now*2.4)*.22)
 local spin=CFrame.Angles(now*6,0,0)
 local cube=CFrame.Angles(now*1.7,now*2.25,0)
 local slide=-.8+1.9*math.sin(now*1.8)
 for _,machine in machines do
  if machine.Model:GetAttribute("Owned")~=true then continue end
  for _,entry in machine.Parts do
   local frame=entry.Base
   if entry.Hub and entry.Offset then
    frame=entry.Hub*(if entry.Fan then fan else swing)*entry.Offset
   end
   if entry.Slide then frame+=machine.SlideAxis*slide end
   if entry.Spin then frame*=if entry.SpinAxis=="XY" then cube else spin end
   entry.Part.CFrame=frame
  end
 end
end

return Visuals

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.MarketCatalog","ModuleScript")
s.Source=[====[
local Market = {}
Market.Rarities = {"Comum","Incomum","Raro","Épico","Lendário","Mítico"}
Market.Boosts = {
 {Name="Pulso de brilho",Key="Manual",Icon="x2",Desc="Dobra o brilho da limpeza manual.",Price=20,Duration=900,Color=Color3.fromRGB(73,195,164)},
 {Name="Conversão em dobro",Key="Cash",Icon="$",Desc="Dobra o dinheiro ao converter brilho.",Price=20,Duration=900,Color=Color3.fromRGB(236,166,69)},
 {Name="Passos leves",Key="Walk",Icon=">>",Desc="Dobra sua velocidade de caminhada.",Price=20,Duration=900,Color=Color3.fromRGB(110,177,243)},
}
Market.Boxes = {
 {Name="Caixa básica",Key="Boxes",Tier=1,Desc="Um visual surpresa para sua ferramenta.",Price=50,Odds={60,25,10,4,.9,.1},Color=Color3.fromRGB(225,164,97)},
 {Name="Caixa premium",Key="PremiumBoxes",Tier=2,Desc="Começa na raridade incomum.",Price=150,Odds={0,30,45,20,4,1},Color=Color3.fromRGB(167,135,231)},
 {Name="Caixa exclusiva",Tier=3,Desc="Só tem visuais raros ou superiores.",Price=500,Odds={0,0,60,30,8,2},Color=Color3.fromRGB(236,127,147)},
}

function Market.Quote(data,id)
 local isBox=id>3
 local item=if isBox then Market.Boxes[id-3] else Market.Boosts[id]
 if not item then return nil end
 local free=0
 if isBox and item.Key then free=data[item.Key] or 0 end
 return {Id=id, Item=item, IsBox=isBox, Free=free, Price=if free>0 then 0 else item.Price}
end

return Market

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.PolishFeedback","ModuleScript")
s.Source=[====[
local UIS = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

local Feedback = {}
Feedback.__index = Feedback

function Feedback.new(parent)
 local pulse
 local ok = pcall(function()
  pulse = Instance.new("HapticEffect")
  pulse.Name = "MotorDaPolidora"
  pulse.Type = Enum.HapticEffectType.Custom
  pulse.Looped = false
  pulse.Parent = parent
  pulse:SetWaveformKeys({
   FloatCurveKey.new(0, 0, Enum.KeyInterpolationMode.Linear),
   FloatCurveKey.new(16, .37, Enum.KeyInterpolationMode.Linear),
   FloatCurveKey.new(43, .19, Enum.KeyInterpolationMode.Linear),
   FloatCurveKey.new(60, .32, Enum.KeyInterpolationMode.Linear),
   FloatCurveKey.new(105, 0, Enum.KeyInterpolationMode.Linear),
  })
 end)
 if not ok and pulse then pulse:Destroy() pulse=nil end
 return setmetatable({Pulse=pulse, Strength=0, Blend=0, LastHit=-10, LastPulse=-10, Enabled=true},Feedback)
end

function Feedback:Stop()
 self.LastHit=-10
 self.Strength=0
 if self.Pulse then self.Pulse:Stop() end
end

function Feedback:SetHaptics(enabled)
 self.Enabled=enabled
 if not enabled and self.Pulse then self.Pulse:Stop() end
end

function Feedback:Contact(tier)
 self.LastHit=os.clock()
 self.Strength=1
 if tier<3 or not self.Enabled or not self.Pulse or self.LastHit-self.LastPulse<.15 then return end
 local input=UIS.PreferredInput
 if input~=Enum.PreferredInput.Touch and input~=Enum.PreferredInput.Gamepad then return end
 self.LastPulse=self.LastHit
 self.Pulse:Play()
end

function Feedback:Pose(now,dt,tier,held)
 local touching=held and now-self.LastHit<.26
 local goal=if touching then 1 elseif held then .18 else 0
 dt=math.clamp(dt,0,.05)
 self.Blend+=(goal-self.Blend)*(1-math.exp(-18*dt))
 self.Strength*=math.exp(-18*dt)
 if GuiService.ReducedMotionEnabled then return CFrame.identity end
 local blend=self.Blend
 local spin=now*(if tier<3 then 17 else 52)
 local width=if tier<3 then .13 else .047
 local x=-.31*blend+math.sin(spin)*width*blend+math.sin(now*1.9)*.012
 local y=.13*blend+math.cos(spin*.91)*width*.54*blend
 local z=-.25*blend+.066*self.Strength
 local tilt=math.sin(spin)*width*.58*blend
 return CFrame.new(x,y,z)*CFrame.Angles(-.12*blend,tilt,tilt)
end

return Feedback

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.ArtLibrary","ModuleScript")
s.Source=[====[
local Art={}
local storage=script.Parent
local V=Vector3.new
local CF=CFrame.new

local function template(key)
 local library=storage:FindFirstChild("ArtTemplates")
 return library and library:FindFirstChild(key)
end

local function copy(key,parent,origin,scale,accent)
 local source=template(key)
 if not source then return end
 local model=source:Clone()
 model:SetAttribute("BlenderArt",true)
 if scale then model:ScaleTo(scale) end
 if accent then
  for _,part in model:GetDescendants() do
   if part:IsA("MeshPart") and part:GetAttribute("ArtColor")=="Accent" then part.Color=accent end
  end
 end
 model:PivotTo(origin)
 model.Parent=parent
 return model
end

local function hide(part)
 part.Transparency=1
 part:SetAttribute("OriginalTransparency",1)
 part.CastShadow=false
end

function Art.Tool(tier,accent,parent,origin)
 local model=copy(string.format("T%02d",tier),parent,origin or CFrame.identity,nil,accent)
 if not model then return end
 model.Name="ToolModel"..tier
 local mount=Instance.new("Part")
 mount.Name="Mount"
 mount.Size=V(.05,.05,.05)
 mount.CFrame=origin or CFrame.identity
 mount.Anchored=true mount.Transparency=1 mount.CanCollide=false mount.CanQuery=false mount.CanTouch=false mount.CastShadow=false
 mount.Parent=model
 model.PrimaryPart=mount
 for _,part in model:GetDescendants() do
  if part:IsA("MeshPart") then
   part.CastShadow=false
   if part:GetAttribute("ArtGroup")=="Rotor" then part:SetAttribute("SpinPad",true) end
  end
 end
 return model
end

local function keepMachinePart(model,part)
 if part:GetAttribute("Fan") or part:GetAttribute("Pendulum") or part:GetAttribute("Spin") or part:GetAttribute("RailSlide") then return true end
 if part:FindFirstChildOfClass("ProximityPrompt") or part:FindFirstChildOfClass("SurfaceGui") then return true end
 if model.Name=="ConverterAssembly" then
  return part.Name:match("Pipe") or part.Name:match("^Gauge") or part.Name=="InputLight" or part.Name=="OutputSlot"
 end
 return part.Name=="FeedPipe"
end

local function installMachine(model,key)
 if not model or model:FindFirstChild("BlenderModel") then return end
 local origin=model:GetAttribute("HomeCFrame")
 if not origin then return end
 local original=model:GetChildren()
 local skin=copy(key,model,origin)
 if not skin then return end
 skin.Name="BlenderModel"
 local fanHeight=if key=="M04" then 5 elseif key=="S02" then 3.9 else nil
 local animatedFan=false
 if fanHeight then
  local hub=origin*CF(0,fanHeight,if key=="M04" then .32 else .43)
  for _,part in skin:GetChildren() do
   if part:IsA("MeshPart") and part:GetAttribute("ArtGroup")=="Fan" then
    part:SetAttribute("Fan",true)
    part:SetAttribute("HubOrigin",hub)
    part:SetAttribute("HubOffset",hub:ToObjectSpace(part.CFrame))
    animatedFan=true
   end
  end
 end
 for _,part in original do
  if not part:IsA("BasePart") then continue end
  if animatedFan and part:GetAttribute("Fan") then
   part:SetAttribute("Fan",nil)
   hide(part)
  elseif not keepMachinePart(model,part) then
   hide(part)
  end
 end
 -- Let the server apply the new finishes on its next ownership sync.
 model:SetAttribute("Owned",nil)
end

local function hideNamed(parent,names)
 for _,child in parent:GetChildren() do
  if child:IsA("BasePart") and names[child.Name] then hide(child) end
 end
end

local function prop(key,container,position,scale,name)
 if container:FindFirstChild(name) then return true end
 local propModel=copy(key,container,CF(position),scale)
 if not propModel then return false end
 propModel.Name=name
 return true
end

function Art.Plot(plot,origin)
 for i=1,32 do installMachine(plot:FindFirstChild("Machine"..i),string.format("M%02d",i)) end
 installMachine(plot:FindFirstChild("ConverterAssembly"),"C00")
 for i=1,4 do
  installMachine(plot:FindFirstChild("RateUpgrade"..i),string.format("R%02d",i))
  installMachine(plot:FindFirstChild("SpeedUpgrade"..i),string.format("S%02d",i))
 end
 local config=require(storage.Config)
 for i=2,#config.Tools do
  local stand=plot:FindFirstChild("ToolStand"..i)
  local current=stand and stand:FindFirstChild("ToolModel"..i)
  if current and not current:GetAttribute("BlenderArt") then
   local new=Art.Tool(i,config.Tools[i].Color,stand,current:GetPivot())
   if new then current:Destroy() end
  end
 end
 if prop("P01",plot,origin,nil,"BancadaBlender") then
  hideNamed(plot,{Workbench=true,WorkbenchMat=true,TableLeg=true})
  local gantry=plot:FindFirstChild("Gantry")
  if gantry and not gantry:FindFirstChild("LuzDeLapidacao") then
   local mount=Instance.new("Attachment")
   mount.Name="LuzDeLapidacao" mount.Position=V(0,-1.0,0) mount.Parent=gantry
   local light=Instance.new("PointLight")
   light.Range=24 light.Brightness=.75 light.Color=Color3.fromRGB(255,229,193) light.Parent=mount
  end
 end
 local diamond=plot:FindFirstChild("Diamond")
 if diamond and not plot:FindFirstChild("LapidacaoBlender") then
  local finished=copy("P08",plot,diamond:GetPivot(),1.93)
  if finished then
   finished.Name="LapidacaoBlender"
   for _,part in finished:GetChildren() do if part:IsA("MeshPart") then part.Transparency=1 end end
  end
 end
 if prop("P05",plot,origin+V(-47,0,27),nil,"EstanteBlender") then
  hideNamed(plot,{StorageShelf=true,CardboardBox=true})
 end
 local truck=plot:FindFirstChild("MuseumTruck")
 if truck and prop("P02",truck,origin+V(-21,0,52),nil,"FurgaoBlender") then
  for _,part in truck:GetChildren() do
   if part:IsA("BasePart") then
    hide(part)
    if part.Name=="Cargo" then part.Color=Color3.fromRGB(229,226,204) end
   end
  end
 end

 local hasBenches=true
 for i,x in {-24,0,24} do
  hasBenches=prop("P04",plot,origin+V(x,0,-92.5),nil,"BalcaoBlender"..i) and hasBenches
 end
 if hasBenches then hideNamed(plot,{LabCabinet=true,LabCounter=true}) end
 prop("P09",plot,origin+V(-28.2,4.47,-91.25),.25,"MinerioDeAmostra")
 local hasPlants=true
 for i,x in {-12,12} do
  hasPlants=prop("P06",plot,origin+V(x,0,32),1.18,"VasoBlender"..i) and hasPlants
 end
 if hasPlants then hideNamed(plot,{PlantPot=true,Topiary=true}) end
 local hasRacks=true
 for i,x in {-30,30} do
  hasRacks=prop("P07",plot,origin+V(x,-24.25,-117),1.05,"ArquivoBlender"..i) and hasRacks
 end
 if hasRacks then hideNamed(plot,{ServerRack=true,ServerLight=true}) end

 local originals=plot:GetChildren()
 if not plot:GetAttribute("BlenderLamps") and template("P10") then
  for _,part in originals do
   if part:IsA("BasePart") and part.Name=="CeilingLight" then
    copy("P10",plot,part.CFrame,.95).Name="LuminariaBlender"
    hide(part)
   end
  end
  plot:SetAttribute("BlenderLamps",true)
 end
end

function Art.Museum(museum)
 local hiddenEdges=false
 for i=1,4 do
  local pedestal=museum:FindFirstChild("Pedestal"..i)
  if pedestal and prop("P03",museum,pedestal.Position-V(0,pedestal.Size.Y/2,0),nil,"ExpositorBlender"..i) then
   hide(pedestal)
   hiddenEdges=true
  end
 end
 if hiddenEdges then hideNamed(museum,{GoldEdge=true}) end
end

function Art.Exhibit(museum,name,position)
 local gem=copy("P08",museum,CF(position))
 if gem then
  gem.Name=name
  local surface=gem:FindFirstChildWhichIsA("MeshPart")
  if surface then
   local sparkle=Instance.new("PointLight")
   sparkle.Color=Color3.fromRGB(114,209,239) sparkle.Range=12 sparkle.Brightness=.68 sparkle.Parent=surface
  end
 end
 return gem
end

function Art.Lighting()
 if not storage:FindFirstChild("ArtTemplates") then return end
 local lighting=game:GetService("Lighting")
 lighting.LightingStyle=Enum.LightingStyle.Realistic
 lighting.PrioritizeLightingQuality=true
 lighting.EnvironmentDiffuseScale=.52
 lighting.EnvironmentSpecularScale=.62
 lighting.Brightness=2.25
 lighting.ExposureCompensation=-.06
 lighting.Ambient=Color3.fromRGB(112,118,130)
 lighting.OutdoorAmbient=Color3.fromRGB(144,158,172)
end

return Art

]====]
end
do
local s=ensure("ServerScriptService.ProfileStore","ModuleScript")
s.Source=[====[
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

]====]
end
do
local s=ensure("ServerScriptService.PlaceTravel","ModuleScript")
s.Source=[====[
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local gameFolder = game:GetService("ReplicatedStorage"):WaitForChild("DiamondGame")

local Travel = {}
local pending = {}

local function readPlaceId(name)
 local value = gameFolder:GetAttribute(name)
 return if type(value) == "number" and value > 0 and value % 1 == 0 then value else nil
end

Travel.LobbyId = readPlaceId("LobbyPlaceId")
Travel.WorkshopId = readPlaceId("WorkshopPlaceId")
local linked = Travel.LobbyId ~= nil and Travel.WorkshopId ~= nil and Travel.LobbyId ~= Travel.WorkshopId
Travel.IsLobby = linked and game.PlaceId == Travel.LobbyId
Travel.IsWorkshop = linked and game.PlaceId == Travel.WorkshopId

local function ident(value)
 return type(value) == "string" and #value == 36 and value:match("^[%x%-]+$") ~= nil
end

function Travel.ValidateArrival(join, userId)
 if join.SourceGameId ~= game.GameId or join.SourcePlaceId ~= Travel.LobbyId then return nil end
 local data = join.TeleportData
 if type(data) ~= "table" or data.Version ~= 1 or data.Direction ~= "Workshop" or not ident(data.MatchId) then return nil end
 if type(data.Members) ~= "table" or #data.Members < 1 or #data.Members > 4 then return nil end
 local members = {}
 for _, id in data.Members do
  if type(id) ~= "number" or not math.isfinite(id) or id % 1 ~= 0 or members[id] then return nil end
  members[id] = true
 end
 if not members[userId] or not members[data.HostUserId] or data.Chapter ~= 1 then return nil end
 return data
end

function Travel.ReadArrival(player)
 if not Travel.IsWorkshop then return nil end
 return Travel.ValidateArrival(player:GetJoinData(), player.UserId)
end

function Travel.IsReturn(player)
 if not Travel.IsLobby then return false end
 local join = player:GetJoinData()
 local data = join.TeleportData
 return join.SourceGameId == game.GameId and join.SourcePlaceId == Travel.WorkshopId
  and type(data) == "table" and data.Version == 1 and data.Direction == "Lobby"
end

local function fail(player, flight)
 if pending[player] ~= flight then return end
 pending[player] = nil
 flight.OnFailed(player)
end

local function dispatch(placeId, players, options, onFailed)
 if #players == 0 then return end
 local requests = {}
 for _, player in players do
  local flight = {OnFailed = onFailed, PlaceId = placeId, Payload = options:GetTeleportData(), Retries = 0}
  pending[player] = flight
  requests[player] = flight
  task.delay(40, function()
   if player.Parent == Players then fail(player, flight) end
  end)
 end
 local ok, err = pcall(TeleportService.TeleportAsync, TeleportService, placeId, players, options)
 if not ok then
  warn("Diamond teleport could not start: " .. tostring(err))
  for player, flight in requests do fail(player, flight) end
 end
end

function Travel.SendGroup(players, hostUserId, chapter, onFailed)
 local ids = {}
 for _, player in players do table.insert(ids, player.UserId) end
 local matchId = HttpService:GenerateGUID(false)
 local options = Instance.new("TeleportOptions")
 options.ReservedServerId = matchId
 options:SetTeleportData({Version = 1, Direction = "Workshop", MatchId = matchId,
  Members = ids, HostUserId = hostUserId, Chapter = chapter})
 dispatch(Travel.WorkshopId, players, options, onFailed)
end

function Travel.GoToLobby(player, onFailed)
 local options = Instance.new("TeleportOptions")
 options:SetTeleportData({Version = 1, Direction = "Lobby"})
 dispatch(Travel.LobbyId, {player}, options, onFailed)
end

TeleportService.TeleportInitFailed:Connect(function(player, result, message, placeId, options)
 local flight = pending[player]
 if not flight or flight.PlaceId ~= placeId or not options then return end
 local data = options:GetTeleportData()
 if type(data) ~= "table" or data.Direction ~= flight.Payload.Direction or data.MatchId ~= flight.Payload.MatchId then return end
 if flight.Retries == 0 and (result == Enum.TeleportResult.Failure or result == Enum.TeleportResult.Flooded) then
  flight.Retries = 1
  task.delay(if result == Enum.TeleportResult.Flooded then 6 else 1, function()
   if player.Parent ~= Players or pending[player] ~= flight then return end
   local ok, err = pcall(TeleportService.TeleportAsync, TeleportService, placeId, {player}, options)
   if not ok then warn("Diamond teleport retry: " .. tostring(err)) fail(player, flight) end
  end)
 else
  warn("Diamond teleport failed: " .. tostring(message))
  fail(player, flight)
 end
end)

Players.PlayerRemoving:Connect(function(player)
 pending[player] = nil
end)

return Travel

]====]
end
do
local s=ensure("ServerScriptService.MuseumStore","ModuleScript")
s.Source=[====[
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

]====]
end
do
local s=ensure("ServerScriptService.DiamondService","ModuleScript")
s.Source=[====[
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

]====]
end
do
local s=ensure("ReplicatedStorage.DiamondGame.DiamondClient","Script")
s.Enabled=false
s.Source=[====[
local Players=game:GetService("Players") local RS=game:GetService("ReplicatedStorage") local Run=game:GetService("RunService")
local Tween=game:GetService("TweenService") local UIS=game:GetService("UserInputService") local GuiService=game:GetService("GuiService") local Debris=game:GetService("Debris")
local player=Players.LocalPlayer local G=RS:WaitForChild("DiamondGame") local C=require(G:WaitForChild("Config")) local U=require(G:WaitForChild("UI")) local T=require(G.ToolModels) local P=U.Colors
local Opening=require(G:WaitForChild("DiamondOpening"))
local Market=require(G:WaitForChild("MarketCatalog"))
local E=require(G:WaitForChild("Economy"))
local WorkshopVisuals=require(G:WaitForChild("WorkshopVisuals"))
local Action,State,Effect=G:WaitForChild("Action"),G:WaitForChild("State"),G:WaitForChild("Effect") local controls=RS:WaitForChild("Inputs"):WaitForChild("DiamondControls")
local camera=workspace.CurrentCamera local state,page,modal,content,viewModel,inventoryPreview local selectedClass,selectedSkin,previewTier=1,1,4
local cursor,held,cinematic,effectsOn,soundOn,musicOn=false,false,false,true,true,true
local polish=require(G:WaitForChild("PolishFeedback")).new(script)
local lastHit=0 local menuSignature="" local cinemaId=0 local toastId=0 local selectedCapacity=1 local friends=false local rewardTab=1
local gui=Instance.new("ScreenGui") gui.Name="DiamondUI" gui.IgnoreGuiInset=true gui.ResetOnSpawn=false gui.DisplayOrder=20 gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling gui.Parent=player:WaitForChild("PlayerGui")
gui.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets
local root=U.Frame(gui,"Canvas",0,0,1280,720) root.BackgroundTransparency=1 root.AnchorPoint=Vector2.new(.5,.5) root.Position=UDim2.fromScale(.5,.5)
local scale=Instance.new("UIScale") scale.Parent=root
local function resize() local size=gui.AbsoluteSize if size.X<=0 then size=camera.ViewportSize end scale.Scale=math.min(size.X/1280,size.Y/720) end resize() gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
local viewportChanged=camera:GetPropertyChangedSignal("ViewportSize"):Connect(resize)
local function send(kind,id) Action:FireServer(kind,id) end
local audioOut=Instance.new("AudioDeviceOutput") audioOut.Name="DiamondAudio" audioOut.Player=player audioOut.Parent=game:GetService("SoundService")
local audio=Instance.new("AudioPlayer") audio.Asset="rbxasset://sounds/volume_slider.ogg" audio.Volume=.14 audio.Parent=audioOut
local wire=Instance.new("Wire") wire.SourceInstance=audio wire.TargetInstance=audioOut wire.Parent=audio
local splashAudio=Instance.new("AudioPlayer") splashAudio.Asset="rbxasset://sounds/impact_water.mp3" splashAudio.Volume=.32 splashAudio.Parent=audioOut
local splashWire=Instance.new("Wire") splashWire.SourceInstance=splashAudio splashWire.TargetInstance=audioOut splashWire.Parent=splashAudio
local musicPlayer=G:WaitForChild("LobbyMusic"):Clone() musicPlayer.Parent=audioOut
local musicWire=Instance.new("Wire") musicWire.SourceInstance=musicPlayer musicWire.TargetInstance=audioOut musicWire.Parent=musicPlayer musicPlayer:Play()
local function ping() if soundOn then audio.TimePosition=0 audio:Play() end end
local function btn(parent,name,text,x,y,w,h,color,callback) return U.Button(parent,name,text,x,y,w,h,color,function() ping() if callback then callback() end end) end
local function setButtonEnabled(b,enabled,color,disabledColor)
 b.Active=enabled b.AutoButtonColor=enabled b.Selectable=enabled b.BackgroundColor3=if enabled then color else (disabledColor or P.Card) b.TextTransparency=if enabled then 0 else .08
end
local function clock(n) n=math.max(0,math.ceil(n)) return string.format("%02d:%02d",math.floor(n/60),n%60) end
local function notify(text,kind)
 toastId+=1 local id=toastId local toast=root:FindFirstChild("Toast") if toast then toast:Destroy() end
 toast=U.Frame(root,"Toast",370,96,540,55,P.Dark) toast.ZIndex=40
 U.Text(toast,"Text",text,12,5,516,45,19,if kind=="error" then Color3.fromRGB(255,138,138) else P.White).ZIndex=41
 task.delay(4,function() if toastId==id and toast.Parent then toast:Destroy() end end)
end
local nav=U.Frame(root,"Navigation",16,215,104,338) nav.BackgroundTransparency=1
local showPage,closePage,renderPage,update,refreshBuyDialog
local storeOrigin,storeToken,storePending="Loja",nil,nil
local navButtons={}
for i,item in {{"🔼","Melhorias",P.Blue},{"🛒","Loja",P.Gold},{"⭐","Classes",P.Green},{"🎨","Visuais",P.Purple},{"⚙️","Config.",P.Card}} do
 local b=btn(nav,"Nav"..i,item[1],8,(i-1)*65,58,54,item[3],function() showPage(item[2]) end) b.TextSize=30
 local text=U.Text(b,"Caption",item[2],-5,37,68,22,13) navButtons[i]=b
end
local hud=U.Frame(root,"WorkshopHUD",18,579,310,116) hud.BackgroundTransparency=1
local toolPanel=U.Frame(hud,"ToolPanel",0,0,300,31,P.Dark) toolPanel.BackgroundTransparency=.12 U.Stroke(toolPanel,1,Color3.fromRGB(105,126,142))
local toolName=U.Text(hud,"ToolName","🧻 Pano de microfibra",8,3,226,25,16)
toolName.TextXAlignment=Enum.TextXAlignment.Left toolName.TextWrapped=false toolName.TextTruncate=Enum.TextTruncate.AtEnd
local toolLevel=U.Text(hud,"ToolLevel","Nv. 1",236,3,56,25,15,P.Gold) toolLevel.TextXAlignment=Enum.TextXAlignment.Right
local cashPanel=U.Frame(hud,"CashPanel",0,35,300,39,Color3.fromRGB(25,43,35)) cashPanel.BackgroundTransparency=.12 U.Stroke(cashPanel,1,Color3.fromRGB(67,124,74))
local cash=U.Text(hud,"Cash","💵 $0",8,36,284,37,28,Color3.fromRGB(155,244,144)) cash.TextXAlignment=Enum.TextXAlignment.Left
local shinePanel=U.Frame(hud,"ShinePanel",0,78,300,36,Color3.fromRGB(48,42,26)) shinePanel.BackgroundTransparency=.12 U.Stroke(shinePanel,1,Color3.fromRGB(139,119,57))
local shine=U.Text(hud,"Shine","✨ 0",8,79,284,33,24,Color3.fromRGB(255,228,116)) shine.TextXAlignment=Enum.TextXAlignment.Left
local lobbyGems=U.Text(root,"LobbyGems","💎 0",23,633,270,40,29,Color3.fromRGB(146,231,255)) lobbyGems.TextXAlignment=Enum.TextXAlignment.Left
-- Next-step guide: shows the cheapest meaningful purchase and takes the player to it.
local buyAudio=Instance.new("AudioPlayer") buyAudio.Asset="rbxasset://sounds/electronicpingshort.wav" buyAudio.Volume=.32 buyAudio.Parent=audioOut
local buyWire=Instance.new("Wire") buyWire.SourceInstance=buyAudio buyWire.TargetInstance=audioOut buyWire.Parent=buyAudio
local stepTarget=nil
local function countOwned(d)
 local n=0 for _ in d.OwnedTools or {} do n+=1 end for _ in d.Machines or {} do n+=1 end for _ in d.Areas or {} do n+=1 end return n
end
local function celebrate()
 if soundOn then buyAudio.TimePosition=0 buyAudio:Play() end
 local char=player.Character local hrp=char and char:FindFirstChild("HumanoidRootPart") if not hrp then return end
 local attach=Instance.new("Attachment") attach.Parent=hrp
 local burst=Instance.new("ParticleEmitter") burst.Texture="rbxasset://textures/particles/sparkles_main.dds"
 burst.Color=ColorSequence.new(Color3.fromRGB(255,239,162),Color3.fromRGB(120,255,180))
 burst.Lifetime=NumberRange.new(.4,.8) burst.Speed=NumberRange.new(6,12) burst.Rate=0 burst.SpreadAngle=Vector2.new(90,90) burst.Size=NumberSequence.new(.3,0)
 burst.Parent=attach burst:Emit(28) Debris:AddItem(attach,1)
end
local function computeNextStep(d)
 local cat=if d.Chapter==2 and C.Chapter2 then C.Chapter2 else C
 local candidates={}
 for id,tool in cat.Tools do
  if id>1 and not d.OwnedTools[tostring(id)] and d.Areas and d.Areas[tostring(tool.Area)] then
   candidates[#candidates+1]={Kind="tool",Id=id,Name=tool.Emoji.." "..tool.Name,Cost=tool.Cost} break
  end
 end
 for id,area in cat.Areas do
  if d.Areas and not d.Areas[tostring(id)] and (id<4 or d.Areas[tostring(id-1)]) then
   candidates[#candidates+1]={Kind="area",Id=id,Name="🔓 "..area.Name,Cost=area.Cost} break
  end
 end
 local cheapest=nil
 for id,machine in cat.Machines do
  if machine.Cost and d.Machines and not d.Machines[tostring(id)] and d.Areas and d.Areas[tostring(machine.Area)] then
   if not cheapest or machine.Cost<cheapest.Cost then cheapest={Kind="machine",Id=id,Name="⚙️ "..machine.Name,Cost=machine.Cost} end
  end
 end
 if cheapest then candidates[#candidates+1]=cheapest end
 table.sort(candidates,function(a,b) return a.Cost<b.Cost end)
 return candidates[1]
end
local function goToStep()
 local step=stepTarget if not step or not state then return end
 local world=workspace:FindFirstChild("DiamondWorld") local plots=world and world:FindFirstChild("Plots")
 local plot=plots and state.Plot and plots:FindFirstChild(state.Plot) if not plot then return end
 for _,prompt in plot:GetDescendants() do
  if prompt:IsA("ProximityPrompt") and prompt:GetAttribute("Kind")==step.Kind and prompt:GetAttribute("Id")==step.Id then
   local target=prompt.Parent if not target:IsA("BasePart") then return end
   local highlight=Instance.new("Highlight") highlight.Adornee=target highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
   highlight.FillColor=Color3.fromRGB(70,238,228) highlight.OutlineColor=Color3.fromRGB(255,255,255) highlight.FillTransparency=.5 highlight.OutlineTransparency=.1 highlight.Parent=camera
   Tween:Create(highlight,TweenInfo.new(3),{FillTransparency=1,OutlineTransparency=1}):Play() Debris:AddItem(highlight,3.1)
   local char=player.Character if char then
    local pos=target.Position local center=plot:GetPivot().Position
    local flat=Vector3.new(center.X-pos.X,0,center.Z-pos.Z)
    local dir=if flat.Magnitude>2 then flat.Unit else Vector3.new(0,0,-1)
    char:PivotTo(CFrame.lookAt(pos+dir*6+Vector3.new(0,2,0),pos))
   end
   return
  end
 end
end
local nextStep=btn(root,"NextStep","➡ Próximo passo",18,545,300,34,P.Blue,goToStep) nextStep.Visible=false nextStep.TextSize=15
local inventory=btn(root,"Inventory","",609,644,62,60,P.Card,function() showPage("Ferramentas") end)
local cross=U.Text(root,"Crosshair","·",627,345,26,26,26) cross.Visible=false
local hint=U.Text(root,"ControlsHint","Ctrl • liberar o mouse",945,675,310,24,14)
local music=btn(root,"Music","🎵",1213,623,43,40,P.Card,function() musicOn=not musicOn musicPlayer.Volume=if musicOn then .12 else 0 notify(if musicOn then "🎵 Música ativada" else "🔇 Música desativada") end) music.TextSize=25
local rewards=btn(root,"Rewards","🎁 Recompensas",555,28,170,36,P.Purple,function() showPage("Recompensas") end)
local lobbyInk=Color3.fromRGB(22,39,51)
local lobbyTrim=Color3.fromRGB(71,190,183)
local lobbyCream=Color3.fromRGB(249,228,185)
local lobbyHud=U.Frame(root,"LobbyGuide",428,581,424,73,lobbyInk)
lobbyHud.BackgroundTransparency=.07
lobbyHud.Visible=false
U.Stroke(lobbyHud,1.35,lobbyTrim)
local lobbyTitle=U.Text(lobbyHud,"Place","Praça das Facetas",13,6,276,27,20,lobbyCream)
lobbyTitle.TextXAlignment=Enum.TextXAlignment.Left
local lobbyHint=U.Text(lobbyHud,"Instruction","Siga as setas e entre na plataforma.",13,33,269,29,15,P.White)
lobbyHint.TextXAlignment=Enum.TextXAlignment.Left
local guideEffect
local function showEntry()
 local world=workspace:FindFirstChild("DiamondWorld")
 local lobby=world and world:FindFirstChild("Lobby")
 local pad=lobby and lobby:FindFirstChild("StartPad")
 if not pad then return end
 if guideEffect then guideEffect:Destroy() end
 local highlight=Instance.new("Highlight")
 highlight.Adornee=pad
 highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
 highlight.FillColor=lobbyTrim
 highlight.OutlineColor=lobbyCream
 highlight.FillTransparency=.55
 highlight.OutlineTransparency=.10
 highlight.Parent=camera
 guideEffect=highlight
 Tween:Create(highlight,TweenInfo.new(2.5,Enum.EasingStyle.Quad),{FillTransparency=1,OutlineTransparency=1}):Play()
 Debris:AddItem(highlight,2.6)
end
local start=btn(lobbyHud,"Start","Ver entrada",283,16,127,40,lobbyTrim,showEntry)
start.TextSize=16
local back=btn(root,"BackToLobby","🏠 Lobby",1112,37,140,36,P.Card,function() showPage("Voltar") end)
local wax=btn(root,"Wax","🧴 Cera [Q]",1088,566,164,44,P.Purple,function() send("wax") end) wax.Visible=false
local clean=btn(root,"CleanButton","🧽\nSegure",1088,478,164,86,P.Blue,nil) clean.Visible=false controls.Clean.TouchButton.UIButton=clean
local boosts=U.Frame(root,"Boosts",18,281,210,154) boosts.BackgroundTransparency=1
local boostLabels={}
local boostIcons={"💪","💵","👟"}
local boostNames={"Brilho manual","Dinheiro","Caminhada"}
for i,item in Market.Boosts do
 local button=btn(boosts,"Boost"..i,"",0,(i-1)*52,202,48,P.Dark,function() showPage("Loja") end)
 button.BackgroundTransparency=.08
 U.Text(button,"Badge",boostIcons[i].."\n2x",5,4,36,39,15,item.Color)
 U.Text(button,"Name",boostNames[i],44,3,105,21,16).TextXAlignment=Enum.TextXAlignment.Left
 U.Text(button,"Cost","💎 "..item.Price,149,3,48,20,14,Color3.fromRGB(146,231,255)).TextXAlignment=Enum.TextXAlignment.Right
 local status=U.Text(button,"Status","15 min • ver na loja",44,24,153,19,14,P.Muted)
 status.TextXAlignment=Enum.TextXAlignment.Left
 boostLabels[i]={Key=item.Key,Status=status}
end
local queue=U.Frame(root,"Queue",415,486,450,154,lobbyInk)
queue.Visible=false
U.Stroke(queue,1.5,lobbyTrim)
U.Text(queue,"Title","GRUPO DA OFICINA",12,4,426,25,16,lobbyCream)
local queueText=U.Text(queue,"Status","",12,30,426,31,22)
local queueDots={}
for i=1,4 do
 local slot=U.Frame(queue,"Slot"..i,118+(i-1)*55,69,48,10,Color3.fromRGB(64,83,93))
 queueDots[i]=slot
end
local leaveQueue=btn(queue,"Cancel","Sair da fila",14,99,196,42,P.Card,function() send("cancelqueue") end)
leaveQueue.TextSize=17
local queueStart=btn(queue,"StartNow","Começar agora",222,99,214,42,lobbyTrim,function() send("startnow") end)
queueStart.TextSize=17
local queues=U.Frame(root,"AvailableQueues",1000,200,255,260,P.Panel) queues.Visible=false
local travelOverlay=U.Frame(root,"PlaceTravel",0,0,1280,720,P.Dark)
travelOverlay.ZIndex=40
travelOverlay.Visible=game.PlaceId==G:GetAttribute("WorkshopPlaceId")
local travelStatus=U.Text(travelOverlay,"Status","💎 Carregando a oficina…",180,275,920,140,38)
travelStatus.ZIndex=41
local lastOpeningId
local overlay=U.Frame(root,"Overlay",0,0,1280,720,P.Dark) overlay.BackgroundTransparency=.45 overlay.Visible=false overlay.ZIndex=10
local cursorUnlock=Instance.new("TextButton") cursorUnlock.Name="CursorUnlock" cursorUnlock.Size=UDim2.fromOffset(1,1) cursorUnlock.Position=UDim2.fromOffset(1279,719) cursorUnlock.Text="" cursorUnlock.BackgroundTransparency=1 cursorUnlock.Modal=true cursorUnlock.Selectable=false cursorUnlock.Visible=false cursorUnlock.Parent=root
local function controlMode()
 local inGame=state~=nil and state.Mode=="Workshop"
 local traveling=state~=nil and (state.Mode=="Travel" or state.Mode=="Arriving")
 local showHud=not cinematic and not traveling
 nav.Visible=showHud
 hud.Visible=showHud and inGame==true
 nextStep.Visible=showHud and inGame==true
 lobbyGems.Visible=showHud and not inGame
 inventory.Visible=showHud and inGame==true
 lobbyHud.Visible=showHud and state~=nil and state.Mode=="Lobby"
 back.Visible=showHud and inGame==true
 boosts.Visible=showHud and inGame==true
 rewards.Visible=showHud
 music.Visible=showHud
 hint.Visible=showHud
 local hasWax=false
 if inGame then for _,id in state.EquippedSlots do if id==9 then hasWax=true break end end end
 wax.Visible=showHud and hasWax
 player.CameraMode=if inGame and not page and not cursor and not cinematic then Enum.CameraMode.LockFirstPerson else Enum.CameraMode.Classic
 UIS.MouseIconEnabled=not inGame or page~=nil or cursor or cinematic
 cursorUnlock.Visible=page~=nil or cursor or cinematic
 if page or cursor or not inGame then UIS.MouseBehavior=Enum.MouseBehavior.Default end
 cross.Visible=inGame and not page and not cursor and not cinematic
 clean.Visible=inGame and not page and not cinematic and UIS.PreferredInput==Enum.PreferredInput.Touch
end
closePage=function()
 page=nil refreshBuyDialog=nil menuSignature="" overlay.Visible=false if modal then modal:Destroy() modal=nil end content=nil held=false controlMode()
end
local function modalWindow(title,w,h,color)
 if modal then modal:Destroy() end
 modal=U.Frame(overlay,"Modal",(1280-w)/2,(720-h)/2,w,h,color or P.Panel) U.Stroke(modal,3)
 U.Text(modal,"Title",title,38,8,w-76,43,30)
 btn(modal,"Close","X",w-44,9,33,33,P.Red,closePage)
 content=U.Frame(modal,"Content",16,59,w-32,h-75) content.BackgroundTransparency=1
 return content
end
local function classCard(parent,id,x,y,w,h)
 local cl=C.Classes[id] local color=C.RarityColors[cl.Rarity] local card=U.Frame(parent,"Class"..id,x,y,w,h,P.Dark) U.Stroke(card,2,color)
 U.Gradient(card,color:Lerp(P.Dark,.65),P.Dark) U.Text(card,"Name",cl.Name,8,12,w-16,48,22) U.Text(card,"Rarity",cl.Rarity,8,65,w-16,28,17,color)
 U.Text(card,"Icon",cl.Name:match("^(%S+)"),16,92,w-32,70,57)
 U.Text(card,"Description",cl.Desc,16,167,w-32,h-180,18) return card
end
local function marketPrice(quote)
 return if quote.Price==0 then "Usar caixa grátis" else C.Format(quote.Price).." gemas"
end

local function refreshBoostOffers()
 if page~="Loja" or not content then return end
 for i,item in Market.Boosts do
  local tile=content:FindFirstChild("Product"..i)
  if tile then
   local remaining=math.max(0,(state.Boosts[item.Key] or 0)-os.time())
   tile.Term.Text=if remaining>0 then "⏱ "..clock(remaining).." restantes" else "Duração de "..(item.Duration/60).." min"
   local affordable=state.Gems>=item.Price
   local offer=tile.OpenOffer
   offer.Text=if affordable then item.Price.." gemas   ›" else "Gemas insuficientes"
   offer.TextSize=if affordable then 18 else 15
   setButtonEnabled(offer,affordable,Color3.fromRGB(64,203,97),P.Card)
  end
 end
end

local function marketView(tab)
 local crates=tab=="Caixas"
 local c=modalWindow("Loja do Diamante",886,491,Color3.fromRGB(53,48,84))
 local gold=Color3.fromRGB(255,180,27)
 local ink=Color3.fromRGB(45,39,77)
 local note=U.Text(c,"Intro","Escolha uma categoria",7,5,410,25,17,gold)
 note.TextXAlignment=Enum.TextXAlignment.Left
 local balance=U.Frame(c,"Balance",625,0,215,41,ink)
 U.Stroke(balance,1,Color3.fromRGB(100,215,221))
 U.Text(balance,"Gems",C.Format(state.Gems).." GEMAS",4,0,207,41,20)
 btn(c,"BoostsTab","Impulsos",7,40,158,38,if crates then ink else gold,function() if crates then showPage("Loja") end end)
 btn(c,"CratesTab","Caixas de visuais",173,40,196,38,if crates then gold else ink,function() if not crates then showPage("Caixas") end end)
 for i=1,3 do
  local id=if crates then i+3 else i
  local quote=Market.Quote(state,id)
  local product=quote.Item
  local x=7+(i-1)*280
  local tile=U.Frame(c,"Product"..id,x,95,265,272,Color3.new(1,1,1))
  U.Stroke(tile,1.5,product.Color)
  U.Gradient(tile,product.Color,product.Color:Lerp(ink,.68))
  local stripe=U.Frame(tile,"Stripe",18,11,229,4,product.Color)
  stripe.BackgroundTransparency=.05
  if crates then
   U.ToolPreview(tile,"Preview",4,product.Color,65,18,135,92)
  else
   local chip=U.Frame(tile,"Icon",97,26,71,67,product.Color:Lerp(ink,.46))
   U.Stroke(chip,1.25,product.Color)
   U.Text(chip,"Symbol",({"💪","💵","👟"})[i],0,0,71,67,33,Color3.fromRGB(252,242,212))
  end
  U.Text(tile,"Name",if crates then product.Name else ({"Brilho x2","Dinheiro x2","Velocidade x2"})[i],10,104,245,39,23)
  U.Text(tile,"Benefit",product.Desc,16,145,233,41,16)
  if crates then
   U.Text(tile,"Term",if quote.Free>0 then quote.Free.." disponíveis grátis" else "Confira as chances na oferta",11,187,243,28,15,Color3.fromRGB(255,238,160))
  else
   U.Text(tile,"Term","",11,187,243,28,15,Color3.fromRGB(255,238,160))
  end
  local buy=btn(tile,"OpenOffer",marketPrice(quote).."   ›",16,221,233,38,Color3.fromRGB(64,203,97),function()
   if not crates and state.Gems<product.Price then return end
   storeOrigin=tab
   send("marketOffer",id)
  end)
  buy.TextSize=18
 end
 U.Text(c,"Footer",if crates then "O resultado é revelado depois da confirmação." else "Os impulsos ativos acumulam tempo ao serem comprados de novo.",7,373,830,27,15,Color3.fromRGB(191,216,220))
 refreshBoostOffers()
end

renderPage=function()
 if not state or not page then return end
 if page=="Melhorias" then
  local c=modalWindow("🔼 Melhorias permanentes",940,557) U.Text(c,"Balance","💎 "..C.Format(state.Gems).." gemas",0,0,908,31,22,Color3.fromRGB(154,234,255))
  for i,item in C.Upgrades do local level=state.Upgrades[i] or 0 local x=((i-1)%4)*226 local y=40+math.floor((i-1)/4)*214
   local card=U.Frame(c,"Upgrade"..i,x,y,215,201,P.Card) U.Gradient(card,Color3.fromRGB(107,122,145),P.Card)
   U.Text(card,"Name",item.Name,8,1,199,50,20) U.Text(card,"Desc",item.Desc,9,54,197,56,16)
   U.Text(card,"Level","Nível "..level.." / 10",8,112,199,23,16,P.Gold)
   for j=1,10 do U.Frame(card,"Level"..j,10+(j-1)*20,140,16,9,if j<=level then P.Green else P.Dark) end
   btn(card,"Buy",if level==10 then "MAXIMIZADO" else "💎 "..C.UpgradeCosts[level+1],10,160,195,31,if level==10 then P.Panel else P.Green,function() send("upgrade",i) end)
  end
 elseif page=="Classes" then
  local c=modalWindow("⭐ Classes",900,550)
  U.Text(c,"SlotsTitle","Seus espaços",0,0,170,26,20)
  for i=1,4 do local id=state.EquippedSlots[i] or 0 local unlocked=i<=state.ClassSlots
   local b=btn(c,"Slot"..i,if not unlocked then "🔒 Espaço "..i.."\n💎 "..75*state.ClassSlots elseif id>0 then C.Classes[id].Name else "⭐ Espaço "..i.."\nVazio",8,38+(i-1)*77,157,66,if state.SelectedSlot==i then P.Blue else P.Card,function() if unlocked then send("slot",i) else send("unlockslot") end end) b.TextSize=16
  end
  classCard(c,selectedClass,190,5,317,277)
  btn(c,"EquipClass",if state.OwnedClasses[tostring(selectedClass)] then "Equipar" else "🔒 Obtenha em um giro",205,290,288,35,if state.OwnedClasses[tostring(selectedClass)] then P.Green else P.Card,function() send("class",selectedClass) end)
  U.Text(c,"Pity","Épico ou melhor em "..math.max(1,15-state.SpinCount).." giros",178,333,345,27,16,P.Gold)
  btn(c,"NormalSpin",if state.Spins>0 then "🎲 Girar • "..state.Spins.." grátis" else "🎲 Girar • 💎 10",190,370,317,38,P.Green,function() send("spin",0) end)
  btn(c,"LuckySpin","🍀 Giro sortudo • "..state.LuckySpins,190,417,317,38,P.Purple,function() send("spin",1) end)
  local list=U.Scroll(c,"Odds",530,0,335,464,12*67)
  for i,cl in C.Classes do local b=btn(list,"Preview"..i,cl.Name.."\n"..cl.Rarity.." • "..cl.Odds.."%",5,(i-1)*67,315,59,C.RarityColors[cl.Rarity]:Lerp(P.Panel,.6),function() selectedClass=i renderPage() end) b.TextSize=17 end
 elseif page=="Visuais" then
  local c=modalWindow("🎨 Visuais das ferramentas",930,570) local owned=0 for _,v in state.OwnedSkins do if v then owned+=1 end end
  U.Text(c,"Count",owned.." / "..#C.Skins.." desbloqueados",0,0,400,28,20)
  local list=U.Scroll(c,"SkinGrid",0,36,460,443,math.ceil(#C.Skins/3)*112)
  for i,skin in C.Skins do local has=state.OwnedSkins[tostring(i)] local x=((i-1)%3)*148 local y=math.floor((i-1)/3)*112
   local card=btn(list,"Skin"..i,"",x+3,y,139,103,if has then skin.Color:Lerp(P.Panel,.45) else P.Dark,function() selectedSkin=i renderPage() end)
   if has then U.ToolPreview(card,"Preview",previewTier,skin.Color,11,0,117,75) else U.Text(card,"Locked","🔒 ???",8,12,123,57,25) end
   U.Text(card,"Name",if has then skin.Name else "???",4,75,131,23,14,C.RarityColors[skin.Rarity])
  end
  local skin=C.Skins[selectedSkin] U.ToolPreview(c,"LargePreview",previewTier,skin.Color,476,0,405,310)
  U.Text(c,"SkinName",if state.OwnedSkins[tostring(selectedSkin)] then skin.Name else "🔒 "..skin.Name,476,304,405,37,27)
  U.Text(c,"Rarity",skin.Rarity,476,343,405,25,19,C.RarityColors[skin.Rarity])
  for i,item in C.Tools do btn(c,"ToolPreview"..i,item.Emoji,486+(i-1)*65,383,55,37,P.Card,function() previewTier=i renderPage() end) end
  btn(c,"EquipSkin",if state.Skin==selectedSkin then "✓ Equipado" else "Equipar",503,438,350,38,P.Green,function() send("skin",selectedSkin) end)
 elseif page=="Recompensas" then
  local c=modalWindow("🎁 Recompensas",900,540,P.Purple) U.Gradient(modal,Color3.fromRGB(180,103,238),Color3.fromRGB(92,42,164))
  btn(c,"DailyTab","📅 Diário",130,0,280,35,if rewardTab==1 then P.Green else P.Panel,function() rewardTab=1 renderPage() end)
  btn(c,"PlaytimeTab","⏱️ Tempo de jogo",432,0,280,35,if rewardTab==2 then P.Green else P.Panel,function() rewardTab=2 renderPage() end)
  if rewardTab==1 then
   local day=math.floor(os.time()/86400) local nextDay=if state.Daily==day then state.Streak else if state.Daily==day-1 then state.Streak%7+1 else 1
   for i,item in C.Daily do local x=((i-1)%4)*215 local y=51+math.floor((i-1)/4)*174 local card=U.Frame(c,"Day"..i,x,y,203,160,P.Card)
    U.Text(card,"Day","DIA "..i,8,9,187,26,18) U.Text(card,"Reward",item.Name,10,43,183,51,22)
    btn(card,"Claim",if state.Daily==day and i==state.Streak then "✓ Recebido" elseif i==nextDay and state.Daily~=day then "Resgatar" else "🔒",10,112,183,33,if i==nextDay then P.Green else P.Panel,function() if i==nextDay then send("daily") end end)
   end
  else
   for i,item in C.Rewards do local x=((i-1)%4)*215 local y=51+math.floor((i-1)/4)*174 local card=U.Frame(c,"Reward"..i,x,y,203,160,P.Card)
    U.Text(card,"Time",tostring(item.Seconds/60).." MINUTOS",8,8,187,26,18) U.Text(card,"Prize",item.Name,9,42,185,52,22)
    local claimed=state.Claims[tostring(i)] local ready=state.Playtime>=item.Seconds
    btn(card,"Claim",if claimed then "✓ Recebido" elseif ready then "Resgatar" else clock(item.Seconds-state.Playtime),10,112,183,33,if ready and not claimed then P.Green else P.Panel,function() send("reward",i) end)
   end
  end
  U.Text(c,"Note","Volte todos os dias para receber novos presentes!",8,407,850,35,17)
 elseif page=="Config." then
  local c=modalWindow("⚙️ Configurações",660,440)
  for i,item in {{"🔊 Efeitos sonoros",soundOn,function() soundOn=not soundOn end},{"🎵 Música",musicOn,function() musicOn=not musicOn musicPlayer.Volume=if musicOn then .12 else 0 end},{"✨ Partículas e brilhos",effectsOn,function() effectsOn=not effectsOn end},{"Vibração da polidora",polish.Enabled,function() polish:SetHaptics(not polish.Enabled) end}} do
   U.Text(c,"Setting"..i,item[1],15,(i-1)*66+8,400,40,23)
   btn(c,"Toggle"..i,if item[2] then "Ligado" else "Desligado",440,(i-1)*66+8,165,39,if item[2] then P.Green else P.Red,function() item[3]() renderPage() end)
  end
  U.Text(c,"Help","🖱️ Segure para esfregar • E para interagir\nCtrl libera o mouse • H volta à bancada\n🧴 Q ativa a cera quando equipada",18,278,590,77,17)
 elseif page=="Loja" or page=="Caixas" then
  marketView(page)
 elseif page=="Ferramentas" then
  local c=modalWindow("🔧 Minhas ferramentas",940,400)
  for i,item in C.Tools do
   local owned=state.OwnedTools[tostring(i)]==true local level=state.ToolLevels[tostring(i)] or 1 local equipped=state.Tool==i
   local card=U.Frame(c,"Tool"..i,(i-1)*150,0,142,300,P.Card) U.Gradient(card,item.Color:Lerp(P.Card,.68),P.Card) if equipped then U.Stroke(card,2,P.Gold) end
   U.ToolPreview(card,"Preview",i,if state.Skin==1 then item.Color else C.Skins[state.Skin].Color,3,4,136,122)
   U.Text(card,"Name",item.Emoji.." "..item.Name,5,129,132,45,15)
   U.Text(card,"Level",if owned then "Nv. "..level.." / 5" else "Área: "..C.Areas[item.Area].Name,5,176,132,22,13,if owned then P.Gold else P.Muted)
   U.Text(card,"Power",if owned then "Potência: "..C.Format(E.ToolPower({Tool=i,ToolLevels=state.ToolLevels})).." ✨" else "Base: "..C.Format(item.Power).." ✨",5,199,132,38,13)
   local equip=btn(card,"Equip",if equipped then "✓ Equipada" elseif owned then "Equipar" else "🔒 "..C.Areas[item.Area].Name,7,249,128,39,if equipped then P.Blue elseif owned then P.Green else P.Panel,function() if owned and state.Tool~=i then send("equiptool",i) end end) equip.TextSize=14
   setButtonEnabled(equip,owned and not equipped,if equipped then P.Blue else P.Green,if equipped then P.Blue else P.Panel)
  end
 elseif page=="Iniciar" then
  local c=modalWindow("🚀 Iniciar uma partida",550,433) U.Text(c,"Subtitle","Opções do grupo",8,0,502,35,23)
  U.Text(c,"Players","👥 Quantos jogadores?",8,52,502,31,20)
  for i=1,4 do btn(c,"Players"..i,tostring(i),37+(i-1)*116,95,95,47,if selectedCapacity==i then P.Green else P.Card,function() selectedCapacity=i renderPage() end) end
  btn(c,"Privacy",if friends then "🔒 Apenas amigos" else "🌎 Público",70,166,378,43,P.Blue,function() friends=not friends send("privacy",if friends then 1 else 0) renderPage() end)
  U.Text(c,"Resume",if state.Resume then "💾 Sua partida anterior será retomada." else "💎 Encontre o diamante e revele seu brilho!",15,229,488,42,18)
  btn(c,"Create",if state.Resume then "▶ Retomar" else "🚀 Começar",70,290,378,45,P.Green,function() closePage() send("host",selectedCapacity) end)
 elseif page=="Voltar" then
  local c=modalWindow("🏠 Voltar ao lobby?",500,287)
  U.Text(c,"Description","Seu progresso fica guardado. Você pode retomar a limpeza ao iniciar outra partida.",20,5,428,100,21)
  btn(c,"Cancel","Continuar",12,130,200,46,P.Card,closePage)
  btn(c,"Confirm","🏠 Voltar",245,130,205,46,P.Green,function() closePage() send("lobby") end)
 end
end
showPage=function(name)
 if cinematic or not state or state.Mode=="Travel" or state.Mode=="Arriving" then return end
 if page==name then closePage() return end
 refreshBuyDialog=nil page=name held=false overlay.Visible=true controlMode() renderPage()
 if UIS.PreferredInput==Enum.PreferredInput.Gamepad then task.defer(function() if modal then for _,v in modal:GetDescendants() do if v:IsA("TextButton") and v.Visible then GuiService.SelectedObject=v break end end end end) end
 if name=="Iniciar" then local opened=modal task.delay(20,function() if modal==opened then closePage() end end) end
end
local function marketDialog(offer)
 if cinematic or not state then return end
 local quote=Market.Quote(state,offer.Id)
 if not quote then return end
 local item=quote.Item
 storeToken=offer.Token
 page="Confirmar vitrine"
 overlay.Visible=true
 held=false
 controlMode()
 local c=modalWindow(item.Name,541,417,Color3.fromRGB(25,43,57))
 U.Text(c,"Benefit",item.Desc,12,1,485,52,20,item.Color)
 if quote.IsBox then
  for i,chance in item.Odds do
   local odds=tostring(chance):gsub("%.",",")
   U.Text(c,"Chance"..i,Market.Rarities[i].."   "..odds.."%",16+((i-1)%2)*245,62+math.floor((i-1)/2)*29,230,27,16)
  end
 else
  U.Text(c,"Duration","15 minutos adicionais. Se o impulso estiver ativo, o tempo soma ao restante.",12,70,485,70,18)
 end
 local enough=state.Gems>=offer.Price
 local after=math.max(0,state.Gems-offer.Price)
 U.Text(c,"Price",if offer.Price==0 then "Usar uma caixa grátis" else "Total   "..C.Format(offer.Price).." gemas",10,169,489,40,25,item.Color)
 local status=U.Text(c,"Balance",if enough then "Saldo após confirmar   "..C.Format(after).." gemas" else "Faltam "..C.Format(offer.Price-state.Gems).." gemas",10,213,489,45,17)
 btn(c,"Cancel","Voltar",12,277,196,43,P.Card,function() showPage(storeOrigin) end)
 local confirm
 confirm=btn(c,"Confirm",if enough then "Confirmar" else "Saldo insuficiente",224,277,271,43,if enough then item.Color else P.Card,function()
  if not enough or storePending then return end
  storePending=offer.Token
  confirm.Text="Confirmando…"
  send("marketConfirm",offer.Token)
  task.delay(6,function()
   if storePending~=offer.Token then return end
   storePending=nil
   if confirm.Parent then confirm.Text="Confirmar" status.Text="Sem resposta. Abra a oferta novamente." end
  end)
 end)
 if not enough then confirm.Active=false confirm.Selectable=false confirm.AutoButtonColor=false end
end

local function buyDialog(data)
 if cinematic then return end page="Compra" held=false overlay.Visible=true controlMode()
 local c=modalWindow(data.Name,452,360,Color3.fromRGB(244,244,237)) modal.Title.TextColor3=P.Dark modal.Title.UIStroke.Enabled=false modal.Title.TextSize=23
 local cost=U.Text(c,"Cost",if data.Cost==0 then "GRÁTIS" else "Preço: 💵 $"..C.Format(data.Cost),0,0,420,36,24,P.Green) cost.UIStroke.Enabled=false
 local balance=U.Text(c,"Balance","Seu saldo: 💵 $0",0,38,420,29,18,P.Dark) balance.UIStroke.Enabled=false
 local desc=U.Text(c,"Description",data.Desc or "",16,73,388,88,17,Color3.fromRGB(73,79,83)) desc.UIStroke.Enabled=false
 local warning=U.Text(c,"Warning","",10,165,400,45,16,P.Red) warning.UIStroke.Enabled=false
 btn(c,"Cancel","Cancelar",9,226,174,42,P.Red,closePage)
 local canBuy=false
 local buyButton=btn(c,"Buy","Comprar",201,226,210,42,P.Green,function() if canBuy then send("buy") closePage() end end)
 local function refresh(currentCash)
  local insufficient=not data.Disabled and currentCash<data.Cost
  canBuy=not data.Disabled and not insufficient
  balance.Text="Seu saldo: 💵 $"..C.Format(currentCash) balance.TextColor3=if insufficient then P.Red else P.Dark
  if data.Disabled then warning.Text="Este item não está disponível no momento." warning.TextColor3=Color3.fromRGB(105,107,110)
  elseif insufficient then warning.Text="Dinheiro insuficiente • faltam 💵 $"..C.Format(data.Cost-currentCash) warning.TextColor3=P.Red
  elseif data.Cost==0 then warning.Text="Este item é gratuito." warning.TextColor3=Color3.fromRGB(52,139,69)
  else warning.Text="" end
  buyButton.Text=if data.Disabled then "Indisponível" elseif insufficient then "Dinheiro insuficiente" elseif data.Cost==0 then "Construir grátis" else "Comprar"
  buyButton.TextSize=if insufficient then 14 else 17
  setButtonEnabled(buyButton,canBuy,P.Green,if insufficient then Color3.fromRGB(166,80,85) else P.Card)
 end
 refreshBuyDialog=refresh
 refresh(data.Cash or (state and state.Cash) or 0)
end
local handParts,handSpinParts={},{}
local handSpinCenter,handVisible
local handAngle,scrubWeight=0,0
local function rebuildTool()
 if viewModel then viewModel:Destroy() viewModel=nil end
 if inventoryPreview then inventoryPreview:Destroy() inventoryPreview=nil end
 table.clear(handParts) table.clear(handSpinParts)
 handSpinCenter,handVisible=nil,nil
 if not state then return end
 local item=C.Tools[state.Tool] or C.Tools[1] local accent=if state.Skin==1 then item.Color else C.Skins[state.Skin].Color
 viewModel=T.Build(state.Tool,accent,camera) viewModel.Name="HandPolisher" viewModel:ScaleTo(.54)
 local center=viewModel:GetAttribute("SpinCenter")
 if center then handSpinCenter=CFrame.new(center*viewModel:GetScale()) end
 local pivot=viewModel:GetPivot()
 for _,part in viewModel:GetDescendants() do
  if part:IsA("BasePart") then
   table.insert(handParts,part)
   if handSpinCenter and part:GetAttribute("SpinPad") then
    handSpinParts[part]=(pivot*handSpinCenter):ToObjectSpace(part.CFrame)
   end
  end
 end
 inventoryPreview=U.ToolPreview(inventory,"Preview",state.Tool,accent,0,0,62,60)
end
local activePopups,autoBatch=0,nil
local function emitPolish(data)
 local pos=data.Position
 if activePopups>=12 or (camera.CFrame.Position-pos).Magnitude>65 then return end
 local jackpot=data.Tag and string.find(data.Tag,"JACKPOT",1,true)
 local amount=data.Amount or 0
 local color=if jackpot then Color3.fromRGB(255,174,75) elseif data.Tag then Color3.fromRGB(126,240,255) else P.White
 local anchor=Instance.new("Part") anchor.Name="PolishEffect" anchor.Size=Vector3.new(.05,.05,.05)
 anchor.Transparency=1 anchor.Anchored=true anchor.CanCollide=false anchor.CanQuery=false anchor.CanTouch=false
 anchor.Position=pos anchor.Parent=workspace
 if amount>0 and not data.Machine then
  local emitter=Instance.new("ParticleEmitter")
  emitter.Texture="rbxasset://textures/particles/sparkles_main.dds"
  emitter.Color=ColorSequence.new(Color3.fromRGB(255,239,162),Color3.fromRGB(150,236,255))
  emitter.Lifetime=NumberRange.new(.25,.55) emitter.Speed=NumberRange.new(1,4) emitter.Rate=0
  emitter.SpreadAngle=Vector2.new(90,90) emitter.Size=NumberSequence.new(.18,0)
  emitter.Parent=anchor emitter:Emit(if data.Tag then 11 else 4)
 end
 local width=if jackpot then 300 else 236
 local bill=Instance.new("BillboardGui") bill.Size=UDim2.fromOffset(width,70) bill.MaxDistance=65
 bill.StudsOffsetWorldSpace=Vector3.new(math.random(-15,15)/10,1,0) bill.Parent=anchor
 local value=if amount>0 then "+"..C.Format(amount).." ✨" else ""
 local caption=if data.Tag and value~="" then data.Tag.."\n"..value else data.Tag or value
 U.Text(bill,"Number",caption,0,0,width,70,if jackpot then 28 elseif data.Tag then 21 else 26,color)
 Tween:Create(bill,TweenInfo.new(.8),{StudsOffsetWorldSpace=bill.StudsOffsetWorldSpace+Vector3.new(0,2,0)}):Play()
 activePopups+=1
 Debris:AddItem(anchor,.86)
 task.delay(.86,function() activePopups-=1 end)
end
local function pop(data)
 if held and not data.Machine and not page and not cinematic and state and state.Mode=="Workshop" and typeof(data.Position)=="Vector3" then polish:Contact(state.Tool) end
 if not effectsOn or cinematic or not state or state.Mode~="Workshop" or typeof(data.Position)~="Vector3" then return end
 if not data.Machine then emitPolish(data) return end
 if autoBatch and autoBatch.Plot==state.Plot then autoBatch.Amount+=data.Amount return end
 local batch={Machine=true,Position=data.Position,Amount=data.Amount,Plot=state.Plot}
 autoBatch=batch
 task.delay(.18,function()
  if autoBatch~=batch then return end
  autoBatch=nil
  if effectsOn and not cinematic and state.Mode=="Workshop" and state.Plot==batch.Plot then emitPolish(batch) end
 end)
end
local cinemaBars=U.Frame(root,"Cinema",0,0,1280,720) cinemaBars.BackgroundTransparency=1 cinemaBars.Visible=false cinemaBars.ZIndex=30
local topBar=U.Frame(cinemaBars,"Top",0,0,1280,75,P.Dark) topBar.ZIndex=30
local cinemaHeading=U.Text(topBar,"Chapter","",180,0,920,75,24) cinemaHeading.ZIndex=31
local lower=U.Frame(cinemaBars,"Bottom",0,563,1280,157,P.Dark) lower.ZIndex=30
local dialogue=U.Text(lower,"Dialogue","",130,20,1020,80,27) dialogue.ZIndex=31
local openingPreparing=false
local endingSkip,cinemaTween,preparingSkip
local function endCinema(unlockWorkshop)
 cinemaId+=1
 cinematic=false
 openingPreparing=false
 preparingSkip.Visible=false
 endingSkip=nil
 if cinemaTween then cinemaTween:Cancel() cinemaTween=nil end
 cinemaBars.Visible=false
 travelOverlay.Visible=state~=nil and (state.Mode=="Travel" or state.Mode=="Arriving")
 local activeCamera=workspace.CurrentCamera
 if activeCamera then
  local character=player.Character
  local subject=character and character:FindFirstChildOfClass("Humanoid")
  if subject then activeCamera.CameraSubject=subject end
  activeCamera.CameraType=Enum.CameraType.Custom
 end
 if unlockWorkshop then send("introDone") end
 if state then controlMode() end
end

local skip=btn(lower,"Skip","Pular ⏩",1110,104,140,35,P.Card,function()
 if endingSkip then endingSkip() else endCinema(true) end
end)
skip.ZIndex=32
preparingSkip=btn(travelOverlay,"SkipOpening","Pular abertura ⏩",522,421,236,48,P.Card,function() endCinema(true) end)
preparingSkip.ZIndex=42
preparingSkip.Visible=false

local function startStory()
 if cinematic then endCinema(false) end
 closePage()
 cinemaId+=1
 local token=cinemaId
 cinematic=true
 openingPreparing=true
 travelStatus.Text="💎 Preparando a abertura…"
 travelOverlay.Visible=true
 preparingSkip.Visible=true
 cinemaBars.Visible=false
 cinemaHeading.Text="💎 O Diamante na Lama"
 dialogue.Text=""
 if state then controlMode() end
 task.spawn(function()
  Opening.Run(player,effectsOn,function(text,title)
   if token~=cinemaId then return end
   openingPreparing=false
   travelOverlay.Visible=false
   dialogue.Text=text
   cinemaHeading.Text=title
   cinemaBars.Visible=true
  end,function()
   return token==cinemaId
  end,function()
   if soundOn then splashAudio.TimePosition=0 splashAudio:Play() end
  end)
  if token==cinemaId then endCinema(true) end
 end)
end

local function cutscene(data)
 if cinematic then endCinema(false) end
 closePage()
 cinemaId+=1
 local token=cinemaId
 cinematic=true
 cinemaBars.Visible=true
 cinemaHeading.Text="Da oficina ao museu"
 controlMode()
 local function showSummary()
  if token~=cinemaId then return end
  endCinema(false)
  page="Concluído" overlay.Visible=true controlMode()
  local c=modalWindow("💎 DIAMANTE IMPECÁVEL!",624,415)
  U.Text(c,"Caption","Sua joia está exposta no Museu dos Diamantes.",20,4,552,37,21,P.White)
  U.Text(c,"Credits",if data.Credits then "Polido por "..data.Credits else "",20,46,552,44,20,P.Gold)
  local stats={
   {"Tempo",clock(data.Elapsed or 0)},
   {"Limpezas manuais",C.Format(data.ManualCleans or 0)},
   {"Máquinas compradas",C.Format(data.Machines or 0)},
   {"Prêmio","💎 "..C.Format(data.Gems or 100)},
  }
  for i,stat in stats do
   local x=16+((i-1)%2)*284
   local y=106+math.floor((i-1)/2)*69
   local card=U.Frame(c,"Stat"..i,x,y,276,60,P.Card)
   U.Text(card,"Label",stat[1],8,3,260,22,16)
   U.Text(card,"Value",stat[2],8,24,260,32,24,if i==4 then P.Gold else P.White)
  end
  btn(c,"Return","🏠 Voltar ao lobby",100,257,392,47,P.Green,function() closePage() send("lobby") end)
 end
 endingSkip=showSummary
 local scenes={}
 if data.Diamond then
  table.insert(scenes,{From=data.Diamond+Vector3.new(9,2.5,11),To=data.Diamond,Text="💎 A última camada saiu. O diamante está impecável!",Seconds=3.5})
 end
 if data.Truck then
  table.insert(scenes,{From=data.Truck+Vector3.new(15,4.5,-9),To=data.Truck+Vector3.new(0,1,0),Text="O caminhão do Museu veio buscar a joia.",Seconds=3.5})
 end
 if data.Pedestal then
  table.insert(scenes,{From=data.Pedestal+Vector3.new(8,5.4,-14),To=data.Pedestal+Vector3.new(0,3.5,0),Text="Uma peça única no Museu dos Diamantes.",Seconds=4})
 end
 if data.Plaque then
  table.insert(scenes,{From=data.Plaque+Vector3.new(2,1.8,-8),To=data.Plaque,Text="Polido por "..(data.Credits or "sua equipe"),Seconds=3})
 end
 task.spawn(function()
  for _,s in scenes do
   if token~=cinemaId then return end
   dialogue.Text=s.Text
   camera.CameraType=Enum.CameraType.Scriptable
   camera.Focus=CFrame.new(s.To)
   camera.CFrame=CFrame.lookAt(s.From,s.To)
   cinemaTween=Tween:Create(camera,TweenInfo.new(s.Seconds,Enum.EasingStyle.Sine),{CFrame=CFrame.lookAt(s.From+Vector3.new(-1.5,.35,.6),s.To)})
   cinemaTween:Play()
   cinemaTween.Completed:Wait()
  end
  showSummary()
 end)
end
local function revealBox(data)
 closePage() page="Abrindo" overlay.Visible=true controlMode() local c=modalWindow("🎁 Abrindo caixa…",800,360)
 local strip=U.Frame(c,"Strip",0,12,768,188,P.Dark) strip.ClipsDescendants=true
 local pointer=U.Text(c,"Pointer","▼",356,-9,56,48,35,P.Gold) pointer.ZIndex=15
 local finish=false local function result()
  if finish then return end finish=true if page~="Abrindo" then return end
  local skin=C.Skins[data.Skin] modal.Title.Text="🎨 "..skin.Name strip:ClearAllChildren() U.ToolPreview(strip,"Result",4,skin.Color,244,-10,280,200)
  U.Text(c,"Rarity",skin.Rarity..(if data.Duplicate then " • Repetido: +5 💎" else " • NOVO!"),6,204,756,30,21,C.RarityColors[skin.Rarity])
  btn(c,"Equip","Equipar",97,248,255,42,P.Green,function() send("skin",data.Skin) closePage() end) btn(c,"Next","Continuar",410,248,255,42,P.Purple,closePage)
 end
 btn(c,"SkipRoll","Pular ⏩",577,248,165,42,P.Purple,result)
 task.spawn(function()
  for k=1,17 do if finish or page~="Abrindo" then return end strip:ClearAllChildren()
   for j=1,5 do local id=math.random(2,#C.Skins) local skin=C.Skins[id] local cell=U.Frame(strip,"Cell"..j,(j-1)*158-10,8,147,169,skin.Color:Lerp(P.Dark,.6)) U.ToolPreview(cell,"Tool",4,skin.Color,2,-2,143,139) U.Text(cell,"Rarity",skin.Rarity,3,135,141,27,13,C.RarityColors[skin.Rarity]) end
   task.wait(.045+k*.006)
  end result()
 end)
end
update=function(d)
 local old=state state=d
 if old and countOwned(old)<countOwned(d) then celebrate() end
 travelOverlay.Visible=openingPreparing or d.Mode=="Travel" or d.Mode=="Arriving"
 travelStatus.Text=if openingPreparing then "💎 Preparando a abertura…" else d.TravelMessage or "💎 Carregando a oficina…"
 local touch=UIS.PreferredInput==Enum.PreferredInput.Touch
 hud.Position=UDim2.fromOffset(18,if touch then 440 else 579)
 nextStep.Position=UDim2.fromOffset(18,if touch then 562 else 537)
 boosts.Position=UDim2.fromOffset(18,if touch then 278 else 281)
 lobbyGems.Position=UDim2.fromOffset(if touch then 250 else 23,if touch then 650 else 633)
 clean.Position=UDim2.fromOffset(1088,if touch then 440 else 478)
 wax.Position=UDim2.fromOffset(1088,if touch then 360 else 566)
 music.Position=UDim2.fromOffset(1213,if touch then 310 else 623)
 hint.Text=if d.Mode~="Workshop" then (if touch then "Toque para interagir com os balcões" else "E • interagir com os balcões") elseif touch then "🧽 Segure para limpar • Toque para interagir" else "Ctrl • liberar o mouse"
 hint.TextSize=if touch then 11 else 14
 for i,b in navButtons do b.Visible=d.Mode~="Workshop" or i==2 b.Position=UDim2.fromOffset(8,if d.Mode=="Workshop" then 0 else (i-1)*65) end
 cash.Text="💵 $"..C.Format(d.Cash) shine.Text="✨ "..C.Format(d.Shine) lobbyGems.Text="💎 "..C.Format(d.Gems).." gemas"
 stepTarget=computeNextStep(d)
 if stepTarget then nextStep.Text="➡ "..stepTarget.Name.." • $"..C.Format(stepTarget.Cost) nextStep.BackgroundColor3=if d.Cash>=stepTarget.Cost then P.Green else P.Blue else nextStep.Text="🏆 Tudo comprado!" nextStep.BackgroundColor3=P.Purple end
 local tool=C.Tools[d.Tool] or C.Tools[1] local level=d.ToolLevels[tostring(d.Tool)] or d.ToolLevel or 1 toolName.Text=tool.Emoji.." "..tool.Name toolLevel.Text="Nv. "..level
 if not old or old.Tool~=d.Tool or old.Skin~=d.Skin then rebuildTool() end
 for _,item in boostLabels do
  local remaining=math.max(0,(d.Boosts[item.Key] or 0)-os.time())
  item.Status.Text=if remaining>0 then "⏱ "..clock(remaining).." • ativo" else "15 min • ver na loja"
  item.Status.TextColor3=if remaining>0 then Color3.fromRGB(170,246,195) else P.Muted
 end
 queue.Visible=d.Mode=="Queue" and not cinematic
 if d.Queue then
  local info=d.Queue
  queueText.Text=if info.Waiting then "Aguardando uma oficina" elseif info.ReadyAt>0 then tostring(info.Count).."/"..info.Capacity.."  •  Começa em "..math.max(0,math.ceil(info.ReadyAt-workspace:GetServerTimeNow())).."s" else tostring(info.Count).."/"..info.Capacity.."  •  Aguardando"
  for i,slot in queueDots do
   slot.Visible=i<=info.Capacity
   slot.BackgroundColor3=if i<=info.Count then lobbyTrim else Color3.fromRGB(64,83,93)
  end
  queueStart.Visible=info.Host==player.UserId and not info.Waiting
 end
 queues.Visible=d.Mode=="Lobby" and #d.Queues>0 if queues.Visible then queues:ClearAllChildren() U.Text(queues,"Title","👥 Partidas abertas",8,6,239,32,21) for i,q in d.Queues do if i<=4 then btn(queues,"Join"..i,q.Host.." • "..q.Count.."/"..q.Capacity..(if q.Friends then " 🔒" else " 🌎"),10,45+(i-1)*49,235,41,P.Green,function() send("joinqueue",q.UserId) end).TextSize=15 end end end
 if old and old.Mode~=d.Mode then if d.Mode~="Workshop" then endCinema(false) end closePage() end
 local signature=tostring(d.Gems)..":"..d.Spins..":"..d.LuckySpins..":"..d.Skin..":"..d.ClassSlots..":"..d.SelectedSlot..":"..d.Boxes..":"..d.PremiumBoxes..":"..d.SpinCount..":"..d.Daily..":"..table.concat(d.Upgrades,",")..":"..table.concat(d.EquippedSlots,",")
 if page=="Ferramentas" then
  local owned,levels={},{} for i in C.Tools do owned[i]=if d.OwnedTools[tostring(i)] then "1" else "0" levels[i]=tostring(d.ToolLevels[tostring(i)] or 0) end
  signature..=":"..d.Tool..":"..(d.ToolLevel or 1)..":"..table.concat(owned,",")..":"..table.concat(levels,",")
 end
 if page and page~="Compra" and page~="Confirmar vitrine" and page~="Concluído" and page~="Abrindo" and page~="Girando" and signature~=menuSignature then menuSignature=signature renderPage() end
 refreshBoostOffers()
 if page=="Compra" and refreshBuyDialog then refreshBuyDialog(d.Cash) end
 if page=="Recompensas" and rewardTab==2 and content then for i,item in C.Rewards do local card=content:FindFirstChild("Reward"..i) if card then card.Claim.Text=if d.Claims[tostring(i)] then "✓ Recebido" elseif d.Playtime>=item.Seconds then "Resgatar" else clock(item.Seconds-d.Playtime) end end end
 controlMode()
 if d.Mode=="Workshop" and d.OpeningId and d.OpeningId~=lastOpeningId then
  lastOpeningId=d.OpeningId
  startStory()
 end
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
 local activeCamera=workspace.CurrentCamera
 if not activeCamera or activeCamera==camera then return end
 viewportChanged:Disconnect()
 camera=activeCamera
 viewportChanged=camera:GetPropertyChangedSignal("ViewportSize"):Connect(resize)
 resize()
 if state then rebuildTool() end
end)
State.OnClientEvent:Connect(update)
Effect.OnClientEvent:Connect(function(kind,data)
 if kind=="toast" then notify(data.Text,data.Kind)
 elseif kind=="menu" then showPage(data.Page)
 elseif kind=="buy" then buyDialog(data)
 elseif kind=="marketQuote" then
  if page=="Loja" or page=="Caixas" then marketDialog(data) end
 elseif kind=="marketResult" then
  if storePending==data.Token then storePending=nil end
  if page=="Confirmar vitrine" and storeToken==data.Token then showPage(storeOrigin) end
  if not data.IsBox or not data.Ok then notify(data.Text,if data.Ok then "success" else "error") end
 elseif kind=="hit" then pop(data)
 elseif kind=="ending" then cutscene(data)
 elseif kind=="complete" then notify("💎 Perfeito! O museu está ligando…","success")
 elseif kind=="wax" then notify("🧴 Cera ativada! +30% por 10 segundos.")
 elseif kind=="box" then revealBox(data)
 elseif kind=="roll" then
  closePage() page="Girando" overlay.Visible=true controlMode() local c=modalWindow("🎲 Girando sua classe…",560,377)
  task.spawn(function() for i=1,12 do if page~="Girando" then return end c:ClearAllChildren() classCard(c,if i==12 then data.Class else math.random(1,12),57,0,414,259) task.wait(.07+i*.008) end
   selectedClass=data.Class if modal then modal.Title.Text="⭐ "..C.Classes[data.Class].Name btn(c,"Continue","Continuar",130,263,268,35,P.Green,function() closePage() showPage("Classes") end) end
  end)
 end
end)
controls.Clean.Pressed:Connect(function() if not page and not cinematic then held=true end end) controls.Clean.Released:Connect(function() held=false polish:Stop() end)
controls.UnlockCursor.Pressed:Connect(function() if cinematic then return end if page then closePage() else cursor=not cursor held=false controlMode() end end)
controls.Shop.Pressed:Connect(function() showPage("Loja") end) controls.Home.Pressed:Connect(function() if not cinematic then send("home") end end) controls.Wax.Pressed:Connect(function() if not cinematic then send("wax") end end)
local cleaningRaycast=RaycastParams.new()
cleaningRaycast.FilterType=Enum.RaycastFilterType.Exclude
Run.RenderStepped:Connect(function(dt)
 if not state then return end
 if cursor or page or cinematic or state.Mode~="Workshop" then UIS.MouseBehavior=Enum.MouseBehavior.Default end
 local now=os.clock()
 local inGame=state.Mode=="Workshop"
 local world=workspace:FindFirstChild("DiamondWorld")
 local plots=world and world:FindFirstChild("Plots")
 local plot=plots and inGame and state.Plot and plots:FindFirstChild(state.Plot) or nil
 if viewModel then
  local visible=inGame and not page and not cinematic and not cursor
  if visible~=handVisible then
   handVisible=visible
   for _,part in handParts do part.LocalTransparencyModifier=if visible then 0 else 1 end
  end
  scrubWeight+=((if held and visible then 1 else 0)-scrubWeight)*(1-math.exp(-13*dt))
  if visible then
   handAngle=(handAngle+dt*28*scrubWeight)%(2*math.pi)
   local pose=polish:Pose(now,dt,state.Tool,held)
   local frame=camera.CFrame*pose*CFrame.new(1.11,-1.08,-2.25)*CFrame.Angles(if state.Tool<=2 then .5 else .1,0,-.10)
   viewModel:PivotTo(frame)
   if handSpinCenter then
    local turn=frame*handSpinCenter*CFrame.Angles(0,0,handAngle)
    for part,offset in handSpinParts do part.CFrame=turn*offset end
   end
  end
 end
 if held and not page and not cinematic and inGame and plot and now-lastHit>.15 then
  local point=controls.Aim:GetState()
  local ray
  if cursor and typeof(point)=="Vector2" then
   ray=camera:ViewportPointToRay(point.X,point.Y)
  else
   ray=camera:ViewportPointToRay(camera.ViewportSize.X/2,camera.ViewportSize.Y/2)
  end
  cleaningRaycast.FilterDescendantsInstances=if player.Character then {player.Character} else {}
  local hit=workspace:Raycast(ray.Origin,ray.Direction*(state.CleanRange or 24),cleaningRaycast)
  local diamond=plot:FindFirstChild("Diamond")
  if hit and (hit.Instance==plot:FindFirstChild("DiamondTarget") or (diamond and hit.Instance:IsDescendantOf(diamond))) then
   local index=plot:GetAttribute("Index")
   if index then lastHit=now Action:FireServer("clean",index,hit.Position) end
  end
 end
 WorkshopVisuals.Render(plot,state,now,effectsOn)
end)
task.spawn(function() while not state do send("sync") task.wait(1) end end)

]====]
s.RunContext=Enum.RunContext.Client
end
do
local s=ensure("ServerScriptService.DiamondServer","Script")
s.Enabled=false
s.Source=[====[
require(script.Parent.DiamondService).Start()

]====]
end
local RS=game:GetService("ReplicatedStorage")
local root=RS:FindFirstChild("DiamondGame") or Instance.new("Folder") root.Name="DiamondGame" root.Parent=RS
for _,n in {"Action","State","Effect"} do if not root:FindFirstChild(n) then local r=Instance.new("RemoteEvent") r.Name=n r.Parent=root end end
local oldMusic=root:FindFirstChild("LobbyMusic") if oldMusic then oldMusic:Destroy() end
local music=Instance.new("AudioPlayer") music.Name="LobbyMusic" music.Asset="rbxassetid://9045322793" music.Looping=true music.Volume=.12 music.Parent=root
local inputs=RS:FindFirstChild("Inputs") or Instance.new("Folder") inputs.Name="Inputs" inputs.Parent=RS
if inputs:FindFirstChild("DiamondControls") then inputs.DiamondControls:Destroy() end
local ctx=Instance.new("InputContext") ctx.Name="DiamondControls" ctx.Priority=1000 ctx.Sink=false ctx.Parent=inputs
local function action(name,kind,keys)
 local a=Instance.new("InputAction") a.Name=name a.Type=kind a.Parent=ctx
 for i,key in keys do local b=Instance.new("InputBinding") b.Name="Binding"..i b.KeyCode=key b.Parent=a end return a
end
action("Clean",Enum.InputActionType.Bool,{Enum.KeyCode.MouseLeftButton,Enum.KeyCode.ButtonR2})
local touch=Instance.new("InputBinding") touch.Name="TouchButton" touch.Parent=ctx.Clean
action("UnlockCursor",Enum.InputActionType.Bool,{Enum.KeyCode.LeftControl,Enum.KeyCode.ButtonSelect})
action("Shop",Enum.InputActionType.Bool,{Enum.KeyCode.B,Enum.KeyCode.ButtonY})
action("Home",Enum.InputActionType.Bool,{Enum.KeyCode.H,Enum.KeyCode.DPadDown})
action("Wax",Enum.InputActionType.Bool,{Enum.KeyCode.Q,Enum.KeyCode.ButtonX})
action("Aim",Enum.InputActionType.ViewportPosition,{Enum.KeyCode.MousePosition})
if workspace:FindFirstChild("DiamondWorld") then workspace.DiamondWorld:Destroy() end
local world=Instance.new("Model") world.Name="DiamondWorld" world.Parent=workspace
local plots=Instance.new("Folder") plots.Name="Plots" plots.Parent=world
local W=require(root.WorldFactory)
local old=workspace:FindFirstChild("Baseplate") if old then old.Transparency=1 old.CanCollide=false for _,child in old:GetChildren() do if child:IsA("Texture") or child:IsA("Decal") then child:Destroy() end end end
local spawn=workspace:FindFirstChildOfClass("SpawnLocation") if spawn then spawn:Destroy() end
W.Part(world,"Landscape",Vector3.new(1400,2,700),CFrame.new(200,-36,0),Color3.fromRGB(86,147,83),Enum.Material.Grass)
W.Part(world,"LobbyGround",Vector3.new(420,2,360),CFrame.new(-220,-1.2,80),Color3.fromRGB(86,147,83),Enum.Material.Grass)
require(root.LobbyFactory).Build(world)
W.BuildPlot(1)
require(root.MuseumFactory).Build(world)
local V=Vector3.new
local sp=game:GetService("StarterPlayer") sp.CameraMode=Enum.CameraMode.Classic sp.CameraMinZoomDistance=.5 sp.CameraMaxZoomDistance=22
game:GetService("StarterGui").ScreenOrientation=Enum.ScreenOrientation.LandscapeSensor
local light=game:GetService("Lighting") light.ClockTime=13.8 light.Brightness=2.5 light.Ambient=Color3.fromRGB(143,147,155) light.OutdoorAmbient=Color3.fromRGB(154,172,179)
for _,v in light:GetChildren() do if v:IsA("Atmosphere") or v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect") then v:Destroy() end end
local at=Instance.new("Atmosphere") at.Density=.18 at.Offset=.2 at.Color=Color3.fromRGB(212,235,251) at.Parent=light
local bloom=Instance.new("BloomEffect") bloom.Intensity=.13 bloom.Size=18 bloom.Threshold=1.5 bloom.Parent=light
require(root.ArtLibrary).Lighting()
workspace.CurrentCamera.CFrame=CFrame.lookAt(V(-215,25,175),V(-220,6,40))
print("Diamond world installed")

game.ServerScriptService.DiamondServer.Enabled=true
game.ReplicatedStorage.DiamondGame.DiamondClient.Enabled=true
print("DIAMANTE instalado. Pressione Play para jogar.")