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
