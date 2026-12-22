-- Test copy only: switch the first person arms between V5 (approved) and V6 (test) with N.
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
player:SetAttribute("ArmsVersion", "V6")
player:SetAttribute("FPFist", true)
player:SetAttribute("FPSleeve", true)

local gui = Instance.new("ScreenGui")
gui.Name = "ArmsVersionLabel"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")
local label = Instance.new("TextLabel")
label.Size = UDim2.new(0, 560, 0, 26)
label.Position = UDim2.new(0.5, -280, 0, 8)
label.BackgroundColor3 = Color3.new(0, 0, 0)
label.BackgroundTransparency = 0.4
label.TextColor3 = Color3.new(1, 1, 1)
label.Font = Enum.Font.GothamBold
label.TextScaled = true
label.Parent = gui
local function update()
	label.Text = "Arms: " .. player:GetAttribute("ArmsVersion") .. " (N)   Fist: " .. (player:GetAttribute("FPFist") and "on" or "off") .. " (J)   Sleeve: " .. (player:GetAttribute("FPSleeve") and "on" or "off") .. " (K)"
end
update()
player:GetAttributeChangedSignal("ArmsVersion"):Connect(update)
player:GetAttributeChangedSignal("FPFist"):Connect(update)
player:GetAttributeChangedSignal("FPSleeve"):Connect(update)
UIS.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.J then player:SetAttribute("FPFist", not player:GetAttribute("FPFist")) return end
	if input.KeyCode == Enum.KeyCode.K then player:SetAttribute("FPSleeve", not player:GetAttribute("FPSleeve")) return end
	if input.KeyCode ~= Enum.KeyCode.N then return end
	player:SetAttribute("ArmsVersion", player:GetAttribute("ArmsVersion") == "V6" and "V5" or "V6")
	update()
end)

-- Test tuning only: a JSON string in the player's V6Tune attribute overrides V6 settings live.
local HttpService = game:GetService("HttpService")
local FP = require(game.ReplicatedStorage:WaitForChild("Parkour"):WaitForChild("FirstPersonV5"))
player:GetAttributeChangedSignal("V6Tune"):Connect(function()
	local ok, t = pcall(HttpService.JSONDecode, HttpService, player:GetAttribute("V6Tune") or "{}")
	if not ok or not FP.V6 then return end
	for k, v in t do
		if k == "R" or k == "L" then
			for kk, vv in v do FP.V6[k][kk] = vv end
		else
			FP.V6[k] = v
		end
	end
end)
