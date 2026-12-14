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
