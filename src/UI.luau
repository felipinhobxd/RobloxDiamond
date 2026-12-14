local U={}
U.Colors={Panel=Color3.fromRGB(66,68,73),Card=Color3.fromRGB(88,91,97),Dark=Color3.fromRGB(30,31,36),White=Color3.fromRGB(250,248,239),Muted=Color3.fromRGB(212,214,218),Green=Color3.fromRGB(81,183,86),Red=Color3.fromRGB(208,66,77),Blue=Color3.fromRGB(76,151,230),Gold=Color3.fromRGB(244,196,65),Purple=Color3.fromRGB(167,87,225)}
function U.Corner(o,r) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,r or 9) c.Parent=o end
function U.Stroke(o,w,color) local s=Instance.new("UIStroke") s.Thickness=w or 2 s.Color=color or U.Colors.Dark s.Parent=o return s end
function U.Frame(parent,name,x,y,w,h,color)
 local f=Instance.new("Frame") f.Name=name f.Position=UDim2.fromOffset(x,y) f.Size=UDim2.fromOffset(w,h) f.BackgroundColor3=color or U.Colors.Panel f.BorderSizePixel=0 f.Parent=parent U.Corner(f) return f
end
function U.Text(parent,name,value,x,y,w,h,size,color)
 local t=Instance.new("TextLabel") t.Name=name t.Text=value t.Position=UDim2.fromOffset(x,y) t.Size=UDim2.fromOffset(w,h) t.BackgroundTransparency=1 t.TextColor3=color or U.Colors.White t.Font=Enum.Font.FredokaOne t.TextSize=size or 20 t.TextWrapped=true t.Parent=parent U.Stroke(t,1.5) return t
end
function U.Button(parent,name,value,x,y,w,h,color,callback)
 local b=Instance.new("TextButton") b.Name=name b.Text=value b.Position=UDim2.fromOffset(x,y) b.Size=UDim2.fromOffset(w,h) b.BackgroundColor3=color or U.Colors.Green b.BorderSizePixel=0 b.Font=Enum.Font.FredokaOne b.TextSize=19 b.TextColor3=U.Colors.White b.AutoButtonColor=true b.Selectable=true b.Parent=parent U.Corner(b,7) U.Stroke(b,2).ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 local ts=Instance.new("UIStroke") ts.ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual ts.Thickness=1.3 ts.Color=U.Colors.Dark ts.Parent=b
 if callback then b.Activated:Connect(callback) end return b
end
function U.Gradient(o,top,bottom)
 local g=Instance.new("UIGradient") g.Rotation=90 g.Color=ColorSequence.new(top,bottom) g.Parent=o return g
end
function U.Scroll(parent,name,x,y,w,h,canvasHeight)
 local f=Instance.new("ScrollingFrame") f.Name=name f.Position=UDim2.fromOffset(x,y) f.Size=UDim2.fromOffset(w,h) f.BackgroundTransparency=1 f.BorderSizePixel=0 f.ScrollBarThickness=6 f.ScrollBarImageColor3=U.Colors.White f.CanvasSize=UDim2.fromOffset(0,canvasHeight or h) f.Parent=parent return f
end
function U.ToolPreview(parent,name,tier,color,x,y,w,h)
 local v=Instance.new("ViewportFrame") v.Name=name v.Position=UDim2.fromOffset(x,y) v.Size=UDim2.fromOffset(w,h) v.BackgroundTransparency=1 v.Ambient=Color3.fromRGB(190,195,210) v.LightColor=Color3.new(1,1,1) v.LightDirection=Vector3.new(-1,-1,-2) v.Parent=parent
 local world=Instance.new("WorldModel") world.Parent=v
 local m=require(script.Parent.ToolModels).Build(tier,color,world)
 m:PivotTo(CFrame.Angles(0,-.35,if tier<=2 then -.2 else -.15))
 local cam=Instance.new("Camera") cam.CFrame=CFrame.lookAt(Vector3.new(3,2.4,5),Vector3.new(0,if tier==5 then .3 else 0,0)) cam.FieldOfView=38 cam.Parent=v v.CurrentCamera=cam
 return v,m
end
return U
