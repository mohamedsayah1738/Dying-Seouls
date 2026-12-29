-- TEST ONLY: P switches between Slide03 V2 and Final V3, to compare them.
-- O goes to the solid test beams (workspace.SolidBeams_TESTONLY), again for the next one. 1 to 9 goes back to the stations.
-- Remove before any integration.
local parkour=game:GetService("ReplicatedStorage"):WaitForChild("Parkour")
local gui=Instance.new("ScreenGui")
gui.Name="SlideCompare" gui.ResetOnSpawn=false gui.Parent=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local t=Instance.new("TextLabel",gui)
t.AnchorPoint=Vector2.new(.5,1) t.Position=UDim2.new(.5,0,1,-24) t.Size=UDim2.new(0,300,0,30)
t.BackgroundColor3=Color3.fromRGB(15,26,41) t.BackgroundTransparency=.12 t.TextColor3=Color3.new(1,1,1) t.Font=Enum.Font.GothamBold t.TextSize=15
local n=0
local function show(time)
 n+=1 local me=n
 t.Text=parkour:GetAttribute("SlideVersion")=="V2" and "Slide03 V2  (P)" or "Slide03 FINAL V3  (P)"
 t.Visible=true
 task.delay(time,function() if me==n then t.Visible=false end end)
end
show(6)
local lane=0
local function beam()
 local lanes=workspace:WaitForChild("SolidBeams_TESTONLY",5)
 local me=game:GetService("Players").LocalPlayer.Character
 local root=me and me:FindFirstChild("HumanoidRootPart")
 if not lanes or not root then return end
 lane=lane%lanes:GetAttribute("Count")+1
 local b=lanes:WaitForChild("Beam"..lane,5)
 if not b then return end
 root.AssemblyLinearVelocity=Vector3.zero
 local at=Vector3.new(b.Position.X,lanes.Floor.Position.Y+lanes.Floor.Size.Y/2+3,b.Position.Z+b.Size.Z/2+24)
 me:PivotTo(CFrame.new(at))
 local cam=workspace.CurrentCamera
 cam.CFrame=CFrame.new(cam.CFrame.Position)
 t.Text=b:GetAttribute("Text") t.Visible=true n+=1
 local mine=n
 task.delay(4,function() if n==mine then t.Visible=false end end)
end
game:GetService("UserInputService").InputBegan:Connect(function(k,busy)
 if busy then return end
 if k.KeyCode==Enum.KeyCode.O then beam() return end
 if k.KeyCode~=Enum.KeyCode.P then return end
 parkour:SetAttribute("SlideVersion",parkour:GetAttribute("SlideVersion")=="V2" and "V3" or "V2")
 show(2)
end)
