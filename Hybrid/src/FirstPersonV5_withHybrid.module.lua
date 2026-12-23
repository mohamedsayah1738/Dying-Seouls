-- First person sprint camera and arms (V5, approved 21 Dec 2026).
-- Numbers measured from the Last Sunrise recordings. ParkourClient drives it:
--   step(dt, weight, mode) speed and stride clocks; weight is 0 in the air, in parkour moves and on impacts;
--                          mode is ParkourClient's mode ("Normal", "Move", "Hang", "Slide")
--   averageEye(rel), sway() eye averaged over one stride, plus the measured head sway (root space)
--   turn(dt, leanWeight)   shake + step roll + strafe lean, put on in ParkourRoll and taken off each frame
-- The arms draw themselves after the camera is final.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local V5 = {
	walk = 4.8, sprint = 13.5, -- speed range the running motion scales over
	stride = 0.683, -- seconds per stride (left + right)
	fov = 80,
	side = {-0.0857 * 0.85, -0.0884 * 0.85, 0.0033 * 0.85, 0.0134 * 0.85}, -- studs: cos p, sin p, cos 2p, sin 2p (+ right)
	up = {0, 0, 0.0702 * 0.65, -0.0694 * 0.65}, -- studs (+ up), both steps even
	stepRoll = 0.1, -- degrees toward the landing foot
	shake = {pitch = 0.40, roll = 0.25, pitchPhase = math.rad(71.3 + 180), rollPhase = math.rad(-31.5)}, -- 5 waves every two strides
	strafeLean = 5.1, -- degrees, A/D
	arms = {
		len = 0.27, -- part of the stride each hand is up
		shoulder = Vector3.new(1.0, -0.85, -0.1 - 0.25), -- camera space, shoulder offset -0.25
		off = 0.55,
		R = {peakTop = 0.71, x = 0.78, start = 0.0},
		L = {peakTop = 0.71, x = 0.20, start = 0.5},
	},
}


-- V6 arms (test): hand paths measured from Last Sunrise 1221 (1).mp4 0:05-0:08.3.
-- keys = {stride phase, screen x (0 left .. 1 right), screen y of the hand's top edge (0 top .. 1 bottom), hand roll deg}
local V6 = {
	R = {
		keys = {
			-- swing timing compressed x0.82 after comparing 8 strides with LS (peak +0.10 s, on screen 0.20 s)
			{-0.071, 0.885, 1.15, 7}, {-0.03, 0.866, 0.846, 7}, {0.0192, 0.831, 0.735, 8},
			{0.052, 0.811, 0.704, 11}, {0.093, 0.783, 0.693, 15}, {0.134, 0.765, 0.805, 17},
			{0.1832, 0.723, 0.946, 17}, {0.2242, 0.697, 1.078, 9}, {0.2652, 0.69, 1.247, 9},
		},
		shoulder = Vector3.new(1.5, -1.3, -0.35), -- wide and low: the forearm comes in from the screen corner
		twist = 30, -- thumb side toward the camera, so the hand reads as a fist like LS
		reach = 0.82, -- elbow a little bent: the right hand comes closer and reads bigger, like LS
	},
	L = {
		keys = {
			{0.42, 0.14, 1.15, 0}, {0.47, 0.16, 0.84, 0}, {0.53, 0.17, 0.85, 0},
			{0.57, 0.235, 0.7, 7}, {0.62, 0.259, 0.654, 19}, {0.68, 0.282, 0.867, 42},
			{0.72, 0.312, 1.074, 15}, {0.77, 0.32, 1.2, 10}, {0.82, 0.32, 1.25, 10},
		},
		shoulder = Vector3.new(1.5, -1.3, -0.35), -- wide and low: the forearm comes in from the screen corner
		twist = 30, -- degrees about the forearm; thumb side toward the camera
	},
	off = 0.55, -- wrist below the hand's top edge (studs, at the arm's depth)
	spring = 36, damping = 0.7, -- hand follow-through (rad/s, damping ratio)
	push = 0.04, lift = 0.02, -- shoulder comes forward and up with its hand (upper body turn)
	lead = 0.03, -- keys are read this far ahead so the spring's lag lands the hand on time
	turnLag = 0.00015, -- hands trail the turn: screen width per degree/s
	turnLagMax = 0.04, -- most they trail (screen width)
	sideLimit = 0.42, -- a hand never goes past this far from its own edge toward the middle
	flex = 0.05, -- wrist bends against the hand's vertical speed (rad per stud/s)
	reach = 0.97, -- how straight the arm is at the hand's position (lower = hand closer to the camera, bigger)
	fistScale = 1.3, -- Blender fist size against the R15 2.0 hand
	poleOut = 0.9, -- elbow points outward, so the forearm runs diagonally (V5: 0.2)
}

-- V6 test: first person fist and sleeve made in Blender (FPArmMeshes). Built once on the client.
local AssetService = game:GetService("AssetService")
local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64MAP = {}
for i = 1, 64 do B64MAP[string.byte(B64, i)] = i - 1 end
local function unb64(s)
	local pad = 0
	if s:sub(-2) == "==" then pad = 2 elseif s:sub(-1) == "=" then pad = 1 end
	local n = #s // 4 * 3 - pad
	local out = buffer.create(n)
	local o = 0
	for i = 1, #s, 4 do
		local a, b, c, d = string.byte(s, i, i + 3)
		local v = B64MAP[a] * 262144 + B64MAP[b] * 4096 + (B64MAP[c] or 0) * 64 + (B64MAP[d] or 0)
		if o < n then buffer.writeu8(out, o, v // 65536) end
		if o + 1 < n then buffer.writeu8(out, o + 1, (v // 256) % 256) end
		if o + 2 < n then buffer.writeu8(out, o + 2, v % 256) end
		o += 3
	end
	return out
end
local FPShapes = {} -- [kind][side] = {part = MeshPart, offset = Vector3}
local function buildShape(kind, mirror)
	local d = require(script.Parent:WaitForChild("FPArmMeshes"))[kind]
	local vb = unb64(d.verts)
	local pos, lo, hi = {}, Vector3.one * 1e9, -Vector3.one * 1e9
	for i = 0, d.nv - 1 do
		local x, y, z
		if d.packed then
			local span = d.hi - d.lo
			x = d.lo.X + buffer.readbits(vb, i * 30, 10) / 1023 * span.X
			y = d.lo.Y + buffer.readbits(vb, i * 30 + 10, 10) / 1023 * span.Y
			z = d.lo.Z + buffer.readbits(vb, i * 30 + 20, 10) / 1023 * span.Z
		else
			x, y, z = buffer.readi16(vb, i * 6) / 20000, buffer.readi16(vb, i * 6 + 2) / 20000, buffer.readi16(vb, i * 6 + 4) / 20000
		end
		local p = Vector3.new(mirror and -x or x, y, z)
		pos[i] = p
		lo, hi = lo:Min(p), hi:Max(p)
	end
	local tris = {}
	if d.tris == "" then -- the sleeve is a ring grid, 18 around
		local rings = d.nv // 18
		for r = 0, rings - 2 do
			for i = 0, 17 do
				local j = (i + 1) % 18
				local a, b, c, e = r * 18 + i, r * 18 + j, (r + 1) * 18 + j, (r + 1) * 18 + i
				table.insert(tris, {a, b, c}) table.insert(tris, {a, c, e})
			end
		end
	else
		local tb = unb64(d.tris)
		for t = 0, d.nt - 1 do
			if d.packed then
				table.insert(tris, {buffer.readbits(tb, t * 33, 11), buffer.readbits(tb, t * 33 + 11, 11), buffer.readbits(tb, t * 33 + 22, 11)})
			else
				table.insert(tris, {buffer.readu16(tb, t * 6), buffer.readu16(tb, t * 6 + 2), buffer.readu16(tb, t * 6 + 4)})
			end
		end
	end
	local center = (lo + hi) / 2
	local flip = mirror
	if Players.LocalPlayer:GetAttribute("FPFlip") then flip = not flip end
	local em = AssetService:CreateEditableMesh()
	local ids = {}
	local function vid(i)
		if d.flat then return em:AddVertex(pos[i] - center) end
		if not ids[i] then ids[i] = em:AddVertex(pos[i] - center) end
		return ids[i]
	end
	-- shade: a little darker along the finger lines and the palm crease (multiplies the skin colour)
	local shadeOf
	if d.shade then
		local sb = unb64(d.shade)
		local cache = {}
		shadeOf = function(i)
			local s = buffer.readu8(sb, i)
			if not cache[s] then cache[s] = em:AddColor(Color3.new(s / 255, s / 255, s / 255), 1) end
			return cache[s]
		end
	end
	for _, t in tris do
		local a, b, c = vid(t[1]), vid(t[2]), vid(t[3])
		local f
		if flip then f = em:AddTriangle(a, c, b) else f = em:AddTriangle(a, b, c) end
		if shadeOf then
			if flip then
				em:SetFaceColors(f, {shadeOf(t[1]), shadeOf(t[3]), shadeOf(t[2])})
			else
				em:SetFaceColors(f, {shadeOf(t[1]), shadeOf(t[2]), shadeOf(t[3])})
			end
		end
	end
	if kind == "sleeve" then
		-- inside of the sleeve too (own vertices so it shades as its own surface): seen when the arms are up in a climb
		local inner = {}
		local function vin(i)
			if not inner[i] then inner[i] = em:AddVertex(pos[i] - center) end
			return inner[i]
		end
		for _, t in tris do
			local a, b, c = vin(t[1]), vin(t[2]), vin(t[3])
			if flip then em:AddTriangle(a, b, c) else em:AddTriangle(a, c, b) end
		end
	end
	local part = AssetService:CreateMeshPartAsync(Content.fromObject(em))
	part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch, part.CastShadow = true, false, false, false, false
	part.Name = "FP_" .. kind
	return {part = part, offset = center}
end
task.spawn(function()
	for _, kind in {"fist", "sleeve"} do
		FPShapes[kind] = {}
		for _, k in {1, -1} do
			local ok, res = pcall(buildShape, kind, k == -1)
			if ok then FPShapes[kind][k] = res else warn("FP " .. kind .. " build failed: " .. tostring(res)) end
		end
	end
end)

local Module = {}
Module.__index = Module
Module.V6 = V6
Module.Settings = V5

local function turnBetween(a, b)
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

function Module.new(character, humanoid, root)
	local self = setmetatable({}, Module)
	self.character, self.humanoid, self.root = character, humanoid, root
	self.phase, self.phase2, self.amp, self.weight = 0, 0, 0, 0
	self.leanFast, self.leanSlow = 0, 0
	self.buf = {}
	self.armsHidden = false
	self.fpParts = {}
	self.armConn = "FirstPersonV5Arms"
	RunService:BindToRenderStep(self.armConn, Enum.RenderPriority.Last.Value + 60, function()
		self:_drawArms()
	end)
	return self
end

-- speed -> how much running motion, and the stride clocks
function Module:step(dt, weight, mode)
	self.mode = mode
	local v = self.root.AssemblyLinearVelocity
	local hs = Vector3.new(v.X, 0, v.Z).Magnitude
	self.amp = math.clamp((hs - V5.walk) / (V5.sprint - V5.walk), 0, 1)
	self.weight = weight
	if self.amp > 0 then
		self.phase = (self.phase + dt / V5.stride) % 1
		self.phase2 = (self.phase2 + dt / (2 * V5.stride)) % 1
	end
end

-- rel: the eye point ParkourClient worked out (root space). Returns it averaged over one stride,
-- so the run animation's own bounce drops out and only the measured sway is left.
function Module:averageEye(rel)
	local now = os.clock()
	local buf = self.buf
	table.insert(buf, {now, rel})
	while #buf > 1 and now - buf[1][1] > V5.stride do table.remove(buf, 1) end
	local sum = Vector3.zero
	for _, b in buf do sum += b[2] end
	return sum / #buf
end

function Module:resetEye()
	table.clear(self.buf)
end

-- head sway from the measured harmonics (root space, added after ParkourClient's smoothing)
function Module:sway()
	local a = self.amp * self.weight
	if a <= 0 then return Vector3.zero end
	local p = 2 * math.pi * self.phase
	local c1, s1, c2, s2 = math.cos(p), math.sin(p), math.cos(2 * p), math.sin(2 * p)
	local dx = (V5.side[1] * c1 + V5.side[2] * s1 + V5.side[3] * c2 + V5.side[4] * s2) * a
	local dy = (V5.up[1] * c1 + V5.up[2] * s1 + V5.up[3] * c2 + V5.up[4] * s2) * a
	return Vector3.new(dx, dy, 0)
end

-- view turn for this frame (picture only; ParkourClient takes it off again before the next frame)
function Module:turn(dt, leanWeight)
	local target = 0
	if not UIS:GetFocusedTextBox() then
		if UIS:IsKeyDown(Enum.KeyCode.D) then target += V5.strafeLean end
		if UIS:IsKeyDown(Enum.KeyCode.A) then target -= V5.strafeLean end
	end
	target *= leanWeight
	self.leanFast += (target - self.leanFast) * (1 - math.exp(-dt / 0.15))
	self.leanSlow += (target - self.leanSlow) * (1 - math.exp(-dt / 0.6))
	local lean = 0.75 * self.leanFast + 0.25 * self.leanSlow

	local a = self.amp * self.weight
	local w = 2 * math.pi * 5 * self.phase2
	local S = V5.shake
	local pitch = math.rad(S.pitch * a * math.cos(w + S.pitchPhase))
	local roll = math.rad(S.roll * a * math.cos(w + S.rollPhase))
	local step = math.rad(V5.stepRoll * a * math.sin(2 * math.pi * (self.phase - 0.375)))
	if math.abs(lean) < 1e-4 and a <= 0 then return nil end
	return CFrame.Angles(0, 0, -math.rad(lean)) * CFrame.Angles(0, 0, roll - step) * CFrame.Angles(pitch, 0, 0)
end

------------------------------------------------------------------
-- Arms
------------------------------------------------------------------
local ARM_NAMES = {"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand"}

function Module:_buildArms()
	local character = self.character
	for _, n in ARM_NAMES do
		if not character:FindFirstChild(n) then return false end
	end
	if self.armModel then self.armModel:Destroy() end
	local model = Instance.new("Model")
	model.Name = "FirstPersonArms"
	local h = Instance.new("Humanoid")
	h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	h.Parent = model
	for _, o in character:GetChildren() do
		if o:IsA("Shirt") or o:IsA("BodyColors") then o:Clone().Parent = model end
	end
	local chain = {}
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
			p.Parent = model
			ch.parts[n] = p
		end
		table.insert(chain, ch)
	end
	self.armModel, self.chain = model, chain
	self.bodyArms = {}
	for _, n in ARM_NAMES do
		local p = character:FindFirstChild(n)
		if p then table.insert(self.bodyArms, p) end
	end
	return true
end

function Module:_drawArms()
	local cam = workspace.CurrentCamera
	local a = self.amp * self.weight
	local hold = Players.LocalPlayer:GetAttribute("V6Hold") -- TEST ONLY: freeze the stride phase to look at a pose
	if hold then a = 1 self.phase = hold end
	local fp = Players.LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson
	local active = fp and a > 0.01 and self.character.Parent
	-- V6: when speed hovers around walking speed (pushing into a wall) the arms used to flicker on and off;
	-- keep them for a moment so they lower instead of popping
	local av = Players.LocalPlayer:GetAttribute("ArmsVersion")
	local v6 = av == "V6" or av == "V7" or av == "Hybrid" -- V7 and Hybrid keep the V6d hold and handover
	if v6 and fp and self.character.Parent then
		-- the hold is only for normal movement (pushing into a wall makes the speed hover, a jump take-off dips it);
		-- slide, vault, climb and hang let go at once so the real arms are there before the hands touch anything
		local traversal = self.mode ~= nil and self.mode ~= "Normal"
		local now = os.clock()
		if traversal then
			active = false
			self.v6Seen = nil
		elseif active then
			self.v6Seen = now
		elseif self.v6Seen and now - self.v6Seen < 0.25 then
			active = true
		end
	end
	if not active then
		if self.armModel then self.armModel.Parent = nil end
		self.v6 = nil -- V6: hands start fresh next time instead of springing from where they were
		self.v7 = nil
		self.hy = nil
		if self.armsHidden then
			for _, p in self.bodyArms do p.LocalTransparencyModifier = 0 end
			self.armsHidden = false
		end
		-- V6: keep the charcoal sleeves on the real arms (climb, vault, slide, air)
		self:_bodySleeves(v6 and fp and self.character.Parent ~= nil)
		return
	end
	-- (re)build if the avatar's arm parts were swapped since last time
	if not self.chain or self.bodyArms[1].Parent ~= self.character then
		if not self:_buildArms() then return end
	end
	self:_bodySleeves(false)
	-- these arms replace the real ones while running
	for _, p in self.bodyArms do p.LocalTransparencyModifier = 1 end
	self.armsHidden = true
	self.armModel.Parent = cam

	if av == "V7" then
		self:_solveV7(cam, a)
		return
	end
	for _, ch in self.chain do -- V7 may draw a longer forearm; other versions use the normal one
		if ch.lsize and ch.parts[ch.l].Size ~= ch.lsize then ch.parts[ch.l].Size = ch.lsize end
	end
	if av == "Hybrid" then
		self:_solveHybrid(cam, a)
		return
	end
	if av == "V6" then
		self:_solveV6(cam, a)
		return
	end
	self.v6 = nil
	for _, ch in self.chain do self:_fpCover(self.fpParts, self.armModel, ch, ch.parts, false, true) end
	local A = V5.arms
	local vp = cam.ViewportSize
	local aspect = vp.X / vp.Y
	local t = math.tan(math.rad(cam.FieldOfView / 2))
	for _, ch in self.chain do
		local k = ch.k
		local cfg = k == 1 and A.R or A.L
		local shoulder = Vector3.new(k * A.shoulder.X, A.shoulder.Y, A.shoulder.Z)
		local a1 = (ch.el - ch.sh).Magnitude
		local a2 = (ch.wr - ch.fe).Magnitude
		local reach = (a1 + a2) * 0.97
		local function wristAt(D)
			local top = (1 - 2 * cfg.peakTop) * D * t
			local cx = (2 * cfg.x - 1) * D * t * aspect
			return Vector3.new(cx, top - A.off, -D)
		end
		local lo, hi = 0.2, 3
		for _ = 1, 20 do
			local m = (lo + hi) / 2
			if (wristAt(m) - shoulder).Magnitude < reach then lo = m else hi = m end
		end
		local peakW = wristAt(lo)
		local restW = Vector3.new(k * 1.2, -2.4, -0.2)
		local wrist = restW:Lerp(peakW, bumpAt(self.phase, cfg.start, A.len) * a)
		local d = wrist - shoulder
		local dl = math.clamp(d.Magnitude, math.abs(a1 - a2) + 0.01, a1 + a2 - 0.005)
		local axis = d.Unit
		wrist = shoulder + axis * dl
		local pole = Vector3.new(0.2 * k, -0.7, 0.7)
		local along = (dl * dl + a1 * a1 - a2 * a2) / (2 * dl)
		local perp = (pole - axis * pole:Dot(axis)).Unit
		local elbow = shoulder + axis * along + perp * math.sqrt(math.max(0, a1 * a1 - along * along))
		local upper = CFrame.new(shoulder) * turnBetween(ch.el - ch.sh, elbow - shoulder) * CFrame.new(-ch.sh)
		local foreR = turnBetween(ch.wr - ch.fe, wrist - elbow)
		local e = cam.CFrame
		ch.parts[ch.u].CFrame = e * upper
		ch.parts[ch.l].CFrame = e * CFrame.new(elbow) * foreR * CFrame.new(-ch.fe)
		ch.parts[ch.h].CFrame = e * CFrame.new(wrist) * foreR * CFrame.new(-ch.gr)
	end
end

local function keyAt(keys, ph)
	-- phase relative to the first key, wrapped
	local p0 = keys[1][1]
	local p = ((ph - p0) % 1) + p0
	local n = #keys
	if p <= keys[1][1] or p >= keys[n][1] then
		local dOut = p >= keys[n][1] and (p - keys[n][1]) or (keys[1][1] - p)
		local dIn = p >= keys[n][1] and (keys[1][1] + 1 - p) or (p + 1 - keys[n][1])
		local k = (dOut < dIn) and (p >= keys[n][1] and keys[n] or keys[1]) or (p >= keys[n][1] and keys[1] or keys[n])
		return k[2], k[3], k[4], math.min(dOut, dIn)
	end
	for i = 1, n - 1 do
		local a, b = keys[i], keys[i + 1]
		if p >= a[1] and p <= b[1] then
			local u = (p - a[1]) / (b[1] - a[1])
			local pa, pb = keys[math.max(1, i - 1)], keys[math.min(n, i + 2)]
			local function cr(j)
				local p0_, p1_, p2_, p3_ = pa[j], a[j], b[j], pb[j]
				return 0.5 * ((2 * p1_) + (-p0_ + p2_) * u + (2 * p0_ - 5 * p1_ + 4 * p2_ - p3_) * u * u + (-p0_ + 3 * p1_ - 3 * p2_ + p3_) * u * u * u)
			end
			return cr(2), cr(3), cr(4), 0
		end
	end
	return keys[n][2], keys[n][3], keys[n][4], 0
end

function Module:_solveV6(cam, a)
	local now = os.clock()
	local st = self.v6
	if not st then
		st = {t = now, look = cam.CFrame.LookVector, yawRate = 0, side = {}}
		self.v6 = st
	end
	local dt = math.clamp(now - st.t, 1 / 240, 1 / 20)
	st.t = now
	-- turning speed (deg/s), smoothed
	local l0, l1 = st.look, cam.CFrame.LookVector
	local f0, f1 = Vector3.new(l0.X, 0, l0.Z), Vector3.new(l1.X, 0, l1.Z)
	local yaw = 0
	if f0.Magnitude > 1e-3 and f1.Magnitude > 1e-3 then
		f0, f1 = f0.Unit, f1.Unit
		yaw = math.deg(math.atan2(f0:Cross(f1).Y, f0:Dot(f1))) / dt
	end
	st.look = l1
	st.yawRate += (yaw - st.yawRate) * (1 - math.exp(-dt / 0.08))

	local vp = cam.ViewportSize
	local aspect = vp.X / vp.Y
	local t = math.tan(math.rad(cam.FieldOfView / 2))
	for _, ch in self.chain do
		local k = ch.k
		local cfg = k == 1 and V6.R or V6.L
		local tune = Players.LocalPlayer:GetAttribute("V6Lead")
		local sx, sy, roll, out = keyAt(cfg.keys, self.phase + (tune or V6.lead))
		-- inertia in turns: the hands trail behind, but stay on their own side of the screen
		sx += math.clamp(st.yawRate * V6.turnLag, -V6.turnLagMax, V6.turnLagMax) * a
		if k == 1 then sx = math.max(sx, 1 - V6.sideLimit) else sx = math.min(sx, V6.sideLimit) end
		local env = math.clamp(1 - out / 0.1, 0, 1)
		env = env * env * (3 - 2 * env)
		local e = env * a
		local sh0 = Players.LocalPlayer:GetAttribute(k == 1 and "V6RShoulder" or "V6LShoulder") or cfg.shoulder
		local shoulder = Vector3.new(k * sh0.X, sh0.Y + V6.lift * e, sh0.Z - V6.push * e)
		local a1 = (ch.el - ch.sh).Magnitude
		local a2 = (ch.wr - ch.fe).Magnitude
		local reach = (a1 + a2) * (cfg.reach or V6.reach)
		local function wristAt(D)
			return Vector3.new((2 * sx - 1) * D * t * aspect, (1 - 2 * sy) * D * t - V6.off, -D)
		end
		local lo, hi = 0.2, 3
		for _ = 1, 20 do
			local m = (lo + hi) / 2
			if (wristAt(m) - shoulder).Magnitude < reach then lo = m else hi = m end
		end
		local restW = Vector3.new(k * 1.2, -2.4, -0.2)
		local target = restW:Lerp(wristAt(lo), e)
		-- follow-through: the hand chases its target on a slightly loose spring
		local s = st.side[k]
		if not s then s = {p = target, v = Vector3.zero} st.side[k] = s end
		local w, z = V6.spring, V6.damping
		local acc = (target - s.p) * (w * w) - s.v * (2 * z * w)
		s.v += acc * dt
		s.p += s.v * dt
		local wrist = s.p
		local d = wrist - shoulder
		local dl = math.clamp(d.Magnitude, math.abs(a1 - a2) + 0.01, a1 + a2 - 0.005)
		local axis = d.Unit
		wrist = shoulder + axis * dl
		local pole = Vector3.new(V6.poleOut * k, -0.7, 0.7)
		local along = (dl * dl + a1 * a1 - a2 * a2) / (2 * dl)
		local perp = (pole - axis * pole:Dot(axis)).Unit
		local elbow = shoulder + axis * along + perp * math.sqrt(math.max(0, a1 * a1 - along * along))
		local upper = CFrame.new(shoulder) * turnBetween(ch.el - ch.sh, elbow - shoulder) * CFrame.new(-ch.sh)
		local foreR = turnBetween(ch.wr - ch.fe, wrist - elbow)
		local flex = math.clamp(-s.v.Y * V6.flex, -0.3, 0.3)
		local wristTurn = CFrame.fromAxisAngle(Vector3.zAxis, math.rad(roll * k)) * CFrame.fromAxisAngle(Vector3.xAxis, flex)
		local twist = CFrame.fromAxisAngle(Vector3.yAxis, math.rad((cfg.twist or 0) * k))
		local ec = cam.CFrame
		ch.parts[ch.u].CFrame = ec * upper
		ch.parts[ch.l].CFrame = ec * CFrame.new(elbow) * foreR * CFrame.new(-ch.fe)
		ch.parts[ch.h].CFrame = ec * CFrame.new(wrist) * wristTurn * foreR * twist * CFrame.new(-ch.gr)
		self:_fpCover(self.fpParts, self.armModel, ch, ch.parts, true, true)
	end
end

-- V7 arms (test, 22 Dec 2026): plain Roblox 2.0 hands and forearms.
-- Hand paths re-measured from Last Sunrise 1221 (1).mp4 4.5-8.3 s frame by frame (both hands peak at the same height,
-- the right hand close and big with its forearm below the screen, the left smaller with its forearm across the corner).
-- keys = {stride phase, screen x (0 left .. 1 right), screen y of the hand's top edge (0 top .. 1 bottom), hand roll deg}
-- pole = {stride phase, elbow out, elbow down, elbow forward} (camera space, out is away from the middle)
-- twist = {stride phase, forearm roll deg, 0, 0}
local V7 = {
	R = {
		keys = {
			{-0.157, 0.94, 1.34, 8}, {-0.102, 0.935, 1.16, 9}, {-0.053, 0.915, 0.97, 11},
			{-0.004, 0.865, 0.765, 13}, {0.045, 0.82, 0.69, 16}, {0.094, 0.795, 0.693, 19},
			{0.143, 0.78, 0.76, 21}, {0.192, 0.755, 0.905, 19}, {0.241, 0.745, 1.12, 15}, {0.296, 0.735, 1.32, 12},
		},
		pole = {
			{-0.157, 0.35, -1.0, 0.15}, {-0.004, 0.25, -1.0, 0.35}, {0.094, 0.45, -0.85, 0.45},
			{0.192, 0.9, -0.6, 0.3}, {0.296, 0.8, -0.8, 0.0},
		},
		-- forearm roll: thumb side toward the camera so the 2.0 hand reads as a fist, not an open hook
		twist = {{-0.157, -15, 0, 0}, {0.045, -8, 0, 0}, {0.192, 8, 0, 0}, {0.296, 0, 0, 0}},
		shoulder = Vector3.new(1.0, -1.6, -0.38), -- under the camera: the forearm comes up from below the screen
		reach = 0.93, -- sets how far away the hand is: about 4.8% of the screen at the top, like LS
	},
	L = {
		keys = {
			-- round 4: the hand travels in across the screen like LS (0.14 -> 0.28) instead of rising in the corner
			{0.353, 0.11, 1.32, -16}, {0.408, 0.13, 1.04, -15}, {0.457, 0.16, 0.85, -12},
			{0.506, 0.205, 0.71, -5}, {0.555, 0.245, 0.65, 5}, {0.604, 0.275, 0.66, 15},
			{0.653, 0.30, 0.75, 24}, {0.702, 0.315, 0.90, 20}, {0.751, 0.32, 1.12, 14}, {0.806, 0.32, 1.32, 10},
		},
		pole = {
			{0.353, 1.0, -0.5, 0.3}, {0.506, 1.2, -0.3, 0.5}, {0.604, 1.3, -0.2, 0.5},
			{0.702, 1.2, -0.4, 0.3}, {0.806, 1.0, -0.6, 0.1},
		},
		-- back of the hand and knuckles toward the camera, like the LS left fist (round 3; less roll showed the curled fingers as a hook)
		twist = {{0.353, -128, 0, 0}, {0.555, -120, 0, 0}, {0.702, -108, 0, 0}, {0.806, -116, 0, 0}},
		-- round 4: shoulder further in and forward so the hand can reach across; a little elbow may show at the bottom edge
		shoulder = Vector3.new(2.4, -1.9, -1.1),
		reach = 0.9,
		foreScale = 1.1, -- first person forearm drawn 10% longer (approved test); third person unchanged
		wristScale = 0.3, -- hand bends little against the forearm, so the wrist seam stays closed
		handTuck = 0.15,
		hideElbow = true,
	},
	off = 0.55, -- wrist below the hand's top edge (studs, at the arm's depth)
	spring = 34, damping = 0.62, -- hand follow-through (rad/s, damping ratio): a small overshoot at the top
	lead = 0.03, -- keys are read this far ahead so the spring's lag lands the hand on time
	-- shoulder drive: the shoulder pushes forward, in and up just before its hand (upper body turn),
	-- while the other shoulder goes back a little
	drive = {push = 0.24, inward = 0.10, lift = 0.06, lead = 0.035, len = 0.30, counter = 0.35},
	-- wrist follow-through: the wrist trails the hand's speed and snaps through at the top
	wrist = {spring = 22, damping = 0.42, flex = 0.07, side = 0.05, max = 0.5},
	turnLag = 0.00015, turnLagMax = 0.04, sideLimit = 0.42, -- same as V6
	elbowMargin = 0.0, -- elbow kept at or past the screen edge (round 4: was 0.06)
}
Module.V7 = V7

function Module:_solveV7(cam, a)
	local now = os.clock()
	local st = self.v7
	if not st then
		st = {t = now, look = cam.CFrame.LookVector, yawRate = 0, side = {}}
		self.v7 = st
	end
	local dt = math.clamp(now - st.t, 1 / 240, 1 / 20)
	st.t = now
	local l0, l1 = st.look, cam.CFrame.LookVector
	local f0, f1 = Vector3.new(l0.X, 0, l0.Z), Vector3.new(l1.X, 0, l1.Z)
	local yaw = 0
	if f0.Magnitude > 1e-3 and f1.Magnitude > 1e-3 then
		f0, f1 = f0.Unit, f1.Unit
		yaw = math.deg(math.atan2(f0:Cross(f1).Y, f0:Dot(f1))) / dt
	end
	st.look = l1
	st.yawRate += (yaw - st.yawRate) * (1 - math.exp(-dt / 0.08))

	local vp = cam.ViewportSize
	local aspect = vp.X / vp.Y
	local t = math.tan(math.rad(cam.FieldOfView / 2))
	local D = V7.drive
	-- how far each shoulder is driven forward right now (0..1), peaking just before its hand
	local function driveOf(cfg)
		local pk = cfg.keys[5][1]
		return bumpAt(self.phase + D.lead, pk - D.len / 2, D.len)
	end
	local drv = {[1] = driveOf(V7.R) * a, [-1] = driveOf(V7.L) * a}
	for _, ch in self.chain do
		local k = ch.k
		local cfg = k == 1 and V7.R or V7.L
		local ph = self.phase + V7.lead
		local sx, sy, roll, out = keyAt(cfg.keys, ph)
		sx += math.clamp(st.yawRate * V7.turnLag, -V7.turnLagMax, V7.turnLagMax) * a
		if k == 1 then sx = math.max(sx, 1 - V7.sideLimit) else sx = math.min(sx, V7.sideLimit) end
		local env = math.clamp(1 - out / 0.1, 0, 1)
		env = env * env * (3 - 2 * env)
		local e = env * a
		-- shoulder drive (own) minus a little of the other shoulder's drive (the chest turns)
		local dr = drv[k] - D.counter * drv[-k]
		local shoulder = Vector3.new(k * (cfg.shoulder.X - (cfg.driveInward or D.inward) * dr), cfg.shoulder.Y + D.lift * dr, cfg.shoulder.Z - D.push * dr)
		-- foreScale: first person only, the forearm is drawn this much longer (the real body is not touched)
		local fs = cfg.foreScale or 1
		local lp = ch.parts[ch.l]
		ch.lsize = ch.lsize or lp.Size
		local lsize = ch.lsize * Vector3.new(1, fs, 1)
		if lp.Size ~= lsize then lp.Size = lsize end
		local fe = Vector3.new(ch.fe.X, ch.fe.Y * fs, ch.fe.Z)
		local wr = Vector3.new(ch.wr.X, ch.wr.Y * fs, ch.wr.Z)
		local a1 = (ch.el - ch.sh).Magnitude
		local a2 = (wr - fe).Magnitude
		local reach = (a1 + a2) * cfg.reach
		local function wristAt(dd)
			return Vector3.new((2 * sx - 1) * dd * t * aspect, (1 - 2 * sy) * dd * t - V7.off, -dd)
		end
		-- furthest point along the hand's screen ray that the arm reaches (works with the shoulder in front too)
		local dir = wristAt(1) - wristAt(0)
		local q = shoulder - wristAt(0)
		local lo, hi = math.max(0.2, q:Dot(dir) / dir:Dot(dir)), 3
		for _ = 1, 20 do
			local m = (lo + hi) / 2
			if (wristAt(m) - shoulder).Magnitude < reach then lo = m else hi = m end
		end
		local restW = Vector3.new(k * 1.2, -2.4, -0.2)
		local target = restW:Lerp(wristAt(lo), e)
		local s = st.side[k]
		if not s then s = {p = target, v = Vector3.zero, f = Vector2.zero, fv = Vector2.zero} st.side[k] = s end
		local w, z = V7.spring, V7.damping
		s.v += ((target - s.p) * (w * w) - s.v * (2 * z * w)) * dt
		s.p += s.v * dt
		-- wrist trails the hand's speed (up/down = flex, sideways = side bend) on its own looser spring
		local W = V7.wrist
		local want = Vector2.new(math.clamp(-s.v.Y * W.flex, -W.max, W.max), math.clamp(s.v.X * k * W.side, -W.max, W.max))
		s.fv += ((want - s.f) * (W.spring * W.spring) - s.fv * (2 * W.damping * W.spring)) * dt
		s.f += s.fv * dt
		local wrist = s.p
		local d = wrist - shoulder
		local dl = math.clamp(d.Magnitude, math.abs(a1 - a2) + 0.01, a1 + a2 - 0.005)
		local axis = d.Unit
		wrist = shoulder + axis * dl
		-- elbow: keyed per phase (tucked under on the way up, flaring out on the follow-through)
		local po, pd, pf = keyAt(cfg.pole, ph)
		local pole = Vector3.new(po * k, pd, pf)
		local along = (dl * dl + a1 * a1 - a2 * a2) / (2 * dl)
		local perp = (pole - axis * pole:Dot(axis))
		perp = perp.Magnitude > 1e-4 and perp.Unit or Vector3.new(0, -1, 0)
		-- the 2.0 arm shows a gap at a bent elbow, so the elbow is kept off the screen: of the places it can be
		-- (a circle around the shoulder-wrist line) take the one nearest the keyed elbow that the camera can't see
		local r = math.sqrt(math.max(0, a1 * a1 - along * along))
		local c = shoulder + axis * along
		local side2 = axis:Cross(perp)
		local function elbowAt(th) return c + (perp * math.cos(th) + side2 * math.sin(th)) * r end
		local function hidden(p)
			if p.Z > -0.05 then return true end
			local m = V7.elbowMargin
			local ex = 0.5 + 0.5 * (p.X / -p.Z) / (t * aspect)
			local ey = 0.5 - 0.5 * (p.Y / -p.Z) / t
			return ex < -m or ex > 1 + m or ey > 1 + m
		end
		local thWant = 0
		if cfg.hideElbow and not hidden(elbowAt(0)) then
			for i = 1, 18 do
				local th = math.rad(10 * i)
				if hidden(elbowAt(th)) then thWant = th break end
				if hidden(elbowAt(-th)) then thWant = -th break end
			end
		end
		s.th = s.th and s.th + (thWant - s.th) * (1 - math.exp(-dt * 25)) or thWant
		local elbow = elbowAt(s.th)
		local upper = CFrame.new(shoulder) * turnBetween(ch.el - ch.sh, elbow - shoulder) * CFrame.new(-ch.sh)
		local foreR = turnBetween(wr - fe, wrist - elbow)
		local tw = keyAt(cfg.twist, ph)
		-- wristScale < 1: the hand bends less against the forearm, so the 2.0 wrist seam stays closed
		local ws = cfg.wristScale or 1
		local wristTurn = CFrame.fromAxisAngle(Vector3.zAxis, math.rad(roll * k * ws))
			* CFrame.fromAxisAngle(Vector3.xAxis, s.f.X * ws) * CFrame.fromAxisAngle(Vector3.zAxis, s.f.Y * k * ws)
		local twist = CFrame.fromAxisAngle(Vector3.yAxis, math.rad(tw * k))
		-- handTuck: the hand sits this far into the forearm so no gap opens at the wrist
		local handAt = wrist + (elbow - wrist).Unit * (cfg.handTuck or 0)
		local ec = cam.CFrame
		ch.parts[ch.u].CFrame = ec * upper
		ch.parts[ch.l].CFrame = ec * CFrame.new(elbow) * foreR * twist * CFrame.new(-fe)
		ch.parts[ch.h].CFrame = ec * CFrame.new(handAt) * wristTurn * foreR * twist * CFrame.new(-ch.gr)
		self:_fpCover(self.fpParts, self.armModel, ch, ch.parts, true, true)
	end
end

-- Hybrid test: the sprint swing is authored in Blender (Hybrid/FP_Hybrid_Rig.blend) and baked to camera-space
-- part CFrames (HybridSprintData). Blender owns the swing, shoulder drive, elbow, wrist and follow-through.
-- Roblox only adds what it can't know ahead: turning lag, sideways response and the sprint start/stop blend.
-- The camera is not touched here.
local HY = {
	align = 0.044, -- stride phase where the right hand tops out (measured against V7 with V6Hold, so the footsteps line up the same)
	turnLag = 0.00015, turnLagMax = 0.04, depth = 1.6, -- hands trail the view when turning (same amount as V7)
	strafe = 0.012, strafeMax = 0.08, -- hands trail sideways movement a little
	follow = 0.08, -- seconds for the trailing to settle
	rest = Vector3.new(0, -1.7, 0.4), -- where the arms sit below the screen when not sprinting
	blendIn = 0.12, blendOut = 0.10, -- start/stop blend (seconds)
}
Module.HY = HY
local hyData

function Module:_solveHybrid(cam, a)
	hyData = hyData or require(script.Parent:WaitForChild("HybridSprintData"))
	local now = os.clock()
	local st = self.hy
	if not st then
		st = {t = now, look = cam.CFrame.LookVector, yawRate = 0, e = 0, side = 0}
		self.hy = st
	end
	local dt = math.clamp(now - st.t, 1 / 240, 1 / 20)
	st.t = now
	local l0, l1 = st.look, cam.CFrame.LookVector
	local f0, f1 = Vector3.new(l0.X, 0, l0.Z), Vector3.new(l1.X, 0, l1.Z)
	local yaw = 0
	if f0.Magnitude > 1e-3 and f1.Magnitude > 1e-3 then
		f0, f1 = f0.Unit, f1.Unit
		yaw = math.deg(math.atan2(f0:Cross(f1).Y, f0:Dot(f1))) / dt
	end
	st.look = l1
	st.yawRate += (yaw - st.yawRate) * (1 - math.exp(-dt / 0.08))

	-- start/stop: the loop rises in from below and drops away instead of popping
	st.e += (a - st.e) * (1 - math.exp(-dt / (a > st.e and HY.blendIn or HY.blendOut)))
	local e = st.e
	local vp = cam.ViewportSize
	local t = math.tan(math.rad(cam.FieldOfView / 2))
	local lag = math.clamp(st.yawRate * HY.turnLag, -HY.turnLagMax, HY.turnLagMax) * 2 * HY.depth * t * (vp.X / vp.Y)
	local vel = cam.CFrame:VectorToObjectSpace(self.root.AssemblyLinearVelocity)
	local side = math.clamp(-vel.X * HY.strafe, -HY.strafeMax, HY.strafeMax)
	st.side += (lag + side - st.side) * (1 - math.exp(-dt / HY.follow))
	local ec = cam.CFrame * CFrame.new(Vector3.new(st.side * e, 0, 0) + HY.rest * (1 - e))

	local F, n = hyData.frames, hyData.samples
	local x = ((self.phase - HY.align + hyData.rPeakPhase) % 1) * n
	local i0 = math.floor(x)
	local fr = x - i0
	local A, B = F[i0 % n + 1], F[(i0 + 1) % n + 1]
	for _, ch in self.chain do
		local base = ch.k == 1 and 0 or 3
		for j, pn in {ch.u, ch.l, ch.h} do
			ch.parts[pn].CFrame = ec * A[base + j]:Lerp(B[base + j], fr)
		end
		self:_fpCover(self.fpParts, self.armModel, ch, ch.parts, false, true)
	end
end

-- V6 test: cover an arm with the Blender fist, the charcoal sleeve and a charcoal upper arm.
-- store/parent: where the cover parts live. parts: the arm parts being covered (first person model or the real body).
-- FPFist / FPSleeve attributes switch the fist and sleeves on and off.
local SLEEVE_COLOR = Color3.fromRGB(40, 40, 44)
function Module:_fpCover(store, parent, ch, parts, on, allowFist)
	local plr = Players.LocalPlayer
	local sleeveOn = on and plr:GetAttribute("FPSleeve") == true
	local fistOn = on and allowFist and plr:GetAttribute("FPFist") == true
	for _, kind in {"fist", "sleeve", "upper"} do
		local key = kind .. ch.k
		local base = parts[kind == "fist" and ch.h or kind == "sleeve" and ch.l or ch.u]
		local want = if kind == "fist" then fistOn else sleeveOn
		local shape = kind ~= "upper" and FPShapes[kind] and FPShapes[kind][ch.k]
		local p = store[key]
		if want and base and (shape or kind == "upper") then
			if not p or p.Parent ~= parent then
				if p then p:Destroy() end
				if kind == "upper" then
					p = base:Clone()
					for _, v in p:GetChildren() do
						if not v:IsA("DataModelMesh") then v:Destroy() end
					end
					pcall(function() p.TextureID = "" end)
					p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
				else
					p = shape.part:Clone()
				end
				if kind == "fist" then
					p.Color, p.Material = base.Color, Enum.Material.SmoothPlastic
				else
					p.Color, p.Material = SLEEVE_COLOR, Enum.Material.Fabric
				end
				p.LocalTransparencyModifier = 0
				p.Parent = parent
				store[key] = p
			end
			if kind == "upper" then
				p.CFrame = base.CFrame
			else
				local sc = kind == "fist" and V6.fistScale or 1
				if p.Size ~= shape.part.Size * sc then p.Size = shape.part.Size * sc end
				p.CFrame = base.CFrame * CFrame.new(shape.offset * sc)
			end
			base.LocalTransparencyModifier = 1
		elseif p and p.Parent then
			p.Parent = nil
			if base then base.LocalTransparencyModifier = 0 end
		end
	end
end

-- V6 test: charcoal sleeves on the character's real arms while the sprint arms are off (first person only)
function Module:_bodySleeves(on)
	if not on and not self.bodyCover then return end
	if on and not self.chain then
		if not self:_buildArms() then return end
	end
	if on and not self.bodyCover then
		self.bodyCover = Instance.new("Model")
		self.bodyCover.Name = "FirstPersonSleeves"
		self.bodyCoverParts = {}
	end
	self.bodyCover.Parent = on and workspace.CurrentCamera or nil
	for _, ch in self.chain do
		local parts = {}
		for _, n in {ch.u, ch.l, ch.h} do parts[n] = self.character:FindFirstChild(n) end
		self:_fpCover(self.bodyCoverParts, self.bodyCover, ch, parts, on, false)
	end
end

function Module:destroy()
	RunService:UnbindFromRenderStep(self.armConn)
	if self.armModel then self.armModel:Destroy() end
	if self.bodyCover then self.bodyCover:Destroy() end
	if self.armsHidden then
		for _, p in self.bodyArms do p.LocalTransparencyModifier = 0 end
	end
end

return Module
