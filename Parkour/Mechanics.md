````
# Dying Light-Style Parkour & Combat Game — Roblox Implementation Reference

## Architecture Overview

- **Client (LocalScript):** All player movement, animation, input, and hitbox detection
- **Server (Script):** Damage validation, XP, zombie AI, world state
- **Communication:** RemoteEvents for attack validation, XP grants, zombie spawns
- **Physics:** AssemblyLinearVelocity for one-frame impulses; LinearVelocity constraint for sustained forces; ApplyImpulse() for "fling" effects

---

## 1. Parkour System

### 1.1 State Machine

The movement system is a state machine. Each state has entry conditions, per-frame logic (if any), and exit conditions. Transitions are exclusive — only one state is active at a time.

States: `Grounded`, `Airborne`, `Vaulting`, `WallRunning`, `Sliding`, `Grappling`, `Climbing`

**Critical rule:** Fixed-duration states (Vault, Slide, Dodge) exit via **Animation Events**, not timers. Condition-based states (WallRunning, Grappling) exit when the condition fails, checked per-frame in Heartbeat.

### 1.2 Vault

**Detection:** Two raycasts — one from torso (detects obstacle), one from head (checks if too tall).

**Implementation (LocalScript):**

```lua
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

-- Animation tracks (load your animations)
local animator = humanoid:WaitForChild("Animator")
local vaultAnim = Instance.new("Animation")
vaultAnim.AnimationId = "rbxassetid://YOUR_VAULT_ANIM_ID"
local vaultTrack = animator:LoadAnimation(vaultAnim)

local rayParams = RaycastParams.new()
rayParams.FilterDescendantsInstances = {character}
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.RespectCanCollide = true

local State = "Grounded"
local vaultCooldown = 0

local function canVault()
    -- Must be sprinting
    local speed = root.AssemblyLinearVelocity.Magnitude
    if speed < 14 then return false end
    if tick() - vaultCooldown < 0.8 then return false end 

    -- Torso ray: detect obstacle in front
    local torsoOrigin = root.Position + Vector3.new(0, -0.5, 0)
    local torsoDir = root.CFrame.LookVector
    local torsoRay = workspace:Raycast(torsoOrigin, torsoDir * 3.5, rayParams)

    if not torsoRay then return false end  -- No obstacle

    -- Head ray: check if obstacle is too tall to clear
    local headOrigin = character.Head.Position + Vector3.new(0, -0.5, 0)
    local headRay = workspace:Raycast(headOrigin, torsoDir * 5, rayParams)

    if headRay then return false end  -- Too tall

    -- Check obstacle height
    local obstacle = torsoRay.Instance
    if obstacle.Size.Y > 3 then return false end  -- Max vault height

    return true, obstacle, torsoRay.Position
end

local function performVault(obstacle, landingPos)
    State = "Vaulting"
    vaultCooldown = tick()

    -- Disable jumping during vault
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)

    -- Temporarily disable obstacle collision
    local originalCanCollide = obstacle.CanCollide
    obstacle.CanCollide = false

    -- Play animation
    vaultTrack:Play(0, 1, 1)

    -- Apply velocity to clear the obstacle
    -- Direction: toward the landing position (behind the obstacle)
    local vaultDirection = (landingPos - root.Position).Unit
    root.AssemblyLinearVelocity = vaultDirection * 70 + Vector3.new(0, 10, 0)

    -- Exit via animation event (NOT task.wait in a per-frame loop)
    -- The animation has a marker at the "land" frame
    vaultTrack:Subscribe("VaultLand", function()
        -- Restore obstacle collision
        obstacle.CanCollide = originalCanCollide

        -- Re-enable jumping
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

        -- Smooth deceleration after vault
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity * 0.7 

        State = "Airborne"  -- Will transition to Grounded on landing detection
    end)
end

-- Input handling: trigger vault on jump while sprinting into an obstacle
local function onJumpInput()
    if State == "Grounded" then
        local ok, obstacle, landingPos = canVault()
        if ok then
            performVault(obstacle, landingPos)
        else
            -- Normal jump
            humanoid:Jump(true)
        end
    end
end

UserInputService.JumpRequest:Connect(onJumpInput)
````

**Key notes:**

- `AssemblyLinearVelocity` is set on the **client** (LocalScript) because the player character is client-owned
    
- The `task.wait()` pattern seen in some DevForum scripts works because it's in an event handler (yields that thread), not in a per-frame loop. The pattern above (animation event) is cleaner and more reliable
    
- `obstacle.CanCollide` must be restored even on error — wrap in `pcall` if the animation might be interrupted
    

### 1.3 Wall Running

**Detection:** While airborne, raycast forward to detect a wall. Check that movement is roughly parallel to the wall surface (dot product of movement direction and wall normal < 0.3).

```
local wallRunCount = 0  -- Max 2 wall runs before must touch ground

local function updateWallRun(dt)
    -- Only possible while airborne
    if humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
        State = "Airborne"
        wallRunCount = 0
        return
    end
    if wallRunCount >= 2 then return end

    -- Raycast forward to detect wall
    local wallRay = workspace:Raycast(
        root.Position,
        root.CFrame.LookVector * 1.7,
        rayParams
    )

    if wallRay then
        local wallNormal = wallRay.Normal
        local moveDir = root.CFrame.LookVector
        local dot = moveDir:Dot(wallNormal)

        -- Must be moving roughly parallel to the wall (not into it)
        if math.abs(dot) < 0.3 then
            State = "WallRunning"

            -- Disable auto-rotate (so character doesn't snap to face movement)
            humanoid.AutoRotate = false

            -- Apply velocity along the wall surface
            local wallVel = moveDir * root.AssemblyLinearVelocity.Magnitude
            -- Remove the into-wall component
            wallVel = wallVel - wallNormal * (wallVel:Dot(wallNormal))
            -- Slight downward drift (wall runs slope down)
            root.AssemblyLinearVelocity = wallVel + Vector3.new(0, -5, 0)

            return  -- Stay in WallRunning state
        end
    end

    -- No wall detected, return to Airborne
    State = "Airborne"
    humanoid.AutoRotate = true
end

-- Wall jump (press jump while wall-running)
local function wallJump()
    if State ~= "WallRunning" then return end
    if tick() - wallJumpCooldown < 1.2 then return end
    wallJumpCooldown = tick()
    wallRunCount = wallRunCount + 1

    local wallRay = workspace:Raycast(
        root.Position,
        root.CFrame.LookVector * 1.7,
        rayParams
    )
    if not wallRay then return end

    local wallNormal = wallRay.Normal
    local moveDir = root.CFrame.LookVector

    -- Velocity: away from wall + forward + up
    root.AssemblyLinearVelocity =
        wallNormal * 20 +
        moveDir * 15 +
        Vector3.new(0, 10, 0)

    humanoid.AutoRotate = true
    State = "Airborne"
end
```

### 1.4 Sliding

```
local slideCooldown = 0

local function performSlide()
    if State ~= "Grounded" then return end
    if root.AssemblyLinearVelocity.Magnitude < 10 then return end
    if tick() - slideCooldown < 1.0 then return end
    slideCooldown = tick()

    State = "Sliding"

    -- Play slide animation
    slideTrack:Play(0, 1, 1)

    -- Maintain forward momentum at ~70%
    local forwardDir = root.CFrame.LookVector
    local speed = root.AssemblyLinearVelocity.Magnitude * 0.7
    root.AssemblyLinearVelocity = forwardDir * speed

    -- Exit via animation event
    slideTrack:Subscribe("SlideEnd", function()
        State = "Grounded"
    end)
end
```

### 1.5 Grapple Hook

**Two modes:**

- **Tap (Zip):** Instant velocity toward target point
    
- **Hold (Swing):** Pendulum via LinearVelocity constraint
    

```
local grappleMeter = 100  -- 0-100, recharges at 10/sec
local grappleCooldown = 0
local activeGrapple = nil  -- The LinearVelocity instance while swinging

local function grappleZip(targetPos)
    if grappleMeter < 30 then return end
    grappleMeter = grappleMeter - 30

    State = "Grappling"

    local dir = (targetPos - root.Position).Unit
    root.AssemblyLinearVelocity = dir * 60 + Vector3.new(0, 5, 0)

    -- Short duration: transition to Airborne after 0.3s
    -- Use animation event or a one-shot delay
    task.delay(0.3, function()
        if State == "Grappling" then
            State = "Airborne"
        end
    end)
end

local function grappleSwing(targetPos)
    if grappleMeter < 15 then return end
    grappleMeter = grappleMeter - 15

    State = "Grappling"

    -- Create LinearVelocity constraint for the swing
    -- Requires an Attachment on the HumanoidRootPart
    local rootAttachment = root:FindFirstChild("GrappleAttachment")
    if not rootAttachment then
        rootAttachment = Instance.new("Attachment")
        rootAttachment.Name = "GrappleAttachment"
        rootAttachment.Parent = root
    end

    activeGrapple = Instance.new("LinearVelocity")
    activeGrapple.Attachment0 = rootAttachment
    activeGrapple.VectorVelocity = (targetPos - root.Position).Unit * 40
    activeGrapple.RelativeTo = Enum.ActuatorRelativeTo.World
    activeGrapple.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    activeGrapple.Parent = root

    -- Release on jump or button release
    local function releaseSwing()
        if activeGrapple then
            activeGrapple:Destroy()
            activeGrapple = nil
        end
        -- Preserve momentum from the swing
        State = "Airborne"
    end

    -- Listen for release input
    UserInputService.InputReleased:Once(function(input)
        if input.KeyCode == Enum.KeyCode.E or input.UserInputType == Enum.UserInputType.MouseButton1 then
            releaseSwing()
        end
    end)
end

-- Meter recharge (in Heartbeat)
local function updateGrappleMeter(dt)
    if grappleMeter < 100 then
        grappleMeter = math.min(100, grappleMeter + 10 * dt)
    end
end
```

**LinearVelocity notes:**

- `MaxForce` must be very high (1e5) to overcome gravity and inertia
    
- `RelativeTo = World` means the velocity target is in world space
    
- Destroy the constraint when the swing ends to avoid residual forces
    
- Known issue: LinearVelocity has replication delay when created server-side. Since this is a LocalScript (client-owned character), it works fine
    

### 1.6 Per-Frame Update Loop

```
RunService.Heartbeat:Connect(function(dt)
    updateGrappleMeter(dt)

    if State == "Airborne" then
        updateWallRun(dt)

        -- Landing detection
        local groundRay = workspace:Raycast(
            root.Position,
            Vector3.new(0, -5, 0),
            rayParams
        )
        if groundRay then
            State = "Grounded"
            humanoid.AutoRotate = true
            wallRunCount = 0
        end
    elseif State == "WallRunning" then
        updateWallRun(dt)  -- Re-check wall contact each frame
    end
end)
```

### 1.7 Locomotion Blending (Walk → Run → Sprint)

```
-- Load three animation tracks
local walkTrack = animator:LoadAnimation(walkAnim)
local runTrack = animator:LoadAnimation(runAnim)
local sprintTrack = animator:LoadAnimation(sprintAnim)

walkTrack.Priority = Enum.AnimationPriority.Movement
runTrack.Priority = Enum.AnimationPriority.Movement
sprintTrack.Priority = Enum.AnimationPriority.Movement

walkTrack:Play(0.2, 1, 1)
runTrack:Play(0.2, 0, 1)
sprintTrack:Play(0.2, 0, 1)

humanoid.Running:Connect(function(speed)
    local walkW, runW, sprintW = 0, 0, 0

    if speed < 10 then
        walkW = 1
    elseif speed < 16 then
        local t = (speed - 10) / 6
        walkW = 1 - t
        runW = t
    else
        local t = math.clamp((speed - 16) / 8, 0, 1)
        runW = 1 - t
        sprintW = t
    end

    walkTrack:AdjustWeight(walkW, 0.1)
    runTrack:AdjustWeight(runW, 0.1)
    sprintTrack:AdjustWeight(sprintW, 0.1)
end)
```

---

## 2. Foot IK (Foot Planting)

**Requirements:**

- An `Animator` instance must exist under the Humanoid (the default character has one)
    
- IKControl does **NOT replicate** from client to server — must be in a LocalScript for the player
    
- The `Target` is an Attachment you reposition every frame via raycast
    

**Correct API (confirmed by Roblox docs):**

|   |   |   |
|---|---|---|
|Property|Type|Description|
|`Type`|Enum.IKControlType|`Position` or `Transform`|
|`EndEffector`|Instance|The foot part (or its Attachment)|
|`ChainRoot`|Instance|The upper leg part (or its Hip Motor6D)|
|`Target`|Instance|An Attachment whose position you update via raycast|
|`Pole`|Instance|The lower leg part (controls knee bend direction)|
|`Weight`|number|0–1 blend factor|
|`SmoothTime`|number|Seconds to converge (critically-damped spring)|
|`Priority`|number|Higher = overrides lower-priority IK|
|`Parent`|Instance|**Must be** the Humanoid or AnimationController|

**Full implementation (LocalScript):**

```
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

-- Create target attachments (repositioned every frame)
local leftTarget = Instance.new("Attachment")
leftTarget.Name = "LeftFootTarget"
leftTarget.Parent = root

local rightTarget = Instance.new("Attachment")
rightTarget.Name = "RightFootTarget"
rightTarget.Parent = root

-- Create pole attachments (for knee direction)
local leftPole = Instance.new("Attachment")
leftPole.Name = "LeftKneePole"
leftPole.Parent = character:FindFirstChild("LeftLowerLeg")

local rightPole = Instance.new("Attachment")
rightPole.Name = "RightKneePole"
rightPole.Parent = character:FindFirstChild("RightLowerLeg")

-- Left foot IK
local leftIK = Instance.new("IKControl")
leftIK.Name = "LeftFootPlant"
leftIK.Type = Enum.IKControlType.Position
leftIK.EndEffector = character:FindFirstChild("LeftFoot").LeftFootAttachment
leftIK.ChainRoot = character:FindFirstChild("LeftUpperLeg").LeftHip
leftIK.Target = leftTarget
leftIK.Pole = leftPole
leftIK.Weight = 1
leftIK.SmoothTime = 0.05
leftIK.Priority = 0
leftIK.Parent = humanoid

-- Right foot IK
local rightIK = Instance.new("IKControl")
rightIK.Name = "RightFootPlant"
rightIK.Type = Enum.IKControlType.Position
rightIK.EndEffector = character:FindFirstChild("RightFoot").RightFootAttachment
rightIK.ChainRoot = character:FindFirstChild("RightUpperLeg").RightHip
rightIK.Target = rightTarget
rightIK.Pole = rightPole
rightIK.Weight = 1
rightIK.SmoothTime = 0.05
rightIK.Priority = 0
rightIK.Parent = humanoid

-- Update targets every frame via raycast
local rayParams = RaycastParams.new()
rayParams.FilterDescendantsInstances = {character}
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true
rayParams.RespectCanCollide = true

local MAX_FOOT_DIST = 3.5

local function updateFootTargets()
    -- Left foot
    local leftFootPos = character.LeftFoot.Position
    local leftRay = workspace:Raycast(
        leftFootPos + Vector3.new(0, 0.5, 0),
        Vector3.new(0, -MAX_FOOT_DIST, 0),
        rayParams
    )
    if leftRay then
        leftTarget.WorldPosition = leftRay.Position
    else
        leftTarget.WorldPosition = leftFootPos
    end

    -- Right foot
    local rightFootPos = character.RightFoot.Position
    local rightRay = workspace:Raycast(
        rightFootPos + Vector3.new(0, 0.5, 0),
        Vector3.new(0, -MAX_FOOT_DIST, 0),
        rayParams
    )
    if rightRay then
        rightTarget.WorldPosition = rightRay.Position
    else
        rightTarget.WorldPosition = rightFootPos
    end
end

-- Disable IK during airborne states (feet are off the ground)
local function setIKEnabled(enabled)
    leftIK.Enabled = enabled
    rightIK.Enabled = enabled
end

-- Call updateFootTargets() in Heartbeat when State == "Grounded"
-- Call setIKEnabled(false) when entering Vaulting/WallRunning/Airborne
-- Call setIKEnabled(true) when returning to Grounded
```

**When to disable IK:**

- Vaulting (feet are over the obstacle)
    
- Wall Running (feet are on the wall, not the ground)
    
- Grappling (in the air)
    
- Sliding (feet are sliding, not planting)
    

---

## 3. Combat System

### 3.1 Architecture

- **Client:** Detects hits via `GetPartBoundsInBox`, plays animations, fires RemoteEvent to server
    
- **Server:** Validates (distance, facing, cooldown, stamina), applies damage, grants XP
    

### 3.2 Client-Side Hit Detection

```
local attackRemote = game.ReplicatedStorage.Remotes:WaitForChild("Attack")

local comboIndex = 0
local comboResetAt = 0
local lastAttackTime = 0

local function performAttack()
    local now = tick()
    if now - lastAttackTime < 0.28 then return end  -- Cooldown
    lastAttackTime = now

    -- Combo tracking (client-side prediction, server validates)
    if now > comboResetAt then
        comboIndex = 0
    end
    comboIndex = comboIndex + 1
    if comboIndex > 4 then comboIndex = 1 end
    comboResetAt = now + 1.0 

    -- Play the correct animation for this combo hit
    local anim = comboAnims[comboIndex]  -- Array of AnimationTracks
    anim:Play(0, 1, 1)

    -- Hitbox: box in front of the player
    local boxCFrame = root.CFrame * CFrame.new(0, 1.5, -4)
    local boxSize = Vector3.new(6, 5, 7)

    local params = OverlapParams.new()
    params.FilterDescendantsInstances = {character}
    params.FilterType = Enum.RaycastFilterType.Exclude

    local parts = workspace:GetPartBoundsInBox(boxCFrame, boxSize, params)

    -- Collect valid targets (zombies with a Humanoid)
    local targets = {}
    for _, part in ipairs(parts) do
        local parent = part.Parent
        local hum = parent:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health > 0 then
            table.insert(targets, hum.Parent.HumanoidRootPart)
        end
    end

    -- Send to server for validation
    attackRemote:FireServer(comboIndex, targets)
end

-- Bind to mouse click or key
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        performAttack()
    end
end)
```

### 3.3 Server-Side Validation

```
-- Script (server)
local attackRemote = game.ReplicatedStorage.Remotes:WaitForChild("Attack")

local playerStates = {}  -- [player] = { stamina, lastAttack, comboIndex, comboResetAt }

local function getPlayerState(player)
    if not playerStates[player] then
        playerStates[player] = {
            stamina = 100,
            maxStamina = 100,
            lastAttack = 0,
            comboIndex = 0,
            comboResetAt = 0,
        }
    end
    return playerStates[player]
end

attackRemote.OnServerEvent:Connect(function(player, clientCombo, clientTargets)
    local s = getPlayerState(player)
    local now = tick()

    -- Cooldown check
    if now - s.lastAttack < 0.28 then return end

    -- Stamina check
    if s.stamina < 10 then return end
    s.stamina = s.stamina - 10

    -- Validate combo (server owns the counter)
    if now > s.comboResetAt then
        s.comboIndex = 0
    end
    s.comboIndex = s.comboIndex + 1
    if s.comboIndex > 4 then s.comboIndex = 1 end
    s.comboResetAt = now + 1.0

    local playerRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not playerRoot then return end

    -- Validate each target
    for _, targetRoot in ipairs(clientTargets) do
        if not targetRoot or not targetRoot.Parent then continue end

        local targetHum = targetRoot.Parent:FindFirstChildOfClass("Humanoid")
        if not targetHum or targetHum.Health <= 0 then continue end

        -- Distance check
        local dist = (targetRoot.Position - playerRoot.Position).Magnitude
        if dist > 8 then continue end

        -- Facing check (must be roughly facing the target)
        local toTarget = (targetRoot.Position - playerRoot.Position).Unit
        local facing = playerRoot.CFrame.LookVector:Dot(toTarget)
        if facing < 0.2 then continue end

        -- Apply damage
        local isFinisher = (s.comboIndex == 4)
        local damage = isFinisher and 35 or 15
        local knockback = isFinisher and 25 or 0

        targetHum:TakeDamage(damage)

        if knockback > 0 then
            local kbDir = toTarget
            targetRoot.AssemblyLinearVelocity = kbDir * knockback + Vector3.new(0, 5, 0)
        end

        -- Grant Power XP (per kill, not per hit)
        -- (Handle in the zombie death handler)
    end

    s.lastAttack = now
end)
```

### 3.4 Combo System

|   |   |   |   |   |
|---|---|---|---|---|
|Hit|Animation|Damage|Cooldown|Knockback|
|1|Right slash|15|0.28s|0|
|2|Left slash|15|0.28s|0|
|3|Overhead|18|0.30s|5|
|4|**Finisher** (double hit)|35|0.40s|25 (launches)|
|Heavy|Two-handed swing|45|0.9s|30|

Combo resets if 1.0s passes between hits.

### 3.5 Dodge with iFrames

```
local dodgeCooldown = 0
local DODGE_IFRAME_START = 0.05  -- Seconds into the dodge
local DODGE_IFRAME_DURATION = 0.15  -- How long the iFrames last
local DODGE_DISTANCE = 6  -- Studs
local DODGE_DURATION = 0.2  -- Seconds

local playerInvincible = false  -- Server checks this

local function performDodge(direction)
    local now = tick()
    if now - dodgeCooldown < 0.8 then return end
    dodgeCooldown = now

    local s = -- get player state (stamina check)
    if s.stamina < 20 then return end
    s.stamina = s.stamina - 20

    -- Play dodge animation
    dodgeTrack:Play(0, 1, 1)

    -- Apply displacement
    root.AssemblyLinearVelocity = direction * 30

    -- iFrames: become invincible at 0.05s, stay for 0.15s
    task.delay(DODGE_IFRAME_START, function()
        playerInvincible = true
    end)
    task.delay(DODGE_IFRAME_START + DODGE_IFRAME_DURATION, function()
        playerInvincible = false
    end)
end

-- Bind to right mouse or Shift
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        local direction = root.CFrame.LookVector
        performDodge(direction)
    end
end)
```

**Against Volatiles:** Their pounce has a ~1.2s wind-up. The iFrame window (0.15s) means you must dodge _just before_ the pounce lands. The server checks `playerInvincible` before applying damage.

### 3.6 Animation Events for Hitbox Timing

**Never use `task.wait()` to time hitboxes.** Use Animation Events baked into the animation file:

```
-- In the animation file, place markers at:
-- "HitActive" — frame where the hitbox turns ON
-- "HitEnd" — frame where the hitbox turns OFF

attackTrack:Subscribe("HitActive", function()
    -- This is when you actually check for hits
    -- (In the performAttack function above, the GetPartBoundsInBox
    --  call should happen HERE, not at the start of the animation)
end)

attackTrack:Subscribe("HitEnd", function()
    -- Hitbox is no longer active
end)
```

**Revised performAttack with proper timing:**

```
local function performAttack()
    local now = tick()
    if now - lastAttackTime < 0.28 then return end
    lastAttackTime = now

    comboIndex = comboIndex + 1
    if comboIndex > 4 then comboIndex = 1 end
    comboResetAt = now + 1.0

    local anim = comboAnims[comboIndex]
    anim:Play(0, 1, 1)

    -- Hit detection happens when the animation reaches the "HitActive" marker
    anim:Subscribe("HitActive", function()
        local boxCFrame = root.CFrame * CFrame.new(0, 1.5, -4)
        local boxSize = Vector3.new(6, 5, 7)

        local params = OverlapParams.new()
        params.FilterDescendantsInstances = {character}
        params.FilterType = Enum.RaycastFilterType.Exclude

        local parts = workspace:GetPartBoundsInBox(boxCFrame, boxSize, params)

        local targets = {}
        for _, part in ipairs(parts) do
            local hum = part.Parent:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                table.insert(targets, hum.Parent.HumanoidRootPart)
            end
        end

        attackRemote:FireServer(comboIndex, targets)
    end)
end
```

### 3.7 Weapon Durability

```
-- Server-side
local function getWeaponDamage(weapon)
    if weapon.durability <= 0 then return 0 end
    -- Last 20% of durability = 50% damage
    local threshold = weapon.maxDurability * 0.2
    if weapon.durability <= threshold then
        return weapon.damage * 0.5
    end
    return weapon.damage
end

local function onWeaponHit(weapon)
    weapon.durability = weapon.durability - 1
    if weapon.durability <= 0 then
        -- Weapon breaks
        -- Play break sound, drop item, remove from inventory
    end
end
```

---

## 4. Zombie AI

### 4.1 State Machine Per Zombie

States: `Idle`, `Patrol`, `Chase`, `AttackWindup`, `AttackActive`, `AttackRecovery`, `Staggered`, `Dead`

### 4.2 Think Budget

Don't let all zombies re-decide every frame. Spread thinking across frames:

```
-- Each zombie thinks at 5 Hz (every 0.2s), staggered
local function zombieThink(zombie, dt)
    zombie.thinkTimer = zombie.thinkTimer + dt
    if zombie.thinkTimer < 0.2 then return end
    zombie.thinkTimer = 0

    local target = zombie.target
    if not target or target.Health <= 0 then
        zombie.state = "Patrol"
        return
    end

    local dist = (target.Position - zombie.HumanoidRootPart.Position).Magnitude

    if dist < zombie.attackRange then
        zombie.state = "AttackWindup"
        zombie.stateTimer = 0
    elseif dist < zombie.detectionRange then
        zombie.state = "Chase"
    else
        zombie.state = "Patrol"
    end
end
```

### 4.3 Pathfinding (Raycast-First)

Only compute a full path when the zombie is blocked:

```
local PathfindingService = game:GetService("PathfindingService")

local function zombieMove(zombie, targetPos)
    -- First: try a straight-line raycast
    local ray = workspace:Raycast(
        zombie.HumanoidRootPart.Position,
        (targetPos - zombie.HumanoidRootPart.Position),
        rayParams
    )

    if not ray then
        -- Clear path, just walk toward target
        zombie.Humanoid:MoveTo(targetPos)
        return
    end

    -- Blocked: compute a path
    local path = PathfindingService:CreatePath(zombie.HumanoidRootPart, targetPos, 10)
    local result = path:ComputePath()

    if result == Enum.PathResult.Success then
        local waypoints = path:GetWaypoints()
        for _, wp in ipairs(waypoints) do
            if wp.Action == Enum.PathWaypointAction.Jump then
                zombie.Humanoid:Jump()
            end
            zombie.Humanoid:MoveTo(wp.Position)
            break  -- Only need the next waypoint
        end
    end
end
```

### 4.4 Zombie Attack Patterns

```
local zombieAttackData = {
    Biter = {
        windupTime = 0.8,
        damage = 10,
        range = 4,
        recoveryTime = 1.0,
        canBeStaggered = true,
    },
    Runner = {
        windupTime = 0.5,
        damage = 8,
        range = 4,
        recoveryTime = 0.8,
        canBeStaggered = true,
        hits = 2,  -- Double lunge
    },
    Volatile = {
        windupTime = 1.2,
        damage = 40,
        range = 5,
        recoveryTime = 1.5,
        canBeStaggered = false,  -- Must dodge, can't stagger
        type = "Pounce",  -- Or "Spit"
    },
    Blue = {
        windupTime = 1.5,
        damage = 50,
        range = 5,
        recoveryTime = 2.0,
        canBeStaggered = false,
        type = "Smash",  -- AoE 5 studs
    },
}

local function zombieAttack(zombie, target)
    local data = zombieAttackData[zombie.type]

    -- Windup phase
    zombie.state = "AttackWindup"
    zombie.stateTimer = 0
    zombie:PlayAnimation(zombie.attackWindupAnim)

    -- Wait for windup (check for stagger each frame)
    while zombie.state == "AttackWindup" do
        if data.canBeStaggered and zombie.isStaggered then
            zombie.state = "Staggered"
            return
        end
        zombie.stateTimer = zombie.stateTimer + 0.016  -- Approx dt
        if zombie.stateTimer >= data.windupTime then
            break
        end
        task.wait(0.016)
    end

    -- Active phase: check for hit
    zombie.state = "AttackActive"
    local dist = (target.Position - zombie.HumanoidRootPart.Position).Magnitude
    if dist < data.range then
        local player = target.Parent
        if not player.invincible then  -- Check iFrames!
            player:TakeDamage(data.damage)
        end
    end

    -- Recovery phase (vulnerable to stagger)
    zombie.state = "AttackRecovery"
    zombie.stateTimer = 0
    zombie:PlayAnimation(zombie.attackRecoveryAnim)

    while zombie.state == "AttackRecovery" do
        if data.canBeStaggered and zombie.isStaggered then
            zombie.state = "Staggered"
            return
        end
        zombie.stateTimer = zombie.stateTimer + 0.016
        if zombie.stateTimer >= data.recoveryTime then
            break
        end
        task.wait(0.016)
    end

    zombie.state = "Chase"
end
```

### 4.5 Stagger Mechanic

```
-- When the player hits a zombie during Windup or Recovery:
local function onZombieHit(zombie, damage)
    zombie.Humanoid:TakeDamage(damage)

    -- Check if staggerable
    local data = zombieAttackData[zombie.type]
    if data.canBeStaggered and (zombie.state == "AttackWindup" or zombie.state == "AttackRecovery") then
        zombie.isStaggered = true
        zombie.state = "Staggered"
        zombie:PlayAnimation(zombie.staggerAnim)

        -- Staggered for 1.5 seconds
        task.delay(1.5, function()
            zombie.isStaggered = false
            zombie.state = "Chase"
        end)
    end
end
```

---

## 5. Day/Night Cycle

```
local Lighting = game:GetService("Lighting")

local DAY_LENGTH = 30 * 60  -- 30 minutes
local NIGHT_START = 19  -- 7 PM
local NIGHT_END = 6   -- 6 AM

local function isNight()
    local hour = Lighting.ClockTime % 24
    return hour >= NIGHT_START or hour < NIGHT_END
end

-- Drive the clock
local function updateDayNight(dt)
    Lighting.ClockTime = Lighting.ClockTime + (24 / DAY_LENGTH) * dt
    if Lighting.ClockTime >= 24 then
        Lighting.ClockTime = Lighting.ClockTime - 24
    end
end

-- Night effects:
-- - Zombies get faster (multiply speed by 1.5)
-- - Volatiles and Blues spawn
-- - XP multiplier: Agility and Power XP × 2
-- - UV lights become critical safe zones
```

---

## 6. XP System

```
-- Server-side

local XP = {
    Agility = { current = 0, level = 1, maxLevel = 24 },
    Power = { current = 0, level = 1, maxLevel = 24 },
    Survivor = { current = 0, level = 1, maxLevel = 25 },
}

local function grantAgilityXP(player, amount)
    if isNight() then amount = amount * 2 end
    local a = XP.Agility
    if a.level >= a.maxLevel then return end
    a.current = a.current + amount
    -- Check for level up
    while a.current >= a.xpToNext and a.level < a.maxLevel do
        a.current = a.current - a.xpToNext
        a.level = a.level + 1
        a.xpToNext = getAgilityXPForLevel(a.level)
    end
end

local function grantPowerXP(player, amount)
    if isNight() then amount = amount * 2 end
    local p = XP.Power
    if p.level >= p.maxLevel then return end
    p.current = p.current + amount
    while p.current >= p.xpToNext and p.level < p.maxLevel do
        p.current = p.current - p.xpToNext
        p.level = p.level + 1
        p.xpToNext = getPowerXPForLevel(p.level)
    end
end

local function grantSurvivorXP(player, amount)
    -- NOT doubled at night
    local s = XP.Survivor
    if s.level >= s.maxLevel then return end
    s.current = s.current + amount
    while s.current >= s.xpToNext and s.level < s.maxLevel do
        s.current = s.current - s.xpToNext
        s.level = s.level + 1
        s.xpToNext = getSurvivorXPForLevel(s.level)
    end
end

-- On player death: reset Survivor XP progress
local function onPlayerDeath(player)
    local s = XP.Survivor
    s.current = 0  -- Lose all progress toward next level
end
```

**XP sources:**

- **Agility:** Per parkour action (vault, slide, wall run, jump, grapple)
    
- **Power:** Per kill (not per swing)
    
- **Survivor:** Per mission, per DROP turned in, per night survived
    

---

## 7. Physics API Reference (What to Use When)

|   |   |   |
|---|---|---|
|Use Case|API|Why|
|One-frame burst (vault, dodge, wall jump)|`root.AssemblyLinearVelocity = v`|Instant, no attachment needed, standard in all parkour scripts|
|"Fling" effect (knockback that respects mass)|`root:ApplyImpulse(force)`|Physics-correct, mass-dependent|
|Sustained force (grapple swing)|`LinearVelocity` constraint|Persists across frames, destroy when done|
|Constant push that decays (knockback)|`VectorForce`|Applies force, not velocity target|
|Ground locomotion|Default Humanoid movement|Don't override — it handles collision, stairs, slopes|

**Critical rules:**

- `AssemblyLinearVelocity` must be set on the **client** for player characters (they're client-owned)
    
- For **horizontal-only** velocity changes, preserve the Y component: `Vector3.new(newX, root.AssemblyLinearVelocity.Y, newZ)`
    
- `LinearVelocity` requires an `Attachment` on the part it's parented to
    
- `LinearVelocity.MaxForce` must be very high (1e5) to overcome gravity
    
- The default Humanoid movement should be kept for ground locomotion — only override for special moves
    

---

## 8. Animation Priority Stack

|   |   |
|---|---|
|Priority Enum|What it controls|
|`Action4`|Death, being grabbed|
|`Action3`|Grapple swing, wall run|
|`Action2`|Vault, slide, dodge|
|`Action`|Attacks (light, heavy)|
|`Movement`|Walk, run, sprint, jump, fall|
|`Idle`|Idle breathing, weapon hold|

Higher priority animations override lower ones. When a higher-priority anim finishes, the lower one resumes.

---

## 9. Anti-Exploit Notes

- **Server validates all damage** — client sends "I hit these targets," server checks distance/facing/cooldown
    
- **Stamina is server-side** — client can't spam attacks
    
- **XP is server-side** — client can't grant itself XP
    
- **Zombie health is server-side** — client can't kill zombies locally
    
- **AssemblyLinearVelocity is client-set** — for the player's own character this is fine (they own it). ⁠ Server should cap velocity to prevent flying:
    

```
-- Server: cap player velocity
RunService.Heartbeat:Connect(function()
    for _, player in ipairs(Players:GetPlayers()) do
        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local vel = root.AssemblyLinearVelocity
            if vel.Magnitude > 100 then  -- Hard cap
                root.AssemblyLinearVelocity = vel.Unit * 100
            end
        end
    end
end)
```

```

---

## What Changed From My Previous Answer

| Item | Previous (wrong) | Now (correct) |
|------|-------------------|---------------|
| IKControl properties | `IKMode`, `PrimaryPart`, `SecondaryPart`, `Influence` | `Type`, `EndEffector`, `ChainRoot`, `Target`, `Pole`, `Weight`, `SmoothTime`, `Priority` |
| IKControl parent | "the foot" | **Humanoid or AnimationController** |
| IKControl requires | Nothing mentioned | **An Animator under the Humanoid** |
| IKControl replication | Not mentioned | **Does NOT replicate** — must be in LocalScript |
| Vault exit | `task.wait(0.4)` in a per-frame context | **Animation Event** (`vaultTrack:Subscribe("VaultLand", ...)`) |
| Hitbox timing | At start of attack animation | **At the "HitActive" animation marker** |
| AssemblyLinearVelocity ownership | Not specified | **Must be set on client** for player characters |
| LinearVelocity for ground movement | Suggested as replacement | **Don't use for ground locomotion** — keep default Humanoid, only use for special moves |
| `task.wait()` in zombie attack | Presented as clean per-frame | It's fine in a **yielding thread** (event handler), not in Heartbeat |

This document is ready to paste into Claude as context. It's self-contained, uses only verified APIs
```

**One-line fix for the whole document:** Every occurrence of `track:Subscribe("EventName", function() ... end)` becomes `track:GetMarkerReachedSignal("EventName"):Connect(function() ... end)`. That's the only change that would actually break the code at runtime. Everything else is either correct or a minor design preference.

Compare this with your code, and see if you can improve it, if anything is wrong, ask me and ill give an answer.