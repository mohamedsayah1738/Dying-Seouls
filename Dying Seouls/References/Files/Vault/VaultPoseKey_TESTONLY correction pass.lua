-- TEST ONLY: I goes to the still vault poses (workspace.VAULT_POSE_REVIEW), again for the next one. The current vault stands behind each pose.
-- M goes to the correction pass (workspace.VAULT_POSE_REVIEW_2): V05, V06A to V06D, sprint frames 21 and 13, then the samples from V04 to landing.
-- Q turns the body colours and labels on the figures on or off. 1 to 9 goes back to the stations. Remove before any integration.
local RS=game:GetService("ReplicatedStorage")
local lp=game:GetService("Players").LocalPlayer
local gui=Instance.new("ScreenGui") gui.Name="VaultPoses" gui.ResetOnSpawn=false gui.Parent=lp:WaitForChild("PlayerGui")
local t=Instance.new("TextLabel",gui)
t.AnchorPoint=Vector2.new(.5,1) t.Position=UDim2.new(.5,0,1,-60) t.Size=UDim2.new(0,420,0,30) t.Visible=false
t.BackgroundColor3=Color3.fromRGB(15,26,41) t.BackgroundTransparency=.12 t.TextColor3=Color3.new(1,1,1) t.Font=Enum.Font.GothamBold t.TextSize=15
local names={"V01  last running step","V02  reach and first touch","V03  weight on the hand","V04  highest point","V05  letting go","V06  first landing step"}
local i,rigs=0,nil
local names2={"V05  letting go, corrected","V06A  just before the floor","V06B  first floor contact","V06  landing","V06C  taking the weight","V06D  first sprint step","sprint frame 21","sprint frame 13","on the way: V04","on the way: 0.345 s","on the way: 0.375 s","on the way: V05","on the way: 0.425 s","on the way: 0.445 s","on the way: 0.470 s","on the way: 0.510 s"}
local n2=0
local function go2()
 local root=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
 if not root then return end
 n2=n2%16+1
 local at=Vector3.new(((n2-1)%8-3.5)*18+7,3503,(n2>8 and 1232 or 1200)+5)
 lp:RequestStreamAroundAsync(at)
 root.AssemblyLinearVelocity=Vector3.zero
 lp.Character:PivotTo(CFrame.lookAt(at,at+Vector3.new(-7,0,-7)))
 local cam=workspace.CurrentCamera cam.CFrame=CFrame.lookAt(cam.CFrame.Position,cam.CFrame.Position+Vector3.new(-7,0,-7))
 t.Text=names2[n2].."     (M next, Q labels)" t.Visible=true
 local mine=n2 task.delay(5,function() if n2==mine then t.Visible=false end end)
end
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
 for _,set in {"VAULT_POSE_REVIEW","VAULT_POSE_REVIEW_2"} do for _,m in workspace[set]:GetChildren() do if m:IsA("Model") and m:FindFirstChild("LowerTorso") and m:FindFirstChild("RightFoot") then
  local r=Debug.new(m,{parent=workspace}) for _,k in {"colors","labels","directions","joints"} do r:set(k,true) end r:update(0) table.insert(rigs,r)
 end end end
end
game:GetService("UserInputService").InputBegan:Connect(function(k,busy)
 if busy then return end
 if k.KeyCode==Enum.KeyCode.I then go() elseif k.KeyCode==Enum.KeyCode.M then go2() elseif k.KeyCode==Enum.KeyCode.Q then labels() end
end)
