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
