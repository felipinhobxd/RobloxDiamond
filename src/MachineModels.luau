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
