-- TEST ONLY: N switches the walking vault between A (lowvault01-anim1) and B (lowvault01-final1). Remove before any integration.
local parkour=game:GetService("ReplicatedStorage"):WaitForChild("Parkour")
local gui=Instance.new("ScreenGui")
gui.Name="LowVaultCompare" gui.ResetOnSpawn=false gui.Parent=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local t=Instance.new("TextLabel",gui)
t.AnchorPoint=Vector2.new(1,1) t.Position=UDim2.new(1,-14,1,-44) t.Size=UDim2.new(0,290,0,26)
t.BackgroundColor3=Color3.fromRGB(15,26,41) t.BackgroundTransparency=.12 t.TextColor3=Color3.new(1,1,1) t.Font=Enum.Font.GothamBold t.TextSize=14
local function show()
 local new=parkour:GetAttribute("LowVaultVersion")~="01"
 t.Text=new and "Low Vault 01: B  final corrections   [N]" or "Low Vault 01: A  before them   [N]"
 t.TextColor3=new and Color3.fromRGB(130,235,150) or Color3.fromRGB(255,200,120)
end
show()
parkour:GetAttributeChangedSignal("LowVaultVersion"):Connect(show)
game:GetService("UserInputService").InputBegan:Connect(function(k,busy)
 if busy or k.KeyCode~=Enum.KeyCode.N then return end
 parkour:SetAttribute("LowVaultVersion",parkour:GetAttribute("LowVaultVersion")=="01" and "final" or "01")
end)
-- the labeled avatar is on while this vault is being worked on. Z in the game gives the normal look
local lp=game:GetService("Players").LocalPlayer
if parkour:GetAttribute("LabeledAvatar")~=false then
 task.delay(1,function() if not lp:GetAttribute("DSDebug") then lp:SetAttribute("DSDebug","colors,labels,directions,joints") end end)
end
