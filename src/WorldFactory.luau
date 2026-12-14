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

