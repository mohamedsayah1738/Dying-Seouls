local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Parkour.Config)
local fallEvent = ReplicatedStorage.Parkour:WaitForChild("Fall")

local player = Players.LocalPlayer
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")
local camera = workspace.CurrentCamera
local movementAnimations = require(script.Parent:WaitForChild("MovementAnimations"))(humanoid)
-- first person sprint camera and arms (V5)
local fpv5 = require(ReplicatedStorage.Parkour:WaitForChild("FirstPersonV5")).new(character, humanoid, root)
local v5Weight = 0
-- slide V3: room under low solid things. SlideVersion "V2" on ReplicatedStorage.Parkour turns all of it off
local clearance = require(ReplicatedStorage.Parkour:WaitForChild("SlideClearance"))(character, humanoid, root)
local function slideV3()
	return not ReplicatedStorage.Parkour:GetAttribute("OldSlide") and ReplicatedStorage.Parkour:GetAttribute("SlideVersion") ~= "V2"
end
local jumpFP = require(ReplicatedStorage.Parkour:WaitForChild("JumpFP")).new(character, humanoid, root, fpv5, movementAnimations.jump)
-- Speed Vault 01: legs and hand in first person. "OldVault" on ReplicatedStorage.Parkour turns all of the new vault off
local vaultFP = require(ReplicatedStorage.Parkour:WaitForChild("VaultFP")).new(character, humanoid, root, fpv5, movementAnimations.speedVault, movementAnimations.links)
local vaultFP2 = require(ReplicatedStorage.Parkour:WaitForChild("VaultFP2")).new(character, humanoid, root, fpv5, movementAnimations.speedVault2, movementAnimations.links)
-- Low Vault 01: the vault at walking speed. LowVaultVersion "old" on ReplicatedStorage.Parkour brings the earlier one back
local LowVault = require(ReplicatedStorage.Parkour:WaitForChild("LowVault01"))
local lowVaultFP = require(ReplicatedStorage.Parkour:WaitForChild("LowVaultFP")).new(character, humanoid, root, movementAnimations.lowVault, movementAnimations.links)
-- Low Vault 01 with the final corrections. LowVaultVersion "01" brings back the version before them
local LowVaultFinal = require(ReplicatedStorage.Parkour:WaitForChild("LowVault01Final"))
local lowVaultFPFinal = require(ReplicatedStorage.Parkour:WaitForChild("LowVaultFPFinal")).new(character, humanoid, root, movementAnimations.lowVaultFinal, movementAnimations.links)

humanoid.UseJumpPower = false
humanoid.JumpHeight = Config.JumpHeight
humanoid.WalkSpeed = Config.Walk
-- Roblox's own ladder climbing grabs railings and pipes, we handle climbing ourselves
humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.FilterDescendantsInstances = { character }
rayParams.RespectCanCollide = true

local UP = Vector3.yAxis

-- state ------------------------------------------------------------------
local mode = "Normal" -- Normal, Move, Hang, Slide
local stamina = Config.Stamina.Max
local lastDrain = 0
local sprintHeld = false
local crouchHeld = false
local crouchPressedAt = -10
local speed = Config.Walk
local airVel = nil
local peakY = nil
local lastSlide = -10
local lastDrop = -10
local hang = nil
local hangApproach
local vaultProgress
local pullProgress
local pullStart = 0
local postVault = nil
local rollApplied = nil
local slideEyeY = nil
local SLIDE_EYE_Y = -0.4 -- eye height in the slide, measured from the body centre (about 2.6 studs off the ground)
local SLIDE_EYE_Z = -0.35 -- eye sits this far in front of the body centre, over the hips so the legs run out in front
local VAULT_EYE_DROP = 0.7 -- first person vault: eyes go this much lower going over, so the wall top and hand stay in view
local VAULT_EYE_BACK = 0.35 -- and this much further back toward the wall
local CLIMB_LOOK_UP = math.rad(30) -- first person wall climb: look up at the edge while the hands reach and grab,
-- then look down a little at the hands on top during the pull-up, then level
local function smooth01(x)
	x = math.clamp(x, 0, 1)
	return x * x * (3 - 2 * x)
end
local catchStart, climbStart = nil, nil
local FALL_LOOK = math.rad(58)
local FALL_EYE_FORWARD = 0.35 -- eyes move out in front while falling so looking down shows the legs and feet, not the chest -- first person: falling fast, the view tips down toward your feet and the ground (DL1 drops)
local LAND_NOD = math.rad(12)  -- big landing without a roll: the view nods down hard, then comes back up
local fallLook = 0
local landNod = nil
local CLIMB_EYE_DROP = 1.0 -- eyes this much lower while reaching for the edge, so the edge and hands are above you like DL1
local climbUp = 0 -- -1..1: how much the climb camera looks up (+) or down (-) right now
local function climbCurve()
	if mode ~= "Move" or not (hangApproach or pullProgress) then
		catchStart, climbStart = nil, nil
		return 0
	end
	local nowT = os.clock()
	climbStart = climbStart or nowT
	local up
	if hangApproach then
		catchStart = catchStart or nowT
		up = smooth01((nowT - catchStart) / math.max(0.12, hangApproach * 0.5))
	else
		catchStart = nil
		local p = pullProgress
		up = 1 - 1.35 * smooth01(p / 0.25) + 0.35 * smooth01((p - 0.45) / 0.3)
	end
	return math.min(up, smooth01((nowT - climbStart) / 0.15))
end
local rollT = nil
local eyeRel = nil
local hardLand = nil
-- letting go of the keys while running: slow down over a short skid instead of stopping dead
local skid = nil
local lastMoveDir = nil
local SKID_DECEL = 40 -- studs/s per second, full sprint stops in about a third of a second
local dip = 0
local dipVel = 0
local bobPhase = 0
local camOffset = Vector3.zero

local function now()
	return os.clock()
end

local function rootHeight()
	return humanoid.HipHeight + root.Size.Y / 2
end

local function feetY()
	return root.Position.Y - rootHeight()
end

local function flat(v)
	local f = Vector3.new(v.X, 0, v.Z)
	if f.Magnitude < 1e-3 then
		return nil
	end
	return f.Unit
end

-- TEST AREA ONLY: infinite stamina while inside workspace.AnimTest. Remove with the test area.
local function inTestArea()
	if not workspace:FindFirstChild("AnimTest") then
		return false
	end
	local p = root.Position - Vector3.new(2500, 100, 0)
	return p.X > -20 and p.X < 240 and p.Z > -25 and p.Z < 85 and p.Y > -10 and p.Y < 40
end

local function spend(amount)
	if inTestArea() then
		stamina = Config.Stamina.Max
		return
	end
	stamina = math.max(0, stamina - amount)
	lastDrain = now()
end

local function cast(origin, dir)
	return workspace:Raycast(origin, dir, rayParams)
end

local function grounded()
	return humanoid.FloorMaterial ~= Enum.Material.Air
end

local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Exclude
overlapParams.FilterDescendantsInstances = { character }
overlapParams.RespectCanCollide = true
local bodyProbe = Instance.new("Part")
bodyProbe.Anchored = true
bodyProbe.CanCollide = false
bodyProbe.CanQuery = false
bodyProbe.Size = Vector3.new(1.6, 4.4, 1.0)
bodyProbe.Transparency = 1
bodyProbe.Name = "ParkourProbe"
bodyProbe.Parent = character

-- space check for standing at a point (feet position)
local function hasRoom(feet, height)
	-- rays don't hit a wall from the inside, so also test the body volume
	bodyProbe.CFrame = CFrame.new(feet + UP * 2.6)
	if #workspace:GetPartsInPart(bodyProbe, overlapParams) > 0 then
		return false
	end
	local h = height or 4.8
	for _, o in ipairs({ Vector3.zero, Vector3.new(0.5, 0, 0), Vector3.new(-0.5, 0, 0), Vector3.new(0, 0, 0.5), Vector3.new(0, 0, -0.5) }) do
		if cast(feet + o + UP * 0.15, UP * h) then
			return false
		end
	end
	return true
end

-- ledge detection ---------------------------------------------------------
-- Looks ahead for a wall, then finds the top of it.
local function ledgeFromWall(wall, dir, fy, minH, maxH)
	local into = flat(-wall.Normal) or dir
	local wx, wz = wall.Position.X, wall.Position.Z
	local function hitsWall(y)
		return cast(Vector3.new(wx, y, wz) - into * 1.0, into * 1.4) ~= nil
	end
	-- walk up the wall face to find where it ends
	local y = wall.Position.Y
	local limit = fy + maxH + 0.3
	while y < limit and hitsWall(y + 0.25) do
		y += 0.25
	end
	if y >= limit then
		return nil -- wall keeps going past our reach
	end
	-- refine to about 5 cm
	local lo, hi = y, y + 0.25
	for _ = 1, 3 do
		local mid = (lo + hi) / 2
		if hitsWall(mid) then
			lo = mid
		else
			hi = mid
		end
	end
	local edgeY = hi
	-- the top surface just behind the edge; slanted roof edges and parapets count as thin
	local topY, topPos, thin = edgeY, Vector3.new(wx, edgeY, wz) + into * 0.2, true
	local t = cast(Vector3.new(wx, edgeY + 1, wz) + into * 0.4, -UP * 1.6)
	if t and t.Normal.Y >= 0.7 and math.abs(t.Position.Y - edgeY) < 0.6 then
		topY, topPos, thin = t.Position.Y, t.Position, false
	end
	local h = topY - fy
	if h < minH or h > maxH then
		return nil
	end
	-- nothing hanging over the spot in front of the wall
	if cast(Vector3.new(wx, wall.Position.Y, wz) - into * 0.6, UP * (topY - wall.Position.Y + 1)) then
		return nil
	end
	return {
		wall = Vector3.new(wx, wall.Position.Y, wz),
		normal = flat(wall.Normal) or -dir,
		dir = into,
		topY = topY,
		top = topPos,
		height = h,
		forceThin = thin,
	}
end

-- tries every wall hit going up, so a railing or pipe in front doesn't hide the real ledge
local WIDE = { 0, -1.2, 1.2, -2.4, 2.4, -3.5, 3.5 }
local NARROW = { 0 }

local function findLedge(dir, minH, maxH, accept, offsets)
	local fy = feetY()
	local base = Vector3.new(root.Position.X, fy, root.Position.Z)
	local side = Vector3.new(-dir.Z, 0, dir.X)
	local tried = {}
	-- straight ahead first, then a little to each side (reach for the next AC unit)
	for _, off in ipairs(offsets or WIDE) do
		for h = math.max(0.4, minH - 0.6), maxH, 0.5 do
			-- start a little behind the body so things right beside us still get hit;
			-- to the sides also try from further back, in case we're standing tight against the wall
			-- and the start point ends up inside the next AC unit
			for _, back in ipairs(off == 0 and { 1.2 } or { 1.2, 3.0 }) do
				local r = cast(base + side * off + UP * h - dir * back, dir * (Config.ReachDistance + back))
				if r and math.abs(r.Normal.Y) < 0.6 then
					local key = r.Instance
					local tag = off + back * 100
					if not tried[key] or tried[key] ~= tag then
						tried[key] = tag
						local ledge = ledgeFromWall(r, dir, fy, minH, maxH)
						if ledge and (not accept or accept(ledge)) then
							return ledge
						end
					end
				end
			end
		end
	end
	return nil
end

-- where to put the feet on top of a ledge; narrow ledges (AC units) keep you close to the edge
local function standPoint(ledge)
	local edge = Vector3.new(ledge.wall.X, ledge.topY, ledge.wall.Z)
	local depth = 0.5
	for d = 0.5, 2.25, 0.25 do
		local r = cast(edge + ledge.dir * d + UP * 1, -UP * 1.6)
		if r and math.abs(r.Position.Y - ledge.topY) < 0.7 then
			depth = d
		else
			break
		end
	end
	local back = cast(edge + UP * 2.5 + ledge.dir * 0.1, ledge.dir * 3)
	if back then
		depth = math.min(depth, back.Distance - 0.9)
	end
	ledge.thin = ledge.forceThin or depth < 0.9
	local p = edge + ledge.dir * math.clamp(depth - 0.3, 0.45, 1.6)
	-- slide sideways to the middle of the surface (small ledges like AC units)
	local side = Vector3.new(-ledge.dir.Z, 0, ledge.dir.X)
	local function reach(sign)
		local last = 0
		for s = 0.3, 2.4, 0.3 do
			local r = cast(p + side * s * sign + UP * 1, -UP * 1.6)
			if r and math.abs(r.Position.Y - ledge.topY) < 0.7 then
				last = s
			else
				break
			end
		end
		return last
	end
	local left, right = reach(-1), reach(1)
	if left < 2.4 or right < 2.4 then
		p += side * ((right - left) / 2)
	end
	return p
end

-- the body has to fit over the top and down to the landing without going through anything
-- (stops vaults through window holes into buildings)
local function clearPath(ledge, land)
	local edge = Vector3.new(ledge.wall.X, ledge.topY, ledge.wall.Z) - ledge.dir * 0.4
	local over = Vector3.new(land.X, ledge.topY, land.Z)
	local flatDist = (over - edge).Magnitude
	if flatDist < 0.1 then
		return true
	end
	for _, hh in ipairs({ 0.6, 1.6, 2.6, 3.6 }) do
		if cast(edge + UP * hh, over - edge) then
			return false
		end
	end
	local down = (land + UP * 0.6) - (over + UP * 0.6)
	if down.Magnitude > 0.1 then
		local r = cast(over + UP * 0.6, down)
		if r and r.Distance < down.Magnitude - 0.3 then
			return false
		end
	end
	return true
end

-- how deep the obstacle is, and where we would land after vaulting it
local function vaultLanding(ledge)
	local step = 0.5
	for d = step, Config.VaultDepthMax + step, step do
		local p = ledge.top + ledge.dir * d + UP * 0.6
		local r = cast(p, -UP * 1.4)
		if not r then
			local landProbe = ledge.top + ledge.dir * (d + 1.8) + UP * 1
			local g = cast(landProbe, -UP * 14)
			if g and g.Normal.Y > 0.6 and hasRoom(g.Position, 5) and clearPath(ledge, g.Position) then
				return g.Position, d
			end
			return nil
		end
	end
	return nil
end

-- scripted moves ----------------------------------------------------------
local moveToken = 0
local stepping = false
local stepProgress = nil

local function faceCF(pos, dir)
	return CFrame.lookAt(pos, pos + dir)
end

local function ghost(on)
	for _, p in ipairs(character:GetDescendants()) do
		if p:IsA("BasePart") and p ~= bodyProbe then
			p.CollisionGroup = on and "ParkourMove" or "Default"
		end
	end
end

-- where the root should be this frame during a move or hang, applied before physics runs
local held = nil
RunService.PreSimulation:Connect(function()
	if held and (mode == "Move" or mode == "Hang") then
		root.CFrame = held
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
end)

-- Low Vault 01 final: the body is put on its way before each physics step. Without this it would fall a little
-- during the step, further on a slow computer, and hands and feet would sink in by as much
local lift = nil
local function holdUp()
	if not lift or lift.Parent ~= root then
		lift = Instance.new("VectorForce")
		lift.Name = "LowVaultHold"
		lift.Attachment0 = Instance.new("Attachment", root)
		lift.RelativeTo = Enum.ActuatorRelativeTo.World
		lift.ApplyAtCenterOfMass = true
		lift.Enabled = false
		lift.Parent = root
	end
	lift.Force = UP * root.AssemblyMass * workspace.Gravity
	lift.Enabled = true
end
RunService.PostSimulation:Connect(function()
	if lift and lift.Enabled then
		lift.Enabled = false
	end
end)

local function endMove(exitVel)
	held = nil
	ghost(false)
	mode = "Normal"
	humanoid.AutoRotate = true
	humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
	root.AssemblyLinearVelocity = exitVel or Vector3.zero
	airVel = exitVel and Vector3.new(exitVel.X, 0, exitVel.Z) or Vector3.zero
end

-- plays a list of {position, duration} points; root faces dir the whole time
local function playPath(points, dir, onDone)
	hangApproach = nil
	moveToken += 1
	local token = moveToken
	mode = "Move"
	humanoid.AutoRotate = false
	humanoid:ChangeState(Enum.HumanoidStateType.Physics)
	ghost(true)
	local from = root.Position
	held = faceCF(from, dir)
	task.spawn(function()
		for index, pt in ipairs(points) do
			local t = 0
			while t < pt[2] do
				local dt = RunService.PreSimulation:Wait()
				if token ~= moveToken then
					return
				end
				t += dt
				local a = math.clamp(t / pt[2], 0, 1)
				if pullProgress then
					if index == 1 then
						pullProgress = pullStart + (0.45 - pullStart) * math.min(t, pt[2]) / pt[2]
					else
						pullProgress = 0.45 + math.min(t, pt[2])
					end
				end
				if pt[8] and t >= pt[2] then
					-- low vault final: it goes the whole step at its own pace and is let go when the step is over
					pt[8].over = t - pt[2]
					held = faceCF(pt[1] + pt[5] * pt[8].over, dir)
				elseif pt[4] and t >= pt[2] then
					-- the last bit of the vault path and the first bit of the run share this frame: together they
					-- cover one frame of ground, not two (physics still moves the body by its speed after this)
					held = faceCF(pt[1] + pt[5] * (t - pt[2] - dt), dir)
					vaultProgress = 1
				elseif pt[7] then
					-- low vault: its plan knows the whole way
					held = faceCF(pt[7](t), dir)
				elseif pt[3] then
					if stepping then
						stepProgress = a
					else
						vaultProgress = a
					end
					local go = from:Lerp(pt[1], a)
					if pt[4] then
						-- speed vault: over the ground at its own pace, up and down as before
						local f = from:Lerp(pt[1], pt[4](t))
						go = Vector3.new(f.X, pt[6] and pt[6](t) or go.Y, f.Z)
					end
					held = faceCF(go + pt[3]*(4*a*(1-a)), dir)
				else
					a = a * a * (3 - 2 * a)
					held = faceCF(from:Lerp(pt[1], a), dir)
				end
				root.CFrame = held
				root.AssemblyLinearVelocity = Vector3.zero
				if pt[8] then
					holdUp()
				end
			end
			if pt[8] then
				RunService.PostSimulation:Wait()
				if token ~= moveToken then
					return
				end
			end
			from = pt[1]
		end
		if token == moveToken then
			onDone()
		end
	end)
end

-- Speed Vault 01: a vault at sprint speed keeps its speed. Nothing here ever goes faster than the run that came in.
local VAULT_KEEP = 0.955 -- share of the incoming speed the vault tries to hold
local VAULT_FURTHER = 1.75 -- most it may land further away to do that, only where there is room
local VAULT_SETTLE = 0.12 -- seconds in which the speed eases down to what the distance allows

-- the same spot, further away: same floor, room to stand, nothing in between
local function furtherLanding(ledge, land, want)
	while want > 0.2 do
		local p = land + ledge.dir * want
		local g = cast(p + UP * 1.5, -UP * 3)
		if g and g.Normal.Y > 0.6 and math.abs(g.Position.Y - land.Y) < 0.35 and hasRoom(g.Position, 5) and clearPath(ledge, g.Position) then
			local free = true
			for _, h in ipairs({ 0.7, 2.2, 3.8, 4.9 }) do
				if cast(land + UP * h, ledge.dir * (want + 0.8)) then
					free = false
					break
				end
			end
			if free then
				return g.Position, want
			end
		end
		want -= 0.25
	end
	return land, 0
end

-- what the speed vault motion needs to know. nil when the hand or the legs have no room: then the old vault plays
local function speedVaultInfo(ledge, from, finish, dir)
	local front = Vector3.new(ledge.wall.X, ledge.topY, ledge.wall.Z)
	local right = dir:Cross(UP)
	local depth = 0
	for x = 0.05, Config.VaultDepthMax + 1, 0.05 do
		local r = cast(front + dir * x + UP * 0.5, -UP)
		if not r or math.abs(r.Position.Y - ledge.topY) > 0.2 then
			break
		end
		depth = x
	end
	if depth < 0.2 then
		return nil
	end
	local z0, z1 = (front - from):Dot(dir), (front - finish):Dot(dir)
	if z0 < 0.9 or z1 > -depth - 0.8 then
		return nil
	end
	-- the body can drift sideways on an angled run, so the hand goes where the body is while it leans on it
	local f = math.clamp((z0 - 0.3) / (z0 - z1), 0, 1)
	local side = (from - front):Dot(right) + (finish - from):Dot(right) * f
	local back = math.min(0.66 + math.min(0.45 * math.max(0, depth - 1.4), 0.8), depth * 0.5 + 0.1)
	local contact
	for _, x in ipairs({ 1.36, 1.2, 1.05 }) do
		local p = front + right * (side - x) + dir * back
		local r = cast(p + UP * 0.6, -UP * 1.2)
		if r and math.abs(r.Position.Y - ledge.topY) < 0.12 then
			contact = r.Position
			break
		end
	end
	if not contact then
		return nil
	end
	local floor = cast(from, -UP * (rootHeight() + 4))
	local over = front + right * side + dir * depth * 0.5
	for _, h in ipairs({ 0.6, 1.5 }) do
		if cast(over + UP * h, right * 2.4) or cast(over + UP * (h + 1), -right * 1.7) then
			return nil
		end
	end
	return { front = front, dir = dir, top = ledge.topY, depth = depth, z0 = z0, finish = finish, floor0 = floor and floor.Position.Y or from.Y - rootHeight(), floor1 = finish.Y - rootHeight(), contact = contact, turn = root.CFrame.Rotation }
end

local function doSpeedVault(ledge, land, keep)
	local rh = rootHeight()
	local from = root.Position
	local flatten = Vector3.new(1, 0, 1)
	local function lengthTo(p)
		return ((p - from) * flatten).Magnitude
	end
	local shortest, ease = 0.62, VAULT_SETTLE
	local need = VAULT_KEEP * keep * (shortest - ease / 3) + keep * ease / 3
	local miss = need - lengthTo(land)
	if miss > 0 then
		land = furtherLanding(ledge, land, math.min(miss, VAULT_FURTHER))
	end
	local finish = land + UP * rh
	local info = speedVaultInfo(ledge, from, finish, ledge.dir)
	if not info then
		return false
	end
	local distance = lengthTo(land)
	local duration = math.clamp(distance / keep, shortest, 0.9)
	-- pace: comes in at the running speed, eases to the pace the distance allows, never speeds up again
	local pace = math.min(keep, (distance - keep * ease / 3) / (duration - ease / 3))
	local function progress(t)
		t = math.min(t, duration)
		return (pace * t + (keep - pace) * ease / 3 * (1 - (1 - math.min(t / ease, 1)) ^ 3)) / distance
	end
	local exit = ((finish - from) * flatten).Unit * pace
	local height = ledge.top.Y + rh - 0.34 - (from.Y + finish.Y) * 0.5
	info.speed, info.time = pace, duration
	info.foot, info.down, info.plant = movementAnimations:takeoff((info.z0 - 1) / keep * 0.4)
	-- pressed a little too early: the jump has already begun and both feet are off the ground
	info.rise = math.max(0, from.Y - rh - info.floor0)
	info.air = info.rise > 0.12
	character:SetAttribute("VaultContact", info.contact)
	character:SetAttribute("VaultStats", string.format("in %.1f pace %.1f start %.2f land %.2f depth %.2f high %.2f foot %s %s", keep, pace, info.z0, -(info.front - finish):Dot(ledge.dir), info.depth, info.top - info.floor0, info.foot, info.air and "in the air" or info.down and "down" or string.format("in %.3f", info.plant)))
	movementAnimations:beginVault(info)
	vaultProgress = 0
	playPath({ { finish, duration, UP * height, progress, exit } }, ledge.dir, function()
		vaultProgress = nil
		dipVel = -5
		endMove(exit)
		speed = math.min(speed, pace)
	end)
	return true
end

-- Speed Vault 02 (attribute SpeedVaultVersion = "02" on ReplicatedStorage.Parkour, test copy only).
-- The landing foot touches after about 0.63 s and he takes the weight until 0.72 s, moving on over the floor all the time.
-- A press closer to the barrier has less way to go, so it takes less time instead of losing speed.
local VAULT2_TOUCH, VAULT2_TIME = 0.63, 0.72
local VAULT2_RISE = 0.18 -- least time from the press until the hips are over the front edge
local VAULT2_LOAD = 0.08 -- seconds in which the body gathers before it goes up
local function doSpeedVault2(ledge, land, keep)
	local rh = rootHeight()
	local from = root.Position
	local flatten = Vector3.new(1, 0, 1)
	local function lengthTo(p)
		return ((p - from) * flatten).Magnitude
	end
	local ease = VAULT_SETTLE
	local need = VAULT_KEEP * keep * (VAULT2_TOUCH - ease / 3) + keep * ease / 3
	local miss = need - lengthTo(land)
	local further = 0
	if miss > 0 then
		land, further = furtherLanding(ledge, land, math.min(miss, VAULT_FURTHER))
	end
	local finish = land + UP * rh
	local info = speedVaultInfo(ledge, from, finish, ledge.dir)
	if not info then
		return false
	end
	local distance = lengthTo(land)
	local settle = keep * ease / 3
	local natural = (distance - settle) / (VAULT2_TOUCH - ease / 3) -- pace that touches down on time
	local pace = math.min(keep, math.max(VAULT_KEEP * keep, natural))
	-- pressed late: the body still needs time to get up, so the pace gives way as little as that allows
	pace = math.min(pace, math.max((info.z0 + 0.3) / VAULT2_RISE, natural))
	local touch = (distance - settle) / pace + ease / 3
	local way = ((finish - from) * flatten).Unit
	-- taking the weight: on along the floor, only where the floor goes on and nothing stands there
	local roll = math.clamp(VAULT2_TIME - touch, 0.09, 0.11)
	local on = finish + way * pace * roll
	local g = cast(on - UP * (rh - 1.5), -UP * 3)
	local free = g and g.Normal.Y > 0.6 and math.abs(g.Position.Y - land.Y) < 0.2 and hasRoom(g.Position, 5)
	for _, h in ipairs({ 0.7, 2.2, 3.8, 4.9 }) do
		free = free and not cast(land + UP * h, way * (pace * roll + 0.8))
	end
	if not free then
		roll, on = 0, finish
	end
	local duration = touch + roll
	local total = lengthTo(on)
	local dipped = false
	local function progress(t)
		if t >= touch and not dipped then
			dipped = true
			dipVel = -5 -- the same small dip in the view as before, as the foot lands
		end
		t = math.min(t, duration)
		return (pace * t + (keep - pace) * ease / 3 * (1 - (1 - math.min(t / ease, 1)) ^ 3)) / total
	end
	local exit = way * pace
	local height = ledge.top.Y + rh - 0.34 - (from.Y + finish.Y) * 0.5
	local arc = touch + (roll > 0 and 0.03 or 0) - VAULT2_LOAD / 2
	local function rise(t)
		local u = t < VAULT2_LOAD and t * t / (2 * VAULT2_LOAD) or t - VAULT2_LOAD / 2
		local a = math.min(u / arc, 1)
		return from.Y + (finish.Y - from.Y) * a + height * 4 * a * (1 - a)
	end
	info.v2 = true
	info.speed, info.time, info.contactTime = pace, duration, touch
	info.zEnd = (info.front - on):Dot(ledge.dir)
	info.foot, info.down, info.plant = movementAnimations:takeoff((info.z0 - 1) / keep * 0.4)
	info.rise = math.max(0, from.Y - rh - info.floor0)
	info.air = info.rise > 0.12
	character:SetAttribute("VaultContact", info.contact)
	character:SetAttribute("VaultStats", string.format("SV02 in %.1f pace %.1f start %.2f land %.2f further %.2f touch %.3f time %.3f way %.2f depth %.2f high %.2f foot %s %s", keep, pace, info.z0, -(info.front - finish):Dot(ledge.dir), further, touch, duration, total, info.depth, info.top - info.floor0, info.foot, info.air and "in the air" or info.down and "down" or string.format("in %.3f", info.plant)))
	movementAnimations:beginVault(info)
	vaultProgress = 0
	playPath({ { on, duration, Vector3.zero, progress, exit, rise } }, ledge.dir, function()
		vaultProgress = nil
		if not dipped then
			dipVel = -5
		end
		endMove(exit)
		speed = math.min(speed, pace)
	end)
	return true
end

-- Low Vault 01. Only at walking speed, on the ground, with room for the arms and the last step.
-- The way, the height and the pace come from the barrier and from the foot that is on the ground.
local function doLowVault(ledge, land)
	local LowVault = ReplicatedStorage.Parkour:GetAttribute("LowVaultVersion") == "01" and LowVault or LowVaultFinal
	local rh = rootHeight()
	local from = root.Position
	local floor = cast(from, -UP * (rh + 2))
	if not floor or from.Y - rh - floor.Position.Y > 0.35 then
		return false
	end
	local dir = ledge.dir
	local right = dir:Cross(UP)
	local front = Vector3.new(ledge.wall.X, ledge.topY, ledge.wall.Z)
	local depth = 0
	for x = 0.05, Config.VaultDepthMax + 1, 0.05 do
		local r = cast(front + dir * x + UP * 0.5, -UP)
		if not r or math.abs(r.Position.Y - ledge.topY) > 0.2 then
			break
		end
		depth = x
	end
	for _, x in ipairs({ 0.04, 0.03, 0.02, 0.01 }) do -- the last bit to the back edge
		local r = cast(front + dir * (depth + x) + UP * 0.5, -UP)
		if r and math.abs(r.Position.Y - ledge.topY) <= 0.2 then
			depth += x
			break
		end
	end
	if depth < 0.1 then
		return false
	end
	local flatten = Vector3.new(1, 0, 1)
	local toes = {}
	for _, s in ipairs({ "Left", "Right" }) do
		local foot = character:FindFirstChild(s .. "Foot")
		if not foot then
			return false
		end
		toes[s] = foot.CFrame * Vector3.new(0, -foot.Size.Y * 0.5, -foot.Size.Z * 0.5)
	end
	local plan = LowVault.plan({
		front = front, dir = dir, top = ledge.topY, depth = depth, from = from,
		floor0 = floor.Position.Y, floor1 = land.Y, stand = rh,
		velocity = root.AssemblyLinearVelocity * flatten,
		walking = movementAnimations:walkFrame(), toes = toes, turn = root.CFrame.Rotation,
		contact = function(x, back)
			local side = (from - front):Dot(right)
			local r = cast(front + right * x + dir * back + UP * 0.6, -UP * 1.2)
			if r and math.abs(r.Position.Y - ledge.topY) < 0.12 and math.abs(x - side) < 3 then
				return r.Position
			end
		end,
	})
	if not plan then
		return false
	end
	-- room for the arms over the top
	local over = front * flatten + right * plan.lat + dir * depth * 0.5 + UP * ledge.topY
	for _, h in ipairs({ 0.9, 1.9 }) do
		if cast(over + UP * h, right * 1.6) or cast(over + UP * h, -right * 1.6) then
			return false
		end
	end
	-- the last step may be a little further than the spot that was checked
	local more = ((plan.finish - land) * flatten):Dot(dir)
	if more > 0.1 then
		local _, got = furtherLanding(ledge, land, more + 0.2)
		if got < more - 0.1 then
			return false
		end
	end
	character:SetAttribute("VaultContact", plan.contact)
	character:SetAttribute("VaultStats", string.format("LV01 in %.1f start %.2f foot %s %s toe %.2f time %.3f depth %.2f high %.2f push %.3f touch %.3f let %.3f land %.3f", plan.v0, plan.z0, plan.foot, plan.down and "down" or string.format("in %.3f", plan.plant), plan.toe, plan.time, depth, ledge.topY - floor.Position.Y, plan.events.push, plan.events.touch, plan.events.let, plan.events.land))
	plan.age = 0
	movementAnimations:beginVault(plan)
	vaultProgress = 0
	local dipped = false
	local function step(t)
		plan.age = t
		vaultProgress = plan.look(t)
		if t >= plan.events.land and not dipped then
			dipped = true
			dipVel = -5 -- the same small dip in the view as before, as the foot lands
		end
		return plan.pos(t)
	end
	playPath({ { plan.finish, plan.time, Vector3.zero, true, plan.exit, nil, step, plan.final and plan or nil } }, dir, function()
		vaultProgress = nil
		plan.age = nil
		endMove(plan.exit)
		if plan.final then
			humanoid:ChangeState(Enum.HumanoidStateType.Running) -- his foot is down already, no moment of falling
		end
		speed = math.min(speed, LowVault.PACE)
	end)
	return true
end

local function doVault(ledge, land)
 local rh = rootHeight()
 local keep = math.max(speed, Config.Walk)
 if keep > Config.Walk + 2 and sprintHeld and grounded() and not ReplicatedStorage.Parkour:GetAttribute("OldVault") and (ReplicatedStorage.Parkour:GetAttribute("SpeedVaultVersion") == "02" and doSpeedVault2 or doSpeedVault)(ledge, land, keep) then
  return
 end
 if keep <= Config.Walk + 2 and ReplicatedStorage.Parkour:GetAttribute("LowVaultVersion") ~= "old" and doLowVault(ledge, land) then
  return
 end
 movementAnimations:beginVault(nil)
 local from, finish = root.Position, land + UP * rh
 local delta = finish-from
 local distance = Vector3.new(delta.X,0,delta.Z).Magnitude
 -- Dying Light vaults take a beat: hand down, body over, then you pick speed back up.
 local duration = math.clamp(distance/math.max(keep*.75,7),.62,.9)
 -- top of the arc: a tight hop over, just enough for the tucked legs to clear
 local height = ledge.top.Y + rh - .34 - (from.Y+finish.Y)*.5
 -- One continuous arc. No ease-out between the approach and exit.
 local apex=Vector3.new(ledge.wall.X,ledge.topY,ledge.wall.Z)+ledge.dir*.42
 character:SetAttribute("VaultContact",apex-faceCF(from,ledge.dir).RightVector*1.16)
 local control=UP*height
 vaultProgress=0
 playPath({{finish,duration,control}},ledge.dir,function()
  vaultProgress=nil
  dipVel = -5 -- small dip in the view as the feet land
  local exitSpeed = math.max(Config.Walk, keep*.7)
  endMove(ledge.dir*exitSpeed)
  -- land at the slower pace and build back up to a full run, instead of snapping straight back
  speed = math.min(speed, exitSpeed)
  postVault = { t = 0, dur = 0.4, from = exitSpeed }
 end)
end

local function doClimb(ledge, fromHang)
	local rh = rootHeight()
	if not fromHang and not ledge.land and ledge.height <= 2.5 then
		-- Knee-high ledge: just step up onto it and keep going, like Dying Light. No hands, no pull-up.
		local keep = math.max(speed, Config.Walk)
		local stand = standPoint(ledge) + UP * rh
		stepping = true
		stepProgress = 0
		-- a quick running hop up onto it (short arc, legs tuck), then straight back into the run
		playPath({ { stand, 0.34, UP * 0.9 } }, ledge.dir, function()
			stepProgress = nil
			endMove(ledge.dir * keep)
			humanoid:ChangeState(Enum.HumanoidStateType.Running)
			-- keep counting as on the ground a moment longer so the run doesn't flash a landing pose
			task.delay(0.12, function()
				stepping = false
			end)
		end)
		return
	end
	stepping = false
	spend(Config.Stamina.ClimbCost)
	local edge = Vector3.new(ledge.wall.X, ledge.topY, ledge.wall.Z) + ledge.normal * 0.9
	local pull = edge + UP * (rh - 0.9)
	local stand = standPoint(ledge) + UP * rh
	local upTime = fromHang and 0.45 or (0.18 + math.min(ledge.height, Config.ClimbMax) * 0.075 + math.max(0, ledge.height - Config.ClimbMax) * 0.12)
	local points
	if not fromHang and not ledge.land and ledge.height > 5 then
		-- Ground climb: jump up to the edge with Ledge Catch, then the approved Pull-up 02 from the hang.
		local edgePt = Vector3.new(ledge.wall.X, ledge.topY, ledge.wall.Z)
		local hangPos = edgePt + ledge.normal * 1.0 - UP * 1.1
		local rise = math.clamp(0.2 + (hangPos.Y - root.Position.Y) * 0.045, 0.3, 0.6)
		playPath({ { hangPos, rise } }, ledge.dir, function()
			dipVel = -4 -- the jolt of grabbing the edge
			doClimb(ledge, true)
		end)
		hangApproach = rise
		return
	end
	if ledge.land then
		local over = Vector3.new(ledge.wall.X, ledge.topY, ledge.wall.Z) + ledge.dir * 0.5 + UP * (rh + 0.4)
		points = { { pull, upTime }, { over, 0.25 }, { ledge.land + UP * rh, 0.25 } }
	else
		points = { { pull, upTime }, { stand, 0.32 } }
	end
	if not ledge.land then
		-- From the ground, start the pull-up part way in: where the body already is level with the edge.
		-- From a hang it starts at the beginning.
		pullStart = 0
		if not fromHang then
			local below = ledge.topY - root.Position.Y
			pullStart = math.clamp((1.1 - below) / 2.3, 0, 1) * 0.45
		end
  pullProgress=pullStart
  character:SetAttribute("PullEdge",Vector3.new(ledge.wall.X,ledge.topY,ledge.wall.Z))
 end
 playPath(points, ledge.dir, function()
  pullProgress=nil
  character:SetAttribute("PullEdge",nil)
		endMove(ledge.dir * 2)
		humanoid:ChangeState(Enum.HumanoidStateType.Running)
	end)
end

-- ledges ------------------------------------------------------------------
-- Every hangable edge in the map is a part in workspace.Seochon_Ledges with a LedgeId,
-- ClimbUp (room to stand on top) and LinkA/LinkB (the ledge that carries on at each end).
local CollectionService = game:GetService("CollectionService")
local CELL = 8
local ledgeGrid = {}
local ledgeById = {}

local function cellKey(x, y, z)
	return x .. "," .. y .. "," .. z
end

local function addLedge(p)
	if not p:IsA("BasePart") then
		return
	end
	local cf = p.CFrame
	local half = p.Size.X / 2
	local l = {
		id = p:GetAttribute("LedgeId") or p.Name,
		a = cf.Position - cf.XVector * half,
		T = cf.XVector,
		out = cf.ZVector,
		len = p.Size.X,
		y = cf.Position.Y,
		climb = p:GetAttribute("ClimbUp") == true,
		linkA = p:GetAttribute("LinkA"),
		linkB = p:GetAttribute("LinkB"),
	}
	ledgeById[l.id] = l
	local steps = math.ceil(l.len / (CELL * 0.5))
	local seen = {}
	for i = 0, steps do
		local pt = l.a + l.T * (l.len * i / steps)
		local k = cellKey(math.floor(pt.X / CELL), math.floor(pt.Y / CELL), math.floor(pt.Z / CELL))
		if not seen[k] then
			seen[k] = true
			ledgeGrid[k] = ledgeGrid[k] or {}
			table.insert(ledgeGrid[k], l)
		end
	end
end

for _, p in ipairs(CollectionService:GetTagged("Ledge")) do
	addLedge(p)
end
CollectionService:GetInstanceAddedSignal("Ledge"):Connect(addLedge)

local function ledgePoint(l, t)
	return l.a + l.T * t
end

local function ledgeParam(l, p)
	return math.clamp((p - l.a):Dot(l.T), 0.3, l.len - 0.3)
end

-- best ledge for the hands near pos; dy is the ledge height relative to the root
local function findHangLedge(pos, facing, maxDist, dyMin, dyMax, skip)
	local cx, cy, cz = math.floor(pos.X / CELL), math.floor(pos.Y / CELL), math.floor(pos.Z / CELL)
	local best, bestT, bestScore
	local seen = {}
	for dx = -1, 1 do
		for dy = -1, 2 do
			for dz = -1, 1 do
				local list = ledgeGrid[cellKey(cx + dx, cy + dy, cz + dz)]
				if list then
					for _, l in ipairs(list) do
						if not seen[l] and l ~= skip then
							seen[l] = true
							local t = ledgeParam(l, pos)
							local pt = ledgePoint(l, t)
							local rel = pos - pt
							local flatRel = Vector3.new(rel.X, 0, rel.Z)
							local d = flatRel.Magnitude
							local h = pt.Y - pos.Y
							if d <= maxDist and h >= dyMin and h <= dyMax and flatRel:Dot(l.out) > -0.3 and facing:Dot(-l.out) > 0.35 then
								local score = d + math.abs(h - 1.1) * 0.4
								if not bestScore or score < bestScore then
									-- nothing between us and the edge
									local from = pos
									local to = pt + l.out * 0.5 + UP * 0.25
									local hit = cast(from, to - from)
									if not hit or hit.Distance > (to - from).Magnitude - 0.35 then
										best, bestT, bestScore = l, t, score
									end
								end
							end
						end
					end
				end
			end
		end
	end
	return best, bestT
end

-- a short ledge made on the spot when the wall edge carries on past a saved ledge
local function edgeHere(p, l)
	local out = l.out
	if cast(p + out * 1.0 + UP * 0.5, -out * 1.3) then
		return nil -- wall keeps going up
	end
	if not cast(p + out * 1.0 - UP * 0.4, -out * 1.3) then
		return nil -- no wall under the edge
	end
	local top = cast(p - out * 0.3 + UP * 0.6, -UP * 1.0)
	if not top or top.Normal.Y < 0.7 or math.abs(top.Position.Y - l.y) > 0.4 then
		return nil
	end
	local y = top.Position.Y
	local at = Vector3.new(p.X, y, p.Z)
	return {
		id = l.id .. "+",
		a = at - l.T * 0.6,
		T = l.T,
		out = out,
		len = 1.2,
		y = y,
		climb = true,
	}
end

-- hanging -----------------------------------------------------------------
local function hangCF(l, t)
	local pos = ledgePoint(l, t) + l.out * 1.0 - UP * 1.1
	return faceCF(pos, -l.out)
end

local function startHang(l, t)
	hangApproach = nil
	moveToken += 1
	mode = "Hang"
	humanoid.AutoRotate = false
	humanoid:ChangeState(Enum.HumanoidStateType.Physics)
	hang = { ledge = l, t = t, since = now() }
	ghost(true)
	held = hangCF(l, t)
	root.CFrame = held
	root.AssemblyLinearVelocity = Vector3.zero
	peakY = nil
	dip = -0.25
	character:SetAttribute("ParkourLast", "hang " .. l.id)
end

-- short move into a hang (jump up to it, or reach to the next ledge)
local function moveToHang(l, t, time)
	local target = hangCF(l, t)
	hang = nil
	playPath({ { target.Position, time } }, -l.out, function()
		startHang(l, t)
	end)
	hangApproach = time
end

local function dropHang()
	hang = nil
	lastDrop = now()
	endMove(Vector3.zero)
	peakY = root.Position.Y
end

local function pullUp()
	if not hang then
		return
	end
	local l, t = hang.ledge, hang.t
	local pt = ledgePoint(l, t)
	local ld = {
		wall = pt,
		normal = l.out,
		dir = -l.out,
		topY = l.y,
		top = pt - l.out * 0.2,
		height = 6,
		forceThin = not l.climb,
	}
	local standFeet = standPoint(ld)
	local ok
	if ld.thin then
		ld.land = vaultLanding(ld)
		ok = ld.land ~= nil
	else
		ok = hasRoom(standFeet, 4.8)
	end
	if ok and stamina > 0 then
		hang = nil
		doClimb(ld, true)
		return
	end
	-- can't get on top: reach for the next ledge above instead (window sills, AC units)
	local reachFrom = root.Position + UP * 2.2
	local nextL, nextT = findHangLedge(reachFrom, -l.out, 1.8, -0.4, 2.4, l)
	if nextL and nextL.y > l.y + 1 and stamina > 0 then
		spend(Config.Stamina.ClimbCost)
		moveToHang(nextL, nextT, 0.35)
	end
end

-- slide -------------------------------------------------------------------
local slide = nil
local slideTail = nil -- V3: the get up still playing after the slide movement is over (only after waiting under something low)
local slideSeen = nil
local lowTilt = 0 -- V3: slide view tilt left over when the slide ends under something low

local function startSlide()
	local dir = flat(root.AssemblyLinearVelocity)
	if not dir then
		return
	end
	mode = "Slide"
	lastSlide = now()
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
	humanoid.AutoRotate = false
	slide = { dir = dir, t = 0, v3 = slideV3(), p = 0 }
	slideTail = nil
	if slide.v3 then
		clearance:begin()
	end
end

local function stopSlide()
	if slide and slide.v3 then
		clearance:finish(slide.dir)
		if not clearance.low and slide.p < 0.88 and slide.t >= Config.SlideTime then
			slideTail = { p = slide.p }
		end
	end
	slide = nil
	mode = "Normal"
	-- drop any jump pressed during the slide so it doesn't fire the moment the slide ends
	humanoid.Jump = false
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
	humanoid.AutoRotate = true
end

-- input -------------------------------------------------------------------
local function tryParkour()
	if mode == "Hang" then
		pullUp()
		return true
	end
	if mode ~= "Normal" then
		return true
	end
	local dir = flat(humanoid.MoveDirection) or flat(camera.CFrame.LookVector)
	if not dir then
		return false
	end
	local land
	local ledge = findLedge(dir, Config.StepMax, Config.ClimbMax, function(l)
		if l.height <= Config.VaultMax then
			land = vaultLanding(l)
			if land then
				return true
			end
		end
		if l.height > Config.VaultMax and stamina <= 0 then
			return false
		end
		local sp = standPoint(l)
		if l.thin then
			-- a parapet or rail: go over it and drop onto the other side
			l.land = vaultLanding(l)
			return l.land ~= nil
		end
		return hasRoom(sp, 4.8)
	end)
	if not ledge and grounded() and stamina > 0 then
		-- too high to reach standing: jump and grab
		ledge = findLedge(dir, Config.ClimbMax, Config.JumpClimbMax, function(l)
			local sp = standPoint(l)
			if l.thin then
				l.land = vaultLanding(l)
				return l.land ~= nil
			end
			return hasRoom(sp, 4.8)
		end)
		land = nil
	end
	if not ledge and stamina > 0 then
		-- a ledge too high to climb straight onto: jump up and hang from it
		local l, t = findHangLedge(root.Position, dir, 2.4, 1.1, Config.JumpClimbMax - rootHeight() + 1)
		if l then
			spend(Config.Stamina.ClimbCost)
			local h = l.y - feetY()
			moveToHang(l, t, 0.2 + h * 0.035)
			return true
		end
	end
	if not ledge then
		character:SetAttribute("ParkourLast", "no ledge")
		return false
	end
	character:SetAttribute("ParkourLast", string.format("ledge h=%.1f", ledge.height))
	if land and ledge.height <= Config.VaultMax then
		doVault(ledge, land)
	else
		doClimb(ledge, false)
	end
	return true
end

-- A jump pressed during a slide is thrown away, even if Roblox holds on to it until the slide ends.
local jumpPressedInSlide = false
humanoid.StateChanged:Connect(function(_, new)
	if new == Enum.HumanoidStateType.Jumping and jumpPressedInSlide then
		jumpPressedInSlide = false
		local v = root.AssemblyLinearVelocity
		root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
		humanoid:ChangeState(Enum.HumanoidStateType.Running)
	end
end)

UserInputService.JumpRequest:Connect(function()
	if humanoid.Health <= 0 then
		return
	end
	if clearance.low then
		-- no room to jump under a low ceiling
		humanoid.Jump = false
		return
	end
	jumpPressedInSlide = mode == "Slide"
	if mode == "Hang" then
		pullUp()
		return
	end
	if mode ~= "Normal" then
		-- like Dying Light: no jumping out of a slide, it has to finish first
		humanoid.Jump = false
		return
	end
	if tryParkour() then
		humanoid.Jump = false
		return
	end
	if grounded() then
		spend(Config.Stamina.JumpCost)
	end
end)

local function onSprint(_, state)
	sprintHeld = state == Enum.UserInputState.Begin
	return Enum.ContextActionResult.Pass
end

local function onCrouch(_, state)
	if state == Enum.UserInputState.Begin then
		crouchHeld = true
		crouchPressedAt = now()
		if mode == "Hang" then
			dropHang()
		elseif mode == "Normal" and grounded() and speed > Config.Walk + 3 and now() - lastSlide > Config.SlideCooldown then
			startSlide()
		end
	elseif state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel then
		crouchHeld = false
	end
	return Enum.ContextActionResult.Pass
end

ContextActionService:BindAction("ParkourSprint", onSprint, true, Enum.KeyCode.LeftShift, Enum.KeyCode.ButtonL3)
ContextActionService:BindAction("ParkourCrouch", onCrouch, true, Enum.KeyCode.C, Enum.KeyCode.LeftControl, Enum.KeyCode.ButtonB)
ContextActionService:SetTitle("ParkourSprint", "Sprint")
ContextActionService:SetTitle("ParkourCrouch", "Crouch")
ContextActionService:SetPosition("ParkourSprint", UDim2.new(1, -170, 1, -150))
ContextActionService:SetPosition("ParkourCrouch", UDim2.new(1, -230, 1, -90))

-- stamina bar -------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "ParkourHUD"
gui.ResetOnSpawn = true
gui.IgnoreGuiInset = true
local barBack = Instance.new("Frame")
barBack.AnchorPoint = Vector2.new(0.5, 1)
barBack.Position = UDim2.new(0.5, 0, 1, -40)
barBack.Size = UDim2.new(0, 220, 0, 4)
barBack.BackgroundColor3 = Color3.new(0, 0, 0)
barBack.BackgroundTransparency = 0.6
barBack.BorderSizePixel = 0
barBack.Parent = gui
local bar = Instance.new("Frame")
bar.Size = UDim2.fromScale(1, 1)
bar.BackgroundColor3 = Color3.fromRGB(235, 235, 225)
bar.BorderSizePixel = 0
bar.Parent = barBack
gui.Parent = player:WaitForChild("PlayerGui")

-- landing -----------------------------------------------------------------
humanoid.StateChanged:Connect(function(_, new)
	if new == Enum.HumanoidStateType.Freefall or new == Enum.HumanoidStateType.Jumping then
		if mode == "Normal" then
			peakY = peakY and math.max(peakY, root.Position.Y) or root.Position.Y
			airVel = airVel or Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z)
		end
	elseif new == Enum.HumanoidStateType.Landed or new == Enum.HumanoidStateType.Running then
		if peakY and mode == "Normal" then
			local fall = peakY - root.Position.Y
			local rolled = fall >= Config.Fall.RollMin and now() - crouchPressedAt <= Config.Fall.RollWindow
			movementAnimations:impact(fall,rolled)
			-- Hard landing (big drop, no roll): like Dying Light you lose your speed and take a moment
			-- to recover, instead of sprinting on with the feet sliding through the landing pose.
			if fall >= Config.Fall.RollMin and not rolled then
				hardLand = { t = 0, dur = math.clamp(0.4 + (fall - Config.Fall.RollMin) * 0.02, 0.4, 0.75) }
				speed = math.min(speed, 2.5)
				local v = root.AssemblyLinearVelocity
				local h = Vector3.new(v.X, 0, v.Z)
				if h.Magnitude > 2.5 then
					h = h.Unit * 2.5
				end
				root.AssemblyLinearVelocity = Vector3.new(h.X, v.Y, h.Z)
			end
			if fall > 2 then
				dipVel = -math.clamp(fall * 0.35 * ((fall >= Config.Fall.RollMin and not rolled) and 1.4 or 1), 0, 12)
			end
			if fall > 4 and not rolled then
				landNod = { t0 = os.clock(), amp = math.clamp((fall - 4) / 10, 0.25, 1) }
			end
			if rolled then
				rollT = 0
			end
			if fall >= Config.Fall.Hurt or (rolled and fall >= Config.Fall.RollSafe) then
				fallEvent:FireServer(fall, rolled)
			end
		end
		peakY = nil
		airVel = nil
	end
end)

-- The real stick/WASD input, so our own push during a skid doesn't count as input.
local UIS = game:GetService("UserInputService")
local MOVE_KEYS = { Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right }
local function rawMove()
	if UIS:GetFocusedTextBox() then
		return 0
	end
	for _, k in MOVE_KEYS do
		if UIS:IsKeyDown(k) then
			return 1
		end
	end
	for _, st in UIS:GetGamepadState(Enum.UserInputType.Gamepad1) do
		if st.KeyCode == Enum.KeyCode.Thumbstick1 and st.Position.Magnitude > 0.2 then
			return st.Position.Magnitude
		end
	end
	if UIS.TouchEnabled and not UIS.KeyboardEnabled then
		return if skid then 0 else humanoid.MoveDirection.Magnitude
	end
	return 0
end
-- keep the body moving during a skid: right after the controls set "no input", before physics
RunService:BindToRenderStep("ParkourSkid", Enum.RenderPriority.Input.Value + 1, function()
	-- start the skid on the very frame the key is let go, so physics never sees a dead stop
	if not skid and mode == "Normal" and lastMoveDir and rawMove() <= 0.1 and not crouchHeld
		and humanoid.WalkSpeed > Config.Walk + 1 and grounded() then
		skid = { speed = humanoid.WalkSpeed, sprint = humanoid.WalkSpeed > Config.Walk + 2 }
	end
	if skid and lastMoveDir and mode == "Normal" then
		humanoid:Move(lastMoveDir)
	elseif mode ~= "Normal" then
		skid = nil
	end
end)

-- per frame ---------------------------------------------------------------
RunService.Heartbeat:Connect(function(dt)
	if humanoid.Health <= 0 then
		return
	end

	-- V3: a slide that ended under a low ceiling keeps the player crouched until there is room
	local crouchHeld = clearance:check(crouchHeld) or crouchHeld

	-- stamina
	local sprinting = mode == "Normal" and not crouchHeld and sprintHeld and grounded() and stamina > 0
	local md = humanoid.MoveDirection
	local moveInput = rawMove()
	local ledgeDirection = 0
	local look = flat(camera.CFrame.LookVector) or Vector3.zAxis
	local fwd = md.Magnitude > 0.1 and md.Unit:Dot(look) or 0
	sprinting = sprinting and fwd > 0.5 and moveInput > 0.1
	if sprinting then
		spend(Config.Stamina.SprintDrain * dt)
	end
	local delay = stamina <= 0 and Config.Stamina.RegenDelayEmpty or Config.Stamina.RegenDelay
	if now() - lastDrain > delay then
		stamina = math.min(Config.Stamina.Max, stamina + Config.Stamina.Regen * dt)
	end
	bar.Size = UDim2.fromScale(stamina / Config.Stamina.Max, 1)
	barBack.Visible = stamina < Config.Stamina.Max - 1e-3

	if mode == "Normal" then
		if moveInput > 0.1 then
			lastMoveDir = flat(md) or lastMoveDir
			skid = nil
		elseif not skid and grounded() and lastMoveDir and speed > Config.Walk + 1 and not crouchHeld then
			skid = { speed = speed, sprint = speed > Config.Walk + 2 }
		end
		-- ground speed
		local target
		if crouchHeld then
			target = Config.Crouch
		elseif sprinting then
			target = Config.Sprint
		elseif fwd > 0.5 then
			target = Config.Walk
		elseif fwd < -0.5 then
			target = Config.Back
		else
			target = Config.Strafe
		end
		-- Keep the takeoff pace while sprint input is held. Never accelerate a walk into a sprint in midair.
		if not grounded() and sprintHeld and fwd>.5 and not crouchHeld and stamina>0 and speed>Config.Walk+2 then
			target=speed
		end
		if postVault then
			postVault.t += dt
			local a = math.clamp(postVault.t / postVault.dur, 0, 1)
			target = math.min(target, postVault.from + (target - postVault.from) * a * a)
			if a >= 1 then
				postVault = nil
			end
		end
		if hardLand then
			hardLand.t += dt
			local a = math.clamp(hardLand.t / hardLand.dur, 0, 1)
			-- crawl out of the landing, then ease back up to normal pace
			target = math.min(target, 2.5 + (target - 2.5) * a * a)
			if a >= 1 then
				hardLand = nil
			end
		end
		if target > speed then
			speed = math.min(target, speed + Config.SprintAccel * dt)
		else
			-- ease down too (letting go of sprint), instead of dropping to walk pace in one frame
			speed = math.max(target, speed - SKID_DECEL * dt)
		end
		humanoid.WalkSpeed = speed
		if skid then
			if moveInput > 0.1 or not grounded() or crouchHeld then
				skid = nil
			else
				skid.speed = math.max(0, skid.speed - SKID_DECEL * dt)
				speed = skid.speed
				humanoid.WalkSpeed = math.max(skid.speed, 0.01)
				if skid.speed <= 0.5 then
					skid = nil
					speed = 0
				end
			end
		end

		-- limited steering in the air, keeps jump momentum
		if not grounded() then
			peakY = peakY and math.max(peakY, root.Position.Y) or root.Position.Y
			local v = root.AssemblyLinearVelocity
			airVel = airVel or Vector3.new(v.X, 0, v.Z)
			if md.Magnitude > 0.1 then
				local want = md * math.max(airVel.Magnitude, Config.Walk)
				airVel = airVel:Lerp(want, math.clamp(dt * Config.AirControl * 6, 0, 1))
			end
			root.AssemblyLinearVelocity = Vector3.new(airVel.X, v.Y, airVel.Z)

			-- grab a ledge on the way past
			-- only while holding jump, so walking off something never grabs on its own
			local jumpHeld = UserInputService:IsKeyDown(Enum.KeyCode.Space) or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) or humanoid.Jump
			if jumpHeld and v.Y < 4 and md.Magnitude > 0.1 and now() - lastDrop > 0.6 and stamina > 0 then
				local dir = flat(md)
				local l, t = findHangLedge(root.Position, dir, 1.7, 0.3, 2.4)
				if l then
					startHang(l, t)
				end
			end
		end
	elseif mode == "Hang" and hang then
		-- shimmy left and right along the ledge, carrying on to the linked ledge at the ends
		local l = hang.ledge
		local previousTarget = ledgePoint(l, hang.t)
		local side = md:Dot(l.T)
		if math.abs(side) > 0.3 then
			local sgn = math.sign(side)
			-- keep the body out of walls beside us
			if not cast(root.Position, l.T * sgn * 1.0) then
				local t = hang.t + sgn * Config.ShimmySpeed * dt
				if t < 0.3 or t > l.len - 0.3 then
					local nextId = t < 0.3 and l.linkA or l.linkB
					local nl = nextId and nextId ~= "" and ledgeById[nextId]
					if not nl then
						-- no saved link: look for another ledge carrying on just past the end
						local probe = ledgePoint(l, math.clamp(t, 0, l.len)) + l.T * sgn * 0.6 + l.out * 0.3
						local cand, ct = findHangLedge(probe, -l.out, 0.9, -0.6, 0.6, l)
						if cand and cand.out:Dot(l.out) > 0.6 then
							nl = cand
						end
					end
					if not nl then
						-- nothing saved here: check the real wall, the edge may just carry on
						local p = ledgePoint(l, math.clamp(t, 0, l.len)) + l.T * sgn * 0.5
						nl = edgeHere(p, l)
					end
					if nl then
						local p = ledgePoint(l, math.clamp(t, 0, l.len))
						hang.ledge = nl
						hang.t = ledgeParam(nl, p)
						character:SetAttribute("ParkourLast", "hang " .. nl.id)
					else
						hang.t = math.clamp(t, 0.3, l.len - 0.3)
					end
				else
					hang.t = t
				end
			end
		end
		local want = hangCF(hang.ledge, hang.t)
		local ledgeMotion = ledgePoint(hang.ledge, hang.t) - previousTarget
		local shift = ledgeMotion:Dot(want.RightVector)
		if math.abs(shift) > 0.001 then
			ledgeDirection = math.sign(shift)
		end
		held = held and held:Lerp(want, math.clamp(dt * 20, 0, 1)) or want
		local into = -hang.ledge.out
		if md:Dot(into) < -0.7 and now() - hang.since > 0.25 then
			dropHang()
		end
	elseif mode == "Slide" and slide then
		slide.t += dt
		if slide.v3 then
			slide.p = clearance:pose(dt, 0.9 * slide.t / Config.SlideTime, slide.dir, humanoid.WalkSpeed)
		end
		local a = math.clamp(slide.t / Config.SlideTime, 0, 1)
		local s = Config.SlideSpeed + (Config.SlideEndSpeed - Config.SlideSpeed) * a
		local v = root.AssemblyLinearVelocity
		humanoid.WalkSpeed = s
		root.AssemblyLinearVelocity = Vector3.new(slide.dir.X * s, v.Y, slide.dir.Z * s)
		if a >= 1 or not grounded() then
			stopSlide()
			speed = math.min(s, Config.SlideEndSpeed)
			crouchHeld = crouchHeld or clearance.low
			sprinting = sprintHeld and not crouchHeld and fwd > 0.5 and stamina > 0 and grounded()
		end
	end

	local velocity = root.AssemblyLinearVelocity
	local horizontalSpeed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
	local stepAir = stepProgress ~= nil and stepProgress < 0.92
	local hopV = math.sqrt(2 * Config.Gravity * Config.JumpHeight)
	-- V3: finish the get up after waiting under something low
	if slideTail then
		slideTail.p += dt * 1.25
		if slideTail.p >= 0.9 or mode ~= "Normal" or not grounded() or crouchHeld or humanoid:GetState() == Enum.HumanoidStateType.Jumping then
			slideTail = nil
		end
	end
	local slidePose = slide and (slide.v3 and slide.p * Config.SlideTime / 0.9 or slide.t) or slideTail and slideTail.p * Config.SlideTime / 0.9
	movementAnimations:update(dt, slideTail and "Slide" or (mode == "Move" and stepping) and "Normal" or mode, (grounded() or stepping) and not stepAir, crouchHeld, sprinting or stepping or (skid ~= nil and skid.sprint), (skid or stepping) and 1 or md.Magnitude, stepping and math.max(speed, Config.Walk) or horizontalSpeed, stepAir and hopV * (1 - 2 * stepProgress) or velocity.Y, ledgeDirection, hangApproach, vaultProgress, slidePose, pullProgress, peakY and peakY-root.Position.Y, slide and slide.v3 and clearance:rate() or slideTail and 1.25 or nil)
end)

-- camera ------------------------------------------------------------------
RunService:BindToRenderStep("ParkourCamera", Enum.RenderPriority.Camera.Value + 1, function(dt)
	if humanoid.Health <= 0 then
		return
	end
	if player.CameraMode == Enum.CameraMode.Classic then
		camOffset = Vector3.zero
		humanoid.CameraOffset = Vector3.zero
		dip, dipVel, bobPhase, rollT = 0, 0, 0, nil
		eyeRel = nil
		camera.FieldOfView += (Config.FOV - camera.FieldOfView) * math.clamp(dt * 6, 0, 1)
		return
	end

	local v = root.AssemblyLinearVelocity
	local hs = Vector3.new(v.X, 0, v.Z).Magnitude
	local onGround = grounded() and mode == "Normal"

	-- V5 sprint camera: on while running on the ground, fades out in the air, in parkour moves and on impacts
	local v5Want = (onGround and not landNod and not rollT and not hardLand) and 1 or 0
	v5Weight += (v5Want - v5Weight) * (1 - math.exp(-dt / (v5Want > v5Weight and 0.15 or 0.08)))
	-- a knee-high step-up runs as a "Move" but has no hands, so the arms treat it as normal running
	fpv5:step(dt, v5Weight, (mode == "Move" and stepping) and "Normal" or mode)

	-- landing dip spring
	dipVel += (-dip * 120 - dipVel * 14) * dt
	dip += dipVel * dt * 0.1
	dip = math.clamp(dip, -1.6, 0.4)

	-- First person eyes ride on the animated head, just in front of the face.
	-- Before, the camera stayed at a fixed height above the root, so when the body leaned,
	-- crouched or vaulted the head dropped away and you looked down at your own neck.
	-- Smoothed a little so running bounce doesn't shake the view.
	-- Done through CameraOffset (body space), never by moving the camera itself:
	-- the camera rebuilds its turn from where it sits, so moving it directly made the body spin.
	local head = character:FindFirstChild("Head")
	if head then
		local front = (mode == "Normal" or mode == "Slide") and 0.12 or -0.15
		-- Looking down, move the eyes further out in front so the top of the shoulders
		-- (where the hidden head sits) stays out of view. Straight down adds 0.6 studs.
		front += 0.6 * math.max(0, -camera.CFrame.LookVector.Y)
		local eye = head.CFrame * Vector3.new(0, 0.12, -(head.Size.Z * 0.5 + front))
		local rel = root.CFrame:PointToObjectSpace(eye)
		if fallLook > 0 then
			rel = rel + Vector3.new(0, 0, -FALL_EYE_FORWARD * fallLook)
		end
		climbUp = climbCurve()
		if climbUp > 0 then
			rel = rel - Vector3.new(0, CLIMB_EYE_DROP * climbUp, 0)
		end
		if mode == "Move" and vaultProgress then
			local va = vaultProgress
			local low = smooth01(va / 0.15) * (1 - smooth01((va - 0.55) / 0.4))
			rel = rel + Vector3.new(0, -VAULT_EYE_DROP * low, VAULT_EYE_BACK * low)
		end
		if mode == "Slide" and slide then
			-- DL1 slide: drop straight down fast (no pop up first), stay low for most of the slide,
			-- rise at the end. Eyes out over the legs so looking down shows them.
			local a = math.clamp(slide.t / Config.SlideTime, 0, 1)
			slideEyeY = slideEyeY or (eyeRel and eyeRel.Y or rel.Y)
			local down = smooth01(a / 0.14) * (1 - smooth01((a - 0.8) / 0.2))
			if slide.v3 and clearance.ceiling then
				down = 1 -- something low overhead: the eyes stay down with the body instead of going up into it
			end
			-- stay out over the legs the whole slide; coming back over the body while it still
			-- lies back put the camera inside the chest and arm at the end
			rel = Vector3.new(0, slideEyeY + (SLIDE_EYE_Y - slideEyeY) * down, SLIDE_EYE_Z)
		else
			slideEyeY = nil
		end
		if mode == "Normal" then
			-- running: eye averaged over one stride so the run clip's own bounce drops out (V5)
			rel = rel:Lerp(fpv5:averageEye(rel), v5Weight)
		else
			fpv5:resetEye()
		end
		eyeRel = eyeRel and eyeRel:Lerp(rel, 1 - math.exp(-dt * 14)) or rel
		-- Where the camera would be with no offset, measured from where it is now minus the offset it used.
		-- Then the offset puts it straight on the eye point (no chasing, so fast moves like slides don't overshoot).
		local baseRel = root.CFrame:PointToObjectSpace(camera.CFrame.Position) - humanoid.CameraOffset
		camOffset = eyeRel + fpv5:sway() - baseRel
		humanoid.CameraOffset = camOffset + Vector3.new(0, dip, 0)
	else
		humanoid.CameraOffset = Vector3.new(0, dip, 0)
	end

	-- sprint FOV
	-- first person stays at the V5 FOV; only the slide keeps its small widen
	local wantFov = fpv5.Settings.fov + (mode == "Slide" and Config.SprintFOV or 0)
	camera.FieldOfView += (wantFov - camera.FieldOfView) * math.clamp(dt * 6, 0, 1)

	-- landing roll: one forward turn of the view
	if rollT then
		rollT += dt
		if rollT >= 0.6 then
			rollT = nil
		end
	end
end)

-- Landing roll turn. Put on just before drawing and taken off again before anything else reads the
-- camera, so the camera scripts never build on it (that made the roll spin too far).
local SLIDE_PITCH = math.rad(16) -- view tilts down during the slide (picture only, aim unchanged)
local SLIDE_ROLL = math.rad(4)  -- and leans a little to the side
local VAULT_PITCH = math.rad(28) -- first person vault: look down at the wall top and your hand on it, then back up
local VAULT_ROLL = math.rad(6)   -- lean toward the planted (left) hand

local function undoRoll()
	if rollApplied then
		camera.CFrame = camera.CFrame * rollApplied:Inverse()
		rollApplied = nil
	end
end
RunService:BindToRenderStep("ParkourRollUndo", Enum.RenderPriority.First.Value, undoRoll)
RunService.PreSimulation:Connect(undoRoll)
RunService:BindToRenderStep("ParkourRoll", Enum.RenderPriority.Last.Value + 5, function(dt)
	undoRoll()
	local turn = nil
	if rollT then
		local a = math.clamp(rollT / 0.6, 0, 1)
		local ang = (a * a * (3 - 2 * a)) * math.pi * 2
		turn = CFrame.Angles(-ang, 0, 0)
	end
	if mode == "Slide" and slide and player.CameraMode == Enum.CameraMode.LockFirstPerson then
		local a = math.clamp(slide.t / Config.SlideTime, 0, 1)
		local down = smooth01(a / 0.14) * (1 - smooth01((a - 0.8) / 0.2))
		if slide.v3 then
			local free = down
			lowTilt = clearance.ceiling and 1 or math.max(0, lowTilt - dt * 4)
			if a > 0.5 then
				down = math.max(down, lowTilt * smooth01(a / 0.14))
			end
			if down == free and not clearance.ceiling then
				lowTilt = down
			end
		end
		local tilt = CFrame.Angles(-SLIDE_PITCH * down, 0, -SLIDE_ROLL * down)
		turn = turn and turn * tilt or tilt
	elseif lowTilt > 0 then
		lowTilt = math.max(0, lowTilt - dt * 4)
		if player.CameraMode == Enum.CameraMode.LockFirstPerson then
			local tilt = CFrame.Angles(-SLIDE_PITCH * smooth01(lowTilt), 0, -SLIDE_ROLL * smooth01(lowTilt))
			turn = turn and turn * tilt or tilt
		end
	end
	-- wall climb: look up at the edge as you jump to it, then level out as you pull over
	if player.CameraMode == Enum.CameraMode.LockFirstPerson and climbUp ~= 0 then
		local up = climbUp
		if up ~= 0 then
			local tilt = CFrame.Angles(CLIMB_LOOK_UP * up, 0, 0)
			turn = turn and turn * tilt or tilt
		end
	end
	if player.CameraMode == Enum.CameraMode.LockFirstPerson then
		-- falling: tip the view toward the ground the faster you drop
		local vy = root.AssemblyLinearVelocity.Y
		local want = (mode == "Normal" and not grounded()) and math.clamp((-vy - 8) / 18, 0, 1) or 0
		fallLook += (want - fallLook) * (want > fallLook and 0.2 or 0.35)
		local down = FALL_LOOK * fallLook
		-- landing nod
		if landNod then
			local t = os.clock() - landNod.t0
			local k = t < 0.07 and t / 0.07 or math.exp(-(t - 0.07) * 7)
			down += LAND_NOD * landNod.amp * k
			if t > 0.8 then
				landNod = nil
			end
		end
		if down > 0.001 then
			local tilt = CFrame.Angles(-down, 0, 0)
			turn = turn and turn * tilt or tilt
		end
	end
	if mode == "Move" and vaultProgress and player.CameraMode == Enum.CameraMode.LockFirstPerson then
		local a = vaultProgress
		local look = smooth01(a / 0.12) * (1 - smooth01((a - 0.45) / 0.5))
		local tilt = CFrame.Angles(-VAULT_PITCH * look, 0, VAULT_ROLL * look)
		turn = turn and turn * tilt or tilt
	end
	-- V5 sprint shake and strafe lean, taken off with the rest before the next frame
	if player.CameraMode == Enum.CameraMode.LockFirstPerson and humanoid.Health > 0 then
		local v5 = fpv5:turn(dt, mode == "Normal" and 1 or 0)
		if v5 then
			turn = turn and turn * v5 or v5
		end
	end
	if turn then
		rollApplied = turn
		camera.CFrame = camera.CFrame * rollApplied
	end
end)

-- V3, own view only: from 0.6 s the chest comes up through the slide camera, which stays at its fixed spot.
-- The chest and upper arms are hidden for that moment, like the head always is, so the legs stay in view.
-- Same while crouched under a low ceiling after a slide.
RunService:BindToRenderStep("SlideOwnView", Enum.RenderPriority.Camera.Value + 5, function()
	if player.CameraMode ~= Enum.CameraMode.LockFirstPerson or not slideV3() then
		return
	end
	local p = slide and slide.v3 and slide.p or slideTail and slideTail.p
	if (p and p >= 0.6) or clearance.low then
		slideSeen = now()
	end
	if slideSeen and now() - slideSeen < 0.15 then
		-- looking well to the side or down at the body: the whole arms go, or the forearms would float on their own
		local look = camera.CFrame.LookVector
		local way = root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
		way = way.Magnitude > 1 and way.Unit or root.CFrame.LookVector
		local flatLook = look * Vector3.new(1, 0, 1)
		local away = look.Y < -0.5 or flatLook.Magnitude > 0.01 and flatLook.Unit:Dot(way) < 0.92
		for _, n in away and { "UpperTorso", "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "LeftHand", "RightHand" } or { "UpperTorso", "LeftUpperArm", "RightUpperArm" } do
			local part = character:FindFirstChild(n)
			if part then
				part.LocalTransparencyModifier = 1
			end
		end
	end
end)

humanoid.Died:Connect(function()
	clearance:reset()
	slide, slideTail = nil, nil
	RunService:UnbindFromRenderStep("SlideOwnView")
	movementAnimations:stop()
	moveToken += 1
	RunService:UnbindFromRenderStep("ParkourCamera")
	RunService:UnbindFromRenderStep("ParkourRoll")
	RunService:UnbindFromRenderStep("ParkourRollUndo")
	undoRoll()
	fpv5:destroy()
	jumpFP:destroy()
	vaultFP:destroy()
	vaultFP2:destroy()
	lowVaultFP:destroy()
	lowVaultFPFinal:destroy()
	ContextActionService:UnbindAction("ParkourSprint")
	ContextActionService:UnbindAction("ParkourCrouch")
end)
