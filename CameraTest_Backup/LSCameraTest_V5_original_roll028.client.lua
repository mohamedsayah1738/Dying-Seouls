-- LSCameraTest (test only, StarterPlayerScripts)
-- First person camera + arms from the Last Sunrise measurements.
-- Does not edit ParkourClient, Sprint09 or any other game script.
-- Keys: K = V1 / V2 / V3 / V4 / V5, J = V5 arm change on/off, O = new camera on / off (old game camera), [ ] = shake size, - = = shake pivot

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

------------------------------------------------------------------
-- Settings
------------------------------------------------------------------
local WALK, SPRINT = 4.8, 13.5
local STRIDE = 0.683 -- seconds per full stride (left + right)
local FOV = 80
local EYE_REL = Vector3.new(0.25, 1.686, -0.794) -- standing eye, root space
local STRAFE_LEAN = 5.1 -- degrees, A/D

local VERSIONS = {
	[1] = { -- previous
		side = {-0.0857, -0.0884, 0.0033, 0.0134}, -- studs: cos p, sin p, cos 2p, sin 2p (+ right)
		up = {-0.0357, 0.0160, 0.0702, -0.0694}, -- studs (+ up)
		armLen = 0.25, -- part of the stride each hand is up
		stepRoll = 0,
	},
	[2] = { -- revised
		side = {-0.0857 * 0.85, -0.0884 * 0.85, 0.0033 * 0.85, 0.0134 * 0.85}, -- 15% less sideways
		up = {0, 0, 0.0702 * 0.65, -0.0694 * 0.65}, -- 35% less bounce, both steps even
		armLen = 0.35, -- hands up ~0.24 s instead of ~0.17 s
		stepRoll = 0.1, -- degrees toward the landing foot
	},
}
-- V3 = V2 + shake locked to the stride (measured from 1221.mp4, 0:05-0:14):
-- 2.5 shakes per stride (5 per two strides), pitch 0.30 deg, roll 0.29 deg, roll 103 deg behind pitch.
-- No other repeating shape was above the noise, so it stays a clean wave.
VERSIONS[3] = table.clone(VERSIONS[2])
VERSIONS[3].locked = {pitch = 0.243, roll = 0.475, pitchPhase = math.rad(71.3 + 180), rollPhase = math.rad(-31.5)} -- sizes calibrated so our recording measures the same as 1221.mp4
-- V4 = V3 with less side tilt and a bit more up/down tilt (same phases, same stride)
VERSIONS[4] = table.clone(VERSIONS[3])
VERSIONS[4].locked = {pitch = 0.32, roll = 0.28, pitchPhase = math.rad(71.3 + 180), rollPhase = math.rad(-31.5)}
-- V5 = V4 with pitch 0.40 / roll 0.28 (set so our recording measures 2.3 px up/down and 0.25 deg roll), and smaller, shorter-showing arms (J turns the V5 arm change on/off)
VERSIONS[5] = table.clone(VERSIONS[4])
VERSIONS[5].locked = {pitch = 0.40, roll = 0.28, pitchPhase = math.rad(71.3 + 180), rollPhase = math.rad(-31.5)}
VERSIONS[5].arms5 = {len = 0.27, shoulderDZ = -0.25} -- each hand up less of the stride; shoulder further forward so the arm sits further away and looks smaller

local SHAKE = {scale = 0.7, hz = 3.64, roll = 0.35, pivot = 0} -- steady running shake

local ARMS = {
	R = {peakTop = 0.71, x = 0.78, start = 0.0},
	L = {peakTop = 0.71, x = 0.20, start = 0.5},
	shoulder = Vector3.new(1.0, -0.85, -0.1),
	off = 0.55,
}

------------------------------------------------------------------
-- Unlimited stamina for testing (same Config table ParkourClient uses)
------------------------------------------------------------------
task.spawn(function()
	local ok, Config = pcall(function()
		return require(RS:WaitForChild("Parkour"):WaitForChild("Config"))
	end)
	if ok and Config and Config.Stamina then
		local s = Config.Stamina
		s.SprintDrain, s.JumpCost, s.ClimbCost = 0, 0, 0
		s.RegenDelay, s.RegenDelayEmpty, s.Regen = 0, 0, 100
	end
end)

------------------------------------------------------------------
-- State
------------------------------------------------------------------
local state = {on = true, arms5 = true, version = 5, phase2 = 0, lastPitch = 0, phase = 0, amp = 0, lean = 0, leanFast = 0, leanSlow = 0, shakeClock = 0, lastYaw = 0}
_G.LSTEST = state -- so you can inspect it from the command bar

local character, humanoid, root, head
local headBuf = {}
local armModel, chain
local hiddenOn = false

local ARM_NAMES = {"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand"}

------------------------------------------------------------------
-- Label
------------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "LSTestLabel"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")
local label = Instance.new("TextLabel")
label.Size = UDim2.new(0, 760, 0, 28)
label.Position = UDim2.new(0.5, -380, 0, 8)
label.BackgroundColor3 = Color3.new(0, 0, 0)
label.BackgroundTransparency = 0.4
label.TextColor3 = Color3.new(1, 1, 1)
label.Font = Enum.Font.GothamBold
label.TextScaled = true
label.Parent = gui

local function updateLabel()
	if not state.on then
		label.Text = "OLD game camera  |  O = new camera"
	else
		label.Text = string.format("K version: %s%s  |  O = old camera  |  shake x%.1f [ ]  pivot %.2f - =",
			({"V1 (previous)", "V2 (revised)", "V3 (stride-locked shake)", "V4 (less roll, more pitch)", "V5"})[state.version], (state.version == 5 and (state.arms5 and "  (J arms: V5)" or "  (J arms: V4)") or ""), SHAKE.scale, SHAKE.pivot)
	end
end

------------------------------------------------------------------
-- Helpers
------------------------------------------------------------------
local function turn(a, b)
	a, b = a.Unit, b.Unit
	local axis = a:Cross(b)
	if axis.Magnitude < 1e-6 then return CFrame.identity end
	return CFrame.fromAxisAngle(axis.Unit, math.acos(math.clamp(a:Dot(b), -1, 1)))
end

local function bumpAt(ph, start, len)
	-- smooth bump, above 0.38 for exactly 'len' of the stride, peak in the middle
	local x = ((ph - start - len / 2 + 0.5) % 1) - 0.5
	local n = math.log(0.38) / math.log(0.5 + 0.5 * math.cos(math.pi * len))
	return (0.5 + 0.5 * math.cos(2 * math.pi * x)) ^ n
end

local function setHidden(v)
	if not character then return end
	for _, d in character:GetDescendants() do
		if d:IsA("BasePart") then
			local isArm = table.find(ARM_NAMES, d.Name) ~= nil and d.Parent == character
			if d.Name == "Head" or d:FindFirstAncestorOfClass("Accessory") or isArm then
				d.LocalTransparencyModifier = v and 1 or 0
			end
		elseif d:IsA("Decal") and d.Parent and d.Parent.Name == "Head" then
			d.LocalTransparencyModifier = v and 1 or 0
		end
	end
end

------------------------------------------------------------------
-- First person arms
------------------------------------------------------------------
local function buildArms()
	if armModel then armModel:Destroy() end
	armModel = Instance.new("Model")
	armModel.Name = "LSTestArms"
	local h = Instance.new("Humanoid")
	h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	h.Parent = armModel
	for _, o in character:GetChildren() do
		if o:IsA("Shirt") or o:IsA("BodyColors") then o:Clone().Parent = armModel end
	end
	chain = {}
	for _, k in {1, -1} do
		local s = k == 1 and "Right" or "Left"
		local function att(p, n) return character[p][n].Position end
		local ch = {
			k = k, u = s .. "UpperArm", l = s .. "LowerArm", h = s .. "Hand", parts = {},
			sh = att(s .. "UpperArm", s .. "ShoulderRigAttachment"), el = att(s .. "UpperArm", s .. "ElbowRigAttachment"),
			fe = att(s .. "LowerArm", s .. "ElbowRigAttachment"), wr = att(s .. "LowerArm", s .. "WristRigAttachment"),
			gr = att(s .. "Hand", s .. "WristRigAttachment"),
		}
		for _, n in {ch.u, ch.l, ch.h} do
			local p = character[n]:Clone()
			for _, v in p:GetChildren() do
				if not (v:IsA("DataModelMesh") or v:IsA("SurfaceAppearance")) then v:Destroy() end
			end
			p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
			p.LocalTransparencyModifier = 0
			p.Parent = armModel
			ch.parts[n] = p
		end
		table.insert(chain, ch)
	end
end

local function solveArms(cam)
	local vp = cam.ViewportSize
	local aspect = vp.X / vp.Y
	local t = math.tan(math.rad(cam.FieldOfView / 2))
	local vv = VERSIONS[state.version]
	local len, dz = vv.armLen, 0
	if vv.arms5 and state.arms5 then
		len = player:GetAttribute("V5ArmLen") or vv.arms5.len
		dz = player:GetAttribute("V5ShoulderDZ") or vv.arms5.shoulderDZ
	end
	for _, ch in chain do
		local k = ch.k
		local cfg = k == 1 and ARMS.R or ARMS.L
		local shoulder = Vector3.new(k * ARMS.shoulder.X, ARMS.shoulder.Y, ARMS.shoulder.Z + dz)
		local a1 = (ch.el - ch.sh).Magnitude
		local a2 = (ch.wr - ch.fe).Magnitude
		local reach = (a1 + a2) * 0.97
		local function wristAt(D)
			local top = (1 - 2 * cfg.peakTop) * D * t
			local cx = (2 * cfg.x - 1) * D * t * aspect
			return Vector3.new(cx, top - ARMS.off, -D)
		end
		local lo, hi = 0.2, 3
		for _ = 1, 20 do
			local m = (lo + hi) / 2
			if (wristAt(m) - shoulder).Magnitude < reach then lo = m else hi = m end
		end
		local peakW = wristAt(lo)
		local restW = Vector3.new(k * 1.2, -2.4, -0.2)
		local wrist = restW:Lerp(peakW, bumpAt(state.phase, cfg.start, len) * state.amp)
		local d = wrist - shoulder
		local dl = math.clamp(d.Magnitude, math.abs(a1 - a2) + 0.01, a1 + a2 - 0.005)
		local axis = d.Unit
		wrist = shoulder + axis * dl
		local pole = Vector3.new(0.2 * k, -0.7, 0.7)
		local along = (dl * dl + a1 * a1 - a2 * a2) / (2 * dl)
		local perp = (pole - axis * pole:Dot(axis)).Unit
		local elbow = shoulder + axis * along + perp * math.sqrt(math.max(0, a1 * a1 - along * along))
		local upper = CFrame.new(shoulder) * turn(ch.el - ch.sh, elbow - shoulder) * CFrame.new(-ch.sh)
		local foreR = turn(ch.wr - ch.fe, wrist - elbow)
		local e = cam.CFrame
		ch.parts[ch.u].CFrame = e * upper
		ch.parts[ch.l].CFrame = e * CFrame.new(elbow) * foreR * CFrame.new(-ch.fe)
		ch.parts[ch.h].CFrame = e * CFrame.new(wrist) * foreR * CFrame.new(-ch.gr)
	end
end

------------------------------------------------------------------
-- Character
------------------------------------------------------------------
local function onCharacter(c)
	character = c
	humanoid = c:WaitForChild("Humanoid")
	root = c:WaitForChild("HumanoidRootPart")
	head = c:WaitForChild("Head")
	c:WaitForChild("RightHand") c:WaitForChild("LeftHand")
	task.wait(0.5) -- let the avatar finish loading
	table.clear(headBuf)
	state.phase, state.amp, state.leanFast, state.leanSlow = 0, 0, 0, 0
	hiddenOn = false
	buildArms()
	-- start in the test lane
	local lane = workspace:FindFirstChild("LSTestField")
	if lane then root.CFrame = CFrame.new(0, 1003.1, 0) end
end

if player.Character then task.spawn(onCharacter, player.Character) end
player.CharacterAdded:Connect(onCharacter)

------------------------------------------------------------------
-- Camera (runs after the game's own camera code)
------------------------------------------------------------------
local function restoreOld()
	local cam = workspace.CurrentCamera
	if state.lastYaw ~= 0 or state.lastPitch ~= 0 then
		cam.CFrame *= CFrame.Angles(0, -state.lastYaw, 0) * CFrame.Angles(-state.lastPitch, 0, 0)
		state.lastYaw, state.lastPitch = 0, 0
	end
	if humanoid then
		cam.CameraSubject = humanoid
		humanoid.AutoRotate = true
	end
	if hiddenOn then setHidden(false) hiddenOn = false end
	if armModel then armModel.Parent = nil end
end

RunService:BindToRenderStep("LSTestCamera", Enum.RenderPriority.Last.Value + 50, function(dt)
	if not (character and character.Parent and humanoid and root and head and chain) then return end
	if not state.on then return end
	local cam = workspace.CurrentCamera
	local v = VERSIONS[state.version]

	if cam.CameraSubject ~= head then cam.CameraSubject = head end
	setHidden(true) hiddenOn = true

	-- speed -> how much running motion
	local vel = root.AssemblyLinearVelocity
	local hs = Vector3.new(vel.X, 0, vel.Z).Magnitude
	state.amp = math.clamp((hs - WALK) / (SPRINT - WALK), 0, 1)
	if state.amp > 0 then
		state.phase = (state.phase + dt / STRIDE) % 1
		state.phase2 = (state.phase2 + dt / (2 * STRIDE)) % 1 -- two strides
	end

	-- facing: body always faces where you look
	local look = cam.CFrame.LookVector
	local flat = Vector3.new(look.X, 0, look.Z)
	if flat.Magnitude < 1e-3 then return end
	local yaw = CFrame.lookAt(Vector3.zero, flat.Unit)

	-- eye: real head position averaged over one stride (keeps the sprint lean, drops the animation bounce)
	local rr = root.CFrame.Rotation
	local hp = head.CFrame * Vector3.new(0, 0.12, -(head.Size.Z * 0.5 + 0.12))
	local now = os.clock()
	table.insert(headBuf, {now, rr:Inverse() * (hp - root.Position)})
	while #headBuf > 1 and now - headBuf[1][1] > STRIDE do table.remove(headBuf, 1) end
	local sum = Vector3.zero
	for _, b in headBuf do sum += b[2] end
	local eyeLocal = sum / #headBuf

	-- head movement from the measured harmonics
	local p = 2 * math.pi * state.phase
	local c1, s1, c2, s2 = math.cos(p), math.sin(p), math.cos(2 * p), math.sin(2 * p)
	local dx = (v.side[1] * c1 + v.side[2] * s1 + v.side[3] * c2 + v.side[4] * s2) * state.amp
	local dy = (v.up[1] * c1 + v.up[2] * s1 + v.up[3] * c2 + v.up[4] * s2) * state.amp

	-- A/D lean: D = right side down
	local target = 0
	if UIS:IsKeyDown(Enum.KeyCode.D) then target += STRAFE_LEAN end
	if UIS:IsKeyDown(Enum.KeyCode.A) then target -= STRAFE_LEAN end
	state.leanFast += (target - state.leanFast) * (1 - math.exp(-dt / 0.15))
	state.leanSlow += (target - state.leanSlow) * (1 - math.exp(-dt / 0.6))
	state.lean = 0.75 * state.leanFast + 0.25 * state.leanSlow

	-- steady running shake (roll), optional low pivot
	local a = state.amp * SHAKE.scale
	local shakeRoll, shakePitch = 0, 0
	if v.locked then
		-- V3: shake driven by the stride, 5 waves every two strides
		local w = 2 * math.pi * 5 * state.phase2
		local L = v.locked
		local la = state.amp * (SHAKE.scale / 0.7) -- [ ] still scales it; x0.7 on the bar = measured size
		shakePitch = math.rad(L.pitch * la * math.cos(w + L.pitchPhase))
		shakeRoll = math.rad(L.roll * la * math.cos(w + L.rollPhase))
	else
		if a > 0 then state.shakeClock += dt end
		shakeRoll = math.rad(SHAKE.roll * a * math.sin(2 * math.pi * SHAKE.hz * state.shakeClock))
	end
	-- V2: tiny tilt toward the landing foot
	local stepRoll = math.rad(v.stepRoll * state.amp * math.sin(2 * math.pi * (state.phase - 0.375)))

	local rot = cam.CFrame.Rotation
	local eye = root.Position + yaw * eyeLocal + yaw.RightVector * dx + Vector3.yAxis * dy
	cam.CFrame = CFrame.new(eye) * rot
		* CFrame.Angles(0, 0, -math.rad(state.lean))
		* CFrame.Angles(0, 0, shakeRoll - stepRoll)
	-- swing from lower on the screen: adds a matching sideways turn.
	-- The game's camera reads its angle back next frame, so only the change is added.
	local t = math.tan(math.rad(cam.FieldOfView / 2))
	local pivotYaw = t * SHAKE.pivot * shakeRoll
	cam.CFrame *= CFrame.Angles(0, pivotYaw - state.lastYaw, 0) * CFrame.Angles(shakePitch - state.lastPitch, 0, 0)
	state.lastYaw = pivotYaw
	state.lastPitch = shakePitch
	cam.FieldOfView = FOV

	humanoid.AutoRotate = false
	root.CFrame = CFrame.new(root.Position) * yaw
end)

RunService:BindToRenderStep("LSTestArms", Enum.RenderPriority.Last.Value + 60, function()
	if not (state.on and chain and armModel and character and character.Parent) then
		if armModel then armModel.Parent = nil end
		return
	end
	local cam = workspace.CurrentCamera
	armModel.Parent = cam
	solveArms(cam)
end)

------------------------------------------------------------------
-- Keys
------------------------------------------------------------------
UIS.InputBegan:Connect(function(input, processed)
	if processed then return end
	local key = input.KeyCode
	if key == Enum.KeyCode.K then
		state.version = state.version % 5 + 1
	elseif key == Enum.KeyCode.J then
		state.arms5 = not state.arms5
	elseif key == Enum.KeyCode.O then
		state.on = not state.on
		if not state.on then restoreOld() end
	elseif key == Enum.KeyCode.RightBracket then
		SHAKE.scale = math.min(5, SHAKE.scale + 0.1)
	elseif key == Enum.KeyCode.LeftBracket then
		SHAKE.scale = math.max(0, SHAKE.scale - 0.1)
	elseif key == Enum.KeyCode.Equals then
		SHAKE.pivot = math.min(2, SHAKE.pivot + 0.25)
	elseif key == Enum.KeyCode.Minus then
		SHAKE.pivot = math.max(0, SHAKE.pivot - 0.25)
	else
		return
	end
	updateLabel()
end)

updateLabel()
