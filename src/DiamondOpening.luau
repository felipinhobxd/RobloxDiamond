local RunService=game:GetService("RunService")
local Lore=require(script.Parent.DiamondLore)
local StoryAvatar=require(script.Parent.StoryAvatar)
local Art=require(script.Parent.ArtLibrary)

local Opening={}
local V,CF,A=Vector3.new,CFrame.new,CFrame.Angles
local DURATION=15.7
local RELEASE=3.55
local IMPACT=4.38
local GRAB=10.32
local RUN=11.0
local CARRY={pitch=.12,waist=.10,leftArm=1.19,rightArm=1.19,elbows=.72,leftSpread=.42,rightSpread=-.42}
local STUMBLE={height=-.17,pitch=.41,roll=-.19,head=-.20,leftArm=1.52,rightArm=1.27,leftSpread=.61,rightSpread=-.58,leftLeg=.79,rightLeg=-.52,rightKnee=.53}
local CATCH={height=-.73,pitch=.69,roll=.15,head=-.37,leftArm=1.56,rightArm=1.17,leftSpread=.55,rightSpread=-.40,leftLeg=.75,rightLeg=-.23,leftKnee=-.87,rightKnee=-.33}
local LOOK={height=-.13,pitch=.19,head=.34,look=-.42,leftArm=.28,rightArm=.53,leftSpread=.30,rightSpread=-.31,leftLeg=.15,rightLeg=-.09}
local INTRO={waist=-.07,head=-.18,twist=-.18,rightArm=.94,rightSpread=-.18,elbows=.59}
local REACH={height=-.74,pitch=.36,waist=.15,head=.26,leftArm=1.12,rightArm=1.16,elbows=.39,leftSpread=.62,rightSpread=-.62,leftLeg=.66,rightLeg=-.21,leftKnee=-.88,rightKnee=-.53}
local REACT={pitch=-.17,head=-.25,look=-.35,leftArm=1.37,rightArm=.95,elbows=.73,leftSpread=.87,rightSpread=-.79}
local CAPTIONS={
 {0,"O Diamante na Lama","Carregador: Devagar… Essa joia vale mais que o museu inteiro."},
 {3.3,"O escorregão","Carregador: Opa… OPA!"},
 {4.8,"A poça","Carregador: Ah, não. Minha sorte também caiu na lama."},
 {7.1,"O especialista","Você: Limpeza de diamantes. Atendimento no local, com retirada expressa."},
 {9.1,"Uma oportunidade","Carregador: Retirada? Como assim, reti—"},
 {11.0,"Retirada expressa","Você: Pode deixar comigo!"},
 {13.4,"A ficha caiu","Carregador: Ei! Pelo menos deixa o recibo!"},
}
local sequence=0

local function unit(time,start,finish)
 return math.clamp((time-start)/(finish-start),0,1)
end

local function smooth(t)
 return t*t*(3-2*t)
end

local function poseBlend(from,to,t)
 local result={}
 for k,v in from do result[k]=v*(1-t) end
 for k,v in to do result[k]=(result[k] or 0)+v*t end
 return result
end

local function gait(distance,step,weight,carry,running)
 local phase=distance/step*math.pi
 local stride=math.sin(phase)
 local slope=math.cos(phase)
 local speed=if running then .92 else .57
 local arm=if carry then 1.18 else 0
 local armSwing=if carry then .055 else (if running then .67 else .33)
 return {
  height=(.12*slope*slope-.036)*weight,
  pitch=if running then .33 else (if carry then .12 else .04),
  waist=(if running then .10 else .06)*weight,twist=.12*slope*weight,
  head=-.13-.054*math.sin(phase*2)*weight,
  leftArm=arm-stride*armSwing*weight,rightArm=arm+stride*armSwing*weight,
  elbows=if carry then .72 elseif running then .94 else .16,
  leftSpread=if carry then .43 else .08,rightSpread=if carry then -.43 else -.08,
  leftLeg=stride*speed*weight,rightLeg=-stride*speed*weight,
  leftKnee=-math.max(0,slope)*.88*weight,rightKnee=-math.max(0,-slope)*.88*weight,
 }
end

local function onGround(x,z,yaw)
 return CF(x,0,z)*A(0,yaw,0)
end

local function carrierAt(t)
 if t<3.12 then
  local distance=1.53*t
  local pose=gait(distance,1.35,math.min(1,t*4),true,false)
  if t>2.79 then pose=poseBlend(pose,CARRY,smooth(unit(t,2.79,3.12))) end
  return onGround(-7.26+distance,1.02,-math.pi/2),pose
 elseif t<RELEASE then
  local f=smooth(unit(t,3.12,RELEASE))
  return onGround(-2.486+f*.72,1.02-f*.24,-math.pi/2+f*.18),poseBlend(CARRY,STUMBLE,f)
 elseif t<4.64 then
  local f=smooth(unit(t,RELEASE,4.45))
  return onGround(-1.766+f*.64,.78-f*.27,-1.39+f*.33),poseBlend(STUMBLE,CATCH,f)
 elseif t<10.95 then
  local f=smooth(unit(t,4.64,5.65))
  local pose=poseBlend(CATCH,LOOK,f)
  pose.look-=smooth(unit(t,6.1,7.65))*.25
  pose.head+=.051*math.sin(t*4)*f
  return onGround(-1.126,.51,-1.06),pose
 else
  local f=smooth(unit(t,10.95,11.47))
  local pose=poseBlend(LOOK,REACT,f)
  local wave=math.sin((t-11.47)*11)*.21*smooth(unit(t,11.47,11.8))
  pose.leftArm+=wave
  pose.rightSpread-=wave*.49
  pose.head+=.16*math.sin(t*5)*f
  return onGround(-1.126-.35*f,.51+.16*f,-1.06+f*.16),pose
 end
end

local function playerAt(t)
 if t<5.24 then return onGround(15,1.8,1.25),{} end
 if t<7.52 then
  local u=unit(t,5.24,7.52)
  local travel=u*(2-u)*8.17
  local pose=gait(travel,1.41,math.min(1,u*7,(1-u)*6),false,false)
  return onGround(15-travel,1.8-u*1.22,1.33),pose
 elseif t<9.17 then
  local f=smooth(unit(t,7.52,8.04))*(1-smooth(unit(t,8.76,9.17)))
  local pose=poseBlend({},INTRO,f)
  pose.head+=.12*math.sin(t*6)*f
  return onGround(6.83,.58,1.33-.69*f),pose
 elseif t<GRAB then
  local f=smooth(unit(t,9.17,GRAB))
  local pose=poseBlend({},REACH,f)
  return onGround(6.83-f*1.18,.58-f*.54,1.33+f*.16),pose
 elseif t<RUN then
  local f=smooth(unit(t,GRAB,RUN))
  return onGround(5.65+f*.64,.04-f*.92,1.49-f*3.21),poseBlend(REACH,CARRY,f)
 else
  local u=unit(t,RUN,13.23)
  local distance=13.5*u*u
  return onGround(6.29+distance,-.88-distance*.094,-1.67),gait(distance,1.75,math.min(1,u*7),true,true)
 end
end

local function setActor(actor,base,frame,stance)
 stance.height=(stance.height or 0)*actor.StandingHeight/3
 actor:Pose(base*frame,stance)
end

local function gemSurface(gem,dirty)
 for _,part in gem:GetDescendants() do
  if part:IsA("BasePart") and part.Transparency<1 then
   local factor=dirty*(if part.Name:find("Light",1,true) then .82 else .94)
   part.Color=part.Color:Lerp(Color3.fromRGB(87,60,43),factor)
   if dirty>=1 then part.Reflectance=.015 part.Material=Enum.Material.Slate end
  end
  if part:IsA("PointLight") then part.Brightness*=1-dirty end
 end
end

local function buildGem(parent,base,isActive)
 local gem=Art.Exhibit(parent,"DiamanteDaAbertura",base.Position)
 if gem then
  gem:ScaleTo(1.93)
  return gem
 end
 local rock=Instance.new("ProceduralModel")
 rock.Name="DiamanteDaAbertura" rock.Size=V(9,7,9)
 rock.Generator=script.Parent.DiamondGenerator rock.Parent=parent rock:PivotTo(base)
 local done=false
 task.spawn(function()
  rock:WaitForGenerationAsync()
  done=true
 end)
 local deadline=os.clock()+2.5
 while not done and isActive() and os.clock()<deadline do task.wait(.05) end
 if not done then return end
 for _,part in rock:GetDescendants() do
  if part:GetAttribute("Dirt") then part:Destroy()
  elseif part.Name=="CrystalFacet" then part.Transparency=.08 end
 end
 return rock
end

local function cameraAt(t,impactPosition)
 if t<3.26 then
  return V(-8.6+t*1.50,5.7-t*.12,-20+t*.75),V(-5.1+t*1.56,3.75,1),57
 elseif t<5.49 then
  local j=if t>=IMPACT then math.sin((t-IMPACT)*32)*.27*math.exp(-(t-IMPACT)*9) else 0
  return V(5.8+j,3.65+j*.45,-13.4),impactPosition:Lerp(V(-.5,4,0),.36),56
 elseif t<8.94 then
  local f=smooth(unit(t,5.49,8.94))
  return V(8.9-f*.93,5.7-f*.68,-13.5),V(5.3+f*.22,3.1,.47),56
 elseif t<11.28 then
  local f=smooth(unit(t,8.94,11.28))
  return V(1.4+f*1.56,4.71,-13.25),V(3,3.2+f*.58,.12),54
 elseif t<13.36 then
  local f=unit(t,11.28,13.36)
  local x=7.8+10.4*f*f
  return V(x-4,5.3,-13.4),V(x,4.08,-1.2),60
 else
  local f=smooth(unit(t,13.36,DURATION))
  return V(.6+f*.64,4.6,-8.85+f*.55),V(-1.3,3.45,.56),49
 end
end

function Opening.Run(player,effects,setCaption,isActive,playImpact)
 local scene=Instance.new("Folder")
 scene.Name="DiamondStoryScene"
 scene.Parent=workspace
 sequence+=1
 local binding="DiamondOpeningCamera"..sequence
 local previousFov={}
 local cameraBound=false
 local shot,focus,fov

 local ok,err=xpcall(function()
  local set=Lore.Courtyard(scene,effects)
  local base=set.Base
  local creator=StoryAvatar.FromModel(script.Parent:FindFirstChild("OpeningCreator"),scene,"Criador")
   or StoryAvatar.Fallback(scene,"Criador",Color3.fromRGB(54,111,114))
  local diamond=buildGem(scene,base,isActive)
  if not creator or not diamond or not isActive() then return end
  local playerActor
  local creatorFace=creator.Model:FindFirstChildWhichIsA("FaceControls",true)

  local box,size=diamond:GetBoundingBox()
  local gemPivot=diamond:GetPivot()
  local bottom=gemPivot.Position.Y-box.Position.Y+size.Y/2
  local ground=V(2.08,bottom+.13,.48)
  local groundFrame=CF(ground)*A(0,.31,-.04)
  local function carry(frame,actor)
   return frame*CF(0,bottom+actor.StandingHeight*.72,-2.83)*A(0,-.25,.04)
  end
  local release=carry(carrierAt(RELEASE),creator)
  local captionIndex=1
  local splashed=false
  local ring

  RunService:BindToRenderStep(binding,Enum.RenderPriority.Camera.Value+1,function()
   local camera=workspace.CurrentCamera
   if not camera or not shot or not isActive() then return end
   previousFov[camera]=previousFov[camera] or camera.FieldOfView
   camera.CameraType=Enum.CameraType.Scriptable camera.FieldOfView=fov
   camera.CFrame=shot camera.Focus=focus
  end)
  cameraBound=true
  local started=os.clock()
  while isActive() do
   local t=os.clock()-started
   if t>=DURATION then break end
   local holderFrame,holderPose=carrierAt(t)
   setActor(creator,base,holderFrame,holderPose)
   if creatorFace then
    local jaw=.8*smooth(unit(t,3.08,3.51))*(1-smooth(unit(t,4.7,5.25)))
    jaw+=.63*smooth(unit(t,10.9,11.15))*(1-smooth(unit(t,14.96,15.5)))
    creatorFace.JawDrop=math.min(1,jaw)
    creatorFace.EyesLookDown=.64*smooth(unit(t,4.5,5.21))*(1-smooth(unit(t,6.35,6.85)))
   end
   local runnerFrame
   if t>=5.24 then
    if not playerActor then
     playerActor=StoryAvatar.Create(player,scene) or StoryAvatar.Fallback(scene,"AvatarDoJogador",Color3.fromRGB(38,83,115))
     if not playerActor then break end
    end
    local frame,pose=playerAt(t)
    runnerFrame=frame
    setActor(playerActor,base,frame,pose)
   end
   local at
   if t<RELEASE then
    at=carry(holderFrame,creator)
   elseif t<IMPACT then
    local f=unit(t,RELEASE,IMPACT)
    local p=release.Position:Lerp(ground,f)
    p=V(p.X,release.Position.Y+(ground.Y-release.Position.Y)*f*f+.48*math.sin(f*math.pi),p.Z)
    at=CF(p)*release.Rotation:Lerp(groundFrame.Rotation,f)*A(f*.22,0,f*1.08*(1-f))
   elseif t<GRAB then
    local f=unit(t,IMPACT,IMPACT+.52)
    local bounce=math.sin(f*math.pi)*.45*(1-f)
    at=groundFrame+V(.22*smooth(f),bounce,0)
   else
    local f=smooth(unit(t,GRAB,RUN))
    at=(groundFrame+V(.22,0,0)):Lerp(carry(runnerFrame,playerActor),f)
   end
   diamond:PivotTo(base*at)
   if t>=IMPACT and not splashed then
    splashed=true
    gemSurface(diamond,1)
    playImpact()
    if effects then set.Splash:Emit(45) end
    ring=Instance.new("Part") ring.Name="Onda de Lama"
    ring.Shape=Enum.PartType.Cylinder ring.Anchored=true ring.CanCollide=false ring.CanTouch=false ring.CanQuery=false
    ring.CastShadow=false ring.Color=Color3.fromRGB(129,89,56) ring.Material=Enum.Material.Mud
    ring.CFrame=base*CF(ground.X,.19,ground.Z)*A(0,0,math.pi/2) ring.Parent=scene
   end
   if ring then
    local f=unit(t,IMPACT,IMPACT+.61)
    ring.Size=V(.04,1.6+5.6*f,1.6+5.6*f) ring.Transparency=.23+.77*f
    if f>=1 then ring:Destroy() ring=nil end
   end
   local cameraPos,look,lens=cameraAt(t,ground)
   shot=CFrame.lookAt(base*cameraPos,base*look)
   focus=CF(base*look) fov=lens
   local oldIndex=captionIndex
   while CAPTIONS[captionIndex+1] and t>=CAPTIONS[captionIndex+1][1] do captionIndex+=1 end
   if oldIndex~=captionIndex or not scene:GetAttribute("Beat") then
    local caption=CAPTIONS[captionIndex]
    scene:SetAttribute("Beat",caption[2])
    setCaption(caption[3],caption[2])
   end
   RunService.PreSimulation:Wait()
  end
 end,debug.traceback)

 if cameraBound then RunService:UnbindFromRenderStep(binding) end
 for camera,lens in previousFov do if camera.Parent then camera.FieldOfView=lens end end
 scene:Destroy()
 if not ok then warn("Diamond opening: "..tostring(err)) end
end

return Opening
