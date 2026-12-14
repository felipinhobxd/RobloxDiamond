local M={}
local W=require(script.Parent.WorldFactory) local V=Vector3.new local CF=CFrame.new
local Art=require(script.Parent.ArtLibrary)
local gold=Color3.fromRGB(207,168,71) local white=Color3.fromRGB(235,230,215) local dark=Color3.fromRGB(34,33,39)
function M.Build(world)
 local m=Instance.new("Model") m.Name="Museum" m.Parent=world
 local function p(n,s,pos,c,mat,rot,shape) return W.Part(m,n,s,CF(V(-220,0,210)+pos)*(rot or CFrame.identity),c,mat,shape) end
 p("Floor",V(100,1,60),V(0,-.5,0),white,Enum.Material.Marble)
 for x=-47.5,47.5,5 do for z=-27.5,27.5,5 do p("CheckerTile",V(5,.05,5),V(x,.03,z),if (math.floor((x+47.5)/5)+math.floor((z+27.5)/5))%2==0 then white else dark,Enum.Material.Marble) end end
 p("BackWall",V(101,24,1),V(0,12,30),Color3.fromRGB(115,33,49))
 for _,x in {-50,50} do p("SideWall",V(1,24,60),V(x,12,0),Color3.fromRGB(115,33,49)) end
 p("Ceiling",V(101,.5,60),V(0,24,0),white)
 local title=p("MuseumTitle",V(70,5,.2),V(0,19,29.3),gold) W.Label(title,"🏛️ MUSEU DOS DIAMANTES 💎")
 for _,x in {-45,-15,15,45} do for _,z in {-24,25} do
  p("Column",V(2,20,2),V(x,10,z),white,Enum.Material.Marble)
  for _,y in {1,19.5} do p("ColumnCap",V(3.2,.8,3.2),V(x,y,z),gold,Enum.Material.Metal) end
 end end
 for i=1,4 do local x=-37+(i-1)*25
  p("Pedestal"..i,V(8,3,8),V(x,1.5,5),dark,Enum.Material.Marble)
  p("GoldEdge",V(8.4,.18,8.4),V(x,3.1,5),gold,Enum.Material.Metal)
  for _,dx in {-4,4} do
   local glass=p("GlassSide",V(.1,6.4,8),V(x+dx,6.4,5),Color3.fromRGB(166,223,238),Enum.Material.Glass)
   glass.Transparency=.84 glass.CastShadow=false
  end
  local glassBack=p("GlassBack",V(8,6.4,.1),V(x,6.4,9),Color3.fromRGB(166,223,238),Enum.Material.Glass)
  glassBack.Transparency=.86 glassBack.CastShadow=false
  for _,dx in {-4,4} do for _,dz in {-4,4} do
   p("CaseTrim",V(.13,6.4,.13),V(x+dx,6.4,5+dz),gold,Enum.Material.Metal)
  end end
  local plaque=p("Plaque"..i,V(10,2,.2),V(x,2,.8),dark)
  local plaqueText=W.Label(plaque,"💎 AGUARDANDO DIAMANTE")
  plaqueText.TextColor3=Color3.fromRGB(255,227,150) plaqueText.Parent.LightInfluence=.15
  for _,dx in {-6,6} do for _,z in {-1,12} do
   p("RopePost",V(.25,3,.25),V(x+dx,1.5,z),gold,Enum.Material.Metal)
   p("RopeBall",V(.6,.6,.6),V(x+dx,3,z),gold,nil,nil,Enum.PartType.Ball)
  end end
  for _,dx in {-6,6} do
   p("VelvetRope",V(.25,.25,13),V(x+dx,2.3,5.5),Color3.fromRGB(162,32,51),Enum.Material.Fabric)
  end
  local lamp=p("Spotlight",V(3,.3,3),V(x,23,5),white,Enum.Material.Neon)
  local l=Instance.new("PointLight") l.Brightness=1.1 l.Range=28 l.Color=Color3.fromRGB(255,241,205) l.Parent=lamp
 end
 local exit=p("Exit",V(8,12,.5),V(0,6,-29),Color3.fromRGB(52,79,112)) W.Label(exit,"🏠 VOLTAR AO LOBBY",Enum.NormalId.Back) W.Prompt(exit,"museumexit",0,"Voltar")
 Art.Museum(m)
 return m
end
return M
