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
