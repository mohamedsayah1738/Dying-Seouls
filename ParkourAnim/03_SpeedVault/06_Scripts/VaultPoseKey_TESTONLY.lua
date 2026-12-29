-- TEST ONLY: I goes to the still vault poses (workspace.VAULT_POSE_REVIEW), again for the next one. The current vault stands behind each pose.
-- Q turns the body colours and labels on the figures on or off. 1 to 9 goes back to the stations. Remove before any integration.
local RS=game:GetService("ReplicatedStorage")
local lp=game:GetService("Players").LocalPlayer
local gui=Instance.new("ScreenGui") gui.Name="VaultPoses" gui.ResetOnSpawn=false gui.Parent=lp:WaitForChild("PlayerGui")
local t=Instance.new("TextLabel",gui)
t.AnchorPoint=Vector2.new(.5,1) t.Position=UDim2.new(.5,0,1,-60) t.Size=UDim2.new(0,420,0,30) t.Visible=false
t.BackgroundColor3=Color3.fromRGB(15,26,41) t.BackgroundTransparency=.12 t.TextColor3=Color3.new(1,1,1) t.Font=Enum.Font.GothamBold t.TextSize=15
local names={"V01  last running step","V02  reach and first touch","V03  weight on the hand","V04  highest point","V05  letting go","V06  first landing step"}
local i,rigs=0,nil
local function go()
 local root=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
 local at=Vector3.new((i%6-2.5)*18+7,3503,1108)
 if not root then return end
 lp:RequestStreamAroundAsync(at)
 i=i%6+1
 root.AssemblyLinearVelocity=Vector3.zero
 lp.Character:PivotTo(CFrame.lookAt(at,at+Vector3.new(-7,0,-8)))
 local cam=workspace.CurrentCamera cam.CFrame=CFrame.lookAt(cam.CFrame.Position,cam.CFrame.Position+Vector3.new(-7,0,-8))
 t.Text=names[i].."     (I next, Q labels)" t.Visible=true
 local mine=i task.delay(5,function() if i==mine then t.Visible=false end end)
end
local function labels()
 if rigs then for _,r in rigs do r:destroy() end rigs=nil return end
 local Debug=require(RS.Development.AnimationDebug.DebugRig)
 rigs={}
 for _,m in workspace.VAULT_POSE_REVIEW:GetChildren() do if m:IsA("Model") then
  local r=Debug.new(m,{parent=workspace}) for _,k in {"colors","labels","directions","joints"} do r:set(k,true) end r:update(0) table.insert(rigs,r)
 end end
end
game:GetService("UserInputService").InputBegan:Connect(function(k,busy)
 if busy then return end
 if k.KeyCode==Enum.KeyCode.I then go() elseif k.KeyCode==Enum.KeyCode.Q then labels() end
end)
