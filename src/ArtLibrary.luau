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
