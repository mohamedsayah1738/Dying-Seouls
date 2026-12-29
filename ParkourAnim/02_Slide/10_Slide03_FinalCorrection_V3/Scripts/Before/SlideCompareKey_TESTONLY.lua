-- TEST ONLY: P switches between the old slide and Slide 03, to compare them. Remove before any integration.
local parkour=game:GetService("ReplicatedStorage"):WaitForChild("Parkour")
local gui=Instance.new("ScreenGui")
gui.Name="SlideCompare" gui.ResetOnSpawn=false gui.Parent=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local t=Instance.new("TextLabel",gui)
t.AnchorPoint=Vector2.new(.5,1) t.Position=UDim2.new(.5,0,1,-24) t.Size=UDim2.new(0,300,0,30)
t.BackgroundColor3=Color3.fromRGB(15,26,41) t.BackgroundTransparency=.12 t.TextColor3=Color3.new(1,1,1) t.Font=Enum.Font.GothamBold t.TextSize=15
local n=0
local function show(time)
 n+=1 local me=n
 t.Text=parkour:GetAttribute("OldSlide") and "OLD slide  (P)" or "NEW slide 03  (P)"
 t.Visible=true
 task.delay(time,function() if me==n then t.Visible=false end end)
end
show(6)
game:GetService("UserInputService").InputBegan:Connect(function(k,busy)
 if busy or k.KeyCode~=Enum.KeyCode.P then return end
 parkour:SetAttribute("OldSlide",not parkour:GetAttribute("OldSlide") or nil)
 show(2)
end)
