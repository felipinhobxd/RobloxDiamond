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
