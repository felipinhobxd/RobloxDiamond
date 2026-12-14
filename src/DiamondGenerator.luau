local G={Attributes={Radius=4.3}}
function G.OnGenerate(params,container)
 local radius=params.Attributes.Radius
 local facet=0
 local rng=Random.new(42)
 local function triangle(a,b,c,color,dirty)
  local ab,ac,bc=b-a,c-a,c-b
  if ab.Magnitude>ac.Magnitude and ab.Magnitude>bc.Magnitude then c,a=a,c
  elseif ac.Magnitude>bc.Magnitude then a,b=b,a end
  ab,ac,bc=b-a,c-a,c-b
  local right=ac:Cross(ab).Unit
  local up=bc:Cross(right).Unit
  local back=bc.Unit
  local height=math.abs(ab:Dot(up))
  for _,v in { { (a+b)/2,right,up,back,math.abs(ab:Dot(back)) },{(a+c)/2,-right,up,-back,math.abs(ac:Dot(back))} } do
   local p=Instance.new("WedgePart")
   p.Name=if dirty then "DirtFacet" else "CrystalFacet"
   p.Size=Vector3.new(if dirty then 0.09 else 0.05,height,v[5])
   p.CFrame=CFrame.fromMatrix(v[1],v[2],v[3],v[4])
   p.Color=color p.Anchored=true p.CanCollide=false p.CastShadow=not dirty
   p.Material=if dirty then Enum.Material.Slate else Enum.Material.Glass
   p.Transparency=if dirty then 0 else 1 p.Reflectance=if dirty then 0 else 0.16
   p:SetAttribute("Facet",facet) p:SetAttribute("Dirt",dirty)
   p.Parent=container
  end
 end
 local core=Instance.new("Part")
 core.Name="DiamondCore" core.Shape=Enum.PartType.Ball core.Size=Vector3.new(radius*.85,radius*.85,radius*.85)
 core.CFrame=CFrame.new(0,-.4,0) core.Color=Color3.fromRGB(115,232,255) core.Material=Enum.Material.Neon
 core.Transparency=1 core.Anchored=true core.CanCollide=false core.CanQuery=false core.CastShadow=false
 core:SetAttribute("CoreGlow",true) core.Parent=container
 local aura=Instance.new("PointLight")
 aura.Name="AuraLight" aura.Color=Color3.fromRGB(130,235,255) aura.Range=20 aura.Brightness=0 aura.Parent=core
 local spark=Instance.new("ParticleEmitter")
 spark.Name="AuraSparkle" spark.Texture="rbxasset://textures/particles/sparkles_main.dds"
 spark.Color=ColorSequence.new(Color3.fromRGB(220,250,255),Color3.fromRGB(120,230,255))
 spark.Size=NumberSequence.new(0.28,0) spark.Lifetime=NumberRange.new(0.4,0.9)
 spark.Speed=NumberRange.new(0.5,2) spark.SpreadAngle=Vector2.new(180,180)
 spark.Rate=0 spark.Parent=core
 local scale=radius/4.3
 local top=Vector3.new(0,2.1*scale,0)
 local bottom=Vector3.new(0,-4.1*scale,0)
 for i=0,7 do
  params:Pause()
  local a=i*math.pi/4 local b=(i+1)*math.pi/4
  local p=Vector3.new(math.cos(a)*radius,0,math.sin(a)*radius)
  local q=Vector3.new(math.cos(b)*radius,0,math.sin(b)*radius)
  local t=Vector3.new(math.cos(a)*radius*.54,2.1*scale,math.sin(a)*radius*.54)
  local u=Vector3.new(math.cos(b)*radius*.54,2.1*scale,math.sin(b)*radius*.54)
  for _,points in {{bottom,q,p},{p,q,t},{t,q,u},{top,t,u}} do
   facet+=1
   local shade=if i%2==0 then Color3.fromRGB(102,220,252) else Color3.fromRGB(182,243,255)
   triangle(points[1],points[2],points[3],shade,false)
   local dirtColor=Color3.fromRGB(96+rng:NextInteger(-10,10),86+rng:NextInteger(-8,8),74+rng:NextInteger(-8,8))
   triangle(points[1]*1.022,points[2]*1.022,points[3]*1.022,dirtColor,true)
   local center=(points[1]+points[2]+points[3])/3*1.035
   for j=1,2 do
    local chunk=Instance.new("Part")
    chunk.Name="DirtChunk"
    chunk.Size=Vector3.new(rng:NextNumber(0.65,1.25),rng:NextNumber(0.45,0.95),rng:NextNumber(0.65,1.25))*scale
    local offset=Vector3.new(rng:NextNumber(-0.35,0.35),rng:NextNumber(-0.25,0.25),rng:NextNumber(-0.35,0.35))*scale
    chunk.CFrame=CFrame.new(center+offset)*CFrame.Angles(rng:NextNumber(0,3),rng:NextNumber(0,3),rng:NextNumber(0,3))
    chunk.Color=Color3.fromRGB(92+rng:NextInteger(-12,12),82+rng:NextInteger(-10,10),70+rng:NextInteger(-10,10))
    chunk.Material=Enum.Material.Slate chunk.Anchored=true chunk.CanCollide=false chunk.CastShadow=false
    chunk:SetAttribute("Facet",facet) chunk:SetAttribute("Dirt",true)
    chunk.Parent=container
   end
  end
 end
end
return G
