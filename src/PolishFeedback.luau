local UIS = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

local Feedback = {}
Feedback.__index = Feedback

function Feedback.new(parent)
 local pulse
 local ok = pcall(function()
  pulse = Instance.new("HapticEffect")
  pulse.Name = "MotorDaPolidora"
  pulse.Type = Enum.HapticEffectType.Custom
  pulse.Looped = false
  pulse.Parent = parent
  pulse:SetWaveformKeys({
   FloatCurveKey.new(0, 0, Enum.KeyInterpolationMode.Linear),
   FloatCurveKey.new(16, .37, Enum.KeyInterpolationMode.Linear),
   FloatCurveKey.new(43, .19, Enum.KeyInterpolationMode.Linear),
   FloatCurveKey.new(60, .32, Enum.KeyInterpolationMode.Linear),
   FloatCurveKey.new(105, 0, Enum.KeyInterpolationMode.Linear),
  })
 end)
 if not ok and pulse then pulse:Destroy() pulse=nil end
 return setmetatable({Pulse=pulse, Strength=0, Blend=0, LastHit=-10, LastPulse=-10, Enabled=true},Feedback)
end

function Feedback:Stop()
 self.LastHit=-10
 self.Strength=0
 if self.Pulse then self.Pulse:Stop() end
end

function Feedback:SetHaptics(enabled)
 self.Enabled=enabled
 if not enabled and self.Pulse then self.Pulse:Stop() end
end

function Feedback:Contact(tier)
 self.LastHit=os.clock()
 self.Strength=1
 if tier<3 or not self.Enabled or not self.Pulse or self.LastHit-self.LastPulse<.15 then return end
 local input=UIS.PreferredInput
 if input~=Enum.PreferredInput.Touch and input~=Enum.PreferredInput.Gamepad then return end
 self.LastPulse=self.LastHit
 self.Pulse:Play()
end

function Feedback:Pose(now,dt,tier,held)
 local touching=held and now-self.LastHit<.26
 local goal=if touching then 1 elseif held then .18 else 0
 dt=math.clamp(dt,0,.05)
 self.Blend+=(goal-self.Blend)*(1-math.exp(-18*dt))
 self.Strength*=math.exp(-18*dt)
 if GuiService.ReducedMotionEnabled then return CFrame.identity end
 local blend=self.Blend
 local spin=now*(if tier<3 then 17 else 52)
 local width=if tier<3 then .13 else .047
 local x=-.31*blend+math.sin(spin)*width*blend+math.sin(now*1.9)*.012
 local y=.13*blend+math.cos(spin*.91)*width*.54*blend
 local z=-.25*blend+.066*self.Strength
 local tilt=math.sin(spin)*width*.58*blend
 return CFrame.new(x,y,z)*CFrame.Angles(-.12*blend,tilt,tilt)
end

return Feedback
