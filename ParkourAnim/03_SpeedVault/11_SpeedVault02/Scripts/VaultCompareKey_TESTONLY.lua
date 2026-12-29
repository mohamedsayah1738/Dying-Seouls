-- TEST ONLY: F switches between A (Speed Vault 01) and B (Speed Vault 02). Remove before any integration.
local parkour=game:GetService("ReplicatedStorage"):WaitForChild("Parkour")
local gui=Instance.new("ScreenGui")
gui.Name="VaultCompare" gui.ResetOnSpawn=false gui.Parent=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local t=Instance.new("TextLabel",gui)
t.AnchorPoint=Vector2.new(1,1) t.Position=UDim2.new(1,-14,1,-14) t.Size=UDim2.new(0,250,0,26)
t.BackgroundColor3=Color3.fromRGB(15,26,41) t.BackgroundTransparency=.12 t.TextColor3=Color3.new(1,1,1) t.Font=Enum.Font.GothamBold t.TextSize=14
local function show()
 local two=parkour:GetAttribute("SpeedVaultVersion")=="02"
 t.Text=two and "B   Speed Vault 02   0.72 s   [F]" or "A   Speed Vault 01   0.62 s   [F]"
 t.TextColor3=two and Color3.fromRGB(130,235,150) or Color3.fromRGB(255,200,120)
end
if parkour:GetAttribute("SpeedVaultVersion")==nil then parkour:SetAttribute("SpeedVaultVersion","02") end
show()
parkour:GetAttributeChangedSignal("SpeedVaultVersion"):Connect(show)
game:GetService("UserInputService").InputBegan:Connect(function(k,busy)
 if busy or k.KeyCode~=Enum.KeyCode.F then return end
 parkour:SetAttribute("SpeedVaultVersion",parkour:GetAttribute("SpeedVaultVersion")=="02" and "01" or "02")
end)
