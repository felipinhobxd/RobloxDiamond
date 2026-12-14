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
return "Diamond world installed"
