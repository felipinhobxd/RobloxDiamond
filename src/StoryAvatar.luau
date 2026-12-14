local StoryAvatar = {}

local function cloneCharacter(character)
 local archivable = character.Archivable
 character.Archivable = true
 local ok, clone = pcall(function()
  return character:Clone()
 end)
 character.Archivable = archivable
 return if ok then clone else nil
end

function StoryAvatar.Create(player, parent)
 local actor = StoryAvatar.FromModel(player.Character, parent, "AvatarDoJogador")
 if actor then actor.Model:SetAttribute("StoryPlayerUserId", player.UserId) end
 return actor
end

function StoryAvatar.FromModel(character, parent, name)
 local avatar = character and cloneCharacter(character)
 local humanoid = avatar and avatar:FindFirstChildOfClass("Humanoid")
 local root = avatar and avatar:FindFirstChild("HumanoidRootPart")
 if not avatar or not humanoid or not root then
  if avatar then avatar:Destroy() end
  return nil
 end

 local joints = {}
 for _, instance in avatar:GetDescendants() do
  if instance:IsA("BaseScript") or instance:IsA("Animator") or instance:IsA("Tool") or instance:IsA("ForceField") then
   instance:Destroy()
  elseif instance:IsA("BasePart") then
   instance.Anchored = instance == root
   instance.CanCollide = false
   instance.CanTouch = false
   instance.CanQuery = false
   instance.LocalTransparencyModifier = 0
  elseif instance:IsA("AnimationConstraint") or instance:IsA("Motor6D") then
   if instance:IsA("AnimationConstraint") then instance.IsKinematic = true end
   instance.Transform = CFrame.identity
   joints[instance.Name] = instance
  end
 end

 humanoid.EvaluateStateMachine = false
 humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
 avatar.Name = name
 avatar.PrimaryPart = root
 root.PivotOffset = CFrame.identity
 avatar:SetAttribute("StoryRig", humanoid.RigType.Name)

 local isR6 = humanoid.RigType == Enum.HumanoidRigType.R6
 local standingHeight = root.Size.Y / 2 + humanoid.HipHeight
 if isR6 then
  local leg = avatar:FindFirstChild("Left Leg")
  standingHeight += if leg and leg:IsA("BasePart") then leg.Size.Y else 2
 end
 standingHeight = math.max(standingHeight, 1)

 local function apply(r15Name, r6Name, x, y, z)
  local joint = joints[r15Name] or joints[r6Name]
  if joint then
   local rotation = CFrame.Angles(x, y or 0, z or 0)
   if isR6 then
    local basis = joint.C0.Rotation
    rotation = basis:Inverse() * rotation * basis
   end
   joint.Transform = rotation
  end
 end

 local actor = {Model = avatar, Root = root, StandingHeight = standingHeight}
 function actor:Pose(groundFrame, stance)
  avatar:PivotTo(groundFrame * CFrame.new(0, standingHeight + (stance.height or 0), 0)
   * CFrame.Angles(stance.pitch or 0, 0, stance.roll or 0))
  apply("Waist", "RootJoint", stance.waist or 0, stance.twist or 0, 0)
  apply("Neck", "Neck", stance.head or 0, stance.look or 0, 0)
  apply("LeftShoulder", "Left Shoulder", stance.leftArm or 0, 0, stance.leftSpread or -.08)
  apply("RightShoulder", "Right Shoulder", stance.rightArm or 0, 0, stance.rightSpread or .08)
  apply("LeftElbow", "LeftElbow", stance.elbows or 0)
  apply("RightElbow", "RightElbow", stance.elbows or 0)
  apply("LeftHip", "Left Hip", stance.leftLeg or 0)
  apply("RightHip", "Right Hip", stance.rightLeg or 0)
  apply("LeftKnee", "LeftKnee", stance.leftKnee or 0)
  apply("RightKnee", "RightKnee", stance.rightKnee or 0)
  avatar.Parent = parent
 end

 function actor:Chest()
  return avatar:FindFirstChild("UpperTorso") or avatar:FindFirstChild("Torso") or root
 end

 return actor
end

function StoryAvatar.Fallback(parent, name, jacket)
 local rig=Instance.new("Model")
 local skin=Color3.fromRGB(213,159,114)
 local trousers=Color3.fromRGB(33,45,57)
 local function body(label,size,position,color)
  local piece=Instance.new("Part")
  piece.Name=label piece.Size=Vector3.new(table.unpack(size)) piece.Position=Vector3.new(table.unpack(position))
  piece.Color=color piece.TopSurface=Enum.SurfaceType.Smooth piece.BottomSurface=Enum.SurfaceType.Smooth
  piece.Parent=rig
  return piece
 end
 local root=body("HumanoidRootPart",{2,2,1},{0,3,0},jacket) root.Transparency=1
 local chest=body("Torso",{2,2,1},{0,3,0},jacket)
 local head=body("Head",{1.48,1.22,1.15},{0,4.61,0},skin)
 local face=Instance.new("Decal") face.Texture="rbxasset://textures/face.png" face.Parent=head
 local function joint(label,base,limb,offset)
  local motor=Instance.new("Motor6D") motor.Name=label motor.Part0=base motor.Part1=limb
  motor.C0=offset motor.C1=limb.CFrame:ToObjectSpace(base.CFrame*offset) motor.Parent=base
 end
 joint("RootJoint",root,chest,CFrame.identity)
 joint("Neck",chest,head,CFrame.new(0,1,0))
 for _,side in {-1,1} do
  local namePrefix=if side<0 then "Left" else "Right"
  local arm=body(namePrefix.." Arm",{.82,2,.84},{side*1.42,3,0},jacket)
  local hand=body("Mão",{.71,.43,.74},{side*1.42,2.14,0},skin)
  joint(namePrefix.." Shoulder",chest,arm,CFrame.new(side*1.04,.76,0))
  local weld=Instance.new("WeldConstraint") weld.Part0=arm weld.Part1=hand weld.Parent=arm
  local leg=body(namePrefix.." Leg",{.88,2,.88},{side*.49,1,0},trousers)
  joint(namePrefix.." Hip",chest,leg,CFrame.new(side*.49,-1,0))
 end
 local humanoid=Instance.new("Humanoid") humanoid.RigType=Enum.HumanoidRigType.R6 humanoid.Parent=rig
 local actor=StoryAvatar.FromModel(rig,parent,name)
 rig:Destroy()
 return actor
end

return StoryAvatar
