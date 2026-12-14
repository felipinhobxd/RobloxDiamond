local root=game:GetService("ReplicatedStorage"):FindFirstChild("DiamondGame")
local world=workspace:FindFirstChild("DiamondWorld")
assert(root and world and world:FindFirstChild("Plots"),"Abra a Oficina do Diamante no modo de edição.")
local history=game:GetService("ChangeHistoryService")
local function normalized(name)
 return string.lower(string.gsub(name,"[^%w]",""))
end

local staging=game:GetService("ServerStorage"):FindFirstChild("BlenderImports")
local function sourceRoot(part)
 local ancestor=part
 while ancestor.Parent and ancestor.Parent~=workspace and ancestor.Parent~=staging do ancestor=ancestor.Parent end
 return ancestor
end
local imported={}
local function indexParts(container)
 for _,part in container:GetDescendants() do
  if not part:IsA("MeshPart") or part:IsDescendantOf(world) then continue end
  local name=normalized(part.Name)
  imported[name]=part
  imported[string.gsub(name,"mesh$","")]=part
  imported[string.gsub(name,"node$","")]=part
 end
end
if staging then indexParts(staging) end
indexParts(workspace)

local editable={}
local pending={}
local previous=root:FindFirstChild("ArtTemplates")
for key,asset in manifest.assets do
 local matches={}
 for _,piece in asset.parts do
  local found=imported[normalized(piece.mesh)]
  if found then matches[piece.mesh]=found end
 end
 local complete=true
 for _,piece in asset.parts do if not matches[piece.mesh] then complete=false break end end
 if complete then editable[key]=matches
 elseif not previous or not previous:FindFirstChild(key) then table.insert(pending,key) end
end
assert(next(editable),"Nenhum modelo completo encontrado. Importe o arquivo GLB no Workspace.")
table.sort(pending)
for name,entry in sources do
 local valid,err=loadstring(entry.Source,name)
 assert(valid,err)
end

-- The Studio importer may bake a half turn into the mesh vertices. Determine
-- its sign from asymmetric part positions within each imported assembly.
local scores={}
for key,matches in editable do
 local references={}
 for _,piece in manifest.assets[key].parts do
  local part=matches[piece.mesh]
  local assembly=sourceRoot(part)
  local center=Vector3.new(table.unpack(piece.center))
  local reference=references[assembly]
  if reference then
   local intended=center-reference.center
   local actual=part.Position-reference.position
   local dot=intended.X*actual.X+intended.Z*actual.Z
   scores[assembly]=(scores[assembly] or 0)+dot
  else
   references[assembly]={center=center,position=part.Position}
  end
 end
end

local metal={Steel=true,Copper=true,Ink=true,Slate=true,Ivory=true,Petrol=true,Indigo=true,Amber=true}
local library=if previous then previous:Clone() else Instance.new("Folder")
library.Name="ArtTemplates"
local handles={}
local orientations={}
local modelCount,partCount=0,0
for key,asset in manifest.assets do
 local matches=editable[key]
 if not matches then continue end
 local model=Instance.new("Model")
 model.Name=key
 model.WorldPivot=CFrame.identity
 model:SetAttribute("ArtName",asset.name)
 if asset.spin then model:SetAttribute("SpinCenter",Vector3.new(table.unpack(asset.spin))) end
 for _,piece in asset.parts do
  local original=matches[piece.mesh]
  local source=sourceRoot(original)
  local yaw=if (scores[source] or 0)<-.001 then math.pi else 0
  orientations[piece.mesh]=yaw
  local part=original:Clone()
  part:ClearAllChildren()
  part.Name=piece.mesh
  part.PivotOffset=CFrame.identity
  part.Size=Vector3.new(table.unpack(piece.size))
  part.CFrame=CFrame.new(table.unpack(piece.center))*CFrame.Angles(0,yaw,0)
  part.Color=Color3.fromRGB(table.unpack(manifest.palette[piece.color]))
  part.TextureID=""
  part.Anchored=true part.CanCollide=false part.CanQuery=false part.CanTouch=false
  part.DoubleSided=false
  local emissive=string.match(piece.color,"^Light")~=nil
  local crystal=string.match(piece.color,"^Crystal")~=nil
  local glass=piece.color=="Glass"
  part.Material=if glass then Enum.Material.Glass elseif emissive then Enum.Material.Neon
   elseif metal[piece.color] then Enum.Material.Metal elseif piece.color=="Oak" or piece.color=="Walnut" then Enum.Material.Wood
   elseif piece.color=="Linen" then Enum.Material.Fabric elseif piece.color=="Rubber" then Enum.Material.Rubber
   elseif string.match(piece.color,"^Stone") then Enum.Material.Slate else Enum.Material.SmoothPlastic
  part.Transparency=if glass then .69 else 0
  part.Reflectance=if crystal then .19 else 0
  part.CastShadow=not (glass or emissive)
  part:SetAttribute("OriginalColor",part.Color)
  part:SetAttribute("OriginalTransparency",part.Transparency)
  part:SetAttribute("ArtColor",piece.color)
  part:SetAttribute("ArtGroup",piece.group)
  part:SetAttribute("ArtEmissive",emissive)
  part:SetAttribute("ArtOrientation",yaw)
  part.Parent=model
  partCount+=1
  if source.Parent==workspace then handles[source]=true end
 end
 local prior=library:FindFirstChild(key)
 if prior then prior:Destroy() end
 model.Parent=library
 modelCount+=1
end

history:SetWaypoint("Antes de aplicar as malhas do Blender")
if previous then previous:Destroy() end
library.Parent=root
for name,entry in sources do
 local parent=if entry.Service=="ReplicatedStorage" then root else game:GetService(entry.Service)
 local target=parent:FindFirstChild(name) or Instance.new("ModuleScript")
 target.Name=name
 target.Source=entry.Source
 target.Parent=parent
end

-- Require a fresh instance in Edit because Studio can cache an older source there.
local live=root.ArtLibrary
local editModule=live:Clone()
editModule.Name="ArtLibraryInstallOnce"
editModule.Parent=root
local art=require(editModule)
for _,plot in world.Plots:GetChildren() do
 local entry=plot:FindFirstChild("Entry")
 if entry then art.Plot(plot,entry.Position-Vector3.new(0,.4,25)) end
end
if world:FindFirstChild("Museum") then art.Museum(world.Museum) end
art.Lighting()
editModule:Destroy()

for _,part in world:GetDescendants() do
 if not part:IsA("MeshPart") or not part:GetAttribute("ArtColor") then continue end
 local yaw=orientations[part.Name]
 if yaw==nil then continue end
 local delta=yaw-(part:GetAttribute("ArtOrientation") or 0)
 if math.abs(delta)>.001 then
  part.CFrame*=CFrame.Angles(0,delta,0)
  local hub=part:GetAttribute("HubOrigin")
  if hub then part:SetAttribute("HubOffset",hub:ToObjectSpace(part.CFrame)) end
 end
 part:SetAttribute("ArtOrientation",yaw)
end

staging=staging or Instance.new("Folder")
staging.Name="BlenderImports"
staging.Parent=game:GetService("ServerStorage")
for original in handles do original.Parent=staging end
history:SetWaypoint("Modelos Blender na Oficina do Diamante")
return {installed=modelCount,total=#library:GetChildren(),meshes=partCount,pending=pending,plots=#world.Plots:GetChildren()}
